package SPI_WRAPPER_TEST_PKG;
    `include "uvm_macros.svh"
    import uvm_pkg::*;
    import SPI_WRAPPER_ENV_PKG::*;
    //`include "SPI_ENV/SPI_ENV.sv"
    import SPI_ENV_PKG::*;
    import RAM_ENV_PKG::*;

    import SPI_WRAPPER_RST_SEQUENCE_PKG::*;
    import SPI_WRAPPER_RD_WR_SEQUENCE_PKG::*;
    import SPI_WRAPPER_WR_ONLY_SEQUENCE_PKG::*;
    import SPI_WRAPPER_RD_ONLY_SEQUENCE_PKG::*;

    import SPI_WRAPPER_CONFIG_OBJ_PKG::*;
    import SPI_CONFIG_OBJ_PKG::*;
    import RAM_CONFIG_OBJ_PKG::*;


    class SPI_WRAPPER_TEST extends uvm_test;
        `uvm_component_utils(SPI_WRAPPER_TEST)

        SPI_WRAPPER_ENV SPI_WRAPPER_env;
        SPI_ENV SPI_env;
        RAM_ENV ram_env;

        SPI_WRAPPER_RST_SEQUENCE SPI_WRAPPER_rst_seq;
        SPI_WRAPPER_RD_WR_SEQUENCE SPI_WRAPPER_rd_wr_seq;
        SPI_WRAPPER_WR_ONLY_SEQUENCE SPI_WRAPPER_wr_only_seq;
        SPI_WRAPPER_RD_ONLY_SEQUENCE SPI_WRAPPER_rd_only_seq;

        SPI_WRAPPER_CONFIG_OBJ SPI_WRAPPER_config_obj_test;
        SPI_CONFIG_OBJ SPI_config_obj_test;
        RAM_CONFIG_OBJ RAM_config_obj_test;

        function new(string name = "SPI_WRAPPER_TEST", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            `uvm_info("build_phase", "build phase of the test class", UVM_LOW)
            SPI_WRAPPER_env = SPI_WRAPPER_ENV::type_id::create("SPI_WRAPPER_env", this);
            SPI_env = SPI_ENV::type_id::create("SPI_env", this);
            ram_env = RAM_ENV::type_id::create("ram_env", this);

            SPI_WRAPPER_rst_seq = SPI_WRAPPER_RST_SEQUENCE::type_id::create("SPI_WRAPPER_rst_seq");
            SPI_WRAPPER_rd_wr_seq = SPI_WRAPPER_RD_WR_SEQUENCE::type_id::create("SPI_WRAPPER_rd_wr_seq");
            SPI_WRAPPER_wr_only_seq = SPI_WRAPPER_WR_ONLY_SEQUENCE::type_id::create("SPI_WRAPPER_wr_only_seq");
            SPI_WRAPPER_rd_only_seq = SPI_WRAPPER_RD_ONLY_SEQUENCE::type_id::create("SPI_WRAPPER_rd_only_seq");

            SPI_WRAPPER_config_obj_test = SPI_WRAPPER_CONFIG_OBJ::type_id::create("SPI_WRAPPER_config_obj_test");
            SPI_config_obj_test = SPI_CONFIG_OBJ::type_id::create("SPI_config_obj_test");
            RAM_config_obj_test = RAM_CONFIG_OBJ::type_id::create("RAM_config_obj_test");

///////////////////////////////////////////////////////////////////////////////////////////////////////
// put is_active parameter equal UVM_ACTIVE ------>
// for the main environment (SPI wrapper env)
// put is_active parameter equal UVM_PASSIVE ------>
// for SPI environment and RAM environment
///////////////////////////////////////////////////////////////////////////////////////////////////////
            SPI_WRAPPER_config_obj_test.is_active = UVM_ACTIVE;
            SPI_config_obj_test.is_active = UVM_PASSIVE;
            RAM_config_obj_test.is_active = UVM_PASSIVE;

