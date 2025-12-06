
package RAM_SEQUENCER_PKG;
    import uvm_pkg::*;
    import RAM_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class RAM_SEQUENCER extends uvm_sequencer#(RAM_SEQUENCE_ITEM);
        `uvm_component_utils(RAM_SEQUENCER)

        function new (string name = "RAM_SEQUENCER", uvm_component parent = null);
            super.new(name, parent);
        endfunction

    endclass
endpackage  


