class transaction;
    
rand    logic                   wr_rd;
rand    logic [`WIDTH-1:0]      wdata;
rand    logic [`ADDR_WIDTH-1:0] addr;
        logic [`WIDTH-1:0]      rdata;

constraint wdata_c{
                    wdata inside {[0:250]};
                  }

constraint addr_c{
                   addr inside {[0:14]};     
                  }

function void print(string name ="tx_class");
    $display("----------time = %0t , name = %0s -----------",$time,name);
    $display("wr_rd = %b",wr_rd);
    $display("wdata = %0d",wdata);
    $display("addr = %0h", addr);
    $display("rdata = %0d", rdata);
    $display("--------------------------------------------");
endfunction

endclass
