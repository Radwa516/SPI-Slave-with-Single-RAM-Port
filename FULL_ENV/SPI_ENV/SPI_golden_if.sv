interface SPI_golden_if (clk);


    input bit   clk;
    logic       MOSI, rst_n, SS_n, tx_valid;
    logic [7:0] tx_data;
    logic [9:0] rx_data_g;
    logic       rx_valid_g, MISO_g;
    

    modport DUT (input  clk, MOSI, rst_n, SS_n, tx_valid, tx_data,
                 output rx_data_g, rx_valid_g, MISO_g
    );

    modport TEST (output MOSI, rst_n, SS_n, tx_valid, tx_data,
                  input  rx_data_g, rx_valid_g, MISO_g, clk
    );

endinterface

