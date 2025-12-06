package SPI_SCOREBOARD_PKG;
    import uvm_pkg::*;
    import SPI_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_SCOREBOARD extends uvm_scoreboard;
        `uvm_component_utils(SPI_SCOREBOARD)

        SPI_SEQUENCE_ITEM item;
        uvm_analysis_export #(SPI_SEQUENCE_ITEM) sb_export;
        uvm_tlm_analysis_fifo #(SPI_SEQUENCE_ITEM) sb_fifo;

        int error_count = 0;
        int correct_count = 0;
        int tx_data_width_count = 0;

        function new(string name = "SPI_SCOREBOARD", uvm_component parent = null);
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
                // When the operation is read data
                // and when the tx valid is asserted
                // for eight clock cycles
                //////////////////////////////////////////////////////////////////////////////////////
                if (!item.SS_n) begin
                    IN.push_back(item.MOSI);   
                    if ({IN[0], IN[1], IN[2]} == {1'b1, 1'b1, 1'b1})  begin
                        if (item.tx_valid && (tx_data_width_count < 8)) begin
                            `uvm_info("run_phase [READ_DATA]", $sformatf("MISO[%0d]", tx_data_width_count), UVM_MEDIUM)
                            if ((item.MISO === item.MISO_g) && (item.rx_valid == item.rx_valid_g)) begin
                                `uvm_info("run_phase [READ_DATA]", "Correct output, Transaction received by the DUT", UVM_MEDIUM)
                                `uvm_info("run_phase [READ_DATA]", $sformatf("rx_valid = %0d, rx_valid_g = %0d", item.rx_valid, item.rx_valid_g), UVM_MEDIUM)
                                `uvm_info("run_phase [READ_DATA]", $sformatf("MISO     = %0d, MISO_g     = %0d", item.MISO, item.MISO_g), UVM_MEDIUM)
                                correct_count++;
                                tx_data_width_count++;
                            end
                            else begin
                                `uvm_error("run_phase [READ_DATA]", "Comparsion Faild, Transaction received by the DUT")
                                `uvm_info("run_phase [READ_DATA]", $sformatf("rx_valid = %0d, rx_valid_g = %0d", item.rx_valid, item.rx_valid_g), UVM_MEDIUM)
                                `uvm_info("run_phase [READ_DATA]", $sformatf("MISO     = %0d, MISO_g     = %0d", item.MISO, item.MISO_g), UVM_MEDIUM)
                                `uvm_fatal("run_phase [READ_DATA]", "Comparsion Faild, Transaction received by the DUT")
                                error_count++;
                                tx_data_width_count++;
                            end
                        end
                    end 
                ///////////////////////////////////////////////////////////////////////////////////////
                // Check if the output data (rx_data) is correct 
                // And check if the rx valid is asserted after the rx data is ready
                // Comparing the design outputs with the golden model outputs
                //////////////////////////////////////////////////////////////////////////////////////     
                    else if (item.rx_valid) begin
                        tx_data_width_count = 0;
                        if ((item.rx_data == item.rx_data_g) && (item.rx_valid == item.rx_valid_g)) begin
                            `uvm_info("run_phase [NOT_READ_DATA]", "Correct output, Transaction received by the DUT", UVM_MEDIUM)
                            `uvm_info("run_phase [NOT_READ_DATA]", $sformatf("rx_data  = %0d, rx_data_g  = %0d", item.rx_data, item.rx_data_g), UVM_MEDIUM)
                            `uvm_info("run_phase [NOT_READ_DATA]", $sformatf("rx_valid = %0d, rx_valid_g = %0d", item.rx_valid, item.rx_valid_g), UVM_MEDIUM)
                            correct_count++;
                        end
                        else begin
                            `uvm_error("run_phase [NOT_READ_DATA]", "Comparsion Faild, Transaction received by the DUT")
                            `uvm_info("run_phase [NOT_READ_DATA]", $sformatf("rx_data  = %0d, rx_data_g  = %0d", item.rx_data, item.rx_data_g), UVM_MEDIUM)
                            `uvm_info("run_phase [NOT_READ_DATA]", $sformatf("rx_valid = %0d, rx_valid_g = %0d", item.rx_valid, item.rx_valid_g), UVM_MEDIUM)
                            `uvm_fatal("run_phase [NOT_READ_DATA]", "Comparsion Faild, Transaction received by the DUT")
                            error_count++;
                        end
                    end            
                    end

                    else begin
                        IN.delete();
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



