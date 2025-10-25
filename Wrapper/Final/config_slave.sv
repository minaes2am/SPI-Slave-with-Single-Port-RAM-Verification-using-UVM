package config_slave_pkg;
`include "uvm_macros.svh"
import uvm_pkg::*;

class slave_config_obj extends uvm_object;
    `uvm_object_utils(slave_config_obj)
    virtual interface_slave if_slave;
    uvm_active_passive_enum uvm_enum_slave;
    function new(string name = "slave_config_obj");
        super.new(name);
    endfunction

   
endclass    
    
endpackage