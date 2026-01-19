#Include "Protheus.ch"
#Include "RwMake.ch"
#Include "TbiConn.ch"
#INCLUDE "FWCOMMAND.CH"
#Include "TopConn.ch"

#Define STR_PULA    Chr(13)+Chr(10)

//-------------------------------------------------------------------
/*/{Protheus.doc} 
  Importação de Pedido de Venda COMFICA
@author  Henrique Martins
@since   date
@version version
/*/
//-------------------------------------------------------------------
User Function CFFATA01()

	Local cfile := "Pedido_totvs_salvo.CSV"
	Local cDirArq := ""

	RpcSetEnv("01", "01")

	cDirArq := GetMV("ZZ_DIRARQ1",,"C:\Users\hrerm\OneDrive\Área de Trabalho\PDF AUTOMATE\")
	//cDirArq := "C:\Users\hrerm\OneDrive\Área de Trabalho\PDF AUTOMATE\"

	cfile := cDirArq+cfile

	Processa( { || _ProcArq( alltrim( cfile )  ) }, "Montando a leitura", "Aguarde" )


Return

/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±³funcion   ³ _ProcArq ³ autor ³  Henrique Martins     ³ data ³15/04/24  ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³descrip.  ³ leitura de arquivo .csv e importação do Iventário p/ sis-  ³±±
	±±³          ³ tema microsiga, lenvando em conta parametros definidos pelo³±±
	±±³          ³ cliente													  				  ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³ uso      ³ generico                                                   ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³parametros³                                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function _ProcArq(cfile)
	Local _aDados   := {}
	Local    _cCodPr := ""
	Local    _cDocInv:= ""
	Local    _I := 0

	Private  _aErros   := {}
	Private aLogDet    := {}
	Private aLogTitle	:= {}
	Private  _cErros   := ''
	Private  nQTErro   := 0
// LOG DE ERROS     10         17                  16                 07        10           10           8          15
	Aadd( _aErros, { 'COLUNA 01       ','DESCRICAO COLUNA 01            ','DESCRICAO DO ERRO                    ' })
	Aadd( _aErros, { '=-=-=-----------','=-=-==-=-----------------------','=-=-=-=------------------------------' })

//Efetuando Abertura do Arquivo Csv
	Ft_FUse( cFile )
	ProcRegua( Ft_FLastRec() )
	FT_FGOTOP()

	_nCont := 1
	While !FT_FEOF()

		Incproc("Analisando dados ... ")

		// Lendo a linha
		_cLinha := FT_FREADLN()

		_cLinha := STRTRAN(_cLinha,'"','')

		// Separando a linha do arquivo em array
		AADD( _aDados,Separa(_cLinha,";",.T.))

		// Próximo Registro
		FT_FSKIP()
		_nCont++

	Enddo

// Fechando o arquivo binário
	FT_FUSE()

	_nReg := 0

	IF _nCont > 0

		//Processa( {|| LerCSV( _aDados, _nReg ) },  "Lendo Arquivo e gerando os Pedidos de Venda... ", "Aguarde" )
		aLogDet := LerCSV( _aDados, _nReg )

	Endif

	IF nQtERRO > 0
		For _I := 1 TO LEN(_aErros)
			_cErros += PADL(_aErros[_i][1],06) + '|' + PADL(_aErros[_i][2],15) + '|' + PADL(_aErros[_i][3],40) + '|' + CRLF
		Next

		EECVIEW( _cErros )
	ENDIF
	If !isBlind()
		IF Len(aLogDet) > 0
			IF msgyesno("Importação Finalizada. Deseja Imprimir o Log ?")

				fMakeLog(	{ aLOGDET }			          ,;	//Array que contem os Detalhes de Ocorrencia de Log
				aLOGTITLE             ,;	//Array que contem os Titulos de Acordo com as Ocorrencias
				NIL			          ,;	//Pergunte a Ser Listado
				.T.			          ,;	//Se Havera "Display" de Tela
				CriaTrab( NIL , .F. ) ,;	//Nome Alternativo do Log
				oEmToAnsi("LOG DE OCORRENCIAS IMPORTAÇÂO PEDIDOS")		,;	//Titulo Alternativo do Log
				"M"																			,;	//Tamanho Vertical do Relatorio de Log ("P","M","G")
				"P"																			,;	//Orientacao do Relatorio ("P" Retrato ou "L" Paisagem )
				NIL																			,;	//Array com a Mesma Estrutura do aReturn
				.F.																	   	     ;	//Se deve Manter ( Adicionar ) no Novo Log o Log Anterior
				)
			Endif
		Endif
	EndIf
Return

Static Function LerCSV( _aDadosNew, _nReg )

	//Local nTamFile, nTamLin, cBuffer, nBtLidos, _lint, _ultlint
	//Local coluna     := {}
	//Local oOk   := LoadBitmap(GetResources(),"LBOK")
	//Local oNo   := LoadBitmap(GetResources(),"LBNO")
	//Local oBmp
	//Local oLbx
	Local nX     := 0
	Local nXi    := 0
	Local nXa    := 0
	Local i      := 0
	Local nQtdDados := 0
	Local _cQuery1 := ""
	Local _cQuery2 := ""
	Local _lInsert := .T.

	Private _aDiver     := {}
	Private aHeader     := {}
	Private aItens      := {}
	Private aLine       := {}
	Private aPedidos    := {}
	Private aDescItm    := {}
	Private aDescI12    := {}
	Private _aDados     := {}
	Private nAtual := 0
	Private nTotal := 0
	Private aLogDet := {}

	Private lProcessa := .T.
	Private lImpCab   := .T.

	Private _cProduto := ""
	Private _cNaturez := "10101"
	Private _cRecIss  := '2'
	Private _dVencto
	Private _cObs     := ""
	Private _cEstP    := ""
	Private _cMunP    := ""
	Private _Ccusto   := ""
	Private _ItemCta  := ""
	Private _cNumCtr  := ""
	Private _cDescPro := ""
	Private _cUnitObs := ""
	Private _cVlrObs  := ""
	Private _cDescNat := ""
	Private _cCodMun  := ""
	Private _cDescItem := ""
	Private _cPedido   := ""
	Private _cQtdObs   := ""
	Private _cVlrUobs  := ""
	Private _nVlrTot   := 0
	Private _nVTotPl   := 0
	Private _nQtdNf    := 0
// Array com os dados a serem enviados pela MsExecAuto() para gravação automática da capa do bem 

	//ProcRegua( _nReg )
// Incluindo itens

	nQtdDados := Len(_aDadosNew)

	If nQtdDados > 1 // Se o excel tiver informações //

		If Alltrim(UPPER(_aDadosNew[2][1])) == "LIGGA" // PLANILHA LIGGA

			For i := 2 to Len(_aDadosNew)
				Aadd(_aDados,_aDadosNew[i])
			Next i++

			//Asort(_aDados)

			For nX := 1 to Len(_aDados)

				_cCgcCli   := STRTRAN(Alltrim(_aDados[nX][02]),'.','')
				_cCgcCli   := STRTRAN(_cCgcCli,'-','')
				_cCgcCli   := STRTRAN(_cCgcCli,'/','')

				DbSelectArea("SA1")
				SA1->(DbSetORder(3))
				If !(SA1->(DbSeek(xFilial("SA1")+PadR(_cCgcCli, tamsx3('A1_CGC') [1]))))
					AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cCgcCli+" - "+"Cliente não cadastrado!")
					_lInsert := .F.
					Loop
				else

					_cCodCli   := SA1->A1_COD
					_cCliLoj   := SA1->A1_LOJA

				EndIf

				_dVencto  := DDATABASE + 45
				_cPedido  := Alltrim(_aDados[nX][13])

				_nQtdVen := 1
				_nVlrUnit  := strtran(_aDados[nX][05],'R$','')
				_nVlrUnit  := strtran(_nVlrUnit,'.','')
				_nVlrUnit  := strtran(_nVlrUnit,',','.')
				_nVlrTot   := val(_nVlrUnit)

				_cProduto := Alltrim(_aDados[nX][07])
				_cNumCtr  := Alltrim(_aDados[nX][08])
				_Ccusto   := Alltrim(_aDados[nX][06])

				_cNaturez := "10101"
				_cMunP    := UPPER(Alltrim(_aDados[nX][03]))
				_cEstP    := UPPER(Alltrim(_aDados[nX][04]))
				_cDescNat := "07.02 - SERVICOS DE INSTALACAO DE REDES DE TELECOMUNICACOES"

				// Busca Item Contábil

				_cQuery1 := " SELECT CTD_ITEM, CTD_DESC01 FROM " + RetSqlName("CTD") + " CTD "
				_cQuery1 += " WHERE     CTD_DESC01   LIKE '%"+UPPER(FWNoAccent(Alltrim(_aDados[nX][03]))+'-'+_cEstP)+"%' "
				_cQuery1 += " AND CTD_CLASSE = '2' AND CTD.D_E_L_E_T_ <> '*' "

				TCQUERY _cQuery1 NEW ALIAS "QRYCTD"

				If QRYCTD->(!Eof())

					_ItemCta  := QRYCTD->CTD_ITEM
					_cDescItem := QRYCTD->CTD_DESC01

				EndIf

				// Busca o código do municipio tabela IBGE //

				_cQuery2 := " SELECT CC2_CODMUN FROM " + RetSqlName("CC2") + " CC2 "
				_cQuery2 += " WHERE CC2_EST = '"+_cEstP+"' AND CC2_MUN LIKE '%"+UPPER(FWNoAccent(Alltrim(_aDados[nX][03])))+"%' "
				_cQuery2 += " AND CC2.D_E_L_E_T_ <> '*' "

				TCQUERY _cQuery2 NEW ALIAS "QRYCC2"

				If QRYCC2->(!Eof())

					_cCodMun  := QRYCC2->CC2_CODMUN

				EndIf

				If Alltrim(_cNaturez) == "10101"
					_cRecIss := "1"
				Else
					_cRecIss := "2"
				EndIf

				_cCusteio := IIF(EMPTY(_aDados[nX][17]),'INVESTIMENTO: ' + ALLTRIM(_aDados[nX][18]),'CUSTEIO: ' + AllTrim(_aDados[nX][17]))

				_cObs := ''+_cDescNat+'' + STR_PULA
				_cObs += 'CONTRATO: '          + Alltrim(_cNumCtr) +'' + STR_PULA
				_cObs += 'LOTE: '              + Alltrim(_aDados[nX][09]) +'' + STR_PULA
				_cObs += 'CONTRATADA: '        + Alltrim(_aDados[nX][10]) +'' + STR_PULA
				_cObs += 'TIPO DE BOLETIM: '   + Alltrim(_aDados[nX][11]) +'' + STR_PULA
				_cObs += 'MES/ANO REFERENCIA: '+ Alltrim(_aDados[nX][12]) +'' + STR_PULA
				_cObs += 'BOLETIM NUMERO: '    + Alltrim(_aDados[nX][13]) +'' + STR_PULA
				_cObs += 'PERIODO DE MEDICAO: '+ Alltrim(_aDados[nX][14]) +'' + STR_PULA
				_cObs += 'DESCRICAO DO BOLETIM: '+ Alltrim(_aDados[nX][15]) +'' + STR_PULA
				_cObs += 'OBSERVACAO: '+ Alltrim(_aDados[nX][16]) +' ' + STR_PULA
				_cObs += ''+ _cCusteio + ''+ STR_PULA
				_cObs += 'VALOR TOTAL DO PEDIDO: ' +Alltrim(_aDados[nX][05])+ ''+ STR_PULA
				_cObs += 'RETENCAO SEGURIDADE SOCIAL DE 3,5 % INSS LEI 12,546/2011 ART, 7 6 E ART 85,' + STR_PULA

				// Adiciona em um Array para geração dos pedidos //
				Aadd(aPedidos,{_cPedido,_cProduto,_nQtdVen,_nVlrTot,_cCodCli,_cCliLoj,_cObs,_cRecIss,_cNaturez,_cEstP,_cCodMun,_Ccusto,_ItemCta,_dVencto,_cDescItem,_cNumCtr})

				_lInsert := .T.

				QRYCTD->(Dbclosearea())
				QRYCC2->(Dbclosearea())
				SA1->(Dbclosearea())

			Next nX++

		ElseIf Alltrim(UPPER(_aDadosNew[2][1])) == "I-SYSTEMS" // PLANILHA I-SYSTEMS

			For i := 2 to Len(_aDadosNew)
				Aadd(_aDados,_aDadosNew[i])
			Next i++

			//Asort(_aDados)

			For nX := 1 to Len(_aDados)

				_cCgcCli   := STRTRAN(Alltrim(_aDados[nX][02]),'.','')
				_cCgcCli   := STRTRAN(_cCgcCli,'-','')
				_cCgcCli   := STRTRAN(_cCgcCli,'/','')

				DbSelectArea("SA1")
				SA1->(DbSetORder(3))
				If !(SA1->(DbSeek(xFilial("SA1")+PadR(_cCgcCli, tamsx3('A1_CGC') [1]))))
					AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cCgcCli+" - "+"Cliente não cadastrado!")
					_lInsert := .F.
					Loop
				else

					_cCodCli   := SA1->A1_COD
					_cCliLoj   := SA1->A1_LOJA

				EndIf

				_dVencto  := DDATABASE + 15
				_cPedido  := Alltrim(_aDados[nX][07])

				_nQtdVen := 1
				_nVlrUnit  := strtran(_aDados[nX][11],'R$','')
				_nVlrUnit  := strtran(_nVlrUnit,'.','')
				_nVlrUnit  := strtran(_nVlrUnit,',','.')
				_nVlrTot   := round(val(_nVlrUnit),2)

				_cProduto := Alltrim(_aDados[nX][06])
				_cNumCtr  := ""
				_Ccusto   := Alltrim(_aDados[nX][05])

				_cMunP    := UPPER(Alltrim(_aDados[nX][03]))
				_cEstP    := UPPER(Alltrim(_aDados[nX][04]))

				// Busca Item Contábil

				_cQuery1 := " SELECT CTD_ITEM, CTD_DESC01 FROM " + RetSqlName("CTD") + " CTD "
				_cQuery1 += " WHERE     CTD_DESC01   LIKE '%"+UPPER(FWNoAccent(Alltrim(_aDados[nX][03]))+'-'+_cEstP)+"%' "
				_cQuery1 += " AND CTD_CLASSE = '2' AND CTD.D_E_L_E_T_ <> '*' "

				TCQUERY _cQuery1 NEW ALIAS "QRYCTD"

				If QRYCTD->(!Eof())

					_ItemCta  := QRYCTD->CTD_ITEM
					_cDescItem := QRYCTD->CTD_DESC01

				EndIf

				// Busca o código do municipio tabela IBGE //

				_cQuery2 := " SELECT CC2_CODMUN FROM " + RetSqlName("CC2") + " CC2 "
				_cQuery2 += " WHERE CC2_EST = '"+_cEstP+"' AND CC2_MUN LIKE '%"+UPPER(FWNoAccent(Alltrim(_aDados[nX][03])))+"%' "
				_cQuery2 += " AND CC2.D_E_L_E_T_ <> '*' "

				TCQUERY _cQuery2 NEW ALIAS "QRYCC2"

				If QRYCC2->(!Eof())

					_cCodMun  := QRYCC2->CC2_CODMUN

				EndIf

				nPos := At(".", strtran(_aDados[nX][09],',','.'))
				_nVlr2 := alltrim(strtran(_aDados[nX][10],'R$',''))
				nPosU := At(".", Alltrim(strtran(_nVlr2,',','.')))
				_cQtdObs := IIF(nPos > 0, strzero(val(strtran(_aDados[nX][09],',','.')),Len(_aDados[nX][09])+3,4),_aDados[nX][09]+'.0000')

				If nPosU > 0

					_cVlrUobs := strzero(val(strtran(_nVlr2,',','.')),nPosU+4,4)

				Else

					_cVlrUobs := alltrim(str(val(strtran(_nVlr2,',','.'))))

				EndIf

				If _cProduto == "SVP0001"

					_cDescNat := "07.01.07 - OUTRAS ENGENHARIA"
					_Ccusto   := "11091"
					_cNaturez := "10102"

					_cObs := ''+_cDescNat+'' + STR_PULA
					_cObs += 'CODIGO DE SERVICO 07.01 DA LEI 116/03 ' + STR_PULA
					_cObs += 'ALIQUOTA ISS 5%' + STR_PULA
					_cObs += 'ALIQUOTA PIS 0,65%' + STR_PULA
					_cObs += 'ALIQUOTA COFINS 3,00%' + STR_PULA
					_cObs += 'ALIQUOTA CSLL 1,00%' + STR_PULA
					_cObs += 'ALIQUOTA IRRF 1,5%' + STR_PULA
					_cObs += 'ALIQUOTA INSS 0% ' + STR_PULA
					_cObs += 'PEDIDO DE COMPRA: '   + Alltrim(_aDados[nX][07]) +'' + STR_PULA
					_cObs += 'ITEM DO PEDIDO DE COMPRA: '+ Alltrim(_aDados[nX][08]) +'' + STR_PULA
					_cObs += 'QUANTIDADE: '    + Alltrim(_cQtdObs) +' ' + STR_PULA
					_cObs += 'VALOR UNITARIO: '+ Alltrim(_cVlrUobs) +' ' + STR_PULA
					_cObs += 'VALOR SERVICO ITEM: '+ Alltrim(_aDados[nX][11]) +'' + STR_PULA
					_cObs += ''+Alltrim(_aDados[nX][12])+'' + STR_PULA
					_cObs += 'VALOR TOTAL DO PEDIDO: '+ Alltrim(_aDados[nX][11]) +'' + STR_PULA
					_cObs += 'O ISS SERA RECOLHIDO NO MUNICIPIO DE CAJAMAR PELA ALIQUOTA DE 4.00%' + STR_PULA

				Elseif _cProduto == "SVP0019"

					_cDescNat := "14.01.01 - LUBRIF D MAQ. APARELH E EQUIPAM"
					_cNaturez := "10109"

					_cObs := ''+_cDescNat+'' + STR_PULA
					_cObs += 'CODIGO DE SERVICO 14.01 DA LEI 116/03 ' + STR_PULA
					_cObs += 'ALIQUOTA ISS 2,00%' + STR_PULA
					_cObs += 'ALIQUOTA PIS 0,65%' + STR_PULA
					_cObs += 'ALIQUOTA COFINS 3,00%' + STR_PULA
					_cObs += 'ALIQUOTA CSLL 1,00%' + STR_PULA
					_cObs += 'PEDIDO DE COMPRA: '   + Alltrim(_aDados[nX][07]) +'' + STR_PULA
					_cObs += 'ITEM DO PEDIDO DE COMPRA: '+ Alltrim(_aDados[nX][08]) +'' + STR_PULA
					_cObs += 'QUANTIDADE: '    + Alltrim(_cQtdObs) +' ' + STR_PULA
					_cObs += 'VALOR UNITARIO: '+ Alltrim(_cVlrUobs) +' ' + STR_PULA
					_cObs += 'VALOR SERVICO ITEM: '+ Alltrim(_aDados[nX][11]) +'' + STR_PULA
					_cObs += ''+Alltrim(_aDados[nX][12])+'' + STR_PULA
					_cObs += ''+_cMunP + '-' + _cEstP+'' + STR_PULA
					_cObs += 'O ISS SERA RECOLHIDO NO MUNICIPIO DE CAJAMAR PELA ALIQUOTA DE 2.00%' + STR_PULA

				Else

					_cDescNat := "07.02.08 - EXECUÇÃO DE OBRAS DE TELECOMUNICAÇÕES"
					_cNaturez := "10101"

					_cObs := ''+_cDescNat+'' + STR_PULA
					_cObs += 'CODIGO DE SERVICO 07.02 DA LEI 116/03 ' + STR_PULA
					_cObs += 'ALIQUOTA ISS ' + Alltrim(_aDados[nX][13]) +' ' + STR_PULA
					_cObs += 'ALIQUOTA INSS ' + Alltrim(_aDados[nX][14]) +' ' + STR_PULA
					_cObs += 'PEDIDO DE COMPRA: '   + Alltrim(_aDados[nX][07]) +' ' + STR_PULA
					_cObs += 'ITEM DO PEDIDO DE COMPRA: '+ Alltrim(_aDados[nX][08]) +' ' + STR_PULA
					_cObs += 'QUANTIDADE: '    + Alltrim(_cQtdObs) +' ' + STR_PULA
					_cObs += 'VALOR UNITARIO: '+ Alltrim(_cVlrUobs) +' ' + STR_PULA
					_cObs += 'VALOR SERVICO ITEM: '+ Alltrim(_aDados[nX][11]) +'' + STR_PULA
					_cObs += ''+Alltrim(_aDados[nX][12])+'' + STR_PULA
					_cObs += ''+_cMunP+' - '+_cEstP+'' + STR_PULA
					_cObs += 'BASE DE CALCULO DE INSS: '+ Alltrim(_aDados[nX][11]) +'' + STR_PULA
					_cObs += 'O ISS SERA RECOLHIDO PELO TOMADOR NO MUNICIPIO DE '+_cMunP+'' + STR_PULA
					_cObs += 'RETENCAO SEGURIDADE SOCIAL DE 3,5% INSS LEI 12.546/2011 ART. 7º 6º E AT 8º 5º' + STR_PULA

				EndIf

				If Alltrim(_cNaturez) == "10101"
					_cRecIss := "1"
				Else
					_cRecIss := "2"
				EndIf

				// Adiciona em um Array para geração dos pedidos //
				Aadd(aPedidos,{_cPedido,_cProduto,_nQtdVen,_nVlrTot,_cCodCli,_cCliLoj,_cObs,_cRecIss,_cNaturez,_cEstP,_cCodMun,_Ccusto,_ItemCta,_dVencto,_cDescItem,_cNumCtr})

				_lInsert := .T.

				QRYCTD->(Dbclosearea())
				QRYCC2->(Dbclosearea())
				SA1->(Dbclosearea())

			Next nX++

		ElseIf Alltrim(UPPER(_aDadosNew[2][1])) == "FIBRASIL" // PLANILHA FIBRASIL

			For i := 2 to Len(_aDadosNew)
				Aadd(_aDados,_aDadosNew[i])
			Next i++

			//Asort(_aDados)

			For nX := 1 to Len(_aDados)

				_cCgcCli   := STRTRAN(Alltrim(_aDados[nX][02]),'.','')
				_cCgcCli   := STRTRAN(_cCgcCli,'-','')
				_cCgcCli   := STRTRAN(_cCgcCli,'/','')

				DbSelectArea("SA1")
				SA1->(DbSetORder(3))
				If !(SA1->(DbSeek(xFilial("SA1")+PadR(_cCgcCli, tamsx3('A1_CGC') [1]))))
					AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cCgcCli+" - "+"Cliente não cadastrado!")
					_lInsert := .F.
					Loop
				else

					_cCodCli   := SA1->A1_COD
					_cCliLoj   := SA1->A1_LOJA

				EndIf

				_dVencto  := DDATABASE + 75
				_cPedido  := PadL(Alltrim(_aDados[nX][09]), 6, '0')

				_nQtdVen := 1
				_nVlrUnit  := strtran(_aDados[nX][13],'R$','')
				_nVlrUnit  := strtran(_nVlrUnit,'.','')
				_nVlrUnit  := strtran(_nVlrUnit,',','.')

				_cProduto := Alltrim(_aDados[nX][06])
				_cNumCtr  := ""
				_Ccusto   := Alltrim(_aDados[nX][05])

				_cNaturez := "10101"
				_cMunP    := UPPER(Alltrim(_aDados[nX][03]))
				_cEstP    := UPPER(Alltrim(_aDados[nX][04]))
				_cDescNat := "07.02.08 - EXECUÇÃO DE OBRAS DE TELECOMUNICAÇÕES"

				If nX == 1 .and. Len(_aDados) > 1 // Primeira Linha
					If _cPedido == PadL(Alltrim(_aDados[nX+1][09]), 6, '0') .and.  _cMunP == UPPER(Alltrim(_aDados[nX+1][03]))
						_nVlrTot   += val(_nVlrUnit)
						Loop
					ElseIf _nVlrTot > 0
						_nVlrTot   += val(_nVlrUnit)
					Else
						_nVlrTot   := val(_nVlrUnit)
					EndIf
				ElseIf nX > 1 .and. nX < Len(_aDados) // não é a ultima linha
					If _cPedido == PadL(Alltrim(_aDados[nX+1][09]), 6, '0') .and.  _cMunP == UPPER(Alltrim(_aDados[nX+1][03]))
						_nVlrTot   += val(_nVlrUnit)
						Loop
					ElseIf _nVlrTot > 0
						_nVlrTot   += val(_nVlrUnit)
					Else
						_nVlrTot   := val(_nVlrUnit)
					EndIf
				ElseIf nX > 1 .and. nX == Len(_aDados) // ultima linha
					If _cPedido == PadL(Alltrim(_aDados[nX-1][09]), 6, '0') .and.  _cMunP == UPPER(Alltrim(_aDados[nX-1][03]))
						_nVlrTot   += val(_nVlrUnit)
					Else
						_nVlrTot   := val(_nVlrUnit)
					EndIf
				ElseIf nX == 1 .and. Len(_aDados) == 1 // Somente uma Linha
					_nVlrTot   := val(_nVlrUnit)
				EndIf

				// Busca Item Contábil

				_cQuery1 := " SELECT CTD_ITEM, CTD_DESC01 FROM " + RetSqlName("CTD") + " CTD "
				_cQuery1 += " WHERE     CTD_DESC01   LIKE '%"+UPPER(FWNoAccent(Alltrim(_aDados[nX][03]))+'-'+_cEstP)+"%' "
				_cQuery1 += " AND CTD_CLASSE = '2' AND CTD.D_E_L_E_T_ <> '*' "

				TCQUERY _cQuery1 NEW ALIAS "QRYCTD"

				If QRYCTD->(!Eof())

					_ItemCta  := QRYCTD->CTD_ITEM
					_cDescItem := QRYCTD->CTD_DESC01

				EndIf

				// Busca o código do municipio tabela IBGE //

				_cQuery2 := " SELECT CC2_CODMUN FROM " + RetSqlName("CC2") + " CC2 "
				_cQuery2 += " WHERE CC2_EST = '"+_cEstP+"' AND CC2_MUN LIKE '%"+UPPER(FWNoAccent(Alltrim(_aDados[nX][03])))+"%' "
				_cQuery2 += " AND CC2.D_E_L_E_T_ <> '*' "

				TCQUERY _cQuery2 NEW ALIAS "QRYCC2"

				If QRYCC2->(!Eof())

					_cCodMun  := QRYCC2->CC2_CODMUN

				EndIf

				If Alltrim(_cNaturez) == "10101"
					_cRecIss := "1"
				Else
					_cRecIss := "2"
				EndIf

				aDescItm := {}

				For nXi := 1 to Len(_aDados)
					If _cPedido == PadL(Alltrim(_aDados[nXi][09]), 6, '0') .and. _cMunP == UPPER(Alltrim(_aDados[nXi][03]))

						_cUnitObs := STRTRAN(_aDados[nXi][13],'.','')
						_cUnitObs := Alltrim(str(Val(STRTRAN(_cUnitObs,',','.'))))
						_Qtd      := _aDados[nXi][12]

						_cNodos := 'ITEM PEDIDO: ' + PADL(_aDados[nXi][10],4,'0') + ' - ' + Alltrim(_aDados[nX][11]) + ' R$ ' + _cUnitObs + ' - Qtd: ' + _Qtd

						Aadd(aDescItm,_cNodos)

					EndIf
				Next nXi++

				_cObs := ''+_cDescNat+'' + STR_PULA
				_cObs += 'SITE: ' + Alltrim(_aDados[nX][07]) +''+ STR_PULA
				_cObs += 'NOME DO SITE: ' + Alltrim(_aDados[nX][08]) +'' + STR_PULA
				_cObs += 'PEDIDO ' + PadL(Alltrim(_aDados[nX][09]), 6, '0') +'' + STR_PULA
				For nXa := 1 to Len(aDescItm)
					_cObs += ''+aDescItm[nXa]+'' + STR_PULA
				Next nXa++
				//_cObs += 'ITEM PEDIDO: ' + PADL(_aDados[nX][10],4,'0') + ' - ' + Alltrim(_aDados[nX][11]) + '' + STR_PULA
				_cObs += 'VALOR TOTAL DO PEDIDO: '+ Alltrim(str(_nVlrTot)) +'' + STR_PULA
				_cObs += 'O ISS SERA RECOLHIDO PELO TOMADOR NO MUNICIPIO DE '+_cMunP+'' + STR_PULA
				//_cObs += 'RETENCAO DE INSS A 11%(SEM O CPRB/DESONERACAO) ' + STR_PULA
				_cObs += 'RETENCAO SEGURIDADE SOCIAL DE 3,5% INSS LEI 12.546/2011 ART. 7º 6º E AT 8º 5º' + STR_PULA

				// Adiciona em um Array para geração dos pedidos //
				Aadd(aPedidos,{_cPedido,_cProduto,_nQtdVen,_nVlrTot,_cCodCli,_cCliLoj,_cObs,_cRecIss,_cNaturez,_cEstP,_cCodMun,_Ccusto,_ItemCta,_dVencto,_cDescItem,_cNumCtr})

				_nVlrTot := 0
				_lInsert := .T.

				QRYCTD->(Dbclosearea())
				QRYCC2->(Dbclosearea())
				SA1->(Dbclosearea())

			Next nX++

		ElseIf Alltrim(UPPER(_aDadosNew[2][1])) == "CIRION" // PLANILHA CIRION

			For i := 2 to Len(_aDadosNew)
				Aadd(_aDados,_aDadosNew[i])
			Next i++

			//Asort(_aDados)

			For nX := 1 to Len(_aDados)

				_cCgcCli   := STRTRAN(Alltrim(_aDados[nX][02]),'.','')
				_cCgcCli   := STRTRAN(_cCgcCli,'-','')
				_cCgcCli   := STRTRAN(_cCgcCli,'/','')

				DbSelectArea("SA1")
				SA1->(DbSetORder(3))
				If !(SA1->(DbSeek(xFilial("SA1")+PadR(_cCgcCli, tamsx3('A1_CGC') [1]))))
					AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cCgcCli+" - "+"Cliente não cadastrado!")
					_lInsert := .F.
					Loop
				else

					_cCodCli   := SA1->A1_COD
					_cCliLoj   := SA1->A1_LOJA

				EndIf

				_dVencto  := DDATABASE + 30
				_cPedido  := Alltrim(_aDados[nX][07])
				_nVTotPl  := _aDados[nX][12]

				_nQtdVen := 1
				_nVlrUnit  := strtran(_aDados[nX][11],'R$','')
				_nVlrUnit  := strtran(_nVlrUnit,'.','')
				_nVlrUnit  := strtran(_nVlrUnit,',','.')

				_cProduto := Alltrim(_aDados[nX][06])
				_cNumCtr  := ""
				_Ccusto   := Alltrim(_aDados[nX][05])

				_cNaturez := "10101"
				_cMunP    := UPPER(Alltrim(_aDados[nX][03]))
				_cEstP    := UPPER(Alltrim(_aDados[nX][04]))
				_cDescNat := "702 - MEDICOES DE IMPLANTACAO"

				If nX == 1 .and. Len(_aDados) > 1 // Primeira Linha
					If _cPedido == Alltrim(_aDados[nX+1][07]) .and.  _cMunP == UPPER(Alltrim(_aDados[nX+1][03])) .and. _nVTotPl == _aDados[nX+1][12]
						_nVlrTot   += val(_nVlrUnit)
						Loop
					ElseIf _nVlrTot > 0
						_nVlrTot   += val(_nVlrUnit)
					Else
						_nVlrTot   := val(_nVlrUnit)
					EndIf
				ElseIf nX > 1 .and. nX < Len(_aDados) // não é a ultima linha
					If _cPedido == Alltrim(_aDados[nX+1][07]) .and.  _cMunP == UPPER(Alltrim(_aDados[nX+1][03])) .and. _nVTotPl == _aDados[nX+1][12]
						_nVlrTot   += val(_nVlrUnit)
						Loop
					ElseIf _nVlrTot > 0
						_nVlrTot   += val(_nVlrUnit)
					Else
						_nVlrTot   := val(_nVlrUnit)
					EndIf
				ElseIf nX > 1 .and. nX == Len(_aDados) // ultima linha
					If _cPedido == Alltrim(_aDados[nX-1][07]) .and.  _cMunP == UPPER(Alltrim(_aDados[nX-1][03])) .and. _nVTotPl == _aDados[nX-1][12]
						_nVlrTot   += val(_nVlrUnit)
					Else
						_nVlrTot   := val(_nVlrUnit)
					EndIf
				ElseIf nX == 1 .and. Len(_aDados) == 1 // Somente uma Linha
					_nVlrTot   := val(_nVlrUnit)
				EndIf

				// Busca Item Contábil

				_cQuery1 := " SELECT CTD_ITEM, CTD_DESC01 FROM " + RetSqlName("CTD") + " CTD "
				_cQuery1 += " WHERE     CTD_DESC01   LIKE '%"+UPPER(FWNoAccent(Alltrim(_aDados[nX][03]))+'-'+_cEstP)+"%' "
				_cQuery1 += " AND CTD_CLASSE = '2' AND CTD.D_E_L_E_T_ <> '*' "

				TCQUERY _cQuery1 NEW ALIAS "QRYCTD"

				If QRYCTD->(!Eof())

					_ItemCta  := QRYCTD->CTD_ITEM
					_cDescItem := QRYCTD->CTD_DESC01

				EndIf

				// Busca o código do municipio tabela IBGE //

				_cQuery2 := " SELECT CC2_CODMUN FROM " + RetSqlName("CC2") + " CC2 "
				_cQuery2 += " WHERE CC2_EST = '"+_cEstP+"' AND CC2_MUN LIKE '%"+UPPER(FWNoAccent(Alltrim(_aDados[nX][03])))+"%' "
				_cQuery2 += " AND CC2.D_E_L_E_T_ <> '*' "

				TCQUERY _cQuery2 NEW ALIAS "QRYCC2"

				If QRYCC2->(!Eof())

					_cCodMun  := QRYCC2->CC2_CODMUN

				EndIf

				If Alltrim(_cNaturez) == "10101"
					_cRecIss := "1"
				Else
					_cRecIss := "2"
				EndIf

				aDescItm := {}

				For nXi := 1 to Len(_aDados)
					If _cPedido == Alltrim(_aDados[nXi][07]) .and. _cMunP == UPPER(Alltrim(_aDados[nXi][03])) .and. _nVTotPl == _aDados[nXi][12]

						//_cVlrObs := Alltrim((STRTRAN(_aDados[nXi][11],'.','')))
						//_cVlrObs := Alltrim(str(Val(STRTRAN(_cVlrObs,',','.'))))
						_cUnitObs := STRTRAN(_aDados[nXi][11],'R$','')
						_cUnitObs := STRTRAN(_cUnitObs,'.','')
						_cUnitObs := Alltrim(str(Val(STRTRAN(_cUnitObs,',','.'))))

						_cNodos := Alltrim(_aDados[nXi][08]) + ' R$ ' + _cUnitObs

						Aadd(aDescItm,_cNodos)

					EndIf
				Next nXi++

				_cObs := ''+_cDescNat+'' + STR_PULA
				_cObs += 'AREA: ' + Alltrim(_cMunP) +''+ STR_PULA
				_cObs += 'PEDIDO: ' + Alltrim(_cPedido) +'' + STR_PULA
				If !Empty(_aDados[nX][09])
					_cObs += 'contaPID: ' + Alltrim(_aDados[nX][09]) +'' + STR_PULA
					_cObs += 'GLAcc: ' + Alltrim(_aDados[nX][10]) +'' + STR_PULA
				EndIf
				For nXa := 1 to Len(aDescItm)
					_cObs += ''+aDescItm[nXa]+'' + STR_PULA
				Next nXa++
				_cObs += 'VALOR TOTAL: '+ Alltrim(str(_nVlrTot)) +'' + STR_PULA
				_cObs += 'VENCIMENTO: '+ Alltrim(_aDados[nX][13]) +'' + STR_PULA
				_cObs += 'BANCO: OURIBANK S.A. BANCO MULTIPLO' + STR_PULA
				_cObs += 'AGENCIA: 0001-9' + STR_PULA
				_cObs += 'CONTA: 4462552-8' + STR_PULA
				_cObs += 'TIPO: CORRENTE' + STR_PULA
				_cObs += 'O ISS SERA RECOLHIDO PELO TOMADOR NO MUNICIPIO DE '+_cMunP+'' + STR_PULA
				//_cObs += 'RETENCAO DE INSS A 11%(SEM O CPRB/DESONERACAO) ' + STR_PULA
				_cObs += 'RETENCAO SEGURIDADE SOCIAL DE 3,5% INSS LEI 12.546/2011 ART. 7º 6º E AT 8º 5º' + STR_PULA

				// Adiciona em um Array para geração dos pedidos //
				Aadd(aPedidos,{_cPedido,_cProduto,_nQtdVen,_nVlrTot,_cCodCli,_cCliLoj,_cObs,_cRecIss,_cNaturez,_cEstP,_cCodMun,_Ccusto,_ItemCta,_dVencto,_cDescItem,_cNumCtr})

				_nVlrTot := 0
				_lInsert := .T.

				QRYCTD->(Dbclosearea())
				QRYCC2->(Dbclosearea())
				SA1->(Dbclosearea())

			Next nX++

		ElseIf Alltrim(UPPER(_aDadosNew[2][1])) == "VTAL" // PLANILHA VTAL

			For i := 2 to Len(_aDadosNew)
				Aadd(_aDados,_aDadosNew[i])
			Next i++

			//Asort(_aDados)

			For nX := 1 to Len(_aDados)

				_cCgcCli   := STRTRAN(Alltrim(_aDados[nX][02]),'.','')
				_cCgcCli   := STRTRAN(_cCgcCli,'-','')
				_cCgcCli   := STRTRAN(_cCgcCli,'/','')

				DbSelectArea("SA1")
				SA1->(DbSetORder(3))
				If !(SA1->(DbSeek(xFilial("SA1")+PadR(_cCgcCli, tamsx3('A1_CGC') [1]))))
					AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cCgcCli+" - "+"Cliente não cadastrado!")
					_lInsert := .F.
					Loop
				else

					_cCodCli   := SA1->A1_COD
					_cCliLoj   := SA1->A1_LOJA

				EndIf

				_dVencto  := DDATABASE + 30
				_cPedido  := PadL(Alltrim(_aDados[nX][07]), 10, '0')
				_cItemPed :=  Alltrim(_aDados[nX][08])

				_nQtdVen := 1
				_nVlrUnit  := strtran(_aDados[nX][13],'R$','')
				_nVlrUnit  := strtran(_nVlrUnit,'.','')
				_nVlrUnit  := strtran(_nVlrUnit,',','.')

				_nVlrTot  := strtran(_aDados[nX][14],'R$','')
				_nVlrTot  := strtran(_nVlrTot,'.','')
				_nVlrTot  := strtran(_nVlrTot,',','.')
				_nVlrTot   := round(val(_nVlrTot),2)

				_cProduto := Alltrim(_aDados[nX][06])
				_cNumCtr  := Alltrim(_aDados[nX][09])
				_Ccusto   := Alltrim(_aDados[nX][05])

				_cNaturez := "10106"
				_cMunP    := UPPER(Alltrim(_aDados[nX][03]))
				_cEstP    := UPPER(Alltrim(_aDados[nX][04]))
				_cDescNat := "7.03 - ELABORACAO DE PLANOS DIRETORES, ESTUDO DE VIABILIDADE, ESTUDOS ORGANIZACIONAIS, PROJETOS E OUTROS, RELACIONADOS COM OBRAS E SERVICOS DE ENGENHARIA"

				// Busca Item Contábil

				_cQuery1 := " SELECT CTD_ITEM, CTD_DESC01 FROM " + RetSqlName("CTD") + " CTD "
				_cQuery1 += " WHERE     CTD_DESC01   LIKE '%"+UPPER(FWNoAccent(Alltrim(_aDados[nX][03]))+'-'+_cEstP)+"%' "
				_cQuery1 += " AND CTD_CLASSE = '2' AND CTD.D_E_L_E_T_ <> '*' "

				TCQUERY _cQuery1 NEW ALIAS "QRYCTD"

				If QRYCTD->(!Eof())

					_ItemCta  := QRYCTD->CTD_ITEM
					_cDescItem := QRYCTD->CTD_DESC01

				EndIf

				// Busca o código do municipio tabela IBGE //

				_cQuery2 := " SELECT CC2_CODMUN FROM " + RetSqlName("CC2") + " CC2 "
				_cQuery2 += " WHERE CC2_EST = '"+_cEstP+"' AND CC2_MUN LIKE '%"+UPPER(FWNoAccent(Alltrim(_aDados[nX][03])))+"%' "
				_cQuery2 += " AND CC2.D_E_L_E_T_ <> '*' "

				TCQUERY _cQuery2 NEW ALIAS "QRYCC2"

				If QRYCC2->(!Eof())

					_cCodMun  := QRYCC2->CC2_CODMUN

				EndIf

				If Alltrim(_cNaturez) == "10101"
					_cRecIss := "1"
				Else
					_cRecIss := "2"
				EndIf

				_cObs := ''+_cDescNat+'' + STR_PULA
				_cObs += 'Nº DO CONTRATO: CT V.TAL ' + Alltrim(_cNumCtr) +''+ STR_PULA
				_cObs += 'PEDIDO: ' + Alltrim(_cPedido) +'' + STR_PULA
				_cObs += 'ITEM: ' + Alltrim(_cItemPed) +'' + STR_PULA
				_cObs += 'FR: ' + Alltrim(_aDados[nX][10]) +'' + STR_PULA
				_cObs += 'GESTOR GED: ' + Alltrim(_aDados[nX][11]) +'' + STR_PULA
				_cObs += 'VR. DE UTILIZACAO DE MAQ E EQUIP: ' + Alltrim(_nVlrUnit) +'' + STR_PULA
				_cObs += 'VR. DOS SERVICOS: '+ Alltrim(str(_nVlrTot)) +'' + STR_PULA
				_cObs += '4,65% PIS/COFINS/CSLL Conforme Art. 3 da lei 10.833/2003 ' + STR_PULA
				_cObs += 'O ISS SERA RECOLHIDO NO MUNICIPIO DE '+_cMunP+'' + STR_PULA
				_cObs += 'VENCIMENTO: 30 DIAS' + STR_PULA

				// Adiciona em um Array para geração dos pedidos //
				Aadd(aPedidos,{_cPedido,_cProduto,_nQtdVen,_nVlrTot,_cCodCli,_cCliLoj,_cObs,_cRecIss,_cNaturez,_cEstP,_cCodMun,_Ccusto,_ItemCta,_dVencto,_cDescItem,_cNumCtr})

				_nVlrTot := 0
				_lInsert := .T.

				QRYCTD->(Dbclosearea())
				QRYCC2->(Dbclosearea())
				SA1->(Dbclosearea())

			Next nX++

		ElseIf Alltrim(UPPER(_aDadosNew[2][1])) == "TIM" // PLANILHA TIM

			For i := 2 to Len(_aDadosNew)
				Aadd(_aDados,_aDadosNew[i])
			Next i++

			//Asort(_aDados)

			For nX := 1 to Len(_aDados)

				_cCgcCli   := STRTRAN(Alltrim(_aDados[nX][02]),'.','')
				_cCgcCli   := STRTRAN(_cCgcCli,'-','')
				_cCgcCli   := STRTRAN(_cCgcCli,'/','')

				DbSelectArea("SA1")
				SA1->(DbSetORder(3))
				If !(SA1->(DbSeek(xFilial("SA1")+PadR(_cCgcCli, tamsx3('A1_CGC') [1]))))
					AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cCgcCli+" - "+"Cliente não cadastrado!")
					_lInsert := .F.
					Loop
				else

					_cCodCli   := SA1->A1_COD
					_cCliLoj   := SA1->A1_LOJA

				EndIf

				_cPedido  := Alltrim(_aDados[nX][07])

				_nQtdVen := 1
				_nVlrUnit  := strtran(_aDados[nX][10],'R$','')
				_nVlrUnit  := strtran(_nVlrUnit,'.','')
				_nVlrUnit  := strtran(_nVlrUnit,',','.')
				_nVlrTot   := round(val(_nVlrUnit),2)

				_cProduto := Alltrim(_aDados[nX][06])
				_cNumCtr  := Alltrim(_aDados[nX][09]) //Folha de Serviço
				_Ccusto   := Alltrim(_aDados[nX][05])

				_cMunP    := UPPER(Alltrim(_aDados[nX][03]))
				_cEstP    := UPPER(Alltrim(_aDados[nX][04]))

				// Busca Item Contábil

				_cQuery1 := " SELECT CTD_ITEM, CTD_DESC01 FROM " + RetSqlName("CTD") + " CTD "
				_cQuery1 += " WHERE     CTD_DESC01   LIKE '%"+UPPER(FWNoAccent(Alltrim(_aDados[nX][03]))+'-'+_cEstP)+"%' "
				_cQuery1 += " AND CTD_CLASSE = '2' AND CTD.D_E_L_E_T_ <> '*' "

				TCQUERY _cQuery1 NEW ALIAS "QRYCTD"

				If QRYCTD->(!Eof())

					_ItemCta  := QRYCTD->CTD_ITEM
					_cDescItem := QRYCTD->CTD_DESC01

				EndIf

				// Busca o código do municipio tabela IBGE //

				_cQuery2 := " SELECT CC2_CODMUN FROM " + RetSqlName("CC2") + " CC2 "
				_cQuery2 += " WHERE CC2_EST = '"+_cEstP+"' AND CC2_MUN LIKE '%"+UPPER(FWNoAccent(Alltrim(_aDados[nX][03])))+"%' "
				_cQuery2 += " AND CC2.D_E_L_E_T_ <> '*' "

				TCQUERY _cQuery2 NEW ALIAS "QRYCC2"

				If QRYCC2->(!Eof())

					_cCodMun  := QRYCC2->CC2_CODMUN

				EndIf

				If _cProduto == "SVP0008"

					_dVencto  := DDATABASE + 45
					_cNaturez := "10101"

					_cDescNat := "07.02.08 - EXEC DE OBRAS D TELECOMUNICACOES"

					_cObs := ''+_cDescNat+'' + STR_PULA
					_cObs += 'CODIGO DE SERVICO 07.02 DA LEI 116/03 ' + STR_PULA
					_cObs += 'ALIQUOTA ISS 5%' + STR_PULA
					_cObs += 'ALIQUOTA INSS 3,50% ' + STR_PULA
					_cObs += 'PEDIDO DE COMPRA: '   + Alltrim(_aDados[nX][07]) +'' + STR_PULA
					_cObs += 'ITEM DO PEDIDO DE COMPRA: '+ Alltrim(_aDados[nX][08]) +'' + STR_PULA
					_cObs += 'FOLHA DE SERVICO: '+ Alltrim(_aDados[nX][09]) +'' + STR_PULA
					_cObs += 'VALOR SERVICO ITEM: '+ Alltrim(_aDados[nX][10]) +'' + STR_PULA
					_cObs += 'TOTAL DO PEDIDO: '+ Alltrim(_aDados[nX][10]) +'' + STR_PULA
					_cObs += ''+_cMunP + '-' + _cEstP+'' + STR_PULA
					_cObs += 'BASE DE CALCULO DE INSS '+ Alltrim(_aDados[nX][10])+'' + STR_PULA
					_cObs += 'O ISS SERA RECOLHIDO PELO TOMADOR NO MUNICIPIO DE '+_cMunP+'' + STR_PULA
					_cObs += 'RETENCAO SEGURIDADE SOCIAL DE 3,5% INSS LEI 12.546/2011 ART. 7 6 E ART 8 5.' + STR_PULA

				Elseif _cProduto == "SVP0019"

					_dVencto  := DDATABASE + 60
					_cNaturez := "10109"

					_cDescNat := "14.01.01 - LUBRIF D MAQ. APARELH E EQUIPAM"

					_cObs := ''+_cDescNat+'' + STR_PULA
					_cObs += 'CODIGO DE SERVICO 14.01 DA LEI 116/03 ' + STR_PULA
					_cObs += 'ALIQUOTA ISS 2,00%' + STR_PULA
					_cObs += 'ALIQUOTA PIS 0,65%' + STR_PULA
					_cObs += 'ALIQUOTA COFINS 3,00%' + STR_PULA
					_cObs += 'ALIQUOTA CSLL 1,00%' + STR_PULA
					_cObs += 'PEDIDO DE COMPRA: '   + Alltrim(_aDados[nX][07]) +'' + STR_PULA
					_cObs += 'ITEM DO PEDIDO DE COMPRA: '+ Alltrim(_aDados[nX][08]) +'' + STR_PULA
					_cObs += 'FOLHA DE SERVICO: '+ Alltrim(_aDados[nX][09]) +'' + STR_PULA
					_cObs += 'VALOR SERVICO ITEM: '+ Alltrim(_aDados[nX][10]) +'' + STR_PULA
					_cObs += 'TOTAL DO PEDIDO: '+ Alltrim(_aDados[nX][10]) +'' + STR_PULA
					_cObs += 'O ISS SERA RECOLHIDO NO MUNICIPIO DE CAJAMAR' + STR_PULA

				Else

					_dVencto  := DDATABASE + 45
					_cNaturez := "10102"

					_cDescNat := "07.01.07 - OUTRAS ENGENHARIA"

					_cObs := ''+_cDescNat+'' + STR_PULA
					_cObs += 'CODIGO DE SERVICO 07.01 DA LEI 116/03 ' + STR_PULA
					_cObs += 'ALIQUOTA ISS 4,00%' + STR_PULA
					_cObs += 'ALIQUOTA PIS 0,65%' + STR_PULA
					_cObs += 'ALIQUOTA COFINS 3,00%' + STR_PULA
					_cObs += 'ALIQUOTA CSLL 1,00%' + STR_PULA
					_cObs += 'PEDIDO DE COMPRA: '   + Alltrim(_aDados[nX][07]) +'' + STR_PULA
					_cObs += 'ITEM DO PEDIDO DE COMPRA: '+ Alltrim(_aDados[nX][08]) +'' + STR_PULA
					_cObs += 'FOLHA DE SERVICO: '+ Alltrim(_aDados[nX][09]) +'' + STR_PULA
					_cObs += 'VALOR SERVICO ITEM: '+ Alltrim(_aDados[nX][10]) +'' + STR_PULA
					_cObs += 'TOTAL DO PEDIDO: '+ Alltrim(_aDados[nX][10]) +'' + STR_PULA
					_cObs += 'O ISS SERA RECOLHIDO NO MUNICIPIO DE CAJAMAR' + STR_PULA

				EndIf

				If Alltrim(_cNaturez) == "10101"
					_cRecIss := "1"
				Else
					_cRecIss := "2"
				EndIf

				// Adiciona em um Array para geração dos pedidos //
				Aadd(aPedidos,{_cPedido,_cProduto,_nQtdVen,_nVlrTot,_cCodCli,_cCliLoj,_cObs,_cRecIss,_cNaturez,_cEstP,_cCodMun,_Ccusto,_ItemCta,_dVencto,_cDescItem,_cNumCtr})

				_lInsert := .T.

				QRYCTD->(Dbclosearea())
				QRYCC2->(Dbclosearea())
				SA1->(Dbclosearea())

			Next nX++

		Else // VIVO

			For i := 2 to Len(_aDadosNew)
				Aadd(_aDados,_aDadosNew[i])
			Next i++

			//Asort(_aDados)

			For nX := 1 to Len(_aDados)

				_cPedido  := Alltrim(_aDados[nX][1])
				_cProduto := Alltrim(_aDados[nX][14])
				_cDescPro := Alltrim(STRTRAN(_aDados[nX][4],'\',''))

				_dVencto  := DDATABASE + 75

				_nQtdVen := 1
				_nVlrUnit  := strtran(_aDados[nX][09],'BRL ','')
				_nVlrUnit  := strtran(_nVlrUnit,'.','')
				_nVlrUnit  := strtran(_nVlrUnit,',','.')

				If nX == 1 .and. Len(_aDados) > 1 // Primeira Linha
					If _cPedido == Alltrim(_aDados[nX+1][1]) .and. _cProduto == Alltrim(_aDados[nX+1][14])

						// Buscar as descrições
						_cDescPro := Alltrim(STRTRAN(_aDados[nX][4],'\',''))

						_cVlrObs := Alltrim((STRTRAN(_aDados[nX][7],'.','')))
						_cVlrObs := Alltrim(str(Val(STRTRAN(_cVlrObs,',','.'))))
						_cUnitObs := STRTRAN(_aDados[nX][6],'.','')
						_cUnitObs := Alltrim(str(Val(STRTRAN(_cUnitObs,',','.'))))

						Aadd(aDescI12,_aDados[nX][3]+' - '+_cDescPro+' - R$ '+_cUnitObs+'U - R$ '+_cVlrObs)

						_nVlrTot   += val(_nVlrUnit)
						Loop
					ElseIf _nVlrTot > 0
						_nVlrTot   += val(_nVlrUnit)
					Else
						_nVlrTot   := val(_nVlrUnit)
					EndIf
				ElseIf nX > 1 .and. nX < Len(_aDados) // não é a ultima linha
					If _cPedido == Alltrim(_aDados[nX+1][1]) .and. _cProduto == Alltrim(_aDados[nX+1][14])
						_nQtdNf += 1
						_nVlrTot   += val(_nVlrUnit)

						// Buscar as descrições
						_cDescPro := Alltrim(STRTRAN(_aDados[nX][4],'\',''))

						_cVlrObs := Alltrim((STRTRAN(_aDados[nX][7],'.','')))
						_cVlrObs := Alltrim(str(Val(STRTRAN(_cVlrObs,',','.'))))
						_cUnitObs := STRTRAN(_aDados[nX][6],'.','')
						_cUnitObs := Alltrim(str(Val(STRTRAN(_cUnitObs,',','.'))))

						Aadd(aDescI12,_aDados[nX][3]+' - '+_cDescPro+' - R$ '+_cUnitObs+'U - R$ '+_cVlrObs)

						If _nQtdNf == 12
							_nVlrTot   := _nVlrTot
							_nQtdNf := 0
						EndIf

						If _nQtdNf < 12 .and. _nQtdNf <> 0
							Loop
						EndIf
					ElseIf _nVlrTot > 0

						// Buscar as descrições
						_cDescPro := Alltrim(STRTRAN(_aDados[nX][4],'\',''))

						_cVlrObs := Alltrim((STRTRAN(_aDados[nX][7],'.','')))
						_cVlrObs := Alltrim(str(Val(STRTRAN(_cVlrObs,',','.'))))
						_cUnitObs := STRTRAN(_aDados[nX][6],'.','')
						_cUnitObs := Alltrim(str(Val(STRTRAN(_cUnitObs,',','.'))))

						Aadd(aDescI12,_aDados[nX][3]+' - '+_cDescPro+' - R$ '+_cUnitObs+'U - R$ '+_cVlrObs)

						_nVlrTot   += val(_nVlrUnit)
					Else
						_nVlrTot   := val(_nVlrUnit)
					EndIf
				ElseIf nX > 1 .and. nX == Len(_aDados) // ultima linha
					If _cPedido == Alltrim(_aDados[nX-1][1]) .and. _cProduto == Alltrim(_aDados[nX-1][14])

						// Buscar as descrições
						_cDescPro := Alltrim(STRTRAN(_aDados[nX][4],'\',''))

						_cVlrObs := Alltrim((STRTRAN(_aDados[nX][7],'.','')))
						_cVlrObs := Alltrim(str(Val(STRTRAN(_cVlrObs,',','.'))))
						_cUnitObs := STRTRAN(_aDados[nX][6],'.','')
						_cUnitObs := Alltrim(str(Val(STRTRAN(_cUnitObs,',','.'))))

						Aadd(aDescI12,_aDados[nX][3]+' - '+_cDescPro+' - R$ '+_cUnitObs+'U - R$ '+_cVlrObs)

						_nVlrTot   += val(_nVlrUnit)
					Else
						_nVlrTot   := val(_nVlrUnit)
					EndIf
				ElseIf nX == 1 .and. Len(_aDados) == 1 // Somente uma Linha
					_nVlrTot   := val(_nVlrUnit)
				EndIf

				_cCgcCli   := STRTRAN(Alltrim(_aDados[nX][02]),'.','')
				_cCgcCli   := STRTRAN(_cCgcCli,'-','')
				_cCgcCli   := STRTRAN(_cCgcCli,'/','')

				DbSelectArea("SA1")
				SA1->(DbSetORder(3))
				If !(SA1->(DbSeek(xFilial("SA1")+PadR(_cCgcCli, tamsx3('A1_CGC') [1]))))
					AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cCgcCli+" - "+"Cliente não cadastrado!")
					_lInsert := .F.
					Loop
				else

					_cCodCli   := SA1->A1_COD
					_cCliLoj   := SA1->A1_LOJA

				EndIf
		/*
		If _cDescPro $ 'MO P'
			_cProduto := 'SVP0001'
		ElseIf _cDescPro $ 'CAPEX|OPEX|MO CFO|MO LFO|MAO DE OBRA|MO G|MO L'
			_cProduto := 'SVP0008'
		Else
			_cProduto := 'SVP0008' //SVP0002
		EndIf
		*/

				If _cProduto == "SVP0001"
					_cNaturez := "10102"
					_cMunP    := "CAJAMAR"
					_cEstP    := "SP"
					_cDescNat := "701 - MEDICOES DE IMPLANTACAO (PROJETO)"
					_Ccusto   := "11091"
				ElseIf _cProduto == "SVP0002"
					_cNaturez := "10103"
					_cMunP    := "CAJAMAR"
					_cEstP    := "SP"
					If Empty(Alltrim(_aDados[nX][15]))
						_cDescNat := "31.01 - MEDICOES DE PREVENTIVAS RTB LP"
					Else
						_cDescNat := "3101 - BONIFICACAO - " +Alltrim(_aDados[nX][15])+" "+Alltrim(_aDados[nX][16])+" "
					EndIf
					_Ccusto   := Alltrim(_aDados[nX][13])
				ElseIf _cProduto == "SVP0008"
					_cNaturez := "10101"
					_cMunP    := UPPER(FWNoAccent(Alltrim(_aDados[nX][10])))
					_cEstP    := UPPER(Alltrim(_aDados[nX][05]))
					_cDescNat := "702 - MEDICOES DE IMPLANTACAO"
					_Ccusto   := Alltrim(_aDados[nX][13])
				ElseIf _cProduto == "SVP0019"
					_cNaturez := "10109"
					_cMunP    := "CAJAMAR"
					_cEstP    := "SP"
					_cDescNat := "14.01.01 - LUBRIF D MAQ, APARELH E EQUIPAM "
					_Ccusto   := Alltrim(_aDados[nX][13])
				EndIf

				_cNumCtr  := Alltrim(_aDados[nX][11])

				// Busca Item Contábil

				_cQuery1 := " SELECT CTD_ITEM, CTD_DESC01 FROM " + RetSqlName("CTD") + " CTD "
				_cQuery1 += " WHERE     CTD_DESC01   = '"+UPPER(_cMunP+'-'+_cEstP)+"' "
				_cQuery1 += " AND CTD_CLASSE = '2' AND CTD.D_E_L_E_T_ <> '*' "

				TCQUERY _cQuery1 NEW ALIAS "QRYCTD"

				If QRYCTD->(!Eof())

					_ItemCta  := QRYCTD->CTD_ITEM
					_cDescItem := QRYCTD->CTD_DESC01

				EndIf

				// Busca o código do municipio tabela IBGE //

				_cQuery2 := " SELECT CC2_CODMUN, CC2_MUN FROM " + RetSqlName("CC2") + " CC2 "
				_cQuery2 += " WHERE CC2_EST = '"+_cEstP+"' AND CC2_MUN LIKE '%"+_cMunP+"%' "
				_cQuery2 += " AND CC2.D_E_L_E_T_ <> '*' "

				TCQUERY _cQuery2 NEW ALIAS "QRYCC2"

				If QRYCC2->(!Eof())

					Count To nTotal
					QRYCC2->(DbGoTop())

					If nTotal > 1

						While QRYCC2->(!Eof())
							If Alltrim(QRYCC2->CC2_MUN) == Alltrim(_cMunP)
								_cCodMun  := QRYCC2->CC2_CODMUN
							EndIf
							QRYCC2->(DbSkip())
						EndDo

					Else
						_cCodMun  := QRYCC2->CC2_CODMUN
					EndIf
				EndIf

				nTotal := 0

				If Alltrim(_cNaturez) == "10101"
					_cRecIss := "1"
				Else
					_cRecIss := "2"
				EndIf

				aDescItm := {}

				If Len(aDescI12) > 0

					For nXi := 1 to Len(aDescI12)

						Aadd(aDescItm,aDescI12[nXi])

					Next nXi++

					aDescI12 := {}

				Else

					For nXi := 1 to Len(_aDados)

						If _cPedido == Alltrim(_aDados[nXi][1]) .and. _cProduto == Alltrim(_aDados[nXi][14])

							_cDescPro := Alltrim(STRTRAN(_aDados[nXi][4],'\',''))

							_cVlrObs := Alltrim((STRTRAN(_aDados[nXi][7],'.','')))
							_cVlrObs := Alltrim(str(Val(STRTRAN(_cVlrObs,',','.'))))
							_cUnitObs := STRTRAN(_aDados[nXi][6],'.','')
							_cUnitObs := Alltrim(str(Val(STRTRAN(_cUnitObs,',','.'))))

							Aadd(aDescItm,_aDados[nXi][3]+' - '+_cDescPro+' - R$ '+_cUnitObs+'U - R$ '+_cVlrObs)

						EndIf

					Next nXi++

				EndIf

				_cPeriodo := upper(MesExtenso(Month(DDATABASE)))+'/'+Year2Str(DDATABASE)

				If Alltrim(_cProduto) == 'SVP0019'

					_cObs := ''+_cDescNat+'' + STR_PULA
					_cObs += 'CODIGO DE SERVIÇO 14.01 da Lei 116/03' + STR_PULA
					_cObs += 'ALIQUOTA ISS 2,00 %' + STR_PULA
					_cObs += 'ALIQUOTA PIS 00,65 %' + STR_PULA
					_cObs += 'ALIQUOTA COFINS 3,00 %' + STR_PULA
					_cObs += 'ALIQUOTA CSLL 1,00 %' + STR_PULA
					_cObs += 'ALIQUOTA IRRF 00,0 %' + STR_PULA
					_cObs += 'ALIQUOTA INSS 00 %' + STR_PULA
					_cObs += 'PEDIDO DE COMPRA'+_cPedido+'' + STR_PULA
					_cObs += 'ITEM DO PEDIDO DE COMPRA	010' + STR_PULA
					_cObs += 'FOLHA DE SERVIÇO	1004642023' + STR_PULA
					_cObs += 'VALOR TOTAL	 R$108,24' + STR_PULA
					_cObs += 'TOTAL DO PEDIDO	 R$ 108,24' + STR_PULA
					_cObs += 'O ISS SERA RECOLHIDO NO MUNICIPIO DE '+_cMunP+'' + STR_PULA

				Else

					_cObs := ''+_cDescNat+'' + STR_PULA
					_cObs += 'CONTRATO SAP: '+_cNumCtr+'' + STR_PULA
					_cObs += 'PERIODO DE LIBERACAO: '+_cPeriodo+'' + STR_PULA
					_cObs += 'AREA: '+_cMunP+'' + STR_PULA
					_cObs += 'LOCALIDADE: '+_cMunP+' - '+_cEstP+'' + STR_PULA
					_cObs += 'PEDIDO: '+_cPedido+'' + STR_PULA
					For nXa := 1 to Len(aDescItm)
						_cObs += '*ITEM DO PEDIDO: '+aDescItm[nXa]+'' + STR_PULA
					Next nXa++
		/*
		_cObs += '"*ITEM DO PEDIDO: 10 - 202404 - INFRA - INFRA ' + STR_PULA
		_cObs += 'B2B"	 R$ 194.699,95 	 1,00U ' + STR_PULA
		_cObs += '"*ITEM DO PEDIDO: 20 - 202404 - FIBRA ' + STR_PULA
		_cObs += 'PREVENTIVA"	 R$ 183.679,20 	 1,00U ' + STR_PULA
		*/
					_cObs += 'VALOR TOTAL DO ITEM: 	 R$ '+Alltrim(str(_nVlrTot))+'' + STR_PULA
					_cObs += 'O ISS SERÁ RECOLHIDO NO MUNICÍPIO DE '+_cMunP+'' + STR_PULA
					If _cProduto == "SVP0008"
						_cObs += 'RETENCAO SEGURIDADE SOCIAL DE 3,5% INSS LEI 12.546/2011 ART. 7º 6º E ART 8º 5º.' + STR_PULA
					EndIf
				EndIf

				// Adiciona em um Array para geração dos pedidos //
				Aadd(aPedidos,{_cPedido,_cProduto,_nQtdVen,_nVlrTot,_cCodCli,_cCliLoj,_cObs,_cRecIss,_cNaturez,_cEstP,_cCodMun,_Ccusto,_ItemCta,_dVencto,_cDescItem,_cNumCtr})

				_lInsert := .T.

				If _nQtdNf > 0
					_nQtdNf := 0
				EndIf

				_nVlrTot := 0

				QRYCTD->(Dbclosearea())
				QRYCC2->(Dbclosearea())
				SA1->(Dbclosearea())

			Next nX++

		EndIf

	Else
		_lInsert := .F.
	EndIf

	// Gera Pedido
	If _lInsert
		DRGERPV(aPedidos)
	EndIf

Return(aLogDet)

Static Function _Param(cfile)

	cfile    := UPPER(cGetFile(  "Arquivos CSV (*.csv) |*.csv|", "",,,.T.,,.F.))
	_lReproc := .f.
	aItProc  := {}

Return

Static Function DRGERPV(aPedidos)
	Local nI := 0
	Local nPedOk := 0
	Local _cQuery := ""
	Local _lInsert  := .T.

	Private lMsHelpAuto := .f. // Determina se as mensagens de help devem ser direcionadas para o arq. de log
	Private lMsErroAuto := .f. // Determina se houve alguma inconsistência na execução da rotina

	For nI := 1 to Len(aPedidos)

		_cQuery := " SELECT C6_XDTIMPV, C5_XPDVINT, A1_NOME, C6_VALOR, C6_CLI, C6_LOJA, C6_PRODUTO  FROM " + RetSqlName("SC6") + " SC6 "
		_cQuery += " LEFT JOIN " + RetSqlName("SC5") + " SC5 ON C5_NUM = C6_NUM AND C5_FILIAL = C6_FILIAL AND SC5.D_E_L_E_T_ <> '*' "
		_cQuery += " LEFT JOIN " + RetSqlName("SA1") + " SA1 ON A1_COD = C6_CLI AND A1_LOJA = C6_LOJA AND SA1.D_E_L_E_T_ <> '*' "
		_cQuery += " WHERE     C6_CLI    = '"+aPedidos[nI][5]+"' "
		_cQuery += "       AND C6_LOJA   = '"+aPedidos[nI][6]+"' "
		_cQuery += "       AND  C6_XDTIMPV = '"+DTOS(DATE())+"' "
		_cQuery += "       AND  C5_XPDVINT = '"+aPedidos[nI][1]+"' "
		_cQuery += "       AND  C6_PRODUTO = '"+aPedidos[nI][2]+"' "
		_cQuery += "       AND SC6.D_E_L_E_T_ <> '*' "

		TCQUERY _cQuery NEW ALIAS "QRYSC6"

		While QRYSC6->(!Eof())

			If STOD(QRYSC6->C6_XDTIMPV) == DATE() .AND. QRYSC6->C5_XPDVINT == Alltrim(aPedidos[nI][6]) .AND. QRYSC6->C6_PRODUTO == Alltrim(aPedidos[nI][2])
				AADD(aLogDet   ,"Pedido "+aPedidos[nI][6]+" - "+"Já incluído!")
				_lInsert := .F.
				Loop
			EndIf

			QRYSC6->(DbSkip())

		EndDo

		QRYSC6->(Dbclosearea())

		aHeader     := {}
		aItens      := {}
		aLine       := {}

		// DADOS DO CABEÇALHO
		//AAdd(aHeader, {"C5_NUM", cNum, NIL}) // REMOVER PARA GERAÇÃO DE NUMERAÇÃO AUTOMÁTICA PELA ROTINA
		AAdd(aHeader, {"C5_TIPO", "N", NIL})
		AAdd(aHeader, {"C5_CLIENTE"  , aPedidos[nI][5], NIL})
		AAdd(aHeader, {"C5_LOJACLI"  , aPedidos[nI][6], NIL})
		AAdd(aHeader, {"C5_NATUREZ"  , aPedidos[nI][9], NIL})
		AAdd(aHeader, {"C5_PARC1"    , aPedidos[nI][4], NIL})
		AAdd(aHeader, {"C5_DATA1"    , aPedidos[nI][14], NIL})
		AAdd(aHeader, {"C5_ESTPRES"  , aPedidos[nI][10], NIL})
		AAdd(aHeader, {"C5_MUNPRES"  , aPedidos[nI][11], NIL})
		AAdd(aHeader, {"C5_RECISS"   , aPedidos[nI][8], NIL})
		AAdd(aHeader, {"C5_ZZOBS"    , Alltrim(aPedidos[nI][7]), NIL})
		AAdd(aHeader, {"C5_XPDVINT"  , aPedidos[nI][1], NIL})
		AAdd(aHeader, {"C5_XCONTRA"  , aPedidos[nI][16], NIL})


		// DADOS DOS ITENS
		AAdd(aLine, {"C6_PRODUTO", aPedidos[nI][2], NIL})
		AAdd(aLine, {"C6_ITEM", "01", NIL})
		AAdd(aLine, {"C6_QTDVEN", aPedidos[nI][3], NIL})
		AAdd(aLine, {"C6_PRCVEN", aPedidos[nI][4], NIL})
		AAdd(aLine, {"C6_VALOR", aPedidos[nI][4], NIL})
		AAdd(aLine, {"C6_QTDLIB", aPedidos[nI][3], NIL})
		AAdd(aLine, {"C6_CC", aPedidos[nI][12], NIL})
		AAdd(aLine, {"C6_ITEMCTA", aPedidos[nI][13], NIL})
		AAdd(aLine, {"C6_XDTIMPV", DDATABASE, NIL})

		AAdd(aItens, aLine)

		MsExecAuto({|x, y, z| MATA410(x, y, z)}, aHeader, aItens, 3)

		If lMsErroAuto
			lRetorno := .F.
			If isBlind()
				MostraErro()
			EndIf
		Else
			nPedOk += nI
		ENDIF

	Next nI++
	If isBlind()
		If nPedOk > 0
			MsgAlert("Pedidos inseridos com sucesso!!! Qtd Pedidos: "+str(nPedOk))
		EndIf
	EndIf

Return()
