//Engineer: MANIKANTA
//Project : Adder cum Subtractor
//sequence_item

class adder_subtractor_seq_item extends uvm_sequence_item;
  
    rand bit [`WIDTH-1:0] in1;
    rand bit [`WIDTH-1:0] in2;
    rand bit operation;
    bit [`WIDTH-1:0] out;
    bit cout;
    bit overflow; 

    function new(string name = "adder_subtractor_seq_item");
       super.new(name);
    endfunction
  
   `uvm_object_utils_begin(adder_subtractor_seq_item)
      `uvm_field_int(in1, UVM_ALL_ON)
      `uvm_field_int(in2, UVM_ALL_ON)
      `uvm_field_int(operation, UVM_ALL_ON)
      `uvm_field_int(out, UVM_ALL_ON)
      `uvm_field_int(cout, UVM_ALL_ON)
      `uvm_field_int(overflow, UVM_ALL_ON)
    `uvm_object_utils_end

endclass
