
#INCLUDE "TOTVS.CH"
#INCLUDE "TopConn.ch"


/*/{Protheus.doc} LP61013
XXXXXX

@type		function
@author		Cleverson
@since 		2021.02.18

@obs		Atualizacao 2021.02.18. Eurai Rapelli - XXX
@obs		Atualizacao 2021.11.03. Cleverson Moraes - Chamado #73377
/*/
User Function LP610013()
	Local cCRLF		:= CRLF
	Local cQuery	:= ''
	Local cRecIss	:= "2"
	Local _nValor 	:= 0
	Local _nVlTot 	:= 0
	Local _nValIR 	:= 0


	If SD2->D2_SERIE # "RO" .And. SF4->F4_DUPLIC == "S" .And. SD2->D2_TIPO # "D" .And. !(AllTrim(SD2->D2_CF) $ "5551,6551")
		_nVlTot := Iif( SD2->D2_ICMSRET > 0, SD2->D2_TOTAL, SD2->D2_VALBRUT)
		SC5->(dbSetOrder(1))
		If Empty(SD2->D2_PEDIDO)
			cRecIss := SF2->F2_RECISS
		ElseIf SC5->(dbSeek(SD2->(D2_FILIAL+D2_PEDIDO)))
			cRecIss := SC5->C5_RECISS //POSICIONE("SC5",1,SD2->(D2_FILIAL+D2_PEDIDO),"C5_RECISS")
		EndIf


		/*If Select('QrySE1') > 0
			QrySE1->( dbCloseArea() )
		Endif

		cQuery := cCRLF + "	SELECT  "
		cQuery += cCRLF + "		E1_IRRF "
		cQuery += cCRLF + "	FROM "
		cQuery += cCRLF + RetSqlName('SE1') + " SE1 "
		cQuery += cCRLF + "	WHERE "
		cQuery += cCRLF + "		E1_FILIAL 		= '" + xFilial('SE1') + "' "
		cQuery += cCRLF + "		AND E1_CLIENTE 	= '" + SD2->D2_CLIENTE + "' "
		cQuery += cCRLF + "		AND E1_LOJA 	= '" + SD2->D2_LOJA + "' "
		cQuery += cCRLF + "		AND E1_PREFIXO 	= '" + SD2->D2_SERIE + "' "
		cQuery += cCRLF + "		AND E1_NUM 		= '" + SD2->D2_DOC + "' "
		cQuery += cCRLF + "		AND E1_TIPO 	= 'NF' "
		cQuery += cCRLF + "		AND SE1.D_E_L_E_T_ = ' ' "

		DbUseArea(.T.,'TOPCONN',TcGenQry(,,ChangeQuery(cQuery)),'QrySE1',.T.,.T.)

		If QrySE1->( !EOF() )
			// _nValIR := QrySE1->E1_IRRF
			If QrySE1->E1_IRRF > 0
				_nValIR := SD2->D2_VALIRRF
			Endif
		Endif
		QrySE1->( dbCloseArea() )
	




		_nValor := _nVlTot - _nValIR  - SD2->D2_VALINS - IIF(cRecIss=="1".AND.SD2->D2_VALISS>0,SD2->D2_VALISS,0)//Iif(RetField("SC5",1,xFilial("SC5")+SD2->D2_PEDIDO,"C5_RECISS=='1'"), SD2->D2_VALISS, 0)
		*/
	_nValor := _nVlTot - SD2->D2_VALINS - IIF(cRecIss=="1".AND.SD2->D2_VALISS>0,SD2->D2_VALISS,0)//Iif(RetField("SC5",1,xFilial("SC5")+SD2->D2_PEDIDO,"C5_RECISS=='1'"), SD2->D2_VALISS, 0)
	EndIf

Return(_nValor)

