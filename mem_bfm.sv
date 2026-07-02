class busfm;
  virtual intf vif;
  transaction tx ;

//connecting virtual interface to physical interface
   function new();
    vif = top.pif;
  endfunction

  task run();
      wait(vif.rst==0);
      forever begin
      //@(posedge vif.clk);
      gen2bfm.get(tx);
      drive_tx(tx);
      //tx.print("BFM");
      end
  endtask

  task reset();
    vif.bfm_cb.addr <= 0;
    vif.bfm_cb.wr_rd <= 0;
    vif.bfm_cb.wdata <= 0;
    vif.bfm_cb.valid <= 0;
    @(vif.bfm_cb);
  endtask


  task drive_tx(transaction tx);
   @(vif.bfm_cb);
   vif.bfm_cb.wr_rd <= tx.wr_rd;
   vif.bfm_cb.addr  <= tx.addr;
   if(vif.bfm_cb.wr_rd==1)
      vif.bfm_cb.wdata <= tx.wdata;
   else 
     vif.bfm_cb.wdata <= 0;

   vif.bfm_cb.valid <= 1;
   wait(vif.bfm_cb.ready==1);
   reset();
   common::bfm_count++;
endtask

endclass
