package RAM_SEQUENCE_ITEM_PKG;
    import uvm_pkg::*;
    import RAM_PKG::*;
    `include "uvm_macros.svh"

    class RAM_SEQUENCE_ITEM extends uvm_sequence_item;
        `uvm_object_utils(RAM_SEQUENCE_ITEM)

    rand logic [ADDR_SIZE+1:0]  din;
    rand logic                  rst_n;
    rand logic                  rx_valid;

///////////////////RAM OUTPUTS/////////////////
        logic [ADDR_SIZE-1:0] dout;
        logic                 tx_valid;

///////////////RAM GOLDEN OUTPUTS/////////////
        logic [ADDR_SIZE-1:0] dout_g;
        logic                 tx_valid_g;

//////Deasserting the reset signal most of the time//////
        constraint reset_const {
            rst_n dist {1:= 95, 0:= 5};
        }

//////Asserting the rx_valid signal most of the time//////
        constraint rx_valid_const {
            rx_valid dist {1:= 90, 0:= 10};
        }

        function new (string name = "RAM_SEQUENCE_ITEM");
            super.new(name);
        endfunction

        function string convert2string();
            return $sformatf("%0s\n, operation=%0b\n, din=%0d\n, rst_n=%0d\n, rx_valid=%0d\n, dout=%0d\n, tx_valid=%0d\n, dout_g=%0d\n, tx_valid_g=%0d\n", 
                             super.convert2string, din[ADDR_SIZE+1:ADDR_SIZE], din, rst_n, rx_valid, dout, tx_valid, dout_g, tx_valid_g);
        endfunction

        function string convert2string_stimulus();
           return $sformatf("\n operation=%0b\n, din=%0d\n, rst_n=%0d\n, rx_valid=%0d\n", 
                             din[ADDR_SIZE+1:ADDR_SIZE], din, rst_n, rx_valid);
        endfunction

    endclass
endpackage  

