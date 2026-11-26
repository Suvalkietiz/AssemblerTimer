;PORTB b mirksi 5hz 50/50
list p=16F84A
#include <p16F84A.inc>
__CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC
 Kint1 EQU 0Ch
 ORG 0x000
 clrf PORTA
 clrf PORTB
 
 bsf STATUS,5
 movlw b'00000000'
 movwf TRISB
 movlw b'00000'
 movwf TRISA
 movlw b'00000111'
 movwf OPTION_REG
 bcf STATUS,5
 
 movlw d'16'
 movwf Kint1
 Start1 movlw d'11'
    movwf TMR0
    Start2 btfss INTCON,2
    goto Start2
    
    bcf INTCON,2
    decfsz Kint1,1
    goto Start1
    
    incf PORTB
    movlw d'16'
    movwf Kint1
    goto Start1
    
    END