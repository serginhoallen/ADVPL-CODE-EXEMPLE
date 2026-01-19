#Include "Protheus.ch"
#Include "TopConn.ch"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} NS0012
Este programa tem como objetivo desmarcar a NF para poder contabilizar novamente a mesma conforme os parâmetros informados pelo usuário.

@author    Desconhecido
@version   1.00
@since       /  /  

@type function
@version P12

/*/
//------------------------------------------------------------------------------------------
User Function NS0012()

LOCAL oDlg 			:= NIL
PRIVATE cTitulo    	:= "NS0012 - Recontabilização "
Private aRadio  	:= {}
Private nRadio  	:= 1
Private oRadio  	:= Nil

aAdd( aRadio, "Entrada" )
aAdd( aRadio, "Saída" )
aAdd( aRadio, "Financeiro" )

_nOpc := 0

DEFINE MSDIALOG oDlg FROM 264,182 TO 441,613 TITLE cTitulo OF oDlg PIXEL
@ 004,010 TO 082,157 LABEL "" OF oDlg PIXEL

@ 010,017 SAY "Este programa tem como objetivo desmarcar a NF " OF oDlg PIXEL Size 150,010
@ 020,017 SAY "para poder contabilizar novamente a mesma      " OF oDlg PIXEL Size 150,010
@ 030,017 SAY "conforme os parâmetros informados pelo usuário." OF oDlg PIXEL Size 150,010
@ 040,017 SAY "												  " OF oDlg PIXEL Size 150,010
@ 050,017 SAY "                                               " OF oDlg PIXEL Size 150,010
@ 070,017 SAY "Programa NS0012.PRW                            " OF oDlg PIXEL Size 150,010
//      N            N
//@ 004,165 TO 028,205 LABEL "" OF oDlg PIXEL
@ 004,165 TO 037,205 LABEL "" OF oDlg PIXEL
//@ 08,167 RADIO oRadio VAR nRadio ITEMS aRadio[1],aRadio[2],aRadio[3] SIZE 33,10 PIXEL OF oDlg
@ 08,167 RADIO oRadio VAR nRadio ITEMS aRadio[1],aRadio[2],aRadio[3] SIZE 40,10 PIXEL OF oDlg

@ 45,167 BUTTON "Parametros" 	SIZE 036,012 ACTION (NS012B())   			OF oDlg PIXEL
@ 60,167 BUTTON "OK" 			SIZE 036,012 ACTION (_nOpc:=1,oDlg:END()) 	OF oDlg PIXEL
@ 75,167 BUTTON "Sair"       	SIZE 036,012 ACTION ( oDlg:End()) 			OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg CENTERED


If _nOpc == 1
	Private _cMsg01    := ''
	Private _lFim      := .F.
	Private _lAborta01 := .T.
	Private _bAcao01   := {|_lFim| NS012A(@_lFim) }
	Private _cTitulo01 := 'Processando... !!!!'
	Processa( _bAcao01, _cTitulo01, _cMsg01, _lAborta01 )
Endif
	

Return(Nil)


Static Function NS012B()

If nRadio == 1
	Pergunte("NS012A",.T.)
ElseIf nRadio == 2
	//AtuSx1B()
	Pergunte("NS012B",.T.)
Else
	//AtuSx1C()
	Pergunte("NS012C",.T.)
Endif

Return (Nil)


Static Function NS012A()

If _nOpc ==1
	If nRadio == 1  //Entrada
		
		Pergunte("NS012A",.F.)
		
		_cQuery := " UPDATE "+RetSqlName("SF1")+" SET F1_DTLANC = '' "
		_cQuery += " WHERE F1_SERIE BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'
		_cQuery += " AND F1_DOC     BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'
		_cQuery += " AND F1_DTDIGIT BETWEEN '"+DTOS(MV_PAR05)+"' AND '"+DTOS(MV_PAR06)+"'
		_cQuery += " AND F1_FORNECE BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'
		_cQuery += " AND F1_LOJA    BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"'
		//_cQuery += " AND F1_FILIAL = '"+xFilial("SF1")+"' "
		
		TcSQLExec(_cQuery)
		
	ElseIf nRadio == 2  //SAIDA
		
		Pergunte("NS012B",.F.)
		
		_cQuery := " UPDATE "+RetSqlName("SF2")+" SET F2_DTLANC = '' "
		_cQuery += " WHERE F2_SERIE BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'
		_cQuery += " AND F2_DOC     BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'
		_cQuery += " AND F2_EMISSAO BETWEEN '"+DTOS(MV_PAR05)+"' AND '"+DTOS(MV_PAR06)+"'
		//_cQuery += " AND F2_FILIAL = '"+xFilial("SF2")+"' "
		
		TcSQLExec(_cQuery)
	Else
		
		Pergunte("NS012C",.F.)
		
		_cQuery := " UPDATE "+RetSqlName("SE1")+" SET E1_LA = '' "
		_cQuery += " WHERE E1_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'
		_cQuery += " AND E1_ORIGEM NOT IN ('MATA460','MATA100') " 
		//_cQuery += " AND E1_FILIAL = '"+xFilial("SE1")+"' "
		
		TcSQLExec(_cQuery)
		
		_cQuery := " UPDATE "+RetSqlName("SE2")+" SET E2_LA = '' "
		_cQuery += " WHERE E2_EMIS1 BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'
		_cQuery += " AND E2_ORIGEM NOT IN ('MATA460','MATA100') " 
		//_cQuery += " AND E2_FILIAL = '"+xFilial("SE2")+"' "
		
		TcSQLExec(_cQuery)
		
		_cQuery := " UPDATE "+RetSqlName("SE5")+" SET E5_LA = '',E5_YLA = '', E5_FLAGLAN = '' "
		_cQuery += " WHERE E5_DATA BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'
		//_cQuery += " AND E5_FILIAL = '"+xFilial("SE5")+"' "
		
		TcSQLExec(_cQuery)
		
		_cQuery := " UPDATE "+RetSqlName("SEF")+" SET EF_LA = '' "
		_cQuery += " WHERE EF_DATA  BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'
		//_cQuery += " AND EF_FILIAL = '"+xFilial("SEF")+"' "
		
		TcSQLExec(_cQuery)
		
	Endif
	
	MSGINFO("PROCESSO EFETUADO COM SUCESSO!!!!")
Endif

Return(Nil)