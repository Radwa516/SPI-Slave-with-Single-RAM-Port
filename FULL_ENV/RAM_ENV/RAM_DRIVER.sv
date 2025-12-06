package RAM_DRIVER_PKG;
    import uvm_pkg::*;
    import RAM_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class RAM_DRIVER extends uvm_driver#(RAM_SEQUENCE_ITEM);
        `uvm_component_utils(RAM_DRIVER)

        virtual RAM_if RAM_driver_vif;
        virtual RAM_golden_if GM_driver_vif;
        RAM_SEQUENCE_ITEM item;
        
        function new(string name = "RAM_DRIVER", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            `uvm_info("run_phase", "run phase of the driver class", UVM_LOW)

            forever begin
                item = RAM_SEQUENCE_ITEM::type_id::create("item"); 
                seq_item_port.get_next_item(item);
            /////////////////////////////////////////////
            // Sending inputs to the DUT
            // Transaction Level ------> Bin Level
            /////////////////////////////////////////////
                RAM_driver_vif.din      = item.din; 
                RAM_driver_vif.rst_n    = item.rst_n; 
                RAM_driver_vif.rx_valid = item.rx_valid; 
            /////////////////////////////////////////////
            // Sending inputs to the Golden Model
            // Transaction Level ------> Bin Level
            /////////////////////////////////////////////
                GM_driver_vif.din      = item.din; 
                GM_driver_vif.rst_n    = item.rst_n; 
                GM_driver_vif.rx_valid = item.rx_valid; 
            /////////////////////////////////////////////
            // Waiting for the next negative edge 
            // of the clock to send the inputs
            /////////////////////////////////////////////   
                @(negedge RAM_driver_vif.clk);
                seq_item_port.item_done();
                `uvm_info("run_phase", item.convert2string_stimulus(), UVM_MEDIUM)
                end
        endtask
    endclass
endpackage

