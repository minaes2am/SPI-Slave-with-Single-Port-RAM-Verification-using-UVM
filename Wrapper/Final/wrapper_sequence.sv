package wrapper_seq_pkg;
  import uvm_pkg::*;
  import shared_pkg::*;
  import wrapper_item_pkg::*;
  `include "uvm_macros.svh"


  class reset_sequence extends uvm_sequence #(wrapper_seq_item);
    `uvm_object_utils(reset_sequence)
    wrapper_seq_item seq_item;

    function new(string name = "reset_sequence");
      super.new(name);
    endfunction

    task body;
      // Assert reset 
      seq_item = wrapper_seq_item::type_id::create("seq_item");
      start_item(seq_item);
      seq_item.rst_n = 0;
      seq_item.SS_n  = 1; 
      seq_item.MOSI  = 0;
      finish_item(seq_item);

      // Deassert reset 
      repeat (10) begin
        seq_item = wrapper_seq_item::type_id::create("seq_item");
        start_item(seq_item);
        seq_item.rst_n = 1;
        seq_item.SS_n  = 1;
        seq_item.MOSI  = 0;
        finish_item(seq_item);
      end
    endtask
  endclass


  class write_only_sequence extends uvm_sequence #(wrapper_seq_item);
    `uvm_object_utils(write_only_sequence)
    wrapper_seq_item seq_item;

    function new(string name = "write_only_sequence");
      super.new(name);
    endfunction

    task body;
      int cycle_count = 0;
      repeat (10000) begin
        seq_item = wrapper_seq_item::type_id::create("seq_item");
        seq_item.c_read_only.constraint_mode(0);
        seq_item.c_rw.constraint_mode(0);
        start_item(seq_item);
        assert(seq_item.randomize());
        finish_item(seq_item);
        cycle_count++;
      end
    endtask
  endclass

  class read_only_sequence extends uvm_sequence #(wrapper_seq_item);
    `uvm_object_utils(read_only_sequence)
    wrapper_seq_item seq_item;

    function new(string name = "read_only_sequence");
      super.new(name);
    endfunction

    task body;
      int cycle_count = 0;
      repeat (10000) begin
        seq_item = wrapper_seq_item::type_id::create("seq_item");
        seq_item.c_read_only.constraint_mode(1);
        seq_item.c_rw.constraint_mode(0);
        start_item(seq_item);
        assert(seq_item.randomize());
        finish_item(seq_item);
        cycle_count++;
      end
    endtask
  endclass



  class write_read_sequence extends uvm_sequence #(wrapper_seq_item);
    `uvm_object_utils(write_read_sequence)
    wrapper_seq_item seq_item;

    function new(string name = "write_read_sequence");
      super.new(name);
    endfunction

    task body;
      
      repeat (100000) begin
        seq_item = wrapper_seq_item::type_id::create("seq_item");
        seq_item.c_read_only.constraint_mode(0);
        seq_item.c_rw.constraint_mode(1);
        start_item(seq_item);
        assert(seq_item.randomize());
        finish_item(seq_item);

      end
    endtask
  endclass

endpackage

     