interface SPI_WRAPPER_golden_if (clk);

    input bit   clk;
    logic       rst_n; 
    logic       MOSI; 
    logic       SS_n; 

    logic       MISO_g;


    modport DUT (input  clk, rst_n, MOSI, SS_n,
                 output MISO_g
    );

    modport TEST (output rst_n, MOSI, SS_n,
                  input clk, MISO_g
    );

    modport SVA (input  clk, rst_n, MOSI, SS_n, MISO_g
    );

endinterface

