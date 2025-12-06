import uvm_pkg::*;
import RAM_TEST_PKG::*;
`include "uvm_macros.svh"

module RAM_TOP();

    bit clk;
    parameter CLK_PERIOD = 10;
    RAM_if RAM_vif (clk);
    RAM_golden_if GM_vif (clk);

/////////////////////////instantiating the design (DUT)////////////////////////
    RAM DUT (
        .din(RAM_vif.DUT.din),
        .clk(clk),
        .rst_n(RAM_vif.DUT.rst_n),
        .rx_valid(RAM_vif.DUT.rx_valid),
        .dout(RAM_vif.DUT.dout),
        .tx_valid(RAM_vif.DUT.tx_valid)
        );

/////////////////////////instantiating the golden model////////////////////////
    RAM_golden REF (
        .din(GM_vif.DUT.din),
        .clk(clk), 
        .rst_n(GM_vif.DUT.rst_n), 
        .rx_valid(GM_vif.DUT.rx_valid),
        .dout_g(GM_vif.DUT.dout_g),
        .tx_valid_g(GM_vif.DUT.tx_valid_g)
    );

//////////////////////////binding the assertions file///////////////////////////
    bind RAM RAM_SVA RAM_SVA_inst (RAM_vif.SVA);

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
        uvm_config_db #(virtual RAM_if)::set(null, "uvm_test_top", "RAM_VIF", RAM_vif);
        uvm_config_db #(virtual RAM_golden_if)::set(null, "uvm_test_top", "GM_VIF", GM_vif);
        run_test("RAM_TEST");
    end

endmodule
