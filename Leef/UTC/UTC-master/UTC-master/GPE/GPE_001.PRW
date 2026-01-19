//Bibliotecas
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#INCLUDE 'TOPCONN.CH'
#include 'totvs.ch'
#include "TBICONN.CH"
//Variáveis Estáticas
Static cTitulo := "Cálculo PLR  Funcionário"

/*/{Protheus.doc} zMVCMd1
Função para cadastro de Grupo de Produtos (SBM), exemplo de Modelo 1 em MVC
@author Atilio
@since 17/08/2015
@version 1.0
@return Nil, Função não tem retorno
@example
u_zMVCMd1()
@obs Não se pode executar função MVC dentro do fórmulas
/*/

User Function GPE_001()
	Local aArea   := GetArea()
	Local oBrowse

	//Instânciando FWMBrowse - Somente com dicionário de dados
	oBrowse := FWMBrowse():New()

	//Setando a tabela de cadastro de Autor/Interprete
	oBrowse:SetAlias("ZZ4")

	//Setando a descrição da rotina
	oBrowse:SetDescription(cTitulo)

	//Legendas
	//oBrowse:AddLegend( "SBM->BM_PROORI == '1'", "GREEN",    "Original" )
	//oBrowse:AddLegend( "SBM->BM_PROORI == '0'", "RED",    "Não Original" )

	//Ativa a Browse
	oBrowse:Activate()

	RestArea(aArea)
Return Nil

/*---------------------------------------------------------------------*
| Func:  MenuDef                                                      |
| Autor: Daniel Atilio                                                |
| Data:  17/08/2015                                                   |
| Desc:  Criação do menu MVC                                          |
| Obs.:  /                                                            |
*---------------------------------------------------------------------*/

Static Function MenuDef()
	Local aRot := {}

	//Adicionando opções
	ADD OPTION aRot TITLE 'Visualizar' ACTION 'VIEWDEF.GPE_001' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
	// ADD OPTION aRot TITLE 'Legenda'    ACTION 'u_zMVC01Leg'     OPERATION 6                      ACCESS 0 //OPERATION X
	ADD OPTION aRot TITLE 'Incluir'    ACTION 'VIEWDEF.GPE_001' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
	ADD OPTION aRot TITLE 'Alterar'    ACTION 'VIEWDEF.GPE_001' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRot TITLE 'Excluir'    ACTION 'VIEWDEF.GPE_001' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5
	ADD OPTION aRot TITLE "Imp. Dados" ACTION "MsgRun('Coletando dados de usuário(s)','Relatório',{|| U_fFech(0) })" 	OPERATION 9 ACCESS 0
	ADD OPTION aRot TITLE "Excluir em Lote" ACTION "MsgRun('Coletando dados de usuário(s)','Relatório',{|| U_fFech(1) })" 	OPERATION 9 ACCESS 0
	ADD OPTION aRot TITLE "Fechar mês" ACTION "MsgRun('Coletando dados de usuário(s)','Relatório',{|| U_fFech(1) })" 	OPERATION 9 ACCESS 0
Return aRot

/*---------------------------------------------------------------------*
| Func:  ModelDef                                                     |
| Autor: Daniel Atilio                                                |
| Data:  17/08/2015                                                   |
| Desc:  Criação do modelo de dados MVC                               |
| Obs.:  /                                                            |
*---------------------------------------------------------------------*/

Static Function ModelDef()
	//Criação do objeto do modelo de dados
	Local oModel := Nil

	//Criação da estrutura de dados utilizada na interface
	Local oStZZ4 := FWFormStruct(1, "ZZ4")

	//Instanciando o modelo, não é recomendado colocar nome da user function (por causa do u_), respeitando 10 caracteres
	oModel := MPFormModel():New("GPE_001M",/*bPre*/, /*bPos*/,/*bCommit*/,/*bCancel*/)

	//Atribuindo formulários para o modelo
	oModel:AddFields("FORMZZ4",/*cOwner*/,oStZZ4)

	//Setando a chave primária da rotina
	oModel:SetPrimaryKey({'ZZ4_FILIAL','ZZ4_MAT'})

	//Adicionando descrição ao modelo
	oModel:SetDescription("Modelo de Dados do Cadastro "+cTitulo)

	//Setando a descrição do formulário
	oModel:GetModel("FORMZZ4"):SetDescription("Formulário do Cadastro "+cTitulo)
Return oModel

/*---------------------------------------------------------------------*
| Func:  ViewDef                                                      |
| Autor: Daniel Atilio                                                |
| Data:  17/08/2015                                                   |
| Desc:  Criação da visão MVC                                         |
| Obs.:  /                                                            |
*---------------------------------------------------------------------*/

