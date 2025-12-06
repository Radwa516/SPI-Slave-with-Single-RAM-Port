package SPI_SEQUENCER_PKG;
    import uvm_pkg::*;
    import SPI_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_SEQUENCER extends uvm_sequencer#(SPI_SEQUENCE_ITEM);
        `uvm_component_utils(SPI_SEQUENCER)

        function new (string name = "SPI_SEQUENCER", uvm_component parent = null);
            super.new(name, parent);
        endfunction

    endclass
endpackage  


