#Include "Protheus.ch"
                      
/*/{Protheus.doc} MT145ATU
	(LOCALIZAÇÃO : Function M145GRV() responsável pela inclusão/alteração/exclusão do Aviso de Recebimento.
	 EM QUE PONTO : O ponto se encontra no final da função após a atualização das tabelas DB1, DB2 e DB3 e tem como objetivo atualizar informações complementares.)
	@type  Function
	@author FABRICIO EDUARDO RECHE
	@since 26/02/2014
	@version 1.0.4
	@see (https://tdn.totvs.com/pages/releaseview.action?pageId=6085515)
/*/

User Function MT145ATU(cAlias,nRecno,nOpc) 

	Local nOpc   := PARAMIXB[1]
	Local cAviso := PARAMIXB[2]
	Local oProcess                       
	Local oHtml
	Local aAreaDB3 	:= DB3->(GetArea())                                      
	Local cTitulo 	:= "Aviso de Divergência - Portaria Fiscal"
	Local cStatus 	:= OemToAnsi("001011")
	Local cProcess	:= OemToAnsi("001010")
	Local cFileHtm	:= AllTrim(GetMv("MV_WFDIR"))+"\MT145ATU.htm"
	Local cEmailTo	:= AllTrim(SuperGetMV("MT145ATUEM",.F.,"/C/D/"))//"compras@vedamotors.com.br;contabil@vedamotors.com.br;natalia@vedamotors.com.br"
	Local cCor 		:= ""
	Local nCont     := 0
	Local lDevBen:=.F.
	//Se confirmou e for uma inclusão verifica se existe divergências nos itens
	If FunName() == "MATA145" .and. nOpc <> 3
		
		oProcess:= TWFProcess():New(cProcess,OemToAnsi(cTitulo))
		oProcess:NewTask(cStatus,cFileHtm)
		oProcess:cSubject	:= cTitulo
		oProcess:cTo 		:= cEmailTo
	
		//Altera o conteudo no htm enclosurado pelos %%
		oProcess:oHtml:ValByName("AVISO", cAviso)
		oProcess:oHtml:ValByName("USUARIO", Posicione("DB1",1,xFilial("DB1")+cAviso,"DB1_USRAVI"))
		
		DbSelectArea("DB3")
		DbGoTop()
		DbSetOrder(1)
		DbSeek(xFilial("DB3")+cAviso)
		
		While DB3->(!EoF()) .And. cAviso == DB3->DB3_NRAVRC
		
			If U_C2ESTDIV(DB3->DB3_QUANT,DB3->DB3_VUNIT)
        nCont += 1
				cCor := IIF(Mod(Len(oProcess:oHtml:ValByName("it.item")),2) != 0, "#FFF", "#EEE")
				
				DbSelectArea("SC7")
				DbSetOrder(1)
				DbSeek(xFilial("SC7")+DB3->(DB3_NUMPC + DB3_ITEMPC))
				
				AADD(oProcess:oHtml:ValByName("it.cor"			), cCor)
				AADD(oProcess:oHtml:ValByName("it.item"			), DB3->DB3_ITEM)
				AADD(oProcess:oHtml:ValByName("it.produto"		), DB3->DB3_CODPRO)
				AADD(oProcess:oHtml:ValByName("it.descricao"	), Posicione("SB1",1,xFilial("SB1")+DB3->DB3_CODPRO,"B1_DESC")) 
				
				AADD(oProcess:oHtml:ValByName("it.quantidade"	), DB3->DB3_QUANT)
				AADD(oProcess:oHtml:ValByName("it.unitario"		), DB3->DB3_VUNIT)
				AADD(oProcess:oHtml:ValByName("it.total"		), DB3->DB3_TOTAL) 
				
				AADD(oProcess:oHtml:ValByName("it.quantidade_pedido"), SC7->C7_QUANT)
				AADD(oProcess:oHtml:ValByName("it.unitario_pedido"	), SC7->C7_PRECO)
				AADD(oProcess:oHtml:ValByName("it.total_pedido"		), SC7->C7_TOTAL) 
     			AADD(oProcess:oHtml:ValByName("it.db3dtrec" 	    ), dDataBase)
	    		AADD(oProcess:oHtml:ValByName("it.sc7dtprev"	    ), SC7->C7_XDTPREF)
				
			EndIf

			DB3->(DBSkip())
		
		EndDo
		
		
		RestArea(aAreaDB3)
	                        
		If Len(oProcess:oHtml:ValByName("it.item")) > 0
			//Efetua o envio do e-mail
			oProcess:Start()
			oProcess:Finish()
			U_VDGRAVLG("AVISOREC",cEmailTo,cTitulo,"","I")
                              
		EndIf
	EndIf


	DbSelectArea("DB1")
	DbGoTop()
	DbSetOrder(1)
	DbSeek(xFilial("DB1")+cAviso)	
		lDevBen:=(DB1->DB1_TIPONF =='D' .OR. DB1->DB1_TIPONF =='B')
	DBCloseArea("DB1")	

If nCont <> 0 .and. nOpc <> 3 .AND. !(lDevBen)
    DbSelectArea("DB1")
    DbSetOrder(1)
    DB1->(DbSeek(xFilial("DB1")+cAviso))
	RecLock("DB1", .F.)
	DB1->DB1_HOMOLO := "9"
    DB1->DB1_DIVER  := "X"
	MsUnlock()
Elseif nOpc <> 3
    DbSelectArea("DB1")
    DbSetOrder(1)
    DB1->(DbSeek(xFilial("DB1")+cAviso))
	RecLock("DB1", .F.)
    DB1->DB1_DIVER  := "L"
    DB1->DB1_HOMOLO := "8"
	//DB1->DB1_HOMOLO := "1"
	MsUnlock()
EndIf                                              

Return
