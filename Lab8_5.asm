;PORTB b mirksi 5hz 50/50
list p=16F84A
#include <p16F84A.inc>
__CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC
 Wreg EQU 0Ch
 Stat EQU 0Dh
 Kint1 EQU 0Eh
 Kint2 EQU 0Fh
 Kint3 EQU 10h
 
 ORG 0x000

 goto Pagrindineprogr
 ;********** *Pertraukties programa laikui skai?iuoti********* 
 ORG 0x004
 
 movwf Wreg
 movf STATUS,0
 movwf Stat
 bcf INTCON,2
 
 decfsz Kint1,1
 goto Ten
 movlw d'16'
 movwf Kint1
 incf PORTB,1
 ;incf PORTB,1
;movlw d'5'
;subwf PORTB,W
;btfss STATUS,Z
;goto Ten
;clrf PORTB
 
 Ten movlw d'12'
 movwf TMR0
 movf Stat,0
 movwf STATUS
 movf Wreg,0
 retfie
 
 ;******************************************************* 
 Pagrindineprogr
 clrf PORTA
 clrf PORTB
 
 
 bsf STATUS,5
 movlw b'00000000'
 movwf TRISB
 movlw b'00000'
 movwf TRISA
 
 bcf STATUS,5
 movlw d'12'
 movwf TMR0
 movlw d'16'
 movwf Kint1
 clrf INTCON
 bsf STATUS,5
 movlw b'11000111'
 movwf OPTION_REG
 bcf STATUS,5
 bsf INTCON,T0IE ; T0IE
 bsf INTCON,GIE; GIE
 
 clrf Kint2
 clrf Kint3
 Start movlw b'01110'
 movwf PORTA
 Ciklas1 decfsz Kint2,1
 goto Ciklas1
 decfsz Kint3,1
 goto Ciklas1
 movlw b'00000'
 movwf PORTA
 Ciklas2 decfsz Kint2,1
 goto Ciklas2
 decfsz Kint3,1
 goto Ciklas2
 
 

 
    
END
    ;btfss status c
    
; 3 uzduotyje incf reik pakeisti y addwf nes tik jis padaro carry bit 1,
; tuo tarpu incf keicia tik zero bita.
; tada kai pakeisi incf y addwf galesi tikrinti kada carry bit (c) yra 1
; kai jis 1 tai reiskia kad portB visas dega. tada prie portA pridesi viena
; ir uzdegsi PORTA
    
    
    