package SPI_WRAPPER_RST_SEQUENCE_PKG;
    import uvm_pkg::*;
    import SPI_WRAPPER_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_WRAPPER_RST_SEQUENCE extends uvm_sequence#(SPI_WRAPPER_SEQUENCE_ITEM);
        `uvm_object_utils(SPI_WRAPPER_RST_SEQUENCE)

        SPI_WRAPPER_SEQUENCE_ITEM item;

        function new (string name = "SPI_WRAPPER_RST_SEQUENCE");
            super.new(name);
        endfunction

///////////////////////////////////////////////////////////////////////////////////////////////////////
// asserting reset signal before starting the sequences 
///////////////////////////////////////////////////////////////////////////////////////////////////////                

        task body;
            item = SPI_WRAPPER_SEQUENCE_ITEM::type_id::create("item");
            start_item(item);
            item.rst_n = 1'b0;
            item.MOSI  = 1'b0;
            item.SS_n  = 1'b1;
            finish_item(item);
        endtask

    endclass
endpackage  



