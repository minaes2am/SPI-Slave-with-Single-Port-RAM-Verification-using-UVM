vlib work
vlog -f src_files.list +cover
vsim -voptargs=+acc work.top -classdebug -uvmcontrol=all -cover
add wave -position insertpoint  \
sim:/top/DUT/din \
sim:/top/DUT/clk \
sim:/top/DUT/rst_n \
sim:/top/DUT/rx_valid \
sim:/top/DUT/dout \
sim:/top/DUT/tx_valid
coverage exclude -src code.v -line 41 -code s
coverage exclude -src code.v -line 41 -code b
coverage save top.ucdb -onexit -du RAM
run -all