/* MAIN.C file
 * 
 * Copyright (c) 2002-2005 STMicroelectronics
 */


#include <STM8S103F3P.h>

void myDelay(void);
void myDelay()
{
       int i,j;
       for(i=0;i<1000;i++)
       {
            for(j=0;j<100;)
					{
						 j++;
					}
        }
}

main()
{

    PB_DDR |=0x20;// PB.5 as Output
    PB_CR1 |=0x20;// PB.5 as Push Pull Type Output
    while(1)
    {
        PB_ODR |=1<<5;// PB.5 = 1
        myDelay();
        PB_ODR &=~(1<<5);// PB.5 = 0
        myDelay();
    }
    
}