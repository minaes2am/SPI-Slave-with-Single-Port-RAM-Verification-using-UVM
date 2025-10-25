package driver_slave;
`include "uvm_macros.svh"
import uvm_pkg::*;
import sequence_slave_item::*;

class driver_slave extends uvm_driver#(sequence_slave_item);
    `uvm_component_utils(driver_slave)
    sequence_slave_item item;
    virtual interface_slave if_slave;

    function new(string name = "driver_slave", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        forever begin
            item = sequence_slave_item::type_id::create("item");
            seq_item_port.get_next_item(item);
                if_slave.rst_n = item.rst_n;
                if_slave.MOSI = item.MOSI;
                if_slave.SS_n = item.SS_n;
                if_slave.tx_valid = item.tx_valid;
                if_slave.tx_data = item.tx_data;
                @(negedge if_slave.clk); 
                seq_item_port.item_done();
                `uvm_info("run_phase",item.convert2string_stimulus(),UVM_HIGH);
            end
    endtask
 endclass   
    
endpackage