onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix unsigned /SPI_TOP/SPI_vif/clk
add wave -noupdate -radix unsigned /SPI_TOP/SPI_vif/MOSI
add wave -noupdate -radix unsigned /SPI_TOP/SPI_vif/rst_n
add wave -noupdate -radix unsigned /SPI_TOP/SPI_vif/SS_n
add wave -noupdate -radix unsigned -childformat {{{/SPI_TOP/SPI_vif/tx_data[7]} -radix unsigned} {{/SPI_TOP/SPI_vif/tx_data[6]} -radix unsigned} {{/SPI_TOP/SPI_vif/tx_data[5]} -radix unsigned} {{/SPI_TOP/SPI_vif/tx_data[4]} -radix unsigned} {{/SPI_TOP/SPI_vif/tx_data[3]} -radix unsigned} {{/SPI_TOP/SPI_vif/tx_data[2]} -radix unsigned} {{/SPI_TOP/SPI_vif/tx_data[1]} -radix unsigned} {{/SPI_TOP/SPI_vif/tx_data[0]} -radix unsigned}} -subitemconfig {{/SPI_TOP/SPI_vif/tx_data[7]} {-height 15 -radix unsigned} {/SPI_TOP/SPI_vif/tx_data[6]} {-height 15 -radix unsigned} {/SPI_TOP/SPI_vif/tx_data[5]} {-height 15 -radix unsigned} {/SPI_TOP/SPI_vif/tx_data[4]} {-height 15 -radix unsigned} {/SPI_TOP/SPI_vif/tx_data[3]} {-height 15 -radix unsigned} {/SPI_TOP/SPI_vif/tx_data[2]} {-height 15 -radix unsigned} {/SPI_TOP/SPI_vif/tx_data[1]} {-height 15 -radix unsigned} {/SPI_TOP/SPI_vif/tx_data[0]} {-height 15 -radix unsigned}} /SPI_TOP/SPI_vif/tx_data
add wave -noupdate -color Magenta -itemcolor Thistle -radix unsigned /SPI_TOP/SPI_vif/tx_valid
add wave -noupdate -color Blue -itemcolor {Light Steel Blue} -radix unsigned -childformat {{{/SPI_TOP/SPI_vif/rx_data[9]} -radix unsigned} {{/SPI_TOP/SPI_vif/rx_data[8]} -radix unsigned} {{/SPI_TOP/SPI_vif/rx_data[7]} -radix unsigned} {{/SPI_TOP/SPI_vif/rx_data[6]} -radix unsigned} {{/SPI_TOP/SPI_vif/rx_data[5]} -radix unsigned} {{/SPI_TOP/SPI_vif/rx_data[4]} -radix unsigned} {{/SPI_TOP/SPI_vif/rx_data[3]} -radix unsigned} {{/SPI_TOP/SPI_vif/rx_data[2]} -radix unsigned} {{/SPI_TOP/SPI_vif/rx_data[1]} -radix unsigned} {{/SPI_TOP/SPI_vif/rx_data[0]} -radix unsigned}} -subitemconfig {{/SPI_TOP/SPI_vif/rx_data[9]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/SPI_vif/rx_data[8]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/SPI_vif/rx_data[7]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/SPI_vif/rx_data[6]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/SPI_vif/rx_data[5]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/SPI_vif/rx_data[4]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/SPI_vif/rx_data[3]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/SPI_vif/rx_data[2]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/SPI_vif/rx_data[1]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/SPI_vif/rx_data[0]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned}} /SPI_TOP/SPI_vif/rx_data
add wave -noupdate -color {Orange Red} -itemcolor Coral -radix unsigned /SPI_TOP/SPI_vif/rx_valid
add wave -noupdate -color {Medium Orchid} -itemcolor Thistle -radix unsigned /SPI_TOP/SPI_vif/MISO
add wave -noupdate -color {Medium Orchid} -itemcolor Thistle -radix unsigned /SPI_TOP/DUT/counter
add wave -noupdate -color Cyan -itemcolor Cyan -radix unsigned /SPI_TOP/DUT/received_address
add wave -noupdate -color {Medium Orchid} -itemcolor Thistle -radix unsigned /SPI_TOP/DUT/cs
add wave -noupdate -color {Medium Orchid} -itemcolor Thistle -radix unsigned /SPI_TOP/DUT/ns
add wave -noupdate -color Blue -itemcolor {Light Steel Blue} -radix unsigned -childformat {{{/SPI_TOP/REF/rx_data_g[9]} -radix unsigned} {{/SPI_TOP/REF/rx_data_g[8]} -radix unsigned} {{/SPI_TOP/REF/rx_data_g[7]} -radix unsigned} {{/SPI_TOP/REF/rx_data_g[6]} -radix unsigned} {{/SPI_TOP/REF/rx_data_g[5]} -radix unsigned} {{/SPI_TOP/REF/rx_data_g[4]} -radix unsigned} {{/SPI_TOP/REF/rx_data_g[3]} -radix unsigned} {{/SPI_TOP/REF/rx_data_g[2]} -radix unsigned} {{/SPI_TOP/REF/rx_data_g[1]} -radix unsigned} {{/SPI_TOP/REF/rx_data_g[0]} -radix unsigned}} -subitemconfig {{/SPI_TOP/REF/rx_data_g[9]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/REF/rx_data_g[8]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/REF/rx_data_g[7]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/REF/rx_data_g[6]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/REF/rx_data_g[5]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/REF/rx_data_g[4]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/REF/rx_data_g[3]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/REF/rx_data_g[2]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/REF/rx_data_g[1]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned} {/SPI_TOP/REF/rx_data_g[0]} {-color Blue -height 15 -itemcolor {Light Steel Blue} -radix unsigned}} /SPI_TOP/REF/rx_data_g
add wave -noupdate -color {Orange Red} -itemcolor Salmon -radix unsigned /SPI_TOP/REF/rx_valid_g
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /SPI_TOP/REF/MISO_g
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /SPI_TOP/REF/Current_State
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /SPI_TOP/REF/Next_state
add wave -noupdate -color Yellow -itemcolor Khaki -radix unsigned /SPI_TOP/REF/counter
add wave -noupdate /SPI_TOP/DUT/assert__out_end_comm
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {145 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 205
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
WaveRestoreZoom {0 ns} {406 ns}
