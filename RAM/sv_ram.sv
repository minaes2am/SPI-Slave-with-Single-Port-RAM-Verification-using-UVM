module ram_sva(
    input bit clk,
    input bit rst_n,
    input logic rx_valid,
    input logic [9:0] din,
    input logic tx_valid,
    input logic [7:0] dout
);

property p1; 
    @(posedge clk)
    (!rst_n) |=> (dout == 0 && tx_valid == 0) ;
endproperty

property p2;
    @(posedge clk) disable iff (!rst_n)
    (din[9:8] == 0 && rx_valid == 1) |=> (tx_valid == 0);
endproperty

property p3;
    @(posedge clk) disable iff (!rst_n)
    (din[9:8] == 2'b01 && rx_valid == 1) |=> (tx_valid == 0);
endproperty

property p4;
    @(posedge clk) disable iff (!rst_n)
    (din[9:8] == 2'b10 && rx_valid == 1) |=> (tx_valid == 0);
endproperty
    
property p5;
    @(posedge clk) disable iff (!rst_n)
    (din[9:8] == 2'b11 && rx_valid == 1) |=> ($rose(tx_valid)) |=> ($fell(tx_valid) [->1]);
endproperty

property p6;
    @(posedge clk) disable iff (!rst_n)
    (din[9:8] == 2'b00 && rx_valid == 1) |=> (din[9:8] == 2'b01) [->1];
endproperty

property p7;
    @(posedge clk) disable iff (!rst_n)
    (din[9:8] == 2'b10 && rx_valid == 1) |=> (din[9:8] == 2'b11) [->1] ;
endproperty

a1: assert property (p1);
a2: assert property (p2);
a3: assert property (p3);
a4: assert property (p4);
a5: assert property (p5);
a6: assert property (p6);
a7: assert property (p7);

c1: cover property (p1);
c2: cover property (p2); 
c3: cover property (p3);  
c4: cover property (p4); 
c5: cover property (p5); 
c6: cover property (p6); 
c7: cover property (p7);

endmodule
