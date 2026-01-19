#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³ KFAT076  ³ Autor ³ MARCOS MARTINS        ³ Data ³ 05/10/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de Faturamento                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 17.11.99 ³Marcelo Cardoso³Inclusao das perguntas Cliente(De/Ate) e    ³±±
±±³          ³               ³Grupo de Clientes                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function kfat076()
	
	//ÚÄÅ KFT076 ÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametro    ³
	//³ mv_par01      Data Inicio              ³
	//³ mv_par02      Data Fim                 ³
	//³ mv_par03      Da Zona                  ³
	//³ mv_par04      Ate a Zona               ³
	//³ mv_par05      Vendedor de              ³
	//³ mv_par06      Vendedor ate             ³
	//³ mv_par07      Grupo de Produto de      ³
	//³ mv_par08      Grupo de Produto Ate     ³
	//³ mv_par09      Produto de               ³
	//³ mv_par10      Produto Ate              ³
	//³ mv_par11      Considera Devolucao ?    ³
	//³ mv_par12      Do Cliente               ³
	//³ mv_par13      Ate o Cliente            ³
	//³ mv_par14      Grupo de Cliente         ³
	//³ mv_par15      Analitico/Sintetico      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cPerg   :=Padr("KFT076",Len(SX1->X1_GRUPO))
	
	aLinha  := aOrd  :={}
	nLastKey:= 0
	cbcont  := 0
	li      := 80
	m_pag   := 1
	tamanho :="M"
	cString :="SD2"
	cbtxt   := space(10)
	cabec1  :="GRUPO  PRODUTO         NOME DO PRODUTO                   QTDE        Litros             R$"
	cabec2  := cabec3  :=""
	cDesc1  := OemToAnsi("Este programa tem como objetivo, demostrar o faturamento por")
	cDesc2  := OemToAnsi("Vend / Cliente / Produto")
	cDesc3  := OemToAnsi("Especifico Kibon.")
	aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
	nomeprog:= wnrel   :="KFAT076"
	titulo  :="Faturamento por / Setor / Cliente / Produto"
	cCancel := "*** CANCELADO PELO OPERADOR ***"
	
	_ValidPerg()
	Pergunte(cPerg,.F.)
	
	SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,tamanho)
	
	If nLastKey == 27
		Set Filter To
		Return
	Endif
	
	SetDefault(aReturn,cString)
	
	If nLastKey == 27
		Set Filter To
		Return
	Endif
	
	lAbortPrint := .F.
	Processa( { || _ApendDB() } )
	
	RptStatus({|lAbortPrint| RptDetail() })
	
