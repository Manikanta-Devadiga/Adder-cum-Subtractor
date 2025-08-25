//Engineer: MANIKANTA
//DESIGN :Adder cum subtractor

module full_adder (
    input  logic A,
    input  logic B,
    input  logic Cin,
    output logic Sum,
    output logic Cout
    );

    always_comb begin
        Sum     = A ^ B ^ Cin;
        Cout    = (A & B) | (Cin & (A ^ B)); 
    end

endmodule : full_adder

module adder_subtractor #(parameter WIDTH = 8) (
    input  logic [WIDTH-1:0] in1,
    input  logic [WIDTH-1:0] in2,
    input  logic operation, // 0 for ADD, 1 for SUB
    output logic [WIDTH-1:0] out,
    output logic cout,
    output logic overflow
    );

    logic [WIDTH-1:0] b_in;
    logic Cin_0; // carry in to first stage
    logic [WIDTH-1:0] carry_out;

    always_comb begin
        // Prepare input b based on operation
        if (operation == 1'b0) begin // ADD
            b_in = in2;
            Cin_0 = 0;
        end else begin // SUB
            b_in = ~in2; // 1's complement for subtraction
            Cin_0 = 1;   // Add 1 to make it 2's complement
        end

        // Output carry and overflow
        cout = carry_out[WIDTH-1];
        overflow = carry_out[WIDTH-1] ^ carry_out[WIDTH-2];
    end

    // Ripple carry adder/subtractor
    genvar i;
    generate
        for (i = 0; i < WIDTH; i++) begin : adder_gen
            if (i == 0) begin
                full_adder fa0 (
                    .A(in1[i]),
                    .B(b_in[i]),
                    .Cin(Cin_0),
                    .Sum(out[i]),
                    .Cout(carry_out[i])
                );
            end else begin
                full_adder fa (
                    .A(in1[i]),
                    .B(b_in[i]),
                    .Cin(carry_out[i-1]),
                    .Sum(out[i]),
                    .Cout(carry_out[i])
                );
            end
        end
    endgenerate

endmodule : adder_subtractor
