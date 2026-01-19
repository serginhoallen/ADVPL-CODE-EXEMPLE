#INCLUDE "RWMAKE.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"

#define DMPAPER_A4 9
#define DMPAPER_A4SMALL 10

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³C2VD001   ³ Autor ³ Crele Cristina        ³ Data ³31.07.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do Pedido de Vendas  - TmsPrinter                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Especifico Vedamotors                                       ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function C2VD001(nOpca,aPedido, lOnlyNews)
***********************************************
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg := NIL
LOCAL cString	:= "SC5"

Default nOpca	:=0
Default aPedido	:={}
Default lOnlyNews:=.F. 

Private nOpcao171	:=nOpca    /// Na chamada do VED171 é repassado array com pedidos para impressão
Private aPedido171	:=aPedido

PRIVATE titulo 	:= ""
PRIVATE nLastKey:= 0
PRIVATE cPerg	:= "C2VD01"
PRIVATE nomeProg:= FunName()
Private nTotal	:= 0
Private nSubTot	:= 0
Private nTotImp := 0
Private nImpost := 0

///AjustaSx1()
If nOpca<>0
	Pergunte(cPerg,.F.)
	//	SetMVValue(cPerg, "MV_PAR04", 1)
	MV_PAR01:=2	/// Modelo Expedição
	MV_PAR04:=1 /// Relatório
	MV_PAR05:=2 /// Relatório
Else
	If !Pergunte(cPerg,.T.)
		Return
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					  		³
//³ mv_par01				// Numero da PT                   		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := FunName()            //Nome Default do relatorio em Disco

PRIVATE cTitulo := "Impressão do Pedido de Vendas"
PRIVATE oPrn    := NIL
PRIVATE oFont1  := NIL
PRIVATE oFont2  := NIL
PRIVATE oFont3  := NIL
PRIVATE oFont4  := NIL
PRIVATE oFont5  := NIL
PRIVATE oFont6  := NIL
//Private cPerg := "FATR05"
Private nLastKey := 0
Private nLin := 1650 // Linha de inicio da impressao das clausulas contratuais

oFontT09 := TFont():New("Times New Roman",09,09,,.F.,,,,.T.,.F.)
oFontT10 := TFont():New("Times New Roman",10,10,,.F.,,,,.T.,.F.)
oFont07	 := TFont():New("Arial",07,07,,.F.,,,,.T.,.F.)
oFont08	 := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
oFont08N := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
oFont10	 := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
oFont10N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
oFont11  := TFont():New("Arial",11,11,,.F.,,,,.T.,.F.)
oFont14	 := TFont():New("Arial",14,14,,.F.,,,,.T.,.F.)
oFont16	 := TFont():New("Arial",16,16,,.F.,,,,.T.,.F.)
oFont16N := TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
oFont12  := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
oFont12I := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.,.T.)  //italico
oFont12N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
oFont16N := TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
oFont14N := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
oFont06	 := TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
oFont06N := TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela de Entrada de Dados - Parametros                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLastKey  := IIf(LastKey() == 27,27,nLastKey)

If nLastKey == 27
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio do lay-out / impressao                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if mv_par04 == 1	//Se relatorio
	oPrn := TMSPrinter():New(cTitulo)
	oPrn:SetPortrait() //SetLansCape()
	oPrn:SetpaperSize( DMPAPER_A4 )
	
	if .not. oPrn:Setup() // MOSTRA JANELA DE CONFIGURAÇÃO DE IMPRESSAO
		msgalert("IMPRESSAO CANCELADA.")
		return nil
	endif
endif

MsAguarde({|lEnd| C2INI(lOnlyNews)},"Aguarde...","Iniciando a impressão do(s) pedido(s)...",.T.)

if mv_par04 == 1	//Se relatorio
	oPrn:Preview()
	oPrn:End()
endif

If FunName()=="MATA410"
	Pergunte("MTA410",.F.)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³C2VD001   ºAutor  ³Microsiga           º Data ³  08/17/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function C2INI(lOnlyNews)

Local c
Private aCabExcel := {}
Private aIteExcel := {}
Private cSequen :=""
Private cMenParcial:=""

if mv_par04 == 2 //Se Excel
	//se normal
	if mv_par01 == 1
		cTitExcel := 'Pedidos de Venda - Normal'
		AADD(aCabExcel,{"PEDIDO"	,"C", TamSx3("C5_NUM")[1] , TamSx3("C5_NUM")[2] })
		AADD(aCabExcel,{"PED.CLIENTE"	,"C", TamSx3("C6_PEDCLI")[1] , TamSx3("C6_PEDCLI")[2] })
		AADD(aCabExcel,{"CLIENTE"	,"C", TamSx3("A1_COD")[1] , TamSx3("A1_COD")[2] })
		AADD(aCabExcel,{"LOJA"	,"C", TamSx3("A1_LOJA")[1] , TamSx3("A1_LOJA")[2] })
		AADD(aCabExcel,{"NOME"	,"C", TamSx3("A1_NOME")[1] , TamSx3("A1_NOME")[2] })
		AADD(aCabExcel,{"CONTATO","C", TamSx3("A1_CONTATO")[1] , TamSx3("A1_CONTATO")[2] })
		AADD(aCabExcel,{"ENTREGA","D", 8 , 0 })
		AADD(aCabExcel,{"MARCACOES","C", 50 , 0 })
		AADD(aCabExcel,{"DESC 1","N", 5 , 2 })
		AADD(aCabExcel,{"DESC 2","N", 5 , 2 })
		AADD(aCabExcel,{"DESC 3","N", 5 , 2 })
		AADD(aCabExcel,{"DESC 4","N", 5 , 2 })
		AADD(aCabExcel,{"DESC A VISTA","N", 5 , 2 })
		AADD(aCabExcel,{"PRAZO","C", TamSx3("E4_DESCRI")[1] , TamSx3("E4_DESCRI")[2] })
		AADD(aCabExcel,{"REPRESENTANTE","C", TamSx3("A3_NREDUZ")[1] , TamSx3("A3_NREDUZ")[2] })
		AADD(aCabExcel,{"% COMISSAO","N", 5 , 2 })
		AADD(aCabExcel,{"REGIAO","C", TamSx3("A1_REGIAO")[1] , TamSx3("A1_REGIAO")[2] })
		
		AADD(aCabExcel,{"SEQ"	,"C", TamSx3("C6_ITEM")[1] , TamSx3("C6_ITEM")[2] })
		AADD(aCabExcel,{"CODIGO"	,"C", TamSx3("C6_PRODUTO")[1] , TamSx3("C6_PRODUTO")[2] })
		AADD(aCabExcel,{"GT"		,"C", TamSx3("B1_GRTRIB")[1] , TamSx3("B1_GRTRIB")[2] })
		AADD(aCabExcel,{"DESCRICAO","C", TamSx3("B1_DESC")[1] , TamSx3("B1_DESC")[2] })
		AADD(aCabExcel,{"TES"	,"C", TamSx3("C6_TES")[1] , TamSx3("C6_TES")[2] })
		AADD(aCabExcel,{"UM"		,"C", TamSx3("C6_UM")[1] , TamSx3("C6_UM")[2] })
		AADD(aCabExcel,{"QUANT"	,"N", TamSx3("C6_QTDVEN")[1] , TamSx3("C6_QTDVEN")[2] })
		AADD(aCabExcel,{"PRC UNI.","N", TamSx3("C6_PRCVEN")[1] , TamSx3("C6_PRCVEN")[2] })
		AADD(aCabExcel,{"PRC TOTAL","N", TamSx3("C6_VALOR")[1] , TamSx3("C6_VALOR")[2] })
		AADD(aCabExcel,{"PRC IMPOST","N", TamSx3("C6_VALOR")[1] , TamSx3("C6_VALOR")[2] })
		
		//se expedicao
	elseif mv_par01 == 2
		
		cTitExcel := 'Pedidos de Venda - Expedicao'
		AADD(aCabExcel,{"PEDIDO"	,"C", TamSx3("C5_NUM")[1] , TamSx3("C5_NUM")[2] })
		AADD(aCabExcel,{"PED.CLIENTE"	,"C", TamSx3("C6_PEDCLI")[1] , TamSx3("C6_PEDCLI")[2] })
		AADD(aCabExcel,{"CLIENTE"	,"C", TamSx3("A1_COD")[1] , TamSx3("A1_COD")[2] })
		AADD(aCabExcel,{"LOJA"	,"C", TamSx3("A1_LOJA")[1] , TamSx3("A1_LOJA")[2] })
		AADD(aCabExcel,{"NOME"	,"C", TamSx3("A1_NOME")[1] , TamSx3("A1_NOME")[2] })
		AADD(aCabExcel,{"CONTATO","C", TamSx3("A1_CONTATO")[1] , TamSx3("A1_CONTATO")[2] })
		AADD(aCabExcel,{"ENTREGA","D", 8 , 0 })
		AADD(aCabExcel,{"MARCACOES","C", 50 , 0 })
		AADD(aCabExcel,{"PRAZO","C", TamSx3("E4_DESCRI")[1] , TamSx3("E4_DESCRI")[2] })
		
		AADD(aCabExcel,{"SEQ"	,"C", TamSx3("C6_ITEM")[1] , TamSx3("C6_ITEM")[2] })
		AADD(aCabExcel,{"CODIGO"	,"C", TamSx3("C6_PRODUTO")[1] , TamSx3("C6_PRODUTO")[2] })
		AADD(aCabExcel,{"DESCRICAO","C", TamSx3("B1_DESC")[1] , TamSx3("B1_DESC")[2] })
		AADD(aCabExcel,{"UM"		,"C", TamSx3("C6_UM")[1] , TamSx3("C6_UM")[2] })
		AADD(aCabExcel,{"QUANT"	,"N", TamSx3("C6_QTDVEN")[1] , TamSx3("C6_QTDVEN")[2] })
		//AADD(aCabExcel,{"LOC.FIS.","C", TamSx3("B1_LOCFIS")[1] , TamSx3("B1_LOCFIS")[2] })
		AADD(aCabExcel,{"LOC.FIS.","C", 30, 0 })
		AADD(aCabExcel,{"ANOTACOES","C", 50, 0})
		AADD(aCabExcel,{"PESO","N", TamSx3("B1_PESO")[1] , TamSx3("B1_PESO")[2] })
		
		//se exportacao
	elseif mv_par01 == 3
		cTitExcel := 'Pedidos de Venda - Exportacao'
		AADD(aCabExcel,{"PEDIDO"	,"C", TamSx3("C5_NUM")[1] , TamSx3("C5_NUM")[2] })
		AADD(aCabExcel,{"PED.CLIENTE"	,"C", TamSx3("C6_PEDCLI")[1] , TamSx3("C6_PEDCLI")[2] })
		AADD(aCabExcel,{"CLIENTE"	,"C", TamSx3("A1_COD")[1] , TamSx3("A1_COD")[2] })
		AADD(aCabExcel,{"LOJA"	,"C", TamSx3("A1_LOJA")[1] , TamSx3("A1_LOJA")[2] })
		AADD(aCabExcel,{"NOME"	,"C", TamSx3("A1_NOME")[1] , TamSx3("A1_NOME")[2] })
		AADD(aCabExcel,{"CONTATO","C", TamSx3("A1_CONTATO")[1] , TamSx3("A1_CONTATO")[2] })
		AADD(aCabExcel,{"ENTREGA","D", 8 , 0 })
		AADD(aCabExcel,{"MARCACOES","C", 50 , 0 })
		AADD(aCabExcel,{"DESC 1","N", 5 , 2 })
		AADD(aCabExcel,{"DESC 2","N", 5 , 2 })
		AADD(aCabExcel,{"DESC 3","N", 5 , 2 })
		AADD(aCabExcel,{"DESC 4","N", 5 , 2 })
		AADD(aCabExcel,{"PRAZO","C", TamSx3("E4_DESCRI")[1] , TamSx3("E4_DESCRI")[2] })
		AADD(aCabExcel,{"REPRESENTANTE","C", TamSx3("A3_NREDUZ")[1] , TamSx3("A3_NREDUZ")[2] })
		
		AADD(aCabExcel,{"SEQ"	,"C", TamSx3("C6_ITEM")[1] , TamSx3("C6_ITEM")[2] })
		AADD(aCabExcel,{"CODIGO"	,"C", TamSx3("C6_PRODUTO")[1] , TamSx3("C6_PRODUTO")[2] })
		AADD(aCabExcel,{"DESCRICAO","C", TamSx3("B1_DESC")[1] , TamSx3("B1_DESC")[2] })
		AADD(aCabExcel,{"PESO"	,"N", TamSx3("B1_PESO")[1] , TamSx3("B1_PESO")[2] })
		AADD(aCabExcel,{"UM"		,"C", TamSx3("C6_UM")[1] , TamSx3("C6_UM")[2] })
		AADD(aCabExcel,{"QUANT"	,"N", TamSx3("C6_QTDVEN")[1] , TamSx3("C6_QTDVEN")[2] })
		AADD(aCabExcel,{"PRC UNI. U$","N", TamSx3("C6_PRCVEN")[1] , TamSx3("C6_PRCVEN")[2] })
		AADD(aCabExcel,{"TOTAL U$","N", TamSx3("C6_VALOR")[1] , TamSx3("C6_VALOR")[2] })
		AADD(aCabExcel,{"TOTAL IMPOST","N", TamSx3("C6_VALOR")[1] , TamSx3("C6_VALOR")[2] })
		
		//se residuo normal
	elseif mv_par01 == 4
		cTitExcel := 'Pedidos de Venda - Residuo Normal'
		AADD(aCabExcel,{"PEDIDO"	,"C", TamSx3("C5_NUM")[1] , TamSx3("C5_NUM")[2] })
		AADD(aCabExcel,{"PED.CLIENTE"	,"C", TamSx3("C6_PEDCLI")[1] , TamSx3("C6_PEDCLI")[2] })
		AADD(aCabExcel,{"CLIENTE"	,"C", TamSx3("A1_COD")[1] , TamSx3("A1_COD")[2] })
		AADD(aCabExcel,{"LOJA"	,"C", TamSx3("A1_LOJA")[1] , TamSx3("A1_LOJA")[2] })
		AADD(aCabExcel,{"NOME"	,"C", TamSx3("A1_NOME")[1] , TamSx3("A1_NOME")[2] })
		AADD(aCabExcel,{"CONTATO","C", TamSx3("A1_CONTATO")[1] , TamSx3("A1_CONTATO")[2] })
		AADD(aCabExcel,{"ENTREGA","D", 8 , 0 })
		AADD(aCabExcel,{"MARCACOES","C", 50 , 0 })
		AADD(aCabExcel,{"DESC 1","N", 5 , 2 })
		AADD(aCabExcel,{"DESC 2","N", 5 , 2 })
		AADD(aCabExcel,{"DESC 3","N", 5 , 2 })
		AADD(aCabExcel,{"DESC 4","N", 5 , 2 })
		AADD(aCabExcel,{"DESC A VISTA","N", 5 , 2 })
		AADD(aCabExcel,{"PRAZO","C", TamSx3("E4_DESCRI")[1] , TamSx3("E4_DESCRI")[2] })
		AADD(aCabExcel,{"REPRESENTANTE","C", TamSx3("A3_NREDUZ")[1] , TamSx3("A3_NREDUZ")[2] })
		AADD(aCabExcel,{"% COMISSAO","N", 5 , 2 })
		AADD(aCabExcel,{"REGIAO","C", TamSx3("A1_REGIAO")[1] , TamSx3("A1_REGIAO")[2] })
		
		AADD(aCabExcel,{"SEQ"	,"C", TamSx3("C6_ITEM")[1] , TamSx3("C6_ITEM")[2] })
		AADD(aCabExcel,{"CODIGO"	,"C", TamSx3("C6_PRODUTO")[1] , TamSx3("C6_PRODUTO")[2] })
		AADD(aCabExcel,{"GT"		,"C", TamSx3("B1_GRTRIB")[1] , TamSx3("B1_GRTRIB")[2] })
		AADD(aCabExcel,{"DESCRICAO","C", TamSx3("B1_DESC")[1] , TamSx3("B1_DESC")[2] })
		AADD(aCabExcel,{"TES"	,"C", TamSx3("C6_TES")[1] , TamSx3("C6_TES")[2] })
		AADD(aCabExcel,{"UM"		,"C", TamSx3("C6_UM")[1] , TamSx3("C6_UM")[2] })
		AADD(aCabExcel,{"PESO"	,"N", TamSx3("B1_PESO")[1] , TamSx3("B1_PESO")[2] })
		AADD(aCabExcel,{"QUANT"	,"N", TamSx3("C6_QTDVEN")[1] , TamSx3("C6_QTDVEN")[2] })
		AADD(aCabExcel,{"PRC UNI.","N", TamSx3("C6_PRCVEN")[1] , TamSx3("C6_PRCVEN")[2] })
		AADD(aCabExcel,{"PRC TOTAL","N", TamSx3("C6_VALOR")[1] , TamSx3("C6_VALOR")[2] })
		
		//se residuo expedicao
	elseif mv_par01 == 5
		cTitExcel := 'Pedidos de Venda - Residuo Expedicao'
		AADD(aCabExcel,{"PEDIDO"	,"C", TamSx3("C5_NUM")[1] , TamSx3("C5_NUM")[2] })
		AADD(aCabExcel,{"PED.CLIENTE"	,"C", TamSx3("C6_PEDCLI")[1] , TamSx3("C6_PEDCLI")[2] })
		AADD(aCabExcel,{"CLIENTE"	,"C", TamSx3("A1_COD")[1] , TamSx3("A1_COD")[2] })
		AADD(aCabExcel,{"LOJA"	,"C", TamSx3("A1_LOJA")[1] , TamSx3("A1_LOJA")[2] })
		AADD(aCabExcel,{"NOME"	,"C", TamSx3("A1_NOME")[1] , TamSx3("A1_NOME")[2] })
		AADD(aCabExcel,{"CONTATO","C", TamSx3("A1_CONTATO")[1] , TamSx3("A1_CONTATO")[2] })
		AADD(aCabExcel,{"ENTREGA","D", 8 , 0 })
		AADD(aCabExcel,{"MARCACOES","C", 50 , 0 })
		
		AADD(aCabExcel,{"SEQ"	,"C", TamSx3("C6_ITEM")[1] , TamSx3("C6_ITEM")[2] })
		AADD(aCabExcel,{"CODIGO"	,"C", TamSx3("C6_PRODUTO")[1] , TamSx3("C6_PRODUTO")[2] })
		AADD(aCabExcel,{"DESCRICAO","C", TamSx3("B1_DESC")[1] , TamSx3("B1_DESC")[2] })
		AADD(aCabExcel,{"UM"		,"C", TamSx3("C6_UM")[1] , TamSx3("C6_UM")[2] })
		AADD(aCabExcel,{"QUANT"	,"N", TamSx3("C6_QTDVEN")[1] , TamSx3("C6_QTDVEN")[2] })
		//AADD(aCabExcel,{"LOC.FIS.","C", TamSx3("B1_LOCFIS")[1] , TamSx3("B1_LOCFIS")[2] })
		AADD(aCabExcel,{"LOC.FIS.","C", 30, 0 })
		AADD(aCabExcel,{"PESO","N", TamSx3("B1_PESO")[1] , TamSx3("B1_PESO")[2] })
		
	endif
	
	AADD(aCabExcel,{"","C", 1, 0})
endif


//Adicionado filtro na SC5 conforme parâmetros

If nOpcao171<>0  /// Chamada da função VED171
	For c:=1 to len(aPedido171)
		SC5->(DbSetOrder(1))
		If SC5->(DbSeek(xFilial("SC5")+aPedido171[c][1]))
            cSequen:=aPedido171[c][2]          
            cSeqMax:=U_VDMaxZZ6(aPedido171[c][1])
            cMenParcial:=If(aPedido171[c][3]>0.or.cSequen<cSeqMax,"Parcial "+cSequen,If(cSequen<>"000001".and.cSequen==cSeqMax.and.aPedido171[c][3]==0,"Final "+cSequen,""))
			MsProcTxt("Imprimindo o pedido nr.: "+SC5->C5_NUM)
			ImpSC5(lOnlyNews,cSequen)
		Endif
	Next c
Else
	
	DbSelectArea("SC5")
	DbSetOrder(1)
	DbGoTop()
	DbSeek(xFilial("SC5")+MV_PAR02)
	
	While SC5->(!EoF()) .And. C5_FILIAL == xFilial("SC5") .And. C5_NUM <= MV_PAR03
		
		If C5_NUM >= MV_PAR02
			MsProcTxt("Imprimindo o pedido nr.: "+SC5->C5_NUM)
			ImpSC5()
		EndIf
		
		SC5->(DbSkip())
	EndDo
Endif

if mv_par04 == 2	//Se excel
	MsgRun("Favor Aguardar.....", "Exportando os Registros para o Excel",;
	{||DlgToExcel({{"GETDADOS",;
	cTitExcel,;
	aCabExcel,aIteExcel}})})
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³C2VD001   ºAutor  ³Microsiga           º Data ³  08/17/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function C2IMPOST(cTabela)

Local cTipo2	:= "C"
Local cTipo 	:= ""
Local cCliente 	:= ""
Local cLojaCli 	:= ""
Local cTipoCli 	:= ""
Local cProduto 	:= ""
Local cTes 		:= ""
Local nRet 		:= 0
Local nQtdVen 	:= 0
Local nPrcVen 	:= 0
Local nValDesc	:= 0
Local nTotal 	:= 0

Default cTabela := "SC5"

