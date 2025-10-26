
## RGB LEDs
set_property -dict {PACKAGE_PIN J15 IOSTANDARD LVCMOS33} [get_ports cout]

## Configuration options, can be used for all designs
set_property BITSTREAM.CONFIG.CONFIGRATE 50 [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property CFGBVS VCCO [current_design]
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
set_property CONFIG_MODE SPIx4 [current_design]


set_property INTERNAL_VREF 0.675 [get_iobanks 34]

set_property IOSTANDARD LVCMOS33 [get_ports {A[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {A[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {B[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {B[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {B[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {B[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sum[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sum[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sum[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sum[0]}]
set_property PACKAGE_PIN E18 [get_ports {sum[0]}]
set_property PACKAGE_PIN F13 [get_ports {sum[1]}]
set_property PACKAGE_PIN E13 [get_ports {sum[2]}]
set_property PACKAGE_PIN H15 [get_ports {sum[3]}]
set_property PACKAGE_PIN G15 [get_ports {B[0]}]
set_property PACKAGE_PIN K16 [get_ports {B[1]}]
set_property PACKAGE_PIN J16 [get_ports {B[2]}]
set_property PACKAGE_PIN H13 [get_ports {B[3]}]
set_property PACKAGE_PIN H14 [get_ports {A[0]}]
set_property PACKAGE_PIN H18 [get_ports {A[1]}]
set_property PACKAGE_PIN G18 [get_ports {A[2]}]
set_property PACKAGE_PIN M5 [get_ports {A[3]}]
set_property IOSTANDARD SSTL135 [get_ports {A[3]}]

set_property IOSTANDARD LVCMOS33 [get_ports tx]
set_property PACKAGE_PIN R12 [get_ports tx]
set_property IOSTANDARD SSTL135 [get_ports clk]
set_property PACKAGE_PIN R2 [get_ports clk]
create_clock -period 10.000 -name sys_clk_pin -waveform {0.000 5.000} -add [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports {A[2]}]

## Reset Button (active-low)
set_property PACKAGE_PIN C18 [get_ports reset_n]
set_property IOSTANDARD LVCMOS33 [get_ports reset_n]


