//Engineer: MANIKANTA
//Project : Adder cum Subtractor
//sequence

class adder_subtractor_seq extends uvm_sequence #(adder_subtractor_seq_item);
    `uvm_object_utils(adder_subtractor_seq)

   adder_subtractor_seq_item req;
  
    function new(string name = "adder_subtractor_seq");
        super.new(name);
    endfunction

    virtual task body();
        req = adder_subtractor_seq_item::type_id::create("req");
      repeat(1)
        begin
        start_item(req);
        if (!req.randomize()) begin
            `uvm_error("adder_subtractor_seq", "Randomization failed")
        end
        finish_item(req);
          
        end
    endtask
  
endclass