/*
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
�������������������������������������������������������������������������ͻ��
���Programa  � LPUSCRT  �Autor  � Experfite          � Data � 07/05/2014  ���
�������������������������������������������������������������������������͹��
���Descricao � Lan�amento 610/15 e 16 - CRT em Dolar                      ���
�������������������������������������������������������������������������͹��
���Uso       � AMBIPAR                                                    ���
�������������������������������������������������������������������������ͼ��
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
*/


User Function LPUSCRT()
	Local _nValor := 0
	Local _aAreas

	If SD2->D2_SERIE # "RO" .And. SF4->F4_DUPLIC == "S" .And. SD2->D2_TIPO # "D" .And. !(AllTrim(SD2->D2_CF) $ "5551,6551,5553,6553")

		//-- Converte os Valores do CRT em d�lar na Getel
		If AllTrim(SF2->F2_ESPECIE) == "CTR" .And. SF2->F2_MOEDA == 2
			_nValor := SD2->D2_VALBRUT

			//-- Salva posicionamento das tabelas
			_aAreas := { DT6->(GetArea()), SE1->(GetArea()), GetArea() }

			//-- Posiciona CRT
			DT6->(DbSetOrder(1)) //-- DT6_FILIAL+DT6_FILDOC+DT6_DOC+DT6_SERIE
			If DT6->(DbSeek(xFilial("DT6",SF2->F2_FILIAL)+SF2->(F2_FILIAL+F2_DOC+F2_SERIE)))

				//-- Posiciona a Fatura pela filial de d�bito, se n�o encontrar, posiciona pela filial do Docto
				SE1->(dbSetOrder(2)) //-- E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
				If SE1->( MsSeek(xFilial("SE1",DT6->DT6_FILDEB)+DT6->(DT6_CLIDEV+DT6_LOJDEV+DT6_PREFIX+DT6_NUM) )) .Or.;
						SE1->( MsSeek(xFilial("SE1",DT6->DT6_FILDOC)+DT6->(DT6_CLIDEV+DT6_LOJDEV+DT6_PREFIX+DT6_NUM) ))
					_nValor := xMoeda(_nValor,SF2->F2_MOEDA,1,,,SE1->E1_TXMOEDA)
				ElseIf !Empty(DT6->DT6_TXMOED)
					_nValor := xMoeda(_nValor,SF2->F2_MOEDA,1,,,DT6->DT6_TXMOED)
				EndIf
			EndIf

			//-- Restaura posicionamento das tabelas
			aEval( _aAreas, {|xArea| RestArea(xArea) } )
		EndIf
	EndIf
Return(_nValor)




//Contabilizacao de juros
User Function LP53010(_cModo)
//Local _nValor := 0
//Local _nVlTot := 0
	Local _CRet := ""
