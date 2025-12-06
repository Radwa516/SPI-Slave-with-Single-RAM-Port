package SPI_WRAPPER_SEQUENCE_ITEM_PKG;
    import uvm_pkg::*;
    import SPI_WRAPPER_PKG::*;
    `include "uvm_macros.svh"

    class SPI_WRAPPER_SEQUENCE_ITEM extends uvm_sequence_item;
        `uvm_object_utils(SPI_WRAPPER_SEQUENCE_ITEM)

    rand logic       rst_n; 
    rand logic       MOSI; 
    rand logic       SS_n; 

///////////////////SPI_WRAPPER OUTPUTS/////////////////
        logic       MISO;

///////////////SPI_WRAPPER GOLDEN OUTPUTS/////////////
        logic       MISO_g;

        rand logic array[10:0];
        rand bit   ss_array[];

        bit [2:0] operation =  {array[10], array[9], array[8]};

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

        function new (string name = "SPI_WRAPPER_SEQUENCE_ITEM");
            super.new(name);
        endfunction

        function string convert2string();
            return $sformatf("%0s\n, operation=%0b\n, rst_n=%0d\n, MOSI=%0d\n, SS_n=%0d\n, MISO=%0d\n, MISO_g=%0d\n", 
                             super.convert2string, operation, rst_n, MOSI, SS_n, MISO, MISO_g);
        endfunction

        function string convert2string_stimulus();
           return $sformatf("\n operation=%0b\n, din=%0d\n, rst_n=%0d\n, MOSI=%0d\n", 
                             operation, rst_n, MOSI, SS_n);
        endfunction

    endclass
endpackage  

