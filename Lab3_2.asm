list p=16F84A
#include <p16F84A.inc>
__CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC
    ORG 0x00
    clrf PORTA
    clrf PORTB
    bsf STATUS, 5
    movlw b'00000000'
    movwf TRISB
    movlw b'00000'
    movwf TRISA
    
    bcf STATUS, 5
    movlw b'11111'
    movwf PORTA
    
    Start movlw b'11111111'
    movwf PORTB
    movlw b'00000000'
    movwf PORTB
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    goto Start
    END
    