
package SPI_WRAPPER_SEQUENCER_PKG;
    import uvm_pkg::*;
    import SPI_WRAPPER_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_WRAPPER_SEQUENCER extends uvm_sequencer#(SPI_WRAPPER_SEQUENCE_ITEM);
        `uvm_component_utils(SPI_WRAPPER_SEQUENCER)

        function new (string name = "SPI_WRAPPER_SEQUENCER", uvm_component parent = null);
            super.new(name, parent);
        endfunction

    endclass
endpackage  


