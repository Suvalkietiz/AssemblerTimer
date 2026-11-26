;PORTB b mirksi 5hz 50/50
list p=16F84A
#include <p16F84A.inc>
__CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC
    Var1 EQU 0Eh
    Num1 EQU 0Ch
    Num2 EQU 0Dh
    ORG 0x000
    
    clrf PORTA
    clrf PORTB
    bsf STATUS, 5
    
    movlw b'00000000'
    movwf TRISB
    movlw b'00011'
    movwf TRISA
    bcf STATUS, 5
    
    Start movlw b'00010001'
	movwf Num2
	movlw b'01100010'
	movwf Num1
	movf Num1,w
	movwf PORTB
	
	btfss PORTA,0
	call Subrout1
	
	btfss PORTA,1
	call Subrout2
	
	call Delay
	goto Start
	
    Subrout1
    movf Num2,w
    movwf PORTB
    return
    
    Subrout2
    movf Num2,w
    addwf Num1,w
    movwf PORTB
    return
    
    Delay
    Cycle decfsz Var1,1
    goto Cycle
    return
    END