Return(.t.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KFAT076   ºAutor  ³Microsiga           º Data ³  07/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _ApendDB()
	
	aCampos := {}
	AADD(aCampos, { "CODCLI"  ,"C", 06, 0 })
	AADD(aCampos, { "CODCAN"  ,"C", 02, 0 })
	AADD(aCampos, { "SEGUEM"  ,"C", 04, 0 })
	AADD(aCampos, { "NOMECLI" ,"C", 20, 0 })
	AADD(aCampos, { "VEND"    ,"C", 06, 0 })
	AADD(aCampos, { "TES"     ,"C", 01, 0 })
	AADD(aCampos, { "GRUPO"   ,"C", 04, 0 })
	AADD(aCampos, { "CODPROD" ,"C", 07, 0 })
	AADD(aCampos, { "NOMPROD" ,"C", 30, 0 })
	AADD(aCampos, { "QUANT"   ,"N", 09, 2 })
	AADD(aCampos, { "VALFAT"  ,"N", 15, 2 })
	AADD(aCampos, { "LITROS"  ,"N", 09, 2 })
	AADD(aCampos, { "POTENCIAL"  ,"C", 01, 0 }) //20171227
	
	cArq    := CriaTrab(aCampos,.T.)
	cArqInd := CriaTrab(NIL,.f.)
	cIndice := 'VEND+CODCLI+GRUPO+CODPROD+NOMPROD'
	dbUseArea(.T.,,cArq,"TMP",.F.,.F.)
	IndRegua("TMP",cArqInd,cIndice,,,"Selecionando Registros (KFAT076)...")
	
	cQuery := " SELECT A1.A1_COD, "
	cQuery += "        A1.A1_CODCAN, "
	cQuery += "        LEFT(A1.A1_NOME,20) AS A1_NOME, "
	cQuery += "        A1.A1_VEND, F4.F4_TPMOV, "
	cQuery += "        A1.A1_KNVPOTE, " //20171227	
	cQuery += "        D2.D2_GRUPO, "
	cQuery += "        B1.B1_SUBGPO, "
	cQuery += "        D2.D2_COD, "
	cQuery += "        B1.B1_DESC, "
	
	/*
	cQuery += "        SUM(D2.D2_QUANT) AS QUANTIDADE, "
	cQuery += "        SUM(D2.D2_TOTAL) AS VALORFAT, "
	cQuery += "        SUM(D2.D2_QTSEGUM) AS LITROS "
	*/
	//20190110 - AJUSTE PARA CONSIDERAR DEVOLUCAO

	//20230606 - Troca_Segunda_Unidade
	
	If ( MV_PAR11 == 1 )
	   //cQuery := cQuery + " AND D2.D2_QTDEDEV = 0"
	   //cQuery += "     SUM(D2.D2_QUANT-D2.D2_QTDEDEV) AS QUANTIDADE, "
	   //cQuery += "        SUM(D2.D2_TOTAL-D2.D2_VALDEV)       AS VALORFAT, "
	   //cQuery += "        SUM((D2.D2_QUANT-D2.D2_QTDEDEV)* B1.B1_CONV)      AS LITROS "
	   
	   
	    cQuery += "  (   SUM(D2.D2_QUANT)- "
	    cQuery += "isnull((select SUM(D1_QUANT) NOTA FROM SD1010 WHERE D_E_L_E_T_ = '' AND D1_FILIAL = '"+XfILIAL("SD1")+"' AND "  
		cQuery += "D1_FORNECE = A1_COD AND D1_TIPO = 'D' AND D1_NFORI = D2_DOC AND D1_COD = D2_COD "
		cQuery += " AND D1_TES   IN (" +MV_PAR26+ ")    ),0))   "	    
	    cQuery += " AS QUANTIDADE, "
	    
	   cQuery += "        SUM(D2.D2_TOTAL-D2.D2_VALDEV)       AS VALORFAT, "
	   
	   //cQuery += "        SUM((D2.D2_QUANT-D2.D2_QTDEDEV)* B1.B1_CONV)      AS LITROS "
	   
	   cQuery += "    ( SUM(D2.D2_QUANT)- "
	    cQuery += "isnull((select SUM(D1_QUANT) NOTA FROM SD1010 WHERE D_E_L_E_T_ = '' AND D1_FILIAL = '"+XfILIAL("SD1")+"' AND  "
		cQuery += "D1_FORNECE = A1_COD AND D1_TIPO = 'D' AND D1_NFORI = D2_DOC AND D1_COD = D2_COD "
		cQuery += " AND D1_TES   IN (" +MV_PAR26+ ")    ),0) ) * B1.B1_DCONV  "	    //Troca_Segunda_Unidade B1_CONV
	    cQuery += " AS LITROS "
		
	ELSE
		cQuery += "        SUM(D2.D2_QUANT) AS QUANTIDADE, "
		cQuery += "        SUM(D2.D2_TOTAL) AS VALORFAT, "
		//Troca_Segunda_Unidade cQuery += "        SUM(D2.D2_QTSEGUM) AS LITROS "
		cQuery += "        SUM(ROUND(D2.D2_QUANT*B1.B1_DCONV,3)) AS LITROS "
	EndIf
	//20191001
	cQuery += "        ,D2.D2_DOC "
	
	cQuery += "   FROM "+RetSqlName("SD2")+" D2, "
	cQuery += "        "+RetSqlName("SB1")+" B1, "
	cQuery += "        "+RetSqlName("SA1")+" A1, "
	cQuery += "        "+RetSqlName("SC5")+" C5, "
	cQuery += "        "+RetSqlName("SF4")+" F4 "
	cQuery += "  WHERE D2.D_E_L_E_T_ = '' "
	cQuery += "    AND B1.D_E_L_E_T_ = '' "
	cQuery += "    AND A1.D_E_L_E_T_ = '' "
	cQuery += "    AND F4.D_E_L_E_T_ = '' "
	cQuery += "    AND C5.D_E_L_E_T_ = '' "
	cQuery += "    AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"'"
	cQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"'"
	cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"'"
	cQuery += "    AND F4.F4_FILIAL  = '"+XFILIAL("SF4")+"'"
	cQuery += "    AND C5.C5_FILIAL  = '"+XFILIAL("SC5")+"'"
	cQuery += "    AND D2.D2_COD     = B1.B1_COD "
	cQuery += "    AND D2.D2_CLIENTE = A1.A1_COD "
	cQuery += "    AND D2.D2_TES     = F4.F4_CODIGO "
	cQuery += "    AND C5.C5_NUM     = D2.D2_PEDIDO ""
	//cQuery += "    AND F4.F4_TPMOV   = '01' "
	cQuery += "    AND F4.F4_CALCLIT = 'S' "
	cQuery += "    AND F4.F4_CODIGO   BETWEEN '"+MV_PAR16+"' AND '"+MV_PAR17+"' "
	cQuery += "    AND D2.D2_EMISSAO  BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
	//cQuery += "    AND A1.A1_Vadmin	admin	END     BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
	cQuery += "    AND A1.A1_VEND     BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
	cQuery += "    AND A1.A1_COD      BETWEEN '"+MV_PAR12+"' AND '"+MV_PAR13+"' "
	cQuery += "    AND A1.A1_WTIPNEG  BETWEEN '"+MV_PAR22+"' AND '"+MV_PAR23+"' "
	cQuery += "    AND A1.A1_CODCAN   BETWEEN '"+MV_PAR20+"' AND '"+MV_PAR21+"' "
	cQuery += "    AND B1.B1_GRUPO    BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
	cQuery += "    AND B1.B1_SUBGPO   BETWEEN '"+MV_PAR18+"' AND '"+MV_PAR19+"' "
	cQuery += "    AND B1.B1_COD      BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "
	cQuery += "    AND C5.C5_TABELA   BETWEEN '"+MV_PAR24+"' AND '"+MV_PAR25+"' "
	If Empty(mv_par14)
		cQuery += "    AND A1.A1_GRPVEN BETWEEN '      ' AND 'ZZZZZZ' "
	Else
		cQuery += "    AND A1.A1_GRPVEN = '"+MV_PAR14+"' "
	EndIf
	
	//20190110 - AJUSTE PARA CONSIDERAR DEVOLUCAO
	If ( MV_PAR11 == 1 )
	//   cQuery := cQuery + " AND D2.D2_QTDEDEV = 0"
	EndIf
	
	cQuery += " GROUP BY "
	cQuery += " A1.A1_VEND, "
	cQuery += "          A1.A1_COD , "
	cQuery += "          A1.A1_CODCAN , "
	cQuery += "          A1.A1_NOME , "
	cQuery += "          A1.A1_KNVPOTE, " //20171227
	cQuery += "          F4.F4_TPMOV, "
	cQuery += "          D2.D2_GRUPO, "
	cQuery += "          B1.B1_SUBGPO, "
	cQuery += "          D2.D2_COD, "
	cQuery += "          B1.B1_DESC, "
	cQuery += "          D2.D2_DOC, B1_DCONV " //20191001    //Troca_Segunda_Unidade B1_CONV
	cQuery += " ORDER BY A1.A1_VEND, "
	cQuery += "          A1.A1_COD , "
	cQuery += "          A1.A1_CODCAN , "
	cQuery += "          A1.A1_NOME , "
	cQuery += "          A1.A1_KNVPOTE, " //20171227	
	cQuery += "          F4.F4_TPMOV, "
	cQuery += "          D2.D2_GRUPO, "
	cQuery += "          B1.B1_SUBGPO, "
	cQuery += "          D2.D2_COD, "
	cQuery += "          B1.B1_DESC, B1_DCONV "
	//cQuery := ChangeQuery(cQuery)
	TCQuery cQuery NEW ALIAS "QUERY1"
	MemoWrite("C:\KFAT076.TXT",cQuery)
	
	DbSelectArea("QUERY1")
	DbGoTop()
	While !eof()
	//20191001
		//_cqry := "select SUM(D1_QUANT)NOTA FROM SD1010 WHERE D_E_L_E_T_ = '' AND D1_FILIAL = '"+XfILIAL("SD1")+"' AND  
		//_cqry += "D1_FORNECE = '"+QUERY1->A1_COD+"' AND D1_TIPO = 'D' AND D1_NFORI = '"+QUERY1->D2_DOC+"' "
		//_cqry += " AND D1_TES   IN (" +MV_PAR26+ ")    )   "
	
		DbSelectArea("TMP")
		RecLock("TMP",.t.)
		TMP->CODCLI  := QUERY1->A1_COD
		TMP->CODCAN  := QUERY1->A1_CODCAN
		TMP->NOMECLI := QUERY1->A1_NOME
		TMP->VEND    := QUERY1->A1_VEND
		TMP->TES     := QUERY1->F4_TPMOV
		TMP->GRUPO   := QUERY1->D2_GRUPO
		TMP->CODPROD := QUERY1->D2_COD
		TMP->NOMPROD := QUERY1->B1_DESC
		TMP->QUANT   := QUERY1->QUANTIDADE
		TMP->VALFAT  := QUERY1->VALORFAT
		TMP->LITROS  := QUERY1->LITROS
		TMP->POTENCIAL:= QUERY1->A1_KNVPOTE //20171227
		MsUnLock()
		DbSelectArea("QUERY1")
		DbSkip()
		IncProc()
	EndDo
	
	DbSelectArea("QUERY1")
	DbCloseArea()
return(.t.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KFAT076   ºAutor  ³Microsiga           º Data ³  07/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RptDetail()
	
	DbSelectArea("TMP")
	DbGoTop()
	
	_cGrupo   := Space(04)
	_cCliente := _cVend  := Space(06)
	
	aTotGrp	:= {0,0,0,0}
	aTotCli	:= {0,0,0,0}
	aTotSet	:= {0,0,0,0}
	aTotZon	:= {0,0,0,0}
	aTotGer  := {0,0,0,0}
	aTotCan	:= {} //20150702 - calcular total por canal
	aTotPot	:= {} //20171227 - calcular total por potencial
	_ntotcli := 0
	_nCont   := 1
	
	While !EOF()
		
		If lAbortPrint
			li := li+1
			@ li,000 Psay cCancel
			li := li+1
			exit
		EndIf
		
		IncProc()
		
		If Li>=60
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
		Endif
		
		If _nCont == 1
			@ Li,000 Psay "Periodo de: "+DTOC(mv_par01)+" ate "+DTOC(mv_par02)
			Li := Li + 1
			_nCont ++
		EndIf
		
		If TMP->VEND <> _cVend
			@ Li,000 Psay "Vendedor  : "+TMP->VEND+" - "+AllTrim(Posicione("SA3",1,xFilial("SA3")+TMP->VEND,"A3_NOME"))
			Li := Li + 1
			_cVend := TMP->VEND
		Endif
		
		If TMP->CODCLI <> _cCliente
			//@ Li,000 Psay "Cliente: "+TMP->CODCLI+" - "+TMP->NOMECLI + " Canal:"+TMP->CODCAN - 20171227
			@ Li,000 Psay "Cliente: "+TMP->CODCLI+" - "+TMP->NOMECLI + " Potencial: "+TMP->POTENCIAL+IIF(TMP->POTENCIAL == "1", " Estrela", " Estrelas")+" Canal: "+TMP->CODCAN
			Li := Li + 2
			_cCliente := TMP->CODCLI
			_ntotcli  := _ntotcli + 1
		Endif
		
		If TMP->GRUPO <> _cGrupo
			@ Li,000 Psay "Grupo  : "+TMP->GRUPO+" - "+AllTrim(Posicione("SBM",1,xFilial("SBM")+TMP->GRUPO,"BM_DESC"))
			Li := Li + 1
			_cGrupo := TMP->GRUPO
		Endif
		
		
		If mv_par15 == 1  // analitico
			
			@ Li, 000 Psay TMP->GRUPO
			@ Li, 008 Psay TMP->CODPROD
			@ Li, 016 Psay TMP->NOMPROD
			@ Li, 051 Psay TMP->QUANT   Picture "@E 999,999,999"
			@ Li, 064 Psay TMP->LITROS  Picture "@E 999,999,999.99"
			@ Li, 080 Psay TMP->VALFAT  Picture "@E 999,999,999.99"
			Li := Li + 1
			
			For x:=1 to 4
				/*aTotGrp[x] := aTotGrp[x]+iif(x==1,QUANT,iif(x==2,LITROS,0))//,iif(x==3,VALFAT,0)))
				aTotCli[x] := aTotCli[x]+iif(x==1,QUANT,iif(x==2,LITROS,0))//,iif(x==3,VALFAT,0)))
				aTotSet[x] := aTotSet[x]+iif(x==1,QUANT,iif(x==2,LITROS,0))//,iif(x==3,VALFAT,0)))
				aTotZon[x] := aTotZon[x]+iif(x==1,QUANT,iif(x==2,LITROS,0))//,iif(x==3,VALFAT,0)))
				aTotGer[x] := aTotGer[x]+iif(x==1,QUANT,iif(x==2,LITROS,0))//,iif(x==3,VALFAT,0)))
				*/
				
				 aTotGrp[x] := aTotGrp[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,0)))
				 aTotCli[x] := aTotCli[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,0)))
				 aTotSet[x] := aTotSet[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,0)))
				 aTotZon[x] := aTotZon[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,0)))
				 aTotGer[x] := aTotGer[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,0)))
			Next

			//20171227 - totaliza por potencial
			_nPosPot := aScan(aTotPot, {|x| x[1] = TMP->POTENCIAL})
			if _nPosPot == 0
				_aClien := {TMP->CODCLI}
				//aAdd(aTotPot, {TMP->POTENCIAL, QUANT, LITROS, _aClien }) //2018116
				aAdd(aTotPot, {TMP->POTENCIAL, QUANT, LITROS, _aClien, VALFAT })
				//20151001 - incli no array nomes dos cliente para poder totalizar quandos tiveram venda
			Else
				aTotPot[_nPosPot][2] += QUANT
				aTotPot[_nPosPot][3] += LITROS
				If aScan(aTotPot[_nPosPot][4], TMP->CODCLI) == 0 // se o cliente não está nesta lista
					aadd(aTotPot[_nPosPot][4], TMP->CODCLI)
				Endif
				aTotPot[_nPosPot][5] += VALFAT //2018116
			Endif			
			
			//20150702 - totaliza o canal
			_nPos := aScan(aTotCan, {|x| x[1] = TMP->CODCAN})
			if _nPos == 0
				_aClien := {TMP->CODCLI}
				//aAdd(aTotCan, {TMP->CODCAN, QUANT, LITROS,_aClien })
				//20151001 - incli no array nomes dos cliente para poder totalizar quandos tiveram venda				
				aAdd(aTotCan, {TMP->CODCAN, QUANT, LITROS, _aClien, VALFAT }) //20181116	
			Else
				aTotCan[_nPos][2] += QUANT
				aTotCan[_nPos][3] += LITROS
				If aScan(aTotCan[_nPos][4], TMP->CODCLI) == 0 // se o cliente não está nesta lista
					aadd(aTotCan[_nPos][4], TMP->CODCLI)
				Endif
				aTotCan[_nPos][5] += VALFAT //2018116
			Endif
			
			DbSkip()
			
			If TMP->GRUPO <> _cGrupo .or. eof() .or. TMP->CODCLI <> _cCliente
				@ Li,000 Psay "Total do Grupo  : "+_cGrupo
				@ Li, 051 Psay aTotGrp[1] Picture "@E 999,999,999"
				@ Li, 064 Psay aTotGrp[2] Picture "@E 999,999,999.99"
				@ Li, 080 Psay aTotGrp[3] Picture "@E 999,999,999.99"
				@ Li, 100 Psay aTotGrp[4] Picture "@E 999,999,999.99"
				aTotGrp := {0,0,0,0}
				_cGrupo := 'zxcv'
				Li := Li + 2
			Endif
			
		Else  // sintetico
			
			For x:=1 to 4
				/*aTotGrp[x] := aTotGrp[x]+iif(x==1,QUANT,iif(x==2,LITROS,0))//,iif(x==3,VALFAT,0)))
				aTotCli[x] := aTotCli[x]+iif(x==1,QUANT,iif(x==2,LITROS,0))//,iif(x==3,VALFAT,0)))
				aTotSet[x] := aTotSet[x]+iif(x==1,QUANT,iif(x==2,LITROS,0))//,iif(x==3,VALFAT,0)))
				aTotZon[x] := aTotZon[x]+iif(x==1,QUANT,iif(x==2,LITROS,0))//,iif(x==3,VALFAT,0)))
				aTotGer[x] := aTotGer[x]+iif(x==1,QUANT,iif(x==2,LITROS,0))//,iif(x==3,VALFAT,0)))
				*/
				
				 aTotGrp[x] := aTotGrp[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,0)))
				 aTotCli[x] := aTotCli[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,0)))
				 aTotSet[x] := aTotSet[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,0)))
				 aTotZon[x] := aTotZon[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,0)))
				 aTotGer[x] := aTotGer[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,0)))
			Next

			//20171227 - totaliza por potencial
			_nPosPot := aScan(aTotPot, {|x| x[1] = TMP->POTENCIAL})
			if _nPosPot == 0
				_aClien := {TMP->CODCLI}
				//aAdd(aTotPot, {TMP->POTENCIAL, QUANT, LITROS, _aClien }) //2018116
				aAdd(aTotPot, {TMP->POTENCIAL, QUANT, LITROS, _aClien, VALFAT })
				//20151001 - incli no array nomes dos cliente para poder totalizar quandos tiveram venda
			Else
				aTotPot[_nPosPot][2] += QUANT
				aTotPot[_nPosPot][3] += LITROS
				If aScan(aTotPot[_nPosPot][4], TMP->CODCLI) == 0 // se o cliente não está nesta lista
					aadd(aTotPot[_nPosPot][4], TMP->CODCLI)
				Endif
				aTotPot[_nPosPot][5] += VALFAT //2018116
			Endif				
			
			//20150702 - totaliza o canal
			_nPos := aScan(aTotCan, {|x| x[1] = TMP->CODCAN})
			if _nPos == 0
				_aClien := {TMP->CODCLI}
				//aAdd(aTotCan, {TMP->CODCAN, QUANT, LITROS,_aClien })//20151001 - incli no array nomes dos cliente para poder totalizar quandos tiveram venda
				aAdd(aTotCan, {TMP->CODCAN, QUANT, LITROS, _aClien, VALFAT }) //20181116
			Else
				aTotCan[_nPos][2] += QUANT
				aTotCan[_nPos][3] += LITROS
				If aScan(aTotCan[_nPos][4], TMP->CODCLI) == 0 // se o cliente não está nesta lista
					aadd(aTotCan[_nPos][4], TMP->CODCLI)
				Endif
				aTotCan[_nPos][5] += VALFAT //2018116
			Endif
			
		
			
			DbSkip()
			
			If TMP->GRUPO <> _cGrupo .or. eof() .or. TMP->CODCLI <> _cCliente
				Li := Li - 1
				@ Li, 051 Psay aTotGrp[1] Picture "@E 999,999,999"
				@ Li, 064 Psay aTotGrp[2] Picture "@E 999,999,999.99"
				@ Li, 080 Psay aTotGrp[3] Picture "@E 999,999,999.99"
				@ Li, 100 Psay aTotGrp[4] Picture "@E 999,999,999.99"
				aTotGrp := {0,0,0,0}
				_cGrupo := 'zxcv'
				Li := Li + 1
			Endif
			
		Endif
		
		If TMP->CODCLI <> _cCliente
			@ Li,000 Psay "Total do Cliente: "
			@ Li, 051 Psay aTotCli[1] Picture  "@E 999,999,999"
			@ Li, 064 Psay aTotCli[2] Picture  "@E 999,999,999.99"
			@ Li, 080 Psay aTotCli[3] Picture  "@E 999,999,999.99"
			@ Li, 100 Psay aTotCli[4] Picture  "@E 999,999,999.99"
			Li := Li + 1
			@ Li,00 Psay __PrtFatLine() //replicate('-',132)
			aTotCli := {0,0,0,0}
			Li := Li + 2
		Endif
		
		If TMP->VEND <> _cVend
			@ Li,000 Psay "Total do Vendedor  : "+_cVend
			@ Li, 051 Psay aTotSet[1] Picture "@E 999,999,999"
			@ Li, 064 Psay aTotSet[2] Picture "@E 999,999,999.99"
			@ Li, 080 Psay aTotSet[3] Picture "@E 999,999,999.99"
			@ Li, 100 Psay aTotSet[4] Picture "@E 999,999,999.99"
			Li := Li + 2
			@ Li,00 pSay replicate('==',61)
			aTotSet := {0,0,0,0}
			Li := Li + 2
		Endif
		
		
	End
	
	If !lAbortPrint
		Li := Li + 1
		@ Li, 000 Psay "Total Geral     : "
		@ Li, 051 Psay aTotGer[1] Picture "@E 999,999,999"
		@ Li, 064 Psay aTotGer[2] Picture "@E 999,999,999.99"
		@ Li, 080 Psay aTotGer[3] Picture "@E 999,999,999.99"
		@ Li, 100 Psay aTotGer[4] Picture "@E 999,999,999.99"
		
		Li := Li + 1
		
		//20171227 Total por potencial
		If Li>=60
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
		Endif]
		@ Li,000 Psay "Total por Potencial: "
		Li := Li + 1
		For nx := 1 to len(aTotPot)
			
			@ Li, 000 Psay Left(aTotPot[nx][1]+IIF(TMP->POTENCIAL == "1", " Estrela", " Estrelas"),15) + " - " + CValToChar(Len(aTotPot[nx][4])) + " Clientes"
			//20181116 - @ Li, 051 Psay Len(aTotPot[nx][4]) Picture "@E 999,999,999"//tamanha do array representa quandos clientes comparam
			@ Li, 051 Psay aTotPot[nx][2]      Picture "@E 999,999,999"
			@ Li, 064 Psay aTotPot[nx][3]      Picture "@E 999,999,999.99"
			@ Li, 080 Psay aTotPot[nx][5]      Picture "@E 999,999,999.99" //20181116
		
			Li := Li + 1
			
		Next		
		
		//Total por canal
		If Li>=60
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
		Endif]
		@ Li,000 Psay "Total por Canal: "
		Li := Li + 1
		For nx := 1 to len(aTotCan)
			
			@ Li, 000 Psay Left(FBuscaCpo("SX5",1,xFilial("SX5")+"ZE"+Alltrim(aTotCan[nx][1]),"X5_DESCRI"),15) + " - " + CValToChar(Len(aTotCan[nx][4]))  + " Clientes"
			//20181116 - @ Li, 051 Psay Len(aTotCan[nx][4]) Picture "@E 999,999,999"//tamanha do array representa quandos clientes comparam
			@ Li, 051 Psay aTotCan[nx][2]      Picture "@E 999,999,999"
			@ Li, 064 Psay aTotCan[nx][3]      Picture "@E 999,999,999.99"
			@ Li, 080 Psay aTotCan[nx][5]      Picture "@E 999,999,999.99" //20181116
	
			Li := Li + 1
			
		Next
		
	EndIf
	
	li++
	li++
	
	If Li>=60
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	Endif
	
	
	@ li, 000 PSAY "Total clientes selecionados --> "+transform(_nTotcli,  "99999")
	
	DbSelectArea("TMP")
	DbCloseArea()
	
	If ( Li != 80 )
		roda(cbcont,cbtxt,tamanho)
	EndIf
	
	If ( aReturn[5]==1 )
		Set Print to
		dbCommitall()
		ourspool(wnrel)
	EndIf
	

	MS_Flush()
	
