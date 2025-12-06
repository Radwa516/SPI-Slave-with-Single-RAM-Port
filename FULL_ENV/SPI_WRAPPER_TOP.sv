import uvm_pkg::*;
import SPI_WRAPPER_TEST_PKG::*;
`include "uvm_macros.svh"

module SPI_WRAPPER_TOP();

    bit clk;
    parameter CLK_PERIOD = 10;
    SPI_WRAPPER_if SPI_WRAPPER_vif (clk);
    RAM_if RAM_vif (clk);
    SPI_if SPI_vif (clk);
    SPI_WRAPPER_golden_if SPI_WRAPPER_GM_vif (clk);
    SPI_golden_if SPI_GM_vif (clk);
    RAM_golden_if RAM_GM_vif (clk);

/////////////////////////instantiating the design (DUT)////////////////////////
    WRAPPER DUT (
        .clk(clk),
        .rst_n(SPI_WRAPPER_vif.DUT.rst_n), 
        .MOSI(SPI_WRAPPER_vif.DUT.MOSI), 
        .SS_n(SPI_WRAPPER_vif.DUT.SS_n), 
        .MISO(SPI_WRAPPER_vif.DUT.MISO)
    );

/////////////////////////instantiating the golden model////////////////////////
    SPI_WRAPPER_golden REF (
        .clk(clk),
        .rst_n(SPI_WRAPPER_GM_vif.DUT.rst_n), 
        .MOSI(SPI_WRAPPER_GM_vif.DUT.MOSI), 
        .SS_n(SPI_WRAPPER_GM_vif.DUT.SS_n), 
        .MISO_g(SPI_WRAPPER_GM_vif.DUT.MISO_g)
    );

//////////////////////////binding the assertions file///////////////////////////
    bind WRAPPER SPI_WRAPPER_SVA SPI_WRAPPER_SVA_inst (SPI_WRAPPER_vif.SVA);
    bind RAM RAM_SVA RAM_SVA_inst (RAM_vif.SVA);

    ////Connect SPI interface 
    assign SPI_vif.MOSI  = DUT.MOSI;
    assign SPI_vif.SS_n  = DUT.SS_n;
    assign SPI_vif.rst_n = DUT.rst_n;
    assign SPI_vif.MISO  = DUT.MISO;

    assign SPI_vif.tx_valid = DUT.tx_valid;
    assign SPI_vif.tx_data  = DUT.tx_data_dout;
    assign SPI_vif.rx_data  = DUT.rx_data_din;
    assign SPI_vif.rx_valid = DUT.rx_valid;

    ////Connect SPI interface and ram
    assign RAM_vif.rst_n    = DUT.rst_n;
    assign RAM_vif.tx_valid = DUT.tx_valid;
    assign RAM_vif.dout     = DUT.tx_data_dout;
    assign RAM_vif.din      = DUT.rx_data_din;
    assign RAM_vif.rx_valid = DUT.rx_valid;

    ////Connect SPI Golden interface 
    assign SPI_GM_vif.MOSI   = REF.MOSI;
    assign SPI_GM_vif.SS_n   = REF.SS_n;
    assign SPI_GM_vif.rst_n  = REF.rst_n;
    assign SPI_GM_vif.MISO_g = REF.MISO_g;

    assign SPI_GM_vif.tx_valid   = REF.tx_valid_w;
    assign SPI_GM_vif.tx_data    = REF.data_outram_inspi;
    assign SPI_GM_vif.rx_data_g  = REF.data_inram_outspi;
    assign SPI_GM_vif.rx_valid_g = REF.rx_valid_w;

    assign RAM_GM_vif.rst_n      = REF.rst_n;
    assign RAM_GM_vif.tx_valid_g = REF.tx_valid_w;
    assign RAM_GM_vif.dout_g     = REF.data_outram_inspi;
    assign RAM_GM_vif.din        = REF.data_inram_outspi;
    assign RAM_GM_vif.rx_valid   = REF.rx_valid_w;
    
/////////////////////////////generating the clock//////////////////////////////
    initial begin
        forever begin
            #(CLK_PERIOD/2) clk = ~ clk;
        end
    end

    initial begin
        ///////////////////////////////////////////////////////////////////////////////////////
        // storing the virtual interfaces of the design and the golden model
        // of all environments in the data base
        //////////////////////////////////////////////////////////////////////////////////////
        uvm_config_db #(virtual SPI_WRAPPER_if)::set(null, "uvm_test_top", "SPI_WRAPPER_VIF", SPI_WRAPPER_vif);
        uvm_config_db #(virtual SPI_WRAPPER_golden_if)::set(null, "uvm_test_top", "SPI_WRAPPER_GM_VIF", SPI_WRAPPER_GM_vif);

        uvm_config_db #(virtual SPI_if)::set(null, "uvm_test_top", "SPI_VIF", SPI_vif);
        uvm_config_db #(virtual SPI_golden_if)::set(null, "uvm_test_top", "SPI_GM_VIF", SPI_GM_vif);

        uvm_config_db #(virtual RAM_if)::set(null, "uvm_test_top", "RAM_VIF", RAM_vif);
        uvm_config_db #(virtual RAM_golden_if)::set(null, "uvm_test_top", "RAM_GM_VIF", RAM_GM_vif);
        run_test("SPI_WRAPPER_TEST");
    end

endmodule
