//{IX} ================================================================================
//{IX} 000012 = user function CgMaFisI(cB1Cod, cA1Cod, cA1Loja, nQuant, nVlrUni, cTES)  // carrega MATXFIS UM item
//{IX} 000076 = User function FisItem(cB1Cod)   // verifica se o item ja esta no matxfis, e qual seu numero.
//{IX} 000100 = user function PdvCalc(cB1Cod, cA1Cod, cA1Loja, nUItem)
//{IX} 000160 = user function valst(nUItem, nC6Valor, nC6QtdVen, nC6PrcVen)  // calcula substituicao tributaria pro item
//{IX} 000176 = static function SincTabs(cB1Cod, cA1Cod, cA1Loja)  // verifica se tabelas estao posicionadas
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#include "TOTVS.ch"
#include "TOPCONN.CH"
//*******************************************
user function CgMaFisI(cB1Cod, cA1Cod, cA1Loja, nQuant, nVlrUni, cTES)  // carrega MATXFIS UM item
   //-------------------------------------
   // Deve ser chamada antes de todas as funcoes que utilizarem o MATXFIS
   // Retorna o numero do Item no MATXFIS
   // Leef - Machado - 10/05/2023
   //-------------------------------------
   local aArea   := getarea()
   local nUItem  := 0
   local aItemFis:= {}
   Local aImps   := MaFisRelImp("MATA461", {"SF2", "SD2"})
   local nVez    := 1
   local cMsg    := ""
   local lOk     :=.f.
   default aProds:= {}
   default cTES  := ""
   //
   if empty(cB1Cod)
      return 0
   endif
   lOk:=SincTabs(cB1Cod, cA1Cod, cA1Loja)
   if !lOK
      restarea(aArea)
      return 0
   endif
   If !MaFisFound("NF")
      MaFisIni(cA1Cod,cA1Loja,"C","N",SA1->A1_TIPO,aImps,,,,"MATA410",,,,SA1->A1_GRPTRIB,,,,,,,,,)
      //u_lfconout("INICIOU MAFISINI para "+cA1Cod+"/"+ca1Loja+" =?  A1_COD= "+sa1->a1_cod)
   else
      if MaFisRet(,"NF_CODCLIFOR")<>cA1Cod .or. MaFisRet(,"NF_LOJA")<>cA1Loja
         MaFisEnd()
         MaFisIni(cA1Cod,cA1Loja,"C","N",SA1->A1_TIPO,aImps,,,,"MATA410",,,,SA1->A1_GRPTRIB,,,,,,,,,)
         //u_lfconout("INICIOU MAFISINI para "+cA1Cod+"/"+ca1Loja+" =?  A1_COD= "+sa1->a1_cod)
      endif
   endif
   //u_lfconout("PRODUTO "+cB1Cod+"   CLIENTE "+cA1Cod+"  LOJA "+cA1Loja)
   for nVez:=1 to 3
      aItemFis:=u_FisItem(cB1Cod)  // verifica se o item ja esta no matxfis, e qual seu numero.
      if aItemFis[1]==0
         // inclui o produto no matxfis
         //u_lfconout("TES RECEBIDA  "+cTES)
         if empty(cTES)
            cTES:= MaTesInt( 2, "01", cA1Cod, cA1Loja, "C", cB1Cod )
            //u_lfconout("TES VIA MATESINT "+CTES)
         endif
         dbselectarea("SF4")
         dbsetorder(1)
         DBSEEK( xFilial("SF4")+cTes)
         nUItem:=aItemFis[2]+1  // incrementa o item
         //-----------------------------
         MaFisAdd( SB1->B1_COD,;   // 01-Codigo do Produto ( Obrigatorio )
         cTes,;                    // 02-Codigo do TES ( Opcional )
         10,;                      // 03-Quantidade ( Obrigatorio )
         100,;                     // 04-Preco Unitario ( Obrigatorio )
         0,;                       // 05-Valor do Desconto ( Opcional )
         "",;                      // 06-Numero da NF Original ( Devolucao/Benef )
         "",;                      // 07-Serie da NF Original ( Devolucao/Benef )
         0,;                       // 08-RecNo da NF Original no arq SD1/SD2
         0,;                       // 09-Valor do Frete do Item ( Opcional )
         0,;                       // 10-Valor da Despesa do item ( Opcional )
         0,;                       // 11-Valor do Seguro do item ( Opcional )
         0,;                       // 12-Valor do Frete Autonomo ( Opcional )
         1000,;                    // 13-Valor da Mercadoria ( Obrigatorio )
         0)
      else
         nUItem:=aItemFis[2]
      endif
      if MaFisRet(nUItem ,"IT_PRODUTO")==cB1Cod
         exit
      endif
   next
   restarea(aArea)
   if MaFisRet(nUItem ,"IT_PRODUTO")<>cB1Cod .or. MaFisRet(,"NF_CODCLIFOR")<>cA1Cod .or. MaFisRet(,"NF_LOJA")<>cA1Loja
      if !isblind() .and. FWIsInCallStack( "U_FB904TMK" )
         cMsg:="Provavel erro de calculo. Revise Valor e Margem"+CRLF
         cMsg+=" IT_PRODUTO   = "+MaFisRet(nUItem ,"IT_PRODUTO")+CRLF
         cMsg+=" NF_CODCLIFOR = "+MaFisRet(nUItem ,"NF_CODCLIFOR")+CRLF
         cMsg+=" NF_LOJA      = "+MaFisRet(nUItem ,"NF_LOJA")+CRLF
         cMsg+=" NF_UFDEST    = "+MaFisRet(nUItem ,"NF_UFDEST")+CRLF
         cMsg+=" IT_TES       = "+MaFisRet(nUItem ,"IT_TES")+CRLF
         cMsg+=" cB1Cod       = "+cB1Cod
         Alert(cMsg)
      endif
      u_lfconout(cMsg)
   endif
