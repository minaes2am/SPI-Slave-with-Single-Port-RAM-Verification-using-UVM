package agent_slave;
`include "uvm_macros.svh"
import uvm_pkg::*;
import config_slave_pkg::*;
import sequencer_slave::*;
import driver_slave::*;
import monitor_slave::*;
import sequence_slave_item::*;
class agent_slave extends uvm_agent;
`uvm_component_utils(agent_slave)

    slave_config_obj cfg;
    sequencer_slave seq_slave;
    driver_slave drv_slave;
    monitor_slave mon_slave;
    
    uvm_analysis_port#(sequence_slave_item) agent_cov_ap;

    function new(string name = "agent_slave", uvm_component parent = null);
        super.new(name, parent);
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if(!uvm_config_db#(slave_config_obj)::get(this, "", "second_key_2", cfg))begin
            `uvm_fatal("build_phase", "Config object not get in agent class")       
             end
        if (cfg.uvm_enum_slave==1) begin
            seq_slave = sequencer_slave::type_id::create("seq_slave", this);
            drv_slave = driver_slave::type_id::create("drv_slave", this);
        end 
        mon_slave = monitor_slave::type_id::create("mon_slave", this);
        agent_cov_ap = new("agent_cov_ap", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        if (cfg.uvm_enum_slave==1) begin
            drv_slave.if_slave = cfg.if_slave;
            drv_slave.seq_item_port.connect(seq_slave.seq_item_export);
        end

        mon_slave.if_slave = cfg.if_slave;
        mon_slave.mon_ap.connect(agent_cov_ap);
    endfunction    
endclass
    
endpackage