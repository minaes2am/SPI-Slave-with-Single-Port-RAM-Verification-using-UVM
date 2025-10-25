package sequence_rst_slave; 
`include "uvm_macros.svh"
import uvm_pkg::*;
import sequence_slave_item::*;
class sequence_rst_slave extends uvm_sequence#(sequence_slave_item);

    `uvm_object_utils(sequence_rst_slave)
    sequence_slave_item item;
    // Constructor
    function new(string name = "sequence_rst_slave");
        super.new(name);
    endfunction

     task body;
        item = sequence_slave_item::type_id::create("item");
        start_item(item);
        item.rst_n = 0;
        item.SS_n = 0;
        item.MOSI = 0;
        item.tx_data = 0;
        item.tx_valid = 0; 
        finish_item(item); 
    endtask

endclass
    
endpackage