return nUITem
//*******************************************
User function FisItem(cB1Cod)   // verifica se o item ja esta no matxfis, e qual seu numero.
   local nI   :=0
   local lTem :=.f.
   local nUItem:=0
   local xITPRODUTO
   for nI:=1 to 1000
      if !MaFisFound("IT",nI)
         exit
      endif
      xITPRODUTO:=MaFisRet(nI,"IT_PRODUTO")
      if empty(xITPRODUTO)  // se ano existir, retorna NIL
         exit
      endif
      nUItem:=nI
      if xITPRODUTO==cB1Cod
         lTem:=.t.
         exit
      endif
   next
   if MaFisFound("IT",1001)
      IF !isblind()
         alert("MATXFIS Com mais de MIL Itens")
      endif   
   endif
   if !lTem
      nI:=0
   endif
   //  0,n = incluir, ult numero é n
   // >0,n = ja tem , na posicao n
return {nI,nUItem} //
//*******************************************
user function PdvCalc(cB1Cod, cA1Cod, cA1Loja, nUItem)
   //-------------------------------------
   // a chamada deve ser :
   // nUItem :=u_CrgMaFis(cB1Cod, cA1Cod, cA1Loja)
   // aPrecos:=u_PdvCalc(cB1Cod, cA1Cod, cA1Loja, nUItem)
   //-------------------------------------
   local aLucro     := {-2,0,2,4,5}
   local aPrecos    := { 0,0,0,0,0}
   local nTMatPri   := 0
   local nPerTotSai := 0
   local nICMSai    := 0
   local nPerCSLL   := 0
   local nPerLuc    := 0
   local nPerIR     := 0
   local nPerCOf    := 0
   local nPerPis    := 0
   local nCusOp     := 0
   local nFrm01     := 0
   local nFrm02     := 0
   local nPrcVenda  := 0
   local aArea      := getarea()
   local nx         := 0
   default nUItem   := 1
   //
   //u_lfconout("PRODUTO CB1COD "+cB1Cod)
   SincTabs(cB1Cod, cA1Cod, cA1Loja)
   //
   nTMatPri:= If(SB1->B1_MFPRECO == "2",sb1->b1_CUSTD,sb1->b1_uprc)
   //-----------------------------------
   //ch 67559 - Machado/Renata - 05/09/23
   nTMatPri:=u_ch67559(nTMatPri, sb1->b1_grtrib, SB1->b1_cod, sa1->A1_GRPTRIB) 
   //-----------------------------------
   nICMSai := u_fb902est(1, nUItem)
   nPerCSLL:= GetMV("FS_CSLLPRO")
   nPerIR  := GetMV("FS_IRPROJE")
   nPerCOf := MaFisRet(nUItem ,"IT_ALIQCF2" )
   nPerPis := MaFisRet(nUItem ,"IT_ALIQPS2" )
   nCusOp  := U_FB901EST()    /// sb1->b1_mpcusop
   t11memcalc:={}
   aadd(t11memcalc," PRODUTO     SB1        ="+SB1->B1_COD)
   aadd(t11memcalc," TOTAL DE MATERIA PRIMA.="+str(nTMatPri, 12,4))
   aadd(t11memcalc,"        *       B1_UPRC ="+str(sb1->b1_uprc, 12,4))
   aadd(t11memcalc,"                B2_CM1  ="+str(sb2->b2_cm1 , 12,4))
   aadd(t11memcalc," % ICMS SAIDA  902EST   ="+str(nICMSai, 12,4))
   aadd(t11memcalc," % CSLL.... FS_CSLLPRO  ="+str(nPerCSLL, 12,4))
   aadd(t11memcalc," % IR.....  FS_IRPROJE  ="+str(nPerIR, 12,4))
   aadd(t11memcalc," % COFINS SAIDA ALIQCF2 ="+str(nPerCOf, 12,4))
   aadd(t11memcalc," % PIS SAIDA    ALIQPS2 ="+str(nPerPis, 12,4))
   aadd(t11memcalc," Custo Operacion  901EST="+str(nCusOp, 12,4))
   aadd(t11memcalc," B1_FATOR               ="+str(sb1->b1_fator, 12,4))
   aadd(t11memcalc,"-------------")
   for nx:=1 to len(aLucro)
      nPerLuc    := aLucro[nx]
      nPerTotSai := nICMSai+nPerCSLL+nPerLuc+nPerIR+nPerCOf+nPerPis+nCusOp
      nFrm02     := 1-(nPerTotSai/100)
      nVUnitBase := nTMatPri*(1+(sb1->b1_fator/100))
      nFrm01     := nVUnitBase
      nPrcVenda  := nFrm01/nFrm02
      aPrecos[nx]:= nPrcVenda
      aadd(t11memcalc," % LUCRO PADRAO ="+str(nPerLuc, 12,4))
      aadd(t11memcalc," @PRECO DE VENDA="+str(nPrcVenda, 12,4))
      aadd(t11memcalc,"-------------")
   next
   //u_lfconout(replicate("-",80))
   //u_lfconout("CALCFAIXAS")
   //varinfo("calcfaixas", t11memcalc,,.F.)
   //u_lfconout(replicate("-",80))
   restarea(aArea)
