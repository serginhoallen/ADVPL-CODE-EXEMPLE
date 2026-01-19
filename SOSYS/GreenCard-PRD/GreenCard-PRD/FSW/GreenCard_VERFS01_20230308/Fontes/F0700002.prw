#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

/*/{Protheus.doc} F0700002
Monitor Integração Log de Entrada
@author Alex Sandro 
@since 27/12/2016
@param cFiltro, caracter, filtro de browse
@Project MAN0000007423041_EF_000 - Log de Entrada
/*/
User Function F0700002(cFiltro)
	Local oBrowse := FWMBrowse():New()
	
	oBrowse:SetAlias('P19')
	oBrowse:SetDescription('Monitor Integração Log de Entrada')
	oBrowse:AddLegend( "P19_STATUS == '1'", "YELLOW", "Criado"  )
	oBrowse:AddLegend( "P19_STATUS == '2'", "GREEN", "Sucessso"  )
	oBrowse:AddLegend( "P19_STATUS == '3'", "RED", "Falha"  )
    oBrowse:SetMenuDef("F0700002")
	
	If ! cFiltro == NIL
		oBrowse:SetFilterDefault ( cFiltro )
	EndIf
	oBrowse:Activate()
Return

Static Function MenuDef()
	Local aRotina := {}
	
	ADD OPTION aRotina Title 'Visualizar' 	Action 'VIEWDEF.F0700002' OPERATION 2 ACCESS 0

Return aRotina

Static Function ModelDef()
	Local oStruMod 	:= FWFormStruct(1,'P19')
	Local oModel	:= MPFormModel():New('M0700002') //Model com 7 caracteres

	oModel:AddFields('MASTER',, oStruMod)
	oModel:SetPrimaryKey({})
	oModel:SetDescription('Monitor Integração Log de Entrada')
	oModel:GetModel('MASTER'):SetDescription('Monitor Integração Log de Entrada')
Return oModel

Static Function ViewDef()
	Local oModel 	:= FWLoadModel('F0700002')
	Local oStruView := FWFormStruct(2,'P19')
	Local oView		:= FWFormView():New()

	oView:SetModel(oModel)
	oView:AddField('VIEW_MASTER', oStruView, 'MASTER')
	oView:CreateHorizontalBox('SUPERIOR', 100 )
	oView:SetOwnerView('VIEW_MASTER', 'SUPERIOR')
Return oView


/*/{Protheus.doc} F07Log19
Grava logs 
@author izac.ciszevski
@since 19/01/2017
@version undefined
@param cID, character, Nome da Tabela para Busca
@param cRotina, character, Nome da Rotina executando
@param xInfo, undefined, Conteúdo a ser logado
@Project MAN0000007423041_EF_000 - Funções de Suporte
/*/
User Function F07Log19(cID, xInfo, cRotina)
    Local aCampos := {}
    Local cTrace  := SuperGetMv("FS_WSTRACE",,"2")  //1 | Habilitado; 2 | Desabilitado
    Local nRecLog := 0
    
    Default cRotina := ProcName(1)
    Default xInfo   := ""

    If cTrace == "1"
        aCampos :=  {;
                        {"P19_FILIAL", XFilial('P19')         },;
                        {"P19_ID"    , cID                    },;
                        {"P19_DTHRI" , FwTimeStamp()          },;
                        {"P19_ROTINA", cRotina                },;
                        {"P19_STATUS", "1"                    },;
                        {"P19_INPUT" , FwJsonSerialize(xInfo) };
                    }

        GravaLog("F0700002", "MASTER", aCampos, 3)
        nRecLog := P19->(Recno())
    EndIf

    aCampos := ASize(aCampos, 0)
    aCampos := Nil

Return nRecLog

/*/{Protheus.doc} F07Alt19
Grava logs 
@author izac.ciszevski
@since 19/01/2017
@version undefined
@param nRecLog, numeric, descricao
@param cRetorno, characters, descricao
@param lSucesso, logical, descricao
@param cAlias, characters, descricao
@param nOrdKey, numeric, descricao
@param cIndKey, characters, descricao
@Project MAN0000007423041_EF_000 - Funções de Suporte

/*/
User Function F07Alt19(nRecLog, cRetorno, lSucesso, cAlias, nOrdKey, cIndKey)
    Local aCampos   := {}
    Local cTrace    := SuperGetMv("FS_WSTRACE", , "2")  //1 | Habilitado; 2 | Desabilitado
    
    Default nOrdKey := 1
    Default cIndKey := ""
        
    If cTrace == "1"
        P19->(DbGoTo(nRecLog))

        aCampos :=  {;
                        {"P19_INDKEY", Left(cAlias + '|' + StrZero(nOrdKey,2) + '|' + cIndKey,Len(P19->P19_INDKEY)) },;
                        {"P19_STATUS", If(lSucesso,"2","3")                                                         },;
                        {"P19_DTHRF" , FwTimeStamp()                                                                },;
                        {"P19_OUTPUT", cRetorno                                                                     };
                    }

        GravaLog("F0700002", "MASTER", aCampos, 4)

    EndIf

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
