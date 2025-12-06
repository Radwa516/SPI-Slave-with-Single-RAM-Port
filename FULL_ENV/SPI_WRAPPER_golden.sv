module SPI_WRAPPER_golden (

    input  logic       clk, rst_n, 
    input  logic       MOSI, SS_n, 
    output logic       MISO_g
);

    logic       rx_valid_w, tx_valid_w;
    logic [9:0] data_inram_outspi;
    logic [7:0] data_outram_inspi;

    RAM_golden RAM_REF (
        .din(data_inram_outspi),
        .clk(clk),
        .rst_n(rst_n),
        .rx_valid(rx_valid_w),
        .dout_g(data_outram_inspi),
        .tx_valid_g(tx_valid_w)
    );

    SPI_golden SPI_REF (
        .MOSI(MOSI),
        .MISO_g(MISO_g),
        .SS_n(SS_n),
        .clk(clk),
        .rst_n(rst_n),
        .rx_data_g(data_inram_outspi),
        .rx_valid_g(rx_valid_w),
        .tx_data(data_outram_inspi),
        .tx_valid(tx_valid_w)
    );
endmodule