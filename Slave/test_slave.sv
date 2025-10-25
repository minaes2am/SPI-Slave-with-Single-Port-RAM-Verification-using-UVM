package test_slave;
`include "uvm_macros.svh"
import uvm_pkg::*;
import env_slave::*;
import sequence_rst_slave::*;
import sequence_stim_slave::*;
import config_slave::*;

class test_slave extends uvm_test;
    `uvm_component_utils(test_slave)
    env_slave env;
    config_slave cfg; 
    sequence_rst_slave seq_rst_slave; 
    sequence_stim_slave seq_stim_slave; 

    function new(string name = "test_slave", uvm_component parent = null);
        super.new(name, parent);
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
       env = env_slave::type_id::create("env", this);
       cfg = config_slave::type_id::create("cfg");
        seq_rst_slave = sequence_rst_slave::type_id::create("seq_rst_slave");
        seq_stim_slave = sequence_stim_slave::type_id::create("seq_stim_slave");
        if (!uvm_config_db#(virtual interface_slave)::get(this, "", "vif", cfg.if_slave)) begin
            `uvm_fatal("build_phase", "Config object not get in test class");
        end
        uvm_config_db#(config_slave)::set(this, "*", "GFG", cfg);

    endfunction  

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        phase.raise_objection(this);
        `uvm_info("run_phase", "Slave rst sequence started", UVM_MEDIUM)
        seq_rst_slave.start(env.agt_slave.seq_slave);
         `uvm_info("run_phase", "Slave rst sequence end", UVM_MEDIUM)
        `uvm_info("run_phase", "Slave main sequence started", UVM_MEDIUM)
        seq_stim_slave.start(env.agt_slave.seq_slave);
        `uvm_info("run_phase", "Stimulus main sequence end", UVM_MEDIUM)
        phase.drop_objection(this); 
    endtask 
endclass 
    
endpackage