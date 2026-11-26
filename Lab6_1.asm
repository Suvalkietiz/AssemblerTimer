;PORTB b mirksi 5hz 50/50
list p=16F84A
#include <p16F84A.inc>
__CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC
    Var1 EQU 0Eh
    ORG 0x000
    
    clrf PORTA
    clrf PORTB
    bsf STATUS, 5
    
    movlw b'00000000'
    movwf TRISB
    movlw b'00011'
    movwf TRISA
    bcf STATUS, 5
    
    Start movlw b'00001100'
	addlw b'11100001'
	movwf PORTB
	goto Start
    
    END