#include "rwmake.ch"

/*/{Protheus.doc} ML_IMPR
Rotina de Importacao das Passagens das Rodoviarias (Scx VA)
@author Stadtbus
@since 01/06/2007
@version 1.0
@table SX1,SZL,SZ7,SXB
/*/
User Function ML_IMPR()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_IMPR  ³ Autor ³     Jeferson Rech     ³ Data ³ Jun/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina de Importacao das Passagens das Rodoviarias (Scx VA)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Local cCadastro := "Atencao!!!  Importacao (Rodoviaria)"
Local aSays     := {}
Local aButtons  := {}
Local nOpca     := 0
Local lPerg     := .T.

Private c_ArqTxt   := ""

Private cPerg   := Padr("IMCONH",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.F.)      // Pergunta no SX1

AADD(aSays," ")
AADD(aSays,"  Este programa tem como objetivo gerar as Importacoes de dados     ")
AADD(aSays,"  dos bilhetes de passagem intermunicipal para o Sistema Microsiga."                           )
AADD(aSays," ")

AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca := If(( lPerg ) .And. _TudoOk() , 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }})
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa( { |lEnd| Continua() } )
Endif

Return(.T.)

Static Function Continua()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo texto                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_xCaminho := ""
_xVararq1 := Alltrim(_xCaminho+Trim(mv_par01))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia do arquivo                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File( _xVararq1 )
	MsgAlert("Arquivo " + _xVararq1 + " Nao Existe","Processamento Cancelado!")
	Return(nil)
Endif

_aEstru := {}
aadd(_aEstru,{'CAMPO','C',1000,0})
_cArq   := CriaTrab(_aEstru,.T.)
DbUseArea(.T.,,_cArq,'TRB',.T.,.F.)

Append From &_xVararq1 SDF

Processa({||_Importa()},"Importando arquivo ... " )

TRB->(DbCloseArea())
fErase(_cArq + '.dbf')

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Importacao                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _Importa()

//	Alterado em 23/03/2020 por Dario Jr. Motivo: Registrar Matrícula do Cobrador:
Local cCobrado	:=	""
//Fim da alteração em 23/03/2020 por Dario Jr. Motivo: Registrar Matrícula do Cobrador

_xCONT := 0