If cTabela == "SC5"
	
	cTipo 	:= SC5->C5_TIPO
	cTipoCli:= SC5->C5_TIPOCLI
	cCliente:= SC5->C5_CLIENTE
	cLojaCli:= SC5->C5_LOJACLI
	
	cProduto:= SC6->C6_PRODUTO
	cTes 	:= SC6->C6_TES
	nQtdVen := SC6->C6_QTDVEN
	nPrcVen := SC6->C6_PRCVEN
	nValDesc:= SC6->C6_VALDESC
	nTotal 	:= SC6->C6_VALOR
	
ElseIf cTabela == "SC52"
	
	cTipo 	:= SC5->C5_TIPO
	cTipoCli:= SC5->C5_TIPOCLI
	cCliente:= SC5->C5_CLIENTE
	cLojaCli:= SC5->C5_LOJACLI
	
	cProduto:= SC6->C6_PRODUTO
	cTes 	:= SC6->C6_TES
	nQtdVen := SC6->C6_QTDVEN
	nPrcVen := SC6->C6_PRCVEN
	nValDesc:= SC6->C6_VALDESC
	nTotal 	:= SC6->C6_VALOR
	
ElseIf cTabela == "SCJ"
	
	cTipo 		:= "N"
	cTipoCli 	:= Posicione("SA1",1,xFilial("SA1")+SCJ->CJ_CLIENTE+SCJ->CJ_LOJA,"A1_TIPO")
	cCliente 	:= SCJ->CJ_CLIENTE
	cLojaCli 	:= SCJ->CJ_LOJA
	
	cProduto 	:= SCK->CK_PRODUTO
	cTes 		:= SCK->CK_TES
	nQtdVen 	:= SCK->CK_QTDVEN
	nPrcVen 	:= SCK->CK_PRCVEN
	nValDesc 	:= SCK->CK_VALDESC
	nTotal 		:= SCK->CK_VALOR
	
ElseIf cTabela == "SUA"
	
	cTipo 	:= "N"
	cTipoCli:= Posicione("SA1",1,xFilial("SA1")+SUA->UA_CLIENTE+SUA->UA_LOJA,"A1_TIPO")
	cCliente:= SUA->UA_CLIENTE
	cLojaCli:= SUA->UA_LOJA
	
	cProduto:= SUB->UB_PRODUTO
	cTes 	:= SUB->UB_TES
	nQtdVen := SUB->UB_QUANT
	nPrcVen := SUB->UB_VRUNIT
	nValDesc:= SUB->UB_VALDESC
	nTotal 	:= SUB->UB_VLRITEM
	
EndIf

If cTipo $ "DB"
	cTipo2 := 'F'
EndIf

/*MaFisIni(	cCliente,;
cLojaCli,;
cTipo2,;
cTipo,;
cTipoCli,;
MaFisRelImp("MTR700",{"SC5","SC6"}),,,"SB1","MTR700")*/


if type('aNfCab') == 'U'
	MaFisIni(	cCliente,;
	cLojaCli,;
	cTipo2,;
	cTipo,;
	cTipoCli,;
	Nil,;											// 6-Relacao de Impostos que suportados no arquivo
	Nil,;											// 7-Tipo de complemento
	Nil,;											// 8-Permite Incluir Impostos no Rodape .T./.F.
	Nil,;											// 9-Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
	"MATA461",;									// 10-Nome da rotina que esta utilizando a funcao
	Nil,;											// 11-Tipo de documento
	Nil,;  										// 12-Especie do documento
	"")
endif

//				nValDesc,;
MaFisAdd( 	cProduto,;
cTes,;
nQtdVen,;
nPrcVen,;
0,;
"",;
"",;
0,;
0,;
0,;
0,;
0,;
nTotal,;
0,;
0,;
0)

//_nValIpi := MaFisRet(1,"IT_VALIPI" )
//_nValSol := MaFisRet(1,"IT_VALSOL" )
_nValIpi := MaFisRet(nItemI,"IT_VALIPI" )
_nValSol := MaFisRet(nItemI,"IT_VALSOL" )

_ipip := _nValIpi
_icmr := _nValSol

//MaFisEnd()

if cTabela == 'SC52'
	nRet := _nValSol
else
	nRet := nTotal + _nValIpi + _nValSol
endif

Return nRet


/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ IMPRIMIR  ¦ Autor ¦ J.Marcelino Correa   ¦ Data ¦03.06.2005¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Impressao Pedido de Vendas   					          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ Pelkote                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
STATIC FUNCTION ImpSC5(lOnlyNews,cSequen)

Default cSequen:=""
//Definicao dos layouts

//se normal
if mv_par01 == 1
	impPed01()
	//se expedicao
elseif mv_par01 == 2
	impPed02(lOnlyNews,cSequen)
	
	//se exportacao
elseif mv_par01 == 3
	if SC5->C5_TIPOCLI <> 'X'
		msginfo ("Este pedido nao e do tipo EXPORTACAO. Layout invalido!","Impressao de Pedido","STOP")
		return
	endif
	impPed03()
	
	//se residuo normal
elseif mv_par01 == 4
	impPed04()
	
	//se residuo expedicao
elseif mv_par01 == 5
	impPed05()
	
	//se residuo cliente
elseif mv_par01 == 6
	impPed06()
	
endif

Return

/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ORCAMENTO ¦ Autor ¦ J.Marcelino Correa   ¦ Data ¦03.06.2005¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Impressao 										          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ LAYOUT NORMAL                                              ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
STATIC FUNCTION impPed01()
Local lImprimiu:=.F.

dbSelectArea("SC5")


dbSelectArea("SA1")
dbSetOrder(01)
dbSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)

dbSelectArea("SA4")
dbSetOrder(01)
dbSeek(xFilial("SA4")+SC5->C5_TRANSP)

dbSelectArea("SA3")
dbSetOrder(01)
dbSeek(xFilial("SA3")+SC5->C5_VEND1)

dbSelectArea("DA0")
dbSetOrder(01)
dbSeek(xFilial("DA0")+SC5->C5_TABELA)

dbSelectArea("SF4")
dbSetOrder(01)
dbSeek(xFilial("SF4")+SC6->C6_TES)

dbSelectArea("SE4")
dbSetOrder(01)
dbSeek(xFilial("SE4")+SC5->C5_CONDPAG)

nlinF := 43
nlinI := 52
nPagT := 1

nTotImp := 0 //Total de valor com impostos


//calcula total dos itens
nSubTot := 0
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nContT := 1
While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM

	If fVerSC9(SC6->C6_NUM,SC6->C6_ITEM)
		lImprimiu:=.T.
		nSubTot += SC6->C6_VALOR
		nContT++
	Endif

	dbSelectArea('SC6')
	DBSKIP()
ENDDO

If	!lImprimiu
    Alert("Não existem dados para impressão com os parâmetros informados")
	Return
Endif

if mv_par04 == 1  //Se relatorio
	//Inicia uma nova pagina
	oPrn:StartPage()
endif

if nContT > nLinF .and. nContT == nLinI
	nMax := nLinF
elseif nContT > nLinF .and. nContT > nLinI
	nMax := nLinI
else
	nMax := nLinF
endif

//Conta as paginas
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nCont := 1
While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	If fVerSC9(SC6->C6_NUM,SC6->C6_ITEM)
		if nCont > nMax
			nPagT ++
			nCont := 1
		endif
		nCont++
    Endif
	dbSelectArea('SC6')
	DBSKIP()
ENDDO

If nCont > nMax-10
	nPagT++
EndIf

//imprime o cabeçalho
dbSelectArea("SC6")
dbSetOrder(01)
dbSeek(xFilial("SC6")+SC5->C5_NUM,.T.)
if mv_par04 == 1  //Se relatorio
	nPag := 1
	u_VDCABPED('1', nPag, nPagT)
endif

cTipo2	:= "C"
If SC5->C5_TIPO $ "DB"
	cTipo2 := 'F'
EndIf
MaFisIni(	SC5->C5_CLIENTE,;
SC5->C5_LOJACLI,;
cTipo2,;
SC5->C5_TIPO,;
SC5->C5_TIPOCLI,;
MaFisRelImp("MTR700",{"SC5","SC6"}),,,"SB1","MTR700")

dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nLin    :=1030
nIpifre := 	nTotIPI := 	nVlrIPI := 	nICMS := nTotICMS := nTotalGeral := nPesoItem := nTotalItem := nTotalNota := 0
nCont   := 1
nItemI	:= 1
nTSubs	:= 0

While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM

	If fVerSC9(SC6->C6_NUM,SC6->C6_ITEM)
	
		_qtdimp := _alignvl( SC6->C6_QTDVEN )
		_prcimp := _alignvl( SC6->C6_PRCVEN, TamSx3("C6_PRCVEN")[1], 2 /*TamSx3("C6_PRCVEN")[2]*/ )
		_totimp := _alignvl( SC6->C6_VALOR )
		
		dbSelectArea('SB1');dbSetorder(1)
		dbSeek(xFilial('SB1')+SC6->C6_PRODUTO)
		dbSelectArea("SF4");dbSetOrder(1)
		dbSeek(xFilial("SF4")+SC6->C6_TES)
		
		if mv_par04 == 1 .and. nCont > nMax
			oPrn:EndPage()
			//Inicia uma nova pagina
			oPrn:StartPage()
			nPag++
			u_VDCABPED('1', nPag, nPagT)
			nLin    :=1030
			nCont   := 1
		endif
		
		nImpost := SC6->C6_VALIMP //Valor do produto com imposto (IPI, ICMRET)
		
		//Caso esteja em branco, deve calcular
		//If Empty(nImpost)
		_ipip := 0
		_icmr := 0
		nImpost := C2IMPOST()
		//EndIf
		
		if mv_par04 == 1  //Se relatorio
			oPrn:Say(nLin,0060,OemToAnsi(SC6->C6_ITEM),	oFont07)  //   oFont08)
			oPrn:Say(nLin,0150,OemToAnsi(SC6->C6_PRODUTO), oFont07)
			oPrn:Say(nLin,0400,OemToAnsi(SB1->B1_GRTRIB),  oFont07)
			oPrn:Say(nLin,0470,OemToAnsi(substr(SB1->B1_DESC,1,65)),  oFont07)
			oPrn:Say(nLin,1450,OemToAnsi(SC6->C6_TES),  oFont07)
			oPrn:Say(nLin,1530,OemToAnsi(SC6->C6_UM),  oFont07)
			oPrn:Say(nLin,1580,_qtdimp,	oFont07)
			oPrn:Say(nLin,1750,_prcimp,	oFont07)
			oPrn:Say(nLin,1970,_totimp,	oFont07)
			oPrn:Say(nLin,2170,_alignvl(nImpost),	oFont07)
			
		else //Se Excel
			
			aItem := Array(Len(aCabExcel))
			aItem[01] := CHR(160)+SC5->C5_NUM
			aItem[02] := CHR(160)+SC6->C6_PEDCLI
			aItem[03] := CHR(160)+SA1->A1_COD
			aItem[04] := CHR(160)+SA1->A1_LOJA
			aItem[05] := CHR(160)+SA1->A1_NOME
			aItem[06] := CHR(160)+SA1->A1_CONTATO
			aItem[07] := SC5->C5_ENTREG
			aItem[08] := CHR(160)+SC5->C5_MENPED
			aItem[09] := SC5->C5_DESC1
			aItem[10] := SC5->C5_DESC2
			aItem[11] := SC5->C5_DESC3
			aItem[12] := SC5->C5_DESC4
			aItem[13] := SC5->C5_DESCAV
			aItem[14] := CHR(160)+SE4->E4_DESCRI
			aItem[15] := CHR(160)+SA3->A3_NREDUZ
			aItem[16] := SC5->C5_COMIS1
			aItem[17] := CHR(160)+SA1->A1_REGIAO
			
			aItem[18] := CHR(160)+SC6->C6_ITEM
			aItem[19] := CHR(160)+SC6->C6_PRODUTO
			aItem[20] := CHR(160)+SB1->B1_GRTRIB
			aItem[21] := CHR(160)+SB1->B1_DESC
			aItem[22] := CHR(160)+SC6->C6_TES
			aItem[23] := CHR(160)+SC6->C6_UM
			aItem[24] := SC6->C6_QTDVEN
			aItem[25] := SC6->C6_PRCVEN
			aItem[26] := SC6->C6_VALOR
			aItem[27] := nImpost
			aItem[28] := CHR(160)+''
			
			AADD(aIteExcel,aItem)
			aItem := {}
			
		endif
		
		nLin+=0040
		
		nTotImp += nImpost
		//nValIPI := iif(SF4->F4_IPI == 'S', SC6->C6_VALOR * (SB1->B1_IPI / 100), 0)
		nTotIPI += _ipip  //nValIPI
		nTSubs	+= _icmr
		nTotalItem += (SC6->C6_QTDVEN * SB1->B1_PESO)
		//nIpifre += iif(!empty(SC5->C5_FRETE) .and. SF4->F4_IPI == 'S', ((SC5->C5_FRETE * SC6->C6_VALOR) / nSubTot) * (SB1->B1_IPI / 100), 0)
		
		nCont++
		nItemI++

	Endif	
	dbSelectArea('SC6')
	DBSKIP()

ENDDO

MaFisEnd()

//Quando for imprimir os totais, deve verificar se não extrapolou
if mv_par04 == 1 .and. nCont > nMax-10
	SC6->(DbSkip(-1)) //Volta ao registro anterior
	oPrn:EndPage()
	//Inicia uma nova pagina
	oPrn:StartPage()
	nPag++
	u_VDCABPED('1', nPag, nPagT)
	nLin    :=1030
	SC6->(DbSkip())
endif

if mv_par04 == 1	//Se relatorio
	nLin+=40
	_totimp := _alignvl( nTotalItem )
	oPrn:Say(nLin,0060,"Peso Liquido:"	,oFont10N)   //,oFont12N)
	oPrn:Say(nLin,0450,_totimp,	oFont10N)
	_totimp := _alignvl( nSubTot )
	oPrn:Say(nLin,1400,"Valor Total dos Produtos:"	,oFont10N)
	oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
	oPrn:Say(nLin,2100,_totimp,	oFont10N)
	
	nLin+=70
	_totimp := _alignvl( nTotalItem + 1.5 )
	oPrn:Say(nLin,0060,"Peso Bruto:"	,oFont10N)
	oPrn:Say(nLin,0450,_totimp,	oFont10N)
	//_totimp := _alignvl( nTotIPI + nIpifre)
	_totimp := _alignvl( nTotIPI )
	oPrn:Say(nLin,1400,"Valor Total do IPI:"	,oFont10N)
	oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
	oPrn:Say(nLin,2100,_totimp,	oFont10N)
	
	nLin+=70
	_totimp := _alignvl( SC5->C5_FRETE )
	oPrn:Say(nLin,0060,"Valor do Frete: R$"	,oFont10N)
	oPrn:Say(nLin,0450,_totimp,	oFont10N)
	//_totimp := _alignvl( SC5->C5_ICMRET )
	_totimp := _alignvl( nTSubs )
	oPrn:Say(nLin,1400,"Valor Subs. Tributaria:"	,oFont10N)
	oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
	oPrn:Say(nLin,2100,_totimp,	oFont10N)
	
	nLin+=70
	_redesp := Posicione('SA4',1,xFilial('SA4')+SC5->C5_REDESP,'A4_NOME')
	oPrn:Say(nLin,0060,"Redespacho: "+_redesp	,oFont10N)
	//_totimp := _alignvl( (nSubTot + nTotIPI + SC5->C5_ICMRET) )
	//oPrn:Say(nLin,1400,"Valor Total do Pedido:"	,oFont10N)
	//oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
	//oPrn:Say(nLin,2100,_totimp,	oFont10N)
	
	//nLin+=70
	
	_totimp := _alignvl(nTotImp)
	oPrn:Say(nLin,1400,"Valor Total (c/Impostos):"	,oFont10N)
	oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
	oPrn:Say(nLin,2100,_totimp,	oFont10N)
	
	if SC5->C5_MOEDA == 1 .and. !empty(SC5->C5_FRETE)
		nLin+=70
		_totimp := _alignvl( (nSubTot + nTotIPI + SC5->C5_ICMRET + SC5->C5_FRETE) )
		oPrn:Say(nLin,1400,"Valor Total mais Frete:"	,oFont10N)
		oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
		oPrn:Say(nLin,2100,_totimp,	oFont10N)
		nLin+=70
		nLinQ := nLin
		oPrn:Say(nLin,0060,"Mens.Portal: "	,oFont10N)
	elseif SC5->C5_MOEDA == 2
		nLin+=70
		oPrn:Say(nLin,2100,"Ver Msg Abaixo",	oFont10N)
		nLin+=70
		nLinQ := nLin
		oPrn:Say(nLin,0710,"O Valor acima não inclui o frete, que está apresentado ao lado com valor em R$ (Reais)"	,oFont10N)
	else
		nLin+=140
		nLinQ := nLin
		oPrn:Say(nLin,0060,"Mens.Portal: "	,oFont10N)
	endif
	
	//mensgem do portal
	if !empty(SC5->C5_CODOBS)
		dbSelectArea('SYP');dbsetorder(1)
		dbSeek(xFilial('SYP')+SC5->C5_CODOBS,.t.)
		while !eof() .and. SYP->YP_FILIAL == xFilial('SYP') .and. SYP->YP_CHAVE == SC5->C5_CODOBS
			nLin += 50
			oPrn:Say(nLin,0060,OemToAnsi(SYP->YP_TEXTO)	,oFont12)
			dbSelectArea('SYP')
			dbskip()
		end
	endif
	
	nLinQ+=70
	oPrn:Box(nLinQ,1300,nLinQ+300,2390)
	oPrn:Say(nLinQ+15,1500,"APROVADO CRÉDITO - DCOM",	oFont14N)
	oPrn:Box(nLinQ+90,1300,nLinQ+300,1850)
	oPrn:Say(nLinQ+95,1330,"Data:",	oFont12)
	oPrn:Box(nLinQ+90,1850,nLinQ+300,2390)
	oPrn:Say(nLinQ+95,1880,"Responsável:",	oFont12)
	oPrn:Say(nLinQ+230,1330,"______/______/_____",	oFont14N)
	oPrn:Say(nLinQ+230,1880,"__________________",	oFont14N)
	
	
	oPrn:EndPage()
	
endif

Return


/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ORCAMENTO ¦ Autor ¦ J.Marcelino Correa   ¦ Data ¦03.06.2005¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Impressao 										          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ LAYOUT EXPEDICAO                                           ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
STATIC FUNCTION impPed02(lOnlyNews,cSequen)
**************************
Local nQtdSC9:=0
Local nEan
Local nDiv
Local nFech
Local aModelos
Local nPartes:=0
Local _x,i
Local lDivEan:=SuperGetMV("VD_DVEANEX",.F.,.F.)

dbSelectArea("SC5")

if mv_par04 == 1	//Se relatorio
	//Inicia uma nova pagina
	oPrn:StartPage()
endif

dbSelectArea("SA1")
dbSetOrder(01)
dbSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)

dbSelectArea("SA4")
dbSetOrder(01)
dbSeek(xFilial("SA4")+SC5->C5_TRANSP)

dbSelectArea("SA3")
dbSetOrder(01)
dbSeek(xFilial("SA3")+SC5->C5_VEND1)

dbSelectArea("SE4")
dbSetOrder(01)
dbSeek(xFilial("SE4")+SC5->C5_CONDPAG)

SB5->(DBSetOrder(1))

nlinF := 40
nlinI := 22   //39
nPagT := 1
nPagT2 := 1

//calcula total dos itens
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nContT := 1
aProds := {}  /// Picking
aProds2 := {} /// Pulmão (Volume fechado)

