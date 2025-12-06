package SPI_SEQUENCE_PKG;
    import uvm_pkg::*;
    import SPI_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_SEQUENCE extends uvm_sequence#(SPI_SEQUENCE_ITEM);
        `uvm_object_utils(SPI_SEQUENCE)

        SPI_SEQUENCE_ITEM item;

        function new (string name = "SPI_SEQUENCE");
            super.new(name);
        endfunction

        task body;
            repeat(1000) begin
///////////////////////////////////////////////////////////////////////////////////////////////////////
// Randomize the inputs and Sending it 
// Randomize the operation to be write address, write data and read address
///////////////////////////////////////////////////////////////////////////////////////////////////////
                item = SPI_SEQUENCE_ITEM::type_id::create("item");
                start_item(item);
                assert(item.randomize());
                item.SS_n = 1'b1;
                item.tx_valid = 1'b0;
                finish_item(item);
                sending_inputs();
///////////////////////////////////////////////////////////////////////////////////////////////////////
// if the previous random operation is read address 
// then force the next operation to be read data
///////////////////////////////////////////////////////////////////////////////////////////////////////                
                if(((item.array[10] == 1'b1) && (item.array[9] == 1'b1) && (item.array[8] == 1'b0)) && (item.rst_n)) begin
                    item = SPI_SEQUENCE_ITEM::type_id::create("item");
                    start_item(item);
                    assert(item.randomize() with {
                        {array[10], array[9], array[8]} == 3'b111;});
                    item.SS_n = 1'b1;
                    item.tx_valid = 1'b0;
                    finish_item(item);
                    sending_inputs();
                end
///////////////////////////////////////////////////////////////////////////////////////////////////////
// Ensuring that two consecutive read data do not occur  
///////////////////////////////////////////////////////////////////////////////////////////////////////
                else if(((item.array[10] == 1'b1) && (item.array[9] == 1'b1) && (item.array[8] == 1'b1))) begin
                    item = SPI_SEQUENCE_ITEM::type_id::create("item");
                    start_item(item);
                    assert(item.randomize() with {
                        {array[10], array[9], array[8]} != 3'b111;});
                    item.SS_n = 1'b1;
                    item.tx_valid = 1'b0;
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
                item.tx_valid = 1'b0;
                $display("item.MOSI = %0d", item.MOSI);
                finish_item(item);
            end

            for (int t = 11; t < item.ss_array.size(); t++) begin
                start_item(item);
                item.SS_n = item.ss_array[item.ss_array.size()-1-t];
                $display("item.MOSI = %0d", item.MOSI);
                if (t > 12) item.tx_valid = 1'b1;
                finish_item(item);
            end

        end
        
    endtask

    endclass

endpackage  

