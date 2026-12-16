`timescale 1ns/1ps
module tb_fifo_directed();

localparam int DATA_SIZE = 8;
localparam int FIFO_ADDRESS_SIZE = 4;

logic [DATA_SIZE-1:0]wdata;
logic wclk;
logic rclk;
logic wrst_n;
logic rrst_n;
logic winc;
logic rinc;

logic [DATA_SIZE-1:0]rdata;
logic wfull;
logic rempty;

fifo_top #(.DATA_SIZE(DATA_SIZE), .FIFO_ADDRESS_SIZE(FIFO_ADDRESS_SIZE)) dut(.wdata(wdata), .wclk(wclk), .rclk(rclk), .wrst_n(wrst_n), .rrst_n(rrst_n), .winc(winc), 
.rinc(rinc), .rdata(rdata), .wfull(wfull), .rempty(rempty));


initial begin 
    $dumpfile("dump.vcd"); 
    $dumpvars(0, tb_fifo_directed);
end
initial begin
    wclk = 0; 
    forever #10 wclk = ~wclk; 
end

initial begin
    rclk = 0; 
    forever #17 rclk = ~rclk; 
end

initial begin 
    winc = 0; 
    rinc = 0; 
    wdata = 0; 
    wrst_n = 0; 
    rrst_n = 0; 
    repeat (3) @(posedge rclk); 
    @(negedge wclk);
    wrst_n = 1; 
    @(negedge rclk);
    rrst_n = 1; 
    repeat (3) @(posedge rclk); 
    $finish; 
end

endmodule