DbSelectArea("TRB")
DbGoTop()
ProcRegua(RecCount())
Do While !TRB->(Eof())
	IncProc("Atualizando informacoes ... ")
	_xserie	:=	""
	//	Alterado em 05/03/2020 por Dario Jr. Motivo: Registrar Cobrador:
	If mv_par02 == 3								// LAYOUT *.043	(*MNF - COBRADORES STADTBUS
		If Empty(SubStr(TRB->CAMPO,001,008))
			DbSelectArea("TRB")
			DbSkip()
			Loop
		Endif
		cCodRod	:=	"0000"	//	COBRADORES STADTBUS
		//	VERIFICA SÉRIES DO DOCUMENTO, SE ALGUMA SÉRIE NÃO EXISTE, INCLUI.
		If	SubStr(TRB->CAMPO,001,002)	=	"01"
			
			cSerOrig	:=	Alltrim(SubStr(TRB->CAMPO,004,013))
			If	Alltrim(SubStr(TRB->CAMPO,003,001))	=	"F"
				cTpEmis	:=	"A"
			Else
				cTpEmis	:=	"B"
			EndIf
			cNvSerie	:=	U_STLJX700('GERA_COD_SZL',cTpEmis,cCodRod)
			dbSelectArea("SZL")
			dbSetOrder(2)
			dbGoTop()
			If !dbSeek(xFilial("SZL") +	"1"	+ SubStr(cCodRod+Space(6),1,6) + SubStr(cSerOrig+Space(15),1,15) + cTpEmis)
				lIncSzl	:=	.T.
				RecLock("SZL",.T.)
					SZL->ZL_FILIAL	:=	xFilial("SZL")
					SZL->ZL_TPORIGE	:=	"1"
					SZL->ZL_CODRODO	:=	cCodRod
					SZL->ZL_DESCRIC	:=	"COBRADORES STADTBUS"
					SZL->ZL_TPEMISS	:=	cTpEmis
					SZL->ZL_SERIEOR	:=	cSerOrig
					SZL->ZL_SERIESI	:=	cNvSerie
					SZL->ZL_ESPECIE	:=	"BPE"
					SZL->ZL_DATAINI	:=	dDataBase
					SZL->ZL_STATUS	:=	"A"
				MsUnlock()
			EndIf
			DbSelectArea("TRB")
			DbSkip()
			Loop
		Endif
		
		If SubStr(TRB->CAMPO,001,002)<>"04"
			DbSelectArea("TRB")
			DbSkip()
			Loop
		Endif
		_xsituacao   := Iif(Empty(SubStr(TRB->CAMPO,003,001)),"N","C")	//SITUACAO DA PASSAGEM
		_xserie      := Alltrim(SubStr(TRB->CAMPO,005,003))				//SERIE
		If Empty(_xserie)
			Alert("Série não registrada - Informe o administrador do sistema:" +;
				Alltrim(SubStr(TRB->CAMPO,005,010)))
		EndIf
		_xnumero     := SubStr(TRB->CAMPO,592,09)                      //CODIGO NUMERO
		_xDTVEN      := Ctod(SubStr(TRB->CAMPO,021,02)+"/"+SubStr(TRB->CAMPO,023,02)+"/"+SubStr(TRB->CAMPO,025,04))
		_xDTVIA      := Ctod(SubStr(TRB->CAMPO,029,02)+"/"+SubStr(TRB->CAMPO,031,02)+"/"+SubStr(TRB->CAMPO,033,04))
		_dDtVend     := _xDTVEN                                        //DATA DA VENDA
		_dDtViag     := _xDTVIA                                        //DATA DA VIAGEM
		_xinici      := SubStr(TRB->CAMPO,041,02)+":"+SubStr(TRB->CAMPO,043,02)                      //HORA INICIAL
		_xpartd      := SubStr(TRB->CAMPO,041,02)+":"+SubStr(TRB->CAMPO,043,02)                      //HORA FINAL
		_xregis      := SubStr(TRB->CAMPO,041,02)+":"+SubStr(TRB->CAMPO,043,02)                      //HORA REGISTRADA
		_xcod_lin    := SubStr(TRB->CAMPO,045,04)                      //CODIGO DA LINHA
		_xmodalid    := "00"+SubStr(TRB->CAMPO,049,01)                 //MODALIDADE DA VIAGEM
		_xsentido    := SubStr(TRB->CAMPO,050,01)                      //SENTIDO DA LINHA
		_nQtdPas     := 1                                              //QUANTIDADE DE PASSAGENS
		_nValTar     := Val(SubStr(TRB->CAMPO,137,11))                 //VALOR DA TARIFA
		_nValSeg     := Val(SubStr(TRB->CAMPO,148,09))                 //VALOR DO SEGURO
		_nValTax     := Val(SubStr(TRB->CAMPO,157,09))                 //VALOR DA TAXA
		_nValPed     := Val(SubStr(TRB->CAMPO,166,09))                 //VALOR DO PEDAGIO
		_xcaracter   := "B"                                            //CARACTERISTICA DO BILHETE (B-Bilhete / E-Encomenda)
		_xpsg        := "P"                                            //PASSAGEM ( RODOVIARIA / PERCURSO)
		_xnro_doc    := Alltrim(SubStr(TRB->CAMPO,065,15))             //NUMERO DO DOCUMENTO
		_xtpisen     := "00"                                           //TP ISENCAO
		
		_xespecia    := SubStr(TRB->CAMPO,063,01)                      //ESPECIAL (ISENCAO)
		If Upper(_xespecia) == "C"  // Cortesia
			_xtpisen     := "00"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "A"  // Vale Transporte
			_xtpisen     := "04"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "M"  // Seguro Menor
			_xtpisen     := "00"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "N"  // Normal
			_xtpisen     := "00"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "P"  // Passe
			_xtpisen     := "01"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "Z"  // Passe Zero
			_xtpisen     := "02"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "D"  // Descontos
			_xtpisen     := "00"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "L"  // Aposentados
			_xtpisen     := "03"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "F"  // Deficientes Físicos
			_xtpisen     := "01"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "R"  // Requisicao
			_xtpisen     := "00"                                           //TP ISENCAO
		Else
			_xtpisen     := "00"                                           //TP ISENCAO
		Endif
		cChvBpe	:=	Alltrim(SubStr(TRB->CAMPO,567,44))             //CHAVE DO BPE
		//	Alterado em 23/03/2020 por Dario Jr. Motivo: Registrar Matrícula do Cobrador:
		cCobrado	:=	Alltrim(SubStr(TRB->CAMPO,563,04))             //IDENTIFICAÇÃO DO COBRADOR
		//Fim da alteração em 23/03/2020 por Dario Jr. Motivo: Registrar Matrícula do Cobrador
	Endif
	//Fim da alteração em 05/03/2020 por Dario Jr. Motivo: Registrar Cobrador
	//************************
	If mv_par02 == 1								// LAYOUT *.043	(*MNF - SANTA CRUZ DO SUL)
		If Empty(SubStr(TRB->CAMPO,001,008))
			DbSelectArea("TRB")
			DbSkip()
			Loop
		Endif
		cCodRod	:=	"0001"	//	RODOVIÁRIA DE SANTA CRUZ DO SUL (SX5 - Z4 - 0001)
		//	VERIFICA SÉRIES DO DOCUMENTO, SE ALGUMA SÉRIE NÃO EXISTE, INCLUI.
		If	SubStr(TRB->CAMPO,001,002)	=	"01"
			cSerOrig	:=	Alltrim(SubStr(TRB->CAMPO,004,008))
			If	Alltrim(SubStr(TRB->CAMPO,003,001))	=	"F"
				cTpEmis	:=	"A"
			Else
				cTpEmis	:=	"B"
			EndIf
			cNvSerie	:=	U_STLJX700('GERA_COD_SZL',cTpEmis,cCodRod)
			dbSelectArea("SZL")
			dbSetOrder(2)
			dbGoTop()
			If !dbSeek(xFilial("SZL") +	"1"	+ SubStr(cCodRod+Space(6),1,6) + SubStr(cSerOrig+Space(15),1,15) + cTpEmis)
				lIncSzl	:=	.T.
				RecLock("SZL",.T.)
					SZL->ZL_FILIAL	:=	xFilial("SZL")
					SZL->ZL_TPORIGE	:=	"1"
					SZL->ZL_CODRODO	:=	cCodRod
					SZL->ZL_DESCRIC	:=	"RODOV. STA. CRUZ DO SUL"
					SZL->ZL_TPEMISS	:=	cTpEmis
					SZL->ZL_SERIEOR	:=	cSerOrig
					SZL->ZL_SERIESI	:=	cNvSerie
					SZL->ZL_ESPECIE	:=	"BPE"
					SZL->ZL_DATAINI	:=	dDataBase
					SZL->ZL_STATUS	:=	"A"
				MsUnlock()
			EndIf
			DbSelectArea("TRB")
			DbSkip()
			Loop
		Endif
		
		If SubStr(TRB->CAMPO,001,002)<>"04"
			DbSelectArea("TRB")
			DbSkip()
			Loop
		Endif
		_xsituacao   := Iif(Empty(SubStr(TRB->CAMPO,003,001)),"N","C")	//SITUACAO DA PASSAGEM
		_xserie      := Alltrim(SubStr(TRB->CAMPO,005,003))				//SERIE
		If Empty(_xserie)
			Alert("Série não registrada - Informe o administrador do sistema:" +;
				Alltrim(SubStr(TRB->CAMPO,005,010)))
		EndIf
		_xnumero     := SubStr(TRB->CAMPO,592,09)                      //CODIGO NUMERO
		_xDTVEN      := Ctod(SubStr(TRB->CAMPO,021,02)+"/"+SubStr(TRB->CAMPO,023,02)+"/"+SubStr(TRB->CAMPO,025,04))
		_xDTVIA      := Ctod(SubStr(TRB->CAMPO,029,02)+"/"+SubStr(TRB->CAMPO,031,02)+"/"+SubStr(TRB->CAMPO,033,04))
		_dDtVend     := _xDTVEN                                        //DATA DA VENDA
		_dDtViag     := _xDTVIA                                        //DATA DA VIAGEM
		_xinici      := SubStr(TRB->CAMPO,041,02)+":"+SubStr(TRB->CAMPO,043,02)                      //HORA INICIAL
		_xpartd      := SubStr(TRB->CAMPO,041,02)+":"+SubStr(TRB->CAMPO,043,02)                      //HORA FINAL
		_xregis      := SubStr(TRB->CAMPO,041,02)+":"+SubStr(TRB->CAMPO,043,02)                      //HORA REGISTRADA
		_xcod_lin    := SubStr(TRB->CAMPO,045,04)                      //CODIGO DA LINHA
		_xmodalid    := "00"+SubStr(TRB->CAMPO,049,01)                 //MODALIDADE DA VIAGEM
		_xsentido    := SubStr(TRB->CAMPO,050,01)                      //SENTIDO DA LINHA
		_nQtdPas     := 1                                              //QUANTIDADE DE PASSAGENS
		_nValTar     := Val(SubStr(TRB->CAMPO,137,11))                 //VALOR DA TARIFA
		_nValSeg     := Val(SubStr(TRB->CAMPO,148,09))                 //VALOR DO SEGURO
		_nValTax     := Val(SubStr(TRB->CAMPO,157,09))                 //VALOR DA TAXA
		_nValPed     := Val(SubStr(TRB->CAMPO,166,09))                 //VALOR DO PEDAGIO
		_xcaracter   := "B"                                            //CARACTERISTICA DO BILHETE (B-Bilhete / E-Encomenda)
		_xpsg        := "R"                                            //PASSAGEM ( RODOVIARIA / PERCURSO)
		_xnro_doc    := Alltrim(SubStr(TRB->CAMPO,065,15))             //NUMERO DO DOCUMENTO
		_xtpisen     := "00"                                           //TP ISENCAO
		
		_xespecia    := SubStr(TRB->CAMPO,063,01)                      //ESPECIAL (ISENCAO)
		If Upper(_xespecia) == "C"  // Cortesia
			_xtpisen     := "00"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "V"  // Vale Transporte
			_xtpisen     := "04"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "M"  // Seguro Menor
			_xtpisen     := "00"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "N"  // Normal
			_xtpisen     := "00"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "P"  // Passe
			_xtpisen     := "01"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "Z"  // Passe Zero
			_xtpisen     := "02"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "D"  // Descontos
			_xtpisen     := "00"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "L"  // Aposentados
			_xtpisen     := "03"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "F"  // Deficientes Físicos
			_xtpisen     := "01"                                           //TP ISENCAO
		ElseIf Upper(_xespecia) == "R"  // Requisicao
			_xtpisen     := "00"                                           //TP ISENCAO
		Else
			_xtpisen     := "00"                                           //TP ISENCAO
		Endif
		//	Alterado em 03/09/2019 por Dario Jr. Motivo: Adequação para BPe:
		cChvBpe	:=	Alltrim(SubStr(TRB->CAMPO,567,44))             //CHAVE DO BPE
		//Fim da alteração em 03/09/2019 por Dario Jr. Motivo: Adequação para BPe:
		//	Alterado em 15/06/2021 por Dario Jr. Motivo: Tratamento de Código de Município:
		
	Endif
	//************************
	If mv_par02 == 2								// LAYOUT *.340	- Venâncio Aires
		If Empty(SubStr(TRB->CAMPO,001,08))
			DbSelectArea("TRB")
			DbSkip()
			Loop
		Endif
		cCodRod	:=	"0002"	//	RODOVIÁRIA DE VENÂNCIO AIRES (SX5 - Z4 - 0002)
		_xDTVEN      := Ctod(SubStr(TRB->CAMPO,014,02)+"/"+SubStr(TRB->CAMPO,016,02)+"/"+SubStr(TRB->CAMPO,018,02))
		_xDTVIA      := Ctod(SubStr(TRB->CAMPO,020,02)+"/"+SubStr(TRB->CAMPO,022,02)+"/"+SubStr(TRB->CAMPO,024,02))
		_xnumero     := SubStr(TRB->CAMPO,008,06)                      					//CODIGO NUMERO
		_xserie      := Alltrim(SubStr(TRB->CAMPO,003,05))             					//SERIE
		//	Define a série no sistema
		_xserie      := Posicione(	"SZL"							,;
									1								,;
									xFilial("SZL")					+;
									SubStr(cCodRod+Space(6),1,6)	+;
									SubStr(_xserie+Space(15),1,15)	,;
									"ZL_SERIESI")
		_dDtVend     := _xDTVEN                                        					//DATA DA VENDA
		_dDtViag     := _xDTVIA                                        					//DATA DA VIAGEM
		_xsituacao   := Iif(Empty(SubStr(TRB->CAMPO,001,01)),"N","C")                   //SITUACAO DA PASSAGEM
		_xcod_lin    := SubStr(TRB->CAMPO,031,04)                      					//CODIGO DA LINHA
		_xmodalid    := "00"+SubStr(TRB->CAMPO,035,01)                 					//MODALIDADE DA VIAGEM
		_xsentido    := SubStr(TRB->CAMPO,085,01)                      					//SENTIDO DA LINHA
		_nQtdPas     := 1                                              					//QUANTIDADE DE PASSAGENS
		_xespecia    := SubStr(TRB->CAMPO,046,01)                      					//ESPECIAL (ISENCAO)
		_nValTar     := Val(SubStr(TRB->CAMPO,047,09)+"."+SubStr(TRB->CAMPO,056,02))    //VALOR DA TARIFA
		_nValTax     := Val(SubStr(TRB->CAMPO,067,07)+"."+SubStr(TRB->CAMPO,074,02))    //VALOR DA TAXA
		_nValSeg     := Val(SubStr(TRB->CAMPO,058,07)+"."+SubStr(TRB->CAMPO,065,02))    //VALOR DO SEGURO
		_nValPed     := Val(SubStr(TRB->CAMPO,076,07)+"."+SubStr(TRB->CAMPO,083,02))    //VALOR DO PEDAGIO
		_xinici      := SubStr(TRB->CAMPO,026,02)+":"+SubStr(TRB->CAMPO,028,02)         //HORA INICIAL
		_xpartd      := SubStr(TRB->CAMPO,026,02)+":"+SubStr(TRB->CAMPO,028,02)         //HORA FINAL
		_xregis      := SubStr(TRB->CAMPO,026,02)+":"+SubStr(TRB->CAMPO,028,02)         //HORA REGISTRADA
		_xcaracter   := "B"                                        						//CARACTERISTICA DO BILHETE (B-Bilhete / E-Encomenda)
		_xpsg        := "R"                                     				        //PASSAGEM ( RODOVIARIA / PERCURSO)
		_xnro_doc    := ""                                          				    //NUMERO DO DOCUMENTO
		_xtpisen     := "00"                                        				    //TP ISENCAO
		If Upper(_xespecia) == "V"  													// Vale Transporte
			_xtpisen     := "04"                                           				//TP ISENCAO
		ElseIf Upper(_xespecia) == "N"  													// Normal
			_xtpisen     := "00"                                           				//TP ISENCAO
		ElseIf Upper(_xespecia) == "F"  													// Deficiente Físico
			_xtpisen     := "01"                                           				//TP ISENCAO
		ElseIf Upper(_xespecia) == "L" 	 													// Aposentados
			_xtpisen     := "03"                                  			            //TP ISENCAO
		Else
			_xtpisen     := "00"                                           				//TP ISENCAO
		Endif
		//	Alterado em 03/09/2019 por Dario Jr. Motivo: Adequação para BPe:
		cChvBpe	:=	Alltrim(SubStr(TRB->CAMPO,567,44))             //CHAVE DO BPE
		//Fim da alteração em 03/09/2019 por Dario Jr. Motivo: Adequação para BPe:
	Endif
	//************************
	_nNumDe  := _xNUMERO
	_nNumAte := _xNUMERO	
	
	//TOTAL DO VALOR DAS PASSAGENS
	_nTotPas := (_nValTar * _nQtdPas) + _nValSeg + _nValPed + _nValTax
	
	// Garante para nao importar registros em branco
	If _nNumDe <> Repl("0",9)
		
		//GRAVA NA TABELA AS INFORMACOES IMPORTADAS
		DbSelectArea("SZ7")
		DbSetOrder(3)
		If !DbSeek( xFilial( "SZ7" )+_xserie+_nNumDe )
			RecLock("SZ7",.T.)
			_xcod        := GetSxeNum("SZ7","Z7_COD")         //SEQUENCIAL
		Else
			RecLock("SZ7",.F.)
			_xcod        := sz7->z7_cod
		Endif
		sz7->z7_filial  := xFilial("SZ7")
		sz7->z7_cod     := _xcod                              //CODIGO NUMERO
		sz7->z7_serie   := _xserie                            //SERIE
		sz7->z7_data    := _dDtVend                           //DATA DA VENDA
		sz7->z7_dtviag  := _dDtViag                           //DATA DA VIAGEM
		sz7->z7_ini     := _nNumDe 							   //NUMERO DE
		sz7->z7_fin     := _nNumAte							   //NUMERO ATE
		sz7->z7_sit     := _xsituacao                         //SITUACAO DA PASSAGEM
		sz7->z7_linha   := _xcod_lin                          //CODIGO DA LINHA
		sz7->z7_modalid := _xmodalid                          //MODALIDADE DA VIAGEM
		sz7->z7_sentido := _xsentido                          //SENTIDO DA LINHA
		sz7->z7_quant   := _nQtdPas                           //QUANTIDADE DE PASSAGENS
		sz7->z7_tarifa  := _nValTar                           //VALOR DA TARIFA
		sz7->z7_taxa    := _nValTax                           //VALOR DA TAXA
		sz7->z7_seguro  := _nValSeg                           //VALOR DO SEGURO
		sz7->z7_pedagio := _nValPed                           //VALOR DO PEDAGIO
		sz7->z7_hrini   := _xinici                            //HORA INICIAL
		sz7->z7_hrfin   := _xpartd                            //HORA FINAL
		sz7->z7_hrreg   := _xregis                            //HORA REGISTRADA
		sz7->z7_tpmov   := _xcaracter                         //CARACTERISTICA DO BILHETE (B-Bilhete / E-Encomenda)
		sz7->z7_ndocpg  := _xnro_doc                          //NUMERO DO DOCUMENTO
		sz7->z7_totpsg  := _nTotPas                           //VALOR TOTAL DA PASSAGEM
		sz7->z7_total   := _nTotPas                           //VALOR TOTAL DA VENDA
		sz7->z7_psg     := _xpsg                              //PASSAGEM ( RODOVIARIA / PERCURSO)
		sz7->z7_tpisen  := _xtpisen                           //TIPO DE ISENCAO 00-Nao isento
		//	Alterado em 03/09/2019 por Dario Jr. Motivo: Adequação para BPe:
		SZ7->Z7_CHVBPE	:=	cChvBpe				             //CHAVE DO BPE
		//Fim da alteração em 03/09/2019 por Dario Jr. Motivo: Adequação para BPe
		//	Alterado em 23/03/2020 por Dario Jr. Motivo: Registrar Cobrador:
		dbSelectArea("SZ2")
		dbSetOrder(2)
		dbGoTop()
		If dbSeek(xFilial("SZ2") + cCobrado,.F.)
			If	SZ2->Z2_CDRODOS	=	cCobrado
				SZ7->Z7_COBRADO	:=	SZ2->Z2_MAT							//IDENTIFICAÇÃO DO COBRADOR
			Else
				SZ7->Z7_COBRADO	:=	cCobrado							//IDENTIFICAÇÃO DO COBRADOR
			EndIf
		Else
			SZ7->Z7_COBRADO	:=	cCobrado							//IDENTIFICAÇÃO DO COBRADOR
		EndIf
		//Fim da alteração em 23/03/2020 por Dario Jr. Motivo: Registrar Cobrador
		MsUnlock("SZ7")
		
		Do While ( __lSx8 )
			ConfirmSX8()
		EndDo
	Endif

	_xCONT += 1	
	DbSelectArea("TRB")
	DbSkip()
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna Indice Principal                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SZ7")
RetIndex("SZ7")

