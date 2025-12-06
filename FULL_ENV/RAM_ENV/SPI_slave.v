module SLAVE (MOSI,MISO,SS_n,clk,rst_n,rx_data,rx_valid,tx_data,tx_valid);

localparam IDLE      = 3'b000;
localparam CHK_CMD   = 3'b001;
localparam WRITE     = 3'b010;
localparam READ_ADD  = 3'b011;
localparam READ_DATA = 3'b100;

input            MOSI, clk, rst_n, SS_n, tx_valid;
input      [7:0] tx_data;
output reg [9:0] rx_data;
output reg       rx_valid, MISO;

reg [3:0] counter;
reg       received_address;

reg [2:0] cs, ns;

always @(posedge clk) begin
    if (~rst_n) begin
        cs <= IDLE;
    end
    else begin
        cs <= ns;
    end
end

always @(*) begin
    case (cs)
        IDLE : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = CHK_CMD;
        end
        CHK_CMD : begin
            if (SS_n)
                ns = IDLE;
            else begin
                if (~MOSI)
                    ns = WRITE;
                else begin
                    if (received_address) 
                        ns = READ_DATA; 
                    else
                        ns = READ_ADD;
                //////////////////////////////////
                /*
                else begin
                    if (received_address) 
                        ns = READ_ADD; 
                    else
                        ns = READ_DATA;
                        */
                /////////////////////////////////
                end
            end
        end
        WRITE : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = WRITE;
        end
        READ_ADD : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = READ_ADD;
        end
        READ_DATA : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = READ_DATA;
        end
    endcase
end

always @(posedge clk) begin
    if (~rst_n) begin 
        rx_data <= 0;
        rx_valid <= 0;
        received_address <= 0;
        MISO <= 0;
    end
    else begin
        case (cs)
            IDLE : begin
                rx_valid <= 0;
            end
            CHK_CMD : begin
                counter <= 9; 
                /////////added to solve the shift problem
                rx_data[9] <= MOSI;     
            end
            WRITE : begin
                if (counter > 0) begin
                    rx_data[counter-1] <= MOSI;
                    counter <= counter - 1;
                end
                else begin
                    rx_valid <= 1;
                end
            end
            READ_ADD : begin
                if (counter > 0) begin
                    rx_data[counter-1] <= MOSI;
                    counter <= counter - 1;
                end
                else begin
                    rx_valid <= 1;
                    received_address <= 1;
                end
            end
            READ_DATA : begin
                if (tx_valid) begin
                    rx_valid <= 0;
                    if (counter > 0) begin
                        MISO <= tx_data[counter-1];
                        counter <= counter - 1;
                    end
                    else begin
                        received_address <= 0;
                    end
                end
                else begin
                    if (counter > 0) begin
                        rx_data[counter-1] <= MOSI;
                        counter <= counter - 1;
                    end
                    else begin
                        rx_valid <= 1;
                        counter <= 9;
                    end
                end
            end
        endcase
    end
end
///////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////Assertions////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////

`ifdef SIM
/*
2- An assertion checks that after any valid command sequence 
(write_add_seq (000), write_data_seq (001), read_add_seq(110), or read_data_seq(111)), 
the rx_valid signal must assert exactly after 10 cycles 
*/

    sequence valid_sequences;
        (!MOSI [*3]) or ((!MOSI [*2]) ##1 MOSI) or ((MOSI [*2]) ##1 !MOSI) or (MOSI [*3]);
    endsequence

    property assert_rx_valid;
        @(posedge clk) disable iff (!rst_n)  
        (SS_n ##1 !SS_n) |-> valid_sequences |-> ##10 rx_valid;
    endproperty

    assert property (assert_rx_valid);
    cover  property (assert_rx_valid);
////and the SS_n should eventually after the 10 cycles to close communication.
    sequence input_sequences;
        (!MOSI [*3]) or ((!MOSI [*2]) ##1 MOSI) or ((MOSI [*2]) ##1 !MOSI);
    endsequence

    sequence output_sequence;
        (MOSI [*3]);
    endsequence

    property in_end_comm;
        @(posedge clk) disable iff (!rst_n)  
        (SS_n ##1 !SS_n) |-> input_sequences |-> ##10 SS_n;
    endproperty

    assert property (in_end_comm);
    cover  property (in_end_comm);

    property out_end_comm;
        @(posedge clk) disable iff (!rst_n)  
        (SS_n ##1 !SS_n) |-> output_sequence |-> ##20 SS_n;
    endproperty

    assert property (out_end_comm);
    cover  property (out_end_comm);

/////////////////////////////IDLE → CHK_CMD////////////////////////
    property IDLE_trans;
        @(posedge clk) disable iff (!rst_n)  
        ((cs == IDLE) && !SS_n) |=> (cs == CHK_CMD) ;
    endproperty

    assert property (IDLE_trans);
    cover  property (IDLE_trans);
//////////////CHK_CMD → WRITE or READ_ADD or READ_DATA/////////////
    sequence CHK_CMD_poss_trans;
        (cs == WRITE) || (cs == READ_ADD) || (cs == READ_DATA);
    endsequence

    property CHK_CMD_trans;
        @(posedge clk) disable iff (!rst_n)  
        ((cs == CHK_CMD) && !SS_n) |=> CHK_CMD_poss_trans ;
    endproperty

    assert property (CHK_CMD_trans);
    cover  property (CHK_CMD_trans);
/////////////////////////WRITE → IDLE//////////////////////////////
    property WRITE_trans;
        @(posedge clk) disable iff (!rst_n)  
        ((cs == WRITE) && !SS_n) |=> (cs == IDLE) [->1] ;
    endproperty

    assert property (WRITE_trans);
    cover  property (WRITE_trans);
/////////////////////READ_ADD → IDLE/////////////////////////////////
    property READ_ADD_trans;
        @(posedge clk) disable iff (!rst_n)  
        ((cs == READ_ADD) && !SS_n) |=> (cs == IDLE) [->1] ;
    endproperty

    assert property (READ_ADD_trans);
    cover  property (READ_ADD_trans);
///////////////////////////READ_DATA → IDLE///////////////////////////
    property READ_DATA_trans;
        @(posedge clk) disable iff (!rst_n)  
        ((cs == READ_DATA) && !SS_n) |=> (cs == IDLE) [->1] ;
    endproperty

    assert property (READ_DATA_trans);
    cover  property (READ_DATA_trans);

///////1- An assertion ensures that whenever reset is asserted, the outputs 
///////(MISO, rx_valid, and rx_data) are all low.

    property syn_n_act_rst;
        @(posedge clk)  
        (!rst_n) |=> (!MISO) && (!rx_valid) && (rx_data == 10'd0);
    endproperty

    assert property (syn_n_act_rst);
    cover  property (syn_n_act_rst);

`endif

endmodule