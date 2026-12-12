module rptr_empty #(
    parameter int FIFO_ADDRESS_SIZE =  4
)(
    input logic rinc, 
    input logic rclk, 
    input logic rrst_n,
    input logic [FIFO_ADDRESS_SIZE:0]rq2_wptr,
    output logic [FIFO_ADDRESS_SIZE-1:0]raddr, 
    output logic [FIFO_ADDRESS_SIZE:0]rptr,
    output logic rempty
);

logic [FIFO_ADDRESS_SIZE:0]rbin, bnext, gnext; 

always_ff @(posedge rclk or negedge rrst_n)begin
    if (!rrst_n)begin
        rbin <= 0; 
        rptr <= 0;
        rempty <= 1; 
    end
    else begin
        rptr <= gnext; 
        rbin <= bnext;
        rempty <= (gnext == rq2_wptr); 
    end
end

always_comb begin 
    bnext = rbin + (rinc & ~rempty); 
    gnext = bnext ^ (bnext >> 1);
    raddr = rbin[FIFO_ADDRESS_SIZE-1:0];
end

endmodule