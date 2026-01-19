#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณC2F3FPROD บ Autor ณ Crele Cristina    บ Data ณ  19/09/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Tela auxiliar de produtos do pedido                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFAT/Vedamotors                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function C2F3FPROD()

Local aArea := GetArea()

Local aObjects   	:= {}   // Array com os objetos
Local aInfo      	:= {}   // Array com as dimensoes
Local aPosObj    	:= {}   // Array com as dimensoes dos objetos
Local aSize      	:= MsAdvSize(.F., .F.)				// Size da Dialog
Local aButtons    := {}
Local aTam		  	:= {}

//alert(funname())

Private _oDlg, oBrwCha                                                                                                 
Private cGetCat   := Space(06)
Private cGetSCat  := Space(06)
Private cGetFab   := Space(02)
Private cGetCil   := Space(04)
Private cGetMod   := Space(04)
Private cGetNm    := Space(30)
Private cGetCod1  := Space(30)
Private aVolume  	:= {}
Private aBrowse  	:= {}
Private cProduto	:= Space(15)
Private _cAlias 	:= GetNextAlias()
Private lFirst		:= .T.
Private lHabilita	:= .T.
Private oFont01		:= TFont():New( ,,14,,.t.,,,,,.f. )
//Private cCodTab   := M->C5_TABELA
Private _c5Cli	  := iif(funname()=='MATA410',M->C5_CLIENTE, M->UA_CLIENTE)
//Private cGrupo    := "0004"
Private nQtd      := 0
//Private cOper     := Space(04)
Private aArrFim   := {}
Private nPProduto := iif(funname()=='MATA410', aScan(aHeader,{|x| AllTrim(x[2]) == "C6_PRODUTO"}), aScan(aHeader,{|x| AllTrim(x[2]) == "UB_PRODUTO"}))

Private oDlg1, oDlg2, oDlg3, oDlg4
Private oSay1, oSay2, oSay3, oSay4, oSay5, oSay6, oSay7
Private oGetCat, oGetSCat, oGetFab, oGetCil, oGetMod, oGetCod1, oDtentr
//Private oGetCat, oGetCod1, oGetNm, oGetNm1, oCodOper, oOperNm, oDtentr
//Private cCodOper  := Space(06)
//Private cOperNm   := Space(30)
Private dDtentr   := ctod('')

nPEntr    := iif(funname()=='MATA410', aScan(aHeader,{|x| AllTrim(x[2]) == "C6_ENTREG"}), aScan(aHeader,{|x| AllTrim(x[2]) == "UB_DTENTRE"}))
if len(aCols) > 1
	dDtentr   := aCols[len(aCols)-1][nPEntr]
endif

/*ฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑ Declara็ใo de Variaveis Private dos Objetos                             ฑฑ
ูฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ*/

cCadastro	:= "Consulta de Produtos Detalhada"

_oDlg := TDialog():New(088,232,600,1300,cCadastro,,,,,,,,,.T.,,,,,)

