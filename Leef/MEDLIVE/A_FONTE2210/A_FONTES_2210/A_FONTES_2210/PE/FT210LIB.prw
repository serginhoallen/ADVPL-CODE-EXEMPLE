#Include 'Protheus.ch'
//±±³Funcao    ³ FT210LIB  ³ Autor ³ Diógnes Barazzutti   ³ Data ³ Ago/2019 ³±±
//±±³Descricao ³ Este ponto de entrada é executado após a liberação do      ³±±
//±±³          ³ pedido de venda bloqueado por regra de negócio.            ³±±
//±±³          ³ Somente o pedido de venda esta posicionado no momento da   ³±±
//±±³          ³ execução do ponto de entrada e na mesma transação da       ³±±
//±±³          ³ operação do sistema                                        ³±±
//±±³Sintaxe   ³ U_FT210LIB()                                                ³±±
//±±³Parametros³ Apenas está posicionado na SC5                             ³±±
//±±³Retorno   ³ Nill                                                       ³±±
//±±³ Uso      ³ Específico para a MEDLIVE, motivo: devido ao stres de      ³±±
//±±³          ³ pedidos ao mesmo tempo. Necessita preparar o doc de saida  ³±±
//±±³          ³ logo apos a liberacao, pois os itens ficam liberados para  ³±±
//±±³          ³ a entrada de um novo pedido                                ³±±

/*/{Protheus.doc} FT210LIB
Este ponto de entrada é executado após a liberação do pedido de venda bloqueado por regra de negócio. 
Somente o pedido de venda esta posicionado no momento da execução do ponto de entrada e na mesma transação da operação do sistema.
@since 16/12/2016
@version 1.0
/*/
User Function FT210LIB() 
   Local aArea    	:= GetArea()

   if SuperGetMV("MV_SPARK",.F.)
      DBSelectArea("SC9")
      DBSetOrder(1)
      IF DBSeek( xFilial("SC9") + SC5->C5_NUM )
         U_PE_mta440c9() // integração SPARK
      Endif
      
      DBSelectArea("SC6")
      DBSetOrder(1)
      DBSeek( xFilial("SC6") + SC5->C5_NUM )
      While !eof() .and. xFilial("SC6") == SC6->C6_FILIAL .and. SC5->C5_NUM = SC6->C6_NUM

         U_REFAZsc9(SC6->C6_NUM, SC6->C6_ITEM)
         DBSelectArea("SC6")
         DBSkip()
      Enddo
  
   endif

   RESTAREA(aArea)
   
   fTracker()            
   RestArea(aArea)
   //IF MsgNoYes ( "Prepara DOC ?", "FT210LIB")   // Leef - Machado - 08/09/19
   //   ALERT("Não é possivel Preparar Doc Por este método no Protheus 33.")
   //   FUNCIONALIDADE DESABILITADA EM 24/10/22 POIS NO P33 DÁ O SEGUINTE ERRO:
   //   THREAD ERROR ([17420], leef.machado, SRV-TOTVS-HOMOL)   24/10/2022 16:38:51
   //   DBRUnlock cannot be called in a transaction on MSRUNLOCK(APLIB060.PRW) 06/10/2021 13:57:35 line : 1149
   //   [TOTVS build: 7.00.210324P-20220608]
   //   Called from SX5NUMNOTA(MATXFUNA.PRX) 02/08/2022 09:19:06 line : 2961
   //   Called from MA410PVNFS(MATN410C.PRW) 17/11/2021 11:12:03 line : 756
   //   Ma410PvNfs()
   //endif
   SC5->C5_DHLIBCO:=FWTimeStamp(1)
   RestArea(aArea)
Return nil

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao fTracker()          	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static function fTracker() 
	Local aDados := {} 

	if GetMV("FB_ATTRACK") == "S"
		dbselectarea("SC6")
		SC6->(dbSetOrder(1))
		SC6->( MsSeek(xFilial("SC6") + SC5->C5_NUM ) )
		While !SC6->(EoF()) .AND. xFilial("SC6") +  SC5->C5_NUM  == SC6->(C6_FILIAL+C6_NUM)
			aadd(aDados,{SC5->C5_NUM, SC6->C6_ITEM, SC6->C6_PRODUTO,  SC5->C5_CONTRA,  SC5->C5_MDCONTRA, "", "","", SC6->C6_QTDVEN, "Liberacao de Regra", CUSERNAME, dDatabase, time() })
			SC6->(dbSkip())
		EndDo
		
		if Len(aDados) > 0 .AND. ExistBlock( "FB212FAT" )
			u_FB212FAT(aDados)
		endif
	endif

return
