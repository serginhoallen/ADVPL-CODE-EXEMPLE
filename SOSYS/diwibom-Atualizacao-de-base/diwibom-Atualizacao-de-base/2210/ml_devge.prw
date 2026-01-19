#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_DEVGE ³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio Devolucoes Divibom                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdeÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Manutencao³ Data   ³Alteraçao efetuada                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdeÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³03/09/07³Incluida a coluna de litragem com os totais        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ML_DEVGE()

	Local nLin  := 80

	cString     := "SD1"
	titulo      := "Relatorio Devolucoes Divibom"
	cDesc1      := "Este programa ira emitir relatorio gerencial por vendedor conforme "
	cDesc2      := "os parametros estabelecidos                                        "
	cDesc3      := "Especifico para a distribuidora Divibom."
	tamanho     := "M"
	aReturn     := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
	cPerg       := "MLDEVG"
	nTipo       := 0
	cCancel     := "*** Cancelado Pelo Operador ***"
	lAbortPrint := .F.
	oText       := " "
	cbcont      := 0
	cbtext      := space(10)
	li          := 80
	m_pag       :=1
	nomeprog    := "ML_DEVGE"
	wnrel       := "ML_DEVGE"
	nLastKey    := 0

	//Verifica as perguntas selecionadas
	//_ValidPerg()
	Pergunte(cPerg,.F.)

	titulo := "Relatorio Devolucoes p/Vendedor"

	//                   1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2
	//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
	cabec1 := "DATA       N.FISCAL   VALOR DA NF     LITROS CLIENTE   NOME DO CLIENTE            MOTIVO                       DOC. ORIGEM"
	cabec2 := ""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia controle para a funcao SETPRINT.                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	wnrel := SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

	If nLastKey==27
		Return
	Endif

	SetDefault(aReturn,cString)

	If nLastKey==27
		Return
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return


