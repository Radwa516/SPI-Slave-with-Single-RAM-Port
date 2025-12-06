
package RAM_WR_ONLY_SEQUENCE_PKG;
    import uvm_pkg::*;
    import RAM_PKG::*;
    import RAM_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class RAM_WR_ONLY_SEQUENCE extends uvm_sequence#(RAM_SEQUENCE_ITEM);
        `uvm_object_utils(RAM_WR_ONLY_SEQUENCE)

        RAM_SEQUENCE_ITEM item;

        function new (string name = "RAM_WR_ONLY_SEQUENCE");
            super.new(name);
        endfunction

///////////////////////////////////////////////////////////////////////////////////////////////////////
// Every Write Address operation shall always be followed by 
// either Write Address or Write Data operation.
///////////////////////////////////////////////////////////////////////////////////////////////////////
        task body;
            repeat(1000) begin
                item = RAM_SEQUENCE_ITEM::type_id::create("item");
                start_item(item);
                assert(item.randomize() with {
                        (din[ADDR_SIZE+1:ADDR_SIZE] == 2'b00 || 
                         din[ADDR_SIZE+1:ADDR_SIZE] == 2'b01);
                        });
                finish_item(item); 
            end

        endtask

    endclass

endpackage  

