module sva_slave(
    input clk,
    input logic rst_n,
    input logic MOSI,
    input logic SS_n,
    input logic tx_valid,
    input logic [7:0] tx_data,
    input logic MISO,
    input logic rx_valid,
    input logic [9:0] rx_data
);
    bit [2:0] MOSI_ARR;
property p1;
    @(posedge clk) (!rst_n) |=> (rx_valid == 0 && rx_data == 0 && MISO == 0);
endproperty

   sequence s1;
   $fell(SS_n) ##1 MOSI == 0 ##1 MOSI == 0 ##1 MOSI == 0;
   endsequence 

   sequence s2;
   $fell(SS_n) ##1 MOSI == 0 ##1 MOSI == 0 ##1 MOSI == 1;
   endsequence

   sequence s3;
   $fell(SS_n) ##1 MOSI == 1 ##1 MOSI == 1 ##1 MOSI == 0;
   endsequence 

   sequence s4;
   $fell(SS_n) ##1 MOSI == 1 ##1 MOSI == 1 ##1 MOSI == 1;
   endsequence

property p2;
    @(posedge clk) disable iff (!rst_n)
    s1 |-> ##10 (rx_valid == 1'b1) |-> (SS_n == 1'b1) [->1];
endproperty

property p10;
    @(posedge clk) disable iff (!rst_n)
    s2 |-> ##10 (rx_valid == 1'b1) |-> (SS_n == 1'b1) [->1];
endproperty

property p11;
    @(posedge clk) disable iff (!rst_n)
    s3 |-> ##10 (rx_valid == 1'b1) |-> (SS_n == 1'b1) [->1];
endproperty

property p12;
    @(posedge clk) disable iff (!rst_n)
    s4 |-> ##10 (rx_valid == 1'b1) |-> (SS_n == 1'b1) [->1];
endproperty

  a1 : assert property (p1); 
  a2 : assert property (p2);
  a10 : assert property (p10); 
  a11 : assert property (p11);
  a12 : assert property (p12); 

  c1 : cover property (p1);
  c2 : cover property (p2);
  c10 : cover property (p10);
  c11 : cover property (p11);  
  c12 : cover property (p12);   

endmodule