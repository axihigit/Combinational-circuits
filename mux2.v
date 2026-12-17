module mux2 #(parameter WIDTH = 8)
(
input wire [WIDTH-1:0]  a,      //select when sel == 0(#like MSB to LSB  8-1 to 0 )
input wire [WIDTH-1:0]  b,      //select when sel == 2
input wire              sel,    //select signal
output wire [WIDTH-1:0] y       //MUX output
);
assign y = sel ? b : a;
endmodule
