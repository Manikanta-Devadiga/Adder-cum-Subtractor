//Engineer: MANIKANTA
//Project : Adder cum Subtractor
//Agent class

class adder_subtractor_agent extends uvm_agent;
    `uvm_component_utils(adder_subtractor_agent)

    adder_subtractor_driver drv;
    adder_subtractor_monitor mon;
    uvm_sequencer #(adder_subtractor_seq_item) seqr;

    function new(string name = "adder_subtractor_agent", uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        drv = adder_subtractor_driver::type_id::create("drv", this);
        mon = adder_subtractor_monitor::type_id::create("mon", this);
        seqr = uvm_sequencer#(adder_subtractor_seq_item)::type_id::create("seqr", this);
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        drv.seq_item_port.connect(seqr.seq_item_export);
    endfunction
  
endclass
