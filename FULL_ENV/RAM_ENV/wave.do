onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix unsigned /RAM_TOP/RAM_vif/clk
add wave -noupdate -radix unsigned -childformat {{{/RAM_TOP/RAM_vif/din[9]} -radix unsigned} {{/RAM_TOP/RAM_vif/din[8]} -radix unsigned} {{/RAM_TOP/RAM_vif/din[7]} -radix unsigned} {{/RAM_TOP/RAM_vif/din[6]} -radix unsigned} {{/RAM_TOP/RAM_vif/din[5]} -radix unsigned} {{/RAM_TOP/RAM_vif/din[4]} -radix unsigned} {{/RAM_TOP/RAM_vif/din[3]} -radix unsigned} {{/RAM_TOP/RAM_vif/din[2]} -radix unsigned} {{/RAM_TOP/RAM_vif/din[1]} -radix unsigned} {{/RAM_TOP/RAM_vif/din[0]} -radix unsigned}} -expand -subitemconfig {{/RAM_TOP/RAM_vif/din[9]} {-height 15 -radix unsigned} {/RAM_TOP/RAM_vif/din[8]} {-height 15 -radix unsigned} {/RAM_TOP/RAM_vif/din[7]} {-height 15 -radix unsigned} {/RAM_TOP/RAM_vif/din[6]} {-height 15 -radix unsigned} {/RAM_TOP/RAM_vif/din[5]} {-height 15 -radix unsigned} {/RAM_TOP/RAM_vif/din[4]} {-height 15 -radix unsigned} {/RAM_TOP/RAM_vif/din[3]} {-height 15 -radix unsigned} {/RAM_TOP/RAM_vif/din[2]} {-height 15 -radix unsigned} {/RAM_TOP/RAM_vif/din[1]} {-height 15 -radix unsigned} {/RAM_TOP/RAM_vif/din[0]} {-height 15 -radix unsigned}} /RAM_TOP/RAM_vif/din
add wave -noupdate -radix unsigned /RAM_TOP/RAM_vif/rst_n
add wave -noupdate -color {Dark Orchid} -itemcolor Thistle -radix unsigned /RAM_TOP/RAM_vif/rx_valid
add wave -noupdate -color {Dark Orchid} -itemcolor Thistle -radix unsigned /RAM_TOP/RAM_vif/dout
add wave -noupdate -color {Orange Red} -itemcolor Violet -radix unsigned /RAM_TOP/RAM_vif/tx_valid
add wave -noupdate -color {Dark Orchid} -itemcolor Thistle -radix unsigned /RAM_TOP/DUT/MEM
add wave -noupdate -color {Dark Orchid} -itemcolor Thistle -radix unsigned /RAM_TOP/DUT/Rd_Addr
add wave -noupdate -color {Dark Orchid} -itemcolor Thistle -radix unsigned -radixshowbase 0 /RAM_TOP/DUT/Wr_Addr
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /RAM_TOP/REF/rx_valid
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /RAM_TOP/REF/dout_g
add wave -noupdate -color {Orange Red} -itemcolor Violet -radix unsigned /RAM_TOP/REF/tx_valid_g
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /RAM_TOP/REF/memory
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /RAM_TOP/REF/read_address
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /RAM_TOP/REF/write_address
add wave -noupdate /RAM_RD_WR_SEQUENCE_PKG::RAM_RD_WR_SEQUENCE::body/#ublk#40765223#18/#ublk#40765223#35/immed__37
add wave -noupdate /RAM_TOP/DUT/RAM_SVA_inst/assert__output_phases_p
add wave -noupdate /RAM_TOP/DUT/RAM_SVA_inst/assert__READ_ADDR_DATA
add wave -noupdate /RAM_TOP/DUT/RAM_SVA_inst/assert__WRITE_ADDR_DATA
add wave -noupdate /RAM_RD_ONLY_SEQUENCE_PKG::RAM_RD_ONLY_SEQUENCE::body/#ublk#191301863#18/#ublk#191301863#32/immed__34
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {26 ns} 0}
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
WaveRestoreZoom {0 ns} {120 ns}
