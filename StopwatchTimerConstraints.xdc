set_property PACKAGE_PIN W5 [get_ports CLK]
set_property IOSTANDARD LVCMOS33 [get_ports CLK]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports CLK]

set_property PACKAGE_PIN U18 [get_ports START_STOP]
set_property IOSTANDARD LVCMOS33 [get_ports START_STOP]

set_property PACKAGE_PIN T18 [get_ports RESET]
set_property IOSTANDARD LVCMOS33 [get_ports RESET]



set_property PACKAGE_PIN V17 [get_ports {mode[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {mode[0]}]

set_property PACKAGE_PIN V16 [get_ports {mode[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {mode[1]}]



set_property PACKAGE_PIN R2 [get_ports {counterload[15]}]
set_property IOSTANDARD LVCMOS33 [get_ports {counterload[15]}]

set_property PACKAGE_PIN T1 [get_ports {counterload[14]}]
set_property IOSTANDARD LVCMOS33 [get_ports {counterload[14]}]

set_property PACKAGE_PIN U1 [get_ports {counterload[13]}]
set_property IOSTANDARD LVCMOS33 [get_ports {counterload[13]}]

set_property PACKAGE_PIN W2 [get_ports {counterload[12]}]
set_property IOSTANDARD LVCMOS33 [get_ports {counterload[12]}]

set_property PACKAGE_PIN R3 [get_ports {counterload[11]}]
set_property IOSTANDARD LVCMOS33 [get_ports {counterload[11]}]

set_property PACKAGE_PIN T2 [get_ports {counterload[10]}]
set_property IOSTANDARD LVCMOS33 [get_ports {counterload[10]}]

set_property PACKAGE_PIN T3 [get_ports {counterload[9]}]
set_property IOSTANDARD LVCMOS33 [get_ports {counterload[9]}]

set_property PACKAGE_PIN V2 [get_ports {counterload[8]}]
set_property IOSTANDARD LVCMOS33 [get_ports {counterload[8]}]




set_property PACKAGE_PIN W7 [get_ports {segments[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {segments[6]}]

set_property PACKAGE_PIN W6 [get_ports {segments[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {segments[5]}]

set_property PACKAGE_PIN U8 [get_ports {segments[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {segments[4]}]

set_property PACKAGE_PIN V8 [get_ports {segments[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {segments[3]}]

set_property PACKAGE_PIN U5 [get_ports {segments[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {segments[2]}]

set_property PACKAGE_PIN V5 [get_ports {segments[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {segments[1]}]

set_property PACKAGE_PIN U7 [get_ports {segments[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {segments[0]}]



set_property PACKAGE_PIN V7 [get_ports decimal]
set_property IOSTANDARD LVCMOS33 [get_ports decimal]



set_property PACKAGE_PIN U2 [get_ports {digit[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digit[0]}]

set_property PACKAGE_PIN U4 [get_ports {digit[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digit[1]}]

set_property PACKAGE_PIN V4 [get_ports {digit[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digit[2]}]

set_property PACKAGE_PIN W4 [get_ports {digit[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digit[3]}]