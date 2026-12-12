current_design speechasic

# Core clock: 12.000 MHz (83.333 ns — closes max_ss_085C_4v50 setup)
create_clock -name clk -period 83.333 [get_ports {clk}]
set_clock_transition 0.1500 [get_clocks {clk}]
set_clock_uncertainty -setup 1.0 [get_clocks {clk}]
set_clock_uncertainty -hold  0.3 [get_clocks {clk}]

# Async inputs go through 2-FF synchronisers on-chip (Spec 10.2)
set_false_path -from [get_ports {rst_n test_en sd_in thr_sel[*] soft_hard bypass}]

# Output timing & external load (20% of 83.333 ns = 16.6666 ns)
set_output_delay 16.6666 -clock [get_clocks {clk}] -max [get_ports {bclk ws sd_out status_led test_done test_pass test_so audio_l_pwm audio_r_pwm}]
set_output_delay 0.0     -clock [get_clocks {clk}] -min -add_delay [get_ports {bclk ws sd_out status_led test_done test_pass test_so audio_l_pwm audio_r_pwm}]
set_load -pin_load 0.0334 [get_ports {bclk ws sd_out status_led test_done test_pass test_so audio_l_pwm audio_r_pwm}]

# Driving cells & design rule limits
set_driving_cell -lib_cell BUFF00 -pin {IN1} -input_transition_rise 0.0 -input_transition_fall 0.0 [get_ports {clk}]
set_driving_cell -lib_cell INVR00 -pin {IN1} -input_transition_rise 0.0 -input_transition_fall 0.0 [get_ports {rst_n test_en sd_in thr_sel[*] soft_hard bypass}]
set_max_fanout 10.0000 [current_design]
