package coverage_slave;
`include "uvm_macros.svh"
import uvm_pkg::*;
import shared_pkg::*;
import sequence_slave_item::*;
class coverage_slave extends uvm_component;

    `uvm_component_utils(coverage_slave)
    sequence_slave_item item;
    uvm_analysis_export#(sequence_slave_item) cov_export;
    uvm_tlm_analysis_fifo#(sequence_slave_item) cov_fifo;

    covergroup cov1;

 rx_data_cp : coverpoint item.rx_data[9:8] {
      bins all_values[] = {2'b00, 2'b01, 2'b10, 2'b11};

      bins write_address_write_data = (2'b00 => 2'b01);
      bins write_address_read_address = (2'b00 => 2'b10); 

      bins write_data_write_address = (2'b01 => 2'b00);
      bins write_data_read_data = (2'b01 => 2'b11);

      bins read_address_write_address = (2'b10 => 2'b00);
      bins read_address_read_data = (2'b10 => 2'b11);

      bins read_data_write_data = (2'b11 => 2'b01);
      bins read_data_read_address = (2'b11 => 2'b10);
    }  

   SS_n_cp : coverpoint item.SS_n {
      bins normal_transaction  = (1 => 0 [*13] => 1);
      bins read_transaction = (1 => 0 [*23] => 1);
    }

MOSI_cp : coverpoint keep_arr[10:8]  {
      bins write_address = {3'b000};
      bins write_data    = {3'b001};
      bins read_address  = {3'b110};
      bins read_data     = {3'b111};
      bins others[]      = default; 
    }

    cross_ss_mosi : cross SS_n_cp, MOSI_cp {
      option.cross_auto_bin_max = 0;
      bins b1 = binsof(SS_n_cp.normal_transaction) && binsof(MOSI_cp.write_address);
      bins b2 = binsof(SS_n_cp.normal_transaction) && binsof(MOSI_cp.write_data);
      bins b3 = binsof(SS_n_cp.normal_transaction) && binsof(MOSI_cp.read_address);
      bins b4 = binsof(SS_n_cp.read_transaction) && binsof(MOSI_cp.read_data);
    }

    endgroup

    function new(string name = "coverage_slave", uvm_component parent = null);
        super.new(name, parent);
        cov1 = new();
    endfunction

   function void build_phase(uvm_phase phase);
        super.build_phase(phase);
       cov_export = new("cov_export", this);
         cov_fifo = new("cov_fifo", this);

    endfunction
    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        cov_export.connect(cov_fifo.analysis_export);
    endfunction    

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        forever begin
        cov_fifo.get(item);
        cov1.sample();       
        end
    endtask    
endclass     

    
endpackage