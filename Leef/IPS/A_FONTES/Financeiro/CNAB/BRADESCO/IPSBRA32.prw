#include "rwmake.ch"   

User Function IPSBRA32() 
//ExecBlocK  para garvar Data do desconto no pagfor
//Data 07/06/07
//Tecnico : ULISSES-MICROSIGA

SetPrvt("CVLPG,CALIAS,CORDER,CREG,CNUM,CFORN,cDtDes")
SetPrvt("CORDSE2,CREGSE2,cPortado")

cVlPg  := 0
cDtDes := Space(8)
cAlias := Alias()               
cOrder := IndexOrd()          
cReg   := RecNo()              
cPortado:= Sea->ea_portado
cNum   := SE2->E2_Prefixo + SE2->E2_Num  + SE2->E2_Parcela
cForn  := SE2->E2_Fornece + SE2->E2_Loja


DbSelectArea("SE2")
cordSe2  := indexord()
cRegSe2  := Recno()

DbSetOrder(1)
DbSeek(xFilial("SE2") + cNum + "AB-" )
Do While !Eof() .And. Se2->e2_Prefixo + Se2->e2_Num + Se2->e2_Parcela  == cNum 
         
   If Se2->e2_Fornece + Se2->e2_Loja == cForn .And. Se2->e2_Tipo == "AB-"
      cVlPg:= Se2->e2_Valor
   Endif
   DbSkip()
Enddo

DbSelectArea("SE2")
DbSetOrder(cOrdSE2)
DbGoto(cRegSE2)


DbSelectArea(cAlias)
DbSetOrder(cOrder)
DbGoto(cReg)

If cVlPg > 0
   If cPortado $ "041" 
      cDtDes:= SUBSTR(DTOS(SE2->E2_VENCREA),7,2)+SUBSTR(DTOS(SE2->E2_VENCREA),5,2) +SUBSTR(DTOS(SE2->E2_VENCREA),1,4)                                                                                                                                                         
   Else
    cDtDes:=Dtos(Se2->E2_VENCREA)                                       
   Endif
Else
    cDtDes := Replicate("0",8)
Endif

Return(cDtDes)   
