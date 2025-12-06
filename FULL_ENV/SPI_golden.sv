module SPI_golden (

    input  logic       clk, rst_n, 
    input  logic       MOSI, SS_n, tx_valid,
    input  logic [7:0] tx_data,
    output logic [9:0] rx_data_g,
    output logic       rx_valid_g, MISO_g
);

typedef enum {IDLE, CHK_CMD, WRITE, READ, READ_ADD, READ_DATA} STATE_e;

STATE_e Current_State, Next_state;
logic [4:0] counter;

always @(posedge clk) begin
    if(~rst_n) 
        Current_State = STATE_e'(IDLE);
    else
        Current_State = STATE_e'(Next_state);    
end

always @(*) begin
    case(Current_State)
        IDLE: begin
            if(!SS_n)
                Next_state = CHK_CMD;
            else
                Next_state = IDLE;
        end
        CHK_CMD: begin
            if(!SS_n) begin
                if (!MOSI)
                    Next_state = WRITE;
                else begin
                    Next_state = READ;
                end
            end
            else
                Next_state = IDLE;
        end 
        WRITE: begin
            if(!SS_n)
                Next_state = WRITE;
            else
                Next_state = IDLE;
        end 
        READ: begin
            if (!MOSI)
                    Next_state = READ_ADD;
                else begin
                    Next_state = READ_DATA;
                end
        end
        READ_ADD: begin
            if(!SS_n)
                Next_state = READ_ADD;
            else
                Next_state = IDLE;
        end 
        READ_DATA: begin
            if(!SS_n)
                Next_state = READ_DATA;
            else
                Next_state = IDLE;
        end
    endcase
end

    always @(posedge clk) begin
        if(~rst_n) begin
            rx_data_g <= 10'b0;
            rx_valid_g <= 1'b0; 
            MISO_g <= 1'b0;
        end 
        else begin
            //rx_data_g <= 10'b0;
            //rx_valid_g <= 1'b0; 
           // MISO_g <= 1'b0;
            case(Current_State) 
                IDLE: begin
                    //rx_data_g <= 10'b0;
                    rx_valid_g <= 1'b0; 
                    //MISO_g <= 1'b0;
                end
                CHK_CMD: begin
                    //rx_data_g <= 10'b0;
                    rx_valid_g <= 1'b0; 
                    rx_data_g[9] <= MOSI;
                end
                READ: begin
                    rx_data_g[9] <= MOSI;
                end
                WRITE: begin
                    if (counter == 9) begin
                        rx_valid_g <= 1'b1;
                        //rx_data_g [8-counter] <= MOSI;
                    end
                    else
                        rx_data_g [8-counter] <= MOSI;
                end
                READ_ADD: begin
                    if (counter == 9) begin
                        rx_valid_g <= 1'b1;
                        //rx_data_g [8-counter] <= MOSI; 
                    end
                    else
                        rx_data_g [8-counter] <= MOSI;    
                end
                READ_DATA: begin
                    if (tx_valid) begin
                        rx_valid_g <= 1'b0;
                        if (counter == 9) 
                            counter <= 0;
                        else
                            MISO_g <= tx_data [7-counter]; 
                    end
                    else begin
                        if (counter == 9) begin
                        rx_valid_g <= 1'b1;
                        counter <= 5'b11111;
                        //rx_data_g [8-counter] <= MOSI; 
                    end
                    else
                        rx_data_g [8-counter] <= MOSI;    
                    end
                end
            endcase
        end
    end   


always @(posedge clk) begin
    if (~rst_n) 
        counter <= 0;
    else if ((Current_State != IDLE) && (Current_State != CHK_CMD)) begin
        if (!SS_n) begin
            if ((counter == 9) && (!tx_valid)) 
                counter <= 9;
            else
                counter <= counter + 1'b1;
        end
        else 
            counter <= 0;
    end
    else
        counter <= 0;
end

endmodule