While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	
	If nOpcao171<>0 .and. (SC6->C6_QTDENT>=SC6->C6_QTDVEN .or. SC6->C6_BLQ<>' ' )
		SC6->(DBSkip())
		Loop
	Endif

	If fVerSC9(SC6->C6_NUM,SC6->C6_ITEM)
	
		dbSelectArea('SB1');dbSetorder(1)
		dbSeek(xFilial('SB1')+SC6->C6_PRODUTO)
		cOBS:=""
		
		nEan:=0
		
		If SB5->(DBSeek(xFilial("SB5")+SC6->C6_PRODUTO))
			If SB5->B5_EAN141<>0.and.SB5->B5_EAN141B<>'1'
				nEan:=SB5->B5_EAN141
			ElseIf SB5->B5_EAN142<>0.and.SB5->B5_EAN142B<>'1'
				nEan:=SB5->B5_EAN142
			ElseIf SB5->B5_EAN143<>0.and.SB5->B5_EAN143B<>'1'
				nEan:=SB5->B5_EAN143
			ElseIf SB5->B5_EAN144<>0.and.SB5->B5_EAN144B<>'1'
				nEan:=SB5->B5_EAN144
			ElseIf SB5->B5_EAN145<>0.and.SB5->B5_EAN145B<>'1'
				nEan:=SB5->B5_EAN145
			ElseIf SB5->B5_EAN146<>0.and.SB5->B5_EAN146B<>'1'
				nEan:=SB5->B5_EAN146
			ElseIf SB5->B5_EAN147<>0.and.SB5->B5_EAN147B<>'1'
				nEan:=SB5->B5_EAN147
			ElseIf SB5->B5_EAN148<>0.and.SB5->B5_EAN148B<>'1'
				nEan:=SB5->B5_EAN148
			Endif
		Endif
	
		ZZ6->(DBSetOrder(3))
	
		If FunName()=="VED171"  /// Chamada da expedição apenas imprime itens com saldo liberado
			nQtdSC9:=0
			
			If SC9->(DBSeek(xFilial("SC9")+SC5->C5_NUM+SC6->C6_ITEM))
				While SC9->(!EOF()) .And. SC9->(C9_FILIAL + C9_PEDIDO+ C9_ITEM) == SC5->(C5_FILIAL + C5_NUM +SC6->C6_ITEM )
					If Empty(SC9->C9_NFISCAL).and. Empty(SC9->C9_BLEST) .and. (!lOnlyNews .or. (lOnlyNews.and.ZZ6->(DBSeek(xFilial("ZZ6")+SC9->C9_PEDIDO+SC9->C9_ITEM+cSequen))))
						nQtdSC9+=SC9->C9_QTDLIB
					Endif
					SC9->(DBSkip())
				End
			Endif
			
			If nQtdSC9<>0
				
				If lDivEan .and. nEan<>0.and. (nQtdSC9)>=nEan 
					nDiv	:=NoRound((nQtdSC9)/nEan,0)
	                nFech	:=nEan*nDiv
					nSaldo	:=(nQtdSC9)-nFech
					
					aadd(aProds2,{ SC6->C6_ITEM, SC6->C6_PRODUTO, substr(SB1->B1_DESC,1,35), SC6->C6_UM, nFech, SB1->B1_LOCFIS, SB1->B1_PESO, SC6->C6_TES,cOBS })
					
					If nSaldo>0
						aadd(aProds,{ SC6->C6_ITEM, SC6->C6_PRODUTO, substr(SB1->B1_DESC,1,35), SC6->C6_UM, nSaldo, SB1->B1_LOCFIS, SB1->B1_PESO, SC6->C6_TES,cOBS })
					Endif
				Else
					aadd(aProds,{ SC6->C6_ITEM, SC6->C6_PRODUTO, substr(SB1->B1_DESC,1,35), SC6->C6_UM, nQtdSC9, SB1->B1_LOCFIS, SB1->B1_PESO, SC6->C6_TES,cOBS })
				Endif
				
				////aadd(aProds,{ SC6->C6_ITEM, SC6->C6_PRODUTO, substr(SB1->B1_DESC,1,35), SC6->C6_UM, nQtdSC9, SB1->B1_LOCFIS, SB1->B1_PESO, SC6->C6_TES,cOBS })
				///	aadd(aProds,{ SC6->C6_ITEM, SC6->C6_PRODUTO, substr(SB1->B1_DESC,1,35), SC6->C6_UM, SC6->C6_QTDVEN-SC6->C6_QTDENT, SB1->B1_LOCFIS, SB1->B1_PESO, SC6->C6_TES,cOBS })
			Endif
			
			nContT++
		Else
			If lDivEan .and. nEan<>0.and. (SC6->C6_QTDVEN-SC6->C6_QTDENT)>=nEan 
				nDiv	:=NoRound((SC6->C6_QTDVEN-SC6->C6_QTDENT)/nEan,0)
	            nFech	:=nEan*nDiv
	
				nSaldo	:=(SC6->C6_QTDVEN-SC6->C6_QTDENT)-nFech
				
				aadd(aProds2,{ SC6->C6_ITEM, SC6->C6_PRODUTO, substr(SB1->B1_DESC,1,35), SC6->C6_UM, nFech, SB1->B1_LOCFIS, SB1->B1_PESO, SC6->C6_TES,cOBS })
				
				If nSaldo>0
					aadd(aProds,{ SC6->C6_ITEM, SC6->C6_PRODUTO, substr(SB1->B1_DESC,1,35), SC6->C6_UM, nSaldo, SB1->B1_LOCFIS, SB1->B1_PESO, SC6->C6_TES,cOBS })
				Endif
			Else
				aadd(aProds,{ SC6->C6_ITEM, SC6->C6_PRODUTO, substr(SB1->B1_DESC,1,35), SC6->C6_UM, SC6->C6_QTDVEN-SC6->C6_QTDENT, SB1->B1_LOCFIS, SB1->B1_PESO, SC6->C6_TES,cOBS })
			Endif
			nContT++
		Endif
	
    Endif
	
	dbSelectArea('SC6')
	DBSKIP()
	
ENDDO

//organiza por localizacao fisica
aSort( aProds,,, {|x,y| x[6] < y[6]})
aSort( aProds2,,, {|x,y| x[6] < y[6]})

aPag:={0,0}

nLinMax:=40 //// Itens máximos por página cheia
nLinMet:=25 /// Itens máximos por página com rodapé na mesma página

nMax:=nLinMax

If len(aProds)<nLinMet
	aPag[1]:=1
ElseIf len(aProds)<nLinMax
		aPag[1]:=2
Else   
    aPag[1]:=int(len(aProds)/nLinMax,0)
    nRes:=MOD(len(aProds),nLinMax)
    If nRes<nLinMet
		aPag[1]++
	Else    
		aPag[1]+=2
    Endif
Endif

If len(aProds2)<nLinMet
	aPag[2]:=1
ElseIf len(aProds2)<nLinMax
		aPag[2]:=2
Else   
    aPag[2]:=int(len(aProds2)/nLinMax,0)
    nRes:=MOD(len(aProds2),nLinMax)
    If nRes<nLinMet
		aPag[2]++
	Else    
		aPag[2]+=2
    Endif
Endif


   
/* Alteração contagem de páginas
if nContT > nLinF .and. nContT == nLinI
	nMax := nLinF
elseif nContT < nLinF .and. nContT > nLinI
	nMax := nLinI
else
	nMax := nLinF
endif

//Conta as paginas
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)

aPag:={0,0}
aPag[1]:=Max(len(aProds)/nMax,1)

If aPag[1]>1
   If aPag[1]>Round(aPag[1],0)
   		aPag[1]:=Round(aPag[1],0)+1
   Else
   		aPag[1]:=Round(aPag[1],0)
   Endif
Endif

aPag[2]:=Max(len(aProds2)/nMax,1)

If aPag[2]>1
   If aPag[2]>Round(aPag[2],0)
   		aPag[2]:=Round(aPag[2],0)+1
   Else
   		aPag[2]:=Round(aPag[2],0)
   Endif
Endif

While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	
	if nCont > nMax
		nPagT ++
		nCont := 1
	endif
	nCont++
	dbSelectArea('SC6')
	DBSKIP()
End

If nCont > nMax   //nMax-10
	nPagT++
EndIf

*/



aModelos:={}    /// Controle de impressão para separar itens de Picking e Pulmão
aadd(aModelos,aProds)
aadd(aModelos,aProds2)

If Len(aProds)>0
	nPartes++
Endif

If Len(aProds2)>0
	nPartes++
Endif

aProds:={}
nParte:=0

For i:=1 to len(aModelos)
	
	aProds:=aModelos[i]
	
	If len(aProds)>0
		nParte++
		if mv_par04 == 1	//Se relatorio
			//imprime o cabeçalho
			dbSelectArea("SC6")
			dbSetOrder(01)
			dbSeek(xFilial("SC6")+SC5->C5_NUM,.T.)
			nPag := 1
			u_VDCABPED('2', nPag, aPag[i],If(lDivEan,If(i==1,"(AVULSO - PICKING)","(CAIXA FECHADA - PULMAO) " ),""),If(lDivEan,"PARTE "+Transf(nParte,"9")+"/"+Transf(nPartes,"9"),""),cSequen)
		endif
		
		nLin    :=845
		nItens := nQuant := nPeso := 0
		nCont   := 1
		for _x := 1 to len(aProds)
			
			_qtdimp := _alignvl( aProds[_x][5] )
			_pesimp := _alignvl( aProds[_x][7],TamSx3("B1_PESO")[1],TamSx3("B1_PESO")[2] )
			
			dbSelectArea('SB1');dbSetorder(1)
			dbSeek(xFilial('SB1')+aProds[_x][2])
			dbSelectArea("SF4");dbSetOrder(1)
			dbSeek(xFilial("SF4")+aProds[_x][8])
			
			if mv_par04 == 1 .and. nCont > nMax
				oPrn:EndPage()
				//Inicia uma nova pagina
				oPrn:StartPage()
				nPag++
				u_VDCABPED('2', nPag, aPag[i],If(lDivEan,If(i==1,"(AVULSO - PICKING)","(CAIXA FECHADA - PULMAO) " ),""),If(lDivEan,"PARTE "+Transf(i,"9")+"/"+Transf(nPartes,"9"),""),cSequen)
				nLin    := 845
				nCont   := 1
			endif
			
			if mv_par04 == 1	//Se relatorio
				oPrn:Say(nLin,0100,OemToAnsi(aProds[_x][1]), oFontT10)  //, oFont08)
				oPrn:Say(nLin,0200,OemToAnsi(aProds[_x][2]), oFontT10)
				if !empty(SB1->B1_CODANT)
					oPrn:Say(nLin,0460,"A-",  oFont08N)
				elseif !empty(SB1->B1_ALTER)
					oPrn:Say(nLin,0460," *",  oFont08N)
				endif
				oPrn:Say(nLin,0500,OemToAnsi(aProds[_x][3]),  oFontT10)
				oPrn:Say(nLin,1300,OemToAnsi(aProds[_x][4]),  oFontT10)
				oPrn:Say(nLin,1370,_qtdimp,	oFontT10)
				oPrn:Say(nLin,1625,OemToAnsi(aProds[_x][6]),	oFontT10)
				
				if SF4->F4_ESTOQUE <> 'S'
					oPrn:Say(nLin,1920,OemToAnsi("Sem Mov.Estoque"),	oFontT10)
				Else
					oPrn:Say(nLin,1920,OemToAnsi(aProds[_x][9]),	oFontT10)
				Endif
				
				/*
				elseif SB1->B1_GRUPO == 'Z.07'
				oPrn:Say(nLin,1920,OemToAnsi("Sem Ferramenta"),	oFontT10)
				endif
				*/
				///			oPrn:Say(nLin,2160,_pesimp,	oFontT10)
				oPrn:Say(nLin,2140,_pesimp,	oFontT10)
				
				nLin+=039
				oPrn:Line ( nLin, 0050, nLin, 2390 )
				oPrn:Line ( nLin+1, 0050, nLin+1, 2390 )
			else	//Se excel
				
				aItem := Array(Len(aCabExcel))
				aItem[01] := CHR(160)+SC5->C5_NUM
				aItem[02] := CHR(160)+SC6->C6_PEDCLI
				aItem[03] := CHR(160)+SA1->A1_COD
				aItem[04] := CHR(160)+SA1->A1_LOJA
				aItem[05] := CHR(160)+SA1->A1_NOME
				aItem[06] := CHR(160)+SA1->A1_CONTATO
				aItem[07] := SC5->C5_ENTREG
				aItem[08] := CHR(160)+SC5->C5_MENPED
				aItem[09] := CHR(160)+SE4->E4_DESCRI
				
				aItem[10] := CHR(160)+aProds[_x][1]
				aItem[11] := CHR(160)+aProds[_x][2] +' '+ iif(!empty(SB1->B1_CODANT), "A-", iif(!empty(SB1->B1_ALTER), " *", ''))
				aItem[12] := CHR(160)+aProds[_x][3]
				aItem[13] := CHR(160)+aProds[_x][4]
				aItem[14] := aProds[_x][5]
				aItem[15] := CHR(160)+aProds[_x][6]
				aItem[16] := CHR(160)+iif(SF4->F4_ESTOQUE <> 'S', "Sem Mov.Estoque", iif(SB1->B1_GRUPO == 'Z.07', "Sem Ferramenta", ''))
				aItem[17] := aProds[_x][7]
				aItem[18] := CHR(160)+''
				
				AADD(aIteExcel,aItem)
				aItem := {}
				
			endif
			
			nLin+=0025
			
			nItens += 1
			nQuant += aProds[_x][5]
			nPeso  += (aProds[_x][5] * aProds[_x][7])
			nCont  ++
		next
		
		//Quando for imprimir os totais, deve verificar se não extrapolou
///		if mv_par04 == 1 .and. nCont > nMax-10
		if mv_par04 == 1 .and. nCont > nLinMet
			SC6->(DbSkip(-1)) //Volta ao registro anterior
			oPrn:EndPage()
			//Inicia uma nova pagina
			oPrn:StartPage()
			nPag++
			u_VDCABPED('2', nPag, aPag[i],If(lDivEan,If(i==1,"(AVULSO - PICKING)","(CAIXA FECHADA - PULMAO) " ),""),If(lDivEan,"PARTE "+Transf(i,"9")+"/"+Transf(nPartes,"9"),""),cSequen)
///			u_VDCABPED('1', nPag, aPag[i])
			nLin    :=1030
			SC6->(DbSkip())
		endif
		
		if mv_par04 == 1	//Se relatorio
			_totimp := _alignvl( nItens )
			oPrn:Say(nLin,0060,"TOTAIS:"	,oFont12N)
			oPrn:Say(nLin,0210,_totimp,	oFont12N)
			_totimp := _alignvl( nQuant )
			oPrn:Say(nLin,1365,_totimp, oFont12N)
			_totimp := _alignvl( nPeso )
			oPrn:Say(nLin,2120,_totimp,	oFont12N)
			
			//nLin+=90
			/*nLin+=80
			oPrn:Box(nLin,1665,nLin+290,2330)
			oPrn:Say(nLin+10,1685,"Reservado para controle peso caixas"	,oFont12N)
			
			nLin+=10
			oPrn:Say(nLin,0060,"1º SEPARAÇÃO"	,oFont12N)
			oPrn:Say(nLin,1030,"COMPLEMENTO FINAL"	,oFont12N)
			
			
			nLin+=50
			oPrn:Say(nLin,0060,OemToAnsi("Peso Bruto ------------------------------->"),oFont12)
			nLin+=50
			oPrn:Say(nLin,0060,OemToAnsi("Peso Liquido ----------------------------->"),oFont12)
			oPrn:Say(nLin,1030,OemToAnsi("Complementado Por -------------------->"),oFont12)
			nLin+=50
			oPrn:Say(nLin,0060,OemToAnsi("Separado Por ---------------------------->"),oFont12)
			oPrn:Say(nLin,1030,OemToAnsi("Data ----------------------------------------->"),oFont12)
			nLin+=50
			oPrn:Say(nLin,0060,OemToAnsi("Data ---------------------------------------->"),oFont12)
			nLin+=50
			oPrn:Say(nLin,0060,OemToAnsi("Tempo: ------------------------------------>"),oFont12)
			nLin+=50
			oPrn:Say(nLin,0060,OemToAnsi("Volume: ------------------------------------>"),oFont12)
			nLin+=50
			oPrn:Line ( nLin, 0050, nLin, 2390 )
			
			nLin+=25
			oPrn:Say(nLin,0060,OemToAnsi("APÓS ANALISE DO SETOR DE PCP CONCLUIMOS QUE :"),oFont12N)
			oPrn:Box( nLin,1045,nLin+45,1135)
			oPrn:Say(nLin+5,1185,OemToAnsi("SERÁ ENT. NA DATA."),oFont12I)
			oPrn:Box( nLin,1625,nLin+45,1715)
			oPrn:Say(nLin+5,1765,OemToAnsi("NÃO SERÁ ENT. NA DATA"),oFont12I)
			nLin+=50
			oPrn:Line ( nLin, 0050, nLin, 2390 )
			nLin+=25
			oPrn:Say(nLin,0060,OemToAnsi("NÃO SERÁ ENTREGUE DEVIDO AOS SEGUINTES MOTIVOS:"),oFont12N)
			oPrn:Box( nLin,1130,nLin+50,1220)
			oPrn:Say(nLin+5,1270,OemToAnsi("FALTA DE MP."),oFont12)
			oPrn:Box( nLin,1625,nLin+50,1715)
			oPrn:Say(nLin+5,1765,OemToAnsi("FALTA DE FERRAMENTA"),oFont12)
			
			nLin+=70
			oPrn:Box( nLin,0060,nLin+50,0150)
			oPrn:Say(nLin+5,0200,OemToAnsi("RECURSOS TODOS ALOCADOS"),oFont12)
			oPrn:Box( nLin,0900,nLin+50,0990)
			oPrn:Say(nLin+5,1040,OemToAnsi("FALTA DE PI IMPORTADOS"),oFont12)
			oPrn:Box( nLin,1625,nLin+50,1715)
			oPrn:Say(nLin+5,1765,OemToAnsi("OUTROS"),oFont12)
			
			nLin+=090
			oPrn:Box(nLin,0060,nLin+300,2390)
			nLin+=010
			oPrn:Say(nLin,0080,OemToAnsi("OBSERVAÇÕES:"),oFont12N)
			nLin+=190
			oPrn:Say(nLin,0080,OemToAnsi(iif(SA1->A1_GRPVEN == '000001','EXIGE CONFERÊNCIA VIA LEITOR CÓDIGO DE BARRAS','')),oFont12N)
			nLin+=50
			_idioma := ''
			if SA1->A1_IDIOMA == "1"
				_idioma := "PORTUGUÊS"
			elseif SA1->A1_IDIOMA == "2"
				_idioma := "INGLÊS"
			elseif SA1->A1_IDIOMA == "3"
				_idioma := "ESPANHOL"
			elseif SA1->A1_IDIOMA == "4"
				_idioma := "ITALIANO"
			endif
			
			oPrn:Say(nLin,0080,OemToAnsi("IDIOMA PARA IMPRESSÃO DE ETIQUETAS = "+_idioma),oFont12N)
			
			nLin+=070
			oPrn:Say(nLin,0080,OemToAnsi("Observações do cliente:"),oFont12N)
			nLin+=060
			oPrn:Box(nLin,0060,nLin+90,2390)*/
			
			oPrn:EndPage()
			
			
		endif
		
	Endif
	
Next i

Return


/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ORCAMENTO ¦ Autor ¦ J.Marcelino Correa   ¦ Data ¦03.06.2005¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Impressao 										          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ LAYOUT EXPORTACAO                                          ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
STATIC FUNCTION impPed03()
Local lImprimiu:=.F.

dbSelectArea("SC5")

if mv_par04 == 1	//Se relatorio
	//Inicia uma nova pagina
	oPrn:StartPage()
endif

dbSelectArea("SA1")
dbSetOrder(01)
dbSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)

dbSelectArea("SA4")
dbSetOrder(01)
dbSeek(xFilial("SA4")+SC5->C5_TRANSP)

dbSelectArea("SA3")
dbSetOrder(01)
dbSeek(xFilial("SA3")+SC5->C5_VEND1)

dbSelectArea("SE4")
dbSetOrder(01)
dbSeek(xFilial("SE4")+SC5->C5_CONDPAG)

nlinF := 43
nlinI := 52
nPagT := 1
nTotImp := 0

//calcula total dos itens
nSubTot := 0
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nContT := 1
While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	If fVerSC9(SC6->C6_NUM,SC6->C6_ITEM)
     	 lImprimiu:=.T.
		nSubTot += SC6->C6_VALOR
		nContT++
	Endif	
	dbSelectArea('SC6')
	DBSKIP()
ENDDO

If	!lImprimiu
    Alert("Não existem dados para impressão com os parâmetros informados")
	Return
Endif

if nContT > nLinF .and. nContT == nLinI
	nMax := nLinF
elseif nContT > nLinF .and. nContT > nLinI
	nMax := nLinI
else
	nMax := nLinF
endif

//Conta as paginas
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nCont := 1
While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	If fVerSC9(SC6->C6_NUM,SC6->C6_ITEM)

		if nCont > nMax
			nPagT ++
			nCont := 1
		endif
		nCont++
    Endif

	dbSelectArea('SC6')
	DBSKIP()
ENDDO

If nCont > nMax-10
	nPagT++
EndIf

if mv_par04 == 1	//Se relatorio
	//imprime o cabeçalho
	dbSelectArea("SC6")
	dbSetOrder(01)
	dbSeek(xFilial("SC6")+SC5->C5_NUM,.T.)
	nPag := 1
	u_VDCABPED('3', nPag, nPagT)
endif

cTipo2	:= "C"
If SC5->C5_TIPO $ "DB"
	cTipo2 := 'F'
EndIf
MaFisIni(	SC5->C5_CLIENTE,;
SC5->C5_LOJACLI,;
cTipo2,;
SC5->C5_TIPO,;
SC5->C5_TIPOCLI,;
MaFisRelImp("MTR700",{"SC5","SC6"}),,,"SB1","MTR700")

dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nLin    :=1030
nIpifre := 	nTotIPI := 	nVlrIPI := 	nICMS := nTotICMS := nTotalGeral := nPesoItem := nTotalItem := nTotalNota := 0
nCont   := 1
nItemI	:= 1
While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM

	If fVerSC9(SC6->C6_NUM,SC6->C6_ITEM)
		
		//_qtdimp := _alignvl( SC6->C6_QTDVEN )
		//_prcimp := _alignvl( SC6->C6_PRCVEN )
		
		_qtdimp := alltrim(transf(SC6->C6_QTDVEN, "@E 999,999.999"))
		_ntam := 11 - len(_qtdimp)
		if SC6->C6_QTDVEN >= 1000
			_qtdimp := repli(chr(32),(_ntam*2))+_qtdimp
		else
			_qtdimp := repli(chr(32),(_ntam*2)-1)+_qtdimp
		endif
		
		_prcimp := alltrim(transf(SC6->C6_PRCVEN, "@E 999,999.9999"))
		_ntam := 12 - len(_prcimp)
		if SC6->C6_PRCVEN >= 1000
			_prcimp := repli(chr(32),(_ntam*2))+_prcimp
		else
			_prcimp := repli(chr(32),(_ntam*2)-1)+_prcimp
		endif
		
		_totimp := _alignvl( SC6->C6_VALOR )
		
		dbSelectArea('SB1');dbSetorder(1)
		dbSeek(xFilial('SB1')+SC6->C6_PRODUTO)
		dbSelectArea("SF4");dbSetOrder(1)
		dbSeek(xFilial("SF4")+SC6->C6_TES)
		
		_pesimp := alltrim(transf(SB1->B1_PESO, "@E 9,999.99999"))
		_ntam := 12 - len(_pesimp)
		if SB1->B1_PESO > 1000
			_pesimp := repli(chr(32),(_ntam*2))+_pesimp
		else
			_pesimp := repli(chr(32),(_ntam*2)-1)+_pesimp
		endif
		
		if mv_par04 == 1 .and. nCont > nMax
			oPrn:EndPage()
			//Inicia uma nova pagina
			oPrn:StartPage()
			nPag++
			u_VDCABPED('3', nPag, nPagT)
			nLin    :=1030
			nCont   := 1
		endif
		
		nImpost := SC6->C6_VALIMP //Valor do produto com imposto (IPI, ICMRET)
		
		//Caso esteja em branco, deve calcular
		If Empty(nImpost)
			nImpost := C2IMPOST()
		EndIf
		
		if mv_par04 == 1	//Se relatorio
			oPrn:Say(nLin,0060,OemToAnsi(SC6->C6_ITEM),	   oFont08)
			oPrn:Say(nLin,0180,OemToAnsi(SC6->C6_PRODUTO), oFont08)
			oPrn:Say(nLin,0430,OemToAnsi(substr(SB1->B1_DESC,1,50)),  oFont08)
			if !empty(SB1->B1_PESO)
				oPrn:Say(nLin,1150,_pesimp,  oFont08)
			endif
			oPrn:Say(nLin,1350,OemToAnsi(SC6->C6_UM),  oFont08)
			oPrn:Say(nLin,1400,_qtdimp,	oFont08)
			oPrn:Say(nLin,1615,_prcimp,	oFont08)
			oPrn:Say(nLin,1915,_totimp,	oFont08)
			oPrn:Say(nLin,2115,_alignvl(nImpost),	oFont08)
		else	//Se excel
			
			aItem := Array(Len(aCabExcel))
			aItem[01] := CHR(160)+SC5->C5_NUM
			aItem[02] := CHR(160)+SC6->C6_PEDCLI
			aItem[03] := CHR(160)+SA1->A1_COD
			aItem[04] := CHR(160)+SA1->A1_LOJA
			aItem[05] := CHR(160)+SA1->A1_NOME
			aItem[06] := CHR(160)+SA1->A1_CONTATO
			aItem[07] := SC5->C5_ENTREG
			aItem[08] := CHR(160)+SC5->C5_MENPED
			aItem[09] := SC5->C5_DESC1
			aItem[10] := SC5->C5_DESC2
			aItem[11] := SC5->C5_DESC3
			aItem[12] := SC5->C5_DESC4
			aItem[13] := CHR(160)+SE4->E4_DESCRI
			aItem[14] := CHR(160)+SA3->A3_NREDUZ
			
			aItem[15] := CHR(160)+SC6->C6_ITEM
			aItem[16] := CHR(160)+SC6->C6_PRODUTO
			aItem[17] := CHR(160)+SB1->B1_DESC
			aItem[18] := SB1->B1_PESO
			aItem[19] := CHR(160)+SC6->C6_UM
			aItem[20] := SC6->C6_QTDVEN
			aItem[21] := SC6->C6_PRCVEN
			aItem[22] := SC6->C6_VALOR
			aItem[23] := nImpost
			aItem[24] := CHR(160)+''
			
			AADD(aIteExcel,aItem)
			aItem := {}
			
		endif
		
		nLin+=0040
		
		nValIPI := iif(SF4->F4_IPI == 'S', SC6->C6_VALOR * (SB1->B1_IPI / 100), 0)
		nTotIPI += nValIPI
		nTotalItem += (SC6->C6_QTDVEN * SB1->B1_PESO)
		nIpifre += iif(!empty(SC5->C5_FRETE) .and. SF4->F4_IPI == 'S', SC5->C5_FRETE / SC6->C6_VALOR * nSubTot * (SB1->B1_IPI / 100), 0)
		nCont   ++
		nTotImp += nImpost
		nItemI++
	Endif
	dbSelectArea('SC6')
	DBSKIP()
ENDDO
MaFisEnd()

//Quando for imprimir os totais, deve verificar se não extrapolou
if mv_par04 == 1 .and. nCont > nMax-10
	SC6->(DbSkip(-1)) //Volta ao registro anterior
	oPrn:EndPage()
	//Inicia uma nova pagina
	oPrn:StartPage()
	nPag++
	u_VDCABPED('1', nPag, nPagT)
	nLin    :=1030
	SC6->(DbSkip())
endif

if mv_par04 == 1	//Se relatorio
	nLin+=40
	_totimp := _alignvl( nTotalItem )
	oPrn:Say(nLin,0060,"Peso Liquido:"	,oFont10N)
	oPrn:Say(nLin,0450,_totimp,	oFont10N)
	_totimp := _alignvl( nSubTot )
	oPrn:Say(nLin,1400,"Valor Total dos Produtos:"	,oFont10N)
	oPrn:Say(nLin,2115,_totimp,	oFont10N)
	
	nLin+=70
	_totimp := _alignvl( nTotalItem + 1.5 )
	oPrn:Say(nLin,0060,"Peso Bruto:"	,oFont10N)
	oPrn:Say(nLin,0450,_totimp,	oFont10N)
	_totimp := _alignvl( (nSubTot + SC5->C5_FRETE) )
	oPrn:Say(nLin,1400,"Valor Total do Pedido:"	,oFont10N)
	oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$")	,oFont10N)
	oPrn:Say(nLin,2115,_totimp,	oFont10N)
	
	nLin+=70
	_totimp := _alignvl( SC5->C5_FRETE )
	oPrn:Say(nLin,0060,"Valor do Frete:"	,oFont10N)
	oPrn:Say(nLin,0450,_totimp,	oFont10N)
	_totimp := _alignvl(nTotImp)
	oPrn:Say(nLin,1400,"Valor Total dos Produtos (c/Imposto):"	,oFont10N)
	oPrn:Say(nLin,2115,_totimp,	oFont10N)
	
	oPrn:EndPage()
endif

Return

/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ORCAMENTO ¦ Autor ¦ J.Marcelino Correa   ¦ Data ¦03.06.2005¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Impressao 										          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ LAYOUT RESIDUO NORMAL                                      ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
STATIC FUNCTION impPed04()

//Verificar se pedido escolhido possui residuo
nResiduo := 0

dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)

While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	If SC6->C6_BLQ <> 'R' .and. (C6_QTDVEN - C6_QTDENT <> 0)
		nResiduo += (SC6->C6_QTDVEN - SC6->C6_QTDENT)
	Endif
	dbSelectArea('SC6')
	DBSKIP()
end

if nResiduo==0
	msginfo ("Este pedido nao possui residuos para imprimir!","Impressao de Pedido","STOP")
	return
endif

dbSelectArea("SC5")

if mv_par04 == 1	//Se relatorio
	//Inicia uma nova pagina
	oPrn:StartPage()
endif

dbSelectArea("SA1")
dbSetOrder(01)
dbSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)

dbSelectArea("SA4")
dbSetOrder(01)
dbSeek(xFilial("SA4")+SC5->C5_TRANSP)

dbSelectArea("SA3")
dbSetOrder(01)
dbSeek(xFilial("SA3")+SC5->C5_VEND1)

dbSelectArea("SE4")
dbSetOrder(01)
dbSeek(xFilial("SE4")+SC5->C5_CONDPAG)

nlinF := 43
nlinI := 52
nPagT := 1
nTotImp := 0

//calcula total dos itens
nSubTot := 0
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nContT := 1
While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	if ((SC6->C6_QTDVEN - SC6->C6_QTDENT))<=0 .or. alltrim(SC6->C6_BLQ)=="R"
		dbSelectArea('SC6')
		DBSKIP()
		loop
	endif
	nSubTot += C6_PRCVEN * (C6_QTDVEN - C6_QTDENT)//SC6->C6_VALOR  //Revisao 004- 08.04.15
	nContT++
	dbSelectArea('SC6')
	DBSKIP()
ENDDO

if nContT > nLinF .and. nContT == nLinI
	nMax := nLinF
elseif nContT > nLinF .and. nContT > nLinI
	nMax := nLinI
else
	nMax := nLinF
endif

//Conta as paginas
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nCont := 1
While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	if ((SC6->C6_QTDVEN - SC6->C6_QTDENT))<=0 .or. alltrim(SC6->C6_BLQ)=="R"
		dbSelectArea('SC6')
		DBSKIP()
		loop
	endif
	if nCont > nMax
		nPagT ++
		nCont := 1
	endif
	nCont++
	dbSelectArea('SC6')
	DBSKIP()
ENDDO
If nCont > nMax-10
	nPagT++
EndIf

if mv_par04 == 1	//Se relatorio
	//imprime o cabeçalho
	dbSelectArea("SC6")
	dbSetOrder(01)
	dbSeek(xFilial("SC6")+SC5->C5_NUM,.T.)
	nPag := 1
	u_VDCABPED('4', nPag, nPagT)
endif

cTipo2	:= "C"
If SC5->C5_TIPO $ "DB"
	cTipo2 := 'F'
EndIf
MaFisIni(	SC5->C5_CLIENTE,;
SC5->C5_LOJACLI,;
cTipo2,;
SC5->C5_TIPO,;
SC5->C5_TIPOCLI,;
MaFisRelImp("MTR700",{"SC5","SC6"}),,,"SB1","MTR700")

dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nLin    :=1030
nTSubs	:= 0
nIpifre := 	nTotIPI := 	nVlrIPI := 	nICMS := nTotICMS := nTotalGeral := nPesoItem := nTotalItem := nTotalNota := 0
nCont   := 1
nItemI	:= 1
While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	
	if ((SC6->C6_QTDVEN - SC6->C6_QTDENT))<=0 .or. alltrim(SC6->C6_BLQ)=="R"
		dbSelectArea('SC6')
		DBSKIP()
		loop
	endif
	
	_qtdimp := _alignvl( (SC6->C6_QTDVEN - SC6->C6_QTDENT) )
	//_prcimp := _alignvl( SC6->C6_PRCVEN )
	_prcimp := _alignvl( SC6->C6_PRCVEN, TamSx3("C6_PRCVEN")[1], TamSx3("C6_PRCVEN")[2] )
	_totimp := _alignvl(C6_PRCVEN * (C6_QTDVEN - C6_QTDENT))//SC6->C6_VALOR  //Revisao 004- 08.04.15//_alignvl( SC6->C6_VALOR )
	
	dbSelectArea('SB1');dbSetorder(1)
	dbSeek(xFilial('SB1')+SC6->C6_PRODUTO)
	_pesimp := _alignvl( SB1->B1_PESO,TamSx3("B1_PESO")[1],TamSx3("B1_PESO")[2] )
	dbSelectArea("SF4");dbSetOrder(1)
	dbSeek(xFilial("SF4")+SC6->C6_TES)
	
	if mv_par04 == 1 .and. nCont > nMax
		oPrn:EndPage()
		//Inicia uma nova pagina
		oPrn:StartPage()
		nPag++
		u_VDCABPED('4', nPag, nPagT)
		nLin    :=1030
		nCont   := 1
	endif
	
	//nImpost := SC6->C6_VALIMP //Valor do produto com imposto (IPI, ICMRET)
	
	//Caso esteja em branco, deve calcular
	//If Empty(nImpost)
	nImpost := C2IMPOST('SC52')
	//EndIf
	
	if mv_par04 == 1
		oPrn:Say(nLin,0060,OemToAnsi(SC6->C6_ITEM),	   oFontT10)   //oFont08)
		oPrn:Say(nLin,0180,OemToAnsi(SC6->C6_PRODUTO), oFontT10)
		oPrn:Say(nLin,0500,OemToAnsi(SB1->B1_GRTRIB),  oFontT10)
		oPrn:Say(nLin,0570,OemToAnsi(substr(SB1->B1_DESC,1,46)),  oFontT10)
		oPrn:Say(nLin,1535,OemToAnsi(SC6->C6_TES),  oFontT10)
		oPrn:Say(nLin,1615,OemToAnsi(SC6->C6_UM),  oFontT10)
		//oPrn:Say(nLin,1650,_qtdimp,	oFont08)
		//oPrn:Say(nLin,1900,_prcimp,	oFont08)
		oPrn:Say(nLin,1600,_pesimp,	oFontT10)
		oPrn:Say(nLin,1770,_qtdimp,	oFontT10)
		oPrn:Say(nLin,1970,_prcimp,	oFontT10)
		oPrn:Say(nLin,2170,_totimp,	oFontT10)
	else	//Se Excel
		
		aItem := Array(Len(aCabExcel))
		aItem[01] := CHR(160)+SC5->C5_NUM
		aItem[02] := CHR(160)+SC6->C6_PEDCLI
		aItem[03] := CHR(160)+SA1->A1_COD
		aItem[04] := CHR(160)+SA1->A1_LOJA
		aItem[05] := CHR(160)+SA1->A1_NOME
		aItem[06] := CHR(160)+SA1->A1_CONTATO
		aItem[07] := SC5->C5_ENTREG
		aItem[08] := CHR(160)+SC5->C5_MENPED
		aItem[09] := SC5->C5_DESC1
		aItem[10] := SC5->C5_DESC2
		aItem[11] := SC5->C5_DESC3
		aItem[12] := SC5->C5_DESC4
		aItem[13] := SC5->C5_DESCAV
		aItem[14] := CHR(160)+SE4->E4_DESCRI
		aItem[15] := CHR(160)+SA3->A3_NREDUZ
		aItem[16] := SC5->C5_COMIS1
		aItem[17] := CHR(160)+SA1->A1_REGIAO
		
		aItem[18] := CHR(160)+SC6->C6_ITEM
		aItem[19] := CHR(160)+SC6->C6_PRODUTO
		aItem[20] := CHR(160)+SB1->B1_GRTRIB
		aItem[21] := CHR(160)+SB1->B1_DESC
		aItem[22] := CHR(160)+SC6->C6_TES
		aItem[23] := CHR(160)+SC6->C6_UM
		aItem[24] := SB1->B1_PESO
		aItem[25] := SC6->C6_QTDVEN
		aItem[26] := SC6->C6_PRCVEN
		aItem[27] := SC6->C6_VALOR
		aItem[28] := CHR(160)+''
		
		AADD(aIteExcel,aItem)
		aItem := {}
		
	endif
	
	nLin+=0040
	
	nValIPI := iif(SF4->F4_IPI == 'S', SC6->C6_VALOR * (SB1->B1_IPI / 100), 0)
	nTotIPI += nValIPI
	nTotalItem += ((SC6->C6_QTDVEN - SC6->C6_QTDENT) * SB1->B1_PESO)
	nIpifre += iif(!empty(SC5->C5_FRETE) .and. SF4->F4_IPI == 'S', SC5->C5_FRETE / SC6->C6_VALOR * nSubTot * (SB1->B1_IPI / 100), 0)
	nCont++
	nTotImp += nImpost
	nTSubs += nImpost
	nItemI++
	
	dbSelectArea('SC6')
	DBSKIP()
ENDDO
MaFisEnd()

//Quando for imprimir os totais, deve verificar se não extrapolou
if mv_par04 == 1 .and. nCont > nMax-10
	SC6->(DbSkip(-1)) //Volta ao registro anterior
	oPrn:EndPage()
	//Inicia uma nova pagina
	oPrn:StartPage()
	nPag++
	u_VDCABPED('1', nPag, nPagT)
	nLin    :=1030
	SC6->(DbSkip())
endif

if mv_par04 == 1
	nLin+=40
	_totimp := _alignvl( nTotalItem )
	oPrn:Say(nLin,0060,"Peso Liquido:"	,oFont10N)
	oPrn:Say(nLin,0450,_totimp,	oFont10N)
	_totimp := _alignvl( nSubTot )
	oPrn:Say(nLin,1400,"Valor Total dos Produtos:"	,oFont10N)
	oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
	oPrn:Say(nLin,2100,_totimp,	oFont10N)
	
	nLin+=70
	_totimp := _alignvl( nTotalItem + 1.5 )
	oPrn:Say(nLin,0060,"Peso Bruto:"	,oFont10N)
	oPrn:Say(nLin,0450,_totimp,	oFont10N)
	_totimp := _alignvl( nTotIPI + nIpifre)
	oPrn:Say(nLin,1400,"Valor Total do IPI:"	,oFont10N)
	oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
	oPrn:Say(nLin,2100,_totimp,	oFont10N)
	
	nLin+=70
	_totimp := _alignvl( SC5->C5_FRETE )
	oPrn:Say(nLin,0060,"Valor do Frete: R$"	,oFont10N)
	oPrn:Say(nLin,0450,_totimp,	oFont10N)
	//_totimp := _alignvl( SC5->C5_ICMRET )
	_totimp := _alignvl( nTSubs )
	oPrn:Say(nLin,1400,"Valor Subs. Tributaria:"	,oFont10N)
	oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
	oPrn:Say(nLin,2100,_totimp,	oFont10N)
	
	nLin+=70
	_redesp := Posicione('SA4',1,xFilial('SA4')+SC5->C5_REDESP,'A4_NOME')
	oPrn:Say(nLin,0060,"Redespacho: "+_redesp	,oFont10N)
	//_totimp := _alignvl( (nSubTot + nTotIPI + SC5->C5_ICMRET) )
	_totimp := _alignvl( (nSubTot + nTotIPI + nTSubs) )
	oPrn:Say(nLin,1400,"Valor Total do Pedido:"	,oFont10N)
	oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
	oPrn:Say(nLin,2100,_totimp,	oFont10N)
	
	if SC5->C5_MOEDA == 1 .and. !empty(SC5->C5_FRETE)
		nLin+=70
		//_totimp := _alignvl( (nSubTot + nTotIPI + SC5->C5_ICMRET + SC5->C5_FRETE) )
		_totimp := _alignvl( (nSubTot + nTotIPI + nTSubs + SC5->C5_FRETE) )
		oPrn:Say(nLin,1400,"Valor Total mais Frete:"	,oFont10N)
		oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
		oPrn:Say(nLin,2100,_totimp,	oFont10N)
		nLin+=70
		nLinQ := nLin
		oPrn:Say(nLin,0060,"Mens.Portal: "	,oFont10N)
	elseif SC5->C5_MOEDA == 2
		nLin+=70
		oPrn:Say(nLin,2100,"Ver Msg Abaixo",	oFont10N)
		nLin+=70
		nLinQ := nLin
		oPrn:Say(nLin,0710,"O Valor acima não inclui o frete, que está apresentado ao lado com valor em R$ (Reais)"	,oFont10N)
	else
		nLin+=140
		nLinQ := nLin
		oPrn:Say(nLin,0060,"Mens.Portal: "	,oFont10N)
	endif
	
	nLinQ+=70
	oPrn:Box(nLinQ,1300,nLinQ+300,2390)
	oPrn:Say(nLinQ+15,1500,"APROVADO CRÉDITO - DCOM",	oFont14N)
	oPrn:Box(nLinQ+90,1300,nLinQ+300,1850)
	oPrn:Say(nLinQ+95,1330,"Data:",	oFont12)
	oPrn:Box(nLinQ+90,1850,nLinQ+300,2390)
	oPrn:Say(nLinQ+95,1880,"Responsável:",	oFont12)
	oPrn:Say(nLinQ+230,1330,"______/______/_____",	oFont14N)
	oPrn:Say(nLinQ+230,1880,"__________________",	oFont14N)
	
	
	oPrn:EndPage()
endif

Return


/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ORCAMENTO ¦ Autor ¦ J.Marcelino Correa   ¦ Data ¦03.06.2005¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Impressao 										          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ LAYOUT RESIDUO EXPEDICAO                                   ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
STATIC FUNCTION impPed05()
Local _x
//Verificar se pedido escolhido possui residuo
nResiduo := 0
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)

While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	If SC6->C6_BLQ <> 'R' .and. (C6_QTDVEN - C6_QTDENT <> 0)
		nResiduo += (SC6->C6_QTDVEN - SC6->C6_QTDENT)
	Endif
	dbSelectArea('SC6')
	DBSKIP()
end


if nResiduo==0
	msginfo ("Este pedido nao possui residuos para imprimir!","Impressao de Pedido","STOP")
	return
endif

/*nResiduo := 0
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
nResiduo += (SC6->C6_QTDVEN - SC6->C6_QTDENT)
dbSelectArea('SC6')
DBSKIP()
end
if empty(nResiduo)
msginfo ("Este pedido nao possui residuos para imprimir!","Impressao de Pedido","STOP")
return
endif
*/

dbSelectArea("SC5")

if mv_par04 == 1	//Se relatorio
	//Inicia uma nova pagina
	oPrn:StartPage()
endif

dbSelectArea("SA1")
dbSetOrder(01)
dbSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)

dbSelectArea("SA4")
dbSetOrder(01)
dbSeek(xFilial("SA4")+SC5->C5_TRANSP)

dbSelectArea("SA3")
dbSetOrder(01)
dbSeek(xFilial("SA3")+SC5->C5_VEND1)

dbSelectArea("SE4")
dbSetOrder(01)
dbSeek(xFilial("SE4")+SC5->C5_CONDPAG)

nlinF := 43
nlinI := 39
nPagT := 1

//calcula total dos itens
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nContT := 1
aProds := {}
While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	
	if empty((SC6->C6_QTDVEN - SC6->C6_QTDENT)).or. alltrim(SC6->C6_BLQ)=="R"
		dbSelectArea('SC6')
		DBSKIP()
		loop
	endif
	
	dbSelectArea('SB1');dbSetorder(1)
	dbSeek(xFilial('SB1')+SC6->C6_PRODUTO)
	
	//aadd(aProds,{ SC6->C6_ITEM, SC6->C6_PRODUTO, substr(SB1->B1_DESC,1,35), SC6->C6_UM, SC6->C6_QTDVEN, SB1->B1_LOCFIS, SB1->B1_PESO, SC6->C6_TES })
	aadd(aProds,{ SC6->C6_ITEM, SC6->C6_PRODUTO, substr(SB1->B1_DESC,1,35), SC6->C6_UM, SC6->C6_QTDVEN-SC6->C6_QTDENT, SB1->B1_LOCFIS, SB1->B1_PESO, SC6->C6_TES })
	
	nContT++
	dbSelectArea('SC6')
	DBSKIP()
