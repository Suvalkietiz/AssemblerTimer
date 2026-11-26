;PORTB b mirksi 5hz 50/50
list p=16F84A
#include <p16F84A.inc>
__CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC
    
    Var1 EQU 0Ch
    Var2 EQU 0Dh
    Var3 EQU 0Eh
    Var4 EQU 0Fh
    Var5 EQU 10h
 
    ORG 0x000
    
    clrf PORTA
    clrf PORTB
    
    bsf STATUS, 5
    movlw b'00000000'
    movwf TRISB
    movlw b'00001'
    movwf TRISA
    bcf STATUS, 5
    
    
    movlw d'6'
    movwf PORTB
    Start call Timeunit
	decf PORTB,1
	btfss STATUS, 2
	goto Start
    
    Timeunit
	movlw d'5'
	movwf Var3
	Cycle1 decfsz Var1,1
	goto Cycle1
	decfsz Var2,1
	goto Cycle1
	;btfsc PORTA,0
	;call Stop
	decfsz Var3,1
	goto Cycle1
	;btfsc PORTA,0
	;call Stop
	;btfsc PORTA,0
	;call Stop
	return
	
    Stop
	Start1 movlw b'01110'
	movwf PORTA
	Cycle2 decfsz Var4,1
	goto Cycle2
	decfsz Var5,1
	goto Cycle2
	movlw b'00000'
	movwf PORTA
	Cycle3 decfsz Var4,1
	goto Cycle3
	decfsz Var5,1
	goto Cycle3
	goto Start1
	return
    
    END