interface ram_reg_if(clk);
    input bit clk;
    logic rst_n;
    logic rx_valid;
    logic [9:0] din;
    logic [7:0] dout,dout_ref;
    logic tx_valid,tx_valid_ref;

endinterface
