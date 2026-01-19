#Include 'Totvs.ch'
#include "fwmvcdef.ch"
// ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
// ±±³Funcao    ³ ECOA030  ³ Autor ³ Gregory Araujo        ³ Data ³15/04/2016³±± 
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Descricao ³ Browse da tabela de Logs de Webservices.                   ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Sintaxe   ³ U_ECOA030()                                                ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Parametros³                                                            ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Retorno   ³                                                            ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³ Uso      ³Especifico E-CORE                                           ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³                          ULTIMAS ALTERACOES                           ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±                                               
// ±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³            ³        ³                                                 ³±±
// ±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

User Function ECOA030()
  
   	Local aArea		:= GetArea()
	Private oBrowse    
	Private aRotina := MenuDef()
   	Private cCadastro := "Logs de WebServices"       
	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias( "SZ2" )
	
   	//Setando Filtro         
	oBrowse:SetDescription( "Logs de WebServices" )
	// oBrowse:DisableReport()
	//Ativa objeto browse
	oBrowse:Activate()

	RestArea(aArea)

Return

Static Function MenuDef()

	Local aRot := {}

	//Adicionando opções
	ADD OPTION aRot TITLE 'Visualizar' ACTION 'VIEWDEF.ECOA030' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
	ADD OPTION aRot TITLE 'Alterar'    ACTION 'u_A030ALT' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRot TITLE 'Excluir'    ACTION 'u_A030DEL' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 4
	
	
Return aRot

 Static Function ModelDef()

	Local oModel	:= Nil
	Local oStSZ6	:= FWFormStruct(1, 'SZ2')                 
 
	//Criando o modelo e os relacionamentos
	oModel := MPFormModel():New('ECOA030m')
	
	oModel:AddFields('SZ2MASTER',/*cOwner*/,oStSZ6)
	
	oModel:SetPrimaryKey({"Z2_FILIAL", "Z2_PRODUTO"})
	  
	//Setando as descrições
	oModel:SetDescription("Logs de WebServices")
	oModel:GetModel('SZ2MASTER'):SetDescription('Pre-nota')
	
Return oModel

Static Function ViewDef()

	Local oView
	Local oModel	:= FWLoadModel('ECOA030')
	Local oStSZ6	:= FWFormStruct(2, "SZ2")
    
    //Criando a View
    oView := FWFormView():New()
    oView:SetModel(oModel)               
    
    //Adicionando os campos do cabeçalho e o grid dos filhos
    oView:AddField('VIEW_SZ2',oStSZ6,'SZ2MASTER')
   
    //Setando o dimensionamento de tamanho
    oView:CreateHorizontalBox('TELA',100)
    
    //Força o fechamento da janela na confirmação
    //oView:SetCloseOnOk({||.T.})
    
    //Amarrando a view com as box
    oView:SetOwnerView('VIEW_SZ2','TELA')
                                                               
Return oView   

User Function A030ALT(cAlias, nReg, nOpc)

	AxAltera(cAlias, nReg, nOpc, , {"Z2_GERAME"})

Return    

 //  Função AxDeleta
 //    Parâmetros
 //        + cAlias      , Caractere       , Alias da tabela
 //        + nReg        , Numérico        , Número do registro posicionado (RecNo)
 //        + nOpc        , Numérico        , Número da opção sendo o padrão 5 de Exclusão
 //        + cTransact   , Caractere       , Função que será executada dentro da transação
 //        + aCpos       , Array           , Array com nome dos campos que serão exibidos
 //        + aButtons    , Array           , Botões que serão adicionados no Outras Ações dentro da tela de edição
 //        + aParam      , Array           , Funções que serão executadas sendo: 
//  [1] = Antes de Exibir a tela; [2] = Ao clicar no Confirmar (TudoOk); [3] = Após o confirmar dentro da transação; [4] = Após o confirmar fora da transação
 //        + aAuto       , Array           , Indica os campos em uma execucação automática
 //        + lMaximized  , Lógico          , Se .T. a janela virá maximizada, senão ela virá com o tamanho um pouco menor
 //    Retorno
 //        + nOpca       , Numérico        , Retorna 1 se o usuário clicou em Confirmar ou 2 se foi em Cancelar ou 3 se houve alguma falha ao acionar a tela
 

User Function A030DEL(cAlias, nReg, nOpc)
local aParam := {{|| Nil},{|| TOKDSZ2(nReg)},{|| Nil},{|| FTDSZ2(nReg)}}
//Local aParam	:=	{ {|| Nil}, {|| Aviso(STR0001,STR0002,{STR0003,STR0004}) == 1 },{|| Processa({||ExcCvf(CTS->CTS_CODPLA)})},{|| Nil}}
	AxDeleta(cAlias, nReg, nOpc,/*cTransact */,/*aCpos */,/*aButtons*/,aParam/*aParam*/)
Return    

static function FTDSZ2(nReg)
local aRegAre:=SZ2->(getarea())
SZ2->(Dbgoto(nReg))
if SZ2->(Deleted())
	FwAlertSucess("Resgistro excluido com Sucesso !","WorkLogID - Exclusão")
endif
restarea(aRegAre)
return(.T.)	
//458135

static function TOKDSZ2(nReg)
local aRegAre:=SZ2->(getarea())
Local cPedido  := ''
Local cMedicao := ''
Local lRet := .T.
SZ2->(Dbgoto(nReg))
cPedido:=SZ2->Z2_PEDIDO
cMedicao:=SZ2->Z2_MEDICAO 
lTemPV   	:=!(Empty(cPedido))
lTemMD   	:=!(Empty(cMedicao))
if lTemPV .or. lTemMD
	FWAlertWarning("WorkLog ID já tem "+iif(lTemMD,"*Medição* ("+cMedicao+")",'')+" "+iif(lTemPV,"*Pedido de Venda* ("+cPedido+")",''))
    lRet:= .F.
endif
restarea(aRegAre)
Return(lRet)


    