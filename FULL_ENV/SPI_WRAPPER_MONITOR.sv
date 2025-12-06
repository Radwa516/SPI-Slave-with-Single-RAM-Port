package SPI_WRAPPER_MONITOR_PKG;
    import uvm_pkg::*;
    import SPI_WRAPPER_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_WRAPPER_MONITOR extends uvm_monitor;
        `uvm_component_utils(SPI_WRAPPER_MONITOR)

        SPI_WRAPPER_SEQUENCE_ITEM item;
        virtual SPI_WRAPPER_if SPI_WRAPPER_mon_vif;
        virtual SPI_WRAPPER_golden_if GM_mon_vif;
        uvm_analysis_port #(SPI_WRAPPER_SEQUENCE_ITEM) analysis_port;

        function new(string name = "SPI_WRAPPER_MONITOR", uvm_component parent = null);
            super.new(name, parent);
            analysis_port = new("analysis_port", this);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            `uvm_info("run_phase", "run phase of the monitor class", UVM_LOW)
            forever begin
                item = SPI_WRAPPER_SEQUENCE_ITEM::type_id::create("item");
            /////////////////////////////////////////////
            // Waiting for the negative clock edge
            // to capture the correct data
            /////////////////////////////////////////////
                @(negedge SPI_WRAPPER_mon_vif.clk);
            /////////////////////////////////////////////
            // Monitoring the data of the DUT
            // Bin Level ------> Transaction Level
            /////////////////////////////////////////////
                item.rst_n  = SPI_WRAPPER_mon_vif.rst_n; 
                item.MOSI   = SPI_WRAPPER_mon_vif.MOSI; 
                item.SS_n   = SPI_WRAPPER_mon_vif.SS_n;

                item.MISO   = SPI_WRAPPER_mon_vif.MISO; 
            /////////////////////////////////////////////
            // Monitoring the data of the Golden Model
            // Bin Level ------> Transaction Level
            /////////////////////////////////////////////
                item.MISO_g = GM_mon_vif.MISO_g; 
            /////////////////////////////////////////////
            // Sending the transaction to SB and CC
            // Bin Level ------> Transaction Level
            /////////////////////////////////////////////
                analysis_port.write(item);
            end
        endtask
    endclass

    
endpackage


