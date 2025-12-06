
package SPI_WRAPPER_RD_ONLY_SEQUENCE_PKG;
    import uvm_pkg::*;
    import SPI_WRAPPER_PKG::*;
    import SPI_WRAPPER_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_WRAPPER_RD_ONLY_SEQUENCE extends uvm_sequence#(SPI_WRAPPER_SEQUENCE_ITEM);
        `uvm_object_utils(SPI_WRAPPER_RD_ONLY_SEQUENCE)

        SPI_WRAPPER_SEQUENCE_ITEM item;

        function new (string name = "SPI_WRAPPER_RD_ONLY_SEQUENCE");
            super.new(name);
        endfunction

///////////////////////////////////////////////////////////////////////////////////////////////////////
// Every Read Address operation shall always be followed by Read Data
// After a Read Data operation shall always be followed by Read Address
// if reset is deasserted, then this operation should be returned
///////////////////////////////////////////////////////////////////////////////////////////////////////
        task body;
            repeat(1000) begin
                item = SPI_WRAPPER_SEQUENCE_ITEM::type_id::create("item");
                start_item(item);
                assert(item.randomize() with {({array[10], array[9], array[8]} == READ_ADDR);});
                item.SS_n = 1'b1;
                finish_item(item);
                sending_inputs();


                if (!item.rst_n) begin
                    start_item(item);
                    assert(item.randomize() with {({array[10], array[9], array[8]} == READ_ADDR);});
                    item.SS_n = 1'b1;
                    item.rst_n = 1'b1;
                    finish_item(item);
                    sending_inputs();
                    
                    start_item(item);
                    assert(item.randomize() with {({array[10], array[9], array[8]} == READ_DATA);});
                    item.SS_n = 1'b1;
                    finish_item(item);
                    sending_inputs();
                end

                else begin
                    start_item(item);
                    assert(item.randomize() with {({array[10], array[9], array[8]} == READ_DATA);});
                    item.SS_n = 1'b1;
                    finish_item(item);
                    sending_inputs();
                end
            end
        endtask

//////////////////////////////////////////sending inputs task///////////////////////////////////////////
// Task to sending input MOSI and SS_n signal 
// after randomization ------> array is take a randome valid data
//                     ------> ss_array be assert for 12 or 22 cycle depending on the operation                      
///////////////////////////////////////////////////////////////////////////////////////////////////////
        task sending_inputs;
        begin
            for (int j = 0; j < 11; j++) begin
                start_item(item);
                item.SS_n = item.ss_array[item.ss_array.size()-1-j];
                item.MOSI = item.array[10-j];
                $display("item.MOSI = %0d", item.MOSI);
                finish_item(item);
            end

            for (int t = 11; t < item.ss_array.size(); t++) begin
                start_item(item);
                item.SS_n = item.ss_array[item.ss_array.size()-1-t];
                $display("item.MOSI = %0d", item.MOSI);
                finish_item(item);
            end

        end
        
    endtask

    endclass

endpackage  

