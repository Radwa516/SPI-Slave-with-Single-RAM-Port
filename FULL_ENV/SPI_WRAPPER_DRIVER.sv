package SPI_WRAPPER_DRIVER_PKG;
    import uvm_pkg::*;
    import SPI_WRAPPER_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_WRAPPER_DRIVER extends uvm_driver#(SPI_WRAPPER_SEQUENCE_ITEM);
        `uvm_component_utils(SPI_WRAPPER_DRIVER)

        virtual SPI_WRAPPER_if SPI_WRAPPER_driver_vif;
        virtual SPI_WRAPPER_golden_if GM_driver_vif;
        SPI_WRAPPER_SEQUENCE_ITEM item;
        
        function new(string name = "SPI_WRAPPER_DRIVER", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            `uvm_info("run_phase", "run phase of the test class", UVM_LOW)

            forever begin
                item = SPI_WRAPPER_SEQUENCE_ITEM::type_id::create("item"); 
                seq_item_port.get_next_item(item);
            /////////////////////////////////////////////
            // Sending inputs to the DUT
            // Transaction Level ------> Bin Level
            /////////////////////////////////////////////
                SPI_WRAPPER_driver_vif.rst_n = item.rst_n; 
                SPI_WRAPPER_driver_vif.MOSI  = item.MOSI; 
                SPI_WRAPPER_driver_vif.SS_n  = item.SS_n; 
            /////////////////////////////////////////////
            // Sending inputs to the Golden Model
            // Transaction Level ------> Bin Level
            /////////////////////////////////////////////
                GM_driver_vif.rst_n = item.rst_n; 
                GM_driver_vif.MOSI  = item.MOSI; 
                GM_driver_vif.SS_n  = item.SS_n; 
            /////////////////////////////////////////////
            // Waiting for the next negative edge 
            // of the clock to send the inputs
            /////////////////////////////////////////////   
                @(negedge SPI_WRAPPER_driver_vif.clk);
                seq_item_port.item_done();
                end
        endtask
    endclass
endpackage

