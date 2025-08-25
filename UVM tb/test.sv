//Engineer: MANIKANTA
//Project : Adder cum Subtractor
//Test class

class adder_subtractor_test extends uvm_test;
    `uvm_component_utils(adder_subtractor_test)

    adder_subtractor_env env;
    adder_subtractor_seq seq;

    function new(string name = "adder_subtractor_test", uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = adder_subtractor_env::type_id::create("env", this);
        seq = adder_subtractor_seq::type_id::create("seq");
    endfunction

    virtual task run_phase(uvm_phase phase);
        phase.raise_objection(this);
        seq.start(env.agent.seqr);
        #1;
        phase.drop_objection(this);
    endtask
  
endclass