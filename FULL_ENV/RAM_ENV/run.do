vlib work
#vlog -sv +define+SIM -f src_files.list
vlog -f src_files.list
vsim -voptargs=+acc work.RAM_TOP -classdebug -uvmcontrol=all -sv_seed random
#add wave /RAM_TOP/RAM_vif/*
do wave.do
run -all

