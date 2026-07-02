class generator;
  transaction tx,temp;
  transaction que[$];
  task run();
      case(common::testcase)
        "1_WRITE": begin
                      tx = new();
                      assert(tx.randomize() with {tx.wr_rd == 1;});
                      gen2bfm.put(tx);
                      //tx.print("gen_write");
                   end
          "1_WRITE_1_READ": begin
                               begin
                                  tx = new();
                                  tx.randomize() with {tx.wr_rd == 1;};
                                  que.push_front(tx);
                                  gen2bfm.put(tx);
                                  //tx.print("gen_write");
                               end
                               begin
                                  tx = new();
                                  temp = que.pop_back();
                                  assert(tx.randomize() with {tx.wr_rd ==0; tx.wdata == 0; tx.addr == temp.addr; });
                                  gen2bfm.put(tx);
                                 // tx.print("gen_read");
                               end
                            end
            "N_WRITE_N_READ": begin
                                 repeat(common::N)
                                 begin
                                  tx = new();
                                  tx.randomize() with {tx.wr_rd == 1;};
                                  que.push_front(tx);
                                  gen2bfm.put(tx);
                                  //tx.print("gen_write");
                               end
                               repeat(common::N)
                               begin
                                  tx = new();
                                  temp = que.pop_back();
                                  assert(tx.randomize() with {tx.wr_rd ==0; tx.wdata == 0; tx.addr == temp.addr; });
                                  gen2bfm.put(tx);
                                  //tx.print("gen_read");
                               end
                             end
         default:$error("INVALID TESTCASE");

      endcase
  endtask

endclass
