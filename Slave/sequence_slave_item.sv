package sequence_slave_item;
`include "uvm_macros.svh"
import uvm_pkg::*;
import shared_pkg::*;

class sequence_slave_item extends uvm_sequence_item;

  `uvm_object_utils(sequence_slave_item)
  rand bit rst_n;
  rand bit SS_n;
  rand bit MOSI;
  rand bit tx_valid;
  rand logic [10:0] arr_MOSI;
  rand bit [7:0] tx_data;
  logic MISO, rx_valid, MISO_ref, rx_valid_ref;
  logic [9:0] rx_data, rx_data_ref;

//slave_1
  constraint c_rst {
    rst_n dist {0 :/ 1, 1 :/ 99};
  }
//slave_2
  constraint valid_MOSI_command {
   arr_MOSI[10:8] inside {3'b000, 3'b001, 3'b110, 3'b111};
   if(!have_address_to_read) {(arr_MOSI[10:8] != {3'b111});} 
        }
//slave_3
  constraint ready_to_read {
   if(count >= 15) tx_valid ==1;
   else tx_valid == 0;
        }

        function void post_randomize();

            if(count == 0) keep_arr = arr_MOSI;

            is_read = (keep_arr[10:8] == 3'b111)? 1:0;
            limit = (is_read)? 23:13;

            SS_n = (count == limit)? 1:0;

            if(keep_arr[10:8] == 3'b110) have_address_to_read = 1'b1;
            if (is_read || (!rst_n)) have_address_to_read = 1'b0;

            //
            if((count > 0) && (count < 12)) begin
                MOSI = keep_arr [11-count];
            end

            //count
            if (!rst_n) begin
                count = 0;
            end
            else begin
                if (count == limit) count = 0; 
                else count++;
            end
     
        endfunction


    function string convert2string();
     return $sformatf("%0s reset = 0b%0b, rx_vaild = 0b%0b, MOSI = %0b,MISO = %0d ,tx_valid = %0b, tx_data =%0b,
      SS_n =%0b, rx_data =%0b ",super.convert2string(),rst_n,rx_valid,MOSI,MISO,tx_valid,tx_data,SS_n,rx_data);
    endfunction

    function string convert2string_stimulus();
     return $sformatf("%0s reset = 0b%0b, tx_vaild = 0b%0b, MOSI = %0b ,SS_n =%0b, tx_data =%0b ",
        super.convert2string(),rst_n,tx_valid,MOSI,SS_n,tx_data);
    endfunction

endclass

endpackage