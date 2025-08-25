//Engineer: MANIKANTA
//Project : Adder cum Subtractor
//Driver class

class adder_subtractor_driver extends uvm_driver #(adder_subtractor_seq_item);
    `uvm_component_utils(adder_subtractor_driver)

    virtual adder_subtractor_if tb_if;
    adder_subtractor_seq_item req;
  
    function new(string name = "adder_subtractor_driver", uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
      if (!uvm_config_db#(virtual adder_subtractor_if)::get(this, "", "vif", tb_if)) begin
            `uvm_fatal("adder_subtractor_driver", "Failed to get interface")
        end
    endfunction

    virtual task run_phase(uvm_phase phase);
        forever begin
            
            seq_item_port.get_next_item(req);
            tb_if.in1 = req.in1;
            tb_if.in2 = req.in2;
            tb_if.operation = req.operation;
            #10;
            seq_item_port.item_done();
        end
    endtask
endclass
