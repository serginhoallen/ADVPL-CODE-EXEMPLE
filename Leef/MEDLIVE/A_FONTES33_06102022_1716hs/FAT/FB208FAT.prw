#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FWMVCDEF.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FB108FAT ³ Autor ³ Diego Peruzzo         ³ Data ³ 29/05/15  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ lucas.maffazioli@totvs.com.br         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Tela de manutenção de Cotação de Vendas                           ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Bruno     ³11/09/15³ Adicionado campo C5_APTOFAT para receber status do pedido³±±
±±³          ³para ser utilizado na legenda/filtro, rotina FB208UPD varre e      ³±±
±±³          ³atualiza campo.                                             		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
		
User Function FB208FAT()
	Local nRefreTela	:= 180	// Tempo de Refresh em segundos
	Private lEnd 		:= .F.
	Private oMBrowse	:= FWMBrowse():New()
	Private cCadastro	:= "Pedidos Aptos a Faturar"
	Private aRotina		:= MenuDef()
	
	ADD LEGEND DATA "!Empty(SC5->C5_NOTA)" 		COLOR "BR_PRETO"  	TITLE "Faturado" OF oMBrowse
	//ADD LEGEND DATA "!U_FB208STS()" 			COLOR "BR_VERMELHO"	TITLE "Aguardando Liberação para Faturar" OF oMBrowse
	//ADD LEGEND DATA "U_FB208STS()" 			COLOR "BR_VERDE"  	TITLE "Apto a Faturar" OF oMBrowse
	
	// Ajuste em filtros - Bruno TOTVS RS Serra - 11/09/15
	ADD LEGEND DATA "Empty(SC5->C5_NOTA) .AND. SC5->C5_APTOFAT == .F." 	COLOR "BR_VERMELHO"	TITLE "Aguardando Liberação para Faturar" OF oMBrowse
	ADD LEGEND DATA "Empty(SC5->C5_NOTA) .AND. SC5->C5_APTOFAT == .T." 	COLOR "BR_VERDE"  	TITLE "Apto a Faturar" OF oMBrowse		

	oMBrowse:SetMenuDef("FB208FAT")
	oMBrowse:SetAlias("SC5")
	
	oMBrowse:SetOnlyFields( { 'C5_FILIAL','C5_NUM', 'C5_CLIENTE', 'C5_LOJACLI','C5_MNOME','C5_MNTRANS','C5_MAVISO', 'C5_NOTA' } )
	
	oMBrowse:SetDescription( cCadastro )
	oMBrowse:DisableDetails()
	
	
	// Adicionado rotina FB208UPD que varre SC5 e atualiza campo C5_APTOFAT afim de aplicar nas legendas/filtros 
	oMBrowse:SetTimer(  {|| U_FB208UPD(), oMBrowse:Refresh() }, nRefreTela * 1000 )						    
	oMBrowse:Activate()

Return





Static Function MenuDef()
	Local aRotina := {}
	
	ADD OPTION aRotina TITLE "Pesquisar"		ACTION 	"AxPesqui" 		OPERATION 1 ACCESS 0
	ADD OPTION aRotina TITLE "Visualizar"		ACTION 	"A410Visual" 	OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE "Atualizar"		ACTION 	"U_FB208UPD()" 	OPERATION 5 ACCESS 0
	ADD OPTION aRotina TITLE "Prep. Docs"		ACTION 	"U_fPrepDoc" 	OPERATION 4 ACCESS 0
	
Return aRotina





User Function FB208STS(cFil,cPed)
	Local aArea	:= GetArea()
	
	Local lRet := .F.
		
	// INICIO - Se algum pedido foi passado posiciona SC5 - Bruno TOTVS RS Serra - 11/09/15
	If cPed != NIL .and. cFil != NIL
		DbSelectArea("SC5")
		DbSetOrder(1)
		dbSeek( cFil + cPed )
	EndIf
	// FIM - Se algum pedido foi passado posiciona SC5 - Bruno TOTVS RS Serra - 11/09/15
	
	DbSelectArea("SC6")
	DbSetOrder(1)
	
	DbSelectArea("SF4")
	DbSetOrder(1)	

	DbSelectArea("CB7")
	DbSetOrder(2)

	DbSelectArea("SC9")
	DbSetOrder(1)
	IF SC9->(DbSeek(xFilial("SC9") + SC5->C5_NUM))
		While !SC9->(Eof()) .and. SC9->(C9_FILIAL + C9_PEDIDO) == xFilial("SC9") + SC5->C5_NUM
	
			SC6->(DbSeek(xFilial("SC6") + SC9->(C9_PEDIDO + C9_ITEM + C9_PRODUTO) ) )
			SF4->(DbSeek(xFilial("SF4") + SC6->C6_TES ))

			IF !Empty(SC9->(C9_BLEST+C9_BLCRED+C9_BLOQUEI))
				SC9->(DbSkip())				
				Loop
			endif
			
			lRet := .T.

			IF SC9->C9_LOCAL != '01'
				SC9->(DbSkip())				
				Loop
			endif

			IF SF4->F4_ESTOQUE != 'S'
				SC9->(DbSkip())				
				Loop
			endif
			
			IF lRet .and. !Empty(SC9->C9_BLWMS) .and. SC9->C9_BLWMS != "05"
				lRet := .F.				
				Exit
			Endif

			IF lRet .and. SC9->C9_MQTDVOL == 0
				lRet := .F.				
				Exit
			Endif						
		
			SC9->(DbSkip())
		End
	endif


	IF lRet .and. CB7->(DbSeek(xFilial("CB7") + SC5->C5_NUM )) .and. CB7->CB7_STATUS != "9"
		lRet := .F.
	Endif	
		
	RestArea(aArea)