oSay1  := TSay():New( 010,016,{||"Categoria:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
oGetCat:= TGet():New( 010,057,{|u| If(PCount()>0,cGetCat:=u,cGetCat)},_oDlg,031,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"ZV","cGetCat",,)

oSay2   := TSay():New( 010,100,{||"Sub-Categoria:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
oGetSCat:= TGet():New( 010,150,{|u| If(PCount()>0,cGetSCat:=u,cGetSCat)},_oDlg,031,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SZVC2","cGetSCat",,)

oSay3   := TSay():New( 010,213,{||"Fabricante:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
oGetFab := TGet():New( 010,254,{|u| If(PCount()>0,cGetFab:=u,cGetFab)},_oDlg,031,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"Z01","cGetFab",,)

oSay4   := TSay():New( 010,297,{||"Cilindrada:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
oGetCil := TGet():New( 010,340,{|u| If(PCount()>0,cGetCil:=u,cGetCil)},_oDlg,031,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"Z02","cGetCil",,)

oSay5   := TSay():New( 010,383,{||"Modelo:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
oGetMod := TGet():New( 010,426,{|u| If(PCount()>0,cGetMod:=u,cGetMod)},_oDlg,031,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"Z03","cGetMod",,)

oSay6  := TSay():New( 024,016,{||"Produto:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
oGetCod1:= TGet():New( 024,057,{|u| If(PCount()>0,cGetCod1:=u,cGetCod1)},_oDlg,064,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1","cGetCod1",,)

oSay7  := TSay():New( 024,150,{||"Dt.Entrega:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
oDtentr:= TGet():New( 024,191,{|u| If(PCount()>0,dDtentr:=u,dDtentr)},_oDlg,064,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,,"dDtentr",,)

TButton():New(24,350,"Filtra",_oDlg,{|| C003Filtro() },55,10,,,,.T.,,"Fitra as informacoes",,,,)

oBrwCha:= TWBrowse():New( 046,010,500,180,,,,_oDlg,,,,,,,,,,,,, , .T. )

TButton():New(230,110,"Confirma",_oDlg,{|| ExecBlock("C003Conf",.F.,.F.) },55,10,,,,.T.,,"Confirmar Dados",,,,)
TButton():New(230,170,"Sair ",   _oDlg,{|| ExecBlock("C003Sair",.F.,.F.) },55,10,,,,.T.,,"Sair",,,,)

Activate MsDialog _oDlg Centered


// restaura area inicial
RestArea(aArea)

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ C003CabBrw       ณ TSC 422-Rodrigo    บ Data ณ 20/09/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta o cabecalho do TCBrowse.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CHA003                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function C003CabBrw()

oBrwCha:SetArray(aBrowse)
oBrwCha:nAt := 1
oBrwCha:bLDblClick := {|| sfEditBrw(@aBrowse)}
If lFirst
	oBrwCha:AddColumn(TCColumn():New("Cat."      , {|| aBrowse[oBrwCha:nAt,1] }	,"@!",,,"LEFT" ,,.F.,.F.,,,,,))
	oBrwCha:AddColumn(TCColumn():New("Sub-Cat."  , {|| aBrowse[oBrwCha:nAt,2] }	,"@!",,,"LEFT" ,,.F.,.F.,,,,,))
	oBrwCha:AddColumn(TCColumn():New("Fabricante", {|| aBrowse[oBrwCha:nAt,3] }	,"@!",,,"LEFT" ,,.F.,.F.,,,,,))
	oBrwCha:AddColumn(TCColumn():New("Cilindrada", {|| aBrowse[oBrwCha:nAt,4] }	,"@!",,,"LEFT" ,,.F.,.F.,,,,,))
	oBrwCha:AddColumn(TCColumn():New("Modelo"    , {|| aBrowse[oBrwCha:nAt,5] }	,"@!",,,"LEFT" ,,.F.,.F.,,,,,))
	oBrwCha:AddColumn(TCColumn():New("C๓digo"    , {|| aBrowse[oBrwCha:nAt,6] }	,"@!",,,"LEFT" ,,.F.,.F.,,,,,))
	oBrwCha:AddColumn(TCColumn():New("Produto"   , {|| aBrowse[oBrwCha:nAt,7] }	,"@!",,,"LEFT" ,,.F.,.F.,,,,,))
	oBrwCha:AddColumn(TCColumn():New("Tipo"      , {|| aBrowse[oBrwCha:nAt,8] }	,"@!",,,"LEFT" ,,.F.,.F.,,,,,))
	oBrwCha:AddColumn(TCColumn():New("Saldo"     , {|| aBrowse[oBrwCha:nAt,9] }	,"@E 999999.99",,,"RIGHT",,.F.,.F.,,,,,))
	oBrwCha:AddColumn(TCColumn():New("Quantidade", {|| aBrowse[oBrwCha:nAt,10] },"@E 999999.99",,,"RIGHT",,.F.,.F.,,,,,))
	//oBrwCha:AddColumn(TCColumn():New("Pre็o"	   , {|| aBrowse[oBrwCha:nAt,4] }	,"@E 99,999,999.99",,,"RIGHT",,.F.,.F.,,,,,))
   	lFirst := .F.
EndIf
oBrwCha:Refresh(.T.)  

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ sfEditBrw        ณ TSC 422-Rodrigo    บ Data ณ 20/09/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta o cabecalho do TCBrowse.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CHA003                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function sfEditBrw(aArr)

	lEditCell(@aArr, oBrwCha, "@E 999999.99", 10)
	//lEditCell(@aArr, oBrwCha, "@!", 5)   

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ C003Filtro       ณ TSC 422-Rodrigo    บ Data ณ 20/09/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca os dados do grupo pesquisado                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CHA003                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function C003Filtro()
Local cSql := ""

if empty(_c5Cli)
	MsgAlert("O cliente do pedido deve ser informado para poder escolher os produtos!")
	Return
endif

//Zera o browse para novo filtro
aBrowse := {}

If Select(_cAlias) > 0
	DbSelectArea(_cAlias)
	DbCloseArea()
EndIf

cSql :=	"SELECT X5_DESCRI CAT, ZV_DESC SUBCAT, Z01_DESCRI FAB, Z02_DESCRI CIL, Z03_DESCRI MOD, Z05_PRODUT, B1_DESC, B1_LOCPAD, B1_TIPO "
cSql +=	"FROM " + RetSqlName("Z05") + " Z05 "
cSql +=	"INNER JOIN " + RetSqlName("SB1") + " B1 ON B1_FILIAL = '"+xFILIAL('SB1')+"' AND B1.D_E_L_E_T_ <> '*' AND Z05_PRODUT = B1_COD "
if !empty(cGetCod1)
	cSql += "AND B1_COD LIKE '%"+alltrim(cGetCod1)+"%' "
endif
cSql +=	"INNER JOIN " + RetSqlName("SZV") + " ZV ON ZV_FILIAL = '"+xFILIAL('SZV')+"' AND ZV.D_E_L_E_T_ <> '*' AND B1_GRVENDA = ZV_GRUPO "
if !empty(cGetCat)
	cSql += "AND ZV_FAMILIA = '"+cGetCat+"' "
endif
if !empty(cGetSCat)
	cSql += "AND ZV_GRUPO = '"+cGetSCat+"' "
endif
cSql +=	"INNER JOIN " + RetSqlName("SX5") + " X5 ON X5_FILIAL = '"+xFILIAL('SX5')+"' AND X5.D_E_L_E_T_ <> '*' AND X5_TABELA = 'ZV' AND ZV_FAMILIA = X5_CHAVE "
cSql +=	"INNER JOIN " + RetSqlName("Z01") + " Z01 ON Z01_FILIAL = '"+xFILIAL('Z01')+"' AND Z01.D_E_L_E_T_ <> '*' AND Z01_CODIGO = SUBSTRING(Z05_CODIGO,1,2) "
if !empty(cGetFab)
	cSql += "AND Z01_CODIGO = '"+cGetFab+"' "
endif
cSql +=	"INNER JOIN " + RetSqlName("Z02") + " Z02 ON Z02_FILIAL = '"+xFILIAL('Z02')+"' AND Z02.D_E_L_E_T_ <> '*' AND Z02_CODIGO = SUBSTRING(Z05_CODIGO,3,4) "
if !empty(cGetCil)
	cSql += "AND Z02_CODIGO = '"+cGetCil+"' "
endif
cSql +=	"INNER JOIN " + RetSqlName("Z03") + " Z03 ON Z03_FILIAL = '"+xFILIAL('Z03')+"' AND Z03.D_E_L_E_T_ <> '*' AND Z03_CODIGO = SUBSTRING(Z05_CODIGO,7,4) "
if !empty(cGetMod)
	cSql += "AND Z03_CODIGO = '"+cGetMod+"' "
endif
cSql +=	"WHERE Z05.D_E_L_E_T_ <> '*' "
cSql +=	"ORDER BY X5_DESCRI, ZV_DESC, Z01_DESCRI, Z05_PRODUT"

cSql := ChangeQuery(cSql)

//TCQuery cSql New Alias _cAlias
DbUseArea(.T.,'TOPCONN',TCGenQry(,,cSql),_cAlias,.T.,.F.)

// Joga o resultado da query no array aBrowse que esta sendo utilizado na TCBrowse.
/////////////////////////////////////////////////////////////////////////////
dbSelectArea(_cAlias)
(_cAlias)->(dbGoTop())
If (_cAlias)->(Eof())
	Help(" ",1,"C2F3PROD",,"Nใo encontrou nenhum produto para apresentar.",1,1)
	Return
EndIf

// Alimenta o array com o resultado da Query.
/////////////////////////////////////////////////////////////////////////////
While !(_cAlias)->(Eof())

	DbSelectArea("SB2")
	DbSetOrder(1)
	DbSeek(xFilial("SB2")+(_cAlias)->Z05_PRODUT+(_cAlias)->B1_LOCPAD)
	
	nSaldo := SaldoSB2()
	
	dbSelectArea(_cAlias)

	aadd(aBrowse,{alltrim((_cAlias)->CAT),alltrim((_cAlias)->SUBCAT), alltrim((_cAlias)->FAB), alltrim((_cAlias)->CIL), alltrim((_cAlias)->MOD), (_cAlias)->Z05_PRODUT, alltrim((_cAlias)->B1_DESC), (_cAlias)->B1_TIPO, nSaldo, nQtd })
	(_cAlias)->(dbSkip())
End

(_cAlias)->(dbCloseArea())

C003CabBrw()
	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ C003Conf         ณ TSC 422-Rodrigo    บ Data ณ 21/09/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Salva os dados num array para colocar no grid do pedido    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CHA003                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */    

User Function C003Conf()
                            
Local aArea := GetArea()
Local nPProduto := iif(funname() == 'MATA410', aScan(aHeader,{|x| AllTrim(x[2]) == "C6_PRODUTO"}), aScan(aHeader,{|x| AllTrim(x[2]) == "UB_PRODUTO"}))
Local nPTES     := iif(funname() == 'MATA410', aScan(aHeader,{|x| AllTrim(x[2]) == "C6_TES"}), aScan(aHeader,{|x| AllTrim(x[2]) == "UB_TES"}))
Local nPQtdVen  := iif(funname() == 'MATA410', aScan(aHeader,{|x| AllTrim(x[2]) == "C6_QTDVEN"}), aScan(aHeader,{|x| AllTrim(x[2]) == "UB_QUANT"}))
Local nPPrcVen  := iif(funname() == 'MATA410', aScan(aHeader,{|x| AllTrim(x[2]) == "C6_PRCVEN"}), aScan(aHeader,{|x| AllTrim(x[2]) == "UB_VRUNIT"}))
Local nPItem    := iif(funname() == 'MATA410', aScan(aHeader,{|x| AllTrim(x[2]) == "C6_ITEM"}), aScan(aHeader,{|x| AllTrim(x[2]) == "UB_ITEM"}))
Local nPTotal   := iif(funname() == 'MATA410', aScan(aHeader,{|x| AllTrim(x[2]) == "C6_VALOR"}), aScan(aHeader,{|x| AllTrim(x[2]) == "UB_VLRITEM"}))
//Local nPOper    := aScan(aHeader,{|x| AllTrim(x[2]) == "C6_OPER"})
Local nPDte     := iif(funname() == 'MATA410', aScan(aHeader,{|x| AllTrim(x[2]) == "C6_ENTREG"}), aScan(aHeader,{|x| AllTrim(x[2]) == "UB_DTENTRE"}))
Local nPPrcUni  := iif(funname() == 'MATA410', aScan(aHeader,{|x| AllTrim(x[2]) == "C6_PRUNIT"}), aScan(aHeader,{|x| AllTrim(x[2]) == "UB_PRCTAB"}))
Local _n,y,x
                       
For _n:=1 To Len(aBrowse)                                                       
	If aBrowse[_n][10] > 0
		aAdd( aArrFim, {aBrowse[_n][6], aBrowse[_n][7], aBrowse[_n][10] })
	EndIf
Next _n

If Len(aArrFim) > 0
	lTK271Auto := .T.
	For x := 1 To Len(aArrFim)
		cItem := aCols[Len(aCols)][nPItem]
		If x > 1
			aadd(aCOLS,Array(Len(aHeader)+1))
			cItem := Soma1(cItem)
		EndIf
		For y	:= 1 To Len(aHeader)
			If ( AllTrim(aHeader[y][2]) == "C6_ITEM" ) .or. ( AllTrim(aHeader[y][2]) == "UB_ITEM" )
				aCols[Len(aCols)][y] := cItem
				M->C6_ITEM := cItem
			Else
				If (aHeader[y,2] <> "C6_REC_WT") .And. (aHeader[y,2] <> "C6_ALI_WT") .and. (aHeader[y,2] <> "UB_REC_WT") .And. (aHeader[y,2] <> "UB_ALI_WT")
					aCols[Len(aCols)][y] := CriaVar(aHeader[y][2])
				EndIf
			EndIf
		Next y
		n := Len(aCols)

		if funname() == 'MATA410'
			A410Produto(aArrFim[x][1],.F.)
			A410MultT("C6_PRODUTO",aArrFim[x][1])
			aCols[n][nPProduto] := aArrFim[x][1]
			M->C6_PRODUTO := aArrFim[x][1]
			//A410MultT("M->C6_PRODUTO",aArrFim[x][1])
			If ExistTrigger("C6_PRODUTO")
				RunTrigger(2,n,Nil,,"C6_PRODUTO")
			Endif
	
			A410SegUm(.T.)
			A410MultT("C6_QTDVEN",aArrFim[x][3])
			//A410MultT("M->C6_QTDVEN",aArrFim[x][3])
			aCols[n][nPQtdVen] := aArrFim[x][3]
			M->C6_QTDVEN := aArrFim[x][3]
			If ExistTrigger("C6_QTDVEN ")
				RunTrigger(2,n,Nil,,"C6_QTDVEN ")
			Endif
	
			/*
			//cTES := MaTesInt(2,aArrFim[x][5],M->C5_CLIENT,M->C5_LOJAENT,If(M->C5_TIPO$'DB',"F","C"),M->C6_PRODUTO,"")          
			cTES := MaTesInt(2,alltrim(cCodOper),M->C5_CLIENT,M->C5_LOJAENT,If(M->C5_TIPO$'DB',"F","C"),M->C6_PRODUTO,"")          
			aCols[n][nPTES] := cTes
			M->C6_TES := cTes
			If ExistTrigger("C6_TES")
				RunTrigger(2,n,Nil,,"C6_TES")
			Endif
			A410MultT("C6_TES",cTes)
			*/
	
			aCols[n][nPDte] := dDtentr
			M->C6_ENTREG := dDtentr
			If ExistTrigger("C6_ENTREG")
				RunTrigger(2,n,Nil,,"C6_ENTREG")
			Endif
			A410MultT("C6_ENTREG",dDtentr)
	
			//aCols[n][nPPrcUni] := aCols[n][nPPrcVen]
			//M->C6_PRUNIT := aCols[n][nPPrcVen]
	    
	    else
	    
			M->UB_PRODUTO := aArrFim[x][1]
			aCols[n][nPProduto] := aArrFim[x][1]
			TK273Calcula("UB_PRODUTO")
			//MAFISREF("IT_PRODUTO","TK273",aArrFim[x][1])
			If ExistTrigger("UB_PRODUTO")
				RunTrigger(2,n,Nil,,"UB_PRODUTO")
			Endif
	
			M->UB_QUANT := aArrFim[x][3]
			aCols[n][nPQtdVen] := aArrFim[x][3]
			Tk273Calcula("UB_QUANT")
			//A410MultT("M->C6_QTDVEN",aArrFim[x][3])
			If ExistTrigger("UB_QUANT  ")
				RunTrigger(2,n,Nil,,"UB_QUANT  ")
			Endif
	
			aCols[n][nPDte] := dDtentr
			M->UB_DTENTRE := dDtentr
			If ExistTrigger("UB_DTENTRE")
				RunTrigger(2,n,Nil,,"UB_DTENTRE")
			Endif

	    endif
	    
		aCOLS[n][Len(aHeader)+1] := .F.

	Next x

	lTK271Auto := .F.
EndIf

_oDlg:End()

if funname() == 'MATA410'
	oGetPv:Refresh()
	oGetDad:Refresh()
else
	oGetTlv:oBrowse:Refresh()
endif
	
RestArea(aArea)
Return 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ C003Sair         ณ TSC 422-Rodrigo    บ Data ณ 20/09/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca os dados do grupo pesquisado                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CHA003                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function C003Sair()

_oDlg:End()

Return