//Local _aAreas
	Local _cQry	  := ""


	_cQry	  := "SELECT FAT.E2_NUM NUMFAT, ORI.E2_NUM NUMORI, ORI.E2_FATURA FATURA_ORI, FAT.E2_FORNECE FATFOR, FAT.E2_LOJA FATLOJ "
	_cQry	  += ", ORI.E2_FATFOR, ORI.E2_FATLOJ, ORI.E2_CCC CCC_ORI, ORI.E2_ITEMC ITEMC_ORI, ORI.E2_CLVLCR CLVLCR_ORI "
	_cQry	  += ", ORI.E2_ORIGEM ORIG_ORI, D1.D1_CC, D1.D1_ITEMCTA, D1.D1_CLVL "
	_cQry	  += "FROM " + RetSqlName('SE2') + " FAT "
	_cQry	  += "INNER JOIN " + RetSqlName('SE2') + " ORI ON ORI.E2_FILIAL = FAT.E2_FILIAL "
	_cQry	  += "							AND ORI.E2_FATURA = FAT.E2_NUM "
	_cQry	  += "							AND ORI.E2_FATFOR = FAT.E2_FORNECE "
	_cQry	  += "							AND ORI.E2_FATLOJ = FAT.E2_LOJA "
	_cQry	  += "INNER JOIN " + RetSqlName('SD1') + " D1 ON D1.D1_FILIAL = ORI.E2_FILIAL "
	_cQry	  += "						  AND D1.D1_DOC = ORI.E2_NUM "
	_cQry	  += "					     AND D1.D1_SERIE = ORI.E2_PREFIXO "
	_cQry	  += "					     AND D1.D1_FORNECE = ORI.E2_FORNECE "
	_cQry	  += "					     AND D1.D1_LOJA = ORI.E2_LOJA "
	_cQry	  += "WHERE FAT.D_E_L_E_T_ = ' ' "
	_cQry	  += "AND FAT.E2_FILIAL  = '" + SE2->E2_FILIAL + "'
	_cQry	  += "AND FAT.E2_NUM = '" + SE2->E2_NUM + "'
	_cQry	  += "AND FAT.E2_PREFIXO = '" + SE2->E2_PREFIXO + "'
	_cQry	  += "AND FAT.E2_PARCELA = '" + SE2->E2_PARCELA + "'
	_cQry	  += "AND FAT.E2_FORNECE = '" + SE2->E2_FORNECE + "'
	_cQry	  += "AND FAT.E2_LOJA    = '" + SE2->E2_LOJA    + "'


	TcQuery _cQry New Alias "QRY"

	If _cModo = "1" //Centro de Custo

		If !Empty(QRY->CCC_ORI)
			_CRet := QRY->CCC_ORI
		Else
			QRY->(dbGoTop())
			Do While ( QRY->(!Eof()) )

				If !Empty(_CRet)
					Exit
				EndIf
				If !Empty(QRY->D1_CC)
					_CRet := QRY->D1_CC
				EndIf

				QRY->(dbSkip())

			EndDo

		EndIf

	ElseIf _cModo = "2"

		If !Empty(QRY->ITEMC_ORI)
			_CRet := QRY->ITEMC_ORI
		Else
			QRY->(dbGoTop())
			Do While ( QRY->(!Eof()) )

				If !Empty(_CRet)
					Exit
				EndIf
				If !Empty(QRY->D1_ITEMCTA)
					_CRet := QRY->D1_ITEMCTA
				EndIf

				QRY->(dbSkip())
			EndDo
		EndIf

	ElseIf _cModo = "3"

		If !Empty(QRY->CLVLCR_ORI)
			_CRet := QRY->CLVLCR_ORI
		Else
			QRY->(dbGoTop())
			Do While ( QRY->(!Eof()) )

				If !Empty(_CRet)
					Exit
				EndIf
				If !Empty(QRY->D1_ITEMCTA)
					_CRet := QRY->D1_CLVL
				EndIf

				QRY->(dbSkip())
			EndDo
		EndIf
	EndIf
	QRY->(DbCloseArea())

Return(_cRet)




/*/{Protheus.doc} LP61013
StaticCall(AMBCTB,LP61006)
Chamado na LP 610 | Seq 006 (Chamado no CT5)

@type		function
@author		Cleverson
@since 		2021.02.18

@obs		Atualizacao 2021.02.18. Eurai Rapelli - XXX
@obs		Atualiza��o 2021.11.03. Cleverson Moraes - Chamado #73377
/*/
Static Function LP620006()
	Local _nValor 	:= 00
	Local _nValIR 	:= 00
	Local cQuery 	:= ''
	Local cCRLF 	:= CRLF



	If Select('QrySE1') > 0
		QrySE1->( dbCloseArea() )
	Endif

	cQuery := cCRLF + "	SELECT "
	cQuery += cCRLF + "		E1_IRRF "
	cQuery += cCRLF + "	FROM "
	cQuery += cCRLF + RetSqlName('SE1') + " SE1 "
	cQuery += cCRLF + "	WHERE "
	cQuery += cCRLF + "		E1_FILIAL 		= '" + xFilial('SE1') + "' "
	cQuery += cCRLF + "		AND E1_CLIENTE 	= '" + SF2->F2_CLIENTE + "' "
	cQuery += cCRLF + "		AND E1_LOJA 	= '" + SF2->F2_LOJA + "' "
	cQuery += cCRLF + "		AND E1_PREFIXO 	= '" + SF2->F2_SERIE + "' "
	cQuery += cCRLF + "		AND E1_NUM 		= '" + SF2->F2_DOC + "' "
	cQuery += cCRLF + "		AND E1_TIPO 	= 'NF' "
	cQuery += cCRLF + "		AND SE1.D_E_L_E_T_ = ' ' "

	DbUseArea(.T.,'TOPCONN',TcGenQry(,,ChangeQuery(cQuery)),'QrySE1',.T.,.T.)

	If QrySE1->( !EOF() )
		// _nValIR := QrySE1->E1_IRRF
		If QrySE1->E1_IRRF > 0
			_nValIR := QrySE1->E1_IRRF
		Endif
	Endif
	QrySE1->( dbCloseArea() )

	_nValor := _nValIR

