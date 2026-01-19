/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³U_MTA410I ³ Autor ³ Expedito Mendonca Jr  ³ Data ³30/07/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de entrada na gravacao do pedido de venda, para      ³±±
±±³          ³ gravar campos no cabecalho e itens do pedido de venda.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_MTA410I()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Capaz                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function MTA410I()
Local cAreaAnt := alias()
Local aAreaAB8 := AB8->(Getarea())
Local aAreaSC6 := SC6->(Getarea())
Local aAreaSF4 := SF4->(Getarea())
Local aAreaSB1 := SB1->(Getarea())
Local cDescServ, cCondPg, cFormPg, cIncISS, cEstPres, cMunPres, cCCusto, cCValor, cCodISS

If Funname() == "TECA450"			// Ordem de servico

	// Busca dados na OS
	cQuery := "SELECT AB6_FORMPG, AB6_INCISS, AB6_CONPAG, AB6_ESTPRE, AB6_MUNPRE, AB6_CC, AB6_VEND1, AB6_VEND2, AB6_COMIS1, AB6_COMIS2, AB6_CLASSE"
	cQuery += " FROM "+RetSqlName("AB6")+" AB6"
	cQuery += " WHERE AB6_FILIAL = '"+xFilial("AB6")+"'"
	cQuery += " AND AB6_NUMOS = '"+Substr(SC6->C6_NUMOS,1,6)+"'"
	cQuery += " AND AB6.D_E_L_E_T_ <> '*'"
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBAB6",.T.,.T.)
	cCongPg := TRBAB6->AB6_CONPAG
	cFormPg := TRBAB6->AB6_FORMPG
	cIncISS := TRBAB6->AB6_INCISS
	cEstPres := TRBAB6->AB6_ESTPRE
	cMunPres := TRBAB6->AB6_MUNPRE
	cCCusto := TRBAB6->AB6_CC 
	cVend1 := TRBAB6->AB6_VEND1
	cVend2 := TRBAB6->AB6_VEND2
	nComis1 := TRBAB6->AB6_COMIS1
	nComis2 := TRBAB6->AB6_COMIS2 
	cCValor:= TRBAB6->AB6_CLASSE
	dbCloseArea()

	// Monta a descricao dos servicos
	cNumPed := SC5->C5_NUM
	cDescServ := ""
	dbSelectArea("SC6")
	dbSetOrder(1)		// C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
	dbSeek(xFilial("SC6")+cNumPed,.F.)
	Do While SC6->C6_FILIAL+SC6->C6_NUM == xFilial("SC6")+cNumPed .and. !Eof()
	
		dbSelectArea("AB8")
		dbSetOrder(1)		// AB8_FILIAL+AB8_NUMOS+AB8_ITEM+AB8_SUBITE
		If !dbSeek(xFilial("AB8")+SC6->C6_NUMOS,.F.)
			Alert("OS/Item/Subitem numero "+SC6->C6_NUMOS+" nao encontrada!")
		Endif
		
		dbSelectArea("SF4")
		dbSetOrder(1)
		dbSeek(xFilial("SF4")+SC6->C6_TES,.F.)
		
		dbSelectArea("SB1")
		dbSetOrder(1)	// B1_FILIAL+B1_COD
		dbSeek(xFilial("SB1")+SC6->C6_PRODUTO,.F.)
		cCodISS := SB1->B1_CODISS
		
		dbSelectArea("SBZ")
		dbSetOrder(1)	// B1_FILIAL+B1_COD
		If dbSeek(xFilial("SBZ")+SC6->C6_PRODUTO,.F.)
			cCodISS := SBZ->BZ_CODISS
		Endif
		                         
		// Grava codigo do servico
		SC6->C6_CODISS := cCodISS
			
		If !Empty(SF4->F4_LFISS) .and. SF4->F4_LFISS != "N"
					
			If SB1->B1_PERCMAT > 0 .and. AB8->AB8_MATAPL = "S"
				
				nPrcServ := Round( SC6->C6_VALOR * ( 1 - (SB1->B1_PERCMAT/100) ) , 2)
				nPrcMat := SC6->C6_VALOR - nPrcServ
					
				cDescItem := Alltrim(SB1->B1_COD) + " - " + Alltrim(SB1->B1_DESCEST) + " - VALOR " + Alltrim(Transform(nPrcServ,"@E 999,999,999.99"))
				cDescItem += " - MATERIAIS EMPREGADOS NA EXECUCAO DOS SERVICOS DO CODIGO " + Alltrim(SB1->B1_COD) + " - VALOR " + Alltrim(Transform(nPrcMat,"@E 999,999,999.99"))
					
			Else 
				
				cDescItem := Alltrim(SB1->B1_COD) + " - " + Alltrim(SB1->B1_DESCEST) + " - VALOR " + Alltrim(Transform(SC6->C6_VALOR,"@E 999,999,999.99"))
					
			Endif
				
			// Atualiza descricao do servico da NF
			cDescServ += cDescItem + " - "
								
		Endif
					     
		dbSelectArea("SC6")
		dbSkip()
	Enddo
		
	If !Empty(cDescServ)
		cDescServ := Left( cDescServ , Len(cDescServ) - 3 )
	Endif                           
	               	                                      
	// Grava dados no pedido
	SC5->C5_CONDPAG := cCondPg
	SC5->C5_FORMPG := cFormPg
	SC5->C5_INCISS := cIncISS
	SC5->C5_DESSERV	:= cDescServ
	If cFilAnt != "0103"		// Itajai nao precisa levar o estado e o municipio prestador de servico
   		SC5->C5_ESTPRES := cEstPres 
   		SC5->C5_MUNPRES := cMunPres
   	Endif	
	SC5->C5_CC := cCCusto   
	SC5->C5_VEND1 := cVend1
	SC5->C5_VEND2 := cVend2
	SC5->C5_COMIS1 := nComis1
	SC5->C5_COMIS2 := nComis2
	SC5->C5_CLASSE:= cCValor

Endif     

// Restaura o ambiente
Restarea(aAreaSC6)
Restarea(aAreaAB8)
Restarea(aAreaSF4)
Restarea(aAreaSB1)
dbSelectArea(cAreaAnt)

Return NIL