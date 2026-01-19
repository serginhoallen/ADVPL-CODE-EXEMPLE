#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#include "TOTVS.ch"
//*******************************************
user function CrgMaFis(cB1Cod, cA1Cod, cA1Loja)  // carrega MATXFIS
   //-------------------------------------
   // Deve ser chamada antes de todas as funcoes que utilizarem o MATXFIS
   // Retorna o numero do Item no MATXFIS
   //-------------------------------------
   local cFilSB1:= xfilial("SB1")
   local cFilSB2:= xfilial("SB2")
   local cFilSA1:= xfilial("SA1")
   local aArea  := getarea()
   local nx     := 0
   local nUItem := 0
   local cTES   := ""
   if cB1Cod<>sb1->b1_cod
      dbselectarea("SB1")
      dbsetorder(1)
      dbseek(cFilSB1+cB1Cod)
   ENDIF
   if cA1Cod<>sa1->a1_cod .and. cA1Loja<>sa1->a1_loja 
      dbselectarea("SA1")
      dbsetorder(1)
      dbseek(cFilSA1+cA1Cod+cA1Loja)
   endif   
   if cB1Cod<>sb2->b2_cod
      dbselectarea("SB2")
      dbsetorder(1)
      dbseek(cFilSB2+cB1Cod)
   endif
   If MaFisFound("NF") 
      if MaFisRet(,"NF_CLIFOR")<>cA1Cod .or. MaFisRet(,"NF_LOJA")<>cA1Loja
         MaFisEnd()
         MaFisIni(cA1Cod,cA1Loja,"C","N",SA1->A1_PESSOA,MaFisRelImp("MT100", {"SF2", "SD2"}),,,,"PDVCALC",,,,SA1->A1_GRPTRIB,,,,,,,,,)
      endif
   endif   
   // verifica se o item ja esta no matxfis, e qual seu numero.
   If MaFisFound("IT",1) 
      nx    :=1
      nUItem:=0
      do while .t. 
         if !MaFisFound("IT",nx)
            nx:=0
            exit
         endif   
         nUItem:=nUItem+1 // ult item valido no matxfis
         if MaFisRet(nx,"IT_PRODUTO")==cB1Cod
            exit
         endif
         nx:=nx+1
         if nx>100
            nx:=0
            exit
         endif   
      enddo   
   endif
   if nx==0
      // inclui o produto no matxfis
      cTES:= MaTesInt( 2, "01", cA1Cod, cA1Loja, "C", cB1Cod )
      nUItem:=nUItem+1  // incrementa o item
      aLoad:={cB1Cod, cTES, 0, 1, "", "", sb1->(recno()), sf4->(recno()), 0, "", ""}
      MaFisIniLoad(nUItem, aLoad)
      MaFisEndLoad(nUItem, 2)
   endif 
   restarea(aArea)  
return nUITem
//*******************************************
user function PdvCalc(cB1Cod, cA1Cod, cA1Loja, nUItem)
   //-------------------------------------
   // a chamada deve ser : 
   // nUItem :=u_CrgMaFis(cB1Cod, cA1Cod, cA1Loja)
   // aPrecos:=u_PdvCalc(cB1Cod, cA1Cod, cA1Loja, nUItem)
   //-------------------------------------
   local aLucro := {-2,0,2,4,5}
   local aPrecos:= { 0,0,0,0,0}
   local nD03 := 0 
   local nD10 := 0 
   local nD12 := 0 
   local nD14 := 0
   local nD16 := 0 
   local nD18 := 0
   local nD19 := 0
   local nD21 := 0
   local nD23 := 0
   local nD25 := 0 
   local nD26 := 0 
   local nD27 := 0 
   local cFilSB1:= xfilial("SB1")
   local cFilSB2:= xfilial("SB2")
   local cFilSA1:= xfilial("SA1")
   local aArea  := getarea()
   local nx     := 0
   default nUItem:= 1
   //
   if cB1Cod<>sb1->b1_cod
      dbselectarea("SB1")
      dbsetorder(1)
      dbseek(cFilSB1+cB1Cod)
   ENDIF
   if cA1Cod<>sa1->a1_cod .and. cA1Loja<>sa1->a1_loja 
      dbselectarea("SA1")
      dbsetorder(1)
      dbseek(cFilSA1+cA1Cod+cA1Loja)
   endif   
   if cB1Cod<>sb2->b2_cod
      dbselectarea("SB2")
      dbsetorder(1)
      dbseek(cFilSB2+cB1Cod)
   endif
   //
   nD03:=sb2->b2_cm1
   nD12:=u_fb902est(1, nUItem)
   nD14:=GetMV("FS_CSLLPRO")
   nD18:=GetMV("FS_IRPROJE")
   nD19:=MaFisRet(nUItem ,"IT_ALIQCF2" )
   nD21:=MaFisRet(nUItem ,"IT_ALIQPS2" )
   nD23:=sb1->b1_mpcusop
   for nx:=1 to len(aLucro)
      nD16:=aLucro[nx]
      nD10:=nD12+nD14+nD16+nD18+nD19+nD21+nD23
      nD26:=1-(nD10/100)
      nD32:=nD03*(1+(sb1->b1_fator/100))
      nD25:=nD32
      nD27:=nD25/nD26
      aPrecos[nx]:=nD27
   next
   MaFisEnd()
   restarea(aArea)
return aPrecos
//*******************************************
user function valst(nUItem, nC6Valor, nC6QtdVen, nC6PrcVen)  // calcula substituição tributária pro item
   //-------------------------------------
   // a chamada deve ser : 
   // nUItem:=u_CrgMaFis(cB1Cod, cA1Cod, cA1Loja)
   // nRet  :=u_ValSt(nUItem, nC6Valor, nC6QtdVen, nC6PrcVen)
   //-------------------------------------
   local nRet :=0
   If nUItem>0
      MaFisLoad("IT_VALMERC", nbTotal   , nUItem)
      MaFisLoad("IT_QUANT"  , nBQuantid , nUItem)
      MaFisLoad("IT_PRCUNI" , nBPrUniven, nUItem)
      MaFisEndLoad(nUItem, 2)   
      nRet:=     MAFISRET(1,'IT_VALSOL')
      nRet:=nRet+MAFISRET(1,'IT_VALIV3')
   endif   
return nRet
//*******************************************