Return lRet


User Function fPrepDoc()
	Local cPerg := PadR("MT461A",Len(SX1->X1_GRUPO))
	
	Pergunte(cPerg,.F.)
				
	//³ mv_par01     // Filtra j  emitidas     - Sim/Nao             ³
	//³ mv_par02     // Estorno da Liberacao   - Posic./Marcados     ³
	//³ mv_par03     // Cons. Param. Abaixo    - Sim/Nao             ³
	//³ mv_par04     // Trazer Ped. Marc       - Sim/Nao             ³
	//³ mv_par05     // De  Pedido                                   ³
	//³ mv_par06     // Ate Pedido                                   ³
	//³ mv_par07     // De  Cliente                                  ³
	//³ mv_par08     // Ate Cliente                                  ³
	//³ mv_par09     // De  Loja                                     ³
	//³ mv_par10     // Ate Loja                                     ³
	//³ mv_par11     // De  Liberacao                                ³
	//³ mv_par12     // Ate Liberacao                                ³
	//³ mv_par13     // Mostra Itens Previstos - Sim/Não             ³	
	//³ mv_par14     // De  Entrega                                  ³
	//³ mv_par15     // Ate Entrega                                  ³
	
	// Atualizando parametro para o processamento
	U_GravaSX1(cperg,"01",1)
	U_GravaSX1(cperg,"02",1)
	U_GravaSX1(cperg,"03",1)
	U_GravaSX1(cperg,"04",2)
	U_GravaSX1(cperg,"05",SC5->C5_NUM)
	U_GravaSX1(cperg,"06",SC5->C5_NUM)
	U_GravaSX1(cperg,"07",SC5->C5_CLIENTE)
	U_GravaSX1(cperg,"08",SC5->C5_CLIENTE)
	U_GravaSX1(cperg,"09",SC5->C5_LOJACLI)
	U_GravaSX1(cperg,"10",SC5->C5_LOJACLI)
	U_GravaSX1(cperg,"11",StoD("20150101"))
	U_GravaSX1(cperg,"12",StoD("20491231"))
	U_GravaSX1(cperg,"13",2)
	U_GravaSX1(cperg,"14",StoD("20150101"))
	U_GravaSX1(cperg,"15",StoD("20491231"))
				
	// Chama a rotina de geracao de NFs
	MATA460A()

Return

// Rotina que atualiza o status dos pedidos, campo C5_APTOFAT  - Bruno TOTVS RS Serra - 11/09/15
User Function FB208UPD()
Local aArea	:= GetArea()
Local lStatus := .F.
Local cQry := ""
Local nCont := 0

cQry := " SELECT C5_FILIAL, C5_NUM "
cQry += " FROM " + RetSqlName("SC5") + " SC5"
cQry += " WHERE SC5.D_E_L_E_T_ = '' "
cQry += " AND C5_NOTA = '' "
//cQry += " AND C5_EMISSAO >= '20150901' "
//cQry += " AND C5_EMISSAO >= '"+ DTOS(Date()-90) +"' "

DbUseArea( .t., "TOPCONN", TcGenQry( ,,cQry ), "TRB", .f., .t. )
dbSelectArea("TRB")

While ! EOF()	
	
	lStatus := U_FB208STS(TRB->C5_FILIAL, TRB->C5_NUM)
	//Processa( {|| lStatus := U_FB208STS(TRB->C5_FILIAL, TRB->C5_NUM) }, "Aguarde...", "Atualizando... " ,.F.)	
	dbSelectArea("SC5")
	dbSetOrder(1)
	If dbSeek( TRB->C5_FILIAL + TRB->C5_NUM )	
		nCont ++
		If RecLock("SC5",.F.)
			REPLACE SC5->C5_APTOFAT WITH lStatus
			MsUnlock()
		EndIf
	EndIf	
		
	dbSelectArea("TRB")
	dbSkip()
	
EndDo
dbSelectArea("TRB")
dbCloseArea()

Memowrite( "\System\FB208UPD.txt",cValToChar(nCont) + " Pedidos verificados (FB208UPD): " +DTOC(Date())+"-"+ Time())
	
Return