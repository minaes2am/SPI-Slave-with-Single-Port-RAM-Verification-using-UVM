package sequence_stim_slave;
`include "uvm_macros.svh"
import uvm_pkg::*;
import sequence_slave_item::*;
class sequence_stim_slave extends uvm_sequence#(sequence_slave_item);
    `uvm_object_utils(sequence_stim_slave)
    sequence_slave_item item;
    
    function new(string name = "sequence_stim_slave");
        super.new(name);
    endfunction

     task body;
        item = sequence_slave_item::type_id::create("item"); 
        repeat(100000) begin
            start_item(item);
            assert(item.randomize());
            finish_item(item);
        end
    endtask  

endclass
    
endpackage