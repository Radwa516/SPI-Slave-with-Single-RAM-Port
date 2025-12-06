interface RAM_if (clk);

    input bit   clk;
    logic  [9:0] din;
    logic        rst_n; 
    logic        rx_valid;

    logic [7:0] dout;
    logic       tx_valid;


    modport DUT (input  clk, rst_n, rx_valid, din,
                 output dout, tx_valid
    );

    modport TEST (output clk, rst_n, rx_valid, din,
                  input dout, tx_valid
    );

    modport SVA (input  clk, rst_n, rx_valid, din, dout, tx_valid
    );

endinterface
