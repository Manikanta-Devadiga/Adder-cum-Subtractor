###############################################################################
# Created by write_sdc
###############################################################################
current_design adder_subtractor
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name core_clock -period 1.3929 
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in1[0]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in1[1]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in1[2]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in1[3]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in1[4]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in1[5]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in1[6]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in1[7]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in2[0]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in2[1]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in2[2]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in2[3]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in2[4]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in2[5]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in2[6]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {in2[7]}]
set_input_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {operation}]
set_output_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {cout}]
set_output_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[0]}]
set_output_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[1]}]
set_output_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[2]}]
set_output_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[3]}]
set_output_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[4]}]
set_output_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[5]}]
set_output_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[6]}]
set_output_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[7]}]
set_output_delay 0.5000 -clock [get_clocks {core_clock}] -add_delay [get_ports {overflow}]
###############################################################################
# Environment
###############################################################################
###############################################################################
# Design Rules
###############################################################################