/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  01/02/11   º±±
	±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
	±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
	±±º          ³ monta a janela com a regua de processamento.               º±±
	±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
	±±ºUso       ³ Programa principal                                         º±±
	±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
	local nx
	_cVend    := "###"
	_ntotv    := 0
	_ntotl    := 0
	_ntotg    := 0
	_ntotg2   := 0
	_aTotal   := {}
	_vez      := 1
	_aArea    := GetArea()
	cTmpAlias := GetNextAlias()
	_sQuery   := ""

	_aTotGr   := {}


	_sQuery := " SELECT A3.A3_COD, "
	_sQuery += "        F1.F1_DTDIGIT, "
	_sQuery += "        F1.F1_DOC, "
	_sQuery += "        F1.F1_SERIE, "
	_sQuery += "        F1.F1_FORNECE, "
	_sQuery += "        F1.F1_LOJA, "
	_sQuery += "        SUM(ROUND(D1.D1_QUANT*B1.B1_DCONV,3)) AS LITROS, " //Troca_Segunda_Unidade SUM(D1.D1_QTSEGUM)
	_sQuery += "        SUM(D1.D1_TOTAL+D1.D1_DESPESA) AS TOTAL "          //SOSYS Sérgio CHAMADO #17520
	_sQuery += "   FROM "+RetSqlName("SA3")+" A3, "
	_sQuery += "        "+RetSqlName("SD1")+" D1, "
	_sQuery += "        "+RetSqlName("SF1")+" F1, "
	_sQuery += "        "+RetSqlName("SB1")+" B1, "
	_sQuery += "        "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND D1.D_E_L_E_T_ = '' "
	_sQuery += "    AND F1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND B1.D_E_L_E_T_ = '' "
	_sQuery += "    AND D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "
	_sQuery += "    AND F1.F1_FILIAL  = '"+XFILIAL("SF1")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	_sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
	_sQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
	_sQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
	_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
	_sQuery += "    AND D1.D1_TIPO    = 'D' "
	_sQuery += "    AND F1.F1_DOC     = D1.D1_DOC "
	_sQuery += "    AND F1.F1_SERIE   = D1.D1_SERIE "
	_sQuery += "    AND F1.F1_FORNECE = D1.D1_FORNECE "
	_sQuery += "    AND F1.F1_LOJA    = D1.D1_LOJA "
	_sQuery += "    AND D1.D1_COD     = B1.B1_COD "
	_sQuery += "    AND A1.A1_COORDE  BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
	_sQuery += "    AND A1.A1_VEND    BETWEEN '"+mv_par01+"' AND '"+mv_par02 + "' "
	If mv_par08 == 1
		_sQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
	Else
		_sQuery += "    AND D1.D1_DATORI BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
	Endif
	_sQuery += "    AND D1.D1_TES     = '"+mv_par05+"' "
	_sQuery += " GROUP BY A3.A3_COD, "
	_sQuery += "          F1.F1_DTDIGIT, "
	_sQuery += "          F1.F1_DOC, "
	_sQuery += "          F1.F1_SERIE, "
	_sQuery += "          F1.F1_FORNECE, "
	_sQuery += "          F1.F1_LOJA "
	_sQuery += " ORDER BY A3.A3_COD "
	_sQuery := ChangeQuery(_sQuery)
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.f.,.f.)
	TCSETFIELD(cTmpAlias,"F1_DTDIGIT","D")

	DbSelectArea(cTmpAlias)
	SetRegua(LastRec())

	//acrecenta os parametros no título
	If mv_par08 == 1

		Titulo += " Por Data Digitacao"
	Else
		Titulo += " Por Data Origem"
	Endif

	(cTmpAlias)->(dbgotop())
	Do While !(cTmpAlias)->(eof())

		IncRegua()

		If li > 58
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
			li:=8
		EndIf

		If _Vez == 1
			@ li, 000 PSAY "Periodo de "+DTOC(mv_par03)+" ate "+DTOC(mv_par04)+" TES selecionado: "+mv_par05
			li+=2
			_Vez := 2
		EndIf

		If _cVend <> (cTmpAlias)->a3_cod
			@ li, 001 PSAY "Vendedor: "+alltrim((cTmpAlias)->a3_cod)+" - "+;
				fBuscaCpo("SA3",1,xFilial("SA3")+(cTmpAlias)->a3_cod, "A3_NOME")
			li++
			_cVend := (cTmpAlias)->a3_cod
			_nvez  := 2
		endif

		@ li, 000 PSAY (cTmpAlias)->f1_dtdigit     PICTURE "99/99/99"
		@ li, 011 PSAY (cTmpAlias)->f1_doc         PICTURE "@!"
		@ li, 021 PSAY (cTmpAlias)->total          PICTURE "@E 9,999,999.99"
		@ li, 035 PSAY (cTmpAlias)->litros         PICTURE "@E 99,999.99"
		@ li, 045 PSAY (cTmpAlias)->f1_fornece     PICTURE "@!"

		_aAreaTmp1 := GetArea()
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1")+(cTmpAlias)->f1_fornece+(cTmpAlias)->f1_loja)
		Do While !EOF() .and. SA1->A1_FILIAL == xFilial("SA1") .and. SA1->A1_COD == (cTmpAlias)->f1_fornece .and. SA1->A1_LOJA == (cTmpAlias)->f1_loja
			//@ li, 053 PSAY LEFT(SA1->A1_NOME,35)
			@ li, 053 PSAY LEFT(SA1->A1_NOME,25)
			DbSelectArea("SA1")
			DbSkip()
		EndDo
		RestArea(_aAreaTmp1)

		_aAreaTmp2 := GetArea()
		DbSelectArea("SZ2")
		DbSetOrder(1)
		DbSeek(xFilial("SZ2")+(cTmpAlias)->f1_doc+(cTmpAlias)->f1_serie+(cTmpAlias)->f1_fornece+(cTmpAlias)->f1_loja)
		Do While !Eof() .and. SZ2->Z2_FILIAL == xFilial("SZ2") .and. SZ2->Z2_NFISCAL == (cTmpAlias)->f1_doc .and. SZ2->Z2_SERIE == (cTmpAlias)->f1_serie .and. SZ2->Z2_CLIENTE == (cTmpAlias)->f1_fornece .and. SZ2->Z2_LOJA == (cTmpAlias)->f1_loja
			//20170921 Alteração realizada para exibir os "Outros" motivos na impressão (campo Z2_OUTROS)
			//		   Também realizado o tratamento caso o motivo seja maior que 25 caracteres.
			cMotivo := ""
			aMotivo := {}
			If !Empty(SZ2->Z2_OUTROS)
				cMotivo := AllTrim(SZ2->Z2_OUTROS)
			Else
				cMotivo := AllTrim(SZ2->Z2_MOTIVO)
			EndIf

			AADD(aMotivo,{SubStr(cMotivo,0,25),SubStr(cMotivo,26,25),SubStr(cMotivo,52,25)})

			@ li, 080 PSAY (aMotivo[1,1])

			DbSelectArea("SZ2")
			DbSkip()
		End Do

		RestArea(_aAreaTmp2)


		_aAreaTmp3 := GetArea()
		_cOrig := ""
		DbSelectArea("SD1")
		DbSetOrder(1)
		//D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
		If DbSeek(xFilial("SD1")+(cTmpAlias)->f1_doc+(cTmpAlias)->f1_serie+(cTmpAlias)->f1_fornece+(cTmpAlias)->f1_loja)
			Do While !Eof() .and. SD1->D1_FILIAL == xFilial("SD1") .and. SD1->D1_DOC == (cTmpAlias)->f1_doc .and. SD1->D1_SERIE == (cTmpAlias)->f1_serie .and. SD1->D1_FORNECE == (cTmpAlias)->f1_fornece .and. SD1->D1_LOJA == (cTmpAlias)->f1_loja

				If !_cOrig $ (SD1->D1_NFORI + SD1->D1_SERIORI + DTOC(SD1->D1_DATORI))
					If !Empty(_cOrig)
						li++
					Endif
					@ li, 110 PSAY SD1->D1_NFORI + SD1->D1_SERIORI + DTOC(SD1->D1_DATORI)

					_cOrig += SD1->D1_NFORI + SD1->D1_SERIORI + DTOC(SD1->D1_DATORI)
				Endif
				DbSelectArea("SD1")
				DbSkip()
			End Do
		Endif

		//20170921 - Caso seja maior que 25 caracteres realiza a impressão do restante do array nesse bloco.
		If len(cMotivo) > 25
			li++
			@ li, 080 PSAY (aMotivo[1,2])
			If len(aMotivo[1,3]) > 0
				li++
				@ li, 080 PSAY (aMotivo[1,3])
			EndIf
		EndIf

		RestArea(_aAreaTmp3)

		li++

		_ntotv  += (cTmpAlias)->total
		_ntotl  += (cTmpAlias)->litros
		_ntotg  += (cTmpAlias)->total
		_ntotg2 += (cTmpAlias)->litros

		(cTmpAlias)->(DbSkip())

		If _cVend <> (cTmpAlias)->a3_cod
			@ li, 001 PSAY "Total vendedor"
			@ li, 021 PSAY _ntotv     PICTURE "@E 9,999,999.99"
			@ li, 035 PSAY _ntotl     PICTURE "@E 99,999.99"
			li++
			//li++
			_ntotv:=0
			_ntotl:=0


			cTmpAlias2 := GetNextAlias()
			_sQuery   := ""
			_aAreaVen := GetArea()
			_sQuery := " SELECT A3.A3_COD, "
			_sQuery += "        D1.D1_GRUPO , "
			_sQuery += "        BM.BM_DESC , "
			//_sQuery += "        SUM(D1.D1_QTSEGUM) AS LITROS, "
			_sQuery += "        SUM(ROUND(D1.D1_QUANT*B1.B1_DCONV,3)) AS LITROS, " //Troca_Segunda_Unidade SUM(D1.D1_QTSEGUM)
			_sQuery += "        SUM(D1.D1_TOTAL) AS TOTAL "
			_sQuery += "   FROM "+RetSqlName("SA3")+" A3, "
			_sQuery += "        "+RetSqlName("SD1")+" D1, "
			_sQuery += "        "+RetSqlName("SB1")+" B1, "
			_sQuery += "        "+RetSqlName("SBM")+" BM, "
			_sQuery += "        "+RetSqlName("SA1")+" A1  "
			_sQuery += "  WHERE A3.D_E_L_E_T_ = '' "
			_sQuery += "    AND D1.D_E_L_E_T_ = '' "
			_sQuery += "    AND BM.D_E_L_E_T_ = '' "
			_sQuery += "    AND A1.D_E_L_E_T_ = '' "
			_sQuery += "    AND B1.D_E_L_E_T_ = '' "
			_sQuery += "    AND D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "
			_sQuery += "    AND BM.BM_FILIAL  = '"+XFILIAL("SBM")+"' "
			_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
			_sQuery += "    AND A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
			_sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
			_sQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
			_sQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
			_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
			_sQuery += "    AND D1.D1_COD     = B1.B1_COD "
			_sQuery += "    AND D1.D1_TIPO    = 'D' "
			_sQuery += "    AND BM.BM_GRUPO   = D1.D1_GRUPO "
			_sQuery += "    AND A1.A1_VEND   =  '"+_cVend+"' "
			If mv_par08 == 1
				_sQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
			Else
				_sQuery += "    AND D1.D1_DATORI BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
			Endif
			_sQuery += "    AND D1.D1_TES     = '"+mv_par05+"' "
			_sQuery += " GROUP BY A3.A3_COD, "
			_sQuery += "          D1.D1_GRUPO, "
			_sQuery += "          BM.BM_DESC "
			_sQuery += " ORDER BY A3.A3_COD,D1.D1_GRUPO "
			_sQuery := ChangeQuery(_sQuery)
			DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias2,.f.,.f.)
			TCSETFIELD(cTmpAlias2,"F1_DTDIGIT","D")

			DbSelectArea(cTmpAlias2)


			(cTmpAlias2)->(dbgotop())
			li++

			If li > 58
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
				li:=8
			EndIf

			Do While !(cTmpAlias2)->(eof())


				@ li, 001 PSAY (cTmpAlias2)->BM_DESC
				@ li, 021 PSAY (cTmpAlias2)->TOTAL     PICTURE "@E 9,999,999.99"
				@ li, 035 PSAY (cTmpAlias2)->LITROS    PICTURE "@E 99,999.99"
				li++


				_nPosA := aScan(_aTotGr,{|x| x[1] == (cTmpAlias2)->BM_DESC})
				If _nPosA = 0
					AADD(_aTotGr , {(cTmpAlias2)->BM_DESC, (cTmpAlias2)->TOTAL, (cTmpAlias2)->LITROS })
				Else
					_aTotGr[_nPosA][2] += (cTmpAlias2)->TOTAL
					_aTotGr[_nPosA][3] += (cTmpAlias2)->LITROS
				Endif

				(cTmpAlias2)->(DbSkip())
			End DO
			(cTmpAlias2)->(DbCloseArea())

			RestArea(_aAreaVen)
			li++
			li++



		EndIf

	Enddo
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	li++
	@ li, 001 PSAY "Total geral =>"
	@ li, 021 PSAY _ntotg  PICTURE "@E 9,999,999.99"
	@ li, 035 PSAY _ntotg2 PICTURE "@E 99,999.99"

	//Imprime totais por grupo
	For nx := 1 to len(_aTotGr)
		li++
		@ li, 001 PSAY _aTotGr[nx][1]
		@ li, 021 PSAY _aTotGr[nx][2] PICTURE "@E 9,999,999.99"
		@ li, 035 PSAY _aTotGr[nx][3] PICTURE "@E 99,999.99"
	Next

	Set Device To Screen
	Set Printer To

	If ( aReturn[5] = 1 )
		dbCommitAll()
		OurSpool(wnrel)
	Endif

	MS_FLUSH()

