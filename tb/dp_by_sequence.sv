class dp_by_sequence extends dp_base_sequence;

  `uvm_object_utils(dp_by_sequence)
   rand int x; 
   rand int multiplier;  

  constraint C{
        error_s inside {[1:9]};
	multiplier inside {1,10,100,1000,10000,100000};
	multiplier dist {[0:100]:=1, [1000:100000]:=0};
  }

  function new (string name = "dp_by_sequence");
    super.new(name);
  endfunction

  task body;

    $display("iteration %d", iteration);
    repeat(iteration) begin

    // Randomize digit 1–9
    if (!std::randomize(x) with { x inside {[1:9]}; }) begin
    `uvm_error("SEQ", "Randomization failed for x")
    end

    // Randomize multiplier: 1,10,100,1000,10000
    if (!std::randomize(multiplier) with { multiplier inside {1, 10, 100, 1000, 10000, 100000}; }) begin
    `uvm_error("SEQ", "Randomization failed for multiplier")
    end

    req = dp_transaction::type_id::create("req");
    start_item(req);

    // Multiply to get the 6-digit final value
    if(!req.randomize() with {req.error_cnt == x * multiplier;}) begin
      `uvm_error("MY_SEQUENCE", "Randomize failed.");
    end

      finish_item(req);
      get_response(rsp);
      
    end
  endtask // body

endclass  // dp_base_sequence
