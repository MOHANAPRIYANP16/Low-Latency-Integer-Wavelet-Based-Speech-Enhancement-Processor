
`timescale 1ns/1ps
module test_dist;
  reg clk;
  reg [6:0] addr;
  reg [18:0] mem [0:127];
  wire [18:0] rd_data = mem[addr]; // combinational read (distributed RAM)
  reg [18:0] fsm_reg;

  always #5 clk = ~clk;

  always @(posedge clk) begin
    fsm_reg <= rd_data;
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
    $display("T=%0t | rd_data=%0d, fsm_reg=%0d", $time, rd_data, fsm_reg);
    $finish;
  end
endmodule
