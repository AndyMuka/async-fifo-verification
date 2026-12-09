module sync_r2w #(
    parameter int FIFO_ADDRESS_SIZE = 4
)(
    input logic [FIFO_ADDRESS_SIZE:0]rptr, 
    input logic wclk, wrst_n,
    output logic [FIFO_ADDRESS_SIZE:0]wq2_rptr
);

logic [FIFO_ADDRESS_SIZE:0]wq1_rptr; 

always_ff @(posedge wclk or negedge wrst_n) begin
    if (!wrst_n)begin
        wq1_rptr <= 0; 
        wq2_rptr <= 0;
    end
    else begin
        wq1_rptr <= rptr; 
        wq2_rptr <= wq1_rptr;
    end

end
endmodule 