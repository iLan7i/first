`timescale 1ns / 1ps
module ov7670_RAM_VGA
(
   input		clk,
	input		reset_n,
	
   output		cmos_sclk,
	inout			cmos_sdat,
	input			cmos_vsync,
	input			cmos_href,
	input			cmos_pclk,
	output		cmos_xclk,
	input	[7:0]	cmos_data,
	output		cmos_rst_n,
	output		cmos_pwdn,
	
   output        VGA_CLK,//VGA控制时钟
   output   reg     VGA_BLANK_N,//VGA控制有效信号	
	output	reg		VGA_HSYNC,			//horizontal sync 
	output	reg		VGA_VSYNC,			//vertical sync
	output	reg [7:0]	VGA_RED,		
	output	reg [7:0]	VGA_GREEN,
	output	reg [7:0]	VGA_BLUE,
	input   keyin ,
	output   VGA_CLKEN
	
);

 /*   wire		cmos_sclk;
	wire			cmos_sdat;
	wire			cmos_vsync;
	wire			cmos_href;
	wire			cmos_pclk;
	wire		cmos_xclk;
	wire	[7:0]	cmos_data;
	wire		cmos_rst_n;
	wire		cmos_pwdn;

//test

ov7670_test_pattern   u_ov7670_test_pattern (
    // 端口连接不变
    .clk_pclk    (cmos_xclk),
    .rst_n       (reset_n),
    .ov7670_href (cmos_href),
    .ov7670_vsync(cmos_vsync),
    .ov7670_data (cmos_data),
    .ov7670_pclk (cmos_pclk)
);*/
//---------------------------------------------
   wire	clk_vga;		//vga clock
	assign cmos_pwdn = 1'b0;
	assign cmos_rst_n = 1'b1;
	
	wire clk_cmos;

	//cmos video image capture
	wire			cmos_frame_vsync;	//cmos frame data vsync valid signal
	wire			cmos_frame_href;	//cmos frame data href vaild  signal
	wire	[15:0]cmos_frame_data;	//cmos frame data output: {cmos_data[7:0]<<8, cmos_data[7:0]}	
	wire			cmos_frame_clken;	//cmos frame data output/capture enable clock
	wire	[7:0]	cmos_fps_rate;		//cmos image output rate
	wire			cmos_vsync_begin;
		reg [15:0]cnt;


	pll1 pll_inst (
		.refclk   (clk),   //  refclk.clk
		.rst      (!reset_n),      //   reset.reset
		.outclk_0 (clk_cmos), // outclk0.clk
		.outclk_1 (clk_vga), // outclk1.clk
		.locked   ()    //  locked.export
	);

	
	
	
//-----------------------------------------------

	reg Init_en;
	always@(posedge clk or negedge reset_n)
	begin
		if(!reset_n)
			cnt <= 16'd0;
		else if(cnt < 16'd60000)
			cnt <= cnt + 8'd1;
		else
			cnt <= cnt;
	end	
	
	always@(posedge clk or negedge reset_n)
	begin
		if(!reset_n)
			Init_en <= 1'b0;
		else if(cnt == 16'd59999)
			Init_en <= 1'b1;
		else
			Init_en <= 1'b0;
	end

//摄像头初始化配置	
	/*OV7xxx_Init OV7xxx_Init(
		.Clk(clk),
		.Rst_n(reset_n),
		.Init_en(Init_en),
		
		.Coms_scl(cmos_sclk),
		.Coms_sda(cmos_sdat),
		
		.Init_done(Init_done)
	);*/
	
		ov7xxx_init ov7xxx_init(
		.Clk(clk),
		.Rst_n(reset_n),
		.Go(Init_en),
		.Init_Done(Init_done),
		.i2c_sclk(cmos_sclk),
		.i2c_sdat(cmos_sdat)
	);	

//-----------------------------------------------
wire  href;

CMOS_Capture_RGB5651	
#(
	.CMOS_FRAME_WAITCNT	(4'd10)	//(4'd10)				//Wait n fps for steady(OmniVision need 10 Frame)
)
u_CMOS_Capture_RGB565
(
	//global clock
	.clk_cmos				(clk_cmos),			//24MHz CMOS Driver clock input
	.rst_n					(reset_n),	//global reset

	//CMOS Sensor Interface
	.cmos_pclk				(cmos_pclk),  		//24MHz CMOS Pixel clock input
	.cmos_xclk				(cmos_xclk),		//24MHz drive clock
	.cmos_din				(cmos_data),		//8 bits cmos data input
	.cmos_vsync				(cmos_vsync),		//L: vaild, H: invalid
	.cmos_href				(cmos_href),		//H: vaild, L: invalid
	
	//CMOS SYNC Data output
	.cmos_frame_vsync		(cmos_frame_vsync),	//cmos frame data vsync valid signal
	.cmos_frame_href		(href ),	//cmos frame data href vaild  signal
	.cmos_frame_data		(cmos_frame_data),	//cmos frame RGB output: {{R[4:0],G[5:3]}, {G2:0}, B[4:0]}	
	.cmos_frame_clken		(cmos_frame_clken),	//cmos frame data output/capture enable clock
	.cmos_vsync_begin		(cmos_vsync_begin),
	//user interface
	.cmos_fps_rate			(cmos_fps_rate)		//cmos image output rate
);//DVP

assign  cmos_frame_href=href &&  cmos_frame_clken;
/*
CMOS_Capture_RGB565	
#(
	.CMOS_FRAME_WAITCNT	(4'd10)	//(4'd10)				//Wait n fps for steady(OmniVision need 10 Frame)
)
u_CMOS_Capture_RGB565
(
	//global clock
	.clk_cmos				(clk_cmos),			//24MHz CMOS Driver clock input
	.rst_n					(reset_n),	//global reset

	//CMOS Sensor Interface
	.cmos_pclk				(cmos_pclk),  		//24MHz CMOS Pixel clock input
	.cmos_xclk				(cmos_xclk),		//24MHz drive clock
	.cmos_din				(cmos_data),		//8 bits cmos data input
	.cmos_vsync				(cmos_vsync),		//L: vaild, H: invalid
	.cmos_href				(cmos_href),		//H: vaild, L: invalid
	
	//CMOS SYNC Data output
	.cmos_frame_vsync		(cmos_frame_vsync),	//cmos frame data vsync valid signal
	.cmos_frame_href		(cmos_frame_href),	//cmos frame data href vaild  signal
	.cmos_frame_data		(cmos_frame_data),	//cmos frame RGB output: {{R[4:0],G[5:3]}, {G2:0}, B[4:0]}	
	.cmos_frame_clken		(cmos_frame_clken),	//cmos frame data output/capture enable clock
	.cmos_vsync_begin		(cmos_vsync_begin),
	.cmos_vsync_end  (cmos_vsync_end),
	//user interface
	.cmos_fps_rate			(cmos_fps_rate)		//cmos image output rate
);
*/

//RAM
wire   VGA_CLK1;
assign  VGA_CLK=clk_vga;

   reg[15:0]  address;

	reg	[11:0]  vga_data_in;
	reg  [3:0]state;
	wire  [9:0] q1;
	wire  [9:0] q2;
	wire  [9:0] q3;
	wire  [9:0] q4;
	wire  [9:0] q5;
	

	reg [2:0]  cnt_h;
	wire			lcd_pre_hs;	    	//lcd horizontal sync
	wire			lcd_pre_vs;	    	//lcd vertical sync

	
	wire        lcd_post_blank;
   wire			lcd_post_sync;		//lcd sync
	wire			lcd_post_hs;	    	//lcd horizontal sync
	wire			lcd_post_vs;	    	//lcd vertical sync
	wire			lcd_post_en;			//lcd display enable
	wire	[23:0] lcd_post_rgb;		//lcd display data
	reg  ctrl;
 wire  keyflag0,keyflag1;
  wire [7 : 0] o_y_8b;
  wire [7 : 0] o_cb_8b;
  wire [7 : 0] o_cr_8b;
  wire [23 : 0] TFT_rgb;
  wire o_h_sync;
  wire o_v_sync;
  wire o_data_en;
  wire [23:0]  VGA_RGB;
  reg  [10:0]  cnt1_v;
  reg  [10:0]  cnt1_h;
  wire  wren1,wren2,wren3,wren4,wren5;
  assign  wren1=(state==1) && (cnt1_v<=(96*1-1))  && cmos_frame_href ;
  assign  wren2=(state==1) && (cnt1_v>=(96*1)&& cnt1_v<=(96*2-1))  && cmos_frame_href;
  assign  wren3=(state==1) && (cnt1_v>=(96*2)&& cnt1_v<=(96*3-1)) && cmos_frame_href ;
  assign  wren4=(state==1)  && (cnt1_v>=(96*3)&& cnt1_v<=(96*4-1)) && cmos_frame_href ;
  assign  wren5=(state==1) && (cnt1_v>=(96*4)&& cnt1_v<=(96*5-1))  && cmos_frame_href ;
//cnt个数  
	always@(posedge cmos_frame_href or negedge reset_n)
	begin
		if(!reset_n)
			cnt1_h <= 1'b0;
		else if(cnt1_h==639)
		   cnt1_h<=0;
		else if((state==1) )
		   cnt1_h<=cnt1_h+1;
	end	
	
	always@(posedge cmos_frame_href or negedge reset_n)
	begin
		if(!reset_n)
			cnt1_v <= 1'b0;
		else if(cnt1_v==479 && (cnt1_h==639))
		   cnt1_v<=0;
		else if((cnt1_h==639) && (state==1) )
		   cnt1_v<=cnt1_v+1;
	end	

		
	always@(posedge cmos_pclk or negedge reset_n)
	begin
		if(!reset_n)
			state <= 1'b0;
		else 
		  begin
		   case(state)
			4'd0:   if(cmos_vsync_begin)
			           state<=1;
					  else
						  state<=0;
			4'd1:  if((cnt1_h==639)&& (cnt1_v==479))
			           state<=0;
					  else
						  state<=state;
		    endcase
		  end
	end	

		always@(posedge cmos_pclk or negedge reset_n)
	begin
		if(!reset_n)
			address <= 0;
		else if((state==1)  && cmos_frame_href)
		   address<=cnt1_v*640+cnt1_h;
	end	
	
	    wire[15:0]  wraddress1;
		 wire[15:0]  wraddress2;
		 wire[15:0]  wraddress3;
		 wire[15:0]  wraddress4;
		 wire[15:0]  wraddress5;
		 wire[15:0]  rdaddress1;
		 wire[16:0]  rdaddress2;
		 wire[15:0]  rdaddress3;
		 wire[15:0]  rdaddress4;
		 wire[15:0]  rdaddress5;
		 wire[9:0]  hcount;
		 wire[9:0]  vcount;
		 
		
		assign  rdaddress1=(cnt_h==0) ? (vcount*640+hcount) :0 ;
		assign  rdaddress2=(cnt_h==1) ? ((vcount-96)*640+hcount) :0 ;
		assign  rdaddress3=(cnt_h==2) ? ((vcount-96*2)*640+hcount ) :0 ;
		assign  rdaddress4=(cnt_h==3) ? ((vcount-96*3)*640+hcount) :0 ;
		assign  rdaddress5=(cnt_h==4) ? ((vcount-96*4)*640+hcount ) :0 ;
		
		
	   assign  wraddress1=(wren1) ? (address ) :0 ;
		assign  wraddress2=(wren2) ? ((address-640*96)) :0 ;
		assign  wraddress3=(wren3) ? ((address-640*96*2)) :0 ;
		assign  wraddress4=(wren4) ? ((address-640*96*3)) :0 ;
		assign  wraddress5=(wren5) ? ((address-640*96*4)) :0 ;
	wire  [9:0]ram_in_data;
assign 	ram_in_data={cmos_frame_data[15:13],cmos_frame_data[10:7],cmos_frame_data[4:2]};
		
//0-96  RGB 343
RAM1 u_RAM1 (
    .data       (ram_in_data),   // 写入数据 → 连接外部写数据信号
    .rdaddress  (rdaddress1),   // 读地址 → 连接外部读地址信号
    .rdclock    (clk_vga),        // 读时钟 → 连接外部读时钟
    .wraddress  (wraddress1),   // 写地址 → 连接外部写地址信号
    .wrclock    (cmos_pclk),        // 写时钟 → 连接外部写时钟
    .wren       (wren1),      // 写使能 → 连接外部写使能
	 .rden           (cnt_h==0),
    .q          (q1)    // 读出数据 → 连接外部读数据输出
);

RAM1 u_RAM2 (
    .data       (ram_in_data),   // 写入数据 → 连接外部写数据信号
    .rdaddress  (rdaddress2),   // 读地址 → 连接外部读地址信号
    .rdclock    (clk_vga),        // 读时钟 → 连接外部读时钟
    .wraddress  (wraddress2),   // 写地址 → 连接外部写地址信号
    .wrclock    (cmos_pclk),        // 写时钟 → 连接外部写时钟
    .wren       (wren2),      // 写使能 → 连接外部写使能
	 .rden           (cnt_h==1),
    .q          (q2)    // 读出数据 → 连接外部读数据输出
);


RAM1 u_RAM3 (
    .data       (ram_in_data),   // 写入数据 → 连接外部写数据信号
    .rdaddress  (rdaddress3),   // 读地址 → 连接外部读地址信号
    .rdclock    (clk_vga),        // 读时钟 → 连接外部读时钟
    .wraddress  (wraddress3),   // 写地址 → 连接外部写地址信号
    .wrclock    (cmos_pclk),        // 写时钟 → 连接外部写时钟
    .wren       (wren3),      // 写使能 → 连接外部写使能
	 .rden           (cnt_h==2),
    .q          (q3)    // 读出数据 → 连接外部读数据输出
);


RAM1 u_RAM4 (
    .data       (ram_in_data),   // 写入数据 → 连接外部写数据信号
    .rdaddress  (rdaddress4),   // 读地址 → 连接外部读地址信号
    .rdclock    (clk_vga),        // 读时钟 → 连接外部读时钟
    .wraddress  (wraddress4),   // 写地址 → 连接外部写地址信号
    .wrclock    (cmos_pclk),        // 写时钟 → 连接外部写时钟
    .wren       (wren4),      // 写使能 → 连接外部写使能
	 .rden           (cnt_h==3),
    .q          (q4)    // 读出数据 → 连接外部读数据输出
);

RAM1 u_RAM5 (
    .data       (ram_in_data),   // 写入数据 → 连接外部写数据信号
    .rdaddress  (rdaddress5),   // 读地址 → 连接外部读地址信号
    .rdclock    (clk_vga),        // 读时钟 → 连接外部读时钟
    .wraddress  (wraddress5),   // 写地址 → 连接外部写地址信号
    .wrclock    (cmos_pclk),        // 写时钟 → 连接外部写时钟
    .wren       (wren5),      // 写使能 → 连接外部写使能
	 .rden           (cnt_h==4),
    .q          (q5)    // 读出数据 → 连接外部读数据输出
);



 dulianjian dulianjian0(//两个消抖模块进行连接
		.clk(clk),
		.rst(reset_n),
		.keyin(keyin),
		.keyflag(keyflag0),
		.keystate(keystate0)
	);
	



always@(posedge clk or negedge reset_n)
if(!reset_n)
   ctrl<=0;
	else if(keyflag0 && !keystate0)
	ctrl<=~ctrl;
	
always@(*)
if(!reset_n)
   cnt_h<=5;
else if(vcount>=0 &&  vcount<=95)
   cnt_h<=0;
else if(vcount>=96*1 &&  vcount<=96*2-1)
   cnt_h<=1;
else if(vcount>=96*2 &&  vcount<=96*3-1)
   cnt_h<=2;
else if(vcount>=96*3 &&  vcount<=96*4-1)
   cnt_h<=3;
else if((vcount==479) &&  (hcount==639) )
     cnt_h<=5;
else if(vcount>=96*4 &&  vcount<=96*5-1)
   cnt_h<=4;
	
always@(*)
if(!reset_n)
   vga_data_in<=0;
else 
  begin
  case(cnt_h)
   3'd0:  vga_data_in <=q1;
	3'd1:   vga_data_in <=q2;
	3'd2:  vga_data_in <=q3;
	3'd3:  vga_data_in <=q4;
	3'd4:  vga_data_in <=q5;
	 endcase
end

//
//RGB 343  10
//VGA
	VGA_CTRL_640_480_24bit VGA_CTRL(
		.Clk25M(clk_vga),	//系统输入时钟25MHZ
		.Rst_n(reset_n),	//复位输入，低电平复位
		.data_in({vga_data_in[9:7],5'd0,vga_data_in[6:3],4'd0,vga_data_in[2:0],5'd0}),	//待显示数据
		.hcount(hcount),		//VGA行扫描计数器
		.vcount(vcount),		//VGA场扫描计数器
		.VGA_RGB(VGA_RGB),	//VGA数据输出
		.VGA_HS(lcd_pre_hs),		//VGA行同步信号
		.VGA_VS(lcd_pre_vs),		//VGA场同步信号
		.VGA_BLANK(VGA_BLANK),
		.VGA_DCLK(VGA_CLK1),
		.dat_act(vga_data_req),
		.VGA_CLKEN(VGA_CLKEN)
	);
	
	  
 VIP_Sobel_Edge_Detector  VIP_Sobel_Edge_Detector1
(
	//global clock
.			clk(clk_vga),  				//cmos video pixel clock
.			rst_n(reset_n),				//global reset
.			per_frame_vsync(lcd_pre_vs),	//Prepared Image data vsync valid signal
.			per_frame_href(lcd_pre_hs),		//Prepared Image data href vaild  signal
.			per_frame_clken(VGA_CLKEN),	//Prepared Image data output/capture enable clock
.		   per_img_Y(VGA_RGB[7:0]),			//Prepared Image brightness input
			.	post_frame_vsync(lcd_post_vs),	//Processed Image data vsync valid signal
			.	post_frame_href(lcd_post_hs),	//Processed Image data href vaild  signal
			.	post_frame_clken(lcd_post_en),	//Processed Image data output/capture enable clock
			.	post_img_Bit(lcd_post_rgb)		//Processed Image Bit flag outout(1: Value, 0:inValid)
);
/*
RGB_Ycbcr RGB_Ycbcr1(
  .clk(clk_vga),
  .i_r_8b(VGA_RGB[23:16]),
  .i_g_8b(VGA_RGB[15:8]),
  .i_b_8b(VGA_RGB[7:0]),
  .i_h_sync(lcd_pre_hs),
  .i_v_sync(lcd_pre_vs),
  .i_data_en(VGA_CLKEN),
  .o_y_8b(lcd_post_rgb),
  .o_cb_8b(),
  .o_cr_8b(),
  .o_h_sync(lcd_post_hs),
  .o_v_sync(lcd_post_vs),
  .o_data_en(lcd_post_en)
);

*/

always@(posedge clk_vga or negedge reset_n)
if(!reset_n)
   begin
	 VGA_BLANK_N	<=VGA_BLANK;
	 VGA_HSYNC	    <=lcd_pre_hs;
	 VGA_VSYNC	    <=lcd_pre_vs;
    VGA_RED		<=VGA_RGB[23:16];
	 VGA_GREEN		<=VGA_RGB[15:8];
	 VGA_BLUE		<=VGA_RGB[7:0];
	 end
	else if(ctrl==0)
   begin
	 VGA_BLANK_N	<=VGA_BLANK;
	 VGA_HSYNC	    <=lcd_pre_hs;
	 VGA_VSYNC	    <=lcd_pre_vs;
    VGA_RED		<=VGA_RGB[23:16];
	 VGA_GREEN		<=VGA_RGB[15:8];
	 VGA_BLUE		<=VGA_RGB[7:0];
	end
   else
	   begin
		VGA_BLANK_N	<=1;
	 VGA_HSYNC	    <=lcd_post_hs;
	 VGA_VSYNC	    <=lcd_post_vs;
	 VGA_RED		<=lcd_post_rgb[7:0];
	 VGA_GREEN		<=lcd_post_rgb[7:0];
	 VGA_BLUE		<=lcd_post_rgb[7:0];
		end

	
endmodule
