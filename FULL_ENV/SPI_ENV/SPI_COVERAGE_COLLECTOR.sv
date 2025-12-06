package SPI_COVERAGE_COLLECTOR_PKG;
    import uvm_pkg::*;
    import SPI_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_COVERAGE_COLLECTOR extends uvm_component;
        `uvm_component_utils(SPI_COVERAGE_COLLECTOR)

        SPI_SEQUENCE_ITEM item;
        uvm_analysis_export #(SPI_SEQUENCE_ITEM) coverage_export;
        uvm_tlm_analysis_fifo #(SPI_SEQUENCE_ITEM) coverage_fifo;

        covergroup CovCode;
            rx_data: coverpoint item.rx_data[9:8] {
                bins write_addr  = {2'b00};
                bins write_data  = {2'b01};
                bins read_addr   = {2'b10};
                bins read_data   = {2'b11};
                bins write_trans = (2'b00 => 2'b01);
                bins read_trans  = (2'b10 => 2'b11);
           }
           SS_n: coverpoint item.SS_n {
                bins normal_op    = (1 => 0[*12] => 1);
                bins read_data_op = (1 => 0[*22] => 1); 
                bins SS_n_0 = {0};
                bins SS_n_1 = {1};
           }
           MOSI: coverpoint item.MOSI {
                bins write_addr_trans = (0 => 0 => 0);
                bins write_data_trans = (0 => 0 => 1);
                bins read_addr_trans  = (1 => 1 => 0);
                bins read_data_trans  = (1 => 1 => 1); 
           }
           SS_MOSI: cross SS_n, MOSI {
                bins valid_comb = binsof(SS_n.SS_n_0);  
                option.cross_auto_bin_max = 0;
           }
        endgroup

        function new (string name = "SPI_COVERAGE_COLLECTOR", uvm_component parent = null);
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

