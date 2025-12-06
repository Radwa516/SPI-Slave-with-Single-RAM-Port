package SPI_SEQUENCE_ITEM_PKG;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    class SPI_SEQUENCE_ITEM extends uvm_sequence_item;
        `uvm_object_utils(SPI_SEQUENCE_ITEM)


        rand logic       rst_n, tx_valid;
        logic            MOSI, SS_n;
        rand logic [7:0] tx_data;

///////////////SPI SLAVE OUTPUTS/////////////
        logic [9:0] rx_data;
        logic       rx_valid, MISO;

///////////////SPI GOLDEN OUTPUTS/////////////
        logic [9:0] rx_data_g;
        logic       rx_valid_g, MISO_g;

        rand logic array[10:0];
        rand bit   ss_array[];

//////Deasserting the reset signal most of the time//////
        constraint reset_const {
            rst_n dist {1:= 95, 0:= 5};
        }

//////////////////////////////////////SS_n Signal//////////////////////////////////////
// high -------> 13 cycle for write address, write data and read adress
// high -------> 23 cycle for read data only
///////////////////////////////////////////////////////////////////////////////////////
        constraint SS_arr_const {
            ss_array.size() inside {13, 23};
            if ({array[10], array[9], array[8]} == 3'b111) {
                ss_array.size() == 23;
            }
            else {
                ss_array.size() == 13;
            }
            foreach (ss_array[i]) {
                if (i == 0) {
                    ss_array[0] == 1'b1;
                }
                else {
                    ss_array[i] == 1'b0;
                }   
            }
        }
////////////////////////////////////// MOSI /////////////////////////////////////////
// Constraint the first three bits to be write address, write data and read adress
// Make it soft to can override it later with inline constraint
// Not adding read data -----> It only happens after read address is sent
/////////////////////////////////////////////////////////////////////////////////////
        constraint array_const {
            soft {array[10], array[9], array[8]} inside {3'b000, 3'b001, 3'b110};
        }


        function new (string name = "SPI_SEQUENCE_ITEM");
            super.new(name);
        endfunction

        function string convert2string();
            return $sformatf("%0s\n, MOSI=%0d\n, rst_n=%0d\n, SS_n=%0d\n, tx_valid=%0d\n, tx_data=%0d\n, rx_data=%0d\n, rx_valid=%0d\n, MISO=%0d\n, rx_data_g=%0d\n, rx_valid_g=%0d\n, MISO_g=%0d\n, array=%0p\n, ss_array=%0p\n", 
                             super.convert2string, MOSI, rst_n, SS_n, tx_valid, tx_data, 
                             rx_data, rx_valid, MISO, rx_data_g, rx_valid_g, MISO_g, array, ss_array);
        endfunction

        function string convert2string_stimulus();
           return $sformatf("MOSI=%0d\n, rst_n=%0d\n, SS_n=%0d\n, tx_valid=%0d\n, tx_data=%0d\n", 
                             MOSI, rst_n, SS_n, tx_valid, tx_data);
        endfunction

    endclass
endpackage  

