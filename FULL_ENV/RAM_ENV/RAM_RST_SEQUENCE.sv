package RAM_RST_SEQUENCE_PKG;
    import uvm_pkg::*;
    import RAM_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class RAM_RST_SEQUENCE extends uvm_sequence#(RAM_SEQUENCE_ITEM);
        `uvm_object_utils(RAM_RST_SEQUENCE)

        RAM_SEQUENCE_ITEM item;

        function new (string name = "RAM_RST_SEQUENCE");
            super.new(name);
        endfunction

///////////////////////////////////////////////////////////////////////////////////////////////////////
// asserting reset signal before starting the sequences 
///////////////////////////////////////////////////////////////////////////////////////////////////////                
        task body;
            item = RAM_SEQUENCE_ITEM::type_id::create("item");
            start_item(item);
            item.rst_n = 1'b0;
            item.rx_valid = 1'b0;
            finish_item(item);
        endtask

    endclass
endpackage  



