import RAM_PKG::*;
module RAM_golden (

    input logic [ADDR_SIZE+1:0]  din,
    input logic                  clk, rst_n, 
    input logic                  rx_valid,

    output logic [ADDR_SIZE-1:0] dout_g,
    output logic                 tx_valid_g
);

localparam  WRITE_ADDR = 2'b00,
            WRITE_DATA = 2'b01,
            READ_ADDR  = 2'b10,
            READ_DATA  = 2'b11;

logic [ADDR_SIZE-1:0] memory [MEM_DEPTH-1:0];
logic [ADDR_SIZE-1:0] read_address, write_address;

always @(posedge clk) begin
    if (~rst_n) begin
        dout_g <= 'h00;
        tx_valid_g <= 1'b0;
        read_address <= 'h00;
        write_address <= 'h00;
    end
    else begin
        if (rx_valid) begin
            case(din[ADDR_SIZE+1:ADDR_SIZE]) 
                WRITE_ADDR: begin
                    write_address <= din[ADDR_SIZE-1:0];
                    tx_valid_g <= 0;
                end
                WRITE_DATA: begin
                    memory[write_address] <= din[ADDR_SIZE-1:0];
                    tx_valid_g <= 0;
                end
                READ_ADDR: begin
                    read_address <= din[ADDR_SIZE-1:0];
                    tx_valid_g <= 0;
                end
                READ_DATA:begin
                    dout_g <= memory[read_address];
                    tx_valid_g <= 1;
                end
            endcase
        end
    end
end

endmodule