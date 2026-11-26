list p=16F84A
#include <p16F84A.inc>
__CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC
       Var1 EQU 0Ch
       Var2 EQU 0Dh
       ORG 0x000
       clrf PORTA
       clrf PORTB
       bsf STATUS, 5
       movlw b'00000000'
       movwf TRISB
       movlw b'00000'
       movwf TRISA
       bcf STATUS, 5
Start  movlw b'11111111'
       movwf PORTB
Cycle1 decfsz Var1, 1
       goto Cycle1
       decfsz Var2, 1
       goto Cycle1
       movlw b'00000000'
       movwf PORTB
Cycle2 decfsz Var1, 1
       goto Cycle2
       decfsz Var2,1
       goto Cycle2
       goto Start
       END 
 
