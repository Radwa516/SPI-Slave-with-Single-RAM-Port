module RAM_SVA(RAM_if.SVA intf);
    import RAM_PKG::*;

////////////////////////////////////////////////////////////////////////////////
// An assertion ensures that whenever reset is asserted, 
// the output signals (tx_valid and dout) are low
///////////////////////////////////////////////////////////////////////////////
    property syn_n_act_rst;
        @(posedge intf.clk)  
        (!intf.rst_n) |=> ((!intf.tx_valid) && (intf.dout == 10'd0));
    endproperty

    assert property (syn_n_act_rst);
    cover  property (syn_n_act_rst);
///////////////////////////////////////////////////////////////////////////////
// An assertion checks that during address or data input phases 
// (write_add_seq, write_data_seq, read_add_seq), 
// the tx_valid signal must remain deasserted.
///////////////////////////////////////////////////////////////////////////////
    sequence input_phases;
        (intf.din[ADDR_SIZE+1:ADDR_SIZE] != 2'b11);
    endsequence

    property input_phases_p;
        @(posedge intf.clk) disable iff (!intf.rst_n)
        (input_phases and intf.rx_valid)|=> (!intf.tx_valid);
    endproperty

    assert property (input_phases_p);
    cover  property (input_phases_p);
///////////////////////////////////////////////////////////////////////////////
//An assertion checks that after a read_data_seq occurs, 
// the tx_valid signal must rise to indicate valid output and 
// after it rises by one clock cycle, it should eventually fall.
///////////////////////////////////////////////////////////////////////////////
    sequence output_phases;
        ((intf.din[ADDR_SIZE+1:ADDR_SIZE] == 2'b11) && (intf.rx_valid));
    endsequence

    property output_phases_p;
        @(posedge intf.clk) disable iff (!intf.rst_n)
        output_phases |=> (intf.tx_valid);
    endproperty

    assert property (output_phases_p);
    cover  property (output_phases_p);
///////////////////////////////////////////////////////////////////////////////
// An assertion checks that every Write Address operation 
// must be eventually followed by a Write Data operation
///////////////////////////////////////////////////////////////////////////////
    sequence WRITE_ADDR;
        (intf.din[ADDR_SIZE+1:ADDR_SIZE] == 2'b00);
    endsequence

    sequence WRITE_DATA;
        (intf.din[ADDR_SIZE+1:ADDR_SIZE] == 2'b01);
    endsequence

    property WRITE_ADDR_DATA;
        @(posedge intf.clk) disable iff (!intf.rst_n)
        WRITE_ADDR |=> ##[1:$] WRITE_DATA;
    endproperty

    assert property (WRITE_ADDR_DATA);
    cover  property (WRITE_ADDR_DATA);
///////////////////////////////////////////////////////////////////////////////
// An assertion checks that every Read Address operation 
// must be eventually followed by a Read Data operation
///////////////////////////////////////////////////////////////////////////////
    sequence READ_ADDR;
        (intf.din[ADDR_SIZE+1:ADDR_SIZE] == 2'b10);
    endsequence

    sequence READ_DATA;
        (intf.din[ADDR_SIZE+1:ADDR_SIZE] == 2'b11);
    endsequence

    property READ_ADDR_DATA;
        @(posedge intf.clk) disable iff (!intf.rst_n)
        READ_ADDR |=> ##[1:$] READ_DATA;
    endproperty

    assert property (READ_ADDR_DATA);
    cover  property (READ_ADDR_DATA);
endmodule