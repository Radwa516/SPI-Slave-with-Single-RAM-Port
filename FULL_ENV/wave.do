onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider SPI_GOLDEN
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/SPI_REF/clk
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/SPI_REF/rst_n
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/SPI_REF/MOSI
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/SPI_REF/SS_n
add wave -noupdate -color Magenta -itemcolor Violet -radix unsigned /SPI_WRAPPER_TOP/REF/SPI_REF/tx_valid
add wave -noupdate -radix unsigned -childformat {{{/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[7]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[6]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[5]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[4]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[3]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[2]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[1]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[0]} -radix unsigned}} -subitemconfig {{/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[7]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[6]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[5]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[4]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[3]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[2]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[1]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/tx_data[0]} {-height 15 -radix unsigned}} /SPI_WRAPPER_TOP/REF/SPI_REF/tx_data
add wave -noupdate -radix unsigned -childformat {{{/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[9]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[8]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[7]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[6]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[5]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[4]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[3]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[2]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[1]} -radix unsigned} {{/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[0]} -radix unsigned}} -subitemconfig {{/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[9]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[8]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[7]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[6]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[5]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[4]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[3]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[2]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[1]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g[0]} {-height 15 -radix unsigned}} /SPI_WRAPPER_TOP/REF/SPI_REF/rx_data_g
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /SPI_WRAPPER_TOP/REF/SPI_REF/rx_valid_g
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/SPI_REF/MISO_g
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/SPI_REF/Current_State
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/SPI_REF/Next_state
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/SPI_REF/counter
add wave -noupdate -divider SPI_DUT
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/SLAVE_instance/MOSI
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/SLAVE_instance/clk
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/SLAVE_instance/rst_n
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/SLAVE_instance/SS_n
add wave -noupdate -color Magenta -radix unsigned /SPI_WRAPPER_TOP/DUT/SLAVE_instance/tx_valid
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/SLAVE_instance/tx_data
add wave -noupdate -radix unsigned -childformat {{{/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[9]} -radix unsigned} {{/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[8]} -radix unsigned} {{/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[7]} -radix unsigned} {{/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[6]} -radix unsigned} {{/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[5]} -radix unsigned} {{/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[4]} -radix unsigned} {{/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[3]} -radix unsigned} {{/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[2]} -radix unsigned} {{/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[1]} -radix unsigned} {{/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[0]} -radix unsigned}} -subitemconfig {{/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[9]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[8]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[7]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[6]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[5]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[4]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[3]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[2]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[1]} {-height 15 -radix unsigned} {/SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data[0]} {-height 15 -radix unsigned}} /SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_data
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /SPI_WRAPPER_TOP/DUT/SLAVE_instance/rx_valid
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/SLAVE_instance/MISO
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/SLAVE_instance/counter
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/SLAVE_instance/received_address
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/SLAVE_instance/cs
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/SLAVE_instance/ns
add wave -noupdate -divider SPI_Wrapper_module
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/SPI_WRAPPER_vif/clk
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/SPI_WRAPPER_vif/rst_n
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/SPI_WRAPPER_vif/MOSI
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /SPI_WRAPPER_TOP/SPI_WRAPPER_vif/SS_n
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/SPI_WRAPPER_vif/MISO
add wave -noupdate -divider WRAPPER_GOLDEN
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/clk
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/rst_n
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/MOSI
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /SPI_WRAPPER_TOP/REF/SS_n
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/MISO_g
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/rx_valid_w
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/tx_valid_w
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/data_inram_outspi
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/data_outram_inspi
add wave -noupdate -divider WRAPPER_DUT
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/MOSI
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /SPI_WRAPPER_TOP/DUT/SS_n
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/clk
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/rst_n
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/MISO
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/rx_data_din
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/rx_valid
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/tx_valid
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/tx_data_dout
add wave -noupdate -divider RAM_GOLDEN
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/RAM_REF/din
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/RAM_REF/clk
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/RAM_REF/rst_n
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /SPI_WRAPPER_TOP/REF/RAM_REF/rx_valid
add wave -noupdate -color {Orange Red} -itemcolor Coral -radix unsigned /SPI_WRAPPER_TOP/REF/RAM_REF/dout_g
add wave -noupdate -color Magenta -radix unsigned /SPI_WRAPPER_TOP/REF/RAM_REF/tx_valid_g
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/RAM_REF/memory
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/RAM_REF/read_address
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/REF/RAM_REF/write_address
add wave -noupdate -divider RAM_DUT
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/RAM_instance/din
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/RAM_instance/clk
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/RAM_instance/rst_n
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /SPI_WRAPPER_TOP/DUT/RAM_instance/rx_valid
add wave -noupdate -color {Orange Red} -itemcolor Coral -radix unsigned /SPI_WRAPPER_TOP/DUT/RAM_instance/dout
add wave -noupdate -color Magenta -itemcolor Violet -radix unsigned /SPI_WRAPPER_TOP/DUT/RAM_instance/tx_valid
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/RAM_instance/MEM
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/RAM_instance/Rd_Addr
add wave -noupdate -radix unsigned /SPI_WRAPPER_TOP/DUT/RAM_instance/Wr_Addr
add wave -noupdate /uvm_pkg::uvm_reg_map::do_read/#ublk#215181159#1771/immed__1775
add wave -noupdate /uvm_pkg::uvm_reg_map::do_write/#ublk#215181159#1731/immed__1735
add wave -noupdate /SPI_WRAPPER_RD_WR_SEQUENCE_PKG::SPI_WRAPPER_RD_WR_SEQUENCE::body/#ublk#25878423#19/immed__22
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {1266 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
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
WaveRestoreZoom {773 ns} {1349 ns}
