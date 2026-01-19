#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FEM502    º Autor ³ Adair de Souza     º Data ³  06/04/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ CALCULO DO DIGITO DO NOSSO NUMERO BANCO DO BRASIL          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FEM502

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cCodEmp := space(6)
cFaixa	:= space(6)
nDV		:= 0
cDV		:= space(1)
nSoma	:= 0
nResto  := 0
cNumBco	:= space(11)
cCampo  := 0 
nDig01  := 0
nDig03  := 0
nDig04  := 0
nDig05  := 0
nDig06  := 0
nDig07  := 0
nDig08  := 0
nDig09  := 0
nDig10  := 0
nDig11  := 0
nDig12  := 0

cNumBco := Alltrim(SEE->EE_CODEMP)+Alltrim(SEE->EE_FAXATU)

nfaxatu := 0
nfaxatu := val(see->ee_faxatu)

nfaxatu := nfaxatu + 1

reclock('SEE',.f.)
  see->ee_faxatu := strzero(nfaxatu,5)
msunlock()

nDig01 := val(Substr(cNumBco,11,1)) 
nDig02 := val(Substr(cNumBco,10,1))
nDig03 := val(Substr(cNumBco,09,1))
nDig04 := val(Substr(cNumBco,08,1))
nDig05 := val(Substr(cNumBco,07,1))
nDig06 := val(Substr(cNumBco,06,1))
nDig07 := val(Substr(cNumBco,05,1))
nDig08 := val(Substr(cNumBco,04,1))
nDig09 := val(Substr(cNumBco,03,1))
nDig10 := val(Substr(cNumBco,02,1))
nDig11 := val(Substr(cNumBco,01,1))

nSoma := (nDig01*2) + (nDig02*3) + (nDig03*4);
       + (nDig04*5) + (nDig05*6) + (nDig06*7);
       + (nDig07*8) + (nDig08*9) + (nDig09*2);
       + (nDig10*3) + (nDig11*4)

nSoma 	:= nSoma * 10
nResto  := Int(nSoma / 11)
nDV  	:= nSoma - (nResto * 11)

If nDV == 10
	cDV := "X"
Else
	cDV := Alltrim(STR(nDV))
EndIf
cCampo := Alltrim(cNumBco)+Alltrim(cDv)

reclock("SE1",.F.)
  se1->e1_numbco := cCampo
msunlock("SE1")

Return(cCampo)