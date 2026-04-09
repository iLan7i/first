onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/iBmpFileId
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/oBmpFileId
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/oTxtFileId
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/iIndex
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/pixel_index
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/iCode
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/vip_vsync_r
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/iBmpWidth
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/iBmpHight
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/iBmpSize
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/iDataStartIndex
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/rBmpWord
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/pixel_data
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/rst_n
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/flag
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/frame_count
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/max_frames
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/file_id
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/cmos_vsync
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/cmos_href
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/cmos_clken
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/post_img_Bit
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/cmos_data
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/cmos_index
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/hcnt
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/vcnt
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/cmos_vsync_r
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/frame_valid_ahead
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/cmos_href_r
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/x_pos
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/y_pos
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} /bmp_sim_tb/u_ov7670_RAM_VGA/clk_vga
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} /bmp_sim_tb/u_ov7670_RAM_VGA/clk_cmos
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/per_frame_vsync
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/per_frame_href
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/per_frame_clken
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/per_img_red
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/per_img_green
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/per_img_blue
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/post1_frame_vsync
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/post1_frame_href
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/post1_frame_clken
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/post0_img_Y
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/post0_img_Cb
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/post0_img_Cr
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/TFT_rgb
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/vip_out_frame_vsync
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/vip_out_frame_href
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/vip_out_frame_clken
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/vip_out_img_R
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/vip_out_img_G
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/vip_out_img_B
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/vip_cnt
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/x_pos1
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/y_pos1
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} /bmp_sim_tb/u_ov7670_RAM_VGA/cnt_h
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cnt_h
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/vip_out_en
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/enable
add wave -noupdate -expand -label sim:/bmp_sim_tb/Group1 -group {Region: sim:/bmp_sim_tb} -radix unsigned /bmp_sim_tb/cnt
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/reset_n
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/VGA_BLANK_N
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/VGA_HSYNC
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/VGA_VSYNC
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/VGA_RED
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/VGA_GREEN
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/VGA_BLUE
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/keyin
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/VGA_CLKEN
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cmos_sclk
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cmos_sdat
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cmos_vsync
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cmos_href
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cmos_data
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cmos_rst_n
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cmos_pwdn
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cmos_frame_vsync
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cmos_frame_href
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cmos_frame_data
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cmos_frame_clken
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cmos_fps_rate
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cmos_vsync_begin
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cnt
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/Init_en
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/Init_done
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cmos_vsync_end
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/address
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/vga_data_in
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/state
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/q1
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/q2
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/q3
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/q4
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/q5
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/lcd_pre_hs
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/lcd_pre_vs
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/lcd_post_blank
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/lcd_post_sync
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/lcd_post_hs
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/lcd_post_vs
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/lcd_post_en
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/lcd_post_rgb
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/ctrl
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/keyflag0
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/keyflag1
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/o_y_8b
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/o_cb_8b
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/o_cr_8b
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/TFT_rgb
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/o_h_sync
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/o_v_sync
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/o_data_en
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/VGA_RGB
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cnt1_v
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/cnt1_h
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/wren1
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/wren2
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/wren3
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/wren4
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/wren5
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/wraddress1
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/wraddress2
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/wraddress3
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/wraddress4
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/wraddress5
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/rdaddress1
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/rdaddress2
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/rdaddress3
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/rdaddress4
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/rdaddress5
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/hcount
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/vcount
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/ram_in_data
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/keystate0
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/VGA_BLANK
add wave -noupdate -expand -label sim:/bmp_sim_tb/u_ov7670_RAM_VGA/Group1 -group {Region: sim:/bmp_sim_tb/u_ov7670_RAM_VGA} -radix unsigned /bmp_sim_tb/u_ov7670_RAM_VGA/vga_data_req
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {936300000 ps} 0} {{Cursor 2} {936280000 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 333
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {936253224 ps} {936554751 ps}
