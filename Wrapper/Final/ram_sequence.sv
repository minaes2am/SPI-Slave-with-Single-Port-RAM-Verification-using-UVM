package ram_seq_pkg;
 import uvm_pkg::*;
 import ram_seq_item_pkg::*;
 `include "uvm_macros.svh" 
 class ram_reset_seq extends uvm_sequence #(ram_seq_item);
    `uvm_object_utils(ram_reset_seq)
    ram_seq_item seq_item;

    function new(string name = "ram_reset_seq");
        super.new(name);
    endfunction

    task body;
      seq_item = ram_seq_item::type_id::create("seq_item");
        start_item(seq_item); 
         seq_item.rst_n = 0;
         seq_item.din = 0;
         seq_item.rx_valid = 0;
        finish_item(seq_item);
    endtask
 endclass

  class ram_write_only_seq extends uvm_sequence #(ram_seq_item);
    `uvm_object_utils(ram_write_only_seq)
    ram_seq_item seq_item;

    function new(string name = "ram_write_only_seq");
        super.new(name);
    endfunction

    task body;
        repeat(1000) begin   
        seq_item = ram_seq_item::type_id::create("seq_item");
        //seq_item.c_read_only.constraint_mode(0);
        seq_item.c_rw.constraint_mode(0);
        //seq_item.c_write_only.constraint_mode(1);
        start_item(seq_item);
        assert(seq_item.randomize() with {
        din[9:8] inside {2'b00, 2'b01};
      });
        finish_item(seq_item);
    end
    endtask
    endclass

      class ram_read_only_seq extends uvm_sequence #(ram_seq_item);
    `uvm_object_utils(ram_read_only_seq)
    ram_seq_item seq_item;

    function new(string name = "ram_read_only_seq");
        super.new(name);
    endfunction

    task body;
        repeat(1000) begin  
        seq_item = ram_seq_item::type_id::create("seq_item");
        //seq_item.c_read_only.constraint_mode(1);
        //seq_item.c_write_only.constraint_mode(0);
        seq_item.c_rw.constraint_mode(0);
        start_item(seq_item);
        assert(seq_item.randomize() with {
        din[9:8] inside {2'b10, 2'b11};
      });
        finish_item(seq_item);
    end
    endtask
    endclass

class ram_read_write_seq extends uvm_sequence #(ram_seq_item);
    `uvm_object_utils(ram_read_write_seq)
    ram_seq_item seq_item;

    function new(string name = "ram_read_write_seq");
        super.new(name);
    endfunction

    task body;
        repeat(1000) begin
        seq_item = ram_seq_item::type_id::create("seq_item");
        //seq_item.c_read_only.constraint_mode(0);
        //seq_item.c_write_only.constraint_mode(0);
        seq_item.c_rw.constraint_mode(1);
        start_item(seq_item);
        assert(seq_item.randomize());
        finish_item(seq_item);
    end
    endtask
    endclass


class ram_specs extends uvm_sequence #(ram_seq_item);
  `uvm_object_utils(ram_specs)
  ram_seq_item seq_item;

  function new(string name = "ram_specs");
    super.new(name);
  endfunction

  task body;
    // 1) Write Address
    seq_item = ram_seq_item::type_id::create("wr_addr");
    start_item(seq_item);
    seq_item.din[9:8] = 2'b00;
    seq_item.rx_valid = 1;
    finish_item(seq_item);

    // 2) Write Data
    seq_item = ram_seq_item::type_id::create("wr_data");
    start_item(seq_item);
    seq_item.din[9:8] = 2'b01;
    seq_item.rx_valid = 1;
    finish_item(seq_item);

    // 3) Read Address
    seq_item = ram_seq_item::type_id::create("rd_addr");
    start_item(seq_item);
    seq_item.din[9:8] = 2'b10;
    seq_item.rx_valid = 1;
    finish_item(seq_item);

    // 4) Read Data
    seq_item = ram_seq_item::type_id::create("rd_data");
    start_item(seq_item);
    seq_item.din[9:8] = 2'b11;
    seq_item.rx_valid = 1;
    finish_item(seq_item);
  endtask
endclass

endpackage