If _xCONT > 0
	MsgInfo("Foram importadas: "+Transf( ( _xCONT),"@E 999999" )+" Registros.","Importacao concluida!")
Endif

// Fim
Return(nil)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()

cAlias := Alias()
aRegs  := {}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
Aadd(aRegs,{cPerg,"01","Arquivo a Importar  ?","","","mv_ch1","C",99,0,0,"G","","mv_par01",""      ,"","","","",""      ,"","","","",""     ,"","","","","","","","","","","","","","TXT","","S"})
Aadd(aRegs,{cPerg,"02","Layout              ?","","","mv_ch2","N",01,0,0,"C","","mv_par02","D*.043","","","","","&*.340","","","","","*.MNF","","","","","","","","","","","","","",""   ,"","" })

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	If !DbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j<=Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

_AtuSXB()

DbSelectArea(cAlias)
Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida o TudoOk do Processamento                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _TudoOk()

Local _aArea    := GetArea()
Local _lRet     := .T.

RestArea(_aArea)
Return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ _AtuSXB      ³Autor ³   Jeferson Rech      ³Data³ Mai/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SXB                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _AtuSXB()

Local aSaveArea := GetArea()
Local aGrava    := {}
Local aCpoGrava := {    "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI","XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }
Local nCpoGrava
Local nGrava
Local cChave    := Padr('TXT',Len(SXB->XB_ALIAS))

DbSelectArea("SXB")
DbSetOrder(1)
If !MsSeek(cChave+'1'+'01'+'RE')
	aGrava := { 	{ "1", "01", "RE", "Selecione o arquivo", "", "", "SX5" },;
	{ "2", "01", "01","" ,"" , "" ,"U__PathTxt()"},;
	{ "5", "01", "01", "", "", "", "U__ArqTxt()" }}
	
	For nGrava := 1 To Len(aGrava)
		Reclock("SXB",.T.)
		SXB->XB_ALIAS := cChave
		For nCpoGrava := 1 To Len(aCpoGrava)
			If Len(aGrava[nGrava]) >= nCpoGrava		// Nao precisa descrever todos os itens na matriz
				Replace &(aCpoGrava[nCpoGrava]) With aGrava[nGrava][nCpoGrava]
			Endif
		Next
		MsUnlock()
	Next
EndIf

RestArea(aSaveArea)
Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ _PathTxt     ³ Autor ³     Jeferson Rech     ³ Data ³ Mai/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Usado no SXB (XB_ALIAS= "TXT") para buscar um determinado arq. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Siga                                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function _PathTxt()

Local cType := ""
cType +=  "SantaCruz (D*.043)         | D*.043| "
cType +=  "SantaCruz (D*.340)         | D*.340| "
cType +=  "VenâncioAires (&*.340)     | &*.340| "
//cType +=  "GeneralCâmara (*.MNF)      | GEC*.txt | "
cType +=  "GeneralCâmara (D*.340)     | D*.340| "
cType +=  "Charqueadas (*.TXT)        | 003*.txt | "
cType +=  "S. Gerônimo (*.TXT)        | 003*.txt | "

c_ArqTxt := cGetFile(cType, ("Selecione o arquivo:") )
Return !Empty(c_ArqTxt)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ _ArqTxt      ³ Autor ³     Jeferson Rech     ³ Data ³ Mai/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Usado no SXB (XB_ALIAS= "TXT") para buscar um determinado arq. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Siga                                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function _ArqTxt()
Return(c_ArqTxt)
