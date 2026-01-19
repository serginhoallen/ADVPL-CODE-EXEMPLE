#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVPUEINV   บ Autor ณ Josue Valente      บ Data ณ  21/06/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Etiqueta de Eidentificacao de Produtos no Estoque          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ VIKSUL LTDA                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VPUEINV


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cDesc1		:= "Este programa tem como objetivo imprimir Etiquetas "
Local cDesc2		:= "de Contagem de Produtos para o Inventario."
Local cDesc3		:= "Etiqueta Inventario de Produtos"
Local cPict			:= ""
Local titulo		:= "Etiqueta Inventario de Estoque"
Local nLin			:= 80

Local Cabec1		:= "Cab01"
Local Cabec2		:= "Cab02"
Local imprime		:= .T.
Local aOrd			:= {}
Private lEnd		:= .F.
Private lAbortPrint	:= .F.
Private CbTxt		:= ""
Private limite		:= 80
Private tamanho		:= "P"
Private nomeprog	:= "VPUEINV"
Private nTipo		:= 18
Private aReturn		:= { "Zebrado", 1, "Administracao", 2, 1, 1, "", 1}
Private nLastKey	:= 0
Private cPerg		:= "MTR340"
Private cbtxt		:= Space(10)
Private cbcont		:= 00
Private CONTFL		:= 01
Private m_pag		:= 01
Private wnrel		:= "VPUEINV"
Private _cCod1		:= ""
Private _cCod2		:= ""
Private _cDesc1		:= ""
Private _cDesc2		:= ""

Private cString		:= "SB1"

dbSelectArea("SB1")
dbSetOrder(1)

pergunte(cPerg,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.,,,,.T.,)

If nLastKey == 27
	Return
Endif

//aReturn[5]	:= 1	para disco sempre

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  21/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem

Private	oFont		:= TFont():New( "Arial"				,,11,,.F.,,,,,.F. )	//09
Private	oFont3		:= TFont():New( "Arial"				,,24,,.T.,,,,,.F. )	//18
Private	oFont9		:= TFont():New( "Arial"				,,7 ,,.F.,,,,,.F. )
Private	oFont4		:= TFont():New( "Times New Roman"	,,10,,.T.,,,,,.F. )

Private _cQuery	:= ""

If Select("WB1") <> 0
	dbCloseArea("WB1")
Endif

_cQuery	:= "SELECT * FROM " + RetSQLName("SB1") + " SB1 INNER JOIN " + RetSQLName("SB2") + " SB2 ON SB1.B1_COD = SB2.B2_COD "

_cQuery += "WHERE SB1.B1_FILIAL = '" + xFilial("SB1") + "' "
_cQuery += "AND   SB1.D_E_L_E_T_ = ' ' "
_cQuery += "AND   SB2.B2_FILIAL = '" + xFilial("SB2") + "' "
_cQuery += "AND   SB2.D_E_L_E_T_ = ' ' "

_cQuery += "AND   SB1.B1_COD BETWEEN '" + AllTrim(MV_PAR01) + "' AND '" + AllTrim(MV_PAR02) + "' "
_cQuery += "AND   SB1.B1_TIPO BETWEEN '" + AllTrim(MV_PAR03) + "' AND '" + AllTrim(MV_PAR04) + "' "
_cQuery += "AND   SB1.B1_GRUPO BETWEEN '" + AllTrim(MV_PAR05) + "' AND '" + AllTrim(MV_PAR06) + "' "
_cQuery += "AND   SB1.B1_DESC BETWEEN '" + AllTrim(MV_PAR07) + "' AND '" + AllTrim(MV_PAR08) + "' "

_cQuery += "ORDER BY SB1.B1_COD "

//TCQuery _cQuery ALIAS "WB1" NEW
DbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"WB1",.T.,.F.)

//TCSetField("WC2","C2_QUANT"		,"N",12,02)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("WB1")
dbGotop()
SetRegua(WB1->(RecCount()))

Private oPrn	:= TMSPrinter():New()

oPrn:Setup()
//oPrn:SetPortrait()      // Orienta็ใo do Papel
//oPrn:SetSize(21, 29.7)  // A4

Do While !Eof()

	oPrn:StartPage()

	oPrn:Say( 0120, 0120," ",oFont,100)			//iniciaLiza a impressora
	
//--------------------------------------------------------------------------------------------------------------------------------------

