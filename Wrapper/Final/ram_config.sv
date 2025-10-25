package ram_config_pkg;
    import uvm_pkg::*;
   `include "uvm_macros.svh"

   class ram_config_obj extends uvm_object;
    `uvm_object_utils(ram_config_obj)
    virtual ram_reg_if ram_config_vif;
    uvm_active_passive_enum uvm_enum_ram;
    function new(string name="ram_config_obj");
      super.new(name);
    endfunction

   endclass
endpackage

