package scoreboard_slave;
`include "uvm_macros.svh"
import uvm_pkg::*;
import sequence_slave_item::*;
class scoreboard_slave extends uvm_scoreboard;
    `uvm_component_utils(scoreboard_slave)

    sequence_slave_item item;
    int correct_count = 0;
    int error_count = 0;

    uvm_analysis_export#(sequence_slave_item) sb_export;
    uvm_tlm_analysis_fifo#(sequence_slave_item) sb_fifo;

  
    function new(string name = "scoreboard_slave", uvm_component parent = null);
        super.new(name, parent);
        
    endfunction

   function void build_phase(uvm_phase phase);
        super.build_phase(phase);
       sb_export = new("sb_export", this);
         sb_fifo = new("sb_fifo", this);

    endfunction
    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        sb_export.connect(sb_fifo.analysis_export);
    endfunction    

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        forever begin
        sb_fifo.get(item);
        
          if (item.rx_data == item.rx_data_ref && item.rx_valid == item.rx_valid_ref && item.MISO == item.MISO_ref) begin
            correct_count++;
          end 
          else begin
            error_count++;
           `uvm_error("SCOREBOARD", $sformatf("Incorrect data: Expected %0d, Got %0d , MISO = %b , MISO_REF = %b , rx_valid = %b , rx_valid_ref = %b", item.rx_data_ref, item.rx_data,item.MISO,item.MISO_ref,item.rx_valid,item.rx_valid_ref))
          end
            
        end
    endtask 
    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info("rerort_phase",$sformatf("Total right is :%d",correct_count),UVM_MEDIUM);
        `uvm_info("rerort_phase",$sformatf("Total not right is :%d",error_count),UVM_MEDIUM);
    endfunction
endclass
    
endpackage