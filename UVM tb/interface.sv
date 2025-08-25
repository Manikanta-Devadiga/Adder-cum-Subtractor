interface adder_subtractor_if #(parameter WIDTH = 8);
  
   logic [`WIDTH-1:0] in1;
   logic [`WIDTH-1:0] in2;
   logic operation;
   logic [`WIDTH-1:0] out;
   logic cout;
   logic overflow;
  
endinterface
