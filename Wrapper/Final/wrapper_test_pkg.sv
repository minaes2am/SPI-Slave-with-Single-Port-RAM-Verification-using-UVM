package wrapper_test_pkg;

  import uvm_pkg::*;
  import wrapper_env_pkg::*;
  import wrapper_config_pkg::*;
  import wrapper_seq_pkg::*;
  import config_slave_pkg::*;
  import env_slave_pkg::*;
  import ram_env_pkg::*;
  import ram_config_pkg::*;

  `include "uvm_macros.svh"

  class wrapper_test extends uvm_test;
    `uvm_component_utils(wrapper_test)

    ram_config_obj ram_config_obj_test;
    slave_config_obj config_slave;
    wrapper_config_obj wrapper_config_obj_test;
    wrapper_env        env_w;
    ram_env            env_r;
    env_slave           env_s;
     
    virtual wrapper_reg_if test_vif;
    reset_sequence reset_seq;
    write_only_sequence  write_sequence;
    read_only_sequence read_sequence;
    write_read_sequence write_read_seq;
    function new(string name = "wrapper_test", uvm_component parent = null);
      super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      config_slave = slave_config_obj::type_id::create("config_slave");
      ram_config_obj_test = ram_config_obj::type_id::create("ram_config_obj_test");  
      env_w                 = wrapper_env::type_id::create("env_w", this);
      wrapper_config_obj_test = wrapper_config_obj::type_id::create("wrapper_config_obj_test");
      env_r  = ram_env::type_id::create("env_r", this);
      env_s   = env_slave::type_id::create("env_s", this);
      reset_seq  = reset_sequence::type_id::create("reset_seq");
      write_sequence  = write_only_sequence::type_id::create("write_sequence");
      read_sequence  = read_only_sequence::type_id::create("read_sequence");
      write_read_seq = write_read_sequence::type_id::create("write_read_seq");

      
      if (!uvm_config_db#(virtual wrapper_reg_if)::get(this, "", "TOP_KEY_1", wrapper_config_obj_test.wrapper_config_obj)) begin
        `uvm_fatal("build_phase", "TEST - unable to get virtual interface");
      end
      if (!uvm_config_db#(virtual interface_slave)::get(this, "", "TOP_KEY_2", config_slave.if_slave)) begin
        `uvm_fatal("build_phase", "TEST - unable to get virtual interface");
      end
      if (!uvm_config_db#(virtual ram_reg_if)::get(this, "", "TOP_KEY_3", ram_config_obj_test.ram_config_vif)) begin
        `uvm_fatal("build_phase", "TEST - unable to get virtual interface");
      end
      wrapper_config_obj_test.uvm_enum_wrapper=UVM_ACTIVE;
      config_slave.uvm_enum_slave=UVM_PASSIVE;
      ram_config_obj_test.uvm_enum_ram=UVM_PASSIVE;

      uvm_config_db#(wrapper_config_obj)::set(this, "*", "second_key_1", wrapper_config_obj_test);
      uvm_config_db#(slave_config_obj)::set(this, "*", "second_key_2", config_slave);
      uvm_config_db#(ram_config_obj)::set(this, "*", "second_key_3", ram_config_obj_test);

    endfunction

    task run_phase(uvm_phase phase);
      super.run_phase(phase);

      phase.raise_objection(this);

      `uvm_info("run_phase", "Reset asserted", UVM_LOW);
      reset_seq.start(env_w.agt.sqr);

      `uvm_info("run_phase", "Reset deasserted", UVM_LOW);
      `uvm_info("run_phase", "Simulation start", UVM_LOW);

      write_sequence.start(env_w.agt.sqr);
      read_sequence.start(env_w.agt.sqr);
      write_read_seq.start(env_w.agt.sqr);


      `uvm_info("run_phase", "Simulation end", UVM_LOW);

      phase.drop_objection(this);
    endtask

  endclass

endpackage
