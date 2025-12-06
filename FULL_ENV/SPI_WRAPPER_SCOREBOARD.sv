package SPI_WRAPPER_SCOREBOARD_PKG;
    import uvm_pkg::*;
    import SPI_WRAPPER_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_WRAPPER_SCOREBOARD extends uvm_scoreboard;
        `uvm_component_utils(SPI_WRAPPER_SCOREBOARD)

        SPI_WRAPPER_SEQUENCE_ITEM item;
        uvm_analysis_export #(SPI_WRAPPER_SEQUENCE_ITEM) sb_export;
        uvm_tlm_analysis_fifo #(SPI_WRAPPER_SEQUENCE_ITEM) sb_fifo;

        int error_count = 0;
        int correct_count = 0;

        function new(string name = "SPI_WRAPPER_SCOREBOARD", uvm_component parent = null);
            super.new(name, parent);
            sb_export = new("sb_export", this);
            sb_fifo   = new("analysis_export", this);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            `uvm_info("build_phase", "build phase of the Scoreboard class", UVM_LOW)
        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            sb_export.connect(sb_fifo.analysis_export);
        endfunction

        task run_phase(uvm_phase phase);
            bit IN[$];
            super.run_phase(phase);

            forever begin
                sb_fifo.get(item);
                ///////////////////////////////////////////////////////////////////////////////////////
                // Check if the output signal is correct 
                // Comparing the design output with the golden model output
                //////////////////////////////////////////////////////////////////////////////////////
                if (!item.SS_n) begin
                    if ((item.MISO === item.MISO_g)) begin
                        `uvm_info("run_phase [READ_DATA]", "Correct output, Transaction received by the DUT", UVM_MEDIUM)     
                        `uvm_info("run_phase [READ_DATA]", $sformatf("MISO = %0d, MISO_g = %0d", item.MISO, item.MISO_g), UVM_MEDIUM)
                        correct_count++;
                    end
                    else begin
                        `uvm_error("run_phase [READ_DATA]", "Comparsion Faild, Transaction received by the DUT")
                        `uvm_info("run_phase [READ_DATA]", $sformatf("MISO = %0d, MISO_g = %0d", item.MISO, item.MISO_g), UVM_MEDIUM)
                        `uvm_fatal("run_phase [READ_DATA]", "Comparsion Faild, Transaction received by the DUT")
                        error_count++;
                    end
                end
                
            end
        endtask

        function void report_phase(uvm_phase phase);
            super.report_phase(phase);
            `uvm_info("report_phase", $sformatf("Total Successful Transactions: %0d", correct_count), UVM_MEDIUM)
            `uvm_info("report_phase", $sformatf("Total Failed Transactions: %0d", error_count), UVM_MEDIUM)
        endfunction
    endclass

    
endpackage



