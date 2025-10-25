package ram_test_pkg;
  import uvm_pkg::*;
  import ram_env_pkg::*;
  import ram_config_pkg::*;
  import ram_seq_pkg::*;
  `include "uvm_macros.svh"

  class ram_test extends uvm_test;
    `uvm_component_utils(ram_test)

    ram_config_obj ram_config_obj_test;
    ram_env env;
    virtual ram_reg_if test_vif;
    ram_reset_seq reset_seq;
    ram_write_only_seq write_only_seq;
    ram_read_only_seq read_only_seq;
    ram_read_write_seq read_write_seq;
    ram_specs transaction;
    
    function new(string name = "ram_test",uvm_component parent = null);
      super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      env = ram_env::type_id::create("env",this);
      ram_config_obj_test = ram_config_obj::type_id::create("ram_config_obj_test");
      reset_seq = ram_reset_seq::type_id::create("reset_seq");
      write_only_seq = ram_write_only_seq::type_id::create("write_only_seq"); 
      read_only_seq = ram_read_only_seq::type_id::create("read_only_seq");
      read_write_seq = ram_read_write_seq::type_id::create("read_write_seq");
      transaction = ram_specs::type_id::create("transaction");

      if(!uvm_config_db #(virtual ram_reg_if)::get(this,"","TOP_KEY",ram_config_obj_test.ram_config_vif)) begin
        `uvm_fatal("build_phase", "TEST - unable to get virtual interface");
      end

      uvm_config_db#(ram_config_obj)::set(this, "*", "second_key", ram_config_obj_test);
      
    endfunction

    task run_phase(uvm_phase phase);
      super.run_phase(phase);
      phase.raise_objection(this);

      `uvm_info("run_phase" ,"Reset asserted",UVM_LOW);
      reset_seq.start(env.agt.sqr);
      `uvm_info("run_phase" ,"Reset deasserted",UVM_LOW);
       
      `uvm_info("run_phase" ,"write only start",UVM_LOW);
        write_only_seq.start(env.agt.sqr);
      `uvm_info("run_phase" ,"write only end",UVM_LOW);

      `uvm_info("run_phase" ,"read only start",UVM_LOW);
        read_only_seq.start(env.agt.sqr);
      `uvm_info("run_phase" ,"read only end",UVM_LOW);

      `uvm_info("run_phase" ,"write read start",UVM_LOW);
        read_write_seq.start(env.agt.sqr);
      `uvm_info("run_phase" ,"write read end",UVM_LOW);

      `uvm_info("run_phase" ,"write read start",UVM_LOW);
        transaction.start(env.agt.sqr);
      `uvm_info("run_phase" ,"write read end",UVM_LOW);


      phase.drop_objection(this);
    endtask

    endclass

    endpackage