Static Function ViewDef()
	//Criação do objeto do modelo de dados da Interface do Cadastro de Autor/Interprete
	Local oModel := FWLoadModel("GPE_001")

	//Criação da estrutura de dados utilizada na interface do cadastro de Autor
	Local oStSBM := FWFormStruct(2, "ZZ4")  //pode se usar um terceiro parâmetro para filtrar os campos exibidos { |cCampo| cCampo $ 'SBM_NOME|SBM_DTAFAL|'}

	//Criando oView como nulo
	Local oView := Nil

	//Criando a view que será o retorno da função e setando o modelo da rotina
	oView := FWFormView():New()
	oView:SetModel(oModel)

	//Atribuindo formulários para interface
	oView:AddField("VIEW_ZZ4", oStSBM, "FORMZZ4")

	//Criando um container com nome tela com 100%
	oView:CreateHorizontalBox("TELA",100)

	//Colocando título do formulário
	//oView:EnableTitleView('VIEW_ZZ4', '' )

	//Força o fechamento da janela na confirmação
	oView:SetCloseOnOk({||.T.})

	//O formulário da interface será colocado dentro do container
	oView:SetOwnerView("VIEW_ZZ4","TELA")
Return oView

User Function fFech(nOpc)


	Local     aPergs := {}
	Local     cBoxProd := SPACE(15)
    Local cDePer:=""
    Local cAtePer:=""
	Local bOK			:= {|| .T.}
	Local aButtons	:= {}
	Local lCentered	:= .T.
	Local nPosX		:= 0
	Local nPosY		:= 0
	Local oDlg			:= nil
	Local cLoad		:= "GPE_001.PRB"
	Local lCanSave	:= .T.
	Local lUserSave	:= .T.
	Local     aRet := {}
	Local cTitle:=""
	Local cMotAbono:=SPACE(15)
	Local cDeMat:=SPACE(15)
	Local cAteMat:=SPACE(15)
	aAdd(aPergs,{1,"De Filial " ,Space(4),"@E 9999"   ,"","","", 50,.T.}) //1
	aAdd(aPergs,{1,"Até Filial" ,Space(4),"@E 9999"   ,"","","", 50,.T.})//2
	aAdd(aPergs,{1,"De Matricula " ,Space(15),"@E 999999"   ,"","","", 50,.T.})//3
	aAdd(aPergs,{1,"Até Matricula " ,Space(15),"@E 999999"   ,"","","", 50,.T.})//4
	aAdd(aPergs,{1,"De Período " ,Space(15),"@R 99/9999"   ,"","","", 50,.T.})//5
	aAdd(aPergs,{1,"Até Período " ,Space(15),"@R 99/9999"   ,"","","", 50,.T.})//6
	aAdd(aPergs,{1,"De Turno Trab. " ,Space(80),"@!"   ,"","","", 80,.T.})//7
	aAdd(aPergs,{1,"Até Turno Trab. " ,Space(80),"@!"   ,"","","", 80,.T.})//8
	If nOpc=0
		cTitle:="FECHAMENTO MENSAL"
		aAdd(aPergs,{1,"Cód Abono " ,"'002', '004', '006', '011', '012', '013', '014', '015', '016'","@!"   ,"","","", 80,.T.}) //9
		aAdd(aPergs,{1,"Cód Verbas " ,"'002', '004', '006', '011', '012', '013', '014', '015', '016'","@!"   ,"","","", 80,.T.}) //10
	ELSE
		cTitle:="EXCLUSÃO MENSAL EM LOTE"
	EndIf
	If ParamBox(aPergs ,cTitle,aRet,bOK, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )

		cDeMat:=aRet[3]
		cAteMat:=aRet[4]


		If nOpc=0
		cDePer:=SubStr( aRet[5], 3, 4 )+ SubStr( aRet[5], 1, 2 )+ "01"
		cAtePer:=SubStr( aRet[6], 3, 4 )+SubStr( aRet[6], 1, 2 )+ "31"
			cMotAbono:=aRet[9]
			MsAguarde({|| fQuery1(cDePer,cAtePer,cMotAbono,cDeMat,cAteMat)}, "Aguarde...", "Processando Registros...")
		ElseIf nOpc=1
		cDePer:=aRet[5]
		cAtePer:=aRet[6]
			MsAguarde({|| fDelZZ4(cDePer,cAtePer,cDeMat,cAteMat)}, "Aguarde...", "Processando Registros...")
		Endif
	EndIf
