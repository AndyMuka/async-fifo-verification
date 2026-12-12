module fifomem #(
    parameter int FIFO_ADDRESS_SIZE = 4,
    parameter int DATA_SIZE = 8
)(
    input logic [DATA_SIZE-1:0]wdata,
    input logic wclken,
    input logic [FIFO_ADDRESS_SIZE-1:0]waddr,
    input logic [FIFO_ADDRESS_SIZE-1:0]raddr, 
    input logic wclk,
    input logic wfull,

    output logic [DATA_SIZE-1:0]rdata
);
    
    localparam MEMORY_DEPTH =  2 ** FIFO_ADDRESS_SIZE;
    logic [DATA_SIZE-1:0]memory[MEMORY_DEPTH];

    always_ff @(posedge wclk)begin 
        if (wclken && !wfull)begin
            memory[waddr] <= wdata;
        end
    end

    always_comb begin : read
        rdata = memory[raddr];
    end
endmodule