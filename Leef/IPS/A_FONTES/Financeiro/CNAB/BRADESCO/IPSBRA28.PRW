#include "rwmake.ch"    


//Valor a pagar no pagfor 
//Data 06/06/07
//Tecnico:ULISSES-MICROSIGA

User Function IPSBRA28()

SetPrvt("CVLPG,CALIAS,CORDER,CREG,CNUM,CFORN")
SetPrvt("CORDSE2,CREGSE2,")

cVlPg  := 0
cAlias := Alias()               
cOrder := IndexOrd()          
cReg   := RecNo()              

cNum   := SE2->E2_Prefixo + SE2->E2_Num  + SE2->E2_Parcela
cForn  := SE2->E2_Fornece + SE2->E2_Loja


DbSelectArea("SE2")
cordSe2  := indexord()
cRegSe2  := Recno()
DbSetOrder(1)
DbSeek(xFilial("SE2") + cNum + "AB-" )
Do While !Eof() .And. Se2->e2_Prefixo + Se2->e2_Num + Se2->e2_Parcela  == cNum 
  If Se2->e2_Fornece + Se2->e2_Loja == cForn .And. Se2->e2_Tipo == "AB-"
     IF SE2->E2_SALDO >0
        cVlPg:= Se2->e2_Valor
     Endif
   Endif
   DbSkip()
Enddo

DbSelectArea(cAlias)
DbSetOrder(cOrder)
DbGoto(cReg)

DbSelectArea("SE2")
DbSetOrder(cOrdse2)
DbGoto(cRegSE2)


cVlPg:=SE2->E2_Saldo - cVlPg
cVlPg:= StrZero(Round(cVlPg * 100,2),15)




Return(cVlPg) 


		
		
						
