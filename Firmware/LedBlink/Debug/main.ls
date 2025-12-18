   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.13.1 - 31 Jan 2024
   3                     ; Generator (Limited) V4.6.1 - 31 Jan 2024
2481                     ; 10 void myDelay()
2481                     ; 11 {
2483                     	switch	.text
2484  0000               _myDelay:
2486  0000 5204          	subw	sp,#4
2487       00000004      OFST:	set	4
2490                     ; 13        for(i=0;i<1000;i++)
2492  0002 5f            	clrw	x
2493  0003 1f01          	ldw	(OFST-3,sp),x
2495  0005               L3161:
2496                     ; 15             for(j=0;j<100;)
2498  0005 5f            	clrw	x
2499  0006 1f03          	ldw	(OFST-1,sp),x
2501  0008               L1261:
2502                     ; 17 						 j++;
2504  0008 1e03          	ldw	x,(OFST-1,sp)
2505  000a 1c0001        	addw	x,#1
2506  000d 1f03          	ldw	(OFST-1,sp),x
2508                     ; 15             for(j=0;j<100;)
2510  000f 9c            	rvf
2511  0010 1e03          	ldw	x,(OFST-1,sp)
2512  0012 a30064        	cpw	x,#100
2513  0015 2ff1          	jrslt	L1261
2514                     ; 13        for(i=0;i<1000;i++)
2516  0017 1e01          	ldw	x,(OFST-3,sp)
2517  0019 1c0001        	addw	x,#1
2518  001c 1f01          	ldw	(OFST-3,sp),x
2522  001e 9c            	rvf
2523  001f 1e01          	ldw	x,(OFST-3,sp)
2524  0021 a303e8        	cpw	x,#1000
2525  0024 2fdf          	jrslt	L3161
2526                     ; 20 }
2529  0026 5b04          	addw	sp,#4
2530  0028 81            	ret
2557                     ; 22 main()
2557                     ; 23 {
2558                     	switch	.text
2559  0029               _main:
2563                     ; 25     PB_DDR |=0x20;// PB.5 as Output
2565  0029 721a5007      	bset	_PB_DDR,#5
2566                     ; 26     PB_CR1 |=0x20;// PB.5 as Push Pull Type Output
2568  002d 721a5008      	bset	_PB_CR1,#5
2569  0031               L7361:
2570                     ; 29         PB_ODR |=1<<5;// PB.5 = 1
2572  0031 721a5005      	bset	_PB_ODR,#5
2573                     ; 30         myDelay();
2575  0035 adc9          	call	_myDelay
2577                     ; 31         PB_ODR &=~(1<<5);// PB.5 = 0
2579  0037 721b5005      	bres	_PB_ODR,#5
2580                     ; 32         myDelay();
2582  003b adc3          	call	_myDelay
2585  003d 20f2          	jra	L7361
2598                     	xdef	_main
2599                     	xdef	_myDelay
2618                     	end
