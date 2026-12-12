
`timescale 1ns/1ps
module test_timing;
  reg clk;
  reg [6:0] addr;
  reg [18:0] mem [0:127];
  reg [18:0] mem_q;
  reg [18:0] fsm_reg;

  always #5 clk = ~clk;

  always @(posedge clk) begin
    mem_q <= mem[addr];
    fsm_reg <= mem_q;
  end

  integer i;
  initial begin
    clk = 0;
    for (i=0; i<128; i=i+1) mem[i] = i*100;
    addr = 0;
    #10;
    @(posedge clk);
    $display("T=%0t | FSM sets addr=1", $time);
    addr <= 1;
    @(posedge clk);
    $display("T=%0t | mem_q=%0d, fsm_reg=%0d", $time, mem_q, fsm_reg);
    @(posedge clk);
    $display("T=%0t | mem_q=%0d, fsm_reg=%0d", $time, mem_q, fsm_reg);
    $finish;
  end
endmodule