Return
Static Function fDelZZ4(cDePer,cAtePer,cDeMat,cAteMat)
	Local aArSPH  := GetArea()
	Local nAtual := 0
	Local nTotal := 0
	Local cQuery:=""
	cQuery +=  "SELECT *"
	cQuery += "FROM ZZ4010"
	cQuery += "WHERE  ZZ4_MAT >= '" + cDeMat + "'"
	cQuery += "AND ZZ4_MAT >= '"+ cAteMat + "'"
	cQuery += "AND ZZ4_PERIOD >= '"+cDePer +"'"
	cQuery += "AND ZZ4_PERIOD <= '"+cAtePer+"'"
	//cQuery += "	ZZ4_FILIAL IN('')"
	cQuery := ChangeQuery(cQuery)
	TcQuery cQuery New Alias "QRY"
	//Conta quantos registros existem, e seta no tamanho da régua
	Count To nTotal
	QRY->(DbGoTop())
	While !QRY->( EOF() )
		dbSelectArea("ZZ4")
		ZZ4->(dbsetorder(1))
		If ZZ4->(DbSeek(XFilial("ZZ4") + ZZ4->ZZ4_MAT+ZZ4->ZZ4_PERIOD))

			RecLock("ZZ4", .F.)
			ZZ4->ZZ4_FILIAL := QRY->PH_FILIAL
			ZZ4->ZZ4_MAT := QRY->PH_MAT
			ZZ4->ZZ4_NOME := QRY->RA_NOMECMP
			ZZ4->ZZ4_HRABSE:=cValToChar(QRY->ZZ4_HRABSE)
			ZZ4->ZZ4_PERIOD:=  SubStr( cValToChar(QRY->PH_PERIO), 5, 2 ) +  SubStr( cValToChar(QRY->PH_PERIO), 1, 4 )
			ZZ4->(MsUnlock())

		EndIf
		nAtual++
		MsProcTxt("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
		QRY->( dbSkip() )
		Sleep( 100 )
		ZZ4->(DbCloseArea())
	EndDo
	QRY->(DbCloseArea())
	RestArea(aArSPH)
Return


Static Function fQuery1(cDePer,cAtePer,cMotAbono,cDeMat,cAteMat)


	Local aArSPH  := GetArea()
	Local nAtual := 0
	Local nTotal := 0
	Local cQuery:=""
	//Executa a consulta


	//Percorre todos os registros da query

	cQuery +=  "SELECT PH_FILIAL, "
	cQuery += "       PH_MAT, "
	cQuery += "       RA_NOMECMP, "
	cQuery += "       PH_ABONO, "
	cQuery += "      SUM( PH_QUANTC) AS ZZ4_HRABSE, "
	cQuery += "      SUBSTRING(PH_DATA,1,6) AS PH_PERIO "
	cQuery += " FROM SPH010"
	cQuery += "     INNER JOIN SRA010 ON PH_FILIAL = RA_FILIAL"
	cQuery += "                          AND PH_MAT = RA_MAT"
	cQuery += " WHERE PH_DATA >= '"+ cDePer + "'"
	cQuery += "      AND PH_DATA <= '"+ cAtePer + "'"
	cQuery += "      AND PH_ABONO IN ("+ cMotAbono +")"
	cQuery += "      AND PH_MAT >= '"+ cDeMat +"'"
	cQuery += "      AND PH_MAT <= '"+ cAteMat +"'"
	cQuery += "      AND   SRA010.D_E_L_E_T_=''"
	cQuery += "      AND   SPH010.D_E_L_E_T_=''"
	cQuery += "	  GROUP BY PH_FILIAL,PH_MAT,RA_NOMECMP,PH_ABONO,SUBSTRING(PH_DATA,1,6)"
	cQuery := ChangeQuery(cQuery)
	TcQuery cQuery New Alias "QRY"
	//Conta quantos registros existem, e seta no tamanho da régua
	Count To nTotal
	QRY->(DbGoTop())
	While !QRY->( EOF() )
		dbSelectArea("ZZ4")
		ZZ4->(dbsetorder(1))
		If !ZZ4->(DbSeek(XFilial("ZZ4") + ZZ4->ZZ4_MAT+ZZ4->ZZ4_PERIOD))

			RecLock("ZZ4", .T.)
			ZZ4->ZZ4_FILIAL := QRY->PH_FILIAL
			ZZ4->ZZ4_MAT := QRY->PH_MAT
			ZZ4->ZZ4_NOME := QRY->RA_NOMECMP
			ZZ4->ZZ4_HRABSE:=cValToChar(QRY->ZZ4_HRABSE)
			ZZ4->ZZ4_PERIOD:=  SubStr( cValToChar(QRY->PH_PERIO), 5, 2 ) +  SubStr( cValToChar(QRY->PH_PERIO), 1, 4 )
			ZZ4->(MsUnlock())
		Else

		EndIf
		nAtual++
		MsProcTxt("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
		QRY->( dbSkip() )
		Sleep( 100 )
		ZZ4->(DbCloseArea())
	EndDo
	QRY->(DbCloseArea())
	RestArea(aArSPH)
Return







User Function zMVC01Leg()
	Local aLegenda := {}

	//Monta as cores
	AADD(aLegenda,{"BR_VERDE",        "Original"  })
	AADD(aLegenda,{"BR_VERMELHO",    "Não Original"})

	BrwLegenda("Grupo de Produtos", "Procedencia", aLegenda)
Return