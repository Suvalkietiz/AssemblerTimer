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
 laikas0 EQU 13h
 laikas1 EQU 14h
 laikas2 EQU 15h
 laikas3 EQU 16h
 laikas4 EQU 17h
 laikas5 EQU 1Ah
 
 busena EQU 18h
 Wreg  EQU 19h    ; Registras W registro turiniui i?saugoti
 Stat  EQU 20h    ; Registras STATUS registro turiniui i?saugoti
 
 E EQU 2
 RS EQU 3
 
 Klav EQU 1Bh
 
 ORG 0x000
 goto Main
 
 ;**********************************************************
 ORG 0x004
    movwf  Wreg          ; I?saugoti W registro turin?
    movf   STATUS, 0     ; Perkelti STATUS registro turin? ? W
    movwf  Stat          ; I?saugoti STATUS registro turin?

    ; Patikriname, ar ivyko RB0 pertrauktis
    btfss INTCON, INTF
    goto Atkurti
    
    bcf    INTCON, 2     ; I?valyti pertraukties po?ymio bit? T0IF (INTCON, 2)

    movlw d'1'
    xorwf busena, 1
    
    bcf INTCON, GIE   ; Neleisti visas pertrauktis
    
    Atkurti
    swapf Stat, W
    movwf STATUS
    swapf Wreg, F
    swapf Wreg, W
    retfie               ; Gr??ti i? pertraukties ? pagrindin? program?

 ;**********************************************************
 lentele
 addwf PCL, 1
 retlw '0'
 retlw '1'
 retlw '2'
 retlw '3'
 retlw '4'
 retlw '5'
 retlw '6'
 retlw '7'
 retlw '8'
 retlw '9'
 
 
 
 Main:
 clrf PORTA
 clrf PORTB
 clrf Kint1
 clrf Kint3
 clrf Kint5
 clrf laikas0
 clrf laikas1
 clrf laikas2
 clrf laikas3
 clrf laikas4
 clrf laikas5
 clrf busena ; new
 clrf   INTCON	   ; new
 bcf STATUS, Z
 
 bsf STATUS, 5
 

 movlw b'00000000'
 movwf TRISB
 movlw b'00011'
 movwf TRISA
 bcf OPTION_REG,7
 bcf STATUS,5
 
 ; start of initialization
 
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
 
 Start1
 call Velin5ms
 movlw b'00000001'
 call Komanda
 
 call Velin5ms
 movlw b'10000000'
 call Komanda
 
 
 call Velin100mks
 movlw '0'
 call Duomenys
 
 call Velin100mks
 movlw '0'
 call Duomenys
 
 call Velin100mks
 movlw ':'
 call Duomenys
 
 call Velin100mks
 movlw '0'
 call Duomenys
 
 call Velin100mks
 movlw '0'
 call Duomenys
 
 call Velin100mks
 movlw ':'
 call Duomenys
 
 call Velin100mks
 movlw '0'
 call Duomenys
 
 call Velin100mks
 movlw '0'
 call Duomenys
 
 
 call Velin100mks
 movlw ' '
 call Duomenys
 
 
 call Velin100mks
 movlw 'L'
 call Duomenys
 
 call Velin100mks
 movlw 'A'
 call Duomenys
 
 call Velin100mks
 movlw 'I'
 call Duomenys
 
 call Velin100mks
 movlw 'K'
 call Duomenys
 
 call Velin100mks
 movlw 'A'
 call Duomenys
 
 call Velin100mks
 movlw 'S'
 call Duomenys
 
 
 call Velin100mks
 movlw ' '
 call Duomenys
 
 
 call Velin2
 clrf laikas0 ; ????
 clrf laikas1 ; ????
 clrf laikas2 ; ????
 clrf laikas3
 clrf laikas4
 clrf laikas5
 
 Start
 call IncSecond
 call Velin2
 ;call Velin1
 goto Start
 
 goto $
 goto Start1
 
 IncSecond
 call Velin100mks
 movlw b'10000111'
 call Komanda
 call Velin100mks
 incf laikas0, 1
 movf laikas0, 0
 sublw d'10'
 btfsc STATUS, Z
 call skiltis7
 movf laikas0, 0
 call lentele
 call Duomenys
 call Velin100mks
 return
 
 IncMinute
 call Velin100mks
 movlw b'10000100'
 call Komanda
 call Velin100mks
 incf laikas2, 1
 movf laikas2, 0
 sublw d'10'
 btfsc STATUS, Z
 call skiltis5
 movf laikas2, 0
 call lentele
 call Duomenys
 call Velin100mks
 return
 
 
  IncHour
 call Velin100mks
 incf laikas4, 1
 movf laikas5, 0
 sublw d'2'
 btfss STATUS,Z
 goto IncHour_Tikr10
 movf laikas4,0
 sublw d'4'
 btfss STATUS,Z
 goto IncHour_Show
 clrf laikas4
 clrf laikas5
 goto IncHour_Draw
 IncHour_Tikr10
 movf laikas4, 0
 sublw d'10'
 btfss STATUS, Z
 goto IncHour_Show
 clrf laikas4
 incf laikas5, 1
 IncHour_Draw
 movlw b'10000000'
 call Komanda
 call Velin100mks
 movf laikas5,0
 call lentele
 call Duomenys
 call Velin100mks
 IncHour_Show
 movlw b'10000001'
 call Komanda
 call Velin100mks
 movf laikas4,0
 call lentele
 call Duomenys
 call Velin100mks
 return
 
 
 
 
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
 movlw d'1'
 movwf Kint4
 ciklas4
 btfss PORTA,0        ; RA1=1 (nepaspaustas) -> praleisti goto
 goto Ne1
 btfsc PORTA,1
 call Pauze
 Ne1
 decfsz Kint1,1
 goto ciklas4
 decfsz Kint4,1
 goto ciklas4
 return
 
 ReadKeys                  ; W = 0 none, 1 = M3, 2 = M2, 3 = M1
 movf PORTA,0
 andlw b'00000011'
 return

 WaitFree                  ; wait until all buttons are released
 call ReadKeys
 btfss STATUS,Z
 goto WaitFree
 call Velin5ms
 return

 Pauze
 call Velin5ms             ; debounce
 call ReadKeys
 sublw d'3'
 btfss STATUS,Z            ; RA0 and RA1 both still 1 (M1)?
 return                    ; no -> false alarm, keep counting
 call WaitFree             ; wait for M1 to be released

 Pauze2                    ; frozen: wait for a key
 call ReadKeys
 btfsc STATUS,Z
 goto Pauze2
 call Velin5ms             ; debounce
 call ReadKeys
 movwf Klav
 movf Klav,0
 btfsc STATUS,Z
 goto Pauze2               ; it was only noise
 sublw d'3'
 btfsc STATUS,Z
 goto Pauze4               ; M1 -> resume
 btfsc Klav,0
 goto Pauze3               ; RA0 only = M3 -> hours
 call IncMinute            ; RA1 only = M2 -> minutes
 goto Pauze5
 Pauze3
 call IncHour
 Pauze5
 call WaitFree
 goto Pauze2
 Pauze4
 call WaitFree             ; wait for M1 to be released
 return
 
 Velin2
 movlw d'3'
 movwf Kint6
 ciklas5
 btfss PORTA,0        ; RA1=1 (nepaspaustas) -> praleisti goto
 goto Ne2
 btfsc PORTA,1
 call Pauze
 Ne2
 decfsz Kint1,1
 goto ciklas5
 decfsz Kint5,1
 goto ciklas5
 decfsz Kint6,1
 goto ciklas5
 return

 

 
 skiltis7
 call Velin100mks
 movlw b'10000111'
 call Komanda
 call Velin100mks
 movlw '0'
 call Duomenys
 call Velin100mks
 clrf laikas0
 movlw b'10000110'
 call Komanda
 call Velin100mks
 incf laikas1, 1
 movf laikas1, 0
 sublw d'6'
 btfsc STATUS, Z
 call skiltis6
 
 movf laikas1, 0
 call lentele
 call Duomenys
 call Velin100mks
 return
 
 skiltis6
 movlw b'10000110'
 call Komanda
 call Velin100mks
 movlw '0'
 call Duomenys
 call Velin100mks
 clrf laikas1 
 movlw b'10000100'
 call Komanda
 call Velin100mks
 incf laikas2,1
 movf laikas2,0
 sublw d'10'
 btfsc STATUS,Z
 call skiltis5
 
 movf laikas2,0
 call lentele
 call Duomenys
 call Velin100mks
 movlw ':'
 call Duomenys
 call Velin100mks
 return
 
 
 skiltis5
 movlw b'10000100'
 call Komanda
 call Velin100mks
 movlw '0'
 call Duomenys
 call Velin100mks
 clrf laikas2
 movlw b'10000011'
 call Komanda
 call Velin100mks
 incf laikas3,1
 movf laikas3,0
 sublw d'6'
 btfsc STATUS,Z
 call skiltis4
 
 movf laikas3,0
 call lentele
 call Duomenys
 call Velin100mks
 return
 
 
 
 skiltis4
 movlw b'10000011'
 call Komanda
 call Velin100mks
 movlw '0'
 call Duomenys
 call Velin100mks
 clrf laikas3
 movlw b'10000001'
 call Komanda
 call Velin100mks
 incf laikas4,1
 movf laikas5,0
 sublw d'2'
 btfss STATUS,Z
 goto Tikr10
 movf laikas4,0
 sublw d'4'
 btfsc STATUS,Z
 goto Start1
 
 Tikr10
 movf laikas4,0
 sublw d'10'
 btfss STATUS,Z
 goto RodytiVal
 clrf laikas4
 incf laikas5,1
 movlw b'10000000'
 call Komanda
 call Velin100mks
 movf laikas5,0
 call lentele
 call Duomenys
 call Velin100mks
 movlw b'10000001'
 call Komanda
 call Velin100mks
 
 RodytiVal
 movf laikas4,0
 call lentele
 call Duomenys
 call Velin100mks
 movlw ':'
 call Duomenys
 call Velin100mks
 return
 
 

 
 
END
 
; baigiau ties 24
; reikia padaryti kad laikas skaiciuotusi iki pat galo, t.y. visos 8 skiltys
; taip pat reikia padaryti kad paspaudus m2 laikas sustoja (pertrauktis)
 
; 11 lab reikes prirasyti, kad paspaudes mygtuka as galiu judeti tarp
; valandu minuciu sekundziu
; mygtukas1 = padidinti vienetu;
; mygtukas2 = OK (laikas skaiciuojamas nuo nustatytu skaitmenu)
 
; 12 lab noriu sukurti python programa kuri redaguoja hex faila
; ir vietoj 00:00:00 yraso laika is OS. Taip pat prideda data
 
; 13 lab ykeliamas ir keiciamas ne tik laikas
; bet ir data

  
 ; kai pasiekia 2 tada tikrini kad nevirsutu 4
 ; kai pasiekia 24 tada nunulini
 
 
 ;12-03
 ;truksta kad mygtuku gali prideti minutes ir kitu mygtuku valandas
 