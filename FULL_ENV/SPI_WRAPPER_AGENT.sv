package SPI_WRAPPER_AGENT_PKG;
    import uvm_pkg::*;
    import SPI_WRAPPER_DRIVER_PKG::*;
    import SPI_WRAPPER_MONITOR_PKG::*;
    import SPI_WRAPPER_SEQUENCER_PKG::*;
    import SPI_WRAPPER_CONFIG_OBJ_PKG::*;
    import SPI_WRAPPER_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_WRAPPER_AGENT extends uvm_agent;
        `uvm_component_utils(SPI_WRAPPER_AGENT)

        SPI_WRAPPER_DRIVER    SPI_WRAPPER_drv;
        SPI_WRAPPER_MONITOR   SPI_WRAPPER_mon;
        SPI_WRAPPER_SEQUENCER SPI_WRAPPER_seqr;

        SPI_WRAPPER_CONFIG_OBJ SPI_WRAPPER_cfg;

        uvm_analysis_port #(SPI_WRAPPER_SEQUENCE_ITEM) agent_analysis_port;

        function new(string name = "SPI_WRAPPER_reg_agent", uvm_component parent = null);
            super.new(name, parent);
            agent_analysis_port = new("agent_analysis_port", this);
        endfunction
        
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            `uvm_info("build_phase", "build phase of the agent class", UVM_LOW)
        ////////////////////////////////////////////////////////////////////////////////////
        // Retrieve the configration object from the test
        // Ensure that it is retrieved successfully
        ////////////////////////////////////////////////////////////////////////////////////

            if(!uvm_config_db#(SPI_WRAPPER_CONFIG_OBJ)::get(this, "", "SPI_WRAPPER_CFG", SPI_WRAPPER_cfg)) begin
               `uvm_fatal("build_phase", "Unable to get configration object") 
            end

        ////////////////////////////////////////////////////////////////////////////////////
        // Building the driver and the sequencer if the agent is active
        // Building the monitor only if the agent is passive
        ////////////////////////////////////////////////////////////////////////////////////
            if (SPI_WRAPPER_cfg.is_active == UVM_ACTIVE) begin
                SPI_WRAPPER_drv  = SPI_WRAPPER_DRIVER::type_id::create("SPI_WRAPPER_drv", this);
                SPI_WRAPPER_seqr = SPI_WRAPPER_SEQUENCER::type_id::create("SPI_WRAPPER_seqr", this);
            end

            SPI_WRAPPER_mon  = SPI_WRAPPER_MONITOR::type_id::create("SPI_WRAPPER_mon", this);
            

        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);

            if (SPI_WRAPPER_cfg.is_active == UVM_ACTIVE) begin
                SPI_WRAPPER_drv.SPI_WRAPPER_driver_vif = SPI_WRAPPER_cfg.SPI_WRAPPER_config_vif;
                SPI_WRAPPER_drv.GM_driver_vif = SPI_WRAPPER_cfg.SPI_WRAPPER_GM_config_vif;
            // connecting driver with sequencer 
                SPI_WRAPPER_drv.seq_item_port.connect(SPI_WRAPPER_seqr.seq_item_export);
            end        

            SPI_WRAPPER_mon.SPI_WRAPPER_mon_vif = SPI_WRAPPER_cfg.SPI_WRAPPER_config_vif;
            SPI_WRAPPER_mon.GM_mon_vif = SPI_WRAPPER_cfg.SPI_WRAPPER_GM_config_vif;

            // connecting the port of the monitor with the port of the agent
            SPI_WRAPPER_mon.analysis_port.connect(agent_analysis_port);
            
        endfunction

    endclass

    
endpackage
