package ram_coverage_pkg;
    import uvm_pkg::*;
    import ram_seq_item_pkg::*;
    `include "uvm_macros.svh"
    class ram_coverage extends uvm_component;
     `uvm_component_utils(ram_coverage)
    uvm_analysis_export #(ram_seq_item) cov_export;
    uvm_tlm_analysis_fifo #(ram_seq_item) cov_fifo;
    ram_seq_item seq_item_cov; 

     covergroup cvr_gp;
     cp1 : coverpoint seq_item_cov.din[9:8]
     {
       bins write_addr = {2'b00};
       bins write_data = {2'b01};
       bins read_addr  = {2'b10};
       bins read_data  = {2'b11}; 
     }
     cp2 : coverpoint seq_item_cov.din[9:8]
     {
         bins wa_to_wd = (2'b00 => 2'b01);
     }   
     cp3 : coverpoint seq_item_cov.din[9:8]
     {
         bins ra_to_rd = (2'b10 => 2'b11);
     }   
     cp4 : coverpoint seq_item_cov.din[9:8]
     {
         bins wa_to_wd_to_ra_to_rd = (2'b00 => 2'b01 => 2'b10 => 2'b11);
     }
    cp_rx : coverpoint seq_item_cov.rx_valid {
     bins low  = {0};
     bins high = {1};
     }
    cp_tx : coverpoint seq_item_cov.tx_valid {
     bins low  = {0};
     bins high = {1};
     }
     c1 : cross cp1, cp_rx
      {
       ignore_bins rx_low = binsof(cp_rx.low);
      }
    c2 : cross cp1, cp_tx
    {
        option.cross_auto_bin_max = 0;
        bins check2 = binsof(cp1.read_data) && binsof(cp_tx.high);
    }
     endgroup

    function new(string name = "ram_coverage",uvm_component parent = null);
        super.new(name,parent);
        cvr_gp = new();
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        cov_export=new("cov_export",this);
        cov_fifo=new("cov_fifo",this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        cov_export.connect(cov_fifo.analysis_export);
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        forever begin
            cov_fifo.get(seq_item_cov);
            cvr_gp.sample();
        end
        endtask

    endclass 
endpackage
