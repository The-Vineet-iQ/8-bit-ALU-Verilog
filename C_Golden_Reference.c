#include <stdio.h>
#include <stdint.h>

int main(){
    uint8_t a;
    uint8_t b;
    int a_temp;
    int b_temp;
    uint8_t alu_out;
    uint16_t temp_sum;
    int carry = 0;
    int alu_sel;
    int negative = 0;
    int zero;

    printf("Enter the value of a : ");
    scanf("%d",&a_temp);

    printf("Enter the value of b : ");
    scanf("%d",&b_temp);

    printf("Enter the Case you want to evaluate : ");
    scanf("%d",&alu_sel);

    a=(uint8_t)a_temp;
    b=(uint8_t)b_temp;

    switch(alu_sel){
        case 0: //ADDITION
        temp_sum = (uint16_t)a + b;
        alu_out = temp_sum & 0xFF;
        carry = (temp_sum>>8) & 1;
        break;

        case 1: //SUBTRACTION
        temp_sum=(uint16_t)a-b;
        alu_out = temp_sum & 0xFF;
        carry = temp_sum>>8 & 1;
        break;

        case 2: //BITWISE AND
        alu_out = a & b;
        break;

        case 3: //BITWISE OR
        alu_out = a | b;
        break;

        case 4: //LOGICAL NOT
        alu_out = a!=b;
        break;

        case 5: //BITWISE XOR
        alu_out = a^b;
        break;
        
        case 6: //BITWISE XNOR
        alu_out = ~(a^b);
        break;

        case 7: //SHIFT RIGHT 
        alu_out = a>>1 | a<<7;
        break;

        case 8: //SHIFT LEFT
        alu_out = a<<1 | a>>7;
        break;

        case 9: //LOGICAL AND
        alu_out = a&&b;
        break;

        case 10: //LOGICAL OR
        alu_out = a||b;
        break;

        case 11: //EQUALITY
        alu_out = a==b;
        break;

        case 12: //GREATER THAN
        alu_out = a>b;
        break;

        case 13: //LESSER THAN
        alu_out = a<b;
        break;

        case 14: //2's COMPLEMENT
        alu_out = ~a + 1;
        break;
    }

    zero = (alu_out == 0);
    negative = (alu_out>>7) & 1;

    if(alu_sel==0 || alu_sel == 1){
        printf("alu_out = %d | Carry = %d | Zero = %d | Neg = %d",temp_sum, carry, zero, negative);
    }
    else{
    printf("alu_out = %d | Carry = %d | Zero = %d | Neg = %d\n",alu_out, carry, zero, negative);
    }

    return 0;
}











