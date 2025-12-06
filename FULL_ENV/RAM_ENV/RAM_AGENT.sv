package RAM_AGENT_PKG;
    import uvm_pkg::*;
    import RAM_DRIVER_PKG::*;
    import RAM_MONITOR_PKG::*;
    import RAM_SEQUENCER_PKG::*;
    import RAM_CONFIG_OBJ_PKG::*;
    import RAM_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class RAM_AGENT extends uvm_agent;
        `uvm_component_utils(RAM_AGENT)

        RAM_DRIVER    RAM_drv;
        RAM_MONITOR   RAM_mon;
        RAM_SEQUENCER RAM_seqr;

        RAM_CONFIG_OBJ RAM_cfg;

        uvm_analysis_port #(RAM_SEQUENCE_ITEM) agent_analysis_port;

        function new(string name = "RAM_reg_agent", uvm_component parent = null);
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
            if(!uvm_config_db#(RAM_CONFIG_OBJ)::get(this, "", "RAM_CFG", RAM_cfg)) begin
               `uvm_fatal("build_phase", "Unable to get configration object") 
            end

        ////////////////////////////////////////////////////////////////////////////////////
        // Building the driver and the sequencer if the agent is active
        // Building the monitor only if the agent is passive
        ////////////////////////////////////////////////////////////////////////////////////
            if (RAM_cfg.is_active == UVM_ACTIVE) begin
                RAM_drv  = RAM_DRIVER::type_id::create("RAM_drv", this);
                RAM_seqr = RAM_SEQUENCER::type_id::create("RAM_seqr", this);
            end

            RAM_mon  = RAM_MONITOR::type_id::create("RAM_mon", this);
            

        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);

            if (RAM_cfg.is_active == UVM_ACTIVE) begin
                RAM_drv.RAM_driver_vif = RAM_cfg.RAM_config_vif;
                RAM_drv.GM_driver_vif = RAM_cfg.RAM_GM_config_vif;
            // connecting driver with sequencer 
                RAM_drv.seq_item_port.connect(RAM_seqr.seq_item_export);
            end
            

            RAM_mon.RAM_mon_vif = RAM_cfg.RAM_config_vif;
            RAM_mon.GM_mon_vif = RAM_cfg.RAM_GM_config_vif;

            // connecting the port of the monitor with the port of the agent
            RAM_mon.analysis_port.connect(agent_analysis_port);
            
        endfunction

    endclass

    
endpackage
