#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

/*/{Protheus.doc} F0700003
Monitor Integração Log de Saída
@author Alex Sandro 
@since 27/12/2016
@param cFiltro, caracter, filtro de browse
@Project MAN0000007423041_EF_000 - Log de Saída
/*/
User Function F0700003(cFiltro)
	Local oBrowse := FWMBrowse():New()
	
	oBrowse:SetAlias('P20')
	oBrowse:SetDescription('Monitor Integração Log de Saída')
	oBrowse:AddLegend( "P20_STATUS == '1' .AND. ! Empty(P20_DTHRR)", "BLUE", "Reprocessado"  )
	oBrowse:AddLegend( "P20_STATUS == '2'", "GREEN", "Sucessso"  )
	oBrowse:AddLegend( "P20_STATUS == '1'", "RED", "Falha"  )
   oBrowse:SetMenuDef("F0700003")
	If ! cFiltro==NIL
		oBrowse:SetFilterDefault( cFiltro )
	EndIf
	oBrowse:Activate()
Return

Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina Title 'Visualizar' 	Action 'VIEWDEF.F0700003' OPERATION 2 ACCESS 0

Return aRotina

Static Function ModelDef()
	Local oStruMod 	:= FWFormStruct(1,'P20')
	Local oModel	:= MPFormModel():New('M0700003') //Model com 7 caracteres

	oModel:AddFields('MASTER',, oStruMod)
	oModel:SetPrimaryKey({})
	oModel:SetDescription('Monitor Integração Log de Saída')
	oModel:GetModel('MASTER'):SetDescription('Monitor Integração Log de Saída')
Return oModel

Static Function ViewDef()
	Local oModel 	:= FWLoadModel('F0700003')
	Local oStruView := FWFormStruct(2,'P20')
	Local oView		:= FWFormView():New()

	oView:SetModel(oModel)
	oView:AddField('VIEW_MASTER', oStruView, 'MASTER')
	oView:CreateHorizontalBox('SUPERIOR', 100 )
	oView:SetOwnerView('VIEW_MASTER', 'SUPERIOR')
Return oView

/*/{Protheus.doc} F07ExP20

@author Alex Sandro 
@since 27/12/2016
@Project MAN0000007423041_EF_000 - Log de Saída
/*/
User Function F07ExP20()
	If P20->P20_STATUS == "2"
		MsgStop('WS Client já foi processado com sucesso anteriomente!!')
		Return
	EndIf

	If P20->P20_STATUS == "1" .and. ! Empty(P20->P20_DTHRR)
		MsgStop('WS Client já foi reprocessado anteriomente!!')
		Return
	EndIf

	If ! MsgYesno("Confirma o execução do WSC?")
		Return
	EndIf

	MsAguarde({|| ExecP20()},"Aguarde...","Reprocessando WS Client" ,.T.)

Return 

Static Function ExecP20()
	Local bExec := {|| .t. }
	Local aPar	:= {}
	Local cRet
	Local nRecno := P20->(Recno())
	LocaL nIDJOB := ''
	Local cRotina:= ''
	
	If "(" $ P20->P20_INPUT
		// Tratamento do do imput
		// Exemplo
		// Antes 'U_F0702902(01,000001,01,1232  ,  ,   ,NF,3,,10.4)'
		// no input a função poderá ter somente parametros com string e com a opcao de NIL
		// Depois 'U_F0702902("01","000001","01","1232  ","  ","   ","NF","3",,"10.4")'

		
		cRotina := Alltrim(P20->P20_INPUT)
		FWJsonDeserialize(cRotina,@cRotina)
		cRotina := StrTran(cRotina,',','","')
		cRotina := StrTran(cRotina,'(','("')
		cRotina := StrTran(cRotina,')','")')
		cRotina := StrTran(cRotina,'""','')
		cRotina := '{|x| ' + cRotina + '}'
		bExec := &cRotina
		eval(bExec)	
	Else
		cRotina := Alltrim(P20->P20_ROTINA)
		FWJsonDeserialize(Alltrim(P20->P20_INPUT),aPar)
		bExec := &('{|x| ' + cRotina + '(x)}')
		eval(bExec,aPar)	  
	EndIf
	
	cRet := ALLTRIM(P20->P20_OUTPUT)
	nIDJOB := P20->P20_ID

	P20->(DbGoto(nRecno))
	P20->(RecLock('P20',.F.))
	P20->P20_IDJOB := nIDJOB
	P20->P20_DTHRR  := FwTimeStamp()
	P20->(MsUnLock())

	AutoGrLog('')
	FErase(NomeAutoLog())
	AutoGrLog(cRet)
	MostraErro()

