#include "rwmake.ch"   

User Function IPSBRA30() 

SetPrvt("CVLPG,CALIAS,CORDER,CREG,CNUM,CFORN")
SetPrvt("CORDSE2,CREGSE2,")

//ExecBlocK  para garvar valor do desconto no pagfor
//Data 06/06/07
//tecnico : ULISSES-MICROSIGA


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
      If se2->e2_saldo > 0
         cVlPg:= Se2->e2_Valor
      Endif
   Endif
   DbSkip()
Enddo

DbSelectArea("SE2")
DbSetOrder(cOrdSE2)
DbGoto(cRegSE2)


DbSelectArea(cAlias)
DbSetOrder(cOrder)
DbGoto(cReg)


cVlPg:= StrZero(Round(cVlPg * 100,2),15)

Return(cVlPg)   
