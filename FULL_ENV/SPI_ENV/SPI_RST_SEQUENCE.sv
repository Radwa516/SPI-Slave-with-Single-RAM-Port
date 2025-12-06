package SPI_RST_SEQUENCE_PKG;
    import uvm_pkg::*;
    import SPI_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_RST_SEQUENCE extends uvm_sequence#(SPI_SEQUENCE_ITEM);
        `uvm_object_utils(SPI_RST_SEQUENCE)

        SPI_SEQUENCE_ITEM item;

        function new (string name = "SPI_RST_SEQUENCE");
            super.new(name);
        endfunction

///////////////////////////////////////////////////////////////////////////////////////////////////////
// asserting reset signal before starting the sequences 
///////////////////////////////////////////////////////////////////////////////////////////////////////                

        task body;
            item = SPI_SEQUENCE_ITEM::type_id::create("item");
            start_item(item);
            item.rst_n = 1'b0;
            item.SS_n = 1'b1; 
            item.tx_valid = 1'b0;
            item.tx_data = 0;
            item.MOSI = 1'b0; 
            finish_item(item);
        endtask

    endclass
endpackage  



