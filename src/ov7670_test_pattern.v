// 适配simulate_640x480_frame时序的OV7670竖条纹生成模块
// 像素时钟：25MHz（40ns周期），严格对齐原仿真任务时序
module ov7670_test_pattern (
    input           clk_pclk,      // 输入像素时钟（25MHz，40ns周期）
    input           rst_n,         // 异步复位（低有效）
    output reg      ov7670_href,   // OV7670行同步信号（对应cmos_href）
    output reg      ov7670_vsync,  // OV7670场同步信号（对应cmos_vsync）
    output [7:0]    ov7670_data,   // OV7670 8位像素数据（组合逻辑输出）
    output wire      ov7670_pclk    // 输出像素时钟（与输入同步）
);

// -------------------------- 时序参数定义（对齐原仿真任务） --------------------------
localparam PCLK_PERIOD_CNT = 1;    // 像素时钟周期计数基准（1个clk_pclk=40ns）
localparam VSYNC_HIGH_CNT  = 10;   // VSYNC拉高时长：10个像素时钟
localparam H_FRONT_BLANK   = 160;  // 每行前消隐期：160个像素时钟
localparam H_ACTIVE        = 640;  // 每行有效像素：640个
localparam H_BACK_BLANK    = 0;    // 每行后消隐期：0个像素时钟
localparam H_TOTAL         = H_FRONT_BLANK + H_ACTIVE + H_BACK_BLANK; // 800
localparam V_ACTIVE        = 480;  // 场有效行数：480行
localparam V_BLANK         = 45;   // 场消隐期：45行
localparam V_TOTAL         = V_ACTIVE + V_BLANK; // 525（兼容原仿真+VGA标准）
localparam STRIPE_WIDTH    = 30;   // 竖条纹宽度（可配置）

// -------------------------- 内部寄存器/变量 --------------------------
reg [9:0]  h_cnt;               // 行内像素计数器（0~799）
reg [9:0]  v_cnt;               // 场内行计数器（0~524）
reg [7:0]  pixel_data;          // 8位像素数据寄存器（渐变+竖条纹）
reg [9:0]  col_pos;             // 有效列位置（0~639）
wire [7:0] ov7670_data_temp;    // 组合逻辑数据临时信号

// -------------------------- 时钟同步 --------------------------

 assign       ov7670_pclk = clk_pclk; // 输出时钟与输入同步


// -------------------------- 行/场计数器（核心时序对齐） --------------------------
// 行内像素计数器（0~799，对应每行800个像素时钟）
always @(posedge clk_pclk or negedge rst_n) begin
    if(!rst_n) begin
        h_cnt <= 10'd0;
    end else begin
        if(h_cnt == H_TOTAL - 1'b1) begin
            h_cnt <= 10'd0;      // 每行800个时钟，计数清零
        end else begin
            h_cnt <= h_cnt + 1'b1;
        end
    end
end

// 场内行计数器（0~524，对应每帧525行）
always @(posedge clk_pclk or negedge rst_n) begin
    if(!rst_n) begin
        v_cnt <= 10'd0;
    end else begin
        if(h_cnt == H_TOTAL - 1'b1) begin // 行计数满则场计数+1
            if(v_cnt == V_TOTAL - 1'b1) begin
                v_cnt <= 10'd0;
            end else begin
                v_cnt <= v_cnt + 1'b1;
            end
        end
    end
end

// -------------------------- VSYNC生成（对齐原仿真任务：帧起始拉高10个时钟） --------------------------
always @(posedge clk_pclk or negedge rst_n) begin
    if(!rst_n) begin
        ov7670_vsync <= 1'b0;
    end else begin
        // 帧起始（v_cnt=0且h_cnt<10）时VSYNC拉高，持续10个像素时钟
        if(v_cnt == 10'd0 && h_cnt < VSYNC_HIGH_CNT) begin
            ov7670_vsync <= 1'b1;
        end else begin
            ov7670_vsync <= 1'b0;
        end
    end
end

// -------------------------- HREF生成（对齐原仿真任务：前消隐160时钟，有效640时钟） --------------------------
always @(posedge clk_pclk or negedge rst_n) begin
    if(!rst_n) begin
        ov7670_href <= 1'b0;
    end else begin
        // 仅在有效行（v_cnt<480）内生成HREF
        if(v_cnt < V_ACTIVE) begin
            // 前消隐期（h_cnt<160）：HREF低；有效像素期（160≤h_cnt<800）：HREF高
            if(h_cnt >= H_FRONT_BLANK && h_cnt < H_FRONT_BLANK + H_ACTIVE) begin
                ov7670_href <= 1'b1;
            end else begin
                ov7670_href <= 1'b0;
            end
        end else begin
            ov7670_href <= 1'b0; // 场消隐期HREF始终低
        end
    end
end

// -------------------------- 像素数据生成（竖条纹+渐变，对齐原仿真数据逻辑） --------------------------
always @(posedge clk_pclk or negedge rst_n) begin
    if(!rst_n) begin
        pixel_data <= 8'd0;
        col_pos <= 10'd0;
    end else begin
        if(ov7670_href) begin // 仅有效像素期更新数据
            // 计算有效列位置（0~639）
            col_pos = h_cnt - H_FRONT_BLANK;
            // 竖条纹逻辑 + 原仿真的"列渐变"逻辑 
            if((col_pos % STRIPE_WIDTH) == 0) begin
                pixel_data <= pixel_data+10 ; // 渐变+条纹（偶数条纹列渐变）
            end else begin
                pixel_data <= pixel_data;             // 奇数条纹列输出黑色
            end
        end else begin
            pixel_data <= 0; // 消隐期输出黑色
            col_pos <= 10'd0;
        end
    end
end

// 组合逻辑输出数据（避免寄存器直连IO）
assign ov7670_data_temp = pixel_data;
assign ov7670_data = ov7670_data_temp;

endmodule