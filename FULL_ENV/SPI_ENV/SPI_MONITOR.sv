package SPI_MONITOR_PKG;
    import uvm_pkg::*;
    import SPI_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_MONITOR extends uvm_monitor;
        `uvm_component_utils(SPI_MONITOR)

        SPI_SEQUENCE_ITEM item;
        virtual SPI_if SPI_mon_vif;
        virtual SPI_golden_if GM_mon_vif;
        uvm_analysis_port #(SPI_SEQUENCE_ITEM) analysis_port;

        function new(string name = "SPI_MONITOR", uvm_component parent = null);
            super.new(name, parent);
            analysis_port = new("analysis_port", this);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            `uvm_info("run_phase", "run phase of the monitor class", UVM_LOW)
            forever begin
                item = SPI_SEQUENCE_ITEM::type_id::create("item");
            /////////////////////////////////////////////
            // Waiting for the negative clock edge
            // to capture the correct data
            /////////////////////////////////////////////
                @(negedge SPI_mon_vif.clk);
            /////////////////////////////////////////////
            // Monitoring the data of the DUT
            // Bin Level ------> Transaction Level
            /////////////////////////////////////////////
                item.MOSI     = SPI_mon_vif.MOSI; 
                item.rst_n    = SPI_mon_vif.rst_n; 
                item.SS_n     = SPI_mon_vif.SS_n; 
                item.tx_valid = SPI_mon_vif.tx_valid; 
                item.tx_data  = SPI_mon_vif.tx_data; 
                item.rx_data  = SPI_mon_vif.rx_data;
                item.rx_valid = SPI_mon_vif.rx_valid; 
                item.MISO     = SPI_mon_vif.MISO; 
            /////////////////////////////////////////////
            // Monitoring the data of the Golden Model
            // Bin Level ------> Transaction Level
            /////////////////////////////////////////////
                item.rx_data_g  = GM_mon_vif.rx_data_g;
                item.rx_valid_g = GM_mon_vif.rx_valid_g;
                item.MISO_g     = GM_mon_vif.MISO_g;
            /////////////////////////////////////////////
            // Sending the transaction to SB and CC
            // Bin Level ------> Transaction Level
            /////////////////////////////////////////////
                analysis_port.write(item);
            end
        endtask
    endclass

    
endpackage


