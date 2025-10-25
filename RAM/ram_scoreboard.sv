package ram_scoreboard_pkg;
    import uvm_pkg::*;
    import shared_pkg::*;
    import ram_seq_item_pkg::*;
 `include "uvm_macros.svh"
 class ram_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(ram_scoreboard)
    uvm_analysis_export #(ram_seq_item) sb_export;
    uvm_tlm_analysis_fifo #(ram_seq_item) sb_fifo;
    ram_seq_item seq_item_sb;
    logic [7:0] dout_exp;
    logic tx_valid_exp;

    function new(string name = "ram_scoreboard",uvm_component parent = null);
        super.new(name,parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        sb_export = new("sb_export",this);
        sb_fifo = new("sb_fifo",this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        sb_export.connect(sb_fifo.analysis_export);
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        forever begin
            sb_fifo.get(seq_item_sb);
            //ref_model(seq_item_sb);
            if (seq_item_sb.dout == seq_item_sb.dout_ref && seq_item_sb.tx_valid == seq_item_sb.tx_valid_ref) begin
                `uvm_info("run_phase",$sformatf("Comparison is right , DUT=%s",seq_item_sb.convert2string()),UVM_HIGH);
                correct_count++;
            end else begin
                `uvm_error("run_phase",$sformatf("Comparison failed , DUT=%s  ,  dout_ref =%d , tx_valid_ref =%b"
                   ,seq_item_sb.convert2string(),seq_item_sb.dout_ref,seq_item_sb.tx_valid_ref));
                   error_count++;
            end
        end
    endtask  

    /*task ref_model(ram_seq_item seq_item_sb);
    // Static variables to retain state across calls
    static bit [7:0] MEM [255:0];
    static bit [7:0] Wr_Addr;
    static bit [7:0] Rd_Addr;

    if (!seq_item_sb.rst_n) begin
        dout_exp      = 0;
        tx_valid_exp  = 0;
        Wr_Addr       = 0;
        Rd_Addr       = 0;
    end
    else begin
        if (seq_item_sb.rx_valid) begin
            case (seq_item_sb.din[9:8])
                2'b00: begin 
                Wr_Addr = seq_item_sb.din[7:0];
                end            // Write Address
                2'b01: begin
                MEM[Wr_Addr] = seq_item_sb.din[7:0];
                end         // Write Data
                2'b10: begin
                Rd_Addr = seq_item_sb.din[7:0];
                end              // Read Address
                2'b11: dout_exp = MEM[Rd_Addr];         // Read Data
                default: dout_exp = 0;
            endcase
            tx_valid_exp = (seq_item_sb.din[9] && seq_item_sb.din[8] && seq_item_sb.rx_valid) ? 1'b1 : 1'b0;
        end
        
    end
endtask*/

    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info("rerort_phase",$sformatf("Total right is :%d",correct_count),UVM_MEDIUM);
        `uvm_info("rerort_phase",$sformatf("Total not right is :%d",error_count),UVM_MEDIUM);
    endfunction

    endclass
    endpackage
