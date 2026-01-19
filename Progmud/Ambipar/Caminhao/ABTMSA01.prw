//+----------------------------------------------------------------------------------------------+//
//|Empresa   - Logithink                                                                         |//
//|          - Av Dr Jose Bonifacio Coutinho Nogueira, 150, Campinas/SP                          |//
//|          - Fone: 4003-6585                                                                   |//
//|          - Site: www.logithink.it                                                            |//
//+----------------------------------------------------------------------------------------------+//
//|Programa  | MVCZL1                | Autor | Alexandre Marson          | Data |  09/06/2021    |//
//+----------------------------------------------------------------------------------------------+//
//|Uso       | AMBIPAR                                                                           |//
//+----------------------------------------------------------------------------------------------+//

#include 'protheus.ch'
#include 'fwmvcdef.ch'

#define MODEL_FORMSTRUCT 		1
#define VIEW_FORMSTRUCT  		2

#define FUNCTION_NAME 			"ABTMSA01"

#define MASTER_MODEL_NAME 		"MODELZL1"
#define MASTER_FORM_NAME 		"FORMZL1"
#define MASTER_VIEW_NAME 		"VIEWZL1"

#define MASTER_TABLE			"ZL1"
#define MASTER_TABLE_PK			{"ZL1_FILIAL","ZL1_FILORI","ZL1_VIAGEM","ZL1_LATITU","ZL1_LONGET"}

#define FUNCTION_DESCRIPTION	"Integracao Omnilink x WebCol"
#define MODEL_DESCRIPTION		"Integracao Omnilink x WebCol"


User Function ABTMSA01()

	Local aArea			:= GetArea()

	Private oBrwZBM		:= Nil

	BEGIN SEQUENCE

		If !AliasInDic(MASTER_TABLE)
			Help(,,'NOX3X2IX',,'Dicionario de dados desatualizado',1,0,,,,,, {'Atualize o dicionario de dados'})
			Break
		EndIf

		ChkFile(MASTER_TABLE)

		oBrwZBM := FWMBrowse():New()
		oBrwZBM:SetDescription( FUNCTION_DESCRIPTION )
		oBrwZBM:SetAlias( MASTER_TABLE )
		oBrwZBM:AddLegend("ZL1_STATUS=='0'"		,"BR_VERMELHO"  	,"Pendente"    	)
		oBrwZBM:AddLegend("ZL1_STATUS=='1'"		,"BR_VERDE"  	    ,"Integrado"  	)
		oBrwZBM:AddLegend("ZL1_STATUS=='E'"		,"BR_PRETO"  	    ,"Erro"  		)

		oBrwZBM:Activate()

	END SEQUENCE

	RestArea( aArea )

Return( Nil )


Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina TITLE 'Visualizar'	ACTION 'VIEWDEF.'+FUNCTION_NAME OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE 'Alterar'		ACTION 'VIEWDEF.'+FUNCTION_NAME OPERATION 4 ACCESS 0
	ADD OPTION aRotina TITLE 'Legenda'		ACTION 'U_ABTMSA1L'				OPERATION 6 ACCESS 0
	ADD OPTION aRotina TITLE 'Integrar'		ACTION 'U_ABTMSA1I'				OPERATION 6 ACCESS 0

Return( aRotina )


Static Function Modeldef()
	local oStruZL1	:= FWFormStruct(MODEL_FORMSTRUCT, MASTER_TABLE)
	local oModel	:= Nil

	oModel := MPFormModel():New(MASTER_MODEL_NAME,/*bPre*/,/*bPost*/,/*bCommit*/,/*bCancel*/)
	oModel:AddFields(MASTER_FORM_NAME, Nil, oStruZL1)
	oModel:SetDescription( MODEL_DESCRIPTION )
	oModel:GetModel(MASTER_FORM_NAME):SetDescription( FUNCTION_DESCRIPTION )
	oModel:SetPrimaryKey( MASTER_TABLE_PK )

Return( oModel )


Static Function ViewDef()
	local oView		:= Nil
	local oModel	:= FWLoadModel(FUNCTION_NAME)
	local oStruZL1	:= FWFormStruct(VIEW_FORMSTRUCT, MASTER_TABLE)

	oView := FWFormView():New()
	oView:SetModel(oModel)

	oView:AddField(MASTER_VIEW_NAME, oStruZL1, MASTER_FORM_NAME)
	oView:CreateHorizontalBox('TELA', 100)
	oView:SetOwnerView(MASTER_VIEW_NAME, 'TELA')

Return( oView )


User Function ABTMSA1L()
	Local aLegenda := {;
		{'BR_VERMELHO'	,"Pendente"		},;
		{'BR_VERDE'		,"Integrado"	},;
		{'BR_PRETO'		,"Erro"			};
		}

	BrwLegenda(FUNCTION_DESCRIPTION,"Legenda",aLegenda)

Return( Nil )


User Function ABTMSA1I()

	Processa({||fABTMS1I()}, "Integrador Omnilink x WebCol", "Aguarde...")

Return( Nil )

Static Function fABTMS1I()
	ProcRegua(2)

	IncProc("Processando Omnilink...")
	U_APIOMNIL()

	IncProc("Processando WebCol...")
	U_APIWEBCOL()
Return( Nil )
