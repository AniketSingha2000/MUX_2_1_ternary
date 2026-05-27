// Code your testbench here
// or browse Examples
module mux_tb;

reg a, b, sel;
wire y;

mux_2_1 dut(
    .a(a),
    .b(b),
    .sel(sel),
    .y(y)
);

initial begin

a=0; b=1; sel=0;
#10;

a=0; b=1; sel=1;
#10;

a=1; b=0; sel=0;
#10;

a=1; b=0; sel=1;
#10;

end

initial begin
  $dumpfile("waveform.vcd");
  $dumpvars(0, mux_tb);
end

endmodule