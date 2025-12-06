package SPI_TEST_PKG;
    `include "uvm_macros.svh"
    import uvm_pkg::*;
    import SPI_ENV_PKG::*;
    import SPI_RST_SEQUENCE_PKG::*;
    import SPI_SEQUENCE_PKG::*;
    import SPI_CONFIG_OBJ_PKG::*;

    class SPI_TEST extends uvm_test;
        `uvm_component_utils(SPI_TEST)

        SPI_ENV SPI_env;
        SPI_SEQUENCE SPI_seq;
        SPI_RST_SEQUENCE SPI_rst_seq;
        SPI_CONFIG_OBJ SPI_config_obj_test;

        function new(string name = "SPI_TEST", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            `uvm_info("build_phase", "build phase of the test class", UVM_LOW)
            SPI_env = SPI_ENV::type_id::create("SPI_env", this);
            SPI_seq = SPI_SEQUENCE::type_id::create("SPI_seq");
            SPI_rst_seq = SPI_RST_SEQUENCE::type_id::create("SPI_rst_seq");
            SPI_config_obj_test = SPI_CONFIG_OBJ::type_id::create("SPI_config_obj_test");

        ////////////////////////////////////////////////////////////////////////////////////
        // put is_active parameter equal UVM_ACTIVE ------>
        // if you will use the SPI environment individually
        // put is_active parameter equal UVM_PASSIVE ------>
        // if you will use the SPI environment in another environment
        ////////////////////////////////////////////////////////////////////////////////////
            SPI_config_obj_test.is_active = UVM_ACTIVE;

        ////////////////////////////////////////////////////////////////////////////////////
        // Retrieve the virtual interfaces from the top module
        // Ensure that it is retrieved successfully
        ////////////////////////////////////////////////////////////////////////////////////
            if(!uvm_config_db #(virtual SPI_if)::get(this, "", "SPI_VIF", SPI_config_obj_test.SPI_config_vif))
                `uvm_fatal("build_phase", "Failed to get virtual interface")

            if(!uvm_config_db #(virtual SPI_golden_if)::get(this, "", "GM_VIF", SPI_config_obj_test.SPI_GM_config_vif))
                `uvm_fatal("build_phase", "Failed to get virtual interface")

            uvm_config_db #(SPI_CONFIG_OBJ)::set(this, "*", "SPI_CFG", SPI_config_obj_test);

        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            `uvm_info("connect_phase", "connect phase of the test class", UVM_LOW)
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);
            
            `uvm_info("run_phase", "Reset is Asserted", UVM_LOW)
            SPI_rst_seq.start(SPI_env.SPI_agent.SPI_seqr);
            `uvm_info("run_phase", "Reset is Deasserted", UVM_LOW)

            `uvm_info("run_phase", "Stimulus Generation Started", UVM_LOW)
            SPI_seq.start(SPI_env.SPI_agent.SPI_seqr);
            `uvm_info("run_phase", "Stimulus Generation Ended", UVM_LOW)

            phase.drop_objection(this);
        endtask
    endclass
endpackage
