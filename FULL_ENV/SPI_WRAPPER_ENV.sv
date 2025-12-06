package SPI_WRAPPER_ENV_PKG;
    import uvm_pkg::*;
    import SPI_WRAPPER_AGENT_PKG::*;
    import SPI_WRAPPER_SCOREBOARD_PKG::*;
    import SPI_WRAPPER_COVERAGE_COLLECTOR_PKG::*;

    `include "uvm_macros.svh"

    class SPI_WRAPPER_ENV extends uvm_env;
        `uvm_component_utils(SPI_WRAPPER_ENV)

        SPI_WRAPPER_AGENT SPI_WRAPPER_agent;
        SPI_WRAPPER_SCOREBOARD SPI_WRAPPER_sb;
        SPI_WRAPPER_COVERAGE_COLLECTOR SPI_WRAPPER_coverage;
        
        function new(string name = "SPI_WRAPPER_ENV", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            `uvm_info("build_phase", "build phase of the env class", UVM_LOW)
            SPI_WRAPPER_agent = SPI_WRAPPER_AGENT::type_id::create("SPI_WRAPPER_agent", this);
            SPI_WRAPPER_sb = SPI_WRAPPER_SCOREBOARD::type_id::create("SPI_WRAPPER_sb", this);
            SPI_WRAPPER_coverage = SPI_WRAPPER_COVERAGE_COLLECTOR::type_id::create("SPI_WRAPPER_coverage", this);
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            `uvm_info("connect_phase", "connect phase of the env class", UVM_LOW)
            SPI_WRAPPER_agent.agent_analysis_port.connect(SPI_WRAPPER_coverage.coverage_export);
            SPI_WRAPPER_agent.agent_analysis_port.connect(SPI_WRAPPER_sb.sb_export);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            `uvm_info("run_phase", "run phase of the env class", UVM_LOW)
        endtask
        
    endclass
endpackage

