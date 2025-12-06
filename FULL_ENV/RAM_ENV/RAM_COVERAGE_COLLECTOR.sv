package RAM_COVERAGE_COLLECTOR_PKG;
    import uvm_pkg::*;
    import RAM_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class RAM_COVERAGE_COLLECTOR extends uvm_component;
        `uvm_component_utils(RAM_COVERAGE_COLLECTOR)

        RAM_SEQUENCE_ITEM item;
        uvm_analysis_export #(RAM_SEQUENCE_ITEM) coverage_export;
        uvm_tlm_analysis_fifo #(RAM_SEQUENCE_ITEM) coverage_fifo;

        covergroup CovCode;
            din_9_8: coverpoint item.din[9:8] {
                bins WRITE_ADDR = {2'b00};
                bins WRITE_DATA = {2'b01};
                bins READ_ADDR  = {2'b10};
                bins READ_DATA  = {2'b11};
                bins WRDATA_WRADDR = (2'b00 => 2'b01);
                bins RDDATA_RDADDR = (2'b10 => 2'b11);
            }
            rx_valid: coverpoint item.rx_valid {
                bins rx_valid_0 = {0};
                bins rx_valid_1 = {1};
            }
            tx_valid: coverpoint item.tx_valid {
                bins tx_valid_0 = {0};
                bins tx_valid_1 = {1};
            }
            op_rx_valid_cross: cross din_9_8, rx_valid {
                bins rx_valid_high = binsof(rx_valid.rx_valid_1);
                option.cross_auto_bin_max = 0;
            }
            op_tx_valid_cross: cross din_9_8, tx_valid {
                bins din_9_8_RD_DATA = binsof(din_9_8.READ_DATA);
                option.cross_auto_bin_max = 0;
            }
            
        endgroup

        function new (string name = "RAM_COVERAGE_COLLECTOR", uvm_component parent = null);
            super.new(name, parent);
            CovCode = new();
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            `uvm_info("build_phase", "build phase of the CC class", UVM_LOW)
            coverage_export = new("coverage_export", this);
            coverage_fifo   = new("coverage_fifo", this);
        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            coverage_export.connect(coverage_fifo.analysis_export);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                coverage_fifo.get(item);
                CovCode.sample();
            end
        endtask

    endclass

    
endpackage

