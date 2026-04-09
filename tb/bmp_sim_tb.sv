`timescale 1ns / 1ns
 
module bmp_sim_tb;
 
integer iBmpFileId;                 //输入BMP图片
integer oBmpFileId;                 //输出BMP图片
integer oTxtFileId;                 //输入TXT文本
        
integer iIndex = 0;                 //输出BMP数据索引
integer pixel_index = 0;            //输出像素数据索引 
        
integer iCode;   
reg         vip_vsync_r;    //寄存VIP输出的场同步    
        
integer iBmpWidth;                  //输入BMP 宽度
integer iBmpHight;                  //输入BMP 高度
integer iBmpSize;                   //输入BMP 字节数
integer iDataStartIndex;            //输入BMP 像素数据偏移量
    
reg [ 7:0] rBmpData [0:10000000];    //用于寄存输入BMP图片中的字节数据（包括54字节的文件头）
reg [ 7:0] Vip_BmpData [0:10000000]; //用于寄存视频图像处理之后 的BMP图片 数据 
reg [31:0] rBmpWord=0;                //输出BMP图片时用于寄存数据（以word为单位，即4byte）

reg [ 7:0] pixel_data=0;              //输出视频流时的像素数据

reg clk;
reg rst_n;

reg [ 7:0] vip_pixel_data [0:1152000];   //320x240x3
wire flag;
   integer frame_count=0;
    integer max_frames = 10;  // 设置要处理的帧数，可以根据需要修改
       string   filename;      // 使用reg类型存储文件名
		 integer file_id;
 
initial begin
    // 变量声明


    // 分别打开输入BMP图片和输出的Txt文本
    iBmpFileId = $fopen("H:\\xilinx\\logic_project\\ov7670_cyclonev\\ov7670_RAM_VGA\\pic\\jeep.bmp", "rb");
    if(iBmpFileId == 0) begin
        $display("错误：无法打开输入BMP文件");
        $stop;
    end
    
    oTxtFileId = $fopen("H:\\xilinx\\logic_project\\ov7670_cyclonev\\ov7670_RAM_VGA\\pic\\output_file.txt", "w+");
    if(oTxtFileId == 0) begin
        $display("错误：无法创建输出TXT文件");
        $fclose(iBmpFileId);
        $stop;
    end

    // 将输入BMP图片加载到数组中
    iCode = $fread(rBmpData, iBmpFileId);
    $display("已读取BMP文件，字节数: %0d", iCode);
 
    // 根据BMP图片文件头的格式，分别计算出图片的宽度/高度/像素数据偏移量/图片字节数
    iBmpWidth       = {rBmpData[21], rBmpData[20], rBmpData[19], rBmpData[18]};
    iBmpHight       = {rBmpData[25], rBmpData[24], rBmpData[23], rBmpData[22]};
    iBmpSize        = {rBmpData[ 5], rBmpData[ 4], rBmpData[ 3], rBmpData[ 2]};
    iDataStartIndex = {rBmpData[13], rBmpData[12], rBmpData[11], rBmpData[10]};
    
    $display("BMP信息: 宽度=%0d, 高度=%0d, 文件大小=%0d, 数据起始=%0d", 
             iBmpWidth, iBmpHight, iBmpSize, iDataStartIndex);
    
    // 关闭输入BMP图片
    $fclose(iBmpFileId);
    
    // 将数组中的数据写到输出Txt文本中（用于调试）
    $fwrite(oTxtFileId, "%p", rBmpData);
    $fclose(oTxtFileId);
    $display("原始BMP数据已保存到output_file.txt");
    
    $display("开始等待VS信号，将在每个VS下降沿保存图像帧...");
    
    // 无限循环，在每个vs下降沿保存图像
    forever begin
        // 等待vs下降沿
        @(negedge vip_vsync_r);
        
        $display("检测到VS下降沿，正在保存第 %0d 帧...", frame_count);
        
        // 加载图像处理后，BMP图片的文件头和像素数据
        for (iIndex = 0; iIndex < iBmpSize; iIndex = iIndex + 1) begin
            if(iIndex < 54)  // BMP文件头（54字节）
                Vip_BmpData[iIndex] = rBmpData[iIndex];
            else  // 像素数据
                Vip_BmpData[iIndex] = vip_pixel_data[iIndex-54];
        end
        
        // 使用sformatf构建动态文件名
        filename = $sformatf("H:\\xilinx\\logic_project\\ov7670_cyclonev\\ov7670_RAM_VGA\\pic\\%0d.bmp", frame_count);
        $display("生成文件名: %s", filename);
        
        // 打开文件
        file_id = $fopen(filename, "wb+");
        if(file_id == 0) begin
            $display("错误：无法创建文件 %s", filename);
            $stop;
        end
        
        // 将数组中的数据写到输出BMP图片中    
        for (iIndex = 0; iIndex < iBmpSize; iIndex = iIndex + 4) begin
            // 检查边界，防止越界
            if(iIndex + 3 < iBmpSize) begin
                rBmpWord = {Vip_BmpData[iIndex+3], Vip_BmpData[iIndex+2], 
                           Vip_BmpData[iIndex+1], Vip_BmpData[iIndex]};
                $fwrite(file_id, "%u", rBmpWord);
            end
            else begin
                // 处理最后不足4字节的情况
                for(int k=iIndex; k<iBmpSize; k=k+1) begin
                    $fwrite(file_id, "%c", Vip_BmpData[k]);
                end
            end
        end
        
        // 关闭当前帧的BMP文件
        $fclose(file_id);
        
        $display("第 %0d 帧图像已保存为文件: %s (大小: %0d 字节)", 
                 frame_count, filename, iBmpSize);
        
        // 帧计数器自加
        frame_count = frame_count + 1;
        
        // 可选：限制最大帧数
        if(frame_count > 100) begin  // 最多保存100帧
            $display("已达到最大帧数限制(100帧)，停止保存");
            break;
        end
    end
    
    #100
    $stop; 
end
//初始化时钟和复位信号
initial begin
    clk     = 1;
    rst_n   = 0;
    #110
    rst_n   = 1;
end 

//产生50MHz时钟
always #10 clk = ~clk;
 
//在时钟驱动下，从数组中读出像素数据
always@(posedge clk or negedge rst_n)begin
    if(!rst_n) begin
        pixel_data  <=  8'd0;
        pixel_index <=  0;
    end
    else begin
        pixel_data  <=  rBmpData[pixel_index];
        pixel_index <=  pixel_index+1;
    end
end
 
 
////////////////////////////////////////////产生摄像头时序 

wire		cmos_vsync ;
reg			cmos_href;
wire        cmos_clken;
wire   post_img_Bit;
reg	[23:0]	cmos_data;			 

reg [31:0]  cmos_index;
//320*240     如果需要更换输出图片大小需要随便注释
parameter [10:0] IMG_HDISP = 11'd640;
parameter [10:0] IMG_VDISP = 11'd480;


localparam H_SYNC = 11'd5;		
localparam H_BACK = 11'd5;		
localparam H_DISP = IMG_HDISP;	
localparam H_FRONT = 11'd5;		
localparam H_TOTAL = H_SYNC + H_BACK + H_DISP + H_FRONT;	

localparam V_SYNC = 11'd1;		
localparam V_BACK = 11'd0;		
localparam V_DISP = IMG_VDISP;	
localparam V_FRONT = 11'd1;		
localparam V_TOTAL = V_SYNC + V_BACK + V_DISP + V_FRONT;  
//640*480
/*parameter [10:0] IMG_HDISP = 11'd640;
parameter [10:0] IMG_VDISP = 11'd480;

localparam H_SYNC = 11'd5;		
localparam H_BACK = 11'd5;		
localparam H_DISP = IMG_HDISP;	
localparam H_FRONT = 11'd5;		
localparam H_TOTAL = H_SYNC + H_BACK + H_DISP + H_FRONT;	

localparam V_SYNC = 11'd1;		
localparam V_BACK = 11'd0;		
localparam V_DISP = IMG_VDISP;	
localparam V_FRONT = 11'd1;		
localparam V_TOTAL = V_SYNC + V_BACK + V_DISP + V_FRONT;
*/
//---------------------------------------------
//水平计数器
reg	[10:0]	hcnt;
always@(posedge clk or negedge rst_n) begin
	if(!rst_n)
		hcnt <= 11'd0;
	else
		hcnt <= (hcnt < H_TOTAL - 1'b1) ? hcnt + 1'b1 : 11'd0;
end

//---------------------------------------------
//竖直计数器
reg	[10:0]	vcnt;
always@(posedge clk or negedge rst_n) begin
	if(!rst_n)
		vcnt <= 11'd0;		
	else begin
		if(hcnt == H_TOTAL - 1'b1)
			vcnt <= (vcnt < V_TOTAL - 1'b1) ? vcnt + 1'b1 : 11'd0;
		else
			vcnt <= vcnt;
    end
end

//---------------------------------------------
//场同步
reg	cmos_vsync_r;
always@(posedge clk or negedge rst_n) begin
	if(!rst_n)
		cmos_vsync_r <= 1'b0;			//H: Vaild, L: inVaild
	else begin
		if(vcnt <= V_SYNC - 1'b1)
			cmos_vsync_r <= 1'b0; 	//H: Vaild, L: inVaild
		else
			cmos_vsync_r <= 1'b1; 	//H: Vaild, L: inVaild
    end
end
assign	cmos_vsync	= cmos_vsync_r;


//---------------------------------------------
//Image data href vaild  signal
wire	frame_valid_ahead =  ( vcnt >= V_SYNC + V_BACK  && vcnt < V_SYNC + V_BACK + V_DISP
                            && hcnt >= H_SYNC + H_BACK  && hcnt < H_SYNC + H_BACK + H_DISP ) 
						? 1'b1 : 1'b0;
      
reg			cmos_href_r;      
always@(posedge clk or negedge rst_n) begin
	if(!rst_n)
		cmos_href_r <= 0;
	else begin
		if(frame_valid_ahead)
			cmos_href_r <= 1;
		else
			cmos_href_r <= 0;
    end
end

always@(posedge clk or negedge rst_n) begin
	if(!rst_n)
		cmos_href <= 0;
	else
        cmos_href <= cmos_href_r;
end

assign cmos_clken = cmos_href;

//-------------------------------------
//从数组中以视频格式输出像素数据
wire [10:0] x_pos;
wire [10:0] y_pos;

assign x_pos = frame_valid_ahead ? (hcnt - (H_SYNC + H_BACK )) : 0;
assign y_pos = frame_valid_ahead ? (vcnt - (V_SYNC + V_BACK )) : 0;


always@(posedge clk or negedge rst_n)begin
   if(!rst_n) begin
       cmos_index   <=  0;
       cmos_data    <=  24'd0;
   end
   else begin
       cmos_index   <=  y_pos * IMG_HDISP*3  + x_pos*3 + 54;        //  3*(y*320 + x) + 54
       cmos_data    <=  {rBmpData[cmos_index], rBmpData[cmos_index+1] , rBmpData[cmos_index+2]};
   end
end
 
//-------------------------------------
//VIP算法——彩色转灰度

wire 		per_frame_vsync	=	cmos_vsync ;	
wire 		per_frame_href	=	cmos_href;	
wire 		per_frame_clken	=	cmos_clken;	
wire [7:0]	per_img_red		=	cmos_data[23:16];	   	
wire [7:0]	per_img_green	=	cmos_data[15: 8];   	            
wire [7:0]	per_img_blue	=	cmos_data[ 7: 0];   	            


wire 		post1_frame_vsync;   
wire 		post1_frame_href ;   
wire 		post1_frame_clken;    
wire [7:0]	post0_img_Y      ;   
wire [7:0]	post0_img_Cb     ;   
wire [7:0]	post0_img_Cr     ;  
wire [23:0] TFT_rgb; 





/*top 
#(
	.IMG_HDISP(IMG_HDISP),
   .IMG_VDISP(IMG_VDISP)	
)
top1
(
 .clk(clk),
 .rst_n(rst_n),
 .i_r_8b(per_img_red),
 .i_g_8b(per_img_green),
 .i_b_8b(per_img_blue),
 .i_h_sync(per_frame_href),
 .i_v_sync(per_frame_vsync),
 .i_data_en(per_frame_clken),
 
// .o_h_sync(post1_frame_href),
// .o_v_sync(post1_frame_vsync),
// .o_data_en(post1_frame_clken),
 .TFT_rgb(TFT_rgb),
.		   post7_frame_vsync(post1_frame_vsync),	//Processed Image data vsync valid signal
.			post7_frame_href(post1_frame_href),	//Processed Image data href vaild  signal
.			post7_frame_clken(post1_frame_clken),	//Processed Image data output/capture enable clock
.			post7_img_Bit(post_img_Bit)		//Processed Image Bit flag outout(1: Value, 0:inValid)
);*/


ov7670_RAM_VGA u_ov7670_RAM_VGA (
    .clk            (clk),
    .reset_n        (rst_n),
    .VGA_CLK        (VGA_CLK),
    .VGA_BLANK_N    (),
    .VGA_HSYNC      (post1_frame_href),
    .VGA_VSYNC      (post1_frame_vsync),
    .VGA_RED        (TFT_rgb[23:16]),
    .VGA_GREEN      (TFT_rgb[15:8]),
    .VGA_BLUE       (TFT_rgb[7:0]),
	 .VGA_CLKEN (post1_frame_clken)
);


//-------------------------------------
//寄存图像处理之后的像素数据

wire 		vip_out_frame_vsync;   
wire 		vip_out_frame_href ;   
wire 		vip_out_frame_clken;    
wire [7:0]	vip_out_img_R     ;   
wire [7:0]	vip_out_img_G     ;   
wire [7:0]	vip_out_img_B     ;  

assign vip_out_frame_vsync = post1_frame_vsync;   
assign vip_out_frame_href  = post1_frame_href ;   
assign vip_out_frame_clken = post1_frame_clken;    
//assign vip_out_img_R       = {8{post1_img_Bit}};   
//assign vip_out_img_G       = {8{post1_img_Bit}};   
//assign vip_out_img_B       = {8{post1_img_Bit}};  

assign vip_out_img_R    =   TFT_rgb[23:16];//= {8{post_img_Bit}};   
assign vip_out_img_G   =TFT_rgb[15:8];   //= {8{post_img_Bit}};//TFT_rgb[7:0];   
assign vip_out_img_B   =   TFT_rgb[7:0];// = {8{post_img_Bit}};//TFT_rgb[7:0];
reg [31:0] vip_cnt;
reg [10:0] x_pos1;
reg [10:0] y_pos1;

always@(posedge VGA_CLK or negedge rst_n) begin
	if(!rst_n)
		x_pos1 <= 0;
	else if(x_pos1==639 )
			x_pos1 <= 0;
	 else if(post1_frame_clken)
			x_pos1 <= x_pos1+1;
end


always@(posedge VGA_CLK or negedge rst_n) begin
	if(!rst_n)
		y_pos1 <= 0;
	else if(y_pos1==479 && (x_pos1==639) )
			y_pos1 <= 0;
	 else if(x_pos1==639)
			y_pos1 <= y_pos1+1;
end

reg         vip_out_en;     //寄存VIP处理图像的使能信号，仅维持一帧的时间
reg  [1:0] enable;

always@(posedge clk or negedge rst_n)begin
   if(!rst_n) 
        vip_vsync_r   <=  1'b0;
   else 
        vip_vsync_r   <=  post1_frame_vsync;
end

/*always@(posedge clk or negedge rst_n)begin
   if(!rst_n) 
	    begin
        vip_out_en    <=  1'b0;
		  enable<=1'b0;
		 end
   else if(vip_vsync_r & (!post1_frame_vsync) )  //第一帧结束之后，使能拉低
	  begin
	    if(enable==0)
		  enable<=enable+1'b1; 
		 else
	      vip_out_en    <=  1'b1;
	    end	
	else if(enable==1'b1)
	   vip_out_en    <=  1'b1;
end
*/
reg [9:0] cnt;
always@(posedge clk or negedge rst_n)
   if(!rst_n) 
	    begin
        cnt    <=  1'b0;
		 
		 end
   else if(vip_vsync_r & (!post1_frame_vsync) )  //第一帧结束之后，使能拉低
	  begin
	   
	      cnt    <=  cnt+1;
	  end	
	else
	   cnt    <=  cnt;

always@(posedge clk or negedge rst_n)begin
   if(!rst_n) 
	    begin
        vip_out_en    <=  1'b1;
		 
		 end
   else if(vip_vsync_r & (!post1_frame_vsync) )  //第一帧结束之后，使能拉低
	  begin
	   
	      vip_out_en    <=  1'b1;
	  end	
	else
	   vip_out_en    <=  vip_out_en;
end
always@(posedge clk or negedge rst_n)begin
   if(!rst_n) begin
        vip_cnt <=  32'd0;
   end
   else if(vip_out_en) begin
	     if(vip_cnt==IMG_HDISP*IMG_VDISP*3)
		      vip_cnt<=0;
        else  if(vip_out_frame_href & vip_out_frame_clken) begin
            vip_cnt <=  vip_cnt + 3;
            vip_pixel_data[vip_cnt+0] <= vip_out_img_R;
            vip_pixel_data[vip_cnt+1] <= vip_out_img_G;
            vip_pixel_data[vip_cnt+2] <= vip_out_img_B;
        end
   end
end
 assign flag= ((vip_vsync_r & (!post1_frame_vsync)) && (vip_out_en==1));
endmodule 