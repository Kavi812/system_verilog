module top;
  int arr_da[];
  int temp_queue[$];
  int len;
  int temp [10];
  
  //declare dynamic array and add 10 random elements
  initial begin 
    arr_da = new[10];
    
    foreach (arr_da[i]) begin
      arr_da[i] = $urandom_range(10,50);
    end
    $display ("arr_da = %0p", arr_da);
  end
  
// copy the last 5 element in a reverse into temp_queue
  initial begin 
    len = arr_da.size();
    
    for (int i = 0; i < 5; i++) begin
      temp_queue.push_back(arr_da[len - 1 - i]);
    end
    
    $display ("the last 5 element in a reverse in temp_queue = %0p", temp_queue);
    
  end
  
  // remove the first element and put it in the last element
  
  initial begin
    for(int i = 0; i < len; i++) begin
      if (i <  len - 1) begin
        temp [i] = arr_da [i + 1];
      end
      else if (i == len - 1)
        temp[i] = arr_da[len - i-1];
    end
    $display("remove the first element and put it in the last element = %0p", temp);
  end
  
  // decrease  size to 6 while retaining previous element 
	
  initial begin
  	  arr_da = new[6] (arr_da);
      $display ("decreased size to 6 = %0p", arr_da);
  end   
  
endmodule
