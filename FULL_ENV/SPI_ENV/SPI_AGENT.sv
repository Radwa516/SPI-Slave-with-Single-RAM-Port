package SPI_AGENT_PKG;
    import uvm_pkg::*;
    import SPI_DRIVER_PKG::*;
    import SPI_MONITOR_PKG::*;
    import SPI_SEQUENCER_PKG::*;
    import SPI_CONFIG_OBJ_PKG::*;
    import SPI_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_AGENT extends uvm_agent;
        `uvm_component_utils(SPI_AGENT)

        SPI_DRIVER    SPI_drv;
        SPI_MONITOR   SPI_mon;
        SPI_SEQUENCER SPI_seqr;

        SPI_CONFIG_OBJ SPI_cfg;

        uvm_analysis_port #(SPI_SEQUENCE_ITEM) agent_analysis_port;

        function new(string name = "SPI_reg_agent", uvm_component parent = null);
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

            if(!uvm_config_db#(SPI_CONFIG_OBJ)::get(this, "", "SPI_CFG", SPI_cfg)) begin
               `uvm_fatal("build_phase", "Unable to get configration object") 
            end

        ////////////////////////////////////////////////////////////////////////////////////
        // Building the driver and the sequencer if the agent is active
        // Building the monitor only if the agent is passive
        ////////////////////////////////////////////////////////////////////////////////////
            if (SPI_cfg.is_active == UVM_ACTIVE) begin
                SPI_drv  = SPI_DRIVER::type_id::create("SPI_drv", this);
                SPI_seqr = SPI_SEQUENCER::type_id::create("SPI_seqr", this);
            end

            SPI_mon  = SPI_MONITOR::type_id::create("SPI_mon", this);
            

        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);

            if (SPI_cfg.is_active == UVM_ACTIVE) begin
                SPI_drv.SPI_driver_vif = SPI_cfg.SPI_config_vif;
                SPI_drv.GM_driver_vif = SPI_cfg.SPI_GM_config_vif;
            // connecting driver with sequencer 
                SPI_drv.seq_item_port.connect(SPI_seqr.seq_item_export);
            end
            

            SPI_mon.SPI_mon_vif = SPI_cfg.SPI_config_vif;
            SPI_mon.GM_mon_vif = SPI_cfg.SPI_GM_config_vif;

            // connecting the port of the monitor with the port of the agent
            SPI_mon.analysis_port.connect(agent_analysis_port);
            
        endfunction

    endclass

    
endpackage