//	Etiqueta 01
	oPrn:Box( 0150, 0150, 1020, 1200 )
	oPrn:Say( 0180,0200,"ESTOQUE VIKSUL - INVENTARIO - CONTAGEM: " + "003"							,oFont4 ,100)

	MsBar3("CODE128",2.6,4.0,  AllTrim(WB1->B1_COD),oPrn, .F. ,   ,   ,nil       ,1.0      ,   ,   ,   ,.F.)

	oPrn:Say( 0550,0200,"PRODUTO:    "					                                   			,oFont4 ,100)
	oPrn:Say( 0500,0470,WB1->B1_COD	                    											,oFont3 ,100)
	oPrn:Say( 0650,0200,SubStr(WB1->B1_DESC,1,30)                                       			,oFont  ,100)
	oPrn:Say( 0700,0200,SubStr(WB1->B1_DESC,31,30)                                       			,oFont  ,100)
	oPrn:Say( 0750,0200,SubStr(WB1->B1_DESC,61,40)                                       			,oFont  ,100)
	
	oPrn:Say( 0850,0200,"DT.CONT.: ____/____/____ - QUANT.: __________"			     	  			,oFont  ,100)	//800
	oPrn:Say( 0950,0200,"CONTAD.: ___________ - CONFER.: ___________"					  			,oFont  ,100)	//800

	_cCod1	:= WB1->B1_COD
	_cDesc1	:= WB1->B1_DESC

//--------------------------------------------------------------------------------------------------------------------------------------
	                                                                                        	
	WB1->(dbSkip()) // Avanca para o Proximo Codigo
	If !Eof()

	//	Etiqueta 02
		oPrn:Box( 0150, 1250, 1020, 2300 )
		oPrn:Say( 0180,1300,"ESTOQUE VIKSUL - INVENTARIO - CONTAGEM: " + "003"							,oFont4 ,100)

		MsBar3("CODE128",2.6,13.3,  AllTrim(WB1->B1_COD),oPrn, .F. ,   ,   ,nil       ,1.0      ,   ,   ,   ,.F.)

		oPrn:Say( 0550,1300,"PRODUTO:    "					                                   			,oFont4 ,100)
		oPrn:Say( 0500,1570,WB1->B1_COD		                   											,oFont3 ,100)
		oPrn:Say( 0650,1300,SubStr(WB1->B1_DESC,1,30)                                       			,oFont  ,100)
		oPrn:Say( 0700,1300,SubStr(WB1->B1_DESC,31,30)                                       			,oFont  ,100)
		oPrn:Say( 0750,1300,SubStr(WB1->B1_DESC,61,40)                                       			,oFont  ,100)

		oPrn:Say( 0850,1300,"DT.CONT.: ____/____/____ - QUANT.: __________"                    			,oFont  ,100)	//800
		oPrn:Say( 0950,1300,"CONTAD.: ___________ - CONFER.: ___________"                      			,oFont  ,100)	//800

		_cCod2	:= WB1->B1_COD
		_cDesc2	:= WB1->B1_DESC

	Endif

//--------------------------------------------------------------------------------------------------------------------------------------
	
//	WB1->(dbSkip(-1)) // Retorna para o Codigo Anterior
//	If !Eof()

	//	Etiqueta 03
		oPrn:Box( 1070, 0150, 1940, 1200 )
		oPrn:Say( 1100,0200,"ESTOQUE VIKSUL - INVENTARIO - CONTAGEM: " + "002"							,oFont4 ,100)

		MsBar3("CODE128",10.4,4.0,  AllTrim(_cCod1),oPrn, .F. ,   ,   ,nil       ,1.0      ,   ,   ,   ,.F.)

		oPrn:Say( 1470,0200,"PRODUTO:    "					                                   			,oFont4 ,100)
		oPrn:Say( 1420,0470,_cCod1		                    											,oFont3 ,100)
		oPrn:Say( 1570,0200,SubStr(_cDesc1,1,30) 		                                       			,oFont  ,100)
		oPrn:Say( 1620,0200,SubStr(_cDesc1,31,30)  	                                     			,oFont  ,100)
		oPrn:Say( 1670,0200,SubStr(_cDesc1,61,40)		                                       			,oFont  ,100)

		oPrn:Say( 1770,0200,"DT.CONT.: ____/____/____ - QUANT.: __________"                    			,oFont  ,100)	//800
		oPrn:Say( 1870,0200,"CONTAD.: ___________ - CONFER.: ___________"                      			,oFont  ,100)	//800

//	Endif
	
	//--------------------------------------------------------------------------------------------------------------------------------------

//	WB1->(dbSkip()) // Avanca para o proximo codigo
	If !Eof()

	//	Etiqueta 04
		oPrn:Box( 1070, 1250, 1940, 2300 )
		oPrn:Say( 1100,1300,"ESTOQUE VIKSUL - INVENTARIO - CONTAGEM: " + "002"							,oFont4 ,100)
	
		MsBar3("CODE128",10.4,13.3,  AllTrim(_cCod2),oPrn, .F. ,   ,   ,nil       ,1.0      ,   ,   ,   ,.F.)
	
		oPrn:Say( 1470,1300,"PRODUTO:    "					                                   			,oFont4 ,100)
		oPrn:Say( 1420,1570,_cCod2		                    											,oFont3 ,100)
		oPrn:Say( 1570,1300,SubStr(_cDesc2,1,30)		                                       			,oFont  ,100)
		oPrn:Say( 1620,1300,SubStr(_cDesc2,31,30)      		                               			,oFont  ,100)
		oPrn:Say( 1670,1300,SubStr(_cDesc2,61,40)              	                         			,oFont  ,100)

		oPrn:Say( 1770,1300,"DT.CONT.: ____/____/____ - QUANT.: __________"                    			,oFont  ,100)	//800
		oPrn:Say( 1870,1300,"CONTAD.: ___________ - CONFER.: ___________"                      			,oFont  ,100)	//800

	Endif

