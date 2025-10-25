import uvm_pkg::*;
import ram_test_pkg::*;
`include "uvm_macros.svh"

module top();
    bit clk;
    initial begin
      clk=0;
    forever begin
      #1 clk=~clk;
    end 
  end

  ram_reg_if ram_if(clk);

  RAM DUT (.din(ram_if.din),.clk(ram_if.clk),.rst_n(ram_if.rst_n),
   .rx_valid(ram_if.rx_valid),.dout(ram_if.dout),.tx_valid(ram_if.tx_valid));

  RAM_golden DUT2 (.din(ram_if.din),.clk(ram_if.clk),.rst_n(ram_if.rst_n),
   .rx_valid(ram_if.rx_valid),.dout(ram_if.dout_ref),.tx_valid(ram_if.tx_valid_ref)); 
   
   bind RAM ram_sva sva_inst 
   (
    .din(ram_if.din),
    .clk(ram_if.clk),
    .rst_n(ram_if.rst_n),
    .rx_valid(ram_if.rx_valid),
    .dout(ram_if.dout),
    .tx_valid(ram_if.tx_valid)
   );

  initial begin
    uvm_config_db #(virtual ram_reg_if)::set(null, "uvm_test_top", "TOP_KEY" ,ram_if);
    run_test("ram_test");
  end

  endmodule
