vlib work
vlog -f src_files.list +cover
vsim -voptargs=+acc work.top -classdebug -uvmcontrol=all -cover
add wave -position insertpoint  \
sim:/top/DUT/MOSI \
sim:/top/DUT/SS_n \
sim:/top/DUT/clk \
sim:/top/DUT/rst_n \
sim:/top/DUT/MISO
add wave -position insertpoint  \
sim:/top/DUT/RAM_instance/din
add wave -position insertpoint  \
sim:/top/DUT/RAM_instance/rx_valid
add wave -position insertpoint  \
sim:/top/DUT/RAM_instance/dout
add wave -position insertpoint  \
sim:/top/DUT/RAM_instance/tx_valid
add wave -position insertpoint  \
sim:/top/DUT/SLAVE_instance/tx_valid \
sim:/top/DUT/SLAVE_instance/tx_data \
sim:/top/DUT/SLAVE_instance/rx_data \
sim:/top/DUT/SLAVE_instance/rx_valid
coverage exclude -src ram.v -line 29 -code s
coverage exclude -src ram.v -line 29 -code b
coverage exclude -src code.v -line 46 -code s
coverage exclude -src code.v -line 122 -code s
coverage exclude -src code.v -line 45 -code b
coverage exclude -src code.v -line 121 -code b
coverage exclude -src code.v -line 136 -code b
coverage save top.ucdb -onexit -du WRAPPER
run -all