RETURN

/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±³Funcao    ³ VALIDPERG ³ Autor ³ Evandro Mugnol       ³ Data ³25/01/2008³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descricao ³ Cria perguntas no SX1. Se a pergunta ja existir, atualiza. ³±±
	±±³          ³ Se houver mais perguntas no SX1 do que as definidas aqui,  ³±±
	±±³          ³ deleta as excedentes do SX1.                               ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/*Static Function _ValidPerg()

	local _aArea  := GetArea ()
	local _aRegs  := {}
	local _aHelps := {}
	local _i      := 0
	local _j      := 0

	_aRegs = {}
	//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3    PYME   GRPSXG   HELP  PICTURE     IDFIL
	AADD(_aRegs,{cPerg, "01", "Vendedor De        ?          ", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",           "mv_par01", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3", "",    "",     "",   "",         "" })
	AADD(_aRegs,{cPerg, "02", "Vendedor Ate       ?          ", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",           "mv_par02", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3", "",    "",     "",   "",         "" })
	AADD(_aRegs,{cPerg, "03", "Periodo  De        ?          ", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",           "mv_par03", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
	AADD(_aRegs,{cPerg, "04", "Periodo  Ate       ?          ", "",    "",    "mv_ch4", "D", 08, 0,  0,     "G", "",           "mv_par04", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
	AADD(_aRegs,{cPerg, "05", "Filtra por TES     ?          ", "",    "",    "mv_ch5", "C", 03, 0,  0,     "G", "",           "mv_par05", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SF4", "",    "",     "",   "",         "" })
	AADD(_aRegs,{cPerg, "06", "Coordenador De     ?          ", "",    "",    "mv_ch6", "C", 06, 0,  0,     "G", "",           "mv_par06", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3", "",    "",     "",   "",         "" })
	AADD(_aRegs,{cPerg, "07", "Coordenador Ate    ?          ", "",    "",    "mv_ch7", "C", 06, 0,  0,     "G", "",           "mv_par07", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3", "",    "",     "",   "",         "" })
	AADD(_aRegs,{cPerg, "08", "Qual Data          ?          ", "",    "",    "mv_ch8", "N", 01, 0,  0,     "C", "",           "mv_par08", "Data Digitacao",   "",                 "",                 "",   "",   "Data Origem",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   ""   , "",    "",     "",   "",         "" })

	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelps = {}
	//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	AADD (_aHelps, {"01", {"Intervalo inicial de vendedor.          ", "                                        ", "                                        "}})
	AADD (_aHelps, {"02", {"Intervalo final de vendedor.            ", "                                        ", "                                        "}})
	AADD (_aHelps, {"03", {"Periodo inicial para analise das devo-  ", "luções.                                 ", "                                        "}})
	AADD (_aHelps, {"04", {"Periodo final para analise das devolu-  ", "ções.                                   ", "                                        "}})
	AADD (_aHelps, {"05", {"Caso seja informado o codigo de TES fil-", "tra as notas fiscais que foram lançadas ", " com esse código.                       "}})
	AADD (_aHelps, {"06", {"Intervalo inicial de coordenador.       ", "                                        ", "                                        "}})
	AADD (_aHelps, {"07", {"Intervalo final de coordenador.         ", "                                        ", "                                        "}})
	AADD (_aHelps, {"08", {"Define se o filtro sera feito pela data ", " de digitacao ou data do doc origem     ", "                                        "}})

	DbSelectArea ("SX1")
	DbSetOrder (1)
	For _i := 1 to Len (_aRegs)
		If ! DbSeek (cPerg + _aRegs [_i, 2])
			RecLock("SX1", .T.)
		Else
			RecLock("SX1", .F.)
		Endif
		For _j := 1 to FCount ()
			// Campos CNT nao sao gravados para preservar conteudo anterior.
			If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
				FieldPut(_j, _aRegs [_i, _j])
			Endif
		Next
		MsUnlock()
	Next

	// Deleta do SX1 as perguntas que nao constam em _aRegs
	DbSeek (cPerg, .T.)
	do while ! eof () .and. x1_grupo == cPerg
		if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
			reclock("SX1", .F.)
			dbdelete()
			msunlock()
		endif
		dbskip()
	enddo

	// Gera helps das perguntas
	For _i := 1 to Len (_aHelps)
		PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
	Next

	Restarea(_aArea)

Return*/
