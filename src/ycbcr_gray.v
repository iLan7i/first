module ycbcr_gray(TFT_rgb,o_y_8b,o_cb_8b,o_cr_8b);
output wire [23:0] TFT_rgb;
input wire[7 : 0] o_y_8b;
input wire[7 : 0] o_cb_8b;
input wire[7 : 0] o_cr_8b;

wire hs;
wire vs;
wire de;

//assign TFT_rgb = {o_y_8b,o_y_8b,o_y_8b}; //Y
//assign TFT_rgb = {o_cr_8b,o_cr_8b,o_cr_8b}; //Y
assign TFT_rgb = {o_cb_8b,o_cb_8b,o_cb_8b}; //Y


endmodule