interface SPI_WRAPPER_if (clk);

    input bit   clk;
    logic       rst_n; 
    logic       MOSI; 
    logic       SS_n; 

    logic       MISO;


    modport DUT (input  clk, rst_n, MOSI, SS_n,
                 output MISO
    );

    modport TEST (output rst_n, MOSI, SS_n,
                  input clk, MISO
    );

    modport SVA (input  clk, rst_n, MOSI, SS_n, MISO
    );

endinterface