return aPrecos
//*******************************************
user function valst(nUItem, nC6Valor, nC6QtdVen, nC6PrcVen)  // calcula substituicao tributaria pro item
   //-------------------------------------
   // a chamada deve ser :
   // nUItem:=u_CrgMaFis(cB1Cod, cA1Cod, cA1Loja)
   // nRet  :=u_ValSt(nUItem, nC6Valor, nC6QtdVen, nC6PrcVen)
   //-------------------------------------
   local nRet :=0
   If nUItem>0
      MaFisAlt("IT_VALMERC", round(nbTotal,2) , nUItem)
      MaFisAlt("IT_QUANT"  , nBQuantid , nUItem)
      MaFisAlt("IT_PRCUNI" , nBPrUniven, nUItem)
      nRet:=     MAFISRET(nUItem,'IT_VALSOL')
      nRet:=nRet+MAFISRET(nUItem,'IT_VALIV3')
   endif
return nRet
//*******************************************
static function SincTabs(cB1Cod, cA1Cod, cA1Loja)  // verifica se tabelas estao posicionadas
   local cFilSB1:= xfilial("SB1")
   local cFilSB2:= xfilial("SB2")
   local cFilSA1:= xfilial("SA1")
   local nErro  := 0
   if cB1Cod<>sb1->b1_cod
      dbselectarea("SB1")
      dbsetorder(1)
      if !dbseek(cFilSB1+cB1Cod)
         nErro++
      endif   
   ENDIF
   if cA1Cod<>sa1->a1_cod .and. cA1Loja<>sa1->a1_loja
      dbselectarea("SA1")
      dbsetorder(1)
      if !dbseek(cFilSA1+cA1Cod+cA1Loja)
         nErro++
      endif   
   endif
   if cB1Cod<>sb2->b2_cod
      dbselectarea("SB2")
      dbsetorder(1)
      if !dbseek(cFilSB2+cB1Cod)
         nErro++
      endif
   endif
RETURN (nErro==0)
//*******************************************
user function ch67559(nValBase, cGrTrib, cD1Cod, cA1GrTrib)  // aplica coeficiente para repor PIS e COFINS na base de calculo
   //-----------------------------------
   //ch 67559 - Machado/Renata - 05/09/23 
   // EMAIL DO DIA 12/09/23
   local nNovoVal:= nValBase
   //if RetCodUsr()$'000357/000427'  // rtrindade/pm
      if alltrim(cGrTrib)$"045,053,054,056,081,082,092" .and. alltrim(cA1GrTrib)$"001,002,003"
         nNovoVal:=nNovoVal/0.9075
      endif
   //endif 
   //-----------------------------------
return nNovoVal
//*******************************************
