interface intf(input clk,rst);

logic                   valid;
logic                   wr_rd;
logic [`WIDTH-1:0]      wdata;
logic [`ADDR_WIDTH-1:0] addr;
logic                   ready;
logic [`WIDTH-1:0]      rdata;

clocking bfm_cb @(posedge clk);
 output valid;
 output wr_rd;
 output wdata;
 output addr;
 input #1 ready;
 input rdata;
endclocking

clocking mon_cb @(posedge clk);
 input valid;
 input wr_rd;
 input wdata;
 input addr;
 input ready;
 input rdata;
endclocking

endinterface
