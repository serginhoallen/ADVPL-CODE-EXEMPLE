#INCLUDE 'TOTVS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'FILEIO.CH'

/*/{Protheus.doc} F0100710

Controle de arquivos Nexxera

@type function
@version  
@author Fábio Cazarini
@since 25/02/2022
@return NIL
/*/
User Function F0100710()
	Local oBrowse := FWMBrowse():New()
	
	oBrowse:SetAlias('PB1')
	oBrowse:SetDescription('Controle de arquivos Nexxera')
	oBrowse:AddLegend( "PB1_STATUS == '0'", "YELLOW"    , "Não processado"  )
	oBrowse:AddLegend( "PB1_STATUS == '1'", "GREEN"     , "Processado"      )
	oBrowse:AddLegend( "PB1_STATUS == '2'", "RED"       , "Falha"           )
    oBrowse:SetMenuDef("F0100710")
	
	oBrowse:Activate()
Return

Static Function MenuDef()
	Local aRotina := {}
	
	ADD OPTION aRotina Title 'Visualizar' 	Action 'VIEWDEF.F0100710' OPERATION 2 ACCESS 0

Return aRotina

Static Function ModelDef()
	Local oStruMod 	:= FWFormStruct(1,'PB1')
	Local oModel	:= MPFormModel():New('M0100710') 

	oModel:AddFields('MASTER',, oStruMod)
	oModel:SetPrimaryKey({})
	oModel:SetDescription('Controle de arquivos Nexxera')
	oModel:GetModel('MASTER'):SetDescription('Controle de arquivos Nexxera')
Return oModel

Static Function ViewDef()
	Local oModel 	:= FWLoadModel('F0100710')
	Local oStruView := FWFormStruct(2,'PB1')
	Local oView		:= FWFormView():New()

	oView:SetModel(oModel)
	oView:AddField('VIEW_MASTER', oStruView, 'MASTER')
	oView:CreateHorizontalBox('SUPERIOR', 100 )
	oView:SetOwnerView('VIEW_MASTER', 'SUPERIOR')
Return oView


/*/{Protheus.doc} FSWPB1

Grava dados do arquivo enviado / recebido na PB1

@type function
@version  
@author Fábio Cazarini
@since 08/03/2022
@param cStatus, character, status 1=Processado;2=Falha
@param aArquivo, array, arquivo a enviar (com demais atributos do arquivo)
@param cOpera, character, Operação: 
@return lRet, logical, sucesso?
/*/
User Function FSWPB1(cStatus, aArquivo, cOpera, cReceiver)
    Local aCampos   := {}
    Local cID       := FwUUIDv4()
	Local nTaman	:= 0
	Local dDtArq	:= CTod("//")
	Local cHrArq	:= ""
    Local cRotina 	:= ProcName(1)
	Local cSender	:= ""
	Local lRet		:= .F.
	Local cDtHr		:= FwTimeStamp()

	Default cReceiver	:= ""

	If cOpera == "R"
		cArqui	:= aArquivo[6]
		cSender	:= aArquivo[2]
		nTaman	:= aArquivo[3]
		dDtArq	:= aArquivo[4]
		cHrArq	:= aArquivo[5]
	Else
		cArqui	:= aArquivo[1]
		cSender	:= cReceiver
		nTaman	:= aArquivo[2]
		dDtArq	:= aArquivo[3]
		cHrArq	:= aArquivo[4]
	Endif

    aCampos :=  {;
					{"PB1_FILIAL"	, XFilial('PB1')	},;
					{"PB1_ID"		, cID				},;
					{"PB1_ARQUI"    , cArqui			},;
					{"PB1_OPERA"  	, cOpera			},; // E=Envio;R=Recebimento
					{"PB1_TAMAN"	, nTaman			},;	// 12,02
					{"PB1_DTARQ"	, dDtArq			},;
					{"PB1_HRARQ" 	, cHrArq			},;
					{"PB1_ROTINA"	, cRotina			},;
					{"PB1_SENDER"	, cSender			},;
					{"PB1_STATUS"	, cStatus			},;	// 1=Processado;2=Falha
					{"PB1_DTHR"		, cDtHr				};
                }

    lRet := GravaPB1("F0100710", "MASTER", aCampos, 3)
    
    aCampos := ASize(aCampos, 0)
    aCampos := Nil

Return lRet


/*/{Protheus.doc} GravaPB1

Gravação MVC na tabela PB1

@type function
@version  
@author Fábio Cazarini
@since 08/03/2022
@param cFonte, character, rotina
@param cModelo, character, model
@param aCampos, array, campos a gravar
@param nOperation, numeric, operação: 3 = inclusão
@param cRetorno, character, retorno com o erro
@return lOk, logical, sucesso?
/*/
Static Function GravaPB1(cFonte, cModelo, aCampos, nOperation, cRetorno)
	Local lOK    		:= .T.
	Local nCampo 		:= 1
	Local oModel		:= NIL
	Local oModelFields	:= NIL
	Local aError 		:= {}
	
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
