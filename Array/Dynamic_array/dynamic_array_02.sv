
module top;
  int da[];
  int position;
  
  initial begin
    da = new[10];
    
    foreach (da[i]) begin
      da[i] = $urandom_range(1,50);
    end
    $display ("da = %0p", da);
    
    position = 5;
    
    foreach (da[i]) begin
      if (da[i] == da[position])begin
        da[i] = 5;
      end
      else
        da[i] = da[i];
      
    end
    $display("deleted and inserted elements are = %0p", da);
  end
  
endmodule
  
 
      
