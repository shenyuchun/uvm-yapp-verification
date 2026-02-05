class base_test extends uvm_test;

`uvm_component_utils(base_test)
router_tb tb;
function new ( string name, uvm_component parent);
    super.new(name,parent);
endfunction:new
function void build_phase ( uvm_phase phase);
    super.build_phase(phase);
    tb=router_tb::type_id::create("tb",this);
//uvm_config_wrapper::set(this, "tb.yapp.agent.sequencer.run_phase",
  //                                 "default_sequence",
   //                                yapp_5_packets::get_type());
uvm_config_int::set( this, "*", "recording_detail", 1);
    //tb=new("tb",this);
    `uvm_info("MSG","Testbench build phase executed", UVM_HIGH)
endfunction:build_phase

function void check_phase ( uvm_phase phase);
    check_config_usage();
endfunction:check_phase

function void end_of_elaboration_phase (uvm_phase phase);
    uvm_top.print_topology();
endfunction:end_of_elaboration_phase
endclass
class short_yapp_test extends base_test;
`uvm_component_utils(short_yapp_test)
function new(string name, uvm_component parent);
super.new(name, parent);
  endfunction:new

  function void build_phase ( uvm_phase phase);
  yapp_packet::type_id::set_type_override(short_yapp_packet::get_type());
    super.build_phase(phase);
   
    uvm_config_wrapper::set(this, "tb.yapp_uvc.agent.sequencer.run_phase",
                                   "default_sequence",
                                   yapp_5_packets::get_type());

endfunction:build_phase
endclass