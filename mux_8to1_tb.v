`include "mux_8to1.v"
module tb;
reg [7:0]i;
reg [2:0]s;
wire y;

mux_8to1 dut (i,s,y);

initial begin
$display("simulation start");
$monitor("time=%0t i= %b s=%b y=%b",
          $time, i,s, y);
repeat(10)begin
{i,s}=$random;
#10;
end
end
endmodule
