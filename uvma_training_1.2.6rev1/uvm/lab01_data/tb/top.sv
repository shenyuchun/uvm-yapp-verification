/*-----------------------------------------------------------------
File name     : top.sv
Description   : lab01_data top module template file
Notes         : From the Cadence "SystemVerilog Advanced Verification with UVM" training
-------------------------------------------------------------------
Copyright Cadence Design Systems (c)2015
-----------------------------------------------------------------*/

/*-----------------------------------------------------------------
File name     : top.sv
Description   : lab01_data top module template file
Notes         : From the Cadence "SystemVerilog Advanced Verification with UVM" training
-------------------------------------------------------------------
Copyright Cadence Design Systems (c)2015
-----------------------------------------------------------------*/

module top;
// import the UVM library

import uvm_pkg::*;

// include the UVM macros
`include "uvm_macros.svh"

// import the YAPP package
import yapp_pkg::*;


initial begin
  // Create an instance of the YAPP packet
  yapp_packet packet;
  
  
  // generate 5 random packets and use the print method
  // to display the results
  for(int i =0; i<5; i++) begin 
    packet= new($sformatf("packet_%0d",i));

    if(!packet.randomize())begin 
        `uvm_error("TOP","Fail to randomize packet")
    end
    `uvm_info("TOP",$sformatf("Generate packet_%0d",i),UVM_LOW)
    packet.print();

  end 
  // experiment with the copy, clone and compare UVM method
end

endmodule : top