//{IX} ================================================================================
//{IX} 000023 = User Function MT410TOK()
//{IX} 000044 = Static Function fValRstr()
//{IX} 000056 = Static Function fValCols()
//{IX} ================================================================================
#Include 'Protheus.ch'
#INCLUDE 'TOPCONN.CH'

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// PROGRAMA:   MT410TOK
//  FUNÇÕES: U_MT410TOK()
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//DESCRIÇÃO: PE para validações
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//    AUTOR: Nícolas Vartha Chinelo     DATA:  19/06/2015
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  CONTATO: nicolas.chinellato@totvs.com.br
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL
//+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
//|Programador| Data   | Motivo da Alteracao.
//+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
//|           |        |
//+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
User Function MT410TOK()
   Local _aArea := GetArea()
   Local lRet  := .T.
   Local lSimFrete := GetMv("MV_LSIMFRE")
   LOCAL qry  
	Local nx:=0
   Local _nIndex:=0
	Local nPosItem
	Local cC6_OPER
	Local cC6_OPERJUS:=' '
	Local nY:=0
	Local bCallCenter:=.F.

	Local aUserFl
	Local aGrupoUsuario:={}

   Private basekeep := "" 
   If Upper(alltrim(GetEnvServer())) $ GETMV("MV_SPKENV")
      basekeep := "KEEP_MEDLIVE.dbo."
   else
      basekeep := "KEEP_MEDLIVE_TESTES.dbo."
   endif     
   // atualiza c5_nucleo - machado leef 08/07/20
   qry:="SELECT nome FROM "+basekeep+"crm_nucleos NU "
   qry+=" INNER JOIN "+basekeep+"crm_nucleos_vendedores VD ON (VD.idnucleo=NU.idnucleo AND VD.deleted_at IS NULL)"
   qry+=" AND NU.deleted_at IS NULL AND VD.codigo_protheus='"+m->c5_vend1+"'"
   TCQUERY qry NEW ALIAS "XFFF"
   dbselectarea("XFFF")
   dbgotop()
   if !eof()
      m->c5_nucleo:=xfff->nome
   endif
   dbselectarea("XFFF")
   dbclosearea()
   IF M->C5_TIPO $ "DB"
      lRet := U_FB001VLC(M->C5_CLIENTE,M->C5_LOJACLI, 'F')
   else
      lRet := U_FB001VLC(M->C5_CLIENTE,M->C5_LOJACLI, 'C')
   endif
   lRet := fValCols()
   // --  validacao de restricao de produtos
   if lRet
      lRet := fValRstr()
   endif
   If lRet .AND. !IsInCallStack("CNTA121") .And. lSimFrete // machado 18/02/22 ch 59527 mudou de cnta120 para cnta121
      if exesmfrt  // ver ponto AfterLogin()  11/10/19
         U_FB912FAT("SC5", "S")
      endif
   Endif
/*Chamado Renata, validar operação.*/
	PswOrder(2)
	//lAchou       := PSWSeek(Substr(cUsuario,7,15))
	aUserFl      := PswRet(1)
	aGrupoUsuario := aUserFl[1][10] // Grupo Que o usuario Pertence
   /*Chamado Renata, validar operação.*/
	// Se a operação estiver na lista valida se a justificativa esta preenchida
	bCallCenter:=FWIsInCallStack('U_T5A')
	For nx:=1 to Len(aCols)
		nPosItem := aScan( aHeader, { |x| AllTrim(x[02]) == "C6_OPERJUS"} )
		cC6_OPERJUS:=aCols[nx][nPosItem]
		nPosItem := aScan( aHeader, { |x| AllTrim(x[02]) == "C6_OPER"} )
		cC6_OPER:=aCols[nx][nPosItem]
		lRet:=U_FBFAT04('1',cC6_OPER,aGrupoUsuario,@cC6_OPERJUS,bCallCenter)
		If lRet=.F.
			EXIT
		else
			If bCallCenter
				nPosItem := aScan( aHeader, { |x| AllTrim(x[02]) == "C6_OPERJUS"} )
				aCols[nx][nPosItem]:=cC6_OPERJUS
			EndIf
		EndIf
	Next Nx
	/*Chamado Renata, validar operação. fim */
   RestArea(_aArea)
