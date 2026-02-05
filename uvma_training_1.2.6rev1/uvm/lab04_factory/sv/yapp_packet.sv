/*-----------------------------------------------------------------
File name     : yapp_packet.sv
Description   : lab01_data YAPP UVC packet template file
Notes         : From the Cadence "SystemVerilog Advanced Verification with UVM" training
-------------------------------------------------------------------
Copyright Cadence Design Systems (c)2015
-----------------------------------------------------------------*/

// Define your enumerated type(s) here
typedef enum  bit { 
  GOOD_PARITY,
  BAD_PARITY
} parity_type_e;

class yapp_packet extends uvm_sequence_item;

// Follow the lab instructions to create the packet.
// Place the packet declarations in the following order:

  // Define protocol data
   rand logic   [1:0]   addr;
   rand logic    [5:0]  length;
   rand logic    [7:0]  payload [];
    logic   [7:0]  parity;
   rand  int  packet_delay;
 // Define control knobs
 rand parity_type_e parity_type;

`uvm_object_utils_begin (yapp_packet)
  `uvm_field_int(addr,UVM_ALL_ON)
  `uvm_field_int(length,UVM_ALL_ON)
  `uvm_field_array_int(payload,UVM_ALL_ON)
  `uvm_field_int(parity,UVM_ALL_ON)
  `uvm_field_enum(parity_type_e,parity_type,UVM_ALL_ON)
  `uvm_field_int(packet_delay,UVM_ALL_ON | UVM_DEC | UVM_NOCOMPARE)
`uvm_object_utils_end



  // Enable automation of the packet's fields

  // Define packet constraints
  constraint valid_addr_c {
    addr inside {[0:2]};  // Valid addresses are 0, 1, and 2
  }
  constraint valid_length_c {
    length inside {[1:63]};  
  }
  constraint payload_size_c {
    length==payload.size(); 
  }
  constraint parity_type_c {
   parity_type dist {GOOD_PARITY:=5, BAD_PARITY:=1} ;  // Payload size must equal length
  }
  constraint valid_delay_c {
     packet_delay>=0; packet_delay<20; 
  }


  // Add methods for parity calculation and class construction
  function new(string name ="yapp_packet");
    super.new(name);
  endfunction:new


  function bit [7:0] calc_parity();
    calc_parity={length, addr};

    for(int i=0; i<length; i++) begin
      calc_parity=calc_parity^payload[i];
    end
  endfunction: calc_parity

  function void set_parity();
  if(parity_type==GOOD_PARITY) begin 
    parity =calc_parity();
  end else begin 
    parity=~calc_parity();
  end 
  endfunction: set_parity
  
  function void post_randomize();
    set_parity();
  endfunction

endclass: yapp_packet

class short_yapp_packet extends yapp_packet;
`uvm_object_utils(short_yapp_packet)
function new (string name = "short_yapp_packet");
    super.new(name);
  endfunction : new
constraint short_addr {
    addr!=2;  
  }
  constraint short_length {
    length<15;  
  }
endclass