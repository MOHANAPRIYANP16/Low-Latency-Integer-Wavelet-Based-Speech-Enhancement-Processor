###############################################################################
# Created by write_sdc
###############################################################################
current_design speechasic
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name clk -period 83.3330 [get_ports {clk}]
set_clock_transition 0.1500 [get_clocks {clk}]
set_clock_uncertainty -setup 1.0000 clk
set_clock_uncertainty -hold 0.3000 clk
set_propagated_clock [get_clocks {clk}]
set_output_delay 0.0000 -clock [get_clocks {clk}] -min -add_delay [get_ports {audio_l_pwm}]
set_output_delay 16.6666 -clock [get_clocks {clk}] -max -add_delay [get_ports {audio_l_pwm}]
set_output_delay 0.0000 -clock [get_clocks {clk}] -min -add_delay [get_ports {audio_r_pwm}]
set_output_delay 16.6666 -clock [get_clocks {clk}] -max -add_delay [get_ports {audio_r_pwm}]
set_output_delay 0.0000 -clock [get_clocks {clk}] -min -add_delay [get_ports {bclk}]
set_output_delay 16.6666 -clock [get_clocks {clk}] -max -add_delay [get_ports {bclk}]
set_output_delay 0.0000 -clock [get_clocks {clk}] -min -add_delay [get_ports {sd_out}]
set_output_delay 16.6666 -clock [get_clocks {clk}] -max -add_delay [get_ports {sd_out}]
set_output_delay 0.0000 -clock [get_clocks {clk}] -min -add_delay [get_ports {status_led}]
set_output_delay 16.6666 -clock [get_clocks {clk}] -max -add_delay [get_ports {status_led}]
set_output_delay 0.0000 -clock [get_clocks {clk}] -min -add_delay [get_ports {test_done}]
set_output_delay 16.6666 -clock [get_clocks {clk}] -max -add_delay [get_ports {test_done}]
set_output_delay 0.0000 -clock [get_clocks {clk}] -min -add_delay [get_ports {test_pass}]
set_output_delay 16.6666 -clock [get_clocks {clk}] -max -add_delay [get_ports {test_pass}]
set_output_delay 0.0000 -clock [get_clocks {clk}] -min -add_delay [get_ports {test_so}]
set_output_delay 16.6666 -clock [get_clocks {clk}] -max -add_delay [get_ports {test_so}]
set_output_delay 0.0000 -clock [get_clocks {clk}] -min -add_delay [get_ports {ws}]
set_output_delay 16.6666 -clock [get_clocks {clk}] -max -add_delay [get_ports {ws}]
set_false_path\
    -from [list [get_ports {bypass}]\
           [get_ports {rst_n}]\
           [get_ports {sd_in}]\
           [get_ports {soft_hard}]\
           [get_ports {test_en}]\
           [get_ports {thr_sel[0]}]\
           [get_ports {thr_sel[1]}]\
           [get_ports {thr_sel[2]}]]
###############################################################################
# Environment
###############################################################################
set_load -pin_load 0.0334 [get_ports {audio_l_pwm}]
set_load -pin_load 0.0334 [get_ports {audio_r_pwm}]
set_load -pin_load 0.0334 [get_ports {bclk}]
set_load -pin_load 0.0334 [get_ports {sd_out}]
set_load -pin_load 0.0334 [get_ports {status_led}]
set_load -pin_load 0.0334 [get_ports {test_done}]
set_load -pin_load 0.0334 [get_ports {test_pass}]
set_load -pin_load 0.0334 [get_ports {test_so}]
set_load -pin_load 0.0334 [get_ports {ws}]
set_driving_cell -lib_cell INVR00 -pin {IN1} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {bypass}]
set_driving_cell -lib_cell BUFF00 -pin {IN1} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {clk}]
set_driving_cell -lib_cell INVR00 -pin {IN1} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {rst_n}]
set_driving_cell -lib_cell INVR00 -pin {IN1} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {sd_in}]
set_driving_cell -lib_cell INVR00 -pin {IN1} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {soft_hard}]
set_driving_cell -lib_cell INVR00 -pin {IN1} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {test_en}]
set_driving_cell -lib_cell INVR00 -pin {IN1} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {thr_sel[2]}]
set_driving_cell -lib_cell INVR00 -pin {IN1} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {thr_sel[1]}]
set_driving_cell -lib_cell INVR00 -pin {IN1} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {thr_sel[0]}]
###############################################################################
# Design Rules
###############################################################################
set_max_fanout 10.0000 [current_design]
