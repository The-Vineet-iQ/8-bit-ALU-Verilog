module alu_8bit (
  input [7:0]a,
  input [7:0]b,
  input [3:0]alu_sel,
  output reg [7:0]alu_out,
  output reg carry,
  output reg zero,
  output reg negative
);
  
  reg [8:0]temp_sum_9bit;
  
  always @(*)
    begin 
      alu_out = 8'b0000_0000;
      carry = 1'b0;
      
      case(alu_sel)
        4'b0000:                               //ADDITION
          begin
            temp_sum_9bit={1'b0,a}+{1'b0,b};
            alu_out=temp_sum_9bit[7:0];
            carry=temp_sum_9bit[8];
          end
           4'b0001:                            //SUBTRACTION
          begin
            temp_sum_9bit={1'b0,a}-{1'b0,b};
            alu_out=temp_sum_9bit[7:0];
            carry=temp_sum_9bit[8];
          end 
        4'b0010: alu_out=a&b;                   //BITWISE AND
        4'b0011: alu_out=a|b;                   //BITWISE OR
        4'b0100: alu_out = a!=b;                //LOGICAL NOT 
        4'b0101: alu_out = a^b;                 //BITWISE XOR
        4'b0110: alu_out = a~^b;                //BITWISE XNOR
        4'b0111: alu_out = {a[0],a[7:1]};       //SHIFT RIGHT
        4'b1000: alu_out = {a[6:0],a[7]};       //SHIFT LEFT
        4'b1001: alu_out = a&&b; 				//LOGICAL AND
        4'b1010: alu_out = a||b; 				//LOGICAL OR
        4'b1011: alu_out = a==b; 				//EQUALITY
        4'b1100: alu_out = a>b; 				//GREATER THAN
        4'b1101: alu_out = a<b; 				//LESSER THAN
        4'b1110: alu_out = (~a+8'b1);       	//2's COMPLEMENT
        
        default alu_out = 8'b0000_0000;                   
      endcase
      
      zero = (alu_out == 8'b0000_0000);
      negative = alu_out[7];
      
    end
endmodule
