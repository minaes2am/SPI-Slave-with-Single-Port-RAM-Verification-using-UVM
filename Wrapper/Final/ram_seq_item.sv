package ram_seq_item_pkg;
  import uvm_pkg::*;
 `include "uvm_macros.svh"
 class ram_seq_item extends uvm_sequence_item;
    `uvm_object_utils(ram_seq_item)
    rand bit rst_n;
    rand bit rx_valid;
    randc bit [9:0] din;
    bit [7:0] dout,dout_ref;
    bit tx_valid,tx_valid_ref;
    static bit last_op;
    
    function new(string name = "ram_seq_item");
        super.new(name);
    endfunction

    constraint rst_dist
    {
        rst_n dist {0:/5 , 1:/95};
    }

    constraint rx_valid_dist
    {
        rx_valid dist {0:/5 , 1:/95};
    }

   /* constraint c_write_only 
    {
      din[9:8] inside {2'b00, 2'b01}; 
    }*/

    //constraint c_read_only 
    //{ 
      //if (last_op == 2'b11)
      //din[9:8] inside {2'b10};
      //else
    //din[9:8] inside {2'b10 , 2'b11};
    //}  

      constraint c_rw {
    // Case 1: after Write Address
    if (last_op == 2'b00)
      din[9:8] inside {2'b00, 2'b01};

    // Case 2: after Write Data
    else if (last_op == 2'b01)
      din[9:8] dist { 2'b10 := 60, 2'b00 := 40 };

    // Case 3: after Read Address
    else if (last_op == 2'b10)
      din[9:8] inside {2'b10, 2'b11};

    // Case 4: after Read Data
    else if (last_op == 2'b11)
      din[9:8] dist { 2'b00 := 60, 2'b10 := 40 };

  }

    function void post_randomize();
    last_op = din[9:8];
    endfunction

    function string convert2string();
     return $sformatf("%0s reset = 0b%0b, rx_vaild = 0b%0b, din = %0b, dout = %0d ,tx_valid = %0b ",
        super.convert2string(),rst_n,rx_valid,din,dout,tx_valid);
    endfunction

    function string convert2string_stimulus();
     return $sformatf("%0s reset = 0b%0b, rx_vaild = 0b%0b, din = %0b",
        super.convert2string(),rst_n,rx_valid,din);
    endfunction

 endclass
endpackage