ENDDO

//organiza por localizacao fisica
aSort( aProds,,, {|x,y| x[6] < y[6]})

if nContT > nLinF .and. nContT == nLinI
	nMax := nLinF
elseif nContT > nLinF .and. nContT > nLinI
	nMax := nLinI
else
	nMax := nLinF
endif

//Conta as paginas
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nCont := 1
While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	if empty((SC6->C6_QTDVEN - SC6->C6_QTDENT)).or. alltrim(SC6->C6_BLQ)=="R"
		dbSelectArea('SC6')
		DBSKIP()
		loop
	endif
	if nCont > nMax
		nPagT ++
		nCont := 1
	endif
	nCont++
	dbSelectArea('SC6')
	DBSKIP()
ENDDO
If nCont > nMax-10
	nPagT++
EndIf

if mv_par04 == 1	//Se relatorio
	//imprime o cabeçalho
	dbSelectArea("SC6")
	dbSetOrder(01)
	dbSeek(xFilial("SC6")+SC5->C5_NUM,.T.)
	nPag := 1
	u_VDCABPED('5', nPag, nPagT)
endif

nLin    := 845
nItens  := nQuant := nPeso := 0
nCont   := 1
for _x := 1 to len(aProds)
	
	_qtdimp := _alignvl( aProds[_x][5] )
	_pesimp := _alignvl( aProds[_x][7],TamSx3("B1_PESO")[1],TamSx3("B1_PESO")[2] )
	
	dbSelectArea('SB1');dbSetorder(1)
	dbSeek(xFilial('SB1')+aProds[_x][2])
	dbSelectArea("SF4");dbSetOrder(1)
	dbSeek(xFilial("SF4")+aProds[_x][8])
	
	if mv_par04 == 1 .and. nCont > nMax
		oPrn:EndPage()
		//Inicia uma nova pagina
		oPrn:StartPage()
		nPag++
		u_VDCABPED('5', nPag, nPagT)
		nLin    := 845
		nCont   := 1
	endif
	
	if mv_par04 == 1	//Se relatorio
		oPrn:Say(nLin,0100,OemToAnsi(aProds[_x][1]), oFontT10)   //oFont08)
		oPrn:Say(nLin,0200,OemToAnsi(aProds[_x][2]), oFontT10)
		oPrn:Say(nLin,0500,OemToAnsi(aProds[_x][3]), oFontT10)
		oPrn:Say(nLin,1300,OemToAnsi(aProds[_x][4]), oFontT10)
		oPrn:Say(nLin,1365,_qtdimp,	oFontT10)
		oPrn:Say(nLin,1625,OemToAnsi(aProds[_x][6]), oFontT10)
		oPrn:Say(nLin,2120,_pesimp,	oFontT10)
	else
		
		aItem := Array(Len(aCabExcel))
		aItem[01] := CHR(160)+SC5->C5_NUM
		aItem[02] := CHR(160)+SC6->C6_PEDCLI
		aItem[03] := CHR(160)+SA1->A1_COD
		aItem[04] := CHR(160)+SA1->A1_LOJA
		aItem[05] := CHR(160)+SA1->A1_NOME
		aItem[06] := CHR(160)+SA1->A1_CONTATO
		aItem[07] := SC5->C5_ENTREG
		aItem[08] := CHR(160)+SC5->C5_MENPED
		aItem[09] := CHR(160)+SE4->E4_DESCRI
		
		aItem[10] := CHR(160)+aProds[_x][1]
		aItem[11] := CHR(160)+aProds[_x][2]
		aItem[12] := CHR(160)+aProds[_x][3]
		aItem[13] := CHR(160)+aProds[_x][4]
		aItem[14] := aProds[_x][5]
		aItem[15] := CHR(160)+aProds[_x][6]
		aItem[16] := aProds[_x][7]
		aItem[17] := CHR(160)+''
		
		AADD(aIteExcel,aItem)
		aItem := {}
		
	endif
	
	nLin+=039
	oPrn:Line ( nLin, 0050, nLin, 2390 )
	oPrn:Line ( nLin+1, 0050, nLin+1, 2390 )
	
	nLin+=0025
	
	nItens += 1
	nQuant += aProds[_x][5]
	nPeso  += aProds[_x][7]
	nCont++
next

//Quando for imprimir os totais, deve verificar se não extrapolou
if mv_par04 == 1 .and. nCont > nMax-10
	SC6->(DbSkip(-1)) //Volta ao registro anterior
	oPrn:EndPage()
	//Inicia uma nova pagina
	oPrn:StartPage()
	nPag++
	u_VDCABPED('1', nPag, nPagT)
	nLin    :=1030
	SC6->(DbSkip())
endif

if mv_par04 == 1
	_totimp := _alignvl( nItens )
	oPrn:Say(nLin,0060,"TOTAIS:"	,oFont10N)
	oPrn:Say(nLin,0210,_totimp,	oFont10N)
	_totimp := _alignvl( nQuant )
	oPrn:Say(nLin,1365,_totimp, oFont10N)
	_totimp := _alignvl( nPeso )
	oPrn:Say(nLin,2120,_totimp,	oFont10N)
	
	nLin+=110
	
	//nLin+=50
	oPrn:Say(nLin,0060,OemToAnsi("Peso Bruto ------------------------------->"),oFont12)
	nLin+=50
	oPrn:Say(nLin,0060,OemToAnsi("Peso Liquido ----------------------------->"),oFont12)
	nLin+=50
	oPrn:Say(nLin,0060,OemToAnsi("Volumes ----------------------------------->"),oFont12)
	nLin+=50
	oPrn:Say(nLin,0060,OemToAnsi("Separado Por ---------------------------->"),oFont12)
	nLin+=50
	oPrn:Say(nLin,0060,OemToAnsi("Data ---------------------------------------->"),oFont12)
	nLin+=50
	oPrn:Line ( nLin, 0050, nLin, 2390 )
	
	nLin+=25
	oPrn:Say(nLin,0060,OemToAnsi("APÓS ANALISE DO SETOR DE PCP CONCLUIMOS QUE :"),oFont12N)
	oPrn:Box( nLin,1045,nLin+45,1135)
	oPrn:Say(nLin+5,1185,OemToAnsi("SERÁ ENT. NA DATA."),oFont12I)
	oPrn:Box( nLin,1625,nLin+45,1715)
	oPrn:Say(nLin+5,1765,OemToAnsi("NÃO SERÁ ENT. NA DATA"),oFont12I)
	nLin+=50
	oPrn:Line ( nLin, 0050, nLin, 2390 )
	nLin+=25
	oPrn:Say(nLin,0060,OemToAnsi("NÃO SERÁ ENTREGUE DEVIDO AOS SEGUINTES MOTIVOS:"),oFont12N)
	oPrn:Box( nLin,1130,nLin+50,1220)
	oPrn:Say(nLin+5,1270,OemToAnsi("FALTA DE MP."),oFont12)
	oPrn:Box( nLin,1625,nLin+50,1715)
	oPrn:Say(nLin+5,1765,OemToAnsi("FALTA DE FERRAMENTA"),oFont12)
	
	nLin+=70
	oPrn:Box( nLin,0060,nLin+50,0150)
	oPrn:Say(nLin+5,0200,OemToAnsi("RECURSOS TODOS ALOCADOS"),oFont12)
	oPrn:Box( nLin,0900,nLin+50,0990)
	oPrn:Say(nLin+5,1040,OemToAnsi("FALTA DE PI IMPORTADOS"),oFont12)
	oPrn:Box( nLin,1625,nLin+50,1715)
	oPrn:Say(nLin+5,1765,OemToAnsi("OUTROS"),oFont12)
	
	nLin+=090
	oPrn:Box(nLin,0060,nLin+300,2390)
	nLin+=010
	oPrn:Say(nLin,0080,OemToAnsi("OBSERVAÇÕES:"),oFont12N)
	nLin+=190
	nLin+=50
	_idioma := ''
	if SA1->A1_IDIOMA == "1"
		_idioma := "PORTUGUÊS"
	elseif SA1->A1_IDIOMA == "2"
		_idioma := "INGLÊS"
	elseif SA1->A1_IDIOMA == "3"
		_idioma := "ESPANHOL"
	elseif SA1->A1_IDIOMA == "4"
		_idioma := "ITALIANO"
	endif
	
	oPrn:Say(nLin,0080,OemToAnsi("IDIOMA PARA IMPRESSÃO DE ETIQUETAS = "+_idioma),oFont12N)
	
	nLin+=070
	oPrn:Say(nLin,0080,OemToAnsi("Observações do cliente:"),oFont12N)
	nLin+=060
	oPrn:Box(nLin,0060,nLin+90,2390)
	
	oPrn:EndPage()
endif

Return
// #########################################################################
// ## Teste de Para residos Claudia

/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ORCAMENTO ¦ Autor ¦ Thagor Perfoll Meurer¦ Data ¦22.08.2012¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Impressao 										          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso      ¦ LAYOUT RESIDUO CLIENTE                                      ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
STATIC FUNCTION impPed06()

//Verificar se pedido escolhido possui residuo

nResiduo := 0
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)

While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	If SC6->C6_BLQ <> 'R' .and. (C6_QTDVEN - C6_QTDENT <> 0)
		nResiduo += (SC6->C6_QTDVEN - SC6->C6_QTDENT)
	Endif
	dbSelectArea('SC6')
	DBSKIP()
end

if nResiduo==0
	msginfo ("Este pedido nao possui residuos para imprimir!","Impressao de Pedido","STOP")
	return
endif

dbSelectArea("SC5")

//Inicia uma nova pagina
oPrn:StartPage()

dbSelectArea("SA1")
dbSetOrder(01)
dbSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)

dbSelectArea("SA4")
dbSetOrder(01)
dbSeek(xFilial("SA4")+SC5->C5_TRANSP)

dbSelectArea("SA3")
dbSetOrder(01)
dbSeek(xFilial("SA3")+SC5->C5_VEND1)

dbSelectArea("SE4")
dbSetOrder(01)
dbSeek(xFilial("SE4")+SC5->C5_CONDPAG)

nlinF := 43
nlinI := 52
nPagT := 1
nTotImp := 0

//calcula total dos itens
nSubTot := 0
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nContT := 1
While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	if empty((SC6->C6_QTDVEN - SC6->C6_QTDENT)) .or. alltrim(SC6->C6_BLQ)=="R"
		dbSelectArea('SC6')
		DBSKIP()
		loop
	endif
	nSubTot += C6_PRCVEN * (C6_QTDVEN - C6_QTDENT)//SC6->C6_VALOR  //REVISAO 004 - 08.04.2015
	nContT++
	dbSelectArea('SC6')
	DBSKIP()
ENDDO

if nContT > nLinF .and. nContT == nLinI
	nMax := nLinF
elseif nContT > nLinF .and. nContT > nLinI
	nMax := nLinI
else
	nMax := nLinF
endif

//Conta as paginas
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nCont := 1
While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	if empty((SC6->C6_QTDVEN - SC6->C6_QTDENT)) .or. alltrim(SC6->C6_BLQ)=="R"
		dbSelectArea('SC6')
		DBSKIP()
		loop
	endif
	if nCont > nMax
		nPagT ++
		nCont := 1
	endif
	nCont++
	dbSelectArea('SC6')
	DBSKIP()
ENDDO
If nCont > nMax-10
	nPagT++
EndIf

//imprime o cabeçalho
dbSelectArea("SC6")
dbSetOrder(01)
dbSeek(xFilial("SC6")+SC5->C5_NUM,.T.)
nPag := 1
u_VDCABPED('4', nPag, nPagT)


dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nLin    :=1030
nTSubs	:= 0
nIpifre := 	nTotIPI := 	nVlrIPI := 	nICMS := nTotICMS := nTotalGeral := nPesoItem := nTotalItem := nTotalNota := 0
nCont   := 1
nItemI	:= 1
While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	
	if empty((SC6->C6_QTDVEN - SC6->C6_QTDENT)) .or. alltrim(SC6->C6_BLQ)=="R"
		dbSelectArea('SC6')
		DBSKIP()
		loop
	endif
	
	_qtdimp := _alignvl( (SC6->C6_QTDVEN - SC6->C6_QTDENT) )
	//_prcimp := _alignvl( SC6->C6_PRCVEN )
	_prcimp := _alignvl( SC6->C6_PRCVEN, TamSx3("C6_PRCVEN")[1], TamSx3("C6_PRCVEN")[2] )
	_totimp := _alignvl( C6_PRCVEN * (C6_QTDVEN - C6_QTDENT))//_alignvl( SC6->C6_VALOR )
	
	dbSelectArea('SB1');dbSetorder(1)
	dbSeek(xFilial('SB1')+SC6->C6_PRODUTO)
	_pesimp := _alignvl( SB1->B1_PESO,TamSx3("B1_PESO")[1],TamSx3("B1_PESO")[2] )
	dbSelectArea("SF4");dbSetOrder(1)
	dbSeek(xFilial("SF4")+SC6->C6_TES)
	
	if nCont > nMax
		oPrn:EndPage()
		//Inicia uma nova pagina
		oPrn:StartPage()
		nPag++
		u_VDCABPED('4', nPag, nPagT)
		nLin    :=1030
		nCont   := 1
	endif
	
	//nImpost := SC6->C6_VALIMP //Valor do produto com imposto (IPI, ICMRET)
	
	//Caso esteja em branco, deve calcular
	//If Empty(nImpost)
	nImpost := C2IMPOST('SC52')
	//EndIf
	
	oPrn:Say(nLin,0060,OemToAnsi(SC6->C6_ITEM),	   oFontT10)   //oFont08)
	oPrn:Say(nLin,0180,OemToAnsi(SC6->C6_PRODUTO), oFontT10)
	oPrn:Say(nLin,0500,OemToAnsi(SB1->B1_GRTRIB),  oFontT10)
	oPrn:Say(nLin,0570,OemToAnsi(substr(SB1->B1_DESC,1,46)),  oFontT10)
	oPrn:Say(nLin,1535,OemToAnsi(SC6->C6_TES),  oFontT10)
	oPrn:Say(nLin,1615,OemToAnsi(SC6->C6_UM),  oFontT10)
	//oPrn:Say(nLin,1650,_qtdimp,	oFont08)
	//oPrn:Say(nLin,1900,_prcimp,	oFont08)
	oPrn:Say(nLin,1600,_pesimp,	oFontT10)
	oPrn:Say(nLin,1770,_qtdimp,	oFontT10)
	oPrn:Say(nLin,1970,_prcimp,	oFontT10)
	oPrn:Say(nLin,2170,_totimp,	oFontT10)
	
	nLin+=0040
	
	nValIPI := iif(SF4->F4_IPI == 'S', SC6->C6_VALOR * (SB1->B1_IPI / 100), 0)
	nTotIPI += nValIPI
	nTotalItem += ((SC6->C6_QTDVEN - SC6->C6_QTDENT) * SB1->B1_PESO)
	nIpifre += iif(!empty(SC5->C5_FRETE) .and. SF4->F4_IPI == 'S', SC5->C5_FRETE / SC6->C6_VALOR * nSubTot * (SB1->B1_IPI / 100), 0)
	nCont++
	nTotImp += nImpost
	nTSubs += nImpost
	nItemI++
	
	dbSelectArea('SC6')
	DBSKIP()
ENDDO

//Quando for imprimir os totais, deve verificar se não extrapolou
if nCont > nMax-10
	SC6->(DbSkip(-1)) //Volta ao registro anterior
	oPrn:EndPage()
	//Inicia uma nova pagina
	oPrn:StartPage()
	nPag++
	u_VDCABPED('1', nPag, nPagT)
	nLin    :=1030
	SC6->(DbSkip())
endif

nLin+=40
_totimp := _alignvl( nTotalItem )
oPrn:Say(nLin,0060,"Peso Liquido:"	,oFont10N)
oPrn:Say(nLin,0450,_totimp,	oFont10N)
_totimp := _alignvl( nSubTot )
oPrn:Say(nLin,1400,"Valor Total dos Produtos:"	,oFont10N)
oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

nLin+=70
_totimp := _alignvl( nTotalItem + 1.5 )
oPrn:Say(nLin,0060,"Peso Bruto:"	,oFont10N)
oPrn:Say(nLin,0450,_totimp,	oFont10N)
_totimp := _alignvl( nTotIPI + nIpifre)
oPrn:Say(nLin,1400,"Valor Total do IPI:"	,oFont10N)
oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

nLin+=70
_totimp := _alignvl( SC5->C5_FRETE )
oPrn:Say(nLin,0060,"Valor do Frete: R$"	,oFont10N)
oPrn:Say(nLin,0450,_totimp,	oFont10N)
//_totimp := _alignvl( SC5->C5_ICMRET )
_totimp := _alignvl( nTSubs )
oPrn:Say(nLin,1400,"Valor Subs. Tributaria:"	,oFont10N)
oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

nLin+=70
_redesp := Posicione('SA4',1,xFilial('SA4')+SC5->C5_REDESP,'A4_NOME')
oPrn:Say(nLin,0060,"Redespacho: "+_redesp	,oFont10N)
//_totimp := _alignvl( (nSubTot + nTotIPI + SC5->C5_ICMRET) )
_totimp := _alignvl( (nSubTot + nTotIPI + nTSubs) )
oPrn:Say(nLin,1400,"Valor Total do Pedido:"	,oFont10N)
oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

if SC5->C5_MOEDA == 1 .and. !empty(SC5->C5_FRETE)
	nLin+=70
	//_totimp := _alignvl( (nSubTot + nTotIPI + SC5->C5_ICMRET + SC5->C5_FRETE) )
	_totimp := _alignvl( (nSubTot + nTotIPI + nTSubs + SC5->C5_FRETE) )
	oPrn:Say(nLin,1400,"Valor Total mais Frete:"	,oFont10N)
	oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
	oPrn:Say(nLin,2100,_totimp,	oFont10N)
	nLin+=70
	nLinQ := nLin
	oPrn:Say(nLin,0060,"Mens.Portal: "	,oFont10N)
elseif SC5->C5_MOEDA == 2
	nLin+=70
	oPrn:Say(nLin,2100,"Ver Msg Abaixo",	oFont10N)
	nLin+=70
	nLinQ := nLin
	oPrn:Say(nLin,0710,"O Valor acima não inclui o frete, que está apresentado ao lado com valor em R$ (Reais)"	,oFont10N)
else
	nLin+=140
	nLinQ := nLin
	oPrn:Say(nLin,0060,"Mens.Portal: "	,oFont10N)
endif

nLinQ+=70
oPrn:Box(nLinQ,1300,nLinQ+300,2390)
oPrn:Say(nLinQ+15,1500,"Os itens abaixo relacionados foram excluídos do seu pedido e serão cancelados automatica. Se desejar mandter o pedido será necessario confirmar através do fax pelo 0800 560 0500",	oFont14N)
oPrn:Box(nLinQ+90,1300,nLinQ+300,1850)
oPrn:Say(nLinQ+95,1330,"Data:",	oFont15)
oPrn:Box(nLinQ+90,1850,nLinQ+300,2390)
oPrn:Say(nLinQ+95,1880,"Responsável:",	oFont12)
oPrn:Say(nLinQ+230,1330,"______/______/_____",	oFont14N)
oPrn:Say(nLinQ+230,1880,"__________________",	oFont14N)


oPrn:EndPage()

Return


/*/


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-¿±±
±±³Fun‡…o    ³ AjustaSX1    ³Autor ³  J.Marcelino Correa  ³    03.06.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-´±±
±±³Descri‡…o ³ Ajusta perguntas do SX1                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local aArea := GetArea()
Local nTam := TamSx3("C5_NUM")[1]
PutSx1(cPerg,"01","LayOut                         :","","","mv_ch1","C",01  ,0,1,"C","","","","","mv_par01","Normal","","","","Expedicao","","","Exportacao","","","Residuo Normal","","","Residuo Expedicao","","",{""},{""},{""})
PutSx1(cPerg,"02","Pedido de                      :","","","mv_ch2","G",nTam,0,1,"C","","SC5","","","mv_par02","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"03","Pedido ate                     :","","","mv_ch3","G",nTam,0,1,"C","NaoVazio()","SC5","","","mv_par03","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"04","Emitir                         :","","","mv_ch4","C",01  ,0,1,"C","","","","","mv_par04","Relatorio","","","","Excel","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"05","Apenas Liberados PCP?		   ","","","mv_ch5","C",01  ,0,1,"C","","","","","mv_par05","Nao","","","","Sim","","","","","","","","","","","",{""},{""},{""})

RestArea(aArea)
Return


/*
Alinha campos numericos para impressao a direita
*/
Static Function _alignvl( nCpoval, nTamanho, nDecimais )

Default nTamanho := 12
Default nDecimais:= 2

//_Cpoimp := alltrim(transf(nCpoval, "@E 9,999,999.99"))
_Cpoimp := AllTrim(Str(nCpoval, nTamanho, nDecimais))
_ntam := 12 - len(_Cpoimp)
if nCpoval > 1000
	_Cpoimp := repli(chr(32),(_ntam*2))+_Cpoimp
else
	_Cpoimp := repli(chr(32),(_ntam*2)-1)+_Cpoimp
endif

return( _Cpoimp )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³C2VD001   ºAutor  ³Microsiga           º Data ³  08/01/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime cabeçalho                                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VDCABPED( _layout, _pagatual, _pagtotal,cCompl,cParte, cSequen)

