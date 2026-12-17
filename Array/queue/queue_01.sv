//identify the duplicate in a queue of size 10 with random values btw 10 and 20, remove the duplicates and put them in duplicate queue


module top;
  parameter N = 20;
  int intQ [$:N - 1];
  int duplicateQ [$];
 
  //create a queue[10] with random btw 10 & 20
  
  initial begin
    
    for (int i = 0; i < N; i++) begin //we cant use foreach here
    intQ.push_back($urandom_range(10,20));
   end
   
    $display("intQ = %0p", intQ);
    
    for (int i = 0; i < intQ.size() ; i++)begin
      
      for (int j = i + 1; j < intQ.size();j ++)begin
        
        if (intQ[i] == intQ[j]) begin
          duplicateQ.push_back(intQ[j]);
          intQ.delete(j);
        end
      end
    end
    $display("duplicateQ = %p", duplicateQ);
    $display("intQ = %0p", intQ);
    
    //duplicateQ = intQ.size();
    //$display("duplicateQ = %0p", duplicateQ);
  end
endmodule
