module top();
bit clk,rst;

//physical interface
intf pif(clk,rst);

//dut instantiation
memory dut(.clk(clk),
           .rst(rst),
           .valid(pif.valid),
           .ready(pif.ready),
           .wdata(pif.wdata),
           .rdata(pif.rdata),
           .wr_rd(pif.wr_rd),
           .addr(pif.addr));

//clock generation
always #5 clk = ~clk;

//env instantiation and run method calling
environment env;
  initial begin
    pif.valid=0;
    pif.wr_rd=0;
    pif.wdata=0;
    pif.addr=0;
    env = new();
    env.run();
  end
  
//reset generation
  initial begin
   rst = 1;
   repeat (2) @(posedge clk);
   rst = 0;
  end
	initial begin
		#1000 $finish();
	end

  initial begin
    wait(common::bfm_count == common::N*2);
    if(common::N == common::matching && common::mismatch == 0)
      $display("TESTCASE PASSED WITH MATCH = %0d , MISMATCH = %0d",common::matching,common::mismatch);
    else
      $display("TESTCASE FAILED WITH MATCH = %0d , MISMATCH =%0d",common::matching,common::mismatch);

  end

endmodule
