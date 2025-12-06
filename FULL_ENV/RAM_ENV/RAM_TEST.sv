package RAM_TEST_PKG;
    `include "uvm_macros.svh"
    import uvm_pkg::*;
    import RAM_ENV_PKG::*;
    import RAM_RST_SEQUENCE_PKG::*;
    import RAM_RD_WR_SEQUENCE_PKG::*;
    import RAM_WR_ONLY_SEQUENCE_PKG::*;
    import RAM_RD_ONLY_SEQUENCE_PKG::*;
    import RAM_CONFIG_OBJ_PKG::*;

    class RAM_TEST extends uvm_test;
        `uvm_component_utils(RAM_TEST)

        RAM_ENV RAM_env;
        RAM_RST_SEQUENCE RAM_rst_seq;
        RAM_RD_WR_SEQUENCE RAM_rd_wr_seq;
        RAM_WR_ONLY_SEQUENCE RAM_wr_only_seq;
        RAM_RD_ONLY_SEQUENCE RAM_rd_only_seq;
        RAM_CONFIG_OBJ RAM_config_obj_test;

        function new(string name = "RAM_TEST", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            `uvm_info("build_phase", "build phase of the test class", UVM_LOW)
            RAM_env = RAM_ENV::type_id::create("RAM_env", this);
            RAM_rst_seq = RAM_RST_SEQUENCE::type_id::create("RAM_rst_seq");
            RAM_rd_wr_seq = RAM_RD_WR_SEQUENCE::type_id::create("RAM_rd_wr_seq");
            RAM_wr_only_seq = RAM_WR_ONLY_SEQUENCE::type_id::create("RAM_wr_only_seq");
            RAM_rd_only_seq = RAM_RD_ONLY_SEQUENCE::type_id::create("RAM_rd_only_seq");
            RAM_config_obj_test = RAM_CONFIG_OBJ::type_id::create("RAM_config_obj_test");

        ////////////////////////////////////////////////////////////////////////////////////
        // put is_active parameter equal UVM_ACTIVE ------>
        // if you will use the SPI environment individually
        // put is_active parameter equal UVM_PASSIVE ------>
        // if you will use the SPI environment in another environment
        ////////////////////////////////////////////////////////////////////////////////////
            RAM_config_obj_test.is_active = UVM_ACTIVE;
            //RAM_config_obj_test.is_active = UVM_PASSIVE;

        ////////////////////////////////////////////////////////////////////////////////////
        // Retrieve the virtual interfaces from the top module
        // Ensure that it is retrieved successfully
        ////////////////////////////////////////////////////////////////////////////////////
            if(!uvm_config_db #(virtual RAM_if)::get(this, "", "RAM_VIF", RAM_config_obj_test.RAM_config_vif))
                `uvm_fatal("build_phase", "Failed to get virtual interface")

            if(!uvm_config_db #(virtual RAM_golden_if)::get(this, "", "GM_VIF", RAM_config_obj_test.RAM_GM_config_vif))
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
            RAM_rst_seq.start(RAM_env.RAM_agent.RAM_seqr);
            `uvm_info("run_phase", "Reset is Deasserted", UVM_LOW)

            `uvm_info("run_phase", "Write Only Sequence Started", UVM_LOW)
            RAM_wr_only_seq.start(RAM_env.RAM_agent.RAM_seqr);
            `uvm_info("run_phase", "Write Only Sequence Ended", UVM_LOW)

            `uvm_info("run_phase", "Read Only Sequence Started", UVM_LOW)
            RAM_rd_only_seq.start(RAM_env.RAM_agent.RAM_seqr);
            `uvm_info("run_phase", "Read Only Sequence Ended", UVM_LOW)

            `uvm_info("run_phase", "Read Write Sequence Started", UVM_LOW)
            RAM_rd_wr_seq.start(RAM_env.RAM_agent.RAM_seqr);
            `uvm_info("run_phase", "Read Write Sequence Ended", UVM_LOW)

            phase.drop_objection(this);
        endtask
    endclass
endpackage
