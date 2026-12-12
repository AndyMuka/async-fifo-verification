module fifo_top #(
    parameter int DATA_SIZE = 8, 
    parameter int FIFO_ADDRESS_SIZE = 4
)(
    input logic [DATA_SIZE-1:0]wdata, 
    input logic wclk, 
    input logic rclk, 
    input logic wrst_n, 
    input logic rrst_n, 
    input logic winc, 
    input logic rinc,

    output logic [DATA_SIZE-1:0]rdata, 
    output logic wfull, 
    output logic rempty
); 

logic [FIFO_ADDRESS_SIZE:0]wq2_rptr, wptr, rptr, rq2_wptr;
logic [FIFO_ADDRESS_SIZE-1:0]waddr, raddr;

fifomem #(.FIFO_ADDRESS_SIZE(FIFO_ADDRESS_SIZE), .DATA_SIZE(DATA_SIZE)) memory(
    .wdata(wdata), .waddr(waddr), .raddr(raddr),.wclk(wclk), .wfull(wfull), .rdata(rdata), .wclken(winc));

rptr_empty #(.FIFO_ADDRESS_SIZE(FIFO_ADDRESS_SIZE)) read_block(
    .rinc(rinc), .rclk(rclk), .rrst_n(rrst_n), .rq2_wptr(rq2_wptr), .rempty(rempty), .raddr(raddr), .rptr(rptr));

wptr_full #(.FIFO_ADDRESS_SIZE(FIFO_ADDRESS_SIZE)) write_block(
    .winc(winc), .wclk(wclk), .wrst_n(wrst_n), .wq2_rptr(wq2_rptr), .wfull(wfull), .waddr(waddr), .wptr(wptr));

sync_r2w #(.FIFO_ADDRESS_SIZE(FIFO_ADDRESS_SIZE)) sync_r2w(
    .rptr(rptr), .wclk(wclk), .wrst_n(wrst_n), .wq2_rptr(wq2_rptr));

sync_w2r #(.FIFO_ADDRESS_SIZE(FIFO_ADDRESS_SIZE)) sync_w2r(
    .wptr(wptr), .rclk(rclk), .rrst_n(rrst_n), .rq2_wptr(rq2_wptr));


endmodule 