Default cSequen:=""
Default cCompl:=""
Default cParte:=""

Local cImgVedamo:="\images\logo.png"
Local cImgSporte:="\images\sportechHorizontal.bmp"
Local cBitMap:=""

If(FWCodEmp()=='01')
	cBitMap:=cImgVedamo
	oPrn:SayBitmap(00075,0100,cBitMap,1000,200)
ElseIf(FWCodEmp()=='02')
	cBitMap:=cImgSporte
	oPrn:SayBitmap(0075,008,cBitMap,1200,200)
EndIf

if _layout == '1'
	//box do cabecalho
	oPrn:Box(0055,0050,0340,2390)
	
	//oPrn:StartPage()
	//cBitMap := "\images\vedamotors.bmp"
	//oPrn:SayBitmap(0075,0140,cBitMap,1802,131)			// Imprime logo da Empresa: comprimento X altura
	
	oPrn:Say(0270,0100, "Pedido de Venda:",oFont16N)
	oPrn:Say(0272,0620,OemToAnsi(SC5->C5_NUM),oFont14)
	oPrn:Say(0290,0850,"Pedido do Cliente:",oFont12N)
	oPrn:Say(0290,1200,SC6->C6_PEDCLI,oFont12)
	oPrn:Say(0290,1500,"Data:",oFont12N)
	//oPrn:Say(0290,1630,Dtoc(SC5->C5_EMISSAO),oFont12)
	oPrn:Say(0290,1630,Dtoc(dDataBase),oFont12)
	oPrn:Say(0290,1895,"Pag.:",oFont12N)
	oPrn:Say(0290,2015,str(_pagatual,3),oFont12)
	oPrn:Say(0290,2095,"de",oFont12N)
	oPrn:Say(0290,2195,str(_pagtotal,3),oFont12)
	
	//box dos dados do cliente
	oPrn:Box(0390,0050,0880,2390)
	oPrn:Say(0410,0100,"Cliente:",oFont12N)
	oPrn:Say(0410,0295,OemToAnsi(SA1->A1_COD),oFont12)
	oPrn:Say(0410,0495,OemToAnsi(SA1->A1_NOME),oFont12)
	oPrn:Say(0410,1650,"Contato:",oFont12N)
	oPrn:Say(0410,1895,OemToAnsi(SA1->A1_CONTATO),oFont12)
	oPrn:Say(0460,0100,"Endereco:",oFont12N)
	oPrn:Say(0460,0295,OemToAnsi(SA1->A1_END),oFont12)
	oPrn:Say(0460,1650,"Transportadora:",oFont12N)
	oPrn:Say(0460,1930,OemToAnsi(SA4->A4_NREDUZ),oFont12)
	oPrn:Say(0510,0100,"Município:",oFont12N)
	oPrn:Say(0510,0295,OemToAnsi(SA1->A1_MUN),oFont12)
	oPrn:Say(0510,0950,"Estado:",oFont12N)
	oPrn:Say(0510,1100,OemToAnsi(SA1->A1_EST),oFont12)
	oPrn:Say(0510,1650,"Entrega em:",oFont12N)
	oPrn:Say(0510,1895,dtoc(SC5->C5_ENTREG),oFont12)
	oPrn:Say(0560,0100,"CEP:",oFont12N)
	oPrn:Say(0560,0295,OemToAnsi(SA1->A1_CEP),oFont12)
	oPrn:Say(0560,0950,"Bairro:",oFont12N)
	oPrn:Say(0560,1100,OemToAnsi(SA1->A1_BAIRRO),oFont12)
	oPrn:Say(0560,1650,"Marcações:",oFont12N)
	oPrn:Say(0560,1895,OemToAnsi(substr(SC5->C5_MENPED,1,23)),oFont12)
	oPrn:Say(0610,0100,"Telefone:"	,oFont12N)
	oPrn:Say(0610,0295,OemToAnsi(SA1->A1_DDD),oFont12)
	oPrn:Say(0610,0395,OemToAnsi(SA1->A1_TEL),oFont12)
	oPrn:Say(0610,0950,"Fax:",oFont12N)
	if !empty(SA1->A1_FAX)
		oPrn:Say(0610,1100,OemToAnsi(SA1->A1_DDD),oFont12)
		oPrn:Say(0610,1200,OemToAnsi(SA1->A1_FAX),oFont12)
	endif
	oPrn:Say(0610,1895,OemToAnsi(substr(SC5->C5_MENPED,24,23)),oFont12)
	oPrn:Say(0660,0100,"E-Mail:"	,oFont12N)
	oPrn:Say(0660,0295,OemToAnsi(SA1->A1_EMAIL),oFont12)
	oPrn:Say(0660,1650,"CNPJ/CPF:",oFont12N)
	oPrn:Say(0660,1895,Alltrim(SA1->A1_CGC),oFont12)
	oPrn:Say(0710,0100,"Desconto:"	,oFont12N)
//	oPrn:Say(0710,0310,transform(SC5->C5_DESC1,'@E 99.99'),oFont12)
//	oPrn:Say(0710,0510,transform(SC5->C5_DESC2,'@E 99.99'),oFont12)
//	oPrn:Say(0710,0710,transform(SC5->C5_DESC3,'@E 99.99'),oFont12)
//	oPrn:Say(0710,0910,transform(SC5->C5_DESC4,'@E 99.99'),oFont12)
//	oPrn:Say(0710,1110,transform(SC5->C5_DESCAV,'@E 99.99'),oFont12)
	oPrn:Say(0710,1650,"INSCR.EST.:",oFont12N)
	oPrn:Say(0710,1895,Alltrim(SA1->A1_INSCR),oFont12)
	oPrn:Say(0760,1650,"Prazo de Pagto:",oFont12N)
	oPrn:Say(0760,1965,OemToAnsi(SE4->E4_DESCRI),oFont12)
	
	oPrn:Say(0810,0100,"Representante:"	,oFont12N)
	oPrn:Say(0810,0380,OemToAnsi(SA3->A3_COD),oFont12)
	oPrn:Say(0810,0545,OemToAnsi(SA3->A3_NREDUZ),oFont12)
	//oPrn:Say(0810,0980,transform(SC5->C5_COMIS1,'@E 99.99%'),oFont12)
	oPrn:Say(0810,1210,"Região:",oFont12N)
	oPrn:Say(0810,1350,OemToAnsi(SA1->A1_REGIAO),oFont12)
	oPrn:Say(0810,1650,"Fone:",oFont12N)
	oPrn:Say(0810,1895,OemToAnsi(SA3->A3_TEL),oFont12)
	
	//box dos produtos
	//oPrn:Box(1050,0050,1150,2500)

	oPrn:Box(0930,0050,1000,2390)
	oPrn:Say(0940,0060,"Seq"		,oFont12N)
	oPrn:Say(0940,0150,"Codigo"		,oFont12N)
	oPrn:Say(0940,0400,"GT"		,oFont12N)
	oPrn:Say(0940,0470,"Descricao"		,oFont12N)
	oPrn:Say(0940,1430,"TES"	,oFont12N)
	oPrn:Say(0940,1530,"UN"		,oFont12N)
	oPrn:Say(0940,1640,"Quant."	,oFont12N)
	oPrn:Say(0940,1820,"Prc Uni."	,oFont12N)
	oPrn:Say(0940,1990,"Prc Total"	,oFont12N)
	oPrn:Say(0940,2190,"Prc Impost"	,oFont12N)
elseif _layout == '2'
	//oPrn:StartPage()
	//cBitMap := "\images\vedamotors.bmp"
	//oPrn:SayBitmap(0075,0140,cBitMap,1802,131)			// Imprime logo da Empresa: comprimento X altura
    If !Empty(cMenParcial)
		oPrn:Say(0100,1965,(cMenParcial),oFont12N)
	Endif
	oPrn:Say(0195,1965,"Pag.:",oFont08N)
	oPrn:Say(0195,2085,str(_pagatual,3),oFont08)
	oPrn:Say(0195,2165,"de",oFont08N)
	oPrn:Say(0195,2245,str(_pagtotal,3),oFont08)
	
	oPrn:Say(0270,0100, "Pedido de Venda:",oFont16N)
	oPrn:Say(0272,0620,OemToAnsi(SC5->C5_NUM)+" "+cCompl+" "+cParte,oFont16N)
///	oPrn:Say(0290,1965,"Impressao:",oFont12N)
	oPrn:Say(0290,1650,"Impressao:",oFont12N)
	oPrn:Say(0290,1965,Dtoc(date()),oFont12)
	oPrn:Say(0290,2165,Subs(Time(),1,5),oFont12)
	
	//box dos dados do cliente
	oPrn:Say(0340,0100,"Cliente:",oFont12N)
	oPrn:Say(0340,0295,OemToAnsi(SA1->A1_COD),oFont12)
	oPrn:Say(0340,0495,OemToAnsi(SA1->A1_NOME),oFont12)
	oPrn:Say(0340,1650,"Ped. do Cliente:",oFont12N)
	oPrn:Say(0340,1930,OemToAnsi(SC6->C6_PEDCLI),oFont12)
	
	oPrn:Say(0390,0100,"Endereco:",oFont12N)
	oPrn:Say(0390,0295,OemToAnsi(SA1->A1_END),oFont12)
	oPrn:Say(0390,1650,"Contato:",oFont12N)
	oPrn:Say(0390,1895,OemToAnsi(SA1->A1_CONTATO),oFont12)
	
	oPrn:Say(0440,0100,"CEP:",oFont12N)
	oPrn:Say(0440,0295,OemToAnsi(SA1->A1_CEP),oFont12)
	oPrn:Say(0440,0950,"Bairro:",oFont12N)
	oPrn:Say(0440,1100,OemToAnsi(SA1->A1_BAIRRO),oFont12)
	oPrn:Say(0440,1650,"Transportadora:",oFont12N)
	oPrn:Say(0440,1930,OemToAnsi(SA4->A4_NREDUZ),oFont12)
	
	oPrn:Say(0490,0100,"Fone/Fax:"	,oFont12N)
	oPrn:Say(0490,0295,OemToAnsi(SA1->A1_DDD),oFont12)
	oPrn:Say(0490,0395,OemToAnsi(SA1->A1_TEL),oFont12)
	oPrn:Say(0490,0950,"Estado:",oFont12N)
	oPrn:Say(0490,1100,OemToAnsi(SA1->A1_EST),oFont12)

	oPrn:Say(0540,0950,"Invoice:",oFont14N)
	//oPrn:Say(0540,1100,OemToAnsi(SC5->C5_INVOICE),oFont14N)
	oPrn:Say(0540,1150,OemToAnsi(SC5->C5_INVOICE),oFont14N)

	oPrn:Say(0490,1650,"Cond. Pagto:",oFont12N)
	oPrn:Say(0490,1965,OemToAnsi(SE4-> E4_DESCRI),oFont12)
	
	oPrn:Say(0540,0100,"Cidade/Pais:",oFont12N)
	oPrn:Say(0540,0325,OemToAnsi(SA1->A1_MUN),oFont12)
	oPrn:Say(0540,1650,"Entrega em:",oFont12N)
	oPrn:Say(0540,1895,dtoc(SC5->C5_ENTREG),oFont12)

/*
oPrn:FillRect( {0172, 0570, 0220, 1000}, oBrush1 )
oPrn:Say( 0172, 0570,"Qtd Pad.:",oFont16,100, CLR_WHITE ) //impressao Qtd Pad
oPrn:Say( 0172, 0750,TRANSF(nQe,"@E 999,999.99"),oFont16,100, CLR_WHITE ) //impressao B1_QE
*/

	If !Empty(SC5->C5_MENPED)	
		oBrush1 := TBrush():New( , CLR_BLACK )

		if (SA1->A1_ESPECIA == "S" .or. (!empty(allTrim(SA1->A1_EMBESPE))))
		   oPrn:FillRect( {0590, 0100, 0740, 1640}, oBrush1 )
           oPrn:say(0690, 0100, OemToAnsi("** CLIENTE ESPECIAL **"),oFont12,,CLR_WHITE)
		else
		   oPrn:FillRect( {0590, 0100, 0700, 1640}, oBrush1 )
		endIf
		
		oPrn:Say(0590,0100,"Observações:",oFont12N,,CLR_WHITE)
		oPrn:Say(0590,0500,OemToAnsi(SUBSTR(SC5->C5_MENPED,1,60)),oFont12,,CLR_WHITE)
		oPrn:Say(0640,0100,OemToAnsi(SUBSTR(SC5->C5_MENPED,61,100)),oFont12,,CLR_WHITE)
	Else
		oPrn:Say(0590,0100,"Observações:",oFont12N)
	
	Endif
 
	/*/
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±³Fun‡…o    ³MSBAR       ³ Autor ³ ALEX SANDRO VALARIO ³ Data ³  06/99   ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³ Imprime codigo de barras                                   ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Parametros³ 01 cTypeBar String com o tipo do codigo de barras          ³±±
	±±³          ³ 				"EAN13","EAN8","UPCA" ,"SUP5"   ,"CODE128"    ³±±
	±±³          ³ 				"INT25","MAT25,"IND25","CODABAR","CODE3_9"    ³±±
	±±³          ³ 02 nRow		Numero da Linha em centimentros               ³±±
	±±³          ³ 03 nCol		Numero da coluna em centimentros	      	    ³±±
	±±³          ³ 04 cCode		String com o conteudo do codigo               ³±±
	±±³          ³ 05 oPr		Obejcto Printer                               ³±±
	±±³          ³ 06 lcheck	Se calcula o digito de controle               ³±±
	±±³          ³ 07 Cor 		Numero  da Cor, utilize a "common.ch"         ³±±
	±±³          ³ 08 lHort		Se imprime na Horizontal                      ³±±
	±±³          ³ 09 nWidth	Numero do Tamanho da barra em centimetros     ³±±
	±±³          ³ 10 nHeigth	Numero da Altura da barra em milimetros       ³±±
	±±³          ³ 11 lBanner	Se imprime o linha em baixo do codigo         ³±±
	±±³          ³ 12 cFont		String com o tipo de fonte                    ³±±
	±±³          ³ 13 cMode		String com o modo do codigo de barras CODE128 ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³ Uso      ³ ImpressÆo de etiquetas c¢digo de Barras para HP e Laser    ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	*/
	nPosBar	:= 5.0
	//MSBAR("CODE3_9" ,nPosBar , 14 ,SC5->C5_NUM,oPrn,.F.,NIL,.T.,0.0295,0.8,.F.,"Arial",NIL,.F.)
	//MSBAR("CODE3_9" ,nPosBar , 14 ,SC5->C5_NUM+cSequen,oPrn,.F.,NIL,.T.,0.03,0.8,.T.,"Arial",NIL,.F.)
	MSBAR("CODE128" ,nPosBar , 14.9 ,SC5->C5_NUM+cSequen,oPrn,.F.,NIL,.T.,0.05,1,.T.,"Arial",NIL,.F.)
	
	
	//box dos produtos
	oPrn:Box(0760,0050,0830,2390)
	oPrn:Say(0775,0100,"Seq"		,oFont12N)
	oPrn:Say(0775,0200,"Codigo"		,oFont12N)
	oPrn:Say(0775,0500,"Descricao"		,oFont12N)
	oPrn:Say(0775,1300,"UN"		,oFont12N)
	oPrn:Say(0775,1400,"Quantidade"	,oFont12N)
	oPrn:Say(0775,1625,"Loc.Fis."	,oFont12N)
	oPrn:Say(0775,1920,"Anotacoes"	,oFont12N)
	oPrn:Say(0775,2250,"Peso"	,oFont12N)
elseif _layout == '3'
	//box do cabecalho
	oPrn:Box(0055,0050,0340,2390)
	
	//oPrn:StartPage()
	//cBitMap := "\images\vedamotors.bmp"
	//oPrn:SayBitmap(0075,0140,cBitMap,1802,131)			// Imprime logo da Empresa: comprimento X altura
	
	oPrn:Say(0270,0100, "Pedido de Venda:",oFont16N)
	oPrn:Say(0272,0620,OemToAnsi(SC5->C5_NUM),oFont14)
	oPrn:Say(0290,0850,"Pedido do Cliente:",oFont12N)
	oPrn:Say(0290,1200,SC6->C6_PEDCLI,oFont12)
	oPrn:Say(0290,1500,"Data:",oFont12N)
	//oPrn:Say(0290,1630,Dtoc(SC5->C5_EMISSAO),oFont12)
	oPrn:Say(0290,1630,Dtoc(dDataBase),oFont12)
	oPrn:Say(0290,1895,"Pag.:",oFont12N)
	oPrn:Say(0290,2015,str(_pagatual,3),oFont12)
	oPrn:Say(0290,2095,"de",oFont12N)
	oPrn:Say(0290,2195,str(_pagtotal,3),oFont12)
	
	//box dos dados do cliente
	oPrn:Box(0390,0050,0880,2390)
	oPrn:Say(0410,0100,"Cliente:",oFont12N)
	oPrn:Say(0410,0295,OemToAnsi(SA1->A1_COD),oFont12)
	oPrn:Say(0410,0495,OemToAnsi(SA1->A1_NOME),oFont12)
	oPrn:Say(0410,1650,"Contato:",oFont12N)
	oPrn:Say(0410,1895,OemToAnsi(SA1->A1_CONTATO),oFont12)
	oPrn:Say(0460,0100,"Endereco:",oFont12N)
	oPrn:Say(0460,0295,OemToAnsi(SA1->A1_END),oFont12)
	oPrn:Say(0460,1650,"Transportadora:",oFont12N)
	oPrn:Say(0460,1930,OemToAnsi(SA4->A4_NREDUZ),oFont12)
	oPrn:Say(0510,0100,"Município:",oFont12N)
	oPrn:Say(0510,0295,OemToAnsi(SA1->A1_MUN),oFont12)
	oPrn:Say(0510,0950,"Estado:",oFont12N)
	oPrn:Say(0510,1100,OemToAnsi(SA1->A1_EST),oFont12)
	oPrn:Say(0510,1650,"Entrega em:",oFont12N)
	oPrn:Say(0510,1895,dtoc(SC5->C5_ENTREG),oFont12)
	oPrn:Say(0560,0100,"CEP:",oFont12N)
	oPrn:Say(0560,0295,OemToAnsi(SA1->A1_CEP),oFont12)
	oPrn:Say(0560,0950,"Bairro:",oFont12N)
	oPrn:Say(0560,1100,OemToAnsi(SA1->A1_BAIRRO),oFont12)
	oPrn:Say(0560,1650,"Marcações:",oFont12N)
	oPrn:Say(0560,1895,OemToAnsi(substr(SC5->C5_MENPED,1,23)),oFont12)
	oPrn:Say(0610,0100,"Telefone:"	,oFont12N)
	oPrn:Say(0610,0295,OemToAnsi(SA1->A1_DDD),oFont12)
	oPrn:Say(0610,0395,OemToAnsi(SA1->A1_TEL),oFont12)
	oPrn:Say(0610,0950,"Fax:",oFont12N)
	if !empty(SA1->A1_FAX)
		oPrn:Say(0610,1100,OemToAnsi(SA1->A1_DDD),oFont12)
		oPrn:Say(0610,1200,OemToAnsi(SA1->A1_FAX),oFont12)
	endif
	oPrn:Say(0610,1895,OemToAnsi(substr(SC5->C5_MENPED,24,23)),oFont12)
	oPrn:Say(0660,0100,"E-Mail:"	,oFont12N)
	oPrn:Say(0660,0295,OemToAnsi(SA1->A1_EMAIL),oFont12)
	//oPrn:Say(0710,0100,"Desconto:"	,oFont12N)
	//oPrn:Say(0710,0310,transform(SC5->C5_DESC1,'@E 99.99'),oFont12)
	//oPrn:Say(0710,0510,transform(SC5->C5_DESC2,'@E 99.99'),oFont12)
	//oPrn:Say(0710,0710,transform(SC5->C5_DESC3,'@E 99.99'),oFont12)
	//oPrn:Say(0710,0910,transform(SC5->C5_DESC4,'@E 99.99'),oFont12)
	oPrn:Say(0760,1650,"Prazo de Pagto:",oFont12N)
	oPrn:Say(0760,1965,OemToAnsi(SE4->E4_DESCRI),oFont12)
	
	oPrn:Say(0810,0100,"Representante:"	,oFont12N)
	oPrn:Say(0810,0380,OemToAnsi(SA3->A3_COD),oFont12)
	oPrn:Say(0810,0545,OemToAnsi(SA3->A3_NREDUZ),oFont12)
	oPrn:Say(0810,1650,"Fone:",oFont12N)
	oPrn:Say(0810,1895,OemToAnsi(SA3->A3_TEL),oFont12)
	
	//box dos produtos
	//oPrn:Box(1050,0050,1150,2500)
	oPrn:Box(0930,0050,1000,2390)
	oPrn:Say(0940,0060,"Seq"		,oFont12N)
	oPrn:Say(0940,0180,"Codigo"		,oFont12N)
	//oPrn:Say(0940,0500,"GT"		,oFont12N)
	oPrn:Say(0940,0420,"Descricao"		,oFont12N)
	oPrn:Say(0940,1200,"Peso"	,oFont12N)
	oPrn:Say(0940,1350,"UN"		,oFont12N)
	oPrn:Say(0940,1460,"Quant."	,oFont12N)
	oPrn:Say(0940,1670,"Un. U$"	,oFont12N)
	oPrn:Say(0940,1940,"Total U$"	,oFont12N)
	oPrn:Say(0940,2140,"Total Imposto"	,oFont12N)
