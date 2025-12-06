package RAM_ENV_PKG;
    import uvm_pkg::*;
    import RAM_AGENT_PKG::*;
    import RAM_SCOREBOARD_PKG::*;
    import RAM_COVERAGE_COLLECTOR_PKG::*;

    `include "uvm_macros.svh"

    class RAM_ENV extends uvm_env;
        `uvm_component_utils(RAM_ENV)

        RAM_AGENT RAM_agent;
        RAM_SCOREBOARD RAM_sb;
        RAM_COVERAGE_COLLECTOR RAM_coverage;
        
        function new(string name = "RAM_ENV", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            `uvm_info("build_phase", "build phase of the env class", UVM_LOW)
            RAM_agent = RAM_AGENT::type_id::create("RAM_agent", this);
            RAM_sb = RAM_SCOREBOARD::type_id::create("RAM_sb", this);
            RAM_coverage = RAM_COVERAGE_COLLECTOR::type_id::create("RAM_coverage", this);
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            `uvm_info("connect_phase", "connect phase of the env class", UVM_LOW)
            RAM_agent.agent_analysis_port.connect(RAM_coverage.coverage_export);
            RAM_agent.agent_analysis_port.connect(RAM_sb.sb_export);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            `uvm_info("run_phase", "run phase of the env class", UVM_LOW)
        endtask
        
    endclass
endpackage

