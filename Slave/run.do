vlib work
vlog -f src_list.list +define+SIM +cover 
vsim -voptargs=+acc work.top_slave -cover -classdebug -uvmcontrol=all
add wave -position insertpoint sim:/top_slave/DUT/*
coverage exclude -src code.sv -line 100 -code b
coverage exclude -src code.sv -line 191 -code b
coverage exclude -src code.sv -line 101 -code s
coverage save top_slave.ucdb -onexit -du SPI
run -all
