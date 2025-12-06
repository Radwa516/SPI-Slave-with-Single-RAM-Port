interface RAM_golden_if (clk);

    import RAM_PKG::*;

    input bit              clk;
    logic [ADDR_SIZE+1:0]  din;
    logic                  rst_n; 
    logic                  rx_valid;

    logic [ADDR_SIZE-1:0]  dout_g;
    logic                  tx_valid_g;

    modport DUT (input  clk, rst_n, rx_valid, din,
                 output dout_g, tx_valid_g
    );

    modport TEST (output clk, rst_n, rx_valid, din,
                  input dout_g, tx_valid_g
    );

endinterface

