class environment;

agent agnt;
scoreboard scb;
task run();
  agnt = new();
  scb = new();
  fork
  agnt.run();
  scb.run();
  join
endtask

endclass
