//{IX} ================================================================================
//{IX} 000006 = User Function MTSLDLOT()
//{IX} ================================================================================
#Include 'Protheus.ch'
          
//Descrição:O Ponto de Entrada MTSLDLOT permite consultar os dados do produto com saldo por lote ou saldo por endereço.
//Eventos: O ponto de entrada pode ser executado em dois momentos: Ao avaliar se o produto possui saldo por lote (SB8), ou saldo por endereçamento (SBF).
// MACHADO 05/05/21
User Function xMTSLDLOT()
   Local aArea  := GetArea()
   Local cProd  := PARAMIXB[01]
   Local cLocal := PARAMIXB[02]
   Local cLoteCtl := PARAMIXB[03]
   Local cNumLote := PARAMIXB[04]
   Local cLocaliz := PARAMIXB[05]
   Local cNumSeri := PARAMIXB[06]
   Local nSaldo   := PARAMIXB[07]
   Local lCons    := PARAMIXB[08]
   Local cCliente := IIF (Empty(SC6->C6_CLI) ,SC9->C9_CLIENTE,SC6->C6_CLI)
   Local cLoja    := IIF (Empty(SC6->C6_LOJA),SC9->C9_LOJA,SC6->C6_LOJA)
   Local cPedido  := IIF (Empty(SC6->C6_NUM) ,SC9->C9_PEDIDO,SC6->C6_NUM)
   Local c9NumSeq := SC9->C9_NUMSEQ
   Local c6lotectl:= sc6->c6_lotectl
   Local cAliTmp  := Alias()
   Local nDiasVld := 0
   Local lRet     := .T.
   local filsa1:=xfilial("SA1")
   local filcn9:=xfilial("CN9")
   local filsc5:=xfilial("SC5")
   local filsb8:=xfilial("SB8")
   local filsd2:=xfilial("SD2")
   //
   local carq
   local texto:=""
   local crlf:=chr(13)+chr(10)
   local i
   local pn
   local ln:=replicate("-",80)
   //
   if FWIsInCallStack('U_T5A')   // 01/11/19 - machado
      cCliente := SUA->UA_CLIENTE
      cLoja    := sua->ua_loja
   endif   
   //
   dbselectarea("SA1")
   DbSetOrder(1)
   dbSeek(filsa1 + cCliente + cLoja)
   nDiasVld :=  SA1->A1_MDIAVLT     
   
   dbSelectArea( "CN9" )
   dbSetOrder( 1 ) 

   dbSelectArea( "SC5" )
   dbSetOrder( 1 ) 
   If dbSeek( filsc5 + cPedido ) 
      if !empty(SC5->C5_MDCONTR ) 
         dbSelectArea( "CN9" )
         dbSetOrder( 1 ) 
         If dbSeek( filcn9 + SC5->C5_MDCONTR ) 
      //      nDiasVld := Iif( Val( CN9->CN9_MPZVAL ) > 0, Val( CN9->CN9_MPZVAL ), nDiasVld )
         Endif
      endif
   Endif
      
   if !empty(c9NumSeq)  
      // já foi separado e faturado
      // não altera para que possa consumir o SAIDA.   
   ELSE
      IF nDiasVld > 0
         dbselectarea("SB8")
         DbSetOrder(3)
         dbSeek(filsb8 + cProd + cLocal + cLoteCtl)    
         IF (SB8->B8_DTVALID - dDataBase) < nDiasVld .OR. ALLTRIM(cLocaliz) == "SAIDA"       
            lRet := .F.
         endif          
          
      ENDIF   
   endif
   RestArea(aArea)
Return lRet
//*********************************************

