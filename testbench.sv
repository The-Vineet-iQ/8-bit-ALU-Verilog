module alu_8bit_tb;
  
  //INITIALIZE THE VARIBALES
  reg [7:0]a1;
  reg [7:0]b1;
  reg [3:0]alu_sel1;
  wire [7:0]alu_out1;
  wire zero1;
  wire negative1;
  wire carry1;
  
  //INSTANTIATE DESIGN AND PROVIDE CONNECTION
  alu_8bit alu_8bit_tb(.a(a1),.b(b1),.alu_sel(alu_sel1),.alu_out(alu_out1),.zero(zero1),.negative(negative1),.carry(carry1));
  
  integer pass_count = 0;
  
  //STIMULATE THE DESIGN --> DIFF COMBO OF INPUTS
  initial
    begin
      $dumpfile("dump.vcd");
      $dumpvars(1);
      
      
      alu_sel1=4'b0000;
      a1=8'b1111_0101;
      b1=8'b1100_1111;
      #10;
      $display("a=%b b=%b alu_out=%b",a1,b1,alu_out1);
      if(alu_out1 == (a1+b1))
        begin
        	$display("Successful Operation (Addition)");
        pass_count++;
        end
         else
          $display("The Operation failed");
      
      
        
      alu_sel1=4'b0001;
      a1=8'b0111_0111;
      b1=8'b0111_0111;
      #10;
      $display("a=%b b=%b alu_out=%b",a1,b1,alu_out1);
      if(alu_out1 == (a1-b1))
        begin
        	$display("Successful Operation (Subtraction)");
        pass_count++;
        end
         else
          $display("The Operation failed");
      
      
        
      alu_sel1= 4'b0010;
      a1=8'b1111_0101;
      b1=8'b0000_1111;
      #10;
      $display("a=%b b=%b alu_out=%b",a1,b1,alu_out1);
      if(alu_out1 == (a1&b1))
        begin
        	$display("Successful Operation (Bitwise AND)");
      		pass_count++;
        end
        else
          $display("The Operation failed");
      
      
        
      alu_sel1=4'b0011;
      a1=8'b1111_0101;
      b1=8'b0100_1111;
      #10;
      $display("a=%b b=%b alu_out=%b",a1,b1,alu_out1);
      if(alu_out1 == (a1|b1))
        begin
        $display("Successful Operation (Bitwise OR)");
      pass_count++;
        end
      
         else
          $display("The Operation failed");
      
      
        
      alu_sel1=4'b0100;
      a1=8'b1111_0101;
      b1=8'b0000_1111;
      #10;
      $display("a=%b b=%b alu_out=%b",a1,b1,alu_out1);
      if(alu_out1 == (a1!=b1))
        begin
        $display("Successful Operation (Bitwise NOT)");
          pass_count++;
        end
         else
          $display("The Operation failed");
      
        
           
      alu_sel1= 4'b0101;
      a1=8'b1111_0101;
      b1=8'b0000_1111;
      #10;
      $display("a=%b b=%b alu_out=%b",a1,b1,alu_out1);
      if(alu_out1 == (a1^b1))
        begin
        	$display("Successful Operation (Bitwise XOR)");
        pass_count++;
        end
         else
          $display("The Operation failed");
      
        
           
      alu_sel1=4'b0110;
      a1=8'b1101_0101;
      b1=8'b0001_1111;
      #10;
      $display("a=%b b=%b alu_out=%b",a1,b1,alu_out1);
      if(alu_out1 == (a1~^b1))
        begin
        $display("Successful Operation (Bitwise XNOR)");
          pass_count++;
        end
         else
          $display("The Operation failed");
      
        
           
      alu_sel1=4'b0111;
      a1=8'b0111_0101;
      b1=8'b1000_1111;
      #10;
      $display("a=%b b=%b alu_out=%b",a1,b1,alu_out1);
      if(alu_out1 == ({a1[0],a1[7:1]}))
        begin
         	$display("Successful Operation (Shift Right)");
        pass_count++;
        end
         else
          $display("The Operation failed");
      
        
           
      alu_sel1=4'b1000;
      a1=8'b1111_0101;
      b1=8'b0000_1111;
      #10;
      $display("a=%b b=%b alu_out=%b",a1,b1,alu_out1);
      if(alu_out1 == ( {a1[6:0],a1[7]}))
        begin
             	$display("Successful Operation (Shift Left)");
        pass_count++;
        end
         else
         	$display("The Operation failed");
      
      
        
      alu_sel1=4'b1001;
      a1=8'b1111_0101;
      b1=8'b1100_1111;
      #10;
      $display("a=%b b=%b alu_out=%b",a1,b1,alu_out1);
      if(alu_out1 == (a1&&b1))
        begin
               	$display("Successful Operation (Logical AND)");
        pass_count++;
        end
        else
          $display("The Operation failed");
      
        
          
      alu_sel1= 4'b1010;
      a1=8'b1001_0101;
      b1=8'b0110_1111;
      #10;
      $display("a=%b b=%b alu_out=%b",a1,b1,alu_out1);
      if(alu_out1 == (a1||b1))
        begin
               	$display("Successful Operation (Logical OR)");
        pass_count++;
        end
       else
          $display("The Operation failed");
      
      
        
         
      alu_sel1=4'b1011;
      a1=8'b0001_0101;
      b1=8'b0000_1111;
      #10;
      $display("a=%b b=%b alu_out=%b",a1,b1,alu_out1);
      if(alu_out1 == (a1==b1))
        begin
               	$display("Successful Operation (Equality)");
        pass_count++;
        end
         else
          $display("The Operation failed");
      
      
        
           
      alu_sel1=4'b1100;
      a1=8'b1111_0111;
      b1=8'b0000_0011;
      #10;
      $display("a=%b b=%b alu_out=%b",a1,b1,alu_out1);
      if(alu_out1 == (a1>b1))
        begin
              	$display("Successful Operation (Greater Than)");
             	pass_count++;
        end
        else
          $display("The Operation failed");
      
      
        
          
      alu_sel1=4'b1101;
      a1=8'b1011_1101;
      b1=8'b1000_0011;
      #10;
      $display("a=%b b=%b alu_out=%b",a1,b1,alu_out1);
      if(alu_out1 == (a1<b1))
        begin
               $display("Successful Operation (Lesser Than)");
        pass_count++;
        end
         else
          $display("The Operation failed");
      
      
      
      
      alu_sel1=4'b1110;
      a1=8'b1011_0101;
      b1=8'b1111_1011;
      #10
      $display("a=%b b=%b alu_out=%b",a1,b1,alu_out1);
      if(alu_out1 == (~a1+8'b1))
        begin
          $display("Successful Operation (2's Complement)");
          pass_count++;
        end
      else
          $display("The Operation failed");
      
      
      $display("==============================================");
		$display("VERIFICATION COMPLETE: %0d / 15 TESTS PASSED", pass_count);
      $display("==============================================");
      
    end                                 
endmodule