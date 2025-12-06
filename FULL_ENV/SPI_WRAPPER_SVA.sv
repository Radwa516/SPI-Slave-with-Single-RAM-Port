module SPI_WRAPPER_SVA(SPI_WRAPPER_if.SVA intf);
    import SPI_WRAPPER_PKG::*;
//////////////////////////////////////////////////////////////////
// An assertion ensures that whenever reset is asserted
// the output (MISO) is inactive
//////////////////////////////////////////////////////////////////
    property syn_n_act_rst;
        @(posedge intf.clk)  
        (!intf.rst_n) |=> (!intf.MISO);
    endproperty

    assert property (syn_n_act_rst);
    cover  property (syn_n_act_rst);
//////////////////////////////////////////////////////////////////
// An assertion to make sure that the MISO remains with a 
// stable value eventually as long as it is not a read data operation
//////////////////////////////////////////////////////////////////
    sequence Non_read;
        (!MOSI [*3]) or ((!MOSI [*2]) ##1 MOSI) or ((MOSI [*2]) ##1 !MOSI);
    endsequence

    property MISO_stability;
        @(posedge intf.clk) disable iff (!intf.rst_n)  
        (intf.SS_n ##1 !intf.SS_n) |-> Non_read |-> ##1 $stable(intf.MISO) [->9];
    endproperty

    assert property (MISO_stability);
    cover  property (MISO_stability);

endmodule