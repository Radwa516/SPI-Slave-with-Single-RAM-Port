
package SPI_WRAPPER_RD_WR_SEQUENCE_PKG;
    import uvm_pkg::*;
    import SPI_WRAPPER_PKG::*;
    import SPI_WRAPPER_SEQUENCE_ITEM_PKG::*;
    `include "uvm_macros.svh"

    class SPI_WRAPPER_RD_WR_SEQUENCE extends uvm_sequence#(SPI_WRAPPER_SEQUENCE_ITEM);
        `uvm_object_utils(SPI_WRAPPER_RD_WR_SEQUENCE)

        SPI_WRAPPER_SEQUENCE_ITEM item;

        function new (string name = "SPI_WRAPPER_RD_WR_SEQUENCE");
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
                item = SPI_WRAPPER_SEQUENCE_ITEM::type_id::create("item");
////////////////////////////////////// MOSI /////////////////////////////////////////
// Constraint the first three bits to be write address, write data and read adress
// Not adding read data -----> It only happens after read address is sent
// Checking if the previous operation was Read Address or not
// if no, then continue randomize the operation
// if yes, then force the new operation to be Read Data
/////////////////////////////////////////////////////////////////////////////////////               
                if ((count > 0)) begin
                    start_item(item);
                    assert(item.randomize() with {
                        {array[10], array[9], array[8]} inside {READ_DATA};
                        }); 
                    item.SS_n = 1'b1;
                    finish_item(item);
                    sending_inputs();
                    end
                    
                else begin
                    start_item(item);
                    assert(item.randomize() with {
                        {array[10], array[9], array[8]} inside {WRITE_ADDR, WRITE_DATA, READ_ADDR};
                        }); 
                    if (({item.array[10], item.array[9], item.array[8]} == READ_ADDR) && (item.rst_n))  count++;
                    item.SS_n = 1'b1;
                    finish_item(item);
                    sending_inputs();
                    end
            
                case({item.array[10], item.array[9], item.array[8]}) 
                /////////////////////////////////////////////////////////////////////////////////////
                // Every Write Address operation shall always be followed by
                // either Write Address or Write Data operation
                ///////////////////////////////////////////////////////////////////////////////////// 
                    3'b000: begin  //Write Address
                        item = SPI_WRAPPER_SEQUENCE_ITEM::type_id::create("item");
                        start_item(item);
                        assert(item.randomize() with {
                        {array[10], array[9], array[8]} inside {WRITE_ADDR, WRITE_DATA};
                        });
                        item.SS_n = 1'b1;
                        finish_item(item);
                        sending_inputs();
                    end
                /////////////////////////////////////////////////////////////////////////////////////
                // After a Write Data, the next operation shall be chosen with
                // distribution: 60% → Read Address & 40% → Write Address
                // Ensure that Read Address operation does not happend twice
                // without Read Data happend between them
                ///////////////////////////////////////////////////////////////////////////////////// 
                    3'b001: begin  //Write Data
                        if (count > 0) begin
                            item = SPI_WRAPPER_SEQUENCE_ITEM::type_id::create("item");
                            start_item(item);
                            assert(item.randomize() with {
                            {array[10], array[9], array[8]} == WRITE_ADDR;});
                            item.SS_n = 1'b1;
                            finish_item(item);
                            sending_inputs();
                        end
                        else begin
                            item = SPI_WRAPPER_SEQUENCE_ITEM::type_id::create("item");
                            start_item(item);
                            assert(item.randomize() with {
                            {array[10], array[9], array[8]} inside {READ_ADDR, WRITE_ADDR};
                            {array[10], array[9], array[8]} dist {READ_ADDR := 60, WRITE_ADDR := 40};
                            });
                            if (({item.array[10], item.array[9], item.array[8]} == READ_ADDR) && (item.rst_n))  count++;
                            item.SS_n = 1'b1;
                            finish_item(item);
                            sending_inputs();
                        end
                /////////////////////////////////////////////////////////////////////////////////////
                // Every Read Address operation shall always be followed by Read Data operation
                ///////////////////////////////////////////////////////////////////////////////////// 
                    end
                    3'b110: begin //Read Address
                        item = SPI_WRAPPER_SEQUENCE_ITEM::type_id::create("item");
                        if (item.rst_n) begin
                        start_item(item);
                        assert(item.randomize() with {
                            {array[10], array[9], array[8]} == READ_DATA;});
                        item.SS_n = 1'b1;
                        finish_item(item);
                        sending_inputs();
                        end
                    end 
                /////////////////////////////////////////////////////////////////////////////////////
                // After a Read Data, the next operation shall be chosen with
                // distribution: 60% → Read Address & 40% → Write Address
                ///////////////////////////////////////////////////////////////////////////////////// 
                    3'b111: begin //Read Data
                        item = SPI_WRAPPER_SEQUENCE_ITEM::type_id::create("item");
                        count--;
                        if (item.rst_n) begin
                        start_item(item);
                        assert(item.randomize() with {
                            {array[10], array[9], array[8]} inside {WRITE_ADDR, READ_ADDR};
                            {array[10], array[9], array[8]} dist {WRITE_ADDR := 60, READ_ADDR := 40};
                            });
                        item.SS_n = 1'b1;
                        finish_item(item);
                        if (({item.array[10], item.array[9], item.array[8]} == READ_ADDR) && (item.rst_n))  count++;
                        sending_inputs();
                        end
                    end
                endcase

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
vlib work
vlog -sv +define+SIM -f src_files.list
#vlog -f src_files.list
vsim -voptargs=+acc work.SPI_WRAPPER_TOP -classdebug -uvmcontrol=all 
#-sv_seed random
do wave.do
coverage save Wrapper_UVM.ucdb -onexit 
run -all
quit -sim
vcover report Wrapper_UVM.ucdb -details -annotate -all -output Wrapper_cvg_rpt.txt
endpackage  

