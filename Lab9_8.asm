LIST   p=16F84A
#INCLUDE <p16F84a.inc>
__CONFIG _XT_OSC & _WDT_OFF & _PWRTE_ON & _CP_OFF

 Kint0 EQU 0Ch
 Kint1 EQU 0Dh
 Kint2 EQU 0Eh
 Kint3 EQU 0Fh
 Kint4 EQU 10h
 Kint5 EQU 11h
 Kint6 EQU 12h
 
 E EQU 2
 RS EQU 3
 
 ORG 0x000
 clrf PORTA
 clrf PORTB
 clrf Kint1
 clrf Kint3
 clrf Kint5
 
 bsf STATUS, 5
 
 movlw b'00000000'
 movwf TRISB
 movlw b'00000'
 movwf TRISA
 bcf OPTION_REG,7
 bcf STATUS,5
 
 call Velin200ms
 movlw b'00110000'
 call Komanda
 
 call Velin5ms
 movlw b'00110000'
 call Komanda
 
 call Velin5ms
 movlw b'00110000'
 call Komanda
 
 ;8x2
 call Velin5ms
 movlw b'00111000'
 call Komanda
 
 ;isjungti
 call Velin5ms
 movlw b'00001000'
 call Komanda
 
 ;isvalyti
 call Velin5ms
 movlw b'00000001'
 call Komanda
 
 call Velin5ms
 movlw b'00000100'
 call Komanda
 
 ;ijungti ekrana, isjungti mikrsejima
 call Velin5ms
 movlw b'00001100'
 call Komanda
 
 ; end of initialization
 
 Start
 call Velin5ms
 movlw b'00000001'
 call Komanda
 
 call Velin5ms
 movlw b'10000000'
 call Komanda
 
 call Velin100mks
 movlw 'T'
 call Duomenys
 
 call Velin100mks
 movlw 'A'
 call Duomenys
 
 call Velin100mks
 movlw 'U'
 call Duomenys
 
 call Velin100mks
 movlw 'R'
 call Duomenys
 
 call Velin100mks
 movlw 'A'
 call Duomenys
 
 call Velin100mks
 movlw 'S'
 call Duomenys
 
 
 call Velin2
 

 call Velin5ms
 movlw b'00000001'
 call Komanda
 
 call Velin5ms
 movlw b'10000000'
 call Komanda
 
 
 call Velin100mks
 movlw 'M'
 call Duomenys
 
 call Velin100mks
 movlw 'Y'
 call Duomenys
 
 call Velin100mks
 movlw 'K'
 call Duomenys
 
 call Velin100mks
 movlw 'O'
 call Duomenys
 
 call Velin100mks
 movlw 'L'
 call Duomenys
 
 call Velin100mks
 movlw 'A'
 call Duomenys
 
 call Velin100mks
 movlw 'S'
 call Duomenys
 
 call Velin2
 
 goto Start
 
 
 Komanda
 bcf PORTA, RS
 movwf PORTB
 nop
 nop
 bsf PORTA,E
 nop
 nop
 nop
 bcf PORTA,E
 nop
 nop
 return
 
 Duomenys
 bsf PORTA,RS
 movwf PORTB
 nop
 nop
 bsf PORTA,E
 nop
 nop
 nop
 bcf PORTA,E
 nop
 nop
 return
 
 
 Velin100mks
 movlw d'33'
 movwf Kint0
 ciklas0
 decfsz Kint0,1
 goto ciklas0
 return
 
 Velin5ms
 movlw d'7'
 movwf Kint2
 ciklas2
 decfsz Kint1,1
 goto ciklas2
 decfsz Kint2,1
 goto ciklas2
 return
 
 Velin200ms
 ciklas3
 decfsz Kint1,1
 goto ciklas3
 decfsz Kint3,1
 goto ciklas3
 return
 
 Velin1
 movlw d'19'
 movwf Kint4
 ciklas4
 decfsz Kint1,1
 goto ciklas4
 decfsz Kint4,1
 goto ciklas4
 return
 
 
 Velin2
 movlw d'5'
 movwf Kint6
 ciklas5
 decfsz Kint1,1
 goto ciklas5
 decfsz Kint5,1
 goto ciklas5
 decfsz Kint6,1
 goto ciklas5
 return
 
END
 
 ; uzside hello
 ; uzgesta
 ; uzsidega world
 ; uzgesta
 ; uzside hello (repat)