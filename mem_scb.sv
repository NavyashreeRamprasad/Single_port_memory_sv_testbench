class scoreboard;
  transaction tx;
  bit [`WIDTH-1:0] mem [*];
  task run();
    forever begin
      mon2scb.get(tx);
      if(tx.wr_rd == 1)
        mem[tx.addr] = tx.wdata;
      else begin
        if(tx.rdata == mem[tx.addr])
          common::matching++;
        else
          common::mismatch++;
      end
    end
  endtask


endclass
