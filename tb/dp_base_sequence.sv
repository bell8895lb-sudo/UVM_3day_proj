class dp_base_sequence extends uvm_sequence#(dp_transaction);

  `uvm_object_utils(dp_base_sequence)
   rand int iteration; 
   rand bit [14:0] addr_s;  
   rand int error_s; 

  function new (string name = "dp_bus_sequence");
    super.new(name);
  endfunction

  task body;
 //   dp_transaction req;

    $display("iteration %d", iteration);
    repeat(iteration) begin
      req = dp_transaction::type_id::create("req");
      start_item(req);
      if (!req.randomize() with {req.error_cnt == 1;}) begin
        `uvm_error("MY_SEQUENCE", "Randomize failed.");
      end
      finish_item(req);
      get_response(rsp);

    /*  req = dp_transaction::type_id::create("req");
      start_item(req);
      if (!req.randomize() with {req.error_cnt == 1;}) begin
        `uvm_error("MY_SEQUENCE", "Randomize failed.");
      end
      finish_item(req);
      get_response(rsp);*/

    end
  endtask // body

endclass  // dp_base_sequence
