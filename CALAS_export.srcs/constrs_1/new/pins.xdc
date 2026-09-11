## Clock signal (125 MHz)
set_property -dict { PACKAGE_PIN H16   IOSTANDARD LVCMOS33 } [get_ports { sys_clock }];
#create_clock -name sys_clk_pin -period 8.00 -waveform {0 4} [get_ports { sys_clock }];

## Reset Button (Active-low using BTN0)
set_property -dict { PACKAGE_PIN D19   IOSTANDARD LVCMOS33 } [get_ports { reset_rtl }];

## LEDs (gpio_o)
set_property -dict { PACKAGE_PIN R14   IOSTANDARD LVCMOS33 } [get_ports { gpio_o_0[0] }]; # LD0

## UART (PMOD JA Header Pins)
set_property -dict { PACKAGE_PIN B19   IOSTANDARD LVCMOS33 } [get_ports { uart0_txd_o_0 }];
set_property -dict { PACKAGE_PIN A20   IOSTANDARD LVCMOS33 } [get_ports { uart0_rxd_i_0 }];

## debug reset
set_property -dict { PACKAGE_PIN M14   IOSTANDARD LVCMOS33 } [get_ports { throwaway_reset[0] }]; # LD3