module wptr_full #(
    parameter int FIFO_ADDRESS_SIZE = 4
)(
    input logic winc, 
    input logic wclk, 
    input logic wrst_n, 
    input logic [FIFO_ADDRESS_SIZE:0]wq2_rptr,

    output logic wfull, 
    output logic [FIFO_ADDRESS_SIZE-1:0]waddr, 
    output logic [FIFO_ADDRESS_SIZE:0]wptr
); 

logic [FIFO_ADDRESS_SIZE:0]wbin, gnext, bnext; 

always_ff @(posedge wclk or negedge wrst_n)begin
    if (!wrst_n)begin
        wbin <= 0; 
        wptr <= 0;
        wfull <= 0; 
    end
    else begin
        wptr <= gnext; 
        wbin <= bnext;
        wfull <= (gnext[FIFO_ADDRESS_SIZE] != wq2_rptr[FIFO_ADDRESS_SIZE]) &&
         (gnext[FIFO_ADDRESS_SIZE-1] != wq2_rptr[FIFO_ADDRESS_SIZE-1]) &&
         (gnext[FIFO_ADDRESS_SIZE-2:0] == wq2_rptr[FIFO_ADDRESS_SIZE-2:0]); 
    end
end 

always_comb begin
    bnext = wbin + (winc & ~wfull); 
    gnext = bnext ^ (bnext >> 1);
    waddr = wbin[FIFO_ADDRESS_SIZE-1:0];
end
endmodule