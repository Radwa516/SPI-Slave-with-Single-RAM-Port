package RAM_MONITOR_PKG;
    import uvm_pkg::*;
    import RAM_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class RAM_MONITOR extends uvm_monitor;
        `uvm_component_utils(RAM_MONITOR)

        RAM_SEQUENCE_ITEM item;
        virtual RAM_if RAM_mon_vif;
        virtual RAM_golden_if GM_mon_vif;
        uvm_analysis_port #(RAM_SEQUENCE_ITEM) analysis_port;

        function new(string name = "RAM_MONITOR", uvm_component parent = null);
            super.new(name, parent);
            analysis_port = new("analysis_port", this);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            `uvm_info("run_phase", "run phase of the monitor class", UVM_LOW)
            forever begin
                item = RAM_SEQUENCE_ITEM::type_id::create("item");
            /////////////////////////////////////////////
            // Waiting for the negative clock edge
            // to capture the correct data
            /////////////////////////////////////////////
                @(negedge RAM_mon_vif.clk);
            /////////////////////////////////////////////
            // Monitoring the data of the DUT
            // Bin Level ------> Transaction Level
            /////////////////////////////////////////////
                item.rst_n      = RAM_mon_vif.rst_n; 
                item.rx_valid   = RAM_mon_vif.rx_valid; 
                item.din        = RAM_mon_vif.din;

                item.dout       = RAM_mon_vif.dout; 
                item.tx_valid   = RAM_mon_vif.tx_valid; 
            /////////////////////////////////////////////
            // Monitoring the data of the Golden Model
            // Bin Level ------> Transaction Level
            /////////////////////////////////////////////
                item.dout_g     = GM_mon_vif.dout_g; 
                item.tx_valid_g = GM_mon_vif.tx_valid_g; 
            /////////////////////////////////////////////
            // Sending the transaction to SB and CC
            // Bin Level ------> Transaction Level
            /////////////////////////////////////////////
                analysis_port.write(item);
            end
        endtask
    endclass

    
endpackage