/////////////////////////////////////////////////////////////////////////////////////////////////////
// Retrieve the virtual interfaces from the top module
// Ensure that it is retrieved successfully
////////////////////////////////////////////SPI WRAPPER//////////////////////////////////////////////////////////
            if(!uvm_config_db #(virtual SPI_WRAPPER_if)::get(this, "", "SPI_WRAPPER_VIF", SPI_WRAPPER_config_obj_test.SPI_WRAPPER_config_vif))
                `uvm_fatal("build_phase", "Failed to get virtual interface")

            if(!uvm_config_db #(virtual SPI_WRAPPER_golden_if)::get(this, "", "SPI_WRAPPER_GM_VIF", SPI_WRAPPER_config_obj_test.SPI_WRAPPER_GM_config_vif))
                `uvm_fatal("build_phase", "Failed to get virtual interface")

            uvm_config_db #(SPI_WRAPPER_CONFIG_OBJ)::set(this, "*", "SPI_WRAPPER_CFG", SPI_WRAPPER_config_obj_test);
////////////////////////////////////////////SPI SLAVE//////////////////////////////////////////////////////////
             if(!uvm_config_db #(virtual SPI_if)::get(this, "", "SPI_VIF", SPI_config_obj_test.SPI_config_vif))
                `uvm_fatal("build_phase", "Failed to get virtual interface")

            if(!uvm_config_db #(virtual SPI_golden_if)::get(this, "", "SPI_GM_VIF", SPI_config_obj_test.SPI_GM_config_vif))
                `uvm_fatal("build_phase", "Failed to get virtual interface")

            uvm_config_db #(SPI_CONFIG_OBJ)::set(this, "*", "SPI_CFG", SPI_config_obj_test);
////////////////////////////////////////////Single Port RAM//////////////////////////////////////////////////////////
             if(!uvm_config_db #(virtual RAM_if)::get(this, "", "RAM_VIF", RAM_config_obj_test.RAM_config_vif))
                `uvm_fatal("build_phase", "Failed to get virtual interface")

            if(!uvm_config_db #(virtual RAM_golden_if)::get(this, "", "RAM_GM_VIF", RAM_config_obj_test.RAM_GM_config_vif))
                `uvm_fatal("build_phase", "Failed to get virtual interface")

            uvm_config_db #(RAM_CONFIG_OBJ)::set(this, "*", "RAM_CFG", RAM_config_obj_test);

            

        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            `uvm_info("connect_phase", "connect phase of the test class", UVM_LOW)
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);

            `uvm_info("run_phase", "Reset is Asserted", UVM_LOW)
            SPI_WRAPPER_rst_seq.start(SPI_WRAPPER_env.SPI_WRAPPER_agent.SPI_WRAPPER_seqr);
            `uvm_info("run_phase", "Reset is Deasserted", UVM_LOW)

            `uvm_info("run_phase", "Write Only Sequence Started", UVM_LOW)
            SPI_WRAPPER_wr_only_seq.start(SPI_WRAPPER_env.SPI_WRAPPER_agent.SPI_WRAPPER_seqr);
            `uvm_info("run_phase", "Write Only Sequence Ended", UVM_LOW)

            `uvm_info("run_phase", "Read Only Sequence Started", UVM_LOW)
            SPI_WRAPPER_rd_only_seq.start(SPI_WRAPPER_env.SPI_WRAPPER_agent.SPI_WRAPPER_seqr);
            `uvm_info("run_phase", "Read Only Sequence Ended", UVM_LOW)

            `uvm_info("run_phase", "Read Write Sequence Started", UVM_LOW)
            SPI_WRAPPER_rd_wr_seq.start(SPI_WRAPPER_env.SPI_WRAPPER_agent.SPI_WRAPPER_seqr);
            `uvm_info("run_phase", "Read Write Sequence Ended", UVM_LOW)

            phase.drop_objection(this);
        endtask
    endclass
endpackage
