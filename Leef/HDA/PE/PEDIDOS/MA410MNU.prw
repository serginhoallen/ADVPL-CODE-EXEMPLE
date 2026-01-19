#include 'totvs.ch'
#include 'TOPCONN.CH'
#Include 'Protheus.ch'

/*/{Protheus.doc} MA410MNU
Ponto de entrada disparado antes da abertura do Browse, caso Browse inicial da rotina esteja habilitado, ou antes da apresentação do Menu de opções, 
caso Browse inicial esteja desabilitado.  
Para habilitar ou desabilitar o Browse, entre na rotina, clique em Configurações/Browse Inicial e selecione
a opção desejada:
Sim - Habilitar Browse Inicial
Não - Desabilitar Browse Inicial 
Este ponto de entrada pode ser utilizado para inserir novas opções no array aRotina.
@type function
@author Bruno Silva
@since 03/02/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/User Function MA410MNU()
	Local nI	
	Local aOpcoes := {}//U_fRetOpcZ4() // Retona as opcoes que o usuário tem acesso conforme SZ4
	Local cDescFun
	Local cFuncao
	
	If IsInCallStack("MATA410")
		aOpcoes := U_fRetOpcZ4()
	EndIf
	
	For nI := 1 To Len(aOpcoes)
		cDescFun := Alltrim(Posicione("SZ4",1,xFilial("SZ4")+ "1" + aOpcoes[nI,2], "Z4_DESCROT"))
		cFuncao := "U_fAtuSC5('" + aOpcoes[nI,1] + "','" + aOpcoes[nI,2] + "')"
		aadd(aRotina,{cDescFun ,cFuncao , 0 , 4,0,NIL})
	Next nI
	
	//aadd(aRotina,{'TEXTO DO BOTÃO','NOME DA FUNÇÃO' , 0 , 4,0,NIL}) 
	//aadd(aRotina,{"Documentos" ,u_HDFFAT02() , 0 , 3,0,NIL})  //20190312
Return


User Function fAtuSC5(cOpcAtu,cOpcNova)
	Local cDescAtu  := Upper(Alltrim(Posicione("SZ4",1,xFilial("SZ4")+ "1" + cOpcAtu, "Z4_DESCRIC")))
	Local cDescNova := Upper(Alltrim(Posicione("SZ4",1,xFilial("SZ4")+ "1" + cOpcNova, "Z4_DESCRIC")))
	Local cMsgConfirm
	Local cJustifica
	Local cDescJustif
	Local cOpcNSeq
	Local cNextDep
	Local cOpcC5  := SC5->C5_HCTRPED
	Local cDescC5 := Upper(Alltrim(Posicione("SZ4",1,xFilial("SZ4")+ "1" + cOpcC5, "Z4_DESCRIC")))
	Local cOpcC5Next := Posicione("SZ4",1,xFilial("SZ4")+ "1" + cOpcC5, "Z4_SEQAPRO")
	
	dbSelectArea("SZ4")
	SZ4->(dbSetOrder(1))
	SZ4->(dbSeek(xFilial("SZ4")+ "1" + cOpcNova ))
	cOpcNSeq := SZ4->Z4_SEQAPRO
	cNextDep := Posicione("SZ4",1,xFilial("SZ4") + "1" + cOpcNSeq, "Z4_DEPART")

	// Se for aprovação do Financeiro e não houver itens que geram duplicada, pula para a proxima aprovação
	If cNextDep == "FIN" .And. ! fTesDuplic() // retorna se há algum item que gera duplicata
		cOpcNova :=  cOpcNSeq
		cDescNova := Upper(Alltrim(Posicione("SZ4",1,xFilial("SZ4")+ "1" + cOpcNova, "Z4_DESCRIC")))			
	EndIf	
	
	If "REPROVA" $ Upper(cDescC5)
		cMsgConfirm := "Confirmar a alteração da situação do pedido "+ SC5->C5_NUM +"?" + CRLF +;
			            "De: " + cOpcC5 +" - "+ cDescC5 + CRLF +;
	                     "Para: " + cOpcNova +" - "+ cDescNova + CRLF	 	                    
	Else	
		cMsgConfirm := "Confirmar a alteração da situação do pedido "+ SC5->C5_NUM +"?" + CRLF +;
			            "De: " + cOpcAtu +" - "+ cDescAtu + CRLF +;
	                     "Para: " + cOpcNova +" - "+ cDescNova + CRLF
	EndIf

	If SC5->C5_HCTRPED == cOpcAtu .Or. ("REPROVA" $ Upper(cDescC5) .and. cOpcC5Next == cOpcNova)	
		If MsgYesNo(cMsgConfirm,"CONFIRMAÇÃO")				
			RecLock("SC5",.F.)	
			If "REPROVA" $ Upper(cDescNova)
				cJustifica  := fTelaJust(cOpcNova)
				cDescJustif := Alltrim(Posicione("SX5",1,xFilial("SX5") + "Z1" + cJustifica,"X5_DESCRI"))
				SC5->C5_HMOTREP := SubStr(cJustifica,1,3)
				SC5->C5_HDMOTR  := cDescJustif
				// Envia WF de reprovação de pedido de venda
				U_FB107FAT(SC5->C5_NUM,cOpcNova,cJustifica,cDescJustif) 
			EndIf			
			SC5->C5_HCTRPED := cOpcNova		
			SC5->C5_HDESSIT := cDescNova		
			SC5->C5_HCTRHIS := SC5->C5_HCTRHIS + "Alterado para "+ cOpcNova +"-"+ Alltrim(cDescNova) +" pelo usuário ("+ Alltrim(__cUserID) +") em '" + DTOC( dDataBase ) + "' "+ Time() +" ;" + CRLF		
			MsUnlock()
			
			// Atualiza Status dos itens e data de entrega
			fAtuSC6()
			
			MsgInfo("A situção do pedido "+ SC5->C5_NUM +" foi alterada com sucesso.", "Controle de Pedidos")
		EndIf	
	Else
		MsgStop("O pedido "+ SC5->C5_NUM +" não pode ser alterado.", "Controle de Pedidos")
	EndIf

Return Nil

// Atualiza campo C6_HCTRPED nos itens do pedido de venda.
// Atualiza campo Data de Entrega nos itens do pedido de venda.
Static Function fAtuSC6()
	Local aAreaSC6 := SC6->(GetArea())
	Local nDiasEnt := 0
	Local aSit := U_FB106FAT(.F.)
	Local cSit := ""
	Local  nI
	
	For nI := 1 To Len(aSit)		
			cSit += aSit[nI] + ";"
	Next nI
	
	dbSelectArea("SC6")
	SC6->(dbSetOrder(1))
	
	// Dias a serem somados a data atual
	//	Venda: 10 dias
	//	Garantias: 15 dias
	//	Demonstração: 10 dias	
	If SC5->C5_HFINPED == "V"
		nDiasEnt := GetMV("FB_DIASVEN")
	ElseIf SC5->C5_HFINPED == "G"
		nDiasEnt := GetMV("FB_DIASGAR")
	ElseIf SC5->C5_HFINPED == "D"
		nDiasEnt := GetMV("FB_DIASDEM")
	EndIf
	
	If nDiasEnt > 0 .and. SC5->C5_HCTRPED == aSit[1] // Retorna Status
		If RecLock("SC5",.F.)
		    IF EMPTY(SC5->C5_FECENT)  // MACHADO - LEEF - 56175
			   SC5->C5_FECENT := U_fRetValDt(dDatabase + nDiasEnt,.F.)			
			ENdIf   
			SC5->C5_HDTLIBP := dDatabase
			MsUnlock()
			// Evia WF ao Representante avisando sobre a alteração da data de saída.
			U_FB109FAT()			
			//suprimi a mensagem abaixo pois nao é relevante para o financeiro que passa a ser o ultimo a aprovar.
			//MsgInfo("A Data de Saída do Pedido de Venda "+ SC5->C5_NUM +" foi ajustada para "+ DTOC(SC5->C5_FECENT) +".","Data de Saída")
		ENdIf	
	EndIf	
	
	If SC6->(dbSeek(xFilial("SC6") + SC5->C5_NUM))
		While ! SC6->(EOF()) .And. xFilial("SC6") + SC5->C5_NUM == SC6->(C6_FILIAL + C6_NUM) 
			RecLock("SC6",.F.)
			SC6->C6_HCTRPED := SC5->C5_HCTRPED
			SC6->C6_ENTREG := SC5->C5_FECENT
			MsUnlock()						
			SC6->(dbSkip())
		EndDo
	EndIf
	RestArea(aAreaSC6)
Return

// Exibe tela com os motivos de reprovação
Static Function fTelaJust(cOpcNova)	
	Local cCombo1	
	Local cQry
	Local aItems := {"000 - SELECIONE UMA JUSTIFICATIVA"}
	Local nLin
	Local lTela := .T.
	Local cDepart := Posicione("SZ4",1,xFilial("SZ4")+ "1" + cOpcNova, "Z4_DEPART")
	
	cQry := " SELECT X5_CHAVE, X5_DESCRI "
	cQry += " FROM " + RetSQLName("SX5") + " SX5 "
	cQry += " WHERE SX5.D_E_L_E_T_ = '' "
	cQry += " AND X5_FILIAL = '" + xFilial("SX5") + "' "
	cQry += " AND X5_TABELA = 'Z1' "
	cQry += " AND SUBSTRING(X5_CHAVE,1,3) = '"+ cDepart + "' "
	cQry += " ORDER BY X5_CHAVE "
						
	TCQUERY cQry NEW ALIAS "TRBC"
	dbSelectArea("TRBC")
	While ! TRBC->(EOF())						
		aAdd(aItems, Alltrim(TRBC->X5_CHAVE) + " - " + Alltrim( TRBC->X5_DESCRI))							
		TRBC->(dbSkip())
	EndDo
	TRBC->(dbCloseArea())
	cCombo1 := ""
	
	While lTela// .And. cCombo1 == "000 - SELECIONE UMA JUSTIFICATIVA"
		// Monta tela
		DEFINE MSDIALOG _oDlg TITLE "Motivo de Reprovação" FROM 000,000 TO 180,550 PIXEL	
		nLin := 11
		@ nLin,010 Say "Informe o motivo pela reprovação do pedido de venda " + SC5->C5_NUM + ":" Size 280,008 PIXEL OF _oDlg
		nLin += 20					
		cCombo1 := ""//aItems[1]
		oCombo1 := TComboBox():New(nLin,010,{|u|if(PCount()>0,cCombo1:=u,cCombo1)},aItems,180,20,_oDlg,,{|| },,,,.T.,,,,,,,,,'cCombo1')
		nLin += 22					
		@ nlin,200 Button "Confirmar" Size 047,014 PIXEL OF _oDlg Action ( lOk := .T. , _oDlg:End() )		
		ACTIVATE MSDIALOG _oDlg CENTERED
		lTela := cCombo1 == "000 - SELECIONE UMA JUSTIFICATIVA" .Or. Empty(cCombo1)
	EndDo	
	
Return SubStr(cCombo1,1,3)


// Retorna se há algum item que gera duplicata
Static Function fTesDuplic()
	Local lTesDup := .F.
	Local cNumero := SC5->C5_NUM
	Local aAreaSC6 := SC6->(GetArea())
	
	dbSelectArea( "SC6" )
	SC6->(dbSetOrder(1))
		
	If SC6->( MsSeek( xFilial( "SC6" ) + cNumero ) )
		While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial("SC6") + cNumero .And. ! lTesDup			
			lTesDup := Posicione("SF4",1,xFilial("SF4") + SC6->C6_TES,"F4_DUPLIC") == "S"
			SC6->(dbSkip())
		EndDo
	EndIf
	
	RestArea(aAreaSC6)

Return lTesDup





