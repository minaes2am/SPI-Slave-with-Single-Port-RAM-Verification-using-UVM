package wrapper_config_pkg; 
import uvm_pkg::*; 
`include "uvm_macros.svh" 
class wrapper_config_obj extends uvm_object;
 `uvm_object_utils(wrapper_config_obj) 
 virtual wrapper_reg_if wrapper_config_obj; 
 uvm_active_passive_enum uvm_enum_wrapper;
 function new(string name="wrapper_config_obj"); 
 super.new(name); 
 endfunction 
 endclass 
 endpackage