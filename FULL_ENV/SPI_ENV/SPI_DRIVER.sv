package SPI_DRIVER_PKG;
    import uvm_pkg::*;
    import SPI_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_DRIVER extends uvm_driver#(SPI_SEQUENCE_ITEM);
        `uvm_component_utils(SPI_DRIVER)

        virtual SPI_if SPI_driver_vif;
        virtual SPI_golden_if GM_driver_vif;
        SPI_SEQUENCE_ITEM item;
        
        function new(string name = "SPI_DRIVER", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            `uvm_info("run_phase", "run phase of the test class", UVM_LOW)

            forever begin
                item = SPI_SEQUENCE_ITEM::type_id::create("item"); 
                seq_item_port.get_next_item(item);
            /////////////////////////////////////////////
            // Sending inputs to the DUT
            // Transaction Level ------> Bin Level
            /////////////////////////////////////////////
                SPI_driver_vif.MOSI     = item.MOSI; 
                SPI_driver_vif.rst_n    = item.rst_n; 
                SPI_driver_vif.SS_n     = item.SS_n; 
                SPI_driver_vif.tx_valid = item.tx_valid; 
                SPI_driver_vif.tx_data  = item.tx_data; 

            /////////////////////////////////////////////
            // Sending inputs to the Golden Model
            // Transaction Level ------> Bin Level
            /////////////////////////////////////////////
                GM_driver_vif.MOSI     = item.MOSI; 
                GM_driver_vif.rst_n    = item.rst_n; 
                GM_driver_vif.SS_n     = item.SS_n; 
                GM_driver_vif.tx_valid = item.tx_valid; 
                GM_driver_vif.tx_data  = item.tx_data; 
             
            /////////////////////////////////////////////
            // Waiting for the next negative edge 
            // of the clock to send the inputs
            /////////////////////////////////////////////
                @(negedge SPI_driver_vif.clk);
                seq_item_port.item_done();
                end
        endtask
    endclass
endpackage

