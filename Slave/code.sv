/*
my edits:
1- switch when recieved address is high the ns = READ_DATA and low the ns = READ_ADD
2- reset counter
3- counter > 0 && rx_valid == 0
4- swap values of write and chk_cmd
*/

module SPI (MOSI,MISO,SS_n,clk,rst_n,rx_data,rx_valid,tx_data,tx_valid);

localparam IDLE      = 3'b000;
localparam WRITE     = 3'b010;
localparam CHK_CMD   = 3'b001;
localparam READ_ADD  = 3'b011;
localparam READ_DATA = 3'b100;

input MOSI, clk, rst_n, SS_n, tx_valid;
input [7:0] tx_data;
output reg [9:0] rx_data;
output reg rx_valid, MISO;

reg [3:0] counter;
reg received_address;
reg [2:0] cs, ns;

`ifdef SIM

property p3;
  @(posedge clk) disable iff (!rst_n)
  (cs == IDLE && SS_n == 0) |-> ##[0:1] (cs == CHK_CMD);
endproperty

property p4;
  @(posedge clk) disable iff (!rst_n)
  (cs == CHK_CMD && SS_n == 0 && MOSI == 0) |-> ##[0:1] (cs == WRITE);
endproperty

property p5;
  @(posedge clk) disable iff (!rst_n)
  (cs == CHK_CMD && SS_n == 0 && MOSI == 1 && received_address == 0) |-> ##[0:1] (cs == READ_ADD);
endproperty

property p6;
  @(posedge clk) disable iff (!rst_n)
  (cs == CHK_CMD && SS_n == 0 && MOSI == 1 && received_address == 1) |-> ##[0:1] (cs == READ_DATA);
endproperty

property p7;
  @(posedge clk) disable iff (!rst_n)
  (cs == WRITE && SS_n == 1) |-> ##[0:1] (cs == IDLE);
endproperty

property p8;
  @(posedge clk) disable iff (!rst_n)
  (cs == READ_ADD && SS_n == 1) |-> ##[0:1] (cs == IDLE);
endproperty

property p9;
  @(posedge clk) disable iff (!rst_n)
  (cs == READ_DATA && SS_n == 1) |-> ##[0:1] (cs == IDLE);
endproperty

a3 : assert property (p3);
a4 : assert property (p4);
a5 : assert property (p5);
a6 : assert property (p6);
a7 : assert property (p7);
a8 : assert property (p8);
a9 : assert property (p9);

c3 : cover property (p3);
c4 : cover property (p4);
c5 : cover property (p5);
c6 : cover property (p6);
c7 : cover property (p7);
c8 : cover property (p8);
c9 : cover property (p9);

`endif


always @(posedge clk) begin
    if (~rst_n) begin
        cs <= IDLE;
    end
    else begin
        cs <= ns;
    end
end

always @(*) begin
    case (cs)
        IDLE : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = CHK_CMD;
        end
        CHK_CMD : begin
            if (SS_n)
                ns = IDLE;
            else begin
                if (~MOSI)
                    ns = WRITE;
                else begin
                    if (received_address) 
                        ns = READ_DATA; 
                    else
                        ns = READ_ADD;
                end
            end
        end
        WRITE : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = WRITE;
        end
        READ_ADD : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = READ_ADD;
        end
        READ_DATA : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = READ_DATA;
        end
    endcase
end

always @(posedge clk) begin
    if (~rst_n) begin 
        rx_data <= 0;
        rx_valid <= 0;
        received_address <= 0;
        MISO <= 0;
        counter <= 0;
    end
    else begin
        case (cs)
            IDLE : begin
                rx_valid <= 0;
            end
            CHK_CMD : begin
                counter <= 10;      
            end
            WRITE : begin
                if (counter > 0) begin
                    rx_data[counter-1] <= MOSI;
                    counter <= counter - 1;
                end
                else begin
                    rx_valid <= 1;
                end
            end
            READ_ADD : begin
                if (counter > 0) begin
                    rx_data[counter-1] <= MOSI;
                    counter <= counter - 1;
                end
                else begin
                    rx_valid <= 1;
                    received_address <= 1;
                end
            end
            READ_DATA : begin
                if (tx_valid) begin
                    rx_valid <= 0;
                    if (counter > 0) begin
                        MISO <= tx_data[counter-1];
                        counter <= counter - 1;
                    end
                    else begin
                        received_address <= 0;
                    end
                end
                else begin
                    if (counter > 0 && rx_valid == 0) begin
                        rx_data[counter-1] <= MOSI;
                        counter <= counter - 1;
                    end
                    else begin
                        rx_valid <= 1;
                        counter <= 8;
                    end
                end
            end
            default : begin end
        endcase
    end
end

endmodule
