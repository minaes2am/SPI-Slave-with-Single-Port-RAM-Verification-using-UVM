import shared_pkg::*;
module sva_uvm(
    input bit  MOSI,
    input  bit MISO,
    input  bit SS_n,
    input  bit clk, 
    input  bit rst_n
);
        
   
    sequence s4;
     $fell(SS_n) ##1 MOSI == 1 ##1 MOSI == 1 ##1 MOSI == 1;
   endsequence
   property stable_miso;
    @(posedge clk) disable iff (!rst_n)
    s4 |-> ## [0:1] $stable(MISO);
    endproperty
    v5 : assert property (stable_miso);  
    v6 : cover property (stable_miso);

endmodule