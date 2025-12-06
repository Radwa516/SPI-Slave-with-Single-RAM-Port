
package RAM_RD_ONLY_SEQUENCE_PKG;
    import uvm_pkg::*;
    import RAM_PKG::*;
    import RAM_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class RAM_RD_ONLY_SEQUENCE extends uvm_sequence#(RAM_SEQUENCE_ITEM);
        `uvm_object_utils(RAM_RD_ONLY_SEQUENCE)

        RAM_SEQUENCE_ITEM item;

        function new (string name = "RAM_RD_ONLY_SEQUENCE");
            super.new(name);
        endfunction

///////////////////////////////////////////////////////////////////////////////////////////////////////
// Every Read Address operation shall always be followed by Read Data
// After a Read Data operation shall always be followed by Read Address
// if reset is deasserted, then this operation should be returned
///////////////////////////////////////////////////////////////////////////////////////////////////////
        task body;
            repeat(1000) begin
                item = RAM_SEQUENCE_ITEM::type_id::create("item");
                start_item(item);
                assert(item.randomize() with {(din[ADDR_SIZE+1:ADDR_SIZE] == 2'b10);});
                finish_item(item);

                if (!item.rst_n) begin
                    start_item(item);
                    assert(item.randomize() with {(din[ADDR_SIZE+1:ADDR_SIZE] == 2'b10);});
                    item.rst_n = 1'b1;
                    finish_item(item);
                    
                    start_item(item);
                    assert(item.randomize() with {(din[ADDR_SIZE+1:ADDR_SIZE] == 2'b11);});
                    finish_item(item);
                end

                else begin
                    start_item(item);
                    assert(item.randomize() with {(din[ADDR_SIZE+1:ADDR_SIZE] == 2'b11);});
                    finish_item(item);
                end

            end
        endtask

    endclass

endpackage  

