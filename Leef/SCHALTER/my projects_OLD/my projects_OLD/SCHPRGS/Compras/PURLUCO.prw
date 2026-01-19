#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPURLUCO   บ Autor ณ PRO_UPPER LTDA     บ Data ณ 15/JUN/2016 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio de Ultimas Compras                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PRO_UPPER LTDA.                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function PURLUCO

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cDesc1			:= "Este programa tem como objetivo imprimir relatorio "
Local cDesc2			:= "de acordo com os parametros informados pelo usuario."
Local cDesc3			:= "RELACAO DE ULTIMAS COMPRAS"
Local cPict				:= ""
Local titulo			:= "RELACAO DE ULTIMAS COMPRAS"
Local nLin				:= 80

Local Cabec1			:= "PRODUTO          DESCRICAO
Local Cabec2			:= "SER NF         ITEM  FORN   LOJA  NOME                                                                       QUANTIDADE       VLR UNIT      VLR TOTAL  EMISSAO NF
Local imprime			:= .T.
Local aOrd				:= {}
Private lEnd			:= .F.
Private lAbortPrint		:= .F.
Private CbTxt			:= ""
Private limite			:= 220
Private tamanho			:= "G"
Private nomeprog		:= "PURLUCO"
Private nTipo			:= 15
Private aReturn			:= { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey		:= 0
Private cPerg			:= "PURLUCO   "
Private cbtxt			:= Space(10)
Private cbcont			:= 00
Private CONTFL			:= 01
Private m_pag			:= 01
Private wnrel			:= "PURLUCO"

Private cString			:= "SD1"

dbSelectArea("SD1")
dbSetOrder(1)

pergunte(cPerg,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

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
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  15/06/16   บฑฑ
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

	Private _cQuery			:= ""
	Private _cProd			:= ""
	Private _nVlrMin		:= 999999.99
	Private _nVlrMax		:= 0
	Private _nVlrMed		:= 0
	Private _nVlrTot		:= 0
	Private _nVar			:= 0
	Private _nQtdNF			:= 0

	//Query para NFs

	If Select("TMP") <> 0
		TMP->(dbCloseArea())
	Endif

	_cQuery	:= ""
	
	_cQuery += "SELECT * FROM " + RetSQLName("SD1") + " SD1 " 
	_cQuery += "INNER JOIN " + RetSQLName("SF4") + " SF4 ON SF4.F4_CODIGO = SD1.D1_TES "
	_cQuery += "INNER JOIN " + RetSQLName("SA2") + " SA2 ON SA2.A2_COD = SD1.D1_FORNECE AND SA2.A2_LOJA = SD1.D1_LOJA "
	_cQuery	+= "INNER JOIN " + RetSQLName("SB1") + " SB1 ON SD1.D1_COD = SB1.B1_COD "

	_cQuery += "WHERE	SD1.D1_FILIAL = '" + xFilial("SD1") + "' "
	_cQuery += "AND		SF4.F4_FILIAL = '" + xFilial("SF4") + "' "
	_cQuery += "AND		SA2.A2_FILIAL = '" + xFilial("SA2") + "' "
	_cQuery += "AND		SB1.B1_FILIAL = '" + xFilial("SB1") + "' "
	_cQuery += "AND 	SD1.D_E_L_E_T_ = ' ' "
	_cQuery += "AND 	SF4.D_E_L_E_T_ = ' ' "
	_cQuery += "AND 	SA2.D_E_L_E_T_ = ' ' "
	_cQuery += "AND 	SB1.D_E_L_E_T_ = ' ' "
	
	_cQuery += "AND 	SD1.D1_FORNECE >= '" + MV_PAR01 + "' "
	_cQuery += "AND 	SD1.D1_FORNECE <= '" + MV_PAR02 + "' "

	_cQuery += "AND 	SD1.D1_LOJA >= '" + MV_PAR03 + "' "	
	_cQuery += "AND 	SD1.D1_LOJA <= '" + MV_PAR04 + "' "

	_cQuery += "AND 	SD1.D1_COD >= '" + MV_PAR05 + "' "
	_cQuery += "AND 	SD1.D1_COD <= '" + MV_PAR06 + "' "
	
	_cQuery += "AND 	SD1.D1_EMISSAO >= '" + dTos(MV_PAR07) + "' "	
	_cQuery += "AND 	SD1.D1_EMISSAO <= '" + dTos(MV_PAR08) + "' "

	_cQuery += "AND 	SD1.D1_TIPO = 'N' "
	_cQuery += "AND 	SF4.F4_ESTOQUE = 'S' "
	_cQuery += "AND 	SF4.F4_DUPLIC = 'S' "

//	_cQuery	+= "GROUP BY SD1.D1_COD, SD1.D1_EMISSAO, SD1.D1_ITEM "
	_cQuery	+= "ORDER BY SD1.D1_COD, SD1.D1_EMISSAO DESC, SD1.D1_ITEM "

	TCQUERY _cQuery NEW ALIAS "WK1"

	TCSetField("WK1","D1_EMISSAO","D",08,0)
	TCSetField("WK1","D1_QUANT","N",12,2)
	TCSetField("WK1","D1_VUNIT","N",16,6)
	TCSetField("WK1","D1_TOTAL","N",16,6)

	dbSelectArea("WK1")
	dbGoTop()

	If !Eof()

		_cProd	:= WK1->D1_COD

		Do While !Eof()
	
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			SetRegua(RecCount())

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Verifica o cancelamento pelo usuario...                             ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If lAbortPrint
				@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
				Exit
			Endif

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Impressao do cabecalho do relatorio. . .                            ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

			If nLin > 64
				nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin ++
			Endif

			//          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
			//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
			//PRODUTO          DESCRICAO
			//123456789012345  1234567890123456789012345678901234567890123456789012345678901234567890
			//SER NF         ITEM  FORN   LOJA  NOME                                                                       QUANTIDADE       VLR UNIT      VLR TOTAL  EMISSAO NF
			//123 123456789  1234  123456 1234  1234567890123456789012345678901234567890123456789012345678901234567890  99.999.999,99  99.999.999,99  99.999.999,99  DD/MM/AA

			@nLin,000 PSAY WK1->D1_COD
			@nLin,017 PSAY WK1->B1_DESC

			nLin ++

			If nLin > 64
				nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin ++
			Endif

			Do While !Eof() .and. _cProd == WK1->D1_COD		

				@nLin,000 PSAY WK1->D1_SERIE
				@nLin,004 PSAY WK1->D1_DOC
				@nLin,015 PSAY WK1->D1_ITEM
				@nLin,021 PSAY WK1->D1_FORNECE
				@nLin,028 PSAY WK1->D1_LOJA
				@nLin,034 PSAY WK1->A2_NOME
				@nLin,106 PSAY WK1->D1_QUANT	Picture ("@E 99,999,999.99")
				@nLin,121 PSAY WK1->D1_VUNIT	Picture ("@E 99,999,999.99")
				@nLin,136 PSAY WK1->D1_TOTAL	Picture ("@E 99,999,999.99")
				@nLin,151 PSAY WK1->D1_EMISSAO

				nLin ++ 

				If nLin > 64
					nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
					nLin ++
				Endif

				_nQtdNF	++
				_nVlrTot	+= WK1->D1_VUNIT

				If WK1->D1_VUNIT < _nVlrMin
					_nVlrMin		:= WK1->D1_VUNIT
				Endif
				
				If WK1->D1_VUNIT > _nVlrMax				
					_nVlrMax		:= WK1->D1_VUNIT
				Endif

				_nQtdNF	++
				_nVlrTot	+= WK1->D1_VUNIT

				dbSkip()
			
			EndDo

			_cProd	:= WK1->D1_COD

//			@nLin,106 PSAY _nVlrMin				Picture ("@E 99,999,999.99")
//			@nLin,121 PSAY _nVlrMax				Picture ("@E 99,999,999.99")
//			@nLin,136 PSAY _nVlrTot / _nQtdNF	Picture ("@E 99,999,999.99")
//			@nLin,151 PSAY _nVlrMax / _nVlrMin	Picture ("@E 99,999,999.99")
			
			_nVlrMax := _nQtdNF := _nVlrTot := 0
			_nVlrMin := 999999.99

			nLin ++
			nLin ++

			If nLin > 64
				nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin ++
			Endif

	//		dbSkip()

		EndDo

		dbCloseArea("WK1")
		dbSelectArea("SD1")

	Endif

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Finaliza a execucao do relatorio...                                 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	SET DEVICE TO SCREEN

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If aReturn[5]==1
		dbCommitAll()
		SET PRINTER TO
		OurSpool(wnrel)
	Endif

	MS_FLUSH()

Return