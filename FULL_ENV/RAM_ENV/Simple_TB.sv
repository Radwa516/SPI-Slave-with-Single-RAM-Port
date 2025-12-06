module Simple_TB ();

    logic       MOSI, clk, rst_n, SS_n, tx_valid;
    logic [7:0] tx_data;
    logic [9:0] rx_data;
    logic       rx_valid, MISO;

    logic [9:0] data, addr;
/*
    SPI_golden DUT (
        .MOSI(MOSI),
        .MISO(MISO),
        .SS_n(SS_n),
        .clk(clk),
        .rst_n(rst_n),
        .rx_data(rx_data),
        .rx_valid(rx_valid),
        .tx_data(tx_data),
        .tx_valid(tx_valid)
        );
*/
    SLAVE DESIGN(
        .MOSI(MOSI),
        .MISO(MISO),
        .SS_n(SS_n),
        .clk(clk),
        .rst_n(rst_n),
        .rx_data(rx_data),
        .rx_valid(rx_valid),
        .tx_data(tx_data),
        .tx_valid(tx_valid)
        );

    initial begin
        clk = 0;
        forever begin
            #5 clk = ~ clk;
        end
    end

    initial begin
        rst_n = 0;
        SS_n = 1;
        MOSI = 0;
        #50
        rst_n = 1;
        //////////////////////write add/////////////////
        #10
        SS_n = 0;
        MOSI = 0;
        #10
        MOSI = 0;
        #10
        MOSI = 0;
        #10
        addr[9:8] = 2'b00;
        for(int i = 0; i < 8; i++) begin
            MOSI = $random;
            addr [7-i] = MOSI;
            #10;
        end
        $display("addr = %0b", addr[7:0]);
        //////////////////////write data/////////////////
        SS_n = 1;
        MOSI = 0;
        #20
        SS_n = 0;
        #10
        MOSI = 0;
        #10
        MOSI = 1;
        #10
        data[9:8] = 2'b01;
        for(int i = 0; i < 8; i++) begin
            MOSI = $random;
            data [7-i] = MOSI;
            #10;
        end
        $display("data[7:0] = %0b", data[7:0]);
        $display("data      = %0d", data);
        //////////////////////read add/////////////////
        SS_n = 1;
        MOSI = 1;
        #20
        SS_n = 0;
        #10
        MOSI = 1;
        #10
        MOSI = 0;
        #10
        addr[9:8] = 2'b10;
        for(int i = 0; i < 8; i++) begin
            MOSI = addr[7-i];
            #10;
        end
        $display("addr[7:0] = %0b", addr[7:0]);
        $display("addr      = %0d", addr);
        //////////////////////read add/////////////////
        SS_n = 1;
        MOSI = 1;
        #20
        SS_n = 0;
        #10
        MOSI = 1;
        #10
        MOSI = 1;
        #10
        addr[9:8] = 2'b11;
        for(int i = 0; i < 8; i++) begin
            MOSI = $random;
            data [7-i] = MOSI;
            #10;
        end

        @(posedge rx_valid) begin
            tx_valid = 1;
        end

        tx_data = data[7:0];
        $display("tx_data      = %0d", data);
        $display("tx_data[7:0] = %0b", tx_data[7:0]);
        SS_n = 0;
        #200
        $stop;
    end

endmodule