Return


/*/{Protheus.doc} F07Log20
Grava logs 
@author izac.ciszevski
@since 19/01/2017
@version undefined
@param cRotina, characters, descricao
@param cInput, characters, descricao
@param cOutput, characters, descricao
@param cStatus, characters, descricao
@param cAlias, characters, descricao
@param nOrdKey, numeric, descricao
@param cIndKey, characters, descricao
@Project MAN0000007423041_EF_000 - Funções de Suporte
/*/
User Function F07Log20(cRotina,cInput,cOutput,cStatus,cAlias,nOrdKey,cIndKey)
    Local aCampos   := {}
    Local cID       := U_FswIntegID()
    
    Default cRotina := ProcName(1)

     aCampos :=  {;
	                 {"P20_FILIAL", XFilial('P20')         },;
	                 {"P20_FILPRO", cFilAnt                },;
	                 {"P20_ID"    , cID                    },;
	                 {"P20_DTHR"  , FwTimeStamp()          },;
	                 {"P20_ROTINA", cRotina                },;
	                 {"P20_STATUS", cStatus                },;
	                 {"P20_INPUT" , cInput				   },;
	                 {"P20_OUTPUT", cOutput 			   },;
	                 {"P20_INDKEY", cAlias + '|' + StrZero(nOrdKey,2) + '|' + cIndKey   };
                 }

    GravaLog("F0700003", "MASTER", aCampos, 3)
    
    aCampos := ASize(aCampos, 0)
    aCampos := Nil

Return 


/*{Protheus.doc} GravaLog
Realiza manutenção (inclui,altera ou deleta) em um Registro com modelo MVC (Antiga ManutReg).
@Project MAN0000007423041_EF_000
*/

Static Function GravaLog(cFonte, cModelo, aCampos, nOperation, cRetorno )
	Local lOK    := .T.
	Local nCampo := 1
	Local oModel, oModelFields
	Local aError := {}
	
	Local oModelAnt := FwModelActive()

	Default cRetorno := ""
	
	BEGIN SEQUENCE

		oModel := FWLoadModel(cFonte)
		oModel:SetOperation(MODEL_OPERATION_INSERT)
		oModel:Activate()
	
		If nOperation != MODEL_OPERATION_DELETE
			lOk := .F.
			oModelFields := oModel:GetModel(cModelo)
			For nCampo := 1 to Len(aCampos)
				If oModelFields:CanSetValue(aCampos[nCampo][1])
					If ! (lOK := oModelFields:SetValue(aCampos[nCampo][1], aCampos[nCampo][2]))
						exit
					EndIf
				EndIf
			Next
		EndIf
		
		If !( lOK .and. (lOk := oModel:VldData() .and. oModel:CommitData()))
			aError := oModel:GetErrorMessage()
			cRetorno := "ERRO|" + aError[5] + " | " + aError[6] + " | " + aError[7]
		EndIf
		
		oModel:Destroy()
	//RECOVER
		cRetorno := "ERRO|MVC - Falha não identificada"
		lOK:= .F.
	END SEQUENCE

	If ValType(oModelAnt) == "O"
		FwModelActive(oModelAnt)
	EndIf

Return lOK


/*/{Protheus.doc} FswIntegID
Retorna um ID único para a integração
@author izac.ciszevski
@since 19/01/2017
@Project MAN0000007423041_EF_000 | Funções de Suporte
/*/
User Function FswIntegID()

	Local cIdInt := FwUUIDv4()
	
	FwLogMsg("INFO", /*cTransactionId*/, "SOAP", FunName(), "", cIdInt , "ID de integracao gerado", 0, 0, {})

Return cIdInt
