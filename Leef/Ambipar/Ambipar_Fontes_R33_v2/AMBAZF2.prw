#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} AMBAZF2
Cadastro de Ativos Controlados
@author Fabio S. Assarice	
@since 15/06/2017
@version P11.8
@return N/A
@description - Manutenção do cadastro de ativos que são controlados por contas 
/*/


user function AMBAZF2()
	Local 	aCores 		:= 	{}
	Local	cAlias		:=	"ZF2"
	Local	nI			:=	0
	Local 	cbLegenda	:=	"eval(bLegenda)"  
	Local 	cbHistorico	:=	"eval(bHistorico)"
	  	
    Private bLegenda	:= 	{ || fLegenda() }
    Private bHistorico	:= 	{ || fHistorico() }  
    Private	aLegenda	:=	{} 
	Private aRotina 	:= 	{}
	Private aLegenda	:=	{}
	Private cCadastro	:=	"Cadastro de Ativos Controlados"
	
	aRotina := 	{		{	"Pesquisar"        , "PesqBrw"			, 0 , 1,,.F.} ,;
						{	"Visualizar"       , "AxVisual"			, 0 , 2 }     ,;
						{	"Incluir"          , "AxInclui"			, 0 , 3 }     ,;
						{	"Alterar"          , "AxAltera"			, 0 , 4 }	  ,;
						{	"Historico"        , cbHistorico		, 0 , 1 }	  ,;
						{   "Legenda"    	   , cbLegenda			, 0 , 5 , ,.F.}}
	
	aAdd(aLegenda,{"ZF2_STATUS=='A'" ,"BR_VERDE","Ativo/Disponivel"})
	aAdd(aLegenda,{"ZF2_STATUS=='I'" ,"BR_VERMELHO","Inativo/Baixado"})
	aAdd(aLegenda,{"ZF2_STATUS=='M'" ,"NG_ICO_BEMVERMELHO","Manutencao"})
	aAdd(aLegenda,{"ZF2_STATUS=='U'" ,"BR_AMARELO","Em Uso"})
	
	For nI := 1 to Len(aLegenda)
		aAdd(aCores,{aLegenda[nI][1],aLegenda[nI][2] })
	Next nI    
							
	dbSelectArea(cAlias)
	dbSetOrder(1)     
      
	mBrowse(6/*nLin1*/,1/*nCol1*/,22/*nLin2*/,75/*nCol2*/,cAlias /*cAlias*/,/*aFixe*/,/*cCpo*/,/*nPar08*/,/*cFun*/,/*nClickDef*/,aCores/*aColors*/,/*cTopFun*/,/*cBotFun*/,/*nPar14*/,/*bInitBloc*/,.F./*lNoMnuFilter*/,/*lSeeAll*/,/*lChgAll*/,/*cExprFilTop*/,/*nInterval*/,/*bTimerAction*/,/*uPar22*/,/*uPar23*/)
return

//+-------------------------------------------
//|Função: fLegenda - Rotina de Legenda
//+-------------------------------------------
static function fLegenda()
	Local 	aLegend 	:= 	{}  
	Local	nI			:=	0
	
	For nI := 1 to Len(aLegenda)
		aAdd(aLegend,{aLegenda[nI][2],aLegenda[nI][3]})       
	Next nI

	BrwLegenda(cCadastro, "Legenda", aLegend)
return()


//+-------------------------------------------
//|Função: fHistorico - Exibe o histórico de movimentação do Ativo
//+-------------------------------------------
static function fHistorico()
	Alert('Ainda não está pronta!')
return()