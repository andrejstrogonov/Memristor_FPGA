#############################################
#	Synopsys Design Constraints (SDC)
#	For FPGA fabric 
#	Description: Constrain timing of Switch Block sb_1__15_ for PnR
#	Author: Xifan TANG 
#	Organization: University of Utah 
#	Date: Wed Dec  2 12:19:58 2026
#############################################

#############################################
#	Define time unit 
#############################################
set_units -time s

set_max_delay -from fpga_top/sb_1__15_/right_top_grid_bottom_width_0_height_0_subtile_0__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_right_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/right_top_grid_bottom_width_0_height_0_subtile_4__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_right_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/right_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_[0] -to fpga_top/sb_1__15_/chanx_right_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[2] -to fpga_top/sb_1__15_/chanx_right_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[6] -to fpga_top/sb_1__15_/chanx_right_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[10] -to fpga_top/sb_1__15_/chanx_right_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[14] -to fpga_top/sb_1__15_/chanx_right_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[0] -to fpga_top/sb_1__15_/chanx_right_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[5] -to fpga_top/sb_1__15_/chanx_right_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[10] -to fpga_top/sb_1__15_/chanx_right_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/right_top_grid_bottom_width_0_height_0_subtile_1__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_right_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/right_top_grid_bottom_width_0_height_0_subtile_5__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_right_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[1] -to fpga_top/sb_1__15_/chanx_right_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[5] -to fpga_top/sb_1__15_/chanx_right_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[9] -to fpga_top/sb_1__15_/chanx_right_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[13] -to fpga_top/sb_1__15_/chanx_right_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[1] -to fpga_top/sb_1__15_/chanx_right_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[6] -to fpga_top/sb_1__15_/chanx_right_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[12] -to fpga_top/sb_1__15_/chanx_right_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/right_top_grid_bottom_width_0_height_0_subtile_2__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_right_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/right_top_grid_bottom_width_0_height_0_subtile_6__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_right_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[0] -to fpga_top/sb_1__15_/chanx_right_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[4] -to fpga_top/sb_1__15_/chanx_right_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[8] -to fpga_top/sb_1__15_/chanx_right_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[12] -to fpga_top/sb_1__15_/chanx_right_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[2] -to fpga_top/sb_1__15_/chanx_right_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[8] -to fpga_top/sb_1__15_/chanx_right_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[13] -to fpga_top/sb_1__15_/chanx_right_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/right_top_grid_bottom_width_0_height_0_subtile_3__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_right_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/right_top_grid_bottom_width_0_height_0_subtile_7__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_right_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[3] -to fpga_top/sb_1__15_/chanx_right_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[7] -to fpga_top/sb_1__15_/chanx_right_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[11] -to fpga_top/sb_1__15_/chanx_right_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[15] -to fpga_top/sb_1__15_/chanx_right_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[4] -to fpga_top/sb_1__15_/chanx_right_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[9] -to fpga_top/sb_1__15_/chanx_right_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[14] -to fpga_top/sb_1__15_/chanx_right_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/bottom_right_grid_left_width_0_height_0_subtile_0__pin_O_1_[0] -to fpga_top/sb_1__15_/chany_bottom_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[1] -to fpga_top/sb_1__15_/chany_bottom_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[7] -to fpga_top/sb_1__15_/chany_bottom_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/bottom_left_grid_right_width_0_height_0_subtile_0__pin_O_3_[0] -to fpga_top/sb_1__15_/chany_bottom_out[1] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[2] -to fpga_top/sb_1__15_/chany_bottom_out[1] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[11] -to fpga_top/sb_1__15_/chany_bottom_out[1] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[4] -to fpga_top/sb_1__15_/chany_bottom_out[2] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[15] -to fpga_top/sb_1__15_/chany_bottom_out[2] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[14] -to fpga_top/sb_1__15_/chany_bottom_out[3] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[5] -to fpga_top/sb_1__15_/chany_bottom_out[3] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[13] -to fpga_top/sb_1__15_/chany_bottom_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[6] -to fpga_top/sb_1__15_/chany_bottom_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[12] -to fpga_top/sb_1__15_/chany_bottom_out[5] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[8] -to fpga_top/sb_1__15_/chany_bottom_out[5] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[10] -to fpga_top/sb_1__15_/chany_bottom_out[6] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[9] -to fpga_top/sb_1__15_/chany_bottom_out[6] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[9] -to fpga_top/sb_1__15_/chany_bottom_out[7] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[10] -to fpga_top/sb_1__15_/chany_bottom_out[7] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[8] -to fpga_top/sb_1__15_/chany_bottom_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/bottom_right_grid_left_width_0_height_0_subtile_0__pin_O_1_[0] -to fpga_top/sb_1__15_/chany_bottom_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[12] -to fpga_top/sb_1__15_/chany_bottom_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[6] -to fpga_top/sb_1__15_/chany_bottom_out[9] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[13] -to fpga_top/sb_1__15_/chany_bottom_out[9] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[5] -to fpga_top/sb_1__15_/chany_bottom_out[10] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[14] -to fpga_top/sb_1__15_/chany_bottom_out[10] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[4] -to fpga_top/sb_1__15_/chany_bottom_out[11] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[15] -to fpga_top/sb_1__15_/chany_bottom_out[11] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[2] -to fpga_top/sb_1__15_/chany_bottom_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[11] -to fpga_top/sb_1__15_/chany_bottom_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[1] -to fpga_top/sb_1__15_/chany_bottom_out[13] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[7] -to fpga_top/sb_1__15_/chany_bottom_out[13] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[0] -to fpga_top/sb_1__15_/chany_bottom_out[14] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[3] -to fpga_top/sb_1__15_/chany_bottom_out[14] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[0] -to fpga_top/sb_1__15_/chany_bottom_out[15] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_left_in[3] -to fpga_top/sb_1__15_/chany_bottom_out[15] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[0] -to fpga_top/sb_1__15_/chanx_left_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[5] -to fpga_top/sb_1__15_/chanx_left_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[10] -to fpga_top/sb_1__15_/chanx_left_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[3] -to fpga_top/sb_1__15_/chanx_left_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[7] -to fpga_top/sb_1__15_/chanx_left_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[11] -to fpga_top/sb_1__15_/chanx_left_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[15] -to fpga_top/sb_1__15_/chanx_left_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/left_top_grid_bottom_width_0_height_0_subtile_0__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_left_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/left_top_grid_bottom_width_0_height_0_subtile_4__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_left_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/left_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_[0] -to fpga_top/sb_1__15_/chanx_left_out[0] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[1] -to fpga_top/sb_1__15_/chanx_left_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[6] -to fpga_top/sb_1__15_/chanx_left_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[12] -to fpga_top/sb_1__15_/chanx_left_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[0] -to fpga_top/sb_1__15_/chanx_left_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[4] -to fpga_top/sb_1__15_/chanx_left_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[8] -to fpga_top/sb_1__15_/chanx_left_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[12] -to fpga_top/sb_1__15_/chanx_left_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/left_top_grid_bottom_width_0_height_0_subtile_1__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_left_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/left_top_grid_bottom_width_0_height_0_subtile_5__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_left_out[4] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[2] -to fpga_top/sb_1__15_/chanx_left_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[8] -to fpga_top/sb_1__15_/chanx_left_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[13] -to fpga_top/sb_1__15_/chanx_left_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[1] -to fpga_top/sb_1__15_/chanx_left_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[5] -to fpga_top/sb_1__15_/chanx_left_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[9] -to fpga_top/sb_1__15_/chanx_left_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[13] -to fpga_top/sb_1__15_/chanx_left_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/left_top_grid_bottom_width_0_height_0_subtile_2__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_left_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/left_top_grid_bottom_width_0_height_0_subtile_6__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_left_out[8] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[4] -to fpga_top/sb_1__15_/chanx_left_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[9] -to fpga_top/sb_1__15_/chanx_left_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chanx_right_in[14] -to fpga_top/sb_1__15_/chanx_left_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[2] -to fpga_top/sb_1__15_/chanx_left_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[6] -to fpga_top/sb_1__15_/chanx_left_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[10] -to fpga_top/sb_1__15_/chanx_left_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/chany_bottom_in[14] -to fpga_top/sb_1__15_/chanx_left_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/left_top_grid_bottom_width_0_height_0_subtile_3__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_left_out[12] 3.399999726e-11
set_max_delay -from fpga_top/sb_1__15_/left_top_grid_bottom_width_0_height_0_subtile_7__pin_inpad_0_[0] -to fpga_top/sb_1__15_/chanx_left_out[12] 3.399999726e-11
