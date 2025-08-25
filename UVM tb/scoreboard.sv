//Engineer: MANIKANTA
//Project : Adder cum Subtractor
//Scoreborad class

class adder_subtractor_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(adder_subtractor_scoreboard)

    uvm_analysis_imp#(adder_subtractor_seq_item, adder_subtractor_scoreboard) monitor_imp;

    function new(string name = "adder_subtractor_scoreboard", uvm_component parent);
        super.new(name, parent);
        monitor_imp = new("monitor_imp", this);
    endfunction

    virtual function void write(adder_subtractor_seq_item tr);
        bit [`WIDTH-1:0] expected_out;
        bit expected_cout;
        bit expected_overflow;

        if (tr.operation == 0) begin
            {expected_cout, expected_out} = tr.in1 + tr.in2;
        end else begin
            {expected_cout, expected_out} = tr.in1 - tr.in2;
        end

      if (tr.out !== expected_out) begin
            `uvm_error("adder_subtractor_scoreboard", $sformatf("Mismatch: in1=%0d, in2=%0d, op=%0b, expected_out=%0d, actual_out=%0d , expected_cout=%0d, actual_cout=%0d", tr.in1, tr.in2, tr.operation, expected_out, tr.out,expected_cout,tr.cout))
        end else begin
            //`uvm_info("adder_subtractor_scoreboard", "Transaction matched expected values", UVM_MEDIUM)
          `uvm_info("adder_subtractor_scoreboard", $sformatf("Match: in1=%0d, in2=%0d, op=%0b, expected_out=%0d, actual_out=%0d ,expected_cout=%0d, actual_cout=%0d", tr.in1, tr.in2, tr.operation, expected_out, tr.out,tr.out,expected_cout,tr.cout),UVM_LOW)
        end
    endfunction
  
endclass
