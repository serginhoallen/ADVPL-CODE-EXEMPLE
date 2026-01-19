#Include 'Protheus.ch'
#Include 'TopConn.ch'
#Include "Rwmake.ch"

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: FB918FAT
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: Rotina que efetua cancelamento de pedidos Fidelize com orçamento não gerado.
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato  			DATA:  17/02/2016                            
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|     Programador		|   Data   | Motivo da Alteracao                         
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|           			|		   |                                     
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------

User Function FB918FAT()
	Local aTRB        := GetArea()
	Local aBntAdic    := {}
	Local aColsIt     := {}
	Local aHeadIt     := {}
	Local aCoord 	  := {}
	Local bInit 	  := {|| }
	Local bValid 	  := {|| }
	Local bConfirma   := {|| }
	Local bCancela 	  := {|| }
	Local cTitulo 	  := "Cancelamento Fidelize"
	Local cQuery	  :=  ''
	Local nStyle      := 0

	Private _cTRB      := "TRBF"
	Private aCPO       := {}
	Private aNDoc	   := {}
    Private cMark      := GetMark()
    Private cNomeArq   := ""
    Private cIndOrdPag := ""
	Private lInverte   := .F.
    Private oMark	   := Nil 		//Cria um arquivo de Apoio
    Private aRecno	   := {}
    
	Private oDlg  	 := Nil
	Private oSize 	 := Nil
	Private oEnchoice:= Nil
	
	If Select("NVCTTV") <> 0
		dbSelectArea("NVCTTV")
		("NVCTTV")->(dbCloseArea())
	EndIf
	
    // Prepara arquivo de trabalho para o msSelect
	_criaCPO(@aCPO)
	_criaArq()
	
	//Query seleciona os arquivos do título
	cQuery:= " SELECT ZH_DATA ,ZH_PEDFIDL, ZH_SIGLAIN "
	cQuery+= " FROM " + RETSQLNAME("SZH")+" SZH "
	cQuery+= " WHERE ZH_STATUS = '12' "
	cQuery+= "   AND ZH_PROCESS = 'N' "
	cQuery+= " ORDER BY ZH_DATA, ZH_PEDFIDL "
	
	MemoWrite("C:\temp\FB918FAT_Select.txt", cQuery)
	
	TCQUERY cQuery NEW ALIAS "NVCTTV"
	
	dbSelectArea("NVCTTV")
	NVCTTV->(dbGoTop())
	
	If NVCTTV->( EOF())
		MsgInfo('Não há pedidos sem orçamento gerado para serem cancelados!')
		Return
	EndIf
	
	While  ("NVCTTV")->(!Eof())
    	DbSelectArea(_cTRB)
		
		RecLock(_cTRB,.T.)
		
		(_cTRB)->OK := ""
		
		For _nX := 2 to len (aCPO)
			IIf( aCPO[_nX,1]== 'ZH_DATA' ,; 
								(_cTRB)->&(aCPO[_nX,1]) := DToC(SToD(  NVCTTV->&(aCPO[_nX,1] ))) ,;
								(_cTRB)->&(aCPO[_nX,1]) := NVCTTV->&(aCPO[_nX,1])   )
		Next
		MsunLock()

    	("NVCTTV")->(DbSkip())
    EndDo
    
    // Calcula dimensoes para tela inteira
	oSize := FwDefSize():New( .T. /*lEnchoiceBar*/, /*lAdvanced*/, /*nMinima*/, /*lProporcao*/, /*lLateralmente*/ )
	oSize:AddObject( "GETDADOS" /*cIdentificador*/,  100 /*nTamX*/, 70 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
	//oSize:AddObject( "RODAPE" /*cIdentificador*/,  100 /*nTamX*/, 05 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
	oSize:lProp := .T.
	oSize:aMargins := { 3, 3, 3, 3 }
	oSize:Process()

	// Construcao de tela principal
	oDlg := MsDialog():New( oSize:aWindSize[1] /*[nTop*/, oSize:aWindSize[2] /*nLeft*/, oSize:aWindSize[3]/2 /*[nBottom*/,;
		oSize:aWindSize[4]*0.25 /*nRight*/, cTitulo /*cCaption*/, /*uParam6*/, /*uParam7*/, /*uParam8`*/,;
		/*nOr(WS_VISIBLE,WS_POPUP)uParam9*/, CLR_BLACK/*nClrText*/, CLR_WHITE/*nClrBack*/, /*uParam12*/, /*oWnd*/,;
		.T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*[lTransparent*/ )

	// Constroi entrada de dados via enchoice
	// Tamanho para faixa de enchoice
	aCoord := { oSize:GetDimension( "CABECALHO", "LININI" )/2 ,;
				oSize:GetDimension( "CABECALHO", "COLINI" )/2 ,;
				oSize:GetDimension( "CABECALHO", "LINEND" )/2 ,;
				oSize:GetDimension( "CABECALHO", "COLEND" )*0.25  }


	dbSelectArea(_cTrb)
	dbGoTop()

	// Constroi tabela de marcacao
	aCoord := { oSize:GetDimension( "GETDADOS", "LININI" )/2 /*nTop*/,;
				oSize:GetDimension( "GETDADOS", "COLINI" )/2 /*nLeft*/,;
				oSize:GetDimension( "GETDADOS", "LINEND" )*0.49 ,;
				oSize:GetDimension( "GETDADOS", "COLEND" )*0.25 /*nRight*/ }

	oMark := MsSelect():New(_cTRB,"OK","",aCpo,@lInverte,@cMark,aCoord)
	oMark:bMark := {|| Disp()}

	// Propriedades dos botoes e enchoice bar
	bConfirma := {|| (fCancelPed() ) } // Botão confirma do EnchoiceBar
	bCancela  := {|| oDlg:End() } // Botão cancela do Enchoicebar
	
	AAdd(aBntAdic, {"Mar. Todos"  , {|| fMarcTd() } , "Mar. Todos"  }) 
	AAdd(aBntAdic, {"Desm. Todos" , {|| fDesmTd() } , "Desm. Todos" }) 
	
	oEnchoice := EnchoiceBar( oDlg /*oDlg*/, bConfirma /*bOk*/, bCancela /*bCancel*/, /*lMsgDel */, aBntAdic /*aButtons */,;
	/*nRecno */, /*cAlias */) // Cria o EnchoiceBar, Ações Relacionadas

	// Ativa tela
 	bValid := {|| .T.}

	// Ativacoes de tela
	oDlg:Activate( /*uParam1*/, /*uParam2*/, /*uParam3*/, .T. /*lCentered*/, bValid /*bValid*/, /*uParam6*/,;
		bInit /*bInit*/, /*uParam8*/, /*uParam9*/ )
	
	//Elimina arquivo de trabalho
	dbSelectArea(_cTRB)
	(_cTRB)->(dbCloseArea())
	dbSelectArea('NVCTTV')
	('NVCTTV')->(dbCloseArea())
	
	If File(cNomeArq+GetDBExtension())
		Ferase(cNomeArq+GetDBExtension())
		Ferase(cNomeArq+OrdBagExt())
		Ferase(cIndOrdPag+OrdBagExt())
	EndIf
	
	SET FILTER TO
	
	RestArea(aTRB)     
    
Return

// Seleciona os campos a serem mostrados em MSSelect
Static Function _criaCPO(aCPO)
	
	AADD(aCPO,{"OK"   ,,"","@!"})
	AADD(aCPO,{"ZH_DATA"     ,,"Data de Imp.","@!"})
	AADD(aCPO,{"ZH_PEDFIDL"  ,,"Nº Pedido Fidelize","@!" })
	AADD(aCPO,{"ZH_SIGLAIN " ,,"Sigla","@!"})
	
Return Nil

//Função que cria a estrutura do Grid
Static Function _criaArq()
	Local aCampos := {}
	
	AADD(aCampos,{"OK"			, "C", 02, 0}) // CAMPO DE SELEÇÃO
	AADD(aCampos,{"ZH_DATA"		, "C", 10, 0}) // CAMPO DATA  DA IMPORTAÇÃO
	AADD(aCampos,{"ZH_PEDFIDL"	, "C", 20, 0}) // CAMPO PEDIDO FIDELIZE
	AADD(aCampos,{"ZH_SIGLAIN"	, "C", 07, 0}) // CAMPO SIGLA DO CLIENTE
	
	cNomeArq   := CriaTrab(aCampos)
	cIndOrdPag := CriaTrab(Nil,.F.)
	
	If Select(_cTRB) <> 0
		DbSelectArea(_cTrb)
		(_cTrb)->(DbCloseArea())
	EndIf
	
	// Cria a tabela temporaria
	dbUseArea( .T., __cRDDNTTS, cNomeArq,_cTrb, .T., .F. )
	
	// Cria Índice
	IndRegua(_cTrb,cNomeArq, 'ZH_DATA' ,,,OemToAnsi("Selecionando Registros...")) 
	
Return NIl

//Funcao executada ao Marcar/Desmarcar um registro.   
Static Function Disp()
	
	RecLock(_cTrb,.F.)
	If Marked("OK")
		(_cTrb)->OK := cMark
	Else	
		(_cTrb)->OK := ""
	Endif
	MSUNLOCK()

	oMark:oBrowse:Refresh()
Return Nil

// Função utilizada para marcar todos os registros
Static Function fMarcTd()

	(_cTrb)->(dbGoTop())
	
	While (_cTrb)->( !EOF() )
	
		If ! Marked("OK")
			RecLock(_cTrb,.F.)
			
			(_cTrb)->OK := cMark
			
			MSUNLOCK()
		EndIf
		
		(_cTrb)->(dbSkip())
	EndDo
	
	(_cTrb)->(dbGoTop())
	
	oMark:oBrowse:Refresh()
	
Return

// Função utilizada para desmarcar todos os registros
Static Function fDesmTd()

	(_cTrb)->(dbGoTop())
	
	While (_cTrb)->( !EOF() )
	
		If Marked("OK")
			RecLock(_cTrb,.F.)
		
			(_cTrb)->OK := ""
			
			MSUNLOCK()
			
		EndIf
		
		(_cTrb)->(dbSkip())
	EndDo
	
	(_cTrb)->(dbGoTop())
	
	oMark:oBrowse:Refresh()
Return

// Realiza o processod e cancelmaento Fidelize
Static Function fCancelPed()
	Local aPerg := {} 
	Local cQuery:= {}
	
	Private _aRet  := {}
	
	aAdd(aPerg,{11, "Motivo do cancelamento", "" , ".T.", ".T.", .T. } )
	
	If ParamBox(aPerg ,"Cancelamento ", _aRet)
		(_cTrb)->(dbGoTop())
	
		While (_cTrb)->( !EOF() )
	
			If Marked("OK")
				
				fArqRet( (_cTrb)->ZH_PEDFIDL, (_cTrb)->ZH_SIGLAIN  )
				
				// Ajustar registro para processado
				cQuery := " UPDATE " + RetSQLName("SZH")
				cQuery += " SET ZH_PROCESS = 'S' "
				cQuery += " WHERE ZH_STATUS = '12'  "
				cQuery += "   AND ZH_PROCESS = 'N'  "
				cQuery += "   AND ZH_PEDFIDL = '" + (_cTrb)->ZH_PEDFIDL + "' "		
				
				MemoWrite("C:\temp\FB918FAT_Update.txt", cQuery)
				
				TCSQLExec(cQuery)
				
				RecLock(_cTRB,.F.)
				
				dbDelete()
				
				MsUnLock()
				
			EndIf
			
			(_cTrb)->(dbSkip())
			
		EndDo
		
		(_cTrb)->(dbGoTop())
		
		MsgInfo("Pedido(s) cancelados com sucesso!")
		
		oMark:oBrowse:Refresh()
	Else
		MsgInfo("Operação Cancelada!")
	EndIf
Return

// Gera Arquivo de retorno
Static Function fArqRet(cPedFid, cSigla )
	Local cArq 	:= "\Integracao\Upload\CANCELAMENTO_" + AllTrim(cPedFid) + "_" + AllTrim(SM0->M0_CGC) + "_" + AllTrim(cSigla) + ".PED"
	//Local cArq 	:= "C:\Temp\CANCELAMENTO_" + AllTrim(cPedFid) + "_" + AllTrim(SM0->M0_CGC) + "_" + AllTrim(cSigla) + ".PED""
	
	Local oArqRet := FCreate(cArq, 0, , .F. )
	
	FWrite(oArqRet, _aRet[1] )
	
	FClose(oArqRet)
Return