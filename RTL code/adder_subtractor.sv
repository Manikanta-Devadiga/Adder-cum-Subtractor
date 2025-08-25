///////////////////////////////
//
// DESIGNER : Manikanta
// PROJECT  : Adder_cum_Subtractor
//
///////////////////////////////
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
    input  logic [WIDTH-1: 0]    in1,
    input  logic [WIDTH-1: 0]    in2,
    input  logic                 operation,
    output logic [WIDTH-1: 0]    out,
    output logic                 cout,
    output logic                 overflow
    );

    parameter ADD = 1'b0;
    parameter SUB = 1'b1;

    logic [WIDTH-1: 0] a_in, b_in, carry_out;
    logic Cin_0; // carry in to first stage

    genvar g;

    always_comb begin
        // input preparation
        a_in = in1;
        case(operation)
            ADD: begin
                b_in    = in2;
                Cin_0   = 0;
            end
            SUB: begin
                b_in    = ~in2; // 1's complement
                Cin_0   = 1;    // Add 1 to make 2's complement
            end
        endcase
        // output routing
        cout        = carry_out[WIDTH-1]; // final carry out
        overflow    = carry_out[WIDTH-1] ^ carry_out[WIDTH-2]; // mismatch in final carry in and out means overflow!
    end
    
    ////////////////////////
    // RIPPLE CARRY ADDER //
    ////////////////////////
    // addition/subtraction using full_adder block
    generate
        for(g = 0; g < WIDTH; g++) begin
            if(g == 0) begin
                full_adder fa0(
                    .A(a_in[g]),
                    .B(b_in[g]),
                    .Cin(Cin_0),     
                    .Sum(out[g]),     
                    .Cout(carry_out[g])     
                );
            end
            else begin
                full_adder fa(
                    .A(a_in[g]),
                    .B(b_in[g]),
                    .Cin(carry_out[g-1]),     
                    .Sum(out[g]),     
                    .Cout(carry_out[g])     
                );
            end
        end
    endgenerate
 
    //// overflow handling
    //always_comb begin
    //    if(overflow) begin
    //        $display("Overflow detected. Result is invalid");
    //        //out = '0; // setting out to 0, ignore result
    //    end
    //end

endmodule : adder_subtractor
