import uvm_pkg::*;
import wrapper_test_pkg::*;
`include "uvm_macros.svh"

module top();

  bit clk;

  initial begin
    clk = 0;
    forever begin
      # 1 clk = ~clk;
    end
  end
interface_slave slave_if(clk);
wrapper_reg_if wrapper_if(clk);
ram_reg_if ram_if(clk);

WRAPPER DUT(wrapper_if.MOSI, wrapper_if.MISO, wrapper_if.SS_n, wrapper_if.clk, wrapper_if.rst_n);   
WRAPPER_ref REF(wrapper_if.MOSI, wrapper_if.MISO_ref, wrapper_if.SS_n, wrapper_if.clk, wrapper_if.rst_n);

assign slave_if.MOSI     = DUT.MOSI;
assign slave_if.SS_n     = DUT.SS_n;  
assign slave_if.rst_n    = DUT.rst_n;
assign ram_if.rx_valid   = DUT.RAM_instance.rx_valid;
assign ram_if.din        = DUT.RAM_instance.din;
assign ram_if.rst_n      = DUT.rst_n;
assign slave_if.tx_data  = DUT.SLAVE_instance.tx_data;
assign slave_if.tx_valid = DUT.SLAVE_instance.tx_valid;
assign slave_if.rx_data  = DUT.SLAVE_instance.rx_data;
assign slave_if.rx_valid = DUT.SLAVE_instance.rx_valid;
assign slave_if.rx_data_ref  = REF.SPI_instance.rx_data;
assign slave_if.rx_valid_ref = REF.SPI_instance.rx_valid;
assign slave_if.MISO  = DUT.SLAVE_instance.MISO;
assign slave_if.MISO_ref = REF.SPI_instance.MISO;
assign ram_if.dout       = DUT.RAM_instance.dout;
assign ram_if.dout_ref        = REF.RAM_instance.dout;
assign ram_if.tx_valid       = DUT.RAM_instance.tx_valid;
assign ram_if.tx_valid_ref        = REF.RAM_instance.tx_valid;


bind WRAPPER sva_uvm sva_inst (
    .clk         (wrapper_if.clk),
    .rst_n       (wrapper_if.rst_n),
    .SS_n        (wrapper_if.SS_n),
    .MISO        (wrapper_if.MISO),  
    .MOSI        (wrapper_if.MOSI)
  );    
  initial begin
    uvm_config_db#(virtual wrapper_reg_if)::set(null, "uvm_test_top", "TOP_KEY_1", wrapper_if);
    uvm_config_db#(virtual interface_slave)::set(null, "uvm_test_top", "TOP_KEY_2", slave_if);
    uvm_config_db#(virtual ram_reg_if)::set(null, "uvm_test_top", "TOP_KEY_3", ram_if);
    run_test("wrapper_test");
  end

endmodule
