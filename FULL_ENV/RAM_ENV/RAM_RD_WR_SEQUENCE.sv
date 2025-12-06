
package RAM_RD_WR_SEQUENCE_PKG;
    import uvm_pkg::*;
    import RAM_PKG::*;
    import RAM_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class RAM_RD_WR_SEQUENCE extends uvm_sequence#(RAM_SEQUENCE_ITEM);
        `uvm_object_utils(RAM_RD_WR_SEQUENCE)

        RAM_SEQUENCE_ITEM item;

        function new (string name = "RAM_RD_WR_SEQUENCE");
            super.new(name);
        endfunction

////////////////////////////////////// count /////////////////////////////////////////
// count is a 2 bit variable to count how many Read Address operation happend
// SPI slave is designed when the fist bit of MOSI equal 1
// then do Read Address operation for the first time
// and do Read Data operation for the second time 
// so this variable to ensure that Read Data is coming after Read Address
/////////////////////////////////////////////////////////////////////////////////////      
        task body;
        bit [1:0] count = 0;;
            repeat(1000) begin
                item = RAM_SEQUENCE_ITEM::type_id::create("item");
////////////////////////////////////// MOSI /////////////////////////////////////////
// Constraint the first three bits to be write address, write data and read adress
// Not adding read data -----> It only happens after read address is sent
// Checking if the previous operation was Read Address or not
// if no, then continue randomize the operation
// if yes, then force the new operation to be Read Data
/////////////////////////////////////////////////////////////////////////////////////                
                if ((count > 0) && item.rst_n) begin
                    start_item(item);
                    assert(item.randomize() with {
                        din[ADDR_SIZE+1:ADDR_SIZE] == 2'b11;
                        }); 
                    finish_item(item);
                    end
                    
                else begin
                    start_item(item);
                    assert(item.randomize() with {
                        din[ADDR_SIZE+1:ADDR_SIZE] inside {2'b00, 2'b01, 2'b10};
                        }); 
                    finish_item(item);
                    end

                case(item.din[ADDR_SIZE+1:ADDR_SIZE]) 
                /////////////////////////////////////////////////////////////////////////////////////
                // Every Write Address operation shall always be followed by
                // either Write Address or Write Data operation
                /////////////////////////////////////////////////////////////////////////////////////      
                    2'b00: begin  //Write Address
                        item = RAM_SEQUENCE_ITEM::type_id::create("item");
                        start_item(item);
                        assert(item.randomize() with {din[ADDR_SIZE+1:ADDR_SIZE] inside {2'b00, 2'b01} ;});
                        finish_item(item);
                    end
                /////////////////////////////////////////////////////////////////////////////////////
                // After a Write Data, the next operation shall be chosen with
                // distribution: 60% → Read Address & 40% → Write Address
                // Ensure that Read Address operation does not happend twice
                // without Read Data happend between them
                ///////////////////////////////////////////////////////////////////////////////////// 
                    2'b01: begin  //Write Data
                        if (count > 0) begin
                            item = RAM_SEQUENCE_ITEM::type_id::create("item");
                            start_item(item);
                            assert(item.randomize() with {
                            din[ADDR_SIZE+1:ADDR_SIZE] == 2'b00;});
                            finish_item(item);
                        end
                        else begin
                            item = RAM_SEQUENCE_ITEM::type_id::create("item");
                            start_item(item);
                            assert(item.randomize() with {din[ADDR_SIZE+1:ADDR_SIZE] dist {2'b10 := 60, 2'b00 := 40};});
                            finish_item(item);
                            if (item.din[ADDR_SIZE+1:ADDR_SIZE] == 2'b10)  count++;
                        end 
                    end
                /////////////////////////////////////////////////////////////////////////////////////
                // Every Read Address operation shall always be followed by Read Data operation
                ///////////////////////////////////////////////////////////////////////////////////// 
                    2'b10: begin //Read Address
                        item = RAM_SEQUENCE_ITEM::type_id::create("item");
                        start_item(item);
                        assert(item.randomize() with {
                            din[ADDR_SIZE+1:ADDR_SIZE] == 2'b11;});
                        finish_item(item);
                    end 
                /////////////////////////////////////////////////////////////////////////////////////
                // After a Read Data, the next operation shall be chosen with
                // distribution: 60% → Read Address & 40% → Write Address
                ///////////////////////////////////////////////////////////////////////////////////// 
                    2'b11: begin //Read Data
                        item = RAM_SEQUENCE_ITEM::type_id::create("item");
                        count--;
                        if (item.rst_n) begin
                        start_item(item);
                        assert(item.randomize() with {
                            din[ADDR_SIZE+1:ADDR_SIZE] dist {2'b00 := 60, 2'b10 := 40};});
                        finish_item(item);
                        if (item.din[ADDR_SIZE+1:ADDR_SIZE] == 2'b10)  count++;
                        end
                    end
                endcase
            end              
        endtask

    endclass

endpackage  

