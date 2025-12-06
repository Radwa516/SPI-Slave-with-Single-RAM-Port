import uvm_pkg::*;
import SPI_TEST_PKG::*;
`include "uvm_macros.svh"

module SPI_TOP();

    bit clk;
    parameter CLK_PERIOD = 10;
    SPI_if SPI_vif (clk);
    SPI_golden_if GM_vif (clk);

/////////////////////////instantiating the design (DUT)////////////////////////
    SLAVE DUT (
        .MOSI(SPI_vif.DUT.MOSI),
        .MISO(SPI_vif.DUT.MISO),
        .SS_n(SPI_vif.DUT.SS_n),
        .clk(clk),
        .rst_n(SPI_vif.DUT.rst_n),
        .rx_data(SPI_vif.DUT.rx_data),
        .rx_valid(SPI_vif.DUT.rx_valid),
        .tx_data(SPI_vif.DUT.tx_data),
        .tx_valid(SPI_vif.DUT.tx_valid)
        );

/////////////////////////instantiating the golden model////////////////////////
    SPI_golden REF (
        .MOSI(GM_vif.DUT.MOSI),
        .MISO_g(GM_vif.DUT.MISO_g),
        .SS_n(GM_vif.DUT.SS_n),
        .clk(clk),
        .rst_n(GM_vif.DUT.rst_n),
        .rx_data_g(GM_vif.DUT.rx_data_g),
        .rx_valid_g(GM_vif.DUT.rx_valid_g),
        .tx_data(GM_vif.DUT.tx_data),
        .tx_valid(GM_vif.DUT.tx_valid)
        );

/////////////////////////////generating the clock//////////////////////////////
    initial begin
        forever begin
            #(CLK_PERIOD/2) clk = ~ clk;
        end
    end

    initial begin
        ///////////////////////////////////////////////////////////////////////////////////////
        // storing the virtual interfaces of the design and the golden model
        // in the data base
        //////////////////////////////////////////////////////////////////////////////////////
        uvm_config_db #(virtual SPI_if)::set(null, "uvm_test_top", "SPI_VIF", SPI_vif);
        uvm_config_db #(virtual SPI_golden_if)::set(null, "uvm_test_top", "GM_VIF", GM_vif);
        run_test("SPI_TEST");
    end

endmodule
