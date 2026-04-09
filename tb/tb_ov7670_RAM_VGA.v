`timescale 1ns / 1ps

// OV7670 640x480分辨率 测试激励
module tb_ov7670_RAM_VGA;

// ====================== 信号声明 ======================
// 时钟和复位
reg         clk;            // 系统时钟50MHz
reg         reset_n;        // 低电平复位

// OV7670摄像头接口
wire        cmos_sclk;      // 摄像头I2C时钟
wire        cmos_sdat;      // 摄像头I2C数据
reg         cmos_vsync;     // 摄像头场同步信号（高电平有效）
reg         cmos_href;      // 摄像头行参考信号（高电平有效）
wire         cmos_pclk;      // 摄像头像素时钟25MHz
wire        cmos_xclk;      // 摄像头系统时钟
reg   [7:0] cmos_data;      // 摄像头像素数据
wire        cmos_rst_n;     // 摄像头复位信号
wire        cmos_pwdn;      // 摄像头掉电控制

// VGA接口 (640x480@60Hz，VGA时钟25MHz)
wire        VGA_CLK;        // VGA时钟
wire        VGA_BLANK_N;    // VGA有效显示信号
wire        VGA_HSYNC;      // VGA行同步
wire        VGA_VSYNC;      // VGA场同步
wire  [7:0] VGA_RED;        // VGA红色分量
wire  [7:0] VGA_GREEN;      // VGA绿色分量
wire  [7:0] VGA_BLUE;       // VGA蓝色分量

// I2C模拟双向信号处理
reg         sdat_out;       // 模拟I2C数据输出
reg         sdat_dir;       // I2C数据方向: 1=输出, 0=输入
assign      cmos_sdat = sdat_dir ? sdat_out : 1'bz;

// ====================== 实例化被测模块 ======================
ov7670_RAM_VGA u_ov7670_RAM_VGA (
    .clk            (clk),
    .reset_n        (reset_n),
    
   /* .cmos_sclk      (cmos_sclk),
    .cmos_sdat      (cmos_sdat),
    .cmos_vsync     (cmos_vsync),
    .cmos_href      (cmos_href),
    .cmos_pclk      (cmos_pclk),
    .cmos_xclk      (cmos_xclk),
    .cmos_data      (cmos_data),
    .cmos_rst_n     (cmos_rst_n),
    .cmos_pwdn      (cmos_pwdn),
    */
    .VGA_CLK        (VGA_CLK),
    .VGA_BLANK_N    (VGA_BLANK_N),
    .VGA_HSYNC      (VGA_HSYNC),
    .VGA_VSYNC      (VGA_VSYNC),
    .VGA_RED        (VGA_RED),
    .VGA_GREEN      (VGA_GREEN),
    .VGA_BLUE       (VGA_BLUE)
);

// ====================== 时钟生成 ======================
// 50MHz系统时钟 (周期20ns)
initial begin
    clk = 1'b0;
    forever #10 clk = ~clk;
end

// OV7670像素时钟 25MHz (周期40ns)

 assign  cmos_pclk = cmos_xclk;


// ====================== 复位和主测试流程 ======================
initial begin
    // 初始化所有信号
    reset_n     = 1'b0;      // 初始复位
    cmos_vsync  = 1'b0;
    cmos_href   = 1'b0;
    cmos_data   = 8'h00;
    sdat_out    = 1'b1;
    sdat_dir    = 1'b0;      // I2C默认输入方向
    
    // 复位保持100ns
    #100;
    reset_n = 1'b1;
    $display("复位释放，等待I2C配置摄像头...");
    
    // 等待I2C配置完成 (OV7670配置约需几十ms，仿真中缩短为100us)
    #100000;  
    $display("I2C配置完成，开始输出640x480图像数据...");
    
    // 持续模拟3帧640x480图像 (验证帧缓存和VGA刷新)
    repeat(3) begin
        simulate_640x480_frame();
        $display("第%0d帧图像输出完成", $realtime/1000000);
    end
    
    // 仿真结束
    #1000000;
    $display("640x480分辨率仿真结束");
    $finish;
end

// ====================== 核心任务：模拟OV7670 640x480一帧数据 ======================
task simulate_640x480_frame;
    integer row_cnt;    // 行计数器
    integer pixel_cnt;  // 像素计数器
begin
    // 1. 场同步信号 (VSYNC)：帧起始拉高，持续10个像素时钟
    cmos_vsync = 1'b1;
    #(40*10);  // 40ns * 10 = 400ns
    cmos_vsync = 1'b0;
    
    // 2. 输出480行有效数据 (OV7670 640x480有效行)
    for(row_cnt = 0; row_cnt < 480; row_cnt = row_cnt + 1) begin
        // 行消隐期 (HREF拉低，持续160个像素时钟)
        cmos_href = 1'b0;
        #(40*160);  // 每行前消隐
        
        // 行有效期 (HREF拉高，输出640个有效像素)
        cmos_href = 1'b1;
        for(pixel_cnt = 0; pixel_cnt < 640; pixel_cnt = pixel_cnt + 1) begin
            @(posedge cmos_pclk);  // 像素时钟上升沿更新数据
            // 生成可识别的测试数据：每行不同底色，列渐变 (便于仿真观察)
            cmos_data = cmos_data+1;
        end
        
        // 行后消隐期 (HREF拉低，持续0个像素时钟，总每行800个时钟)
        cmos_href = 1'b0;
        #(40*0);
    end
    
    // 3. 场消隐期 (45行，每行800个像素时钟)
    cmos_href = 1'b0;
    #(40*800*45);  // 场消隐总时长
end
endtask

// ====================== I2C应答模拟 (可选，增强仿真真实性) ======================
always @(negedge cmos_sclk) begin
    // 模拟OV7670对I2C写操作的ACK应答 (第9个时钟拉低)
    if(sdat_dir == 0) begin  // 仅当I2C为输入方向时应答
        sdat_out = 1'b0;      // ACK: 拉低
        #10;
        sdat_out = 1'b1;      // 恢复高电平
    end
end


endmodule