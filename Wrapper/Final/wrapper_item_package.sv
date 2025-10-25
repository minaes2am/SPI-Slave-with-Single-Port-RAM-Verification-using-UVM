package wrapper_item_pkg;
import shared_pkg::*;
import uvm_pkg::*;
`include "uvm_macros.svh";
class wrapper_seq_item extends uvm_sequence_item;
 `uvm_object_utils(wrapper_seq_item)

rand bit rst_n;
rand bit  SS_n;
rand logic [10:0] arr_MOSI;
bit MISO,MISO_ref;
rand bit  MOSI;
static bit [2:0] last_op;
function new(string name="wrapper_seq_item");
    super.new(name);
endfunction
//wrapper_1
 constraint rst_dist
    {
        rst_n dist {0:/5 , 1:/95};
    }
//wrapper_2
constraint valid_MOSI_command
 {
   arr_MOSI[10:8] inside {3'b000, 3'b001, 3'b110, 3'b111};
   if(!have_address_to_read) {(arr_MOSI[10:8] != {3'b111});} 
    }
  //wrapper_3
    constraint c_read_only 
    { 
      if (last_op == 3'b111)
      arr_MOSI[10:8] inside {3'b110};
      else
       arr_MOSI[10:8] inside {3'b110 , 3'b111};
    }  
//wrapper_4
      constraint c_rw {
  
    if (last_op == 3'b000)
      arr_MOSI[10:8] inside {3'b000, 3'b001};

    // Case 2: after Write Data
    else if (last_op == 3'b001)
      arr_MOSI[10:8] dist { 3'b110 := 60, 3'b000 := 40 };

    // Case 3: after Read Address
    else if (last_op == 3'b110)
      arr_MOSI[10:8] inside {3'b110, 3'b111};

    // Case 4: after Read Data
    else if (last_op == 3'b111)
      arr_MOSI[10:8] dist { 3'b000 := 60, 3'b001 := 40 };

  }
        function void post_randomize();
            last_op = arr_MOSI[10:8];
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
     return $sformatf("%0s reset = 0b%0b, MOSI = %0b,MISO = %0d ,SS_n =%0b"
     ,super.convert2string(),rst_n,MOSI,MISO,SS_n);
  endfunction
function string convert2string_stimulus();
     return $sformatf("%0s reset = 0b%0b, MOSI = %0b ,SS_n =%0b ",
        super.convert2string(),rst_n,MOSI,SS_n);
    endfunction

endclass
endpackage