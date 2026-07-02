class monitor;

  virtual intf vif;
  transaction tx;

  function new();
      vif = top.pif;
  endfunction

  task run();
      forever begin
      @(vif.mon_cb);
       if((vif.mon_cb.ready == 1) && (vif.mon_cb.valid == 1)) begin
       tx = new();
       tx.wr_rd = vif.mon_cb.wr_rd;
       tx.addr = vif.mon_cb.addr;
       if(vif.mon_cb.wr_rd == 1) begin
       tx.wdata = vif.mon_cb.wdata;
       mon2scb.put(tx);
       tx.print("monitor");
       end
       else begin
        tx.rdata = vif.mon_cb.rdata;
        mon2scb.put(tx);
       tx.print("monitor");
       end
     end
   end
  endtask

endclass