Return lRet
Static Function fValRstr()
   Local lRet := .T.
   Local _nIndex:=0 
  // Private _nIndex:=0   // tem que ser private pq fb902tmk vai usar esta variavel depois.
   
   for _nIndex := 1 to len(aCols)
      if !aCols[_nIndex][Len( aHeader ) + 1]
         lRet := U_FB902TMK("FAT_COL",_nIndex)
      endif
      if !lRet
         exit
      endif
   next _nIndex
Return lRet
Static Function fValCols()
   Local nI := 0
   Local nPosItem := 0
   Local nPosProd := 0
   Local nPosTES := 0
   Local lRet := .T.
   Local cTexto := ""
   Local cAviso := ""
   nPosItem := aScan( aHeader, { |x| AllTrim(x[02]) == "C6_ITEM"} )
   nPosProd := aScan( aHeader,{|x| AllTrim(x[02]) =="C6_PRODUTO" } )
   nPosQuant:= aScan( aHeader, { |x| AllTrim(x[02]) == "C6_QTDVEN" } )
   nPosLocal:= aScan( aHeader, { |x| AllTrim(x[02])== "C6_LOCAL" } )
   nPosTES  := aScan( aHeader, { |x| AllTrim(x[02]) ==  "C6_TES" } )
   nPosReser:= aScan( aHeader, { |x| AllTrim(x[02]) == "C6_RESERVA"} )
   nC6prcanv:= aScan( aHeader, { |x| AllTrim(x[02]) ==  "C6_PRCANV" } )
   SB1->( dbSetOrder( 1 ) )
   SF4->( dbSetOrder( 1 ) )
   cTexto := "Forma encontrados itens com quantidade errada, corrija a quantidade seguindo a regra dos multiplos com base na quantidade de embalagem B1_QE:" + CRLF
   For nI := 1 To Len( aCols )
      If !aCols[nI][Len( aHeader ) + 1]
         SB1->( MsSeek( xFilial( "SB1" ) + aCols[nI][nPosProd] ) )
         If SB1->B1_QE > 0
            If aCols[nI][nPosQuant] % SB1->B1_QE <> 0
               lRet := .F.
               cTexto += "++" + CRLF
               cTexto += "Item: " + aCols[nI][nPosItem] + " " + CRLF
               cTexto += "Produto: " + aCols[nI][nPosProd] + " " + CRLF
               cTexto += "Quantidade Digitada: " + cValToChar( aCols[nI][nPosQuant] ) + " " + CRLF
               cTexto += "Quantidade Embalagem: " + cValToChar( SB1->B1_QE ) + " " + CRLF
               cTexto += "++" + CRLF
            Endif
            If SF4->( MsSeek( xFilial( "SF4" ) + aCols[nI][nPosTES] ) )
               If AllTrim( SF4->F4_ESTOQUE ) == "S"
                  If Empty( SC5->C5_MDCONTR ) //não oriundo de contratos
                     SB2->( MsSeek( xFilial( "SB2" ) + aCols[nI][nPosProd] + aCols[nI][nPosLocal] ) )
                     nSaldo := SaldoSB2()
                     If nSaldo < aCols[nI][nPosQuant]  .and. empty(aCols[nI][nPosReser])
                        cAviso += "Atenção! O item: " + aCols[nI][nPosItem] + " não tem saldo( " + cValToChar( nSaldo ) + " ) suficiente. Revise o Pedido para ajustar as quantidades." + CRLF
                        //MsgInfo( "Atenção! O item: " + aCols[nI][nPosItem] + " não tem saldo( " + cValToChar( nSaldo ) + " ) suficiente. Revise o Pedido para ajustar as quantidades." , "Atenção!")
                        //Return .F. A equipe da Medlive achou mais apropriado para o caso de inclusão de pedidos permitir finalizar a inclusão. 24/04/2017 por Everson da Costa Almeida
                     Endif
                  Endif
               Endif
            Endif
         Endif
         //------------------------------
         // machado - chamado 52101 - grava o preco anvisa do momento.
         V6prcanv:=u_anvisa(aCols[nI][nPosProd], m->c5_cliente, m->c5_lojacli)
         aCols[nI][nC6PRCANV]:=V6prcanv
         //------------------------------
      Endif
   Next nI
   ///*
   //If !Empty( cAviso )
   //
   //MsgInfo( cAviso , "Atenção!")
   //
   //Endif
   //*/
   If !lRet
      MsgStop( cTexto, "Atenção!!!" )
   Endif
Return lRet
