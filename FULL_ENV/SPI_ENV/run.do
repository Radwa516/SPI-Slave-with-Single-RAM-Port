vlib work
vlog -sv +define+SIM -f src_files.list
#vlog -f src_files.list
vsim -voptargs=+acc work.SPI_TOP -classdebug -uvmcontrol=all 
#-sv_seed random
#add wave /SPI_TOP/SPI_vif/*
do wave.do
run -all