Return( _nValor )









#Include "Totvs.ch"

/**
* Fun��o		: 	LP610001
* Autor			:	Cleverson
* Data			:	17/03/2021
* Descricao		:	Retorna Conta Contabil de acordo com o tipo do produto
* Parametros	:	Nenhum
* Retorno		:   .T.
* Onde � usado 	: 	� executado na conta cr�dito do lan�amento padr�o 610/001 (campo CT5_CREDIT)
* Atualizacao   :   2022.02.01. Natannia Santos - Chamado #76988
* Regra atual LP:
* IIF(SB1->B1_TIPO$"SS/MO/ST".AND.SD2->D2_SERIE<>"F  ",3110201,IIF(SB1->B1_TIPO$"SU",3110103,IIF(SB1->B1_TIPO$"CS",3110216,IIF(SD2->D2_SERIE$"500,700",3110202,IIF(SD2->D2_SERIE$"F  ",3110301,3110101)))))
* Chamado #67327 - 20210308589069 - Ajustar o LP de provis�o de receita LP 610/001 para considerar o TIPO "SE" que foi criado para contabilizar na conta 3110203
* Chamado #67164 - 20210303587396 - Ajustar o LP de provis�o de receita LP 610/001 para considerar o TIPO "TD" que foi criado para contabilizar na conta 3110206
* Chamado #71052 - 20210624638699 - Ajustar o LP de provis�o de receita LP 610/001 para considerar o TIPO "AM" que foi criado para contabilizar na conta 3110214
* Chamado #76988 - 20220111757424 - Ajustar o LP de provis�o de receita LP 610/001 para considerar o TIPO "RM" que foi criado para contabilizar na conta 3110105
*/


User Function LP610001 ()

Local cConta  := ""
	
	IF SB1->B1_TIPO$"SS/MO/ST".AND.SD2->D2_SERIE<>"F  "
		cConta := "3110201"
		
	ELSEIF SB1->B1_TIPO$"SU"
		cConta :=  "3110103"
		
	ELSEIF SB1->B1_TIPO$"CS
		cConta := "3110216"

	ELSEIF SB1->B1_TIPO$"TD"
		cConta :=  "3110206"
		
	ELSEIF SB1->B1_TIPO$"SE
		cConta := "3110219"
		
	ELSEIF SB1->B1_TIPO$"SX
		cConta := "3110203"	
	
	ELSEIF SB1->B1_TIPO$"AM"
		cConta := "3110214"		
	
	ELSEIF SB1->B1_TIPO$"MT"
		cConta := "3110221"

	ELSEIF SB1->B1_TIPO$"RM"
	    cConta := "3110105"
	
	ELSEIF SD2->D2_SERIE$"500,700"
		cConta := "3110202"
		
	ELSEIF SD2->D2_SERIE$"F  "
		cConta := "3110301"

			
	ELSE 
		cConta := "3110101"
		
	ENDIF  
	
Return cConta