elseif _layout == '4'
	//box do cabecalho
	oPrn:Box(0055,0050,0340,2390)
	
	//oPrn:StartPage()
	//cBitMap := "\images\vedamotors.bmp"
	//oPrn:SayBitmap(0075,0140,cBitMap,1802,131)			// Imprime logo da Empresa: comprimento X altura
	
	oPrn:Say(0270,0060, "Residuo do Pedido de Venda:",oFont14N)
	oPrn:Say(0272,0770,OemToAnsi(SC5->C5_NUM),oFont14)
	oPrn:Say(0290,0940,"Pedido do Cliente:",oFont12N)
	//oPrn:Say(0290,1260,SC6->C6_PEDCLI,oFont12)
	oPrn:Say(0290,1260,'TMK015392',oFont12)
	oPrn:Say(0290,1520,"Data:",oFont12N)
	//oPrn:Say(0290,1650,Dtoc(SC5->C5_EMISSAO),oFont12)
	oPrn:Say(0290,1650,Dtoc(dDataBase),oFont12)
	oPrn:Say(0290,1895,"Pag.:",oFont12N)
	oPrn:Say(0290,2015,str(_pagatual,3),oFont12)
	oPrn:Say(0290,2095,"de",oFont12N)
	oPrn:Say(0290,2195,str(_pagtotal,3),oFont12)
	
	//box dos dados do cliente
	oPrn:Box(0390,0050,0880,2390)
	oPrn:Say(0410,0100,"Cliente:",oFont12N)
	oPrn:Say(0410,0295,OemToAnsi(SA1->A1_COD),oFont12)
	oPrn:Say(0410,0495,OemToAnsi(SA1->A1_NOME),oFont12)
	oPrn:Say(0410,1650,"Contato:",oFont12N)
	oPrn:Say(0410,1895,OemToAnsi(SA1->A1_CONTATO),oFont12)
	oPrn:Say(0460,0100,"Endereco:",oFont12N)
	oPrn:Say(0460,0295,OemToAnsi(SA1->A1_END),oFont12)
	oPrn:Say(0460,1650,"Transportadora:",oFont12N)
	oPrn:Say(0460,1930,OemToAnsi(SA4->A4_NREDUZ),oFont12)
	oPrn:Say(0510,0100,"Município:",oFont12N)
	oPrn:Say(0510,0295,OemToAnsi(SA1->A1_MUN),oFont12)
	oPrn:Say(0510,0950,"Estado:",oFont12N)
	oPrn:Say(0510,1100,OemToAnsi(SA1->A1_EST),oFont12)
	oPrn:Say(0510,1650,"Entrega em:",oFont12N)
	oPrn:Say(0510,1895,dtoc(SC5->C5_ENTREG),oFont12)
	oPrn:Say(0560,0100,"CEP:",oFont12N)
	oPrn:Say(0560,0295,OemToAnsi(SA1->A1_CEP),oFont12)
	oPrn:Say(0560,0950,"Bairro:",oFont12N)
	oPrn:Say(0560,1100,OemToAnsi(SA1->A1_BAIRRO),oFont12)
	oPrn:Say(0560,1650,"Marcações:",oFont12N)
	oPrn:Say(0560,1895,OemToAnsi(substr(SC5->C5_MENPED,1,23)),oFont12)
	oPrn:Say(0610,0100,"Telefone:"	,oFont12N)
	oPrn:Say(0610,0295,OemToAnsi(SA1->A1_DDD),oFont12)
	oPrn:Say(0610,0395,OemToAnsi(SA1->A1_TEL),oFont12)
	oPrn:Say(0610,0950,"Fax:",oFont12N)
	if !empty(SA1->A1_FAX)
		oPrn:Say(0610,1100,OemToAnsi(SA1->A1_DDD),oFont12)
		oPrn:Say(0610,1200,OemToAnsi(SA1->A1_FAX),oFont12)
	endif
	oPrn:Say(0610,1895,OemToAnsi(substr(SC5->C5_MENPED,24,23)),oFont12)
	oPrn:Say(0660,0100,"E-Mail:"	,oFont12N)
	oPrn:Say(0660,0295,OemToAnsi(SA1->A1_EMAIL),oFont12)
	oPrn:Say(0660,1650,"CNPJ/CPF:",oFont12N)
	oPrn:Say(0660,1895,Alltrim(SA1->A1_CGC),oFont12)
	oPrn:Say(0710,0100,"Desconto:"	,oFont12N)
	oPrn:Say(0710,0310,transform(SC5->C5_DESC1,'@E 99.99'),oFont12)
	oPrn:Say(0710,0510,transform(SC5->C5_DESC2,'@E 99.99'),oFont12)
	oPrn:Say(0710,0710,transform(SC5->C5_DESC3,'@E 99.99'),oFont12)
	oPrn:Say(0710,0910,transform(SC5->C5_DESC4,'@E 99.99'),oFont12)
	oPrn:Say(0710,1110,transform(SC5->C5_DESCAV,'@E 99.99'),oFont12)
	oPrn:Say(0710,1650,"INSCR.EST.:",oFont12N)
	oPrn:Say(0710,1895,Alltrim(SA1->A1_INSCR),oFont12)
	oPrn:Say(0760,1650,"Prazo de Pagto:",oFont12N)
	oPrn:Say(0760,1965,OemToAnsi(SE4->E4_DESCRI),oFont12)
	
	oPrn:Say(0810,0100,"Representante:"	,oFont12N)
	oPrn:Say(0810,0380,OemToAnsi(SA3->A3_COD),oFont12)
	oPrn:Say(0810,0545,OemToAnsi(SA3->A3_NREDUZ),oFont12)
	//oPrn:Say(0810,0980,transform(SC5->C5_COMIS1,'@E 99.99%'),oFont12)
	oPrn:Say(0810,1210,"Região:",oFont12N)
	oPrn:Say(0810,1350,OemToAnsi(SA1->A1_REGIAO),oFont12)
	oPrn:Say(0810,1650,"Fone:",oFont12N)
	oPrn:Say(0810,1895,OemToAnsi(SA3->A3_TEL),oFont12)
	
	//box dos produtos
	//oPrn:Box(1050,0050,1150,2500)
	oPrn:Box(0930,0050,1000,2390)
	oPrn:Say(0940,0060,"Seq"		,oFont12N)
	oPrn:Say(0940,0180,"Codigo"		,oFont12N)
	oPrn:Say(0940,0500,"GT"		,oFont12N)
	oPrn:Say(0940,0570,"Descricao"		,oFont12N)
	oPrn:Say(0940,1515,"TES"	,oFont12N)
	oPrn:Say(0940,1615,"UN"		,oFont12N)
	oPrn:Say(0940,1710,"Peso"		,oFont12N)
	oPrn:Say(0940,1845,"Quant."	,oFont12N)
	oPrn:Say(0940,2005,"Prc Uni."	,oFont12N)
	oPrn:Say(0940,2205,"Prc Total"	,oFont12N)
elseif _layout == '5'
	//oPrn:StartPage()
	//cBitMap := "\images\vedamotors.bmp"
	//oPrn:SayBitmap(0075,0140,cBitMap,1802,131)			// Imprime logo da Empresa: comprimento X altura
	
	oPrn:Say(0195,1965,"Pag.:",oFont08N)
	oPrn:Say(0195,2085,str(_pagatual,3),oFont08)
	oPrn:Say(0195,2165,"de",oFont08N)
	oPrn:Say(0195,2245,str(_pagtotal,3),oFont08)
	
	oPrn:Say(0270,0100, "Residuo do Pedido de Venda:",oFont16N)
	oPrn:Say(0272,0930,OemToAnsi(SC5->C5_NUM),oFont14)
	oPrn:Say(0290,1650,"Impressao:",oFont12N)
	oPrn:Say(0290,1850,Dtoc(dDataBase),oFont12)
	
	//box dos dados do cliente
	oPrn:Say(0340,0100,"Cliente:",oFont12N)
	oPrn:Say(0340,0295,OemToAnsi(SA1->A1_COD),oFont12)
	oPrn:Say(0340,0495,OemToAnsi(SA1->A1_NOME),oFont12)
	oPrn:Say(0340,1650,"Pedido do Cliente:",oFont12N)
	oPrn:Say(0340,1900,OemToAnsi(SC6->C6_PEDCLI),oFont12)
	
	oPrn:Say(0390,0100,"Endereco:",oFont12N)
	oPrn:Say(0390,0295,OemToAnsi(SA1->A1_END),oFont12)
	oPrn:Say(0390,1650,"Contato:",oFont12N)
	oPrn:Say(0390,1895,OemToAnsi(SA1->A1_CONTATO),oFont12)
	
	oPrn:Say(0440,0100,"CEP:",oFont12N)
	oPrn:Say(0440,0295,OemToAnsi(SA1->A1_CEP),oFont12)
	oPrn:Say(0440,0950,"Bairro:",oFont12N)
	oPrn:Say(0440,1100,OemToAnsi(SA1->A1_BAIRRO),oFont12)
	oPrn:Say(0440,1650,"Transportadora:",oFont12N)
	oPrn:Say(0440,1930,OemToAnsi(SA4->A4_NREDUZ),oFont12)
	
	oPrn:Say(0490,0100,"Fone/Fax:"	,oFont12N)
	oPrn:Say(0490,0295,OemToAnsi(SA1->A1_DDD),oFont12)
	oPrn:Say(0490,0395,OemToAnsi(SA1->A1_TEL),oFont12)
	oPrn:Say(0490,0950,"Estado:",oFont12N)
	oPrn:Say(0490,1100,OemToAnsi(SA1->A1_EST),oFont12)
	
	oPrn:Say(0540,1650,"Entrega em:",oFont12N)
	oPrn:Say(0540,1895,dtoc(SC5->C5_ENTREG),oFont12)
	
	oPrn:Say(0590,0100,"Observações/Marcações:",oFont12N)
	oPrn:Say(0590,0540,OemToAnsi(SUBSTR(SC5->C5_MENPED,1,34)),oFont12)
	oPrn:Say(0640,0540,OemToAnsi(SUBSTR(SC5->C5_MENPED,35,34)),oFont12)
	
	
	//box dos produtos
	oPrn:Box(0760,0050,0830,2390)
	oPrn:Say(0775,0100,"Seq"		,oFont12N)
	oPrn:Say(0775,0200,"Codigo"		,oFont12N)
	oPrn:Say(0775,0500,"Descricao"		,oFont12N)
	oPrn:Say(0775,1300,"UN"		,oFont12N)
	oPrn:Say(0775,1400,"Quantidade"	,oFont12N)
	oPrn:Say(0775,1625,"Loc.Fis."	,oFont12N)
	oPrn:Say(0775,1920,"Anotacoes"	,oFont12N)
	oPrn:Say(0775,2250,"Peso"	,oFont12N)
elseif _layout == '6'
	//box do cabecalho
	oPrn:Box(0055,0050,0340,2390)
	
	//oPrn:StartPage()
	//cBitMap := "\images\vedamotors.bmp"
	//oPrn:SayBitmap(0075,0140,cBitMap,1802,131)			// Imprime logo da Empresa: comprimento X altura
	
	oPrn:Say(0270,0100, "Orçamento de Venda:",oFont16N)
	oPrn:Say(0272,0705,OemToAnsi(SCJ->CJ_NUM),oFont14)
	oPrn:Say(0290,0850,"Data:",oFont12N)
	oPrn:Say(0290,1200,Dtoc(dDatabase),oFont12)
	oPrn:Say(0290,1500,"Validade:",oFont12N)
	//oPrn:Say(0290,1630,Dtoc(SC5->C5_EMISSAO),oFont12)
	oPrn:Say(0290,1630,Dtoc(SCJ->CJ_VALIDA),oFont12)
	oPrn:Say(0290,1895,"Pag.:",oFont12N)
	oPrn:Say(0290,2015,str(_pagatual,3),oFont12)
	oPrn:Say(0290,2095,"de",oFont12N)
	oPrn:Say(0290,2195,str(_pagtotal,3),oFont12)
	
	//box dos dados do cliente
	oPrn:Box(0390,0050,0880,2390)
	oPrn:Say(0410,0100,"Cliente:",oFont12N)
	oPrn:Say(0410,0295,OemToAnsi(SA1->A1_COD),oFont12)
	oPrn:Say(0410,0495,OemToAnsi(SA1->A1_NOME),oFont12)
	oPrn:Say(0410,1650,"Contato:",oFont12N)
	oPrn:Say(0410,1895,OemToAnsi(SA1->A1_CONTATO),oFont12)
	oPrn:Say(0460,0100,"Endereco:",oFont12N)
	oPrn:Say(0460,0295,OemToAnsi(SA1->A1_END),oFont12)
	oPrn:Say(0460,1650,"Transportadora:",oFont12N)
	oPrn:Say(0460,1930,OemToAnsi(SA4->A4_NREDUZ),oFont12)
	oPrn:Say(0510,0100,"Município:",oFont12N)
	oPrn:Say(0510,0295,OemToAnsi(SA1->A1_MUN),oFont12)
	oPrn:Say(0510,0950,"Estado:",oFont12N)
	oPrn:Say(0510,1100,OemToAnsi(SA1->A1_EST),oFont12)
	oPrn:Say(0510,1650,"Entrega em:",oFont12N)
	oPrn:Say(0510,1895,dtoc(SCK->CK_ENTREG),oFont12)
	oPrn:Say(0560,0100,"CEP:",oFont12N)
	oPrn:Say(0560,0295,OemToAnsi(SA1->A1_CEP),oFont12)
	oPrn:Say(0560,0950,"Bairro:",oFont12N)
	oPrn:Say(0560,1100,OemToAnsi(SA1->A1_BAIRRO),oFont12)
	//oPrn:Say(0560,1650,"Marcações:",oFont12N)
	//oPrn:Say(0560,1895,OemToAnsi(substr(SC5->C5_MENPED,1,23)),oFont12)
	oPrn:Say(0560,1650,"CNPJ/CPF:",oFont12N)
	oPrn:Say(0560,1895,Alltrim(SA1->A1_CGC),oFont12)
	oPrn:Say(0610,0100,"Telefone:"	,oFont12N)
	oPrn:Say(0610,0295,OemToAnsi(SA1->A1_DDD),oFont12)
	oPrn:Say(0610,0395,OemToAnsi(SA1->A1_TEL),oFont12)
	oPrn:Say(0610,0950,"Fax:",oFont12N)
	if !empty(SA1->A1_FAX)
		oPrn:Say(0610,1100,OemToAnsi(SA1->A1_DDD),oFont12)
		oPrn:Say(0610,1200,OemToAnsi(SA1->A1_FAX),oFont12)
	endif
	oPrn:Say(0610,1650,"INSCR.EST.:",oFont12N)
	oPrn:Say(0610,1895,Alltrim(SA1->A1_INSCR),oFont12)
	oPrn:Say(0660,0100,"E-Mail:"	,oFont12N)
	oPrn:Say(0660,0295,OemToAnsi(SA1->A1_EMAIL),oFont12)
	oPrn:Say(0710,0100,"Desconto:"	,oFont12N)
	oPrn:Say(0710,0310,transform(SCJ->CJ_DESC1,'@E 99.99'),oFont12)
	oPrn:Say(0710,0510,transform(SCJ->CJ_DESC2,'@E 99.99'),oFont12)
	oPrn:Say(0710,0710,transform(SCJ->CJ_DESC3,'@E 99.99'),oFont12)
	oPrn:Say(0710,0910,transform(SCJ->CJ_DESC4,'@E 99.99'),oFont12)
	oPrn:Say(0710,1110,transform(SCJ->CJ_DESCAV,'@E 99.99'),oFont12)
	oPrn:Say(0760,1650,"Prazo de Pagto:",oFont12N)
	oPrn:Say(0760,1965,OemToAnsi(SE4->E4_DESCRI),oFont12)
	
	oPrn:Say(0810,0100,"Representante:"	,oFont12N)
	oPrn:Say(0810,0380,OemToAnsi(SA3->A3_COD),oFont12)
	oPrn:Say(0810,0545,OemToAnsi(SA3->A3_NREDUZ),oFont12)
	oPrn:Say(0810,1210,"Região:",oFont12N)
	oPrn:Say(0810,1350,OemToAnsi(SA1->A1_REGIAO),oFont12)
	oPrn:Say(0810,1650,"Fone:",oFont12N)
	oPrn:Say(0810,1895,OemToAnsi(SA3->A3_TEL),oFont12)
	
	//box dos produtos
	//oPrn:Box(1050,0050,1150,2500)
	oPrn:Box(0930,0050,1000,2390)
	oPrn:Say(0940,0060,"Seq"		,oFont12N)
	oPrn:Say(0940,0180,"Codigo"		,oFont12N)
	oPrn:Say(0940,0500,"Descricao"	,oFont12N)
	oPrn:Say(0940,1430,"TES"		,oFont12N)
	oPrn:Say(0940,1530,"UN"			,oFont12N)
	oPrn:Say(0940,1640,"Quant."		,oFont12N)
	oPrn:Say(0940,1820,"Prc Uni."	,oFont12N)
	oPrn:Say(0940,1990,"Prc Total"	,oFont12N)
	oPrn:Say(0940,2190,"Prc Impost"	,oFont12N)
	
elseif _layout == '7'
	//box do cabecalho
	oPrn:Box(0055,0050,0340,2390)
	
	//oPrn:StartPage()
	//cBitMap := "\images\vedamotors.bmp"
	//oPrn:SayBitmap(0075,0140,cBitMap,1802,131)			// Imprime logo da Empresa: comprimento X altura
	
	oPrn:Say(0270,0100, "Orçamento de Venda:",oFont16N)
	oPrn:Say(0272,0705,OemToAnsi(SUA->UA_NUM),oFont14)
	oPrn:Say(0290,1500,"Data:",oFont12N)
	oPrn:Say(0290,1630,Dtoc(dDatabase),oFont12)
	oPrn:Say(0290,1895,"Pag.:",oFont12N)
	oPrn:Say(0290,2015,str(_pagatual,3),oFont12)
	oPrn:Say(0290,2095,"de",oFont12N)
	oPrn:Say(0290,2195,str(_pagtotal,3),oFont12)
	
	//box dos dados do cliente
	oPrn:Box(0390,0050,0880,2390)
	oPrn:Say(0410,0100,"Cliente:",oFont12N)
	oPrn:Say(0410,0295,OemToAnsi(SA1->A1_COD),oFont12)
	oPrn:Say(0410,0495,OemToAnsi(SA1->A1_NOME),oFont12)
	oPrn:Say(0410,1650,"Contato:",oFont12N)
	oPrn:Say(0410,1895,OemToAnsi(SA1->A1_CONTATO),oFont12)
	oPrn:Say(0460,0100,"Endereco:",oFont12N)
	oPrn:Say(0460,0295,OemToAnsi(SA1->A1_END),oFont12)
	oPrn:Say(0460,1650,"Transportadora:",oFont12N)
	oPrn:Say(0460,1930,OemToAnsi(SA4->A4_NREDUZ),oFont12)
	oPrn:Say(0510,0100,"Município:",oFont12N)
	oPrn:Say(0510,0295,OemToAnsi(SA1->A1_MUN),oFont12)
	oPrn:Say(0510,0950,"Estado:",oFont12N)
	oPrn:Say(0510,1100,OemToAnsi(SA1->A1_EST),oFont12)
	oPrn:Say(0510,1650,"Entrega em:",oFont12N)
	oPrn:Say(0510,1895,dtoc(SUA->UA_ENTREG),oFont12)
	oPrn:Say(0560,0100,"CEP:",oFont12N)
	oPrn:Say(0560,0295,OemToAnsi(SA1->A1_CEP),oFont12)
	oPrn:Say(0560,0950,"Bairro:",oFont12N)
	oPrn:Say(0560,1100,OemToAnsi(SA1->A1_BAIRRO),oFont12)
	//oPrn:Say(0560,1650,"Marcações:",oFont12N)
	//oPrn:Say(0560,1895,OemToAnsi(substr(SC5->C5_MENPED,1,23)),oFont12)
	oPrn:Say(0560,1650,"CNPJ/CPF:",oFont12N)
	oPrn:Say(0560,1895,Alltrim(SA1->A1_CGC),oFont12)
	oPrn:Say(0610,0100,"Telefone:"	,oFont12N)
	oPrn:Say(0610,0295,OemToAnsi(SA1->A1_DDD),oFont12)
	oPrn:Say(0610,0395,OemToAnsi(SA1->A1_TEL),oFont12)
	oPrn:Say(0610,0950,"Fax:",oFont12N)
	if !empty(SA1->A1_FAX)
		oPrn:Say(0610,1100,OemToAnsi(SA1->A1_DDD),oFont12)
		oPrn:Say(0610,1200,OemToAnsi(SA1->A1_FAX),oFont12)
	endif
	oPrn:Say(0610,1650,"INSCR.EST.:",oFont12N)
	oPrn:Say(0610,1895,Alltrim(SA1->A1_INSCR),oFont12)
	oPrn:Say(0660,0100,"E-Mail:"	,oFont12N)
	oPrn:Say(0660,0295,OemToAnsi(SA1->A1_EMAIL),oFont12)
	oPrn:Say(0710,0100,"Desconto:"	,oFont12N)
	oPrn:Say(0710,0310,transform(SUA->UA_DESC1,'@E 99.99'),oFont12)
	oPrn:Say(0710,0510,transform(SUA->UA_DESC2,'@E 99.99'),oFont12)
	oPrn:Say(0710,0710,transform(SUA->UA_DESC3,'@E 99.99'),oFont12)
	oPrn:Say(0710,0910,transform(SUA->UA_DESC4,'@E 99.99'),oFont12)
	oPrn:Say(0710,1110,transform(SUA->UA_DESCAV,'@E 99.99'),oFont12)
	oPrn:Say(0760,1650,"Prazo de Pagto:",oFont12N)
	oPrn:Say(0760,1965,OemToAnsi(SE4->E4_DESCRI),oFont12)
	
	oPrn:Say(0810,0100,"Representante:"	,oFont12N)
	oPrn:Say(0810,0380,OemToAnsi(SA3->A3_COD),oFont12)
	oPrn:Say(0810,0545,OemToAnsi(SA3->A3_NREDUZ),oFont12)
	oPrn:Say(0810,1210,"Região:",oFont12N)
	oPrn:Say(0810,1350,OemToAnsi(SA1->A1_REGIAO),oFont12)
	oPrn:Say(0810,1650,"Fone:",oFont12N)
	oPrn:Say(0810,1895,OemToAnsi(SA3->A3_TEL),oFont12)
	
	//box dos produtos
	//oPrn:Box(1050,0050,1150,2500)
	oPrn:Box(0930,0050,1000,2390)
	oPrn:Say(0940,0060,"Seq"		,oFont12N)
	oPrn:Say(0940,0180,"Codigo"		,oFont12N)
	//oPrn:Say(0940,0500,"GT"		,oFont12N)
	oPrn:Say(0940,0570,"Descricao"		,oFont12N)
	oPrn:Say(0940,1500,"TES"	,oFont12N)
	oPrn:Say(0940,1600,"UN"		,oFont12N)
	oPrn:Say(0940,1710,"Quant."	,oFont12N)
	oPrn:Say(0940,1920,"Vlr Uni"	,oFont12N)
	oPrn:Say(0940,2190,"Vlr Item"	,oFont12N)
