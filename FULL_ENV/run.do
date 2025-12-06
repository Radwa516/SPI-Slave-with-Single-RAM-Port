vlib work
vlog -sv +define+SIM -f src_files.list +cover=bcesft-covercells
vsim -coverage -voptargs=+acc work.SPI_WRAPPER_TOP -classdebug -uvmcontrol=all

do wave.do
coverage save Wrapper_UVM.ucdb -onexit 
run -all

