`include "basic_alu.v"

module basic_alu_tb;

reg  [3:0] A, B;
reg  [2:0] sel;
wire [3:0] Y;

// Instantiate the ALU
alu dut (
    .A(A),
    .B(B),
    .sel(sel),
    .Y(Y)
);

initial begin
    $display("Simulation Start");

    $monitor("time=%0t A=%b B=%b sel=%b Y=%b",
              $time, A, B, sel, Y);

    repeat (10) begin
        {A ,B ,sel} = $random;
        #10;
    end

   
end

endmodule
