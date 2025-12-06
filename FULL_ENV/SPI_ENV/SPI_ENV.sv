package SPI_ENV_PKG;
    import uvm_pkg::*;
    import SPI_AGENT_PKG::*;
    import SPI_SCOREBOARD_PKG::*;
    import SPI_COVERAGE_COLLECTOR_PKG::*;

    `include "uvm_macros.svh"

    class SPI_ENV extends uvm_env;
        `uvm_component_utils(SPI_ENV)

        SPI_AGENT SPI_agent;
        SPI_SCOREBOARD SPI_sb;
        SPI_COVERAGE_COLLECTOR SPI_coverage;
        
        function new(string name = "SPI_ENV", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            `uvm_info("build_phase", "build phase of the env class", UVM_LOW)
            SPI_agent = SPI_AGENT::type_id::create("SPI_agent", this);
            SPI_sb = SPI_SCOREBOARD::type_id::create("SPI_sb", this);
            SPI_coverage = SPI_COVERAGE_COLLECTOR::type_id::create("SPI_coverage", this);
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            `uvm_info("connect_phase", "connect phase of the env class", UVM_LOW)
            SPI_agent.agent_analysis_port.connect(SPI_coverage.coverage_export);
            SPI_agent.agent_analysis_port.connect(SPI_sb.sb_export);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            `uvm_info("run_phase", "run phase of the env class", UVM_LOW)
        endtask
        
    endclass
endpackage

