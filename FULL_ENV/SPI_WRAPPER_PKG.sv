package SPI_WRAPPER_PKG;

parameter MEM_DEPTH = 256; 
parameter ADDR_SIZE =  8;

typedef enum bit [2:0] {WRITE_ADDR = 3'b000, WRITE_DATA = 3'b001, READ_ADDR = 3'b110, READ_DATA = 3'b111} OPCode;
endpackage
