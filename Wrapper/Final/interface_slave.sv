interface interface_slave(clk);
    input bit clk;
    bit MOSI,rst_n,SS_n,tx_valid;
	bit [7:0]tx_data;
	bit MISO,rx_valid,MISO_ref,rx_valid_ref;
	bit [9:0]rx_data,rx_data_ref;
endinterface