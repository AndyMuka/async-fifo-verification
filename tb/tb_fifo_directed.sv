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
endmodule