Return(.t.)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KFAT076   ºAutor  ³Microsiga           º Data ³  07/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _ValidPerg()
	
	cAlias := Alias()
	aRegs  :={}
	
	AADD(aRegs,{cPerg,"01","Data de            ?","Data de            ?","Data de            ?","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"02","Data ate           ?","Data ate           ?","Data ate           ?","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"03","Da zona            ?","Da zona            ?","Da zona            ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"04","Ate a zona         ?","Ate a zona         ?","Ate a zona         ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"05","Do vendedor        ?","Do vendedor        ?","Do vendedor        ?","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(aRegs,{cPerg,"06","Ate o vendedor     ?","Ate o vendedor     ?","Ate o vendedor     ?","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(aRegs,{cPerg,"07","Do grupo           ?","Do grupo           ?","Do grupo           ?","mv_ch7","C",04,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
	AADD(aRegs,{cPerg,"08","Ate o grupo        ?","Ate o grupo        ?","Ate o grupo        ?","mv_ch8","C",04,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
	AADD(aRegs,{cPerg,"09","Do produto         ?","Do produto         ?","Do produto         ?","mv_ch9","C",15,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
	AADD(aRegs,{cPerg,"10","Ate o produto      ?","Ate o produto      ?","Ate o produto      ?","mv_cha","C",15,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
	AADD(aRegs,{cPerg,"11","Considera devolucao?","Considera devolucao?","Considera devolucao?","mv_chb","N",01,0,0,"C","","mv_par11","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"12","Do cliente         ?","Do cliente         ?","Do cliente         ?","mv_chc","C",06,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
	AADD(aRegs,{cPerg,"13","Ate o cliente      ?","Ate o cliente      ?","Ate o cliente      ?","mv_chd","C",06,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
	AADD(aRegs,{cPerg,"14","Grupo de cliente   ?","Grupo de cliente   ?","Grupo de cliente   ?","mv_che","C",06,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","ACY",""})
	AADD(aRegs,{cPerg,"15","Analitico/Sintetico?","Analitico/Sintetico?","Analitico/Sintetico?","mv_chf","N",01,0,0,"C","","mv_par15","Analitico","","","","","Sintetico","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"16","De TES             ?","De TES             ?","De TES             ?","mv_chg","C",03,0,0,"G","","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","SF4",""})
	AADD(aRegs,{cPerg,"17","Ate TES            ?","Ate TES            ?","Ate TES            ?","mv_chh","C",03,0,0,"G","","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","SF4",""})
	AADD(aRegs,{cPerg,"18","Do Sub-grupo       ?","Do Sub-grupo       ?","Do Sub-grupo       ?","mv_chi","C",04,0,0,"G","","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","","Z6 ",""})
	AADD(aRegs,{cPerg,"19","Ate o Sub-grupo    ?","Ate o Sub-grupo    ?","Ate o Sub-grupo    ?","mv_chj","C",04,0,0,"G","","mv_par19","","","","","","","","","","","","","","","","","","","","","","","","","Z6 ",""})
	AADD(aRegs,{cPerg,"20","Do Canal           ?","Do Canal           ?","Do Canal           ?","mv_chl","C",06,0,0,"G","","mv_par20","","","","","","","","","","","","","","","","","","","","","","","","","ZE ",""})
	AADD(aRegs,{cPerg,"21","Ate o Canal        ?","Ate o Canal        ?","Ate o Canal        ?","mv_chm","C",06,0,0,"G","","mv_par21","","","","","","","","","","","","","","","","","","","","","","","","","ZE ",""})
	AADD(aRegs,{cPerg,"22","Do Segmento        ?","Do Segmento        ?","Do Segmento        ?","mv_chn","C",04,0,0,"G","","mv_par22","","","","","","","","","","","","","","","","","","","","","","","","","Z5 ",""})
	AADD(aRegs,{cPerg,"23","Ate o Segmento     ?","Ate o Segmento     ?","Ate o Segmento     ?","mv_cho","C",04,0,0,"G","","mv_par23","","","","","","","","","","","","","","","","","","","","","","","","","Z5 ",""})
	AADD(aRegs,{cPerg,"24","Da Tab. Preco      ?","Da Tab. Preco      ?","Da Tab. Preco      ?","mv_chp","C",03,0,0,"G","","mv_par24","","","","","","","","","","","","","","","","","","","","","","","","","DA0",""})
	AADD(aRegs,{cPerg,"25","Ate Tab. de Preco  ?","Ate Tab. de Preco  ?","Ate Tab. de Preco  ?","mv_chq","C",03,0,0,"G","","mv_par25","","","","","","","","","","","","","","","","","","","","","","","","","DA0",""})
	//20191001
	AADD(aRegs,{cPerg,"26","Tes Especifico?(',')","Ate Tab. de Preco  ?","Ate Tab. de Preco  ?","mv_chr","C",20,0,0,"G","","mv_par26","","","","","","","","","","","","","","","","","","","","","","","","","SF4",""})
	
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
	DbSelectArea(cAlias)
Return
