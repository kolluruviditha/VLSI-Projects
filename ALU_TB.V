
module alu_tb;

    reg [3:0] A;
    reg [3:0] B;
    reg [2:0] SEL;

    wire [3:0] Y;
    wire CARRY;

    // Instantiate ALU
    alu uut (
        .A(A),
        .B(B),
        .SEL(SEL),
        .Y(Y),
        .CARRY(CARRY)
    );

    initial begin

      $dumpfile("alu.vcd");
      $dumpvars(0, alu_tb);
      $monitor("Time=%0t A=%b B=%b SEL=%b Y=%b CARRY=%b",
                 $time, A, B, SEL, Y, CARRY);

        // Addition
        A = 4'b0101;
        B = 4'b0011;
        SEL = 3'b000;
        #10;

        // Subtraction
        A = 4'b0101;
        B = 4'b0011;
        SEL = 3'b001;
        #10;

        // AND
        A = 4'b1100;
        B = 4'b1010;
        SEL = 3'b010;
        #10;

        // OR
        A = 4'b1100;
        B = 4'b1010;
        SEL = 3'b011;
        #10;

        // XOR
        A = 4'b1100;
        B = 4'b1010;
        SEL = 3'b100;
        #10;

        // NOT
        A = 4'b1010;
        B = 4'b0000;
        SEL = 3'b101;
        #10;

        // Shift left
        A = 4'b0011;
        B = 4'b0000;
        SEL = 3'b110;
        #10;

        // Shift right
        A = 4'b1100;
        B = 4'b0000;
        SEL = 3'b111;
        #10;

        $finish;

    end

endmodule