endif
return



/*======================================
ORÇAMENTOS
========================================*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³C2VD002   ³ Autor ³ Crele Cristina        ³ Data ³10.08.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do Orçamento de Vendas - TmsPrinter               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Especifico Vedamotors                                       ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function C2VD002()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg := NIL
LOCAL cString	:= "SCJ"
PRIVATE titulo 	:= ""
PRIVATE nLastKey:= 0
//PRIVATE cPerg	:= "C2VD02"
PRIVATE nomeProg:= FunName()
Private nTotal	:= 0
Private nSubTot	:= 0

//AjustaSx1()
//If ! Pergunte(cPerg,.T.)
//	Return
//Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					  		³
//³ mv_par01				// Numero da PT                   		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := FunName()            //Nome Default do relatorio em Disco

PRIVATE cTitulo := "Impressão do Orçamento de Vendas"
PRIVATE oPrn    := NIL
PRIVATE oFont1  := NIL
PRIVATE oFont2  := NIL
PRIVATE oFont3  := NIL
PRIVATE oFont4  := NIL
PRIVATE oFont5  := NIL
PRIVATE oFont6  := NIL
//Private cPerg := "FATR05"
Private nLastKey := 0
Private nLin := 1650 // Linha de inicio da impressao das clausulas contratuais

oFontT09 := TFont():New("Times New Roman",09,09,,.F.,,,,.T.,.F.)
oFontT10 := TFont():New("Times New Roman",10,10,,.F.,,,,.T.,.F.)
oFont08	 := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
oFont08N := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
oFont10	 := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
oFont10N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
oFont11  := TFont():New("Arial",11,11,,.F.,,,,.T.,.F.)
oFont14	 := TFont():New("Arial",14,14,,.F.,,,,.T.,.F.)
oFont16	 := TFont():New("Arial",16,16,,.F.,,,,.T.,.F.)
oFont12  := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
oFont12I := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.,.T.)  //italico
oFont12N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
oFont16N := TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
oFont14N := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
oFont06	 := TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
oFont06N := TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela de Entrada de Dados - Parametros                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLastKey  := IIf(LastKey() == 27,27,nLastKey)

If nLastKey == 27
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio do lay-out / impressao                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oPrn := TMSPrinter():New(cTitulo)
oPrn:SetPortrait() //SetLansCape()
oPrn:SetpaperSize( DMPAPER_A4 )

if .not. oPrn:Setup() // MOSTRA JANELA DE CONFIGURAÇÃO DE IMPRESSAO
	msgalert("IMPRESSAO CANCELADA.")
	return nil
endif

//Orçamento do faturamento
if alltrim(upper(funname())) == 'MATA415'
	MsAguarde({|lEnd| ImpSCJ()},"Aguarde...","Imprimindo o orçamento nr.: "+SCJ->CJ_NUM,.T.)
	//Orçamento do call center
elseif alltrim(upper(funname())) == 'TMKA271'
	MsAguarde({|lEnd| ImpSUA()},"Aguarde...","Imprimindo o orçamento nr.: "+SUA->UA_NUM,.T.)
endif


oPrn:Preview()
oPrn:End()

Return

/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ IMPRIMIR  ¦ Autor ¦ J.Marcelino Correa   ¦ Data ¦03.06.2005¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Impressao Orçamento de Vendas   					          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ Pelkote                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
STATIC FUNCTION ImpSCJ()

Local nTotImp := 0
Local nImpost := 0

dbSelectArea("SCJ")

//Inicia uma nova pagina
oPrn:StartPage()

dbSelectArea("SA1")
dbSetOrder(01)
dbSeek(xFilial("SA1")+SCJ->CJ_CLIENTE+SCJ->CJ_LOJA)

dbSelectArea("SA4")
dbSetOrder(01)
dbSeek(xFilial("SA4")+SCJ->CJ_TRANSP)

dbSelectArea("SA3")
dbSetOrder(01)
dbSeek(xFilial("SA3")+SCJ->CJ_VEND)

dbSelectArea("SE4")
dbSetOrder(01)
dbSeek(xFilial("SE4")+SCJ->CJ_CONDPAG)

nlinF := 43
nlinI := 52
nPagT := 1

//calcula total dos itens
nSubTot := 0
dbSelectArea("SCK");dbSetOrder(1)
dbSeek(xFilial("SCK")+SCJ->CJ_NUM)
nContT := 1
While !Eof() .And. SCK->CK_FILIAL == xFilial('SCK') .AND. SCK->CK_NUM == SCJ->CJ_NUM
	nSubTot += SCK->CK_VALOR
	nContT++
	dbSelectArea('SCK')
	DBSKIP()
ENDDO
if nContT > nLinF .and. nContT == nLinI
	nMax := nLinF
elseif nContT > nLinF .and. nContT > nLinI
	nMax := nLinI
else
	nMax := nLinF
endif

//Conta as paginas
dbSelectArea("SCK");dbSetOrder(1)
dbSeek(xFilial("SCK")+SCJ->CJ_NUM)
nCont := 1
While !Eof() .And. SCK->CK_FILIAL == xFilial('SCK') .AND. SCK->CK_NUM == SCJ->CJ_NUM
	if nCont > nMax
		nPagT ++
		nCont := 1
	endif
	nCont++
	dbSelectArea('SCK')
	DBSKIP()
ENDDO

//imprime o cabeçalho
dbSelectArea("SCK");dbSetOrder(1)
dbSeek(xFilial("SCK")+SCJ->CJ_NUM,.t.)
nPag := 1
u_VDCABPED('6', nPag, nPagT)

dbSelectArea("SCK");dbSetOrder(1)
dbSeek(xFilial("SCK")+SCJ->CJ_NUM)
nLin    :=1030
nIpifre := 	nTotIPI := 	nVlrIPI := 	nICMS := nTotICMS := nTotalGeral := nPesoItem := nTotalItem := nTotalNota := 0
nCont   := 1
nItemI	:= 1
While !Eof() .And. SCK->CK_FILIAL == xFilial('SCK') .AND. SCK->CK_NUM == SCJ->CJ_NUM
	
	_qtdimp := cValToChar( SCK->CK_QTDVEN )
	_prcimp := cValToChar( SCK->CK_PRCVEN )
	_totimp := cValToChar( SCK->CK_VALOR )
	
	dbSelectArea('SB1');dbSetorder(1)
	dbSeek(xFilial('SB1')+SCK->CK_PRODUTO)
	dbSelectArea("SF4");dbSetOrder(1)
	dbSeek(xFilial("SF4")+SCK->CK_TES)
	
	if nCont > nMax
		oPrn:EndPage()
		//Inicia uma nova pagina
		oPrn:StartPage()
		nPag++
		u_VDCABPED('6', nPag, nPagT)
		nLin    :=1030
		nCont   := 1
	endif
	
	nImpost := SCK->CK_VALIMP //Valor do produto com imposto (IPI, ICMRET)
	
	//Caso esteja em branco, deve calcular
	If Empty(nImpost)
		nImpost := C2IMPOST("SCJ")
	EndIf
	
	oPrn:Say(nLin,0060,OemToAnsi(SCK->CK_ITEM),	oFontT09)  //   oFont08)
	oPrn:Say(nLin,0180,OemToAnsi(SCK->CK_PRODUTO), oFontT09)
	oPrn:Say(nLin,0500,OemToAnsi(substr(SB1->B1_DESC,1,50)),  oFontT09)
	oPrn:Say(nLin,1430,OemToAnsi(SCK->CK_TES),  oFontT09)
	oPrn:Say(nLin,1530,OemToAnsi(SCK->CK_UM),  oFontT09)
	oPrn:Say(nLin,1640,_qtdimp,	oFontT09)
	oPrn:Say(nLin,1820,_prcimp,	oFontT09)
	oPrn:Say(nLin,1990,_totimp,	oFontT09)
	oPrn:Say(nLin,2190,cValToChar(nImpost),oFontT09)
	
	nLin+=0040
	
	nTotImp += nImpost
	nValIPI := iif(SF4->F4_IPI == 'S', SCK->CK_VALOR * (SB1->B1_IPI / 100), 0)
	nTotIPI += nValIPI
	nTotalItem += (SCK->CK_QTDVEN * SB1->B1_PESO)
	nIpifre += iif(!empty(SCJ->CJ_FRETE) .and. SF4->F4_IPI == 'S', ((SCJ->CJ_FRETE * SCK->CK_VALOR) / nSubTot) * (SB1->B1_IPI / 100), 0)
	
	nCont++
	nItemI++
	
	dbSelectArea('SCK')
	DBSKIP()
ENDDO

nLin+=40
_totimp := _alignvl( nTotalItem )
oPrn:Say(nLin,0060,"Peso Liquido:"	,oFont10N)   //,oFont12N)
oPrn:Say(nLin,0450,_totimp,	oFont10N)
_totimp := _alignvl( nSubTot )
oPrn:Say(nLin,1400,"Valor Total dos Produtos:"	,oFont10N)
oPrn:Say(nLin,1850,iif(SCJ->CJ_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

nLin+=70
_totimp := _alignvl( nTotalItem + 1.5 )
oPrn:Say(nLin,0060,"Peso Bruto:"	,oFont10N)
oPrn:Say(nLin,0450,_totimp,	oFont10N)
_totimp := _alignvl( nTotIPI + nIpifre)
oPrn:Say(nLin,1400,"Valor Total do IPI:"	,oFont10N)
oPrn:Say(nLin,1850,iif(SCJ->CJ_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

nLin+=70
_totimp := _alignvl( SCJ->CJ_FRETE )
oPrn:Say(nLin,0060,"Valor do Frete: R$"	,oFont10N)
oPrn:Say(nLin,0450,_totimp,	oFont10N)
_totimp := _alignvl( SCJ->CJ_ICMRET )
oPrn:Say(nLin,1400,"Valor Subs. Tributaria:"	,oFont10N)
oPrn:Say(nLin,1850,iif(SCJ->CJ_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

nLin+=70
_redesp := Posicione('SA4',1,xFilial('SA4')+SC5->C5_REDESP,'A4_NOME')
oPrn:Say(nLin,0060,"Redespacho: "+_redesp	,oFont10N)
_totimp := _alignvl( (nSubTot + nTotIPI + SCJ->CJ_ICMRET) )
oPrn:Say(nLin,1400,"Valor Total do Pedido:"	,oFont10N)
oPrn:Say(nLin,1850,iif(SCJ->CJ_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

nLin+=70

_totimp := _alignvl(nTotImp)
oPrn:Say(nLin,1400,"Valor Total (c/Impostos):"	,oFont10N)
oPrn:Say(nLin,1850,iif(SCJ->CJ_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

if SCJ->CJ_MOEDA == 1 .and. !empty(SCJ->CJ_FRETE)
	nLin+=70
	_totimp := _alignvl( (nSubTot + nTotIPI + SCJ->CJ_ICMRET + SCJ->CJ_FRETE) )
	oPrn:Say(nLin,1400,"Valor Total mais Frete:"	,oFont10N)
	oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
	oPrn:Say(nLin,2100,_totimp,	oFont10N)
	nLin+=70
	nLinQ := nLin
	oPrn:Say(nLin,0060,"OBS.: "	,oFont10N)
elseif SCJ->CJ_MOEDA == 2
	nLin+=70
	oPrn:Say(nLin,2100,"Ver Msg Abaixo",	oFont10N)
	nLin+=70
	nLinQ := nLin
	oPrn:Say(nLin,0710,"O Valor acima não inclui o frete, que está apresentado ao lado com valor em R$ (Reais)"	,oFont10N)
else
	nLin+=140
	nLinQ := nLin
	oPrn:Say(nLin,0060,"OBS.: "	,oFont10N)
endif

//mensgem do portal
nLin += 50
oPrn:Say(nLin,0060,OemToAnsi(SCJ->CJ_OBS)	,oFont12)

oPrn:EndPage()

Return


/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ IMPRIMIR  ¦ Autor ¦ J.Marcelino Correa   ¦ Data ¦03.06.2005¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Impressao Orçamento de Vendas   					          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ Pelkote                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
STATIC FUNCTION ImpSUA()

Local nTotImp := 0
Local nImpost := 0

dbSelectArea("SUA")

//Inicia uma nova pagina
oPrn:StartPage()

dbSelectArea("SA1")
dbSetOrder(01)
dbSeek(xFilial("SA1")+SUA->UA_CLIENTE+SUA->UA_LOJA)

dbSelectArea("SA4")
dbSetOrder(01)
dbSeek(xFilial("SA4")+SUA->UA_TRANSP)

dbSelectArea("SA3")
dbSetOrder(01)
dbSeek(xFilial("SA3")+SUA->UA_VEND)

dbSelectArea("SE4")
dbSetOrder(01)
dbSeek(xFilial("SE4")+SUA->UA_CONDPG)

nlinF := 43
nlinI := 52
nPagT := 1

//calcula total dos itens
nSubTot := 0
dbSelectArea("SUB");dbSetOrder(1)
dbSeek(xFilial("SUB")+SUA->UA_NUM)
nContT := 1
While !Eof() .And. SUB->UB_FILIAL == xFilial('SUB') .AND. SUB->UB_NUM == SUA->UA_NUM
	nSubTot += SUB->UB_VLRITEM
	nContT++
	dbSelectArea('SUB')
	DBSKIP()
ENDDO
if nContT > nLinF .and. nContT == nLinI
	nMax := nLinF
elseif nContT > nLinF .and. nContT > nLinI
	nMax := nLinI
else
	nMax := nLinF
endif

//Conta as paginas
dbSelectArea("SUB");dbSetOrder(1)
dbSeek(xFilial("SUB")+SUA->UA_NUM)
nCont := 1
While !Eof() .And. SUB->UB_FILIAL == xFilial('SUB') .AND. SUB->UB_NUM == SUA->UA_NUM
	if nCont > nMax
		nPagT ++
		nCont := 1
	endif
	nCont++
	dbSelectArea('SUB')
	DBSKIP()
ENDDO

//imprime o cabeçalho
dbSelectArea("SUB");dbSetOrder(1)
dbSeek(xFilial("SUB")+SUA->UA_NUM)
nPag := 1
u_VDCABPED('7', nPag, nPagT)

dbSelectArea("SUB");dbSetOrder(1)
dbSeek(xFilial("SUB")+SUA->UA_NUM)
nLin    :=1030
nIpifre := 	nTotIPI := 	nVlrIPI := 	nICMS := nTotICMS := nTotalGeral := nPesoItem := nTotalItem := nTotalNota := 0
nCont   := 1
nItemI	:= 1
While !Eof() .And. SUB->UB_FILIAL == xFilial('SUB') .AND. SUB->UB_NUM == SUA->UA_NUM
	
	_qtdimp := _alignvl( SUB->UB_QUANT )
	_prcimp := _alignvl( SUB->UB_VRUNIT )
	_totimp := _alignvl( SUB->UB_VLRITEM )
	
	dbSelectArea('SB1');dbSetorder(1)
	dbSeek(xFilial('SB1')+SUB->UB_PRODUTO)
	dbSelectArea("SF4");dbSetOrder(1)
	dbSeek(xFilial("SF4")+SUB->UB_TES)
	
	if nCont > nMax
		oPrn:EndPage()
		//Inicia uma nova pagina
		oPrn:StartPage()
		nPag++
		u_VDCABPED('7', nPag, nPagT)
		nLin    :=1030
		nCont   := 1
	endif
	
	nImpost := SUB->UB_VALIMP //Valor do produto com imposto (IPI, ICMRET)
	
	//Caso esteja em branco, deve calcular
	If Empty(nImpost)
		nImpost := C2IMPOST("SUA")
	EndIf
	
	oPrn:Say(nLin,0060,OemToAnsi(SUB->UB_ITEM),	oFontT09)  //   oFont08)
	oPrn:Say(nLin,0180,OemToAnsi(SUB->UB_PRODUTO), oFontT09)
	oPrn:Say(nLin,0570,OemToAnsi(substr(SB1->B1_DESC,1,50)),  oFontT09)
	oPrn:Say(nLin,1520,OemToAnsi(SUB->UB_TES),  oFontT09)
	oPrn:Say(nLin,1600,OemToAnsi(SUB->UB_UM),  oFontT09)
	oPrn:Say(nLin,1650,_qtdimp,	oFontT09)
	oPrn:Say(nLin,1850,_prcimp,	oFontT09)
	oPrn:Say(nLin,2170,_totimp,	oFontT09)
	
	nLin+=0040
	
	nTotImp += nImpost
	nValIPI := iif(SF4->F4_IPI == 'S', SUB->UB_VLRITEM * (SB1->B1_IPI / 100), 0)
	nTotIPI += nValIPI
	nIpifre += iif(!empty(SUA->UA_FRETE) .and. SF4->F4_IPI == 'S', ((SUA->UA_FRETE * SUB->UB_VLRITEM) / nSubTot) * (SB1->B1_IPI / 100), 0)
	
	nCont++
	nItemI++
	
	dbSelectArea('SUB')
	DBSKIP()
ENDDO

nLin+=40
_totimp := _alignvl( SUA->UA_FRETE )
oPrn:Say(nLin,0060,"Valor do Frete: R$"	,oFont10N)
oPrn:Say(nLin,0450,_totimp,	oFont10N)
//_totimp := _alignvl( nSubTot )
_totimp := _alignvl( SUA->UA_VALMERC )
oPrn:Say(nLin,1400,"Valor Total dos Produtos:"	,oFont10N)
//oPrn:Say(nLin,1850,iif(SUA->UA_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

nLin+=70
_totimp := _alignvl( nTotIPI + nIpifre)
oPrn:Say(nLin,1400,"Valor Total do IPI:"	,oFont10N)
//oPrn:Say(nLin,1850,iif(SCJ->CJ_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

nLin+=70

_totimp := _alignvl(nTotImp)
oPrn:Say(nLin,1400,"Valor Total (c/Impostos):"	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

//nLin+=70
//_totimp := _alignvl( SCJ->CJ_ICMRET )
//oPrn:Say(nLin,1400,"Valor Subs. Tributaria:"	,oFont10N)
//oPrn:Say(nLin,1850,iif(SCJ->CJ_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
//oPrn:Say(nLin,2100,_totimp,	oFont10N)

nLin+=70
_redesp := Posicione('SA4',1,xFilial('SA4')+SC5->C5_REDESP,'A4_NOME')
oPrn:Say(nLin,0060,"Redespacho: "+_redesp	,oFont10N)
//_totimp := _alignvl( (nSubTot + nTotIPI + SCJ->CJ_ICMRET) )
_totimp := _alignvl( SUA->UA_VLRLIQ )
oPrn:Say(nLin,1400,"Valor Total do Pedido:"	,oFont10N)
//oPrn:Say(nLin,1850,iif(SCJ->CJ_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

oPrn:EndPage()

Return


//Revisão 001 - FABRICIO E. RECHE - 11/07/2013 - 'Adaptado para buscar vários pedidos conforme parametros'
//Revisão 002 - Crele e Leandro - 04/09/2013 - Ajustes gerais de lay out e impostos
//Revisão 003 - Leandro Spiller - 15/10/2013 - AJuste na Quantidade para Residuos de Exportação - Debitado C6_QTDENT.
//Revisão 004 - Leandro Spiller - 08/04/2015 - Ajuste no calculo de residuos.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³C2VD001   ºAutor  ³Microsiga           º Data ³  10/18/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fVerSC9(cPedido,cItem)
**************************************
Local lRet:=.F.
Local cQuery:=""
Default cPedido	:=SC6->C6_NUM
Default cItem	:=SC6->C6_ITEM

If mv_par05==2  /// Apenas liberados em estoque (Liberados PCP)

	cQuery+=" SELECT TOP 1 C9_PRODUTO FROM "+RetSqlTab("SC9")+" WHERE "+RetSqlFil("SC9")+" AND C9_PEDIDO='"+cPedido+"' AND C9_ITEM='"+cItem+"' AND C9_NFISCAL=' ' AND C9_BLEST=' ' AND "+RetSqlDel("SC9")

	If Select("QRYSC9") <> 0
		QRYSC9->(dbCloseArea())
	Endif

	TCQUERY cQuery NEW ALIAS "QRYSC9"

    lRet:=	QRYSC9->(!eof())

	QRYSC9->(dbCloseArea())
    
Else

    lRet:=.T.

Endif 


Return lRet
