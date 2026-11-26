;PORTB b mirksi 5hz 50/50
list p=16F84A
#include <p16F84A.inc>
__CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC
    Var1 EQU 0Dh
    Var2 EQU 0Eh
    ORG 0x000
    
    clrf PORTA
    clrf PORTB
    bsf STATUS, 5
    
    movlw b'00000000'
    movwf TRISB
    bcf STATUS, 5
    
    Start movlw b'10000000'
    movwf PORTB
    
    call Delay
    rrf PORTB,1
    call Delay
    rrf PORTB,1
    call Delay
    rrf PORTB,1
    call Delay
    rrf PORTB,1
    call Delay
    rrf PORTB,1
    call Delay
    rrf PORTB,1
    call Delay
    rrf PORTB,1
    call Delay
    rrf PORTB,1
    
    
    
    call Delay
    goto Start
    
    Delay
    Cycle nop
    nop
    nop
    nop
    decfsz Var1, 1
    goto Cycle
    
    nop
    nop
    nop
    nop
    decfsz Var2, 1
    goto Cycle
    return
    
    END