//--------------------------------------------------------------------------------------------------------------------------------------

//	WB1->(dbSkip(-1)) // Retorna para o Codigo Anterior
//	If !Eof()

	//	Etiqueta 05
		oPrn:Box( 1990, 0150, 2860, 1200 )
		oPrn:Say( 2020,0200,"ESTOQUE VIKSUL - INVENTARIO - CONTAGEM: " + "001"							,oFont4 ,100)
	
		MsBar3("CODE128",18.1,4.0,  AllTrim(_cCod1),oPrn, .F. ,   ,   ,nil       ,1.0      ,   ,   ,   ,.F.)

		oPrn:Say( 2390,0200,"PRODUTO:    "					                                   			,oFont4 ,100)
		oPrn:Say( 2340,0470,_cCod1		   	                											,oFont3 ,100)
		oPrn:Say( 2490,0200,SubStr(_cDesc1,1,30) 		                                      			,oFont  ,100)
		oPrn:Say( 2540,0200,SubStr(_cDesc1,31,30)      		                               			,oFont  ,100)
		oPrn:Say( 2590,0200,SubStr(_cDesc1,61,40)              	                         			,oFont  ,100)

		oPrn:Say( 2690,0200,"DT.CONT.: ____/____/____ - QUANT.: __________"                    			,oFont  ,100)	//800
		oPrn:Say( 2790,0200,"CONTAD.: ___________ - CONFER.: ___________"                      			,oFont  ,100)	//800

//	Endif

	//--------------------------------------------------------------------------------------------------------------------------------------

//	WB1->(dbSkip()) // Avanca para o proximo codigo
	If !Eof()

	//	Etiqueta 06
		oPrn:Box( 1990, 1250, 2860, 2300 )
		oPrn:Say( 2020,1300,"ESTOQUE VIKSUL - INVENTARIO - CONTAGEM: " + "001"					,oFont4 ,100)

		MsBar3("CODE128",18.1,13.3,  AllTrim(_cCod2),oPrn, .F. ,   ,   ,nil       ,1.0      ,   ,   ,   ,.F.)

		oPrn:Say( 2390,1300,"PRODUTO:    "					                                   			,oFont4 ,100)
		oPrn:Say( 2340,1570,_cCod2	       		             											,oFont3 ,100)
		oPrn:Say( 2490,1300,SubStr(_cDesc2,1,30)		                                       			,oFont  ,100)
		oPrn:Say( 2540,1300,SubStr(_cDesc2,31,30)      	                                 			,oFont  ,100)
		oPrn:Say( 2590,1300,SubStr(_cDesc2,61,40)          	                             			,oFont  ,100)

		oPrn:Say( 2690,1300,"DT.CONT.: ____/____/____ - QUANT.: __________"                    			,oFont  ,100)	//800
		oPrn:Say( 2790,1300,"CONTAD.: ___________ - CONFER.: ___________"                      			,oFont  ,100)	//800

	Endif

	oPrn:EndPage()
	
	//--------------------------------------------------------------------------------------------------------------------------------------

	WB1->(dbSkip()) // Avanca o ponteiro do registro no arquivo

EndDo

dbCloseArea("WB1")
dbSelectArea("SB1")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

oPrn:Preview()

If aReturn[5]==1
//	dbCommitAll()
//	SET PRINTER TO
//	OurSpool(wnrel)
//	oPrn:Print()
Endif

oPrn:End()

MS_FLUSH()

Return 

//	+------------------------------------------------------------------+
//	| Parametros do MSBAR                                              |
//	+------------------------------------------------------------------+
//	| 01 cTypeBar String com o tipo do codigo de barras                |
//	|    "EAN13","EAN8","UPCA" ,"SUP5"   ,"CODE128"                    |
//	|    "INT25","MAT25,"IND25","CODABAR","CODE3_9"                    |
//	| 02 nRow           Numero p/ Linha em centimentros                |
//	| 03 nCol           Numero p/ coluna em centimentros               |
//	| 04 cCode          String com o conteudo do codigo                |
//	| 05 oPr            Objeto Printer                                 |
//	| 06 lcheck         Se calcula o digito de controle                |
//	| 07 Cor            Numero da Cor, utilize a "common.ch"           | 
//	| 08 lHort          Se imprime na Horizontal                       |
//	| 09 nWidth         Numero p/ largura da barra em centimetros      |
//	| 10 nHeigth        Numero p/ Altura da barra em milimetros        |
//	| 11 lBanner        Se imprime o linha em baixo do codigo          |
//	| 12 cFont          String com o tipo de fonte                     |
//	| 13 cMode          String com o modo do codigo de barras CODE128  |
//	+------------------------------------------------------------------+