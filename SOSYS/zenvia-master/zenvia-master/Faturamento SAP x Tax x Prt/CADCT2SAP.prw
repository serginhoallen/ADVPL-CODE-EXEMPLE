*******************************************************************************
*+---------------------------------------------------------------------------+*
*|Fonte       | CADCT2SAPSAP | Autor |     SOSYS  BUSINESS INSIGHT	         |*
*+------------+--------------------------------------------------------------+*
*|Data	      | 15/01/2024	                        		  				 |*
*+------------+--------------------------------------------------------------+*
*|Descricao   | Função de apresentação do browse CT2  e integracao com o sap |*
*+------------+--------------------------------------------------------------+*
*|Solicitante | ZENVIA                                                       |*
*+------------+--------------------------------------------------------------+*
*|Arquivos    |	                                                             |*
*+------------+--------------------------------------------------------------+*
*|	ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL   		                 |*
*+---------------------------------------------------------------------------+*
*| Programador	          |	Data	    |		Funcao e Descricao           |*
*+-------------------+-------------+-----------------------------------------+*
*| Eduardo Vasconcelos    | 15/01/2024  |      Criação da funcao             |*
*|                                                                           |*
*+-------------------+-------------+-----------------------------------------+*


//Bibliotecas
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'

//Variáveis Estáticas
Static cTitulo := "Central integração - SAP"

/*/{Protheus.doc} CADCT2SAP
Função de apresentação do browse CT2 na tela 
@author Eduardo Vasconcelos
@since 15/01/2024
@version 1.0
	@return Nil, Função não tem retorno
	@example
/*/

User Function CADCT2SAP()
	Local aArea   := GetArea()
	Local oBrowse
	Local cFunBkp := FunName()
	Local cDataMes   := dtos(FirstDate(date())) 
	
	SetFunName("CADCT2SAP")
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("CT2")
	oBrowse:SetDescription(cTitulo)
	If alltrim(cFilant) == "0601"
		oBrowse:SetFilterDefault( "CT2_FILIAL = '0601' .AND. CT2_DC <> '4' .AND. CT2_LOTE = '008850' .AND. CT2_DATA > '20240301'" ) //SÓ VAI MANDAR BAIXA
	else 
    	oBrowse:SetFilterDefault( "CT2_FILIAL = '0104' .AND. CT2_DC <> '4' .AND. CT2_DATA > '"+cDataMes +"'" )
	Endif

	oBrowse:AddLegend( "CT2->CT2_FLGSAP == .F. ", "YELLOW",    "Lancamento nao enviado ao SAP" )
    oBrowse:AddLegend( "CT2->CT2_FLGSAP == .T. ", "GREEN",    "Lancamento enviado ao SAP" )
	
	//Ativa a Browse
	oBrowse:Activate()
	
	SetFunName(cFunBkp)
	RestArea(aArea)
Return Nil



Static Function MenuDef()
	Local aRot := {}
	
	//Adicionando opções
	
	ADD OPTION aRot TITLE 'Enviar Lancamentos para o SAP'    ACTION 'U_FATENVSAP()' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5

Return aRot



Static Function ModelDef()

	Local oModel := Nil
	Local oStCT2 := FWFormStruct(1, "CT2")
	
	

	oModel := MPFormModel():New("CADCT2SAPM",/*bPre*/, /*bPos*/,/*bCommit*/,/*bCancel*/) 
    //oModel:GetModel('FORMCT2'):SetLoadFilter(, "CT2_FILIAL = '0104' " )
	oModel:AddFields("FORMCT2",/*cOwner*/,oStCT2)
	oModel:GetModel("FORMCT2"):SetDescription(+cTitulo)

Return oModel

Static Function ViewDef()
	Local aStruCT2	:= CT2->(DbStruct())
	Local oModel := FWLoadModel("CADCT2SAP")
	Local oStCT2 := FWFormStruct(2, "CT2")  
	Local oView := Nil


	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField("VIEW_CT2", oStCT2, "FORMCT2")
	oView:CreateHorizontalBox("TELA",100)
	oView:EnableTitleView('VIEW_CT2', 'Dados - '+cTitulo )  
	oView:SetCloseOnOk({||.T.})
	oView:SetOwnerView("VIEW_CT2","TELA")
	
Return oView
