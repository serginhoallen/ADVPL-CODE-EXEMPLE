#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CPZA130  ³ Autor ³ Expedito Mendonca Jr  ³ Data ³06/11/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Importacao das movimentacoes da Radiografia Industrial     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_CPZA130()              			           			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Capaz                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function CPZA130()
Local oDlg,aDados:={},cPerg := "CPZ130"

// Atualiza arquivo de parametros SX1
// aDados := { 1.PERGUNT,2.PERSPA,3.PERENG,4.VARIAVL,5.TIPO,6.TAMANHO,7.DECIMAL,8.PRESEL,9.GSC,10.VALID,11.VAR01,12.DEF01,13.DEFSPA1,14.DEFENG1,15.CNT01,16.VAR02,17.DEF02,18.DEFSPA2,19.DEFENG2,20.CNT2,
//             21.VAR03,22.DEF03,23.DEFSPA3,24.DEFENG3,25.CNT3,26.VAR04,27.DEF04,28.DEFSPA4,29.DEFENG4,30.CNT4,31.VAR05,32.DEF05,33.DEFSPA5,34.DEFENG5,35.CNT5,36.F3,37.PYME,38.GRPSXG}
aAdd(aDados,{ "Diretorio origem" ,"" ,"" ,"mv_ch1","C",60       ,0,0,"G","U_MYSSVldD(@mv_par01)","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","" })
AjustaSx1( cPerg, aDados )

Pergunte(cPerg,.F.)

// Monta a tela para o processamento
DEFINE MSDIALOG oDlg TITLE OemToAnsi( "Importacao de movimentacoes da Radiografia Industrial" ) FROM 148,66 TO 364,568 PIXEL
	@ 12,17 TO 76,236 LABEL OemtoAnsi("Objetivo") OF oDlg PIXEL
	@ 21,22 SAY OemToAnsi("Este programa ira importar as movimentacoes de Radiografia Industrial para o servidor Protheus da Capaz.") OF oDlg PIXEL Size 208,48

	DEFINE SBUTTON FROM 082,017 TYPE 1  ENABLE OF oDlg ACTION Processa( {||C130Proc(@oDlg)}, "Aguarde...","Importando movimentacoes...")
	DEFINE SBUTTON FROM 082,050 TYPE 2  ENABLE OF oDlg ACTION ( oDlg:End() )
	DEFINE SBUTTON FROM 082,083 TYPE 5  ENABLE OF oDlg ACTION Pergunte(cPerg,.T.)
ACTIVATE DIALOG oDlg CENTER
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ C130PROC ³ Autor ³ Expedito Mendonca Jr  ³ Data ³06/11/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa a importacao das movimentacoes de radiografia     ³±±
±±³          ³ industrial.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ C130PROC(@ExpO1)           			           			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 - Objeto da dialog                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function C130Proc(oDlg)
Local nI,lInclui

// Verifica a existencia do arquivo do cabecalho das radiografias industriais
If !File(Alltrim(mv_par01)+"sz1010.dtc")
	MsgAlert("Arquivo "+Alltrim(mv_par01)+"sz1010.dtc nao encontrado!")
	Return NIL
Endif

// Verifica a existencia do arquivo dos itens das radiografias industriais
If !File(Alltrim(mv_par01)+"sz2010.dtc")
	MsgAlert("Arquivo "+Alltrim(mv_par01)+"sz2010.dtc nao encontrado!")
	Return NIL
Endif
                                                    
// Copia os arquivos da origem para o rootpath
FERASE("\sz1010.dtc")
FERASE("\sz1010.idx")
COPY FILE (Alltrim(mv_par01)+"sz1010.dtc") TO ("\sz1010.dtc")
FERASE("\sz2010.dtc")
FERASE("\sz2010.idx")
COPY FILE (Alltrim(mv_par01)+"sz2010.dtc") TO ("\sz2010.dtc")

// Abre os arquivos do diretorio \ para ler os dados das movimentacoes
dbUseArea(.T.,"CTREECDX","\sz1010.dtc",'DTC_SZ1',.T.,.F.)
IndRegua( "DTC_SZ1" , "\sz1010.idx" , "Z1_FILIAL+Z1_NOTE+Z1_NUM" ,,, "Aguarde selecionando registros...." )
	
dbUseArea(.T.,"CTREECDX","\sz2010.dtc",'DTC_SZ2',.T.,.F.)
IndRegua( "DTC_SZ2" , "\sz2010.idx" , "Z2_FILIAL+Z2_NOTE+Z2_NUM+Z2_ITEM" ,,, "Aguarde selecionando registros...." )

// Regua de processamento
dbSelectArea("DTC_SZ1")
ProcRegua(Lastrec())

Do While !Eof()
    
	// Grava o cabecalho
	dbSelectArea("SZ1")
	dbSetOrder(1)		// Z1_FILIAL+Z1_NOTE+Z1_NUM
	lInclui := !dbSeek( DTC_SZ1->Z1_FILIAL + DTC_SZ1->Z1_NOTE + DTC_SZ1->Z1_NUM , .F. )
	
	Reclock("SZ1",lInclui)
		for nI := 1 to fCount()
			&("SZ1->"+(Fieldname(nI))) := &("DTC_SZ1->"+(Fieldname(nI)))
		next		
	MsUnlock()
                                                       
 	// Grava os itens
 	dbSelectArea("DTC_SZ2")
 	dbSeek( DTC_SZ1->Z1_FILIAL + DTC_SZ1->Z1_NOTE + DTC_SZ1->Z1_NUM , .F. )
	Do While DTC_SZ2->Z2_FILIAL+DTC_SZ2->Z2_NOTE+DTC_SZ2->Z2_NUM == DTC_SZ1->Z1_FILIAL + DTC_SZ1->Z1_NOTE + DTC_SZ1->Z1_NUM .and. !Eof() 	
	            
	 	dbSelectArea("SZ2")
	 	dbSetOrder(1)		// Z2_FILIAL+Z2_NOTE+Z2_NUM+Z2_ITEM
	 	lInclui := !dbSeek( DTC_SZ2->Z2_FILIAL+DTC_SZ2->Z2_NOTE+DTC_SZ2->Z2_NUM+DTC_SZ2->Z2_ITEM , .F. )
		Reclock("SZ2",lInclui)
			for nI := 1 to fCount()
				&("SZ2->"+(Fieldname(nI))) := &("DTC_SZ2->"+(Fieldname(nI)))
			next		
		MsUnlock()     
	
		dbSelectArea("DTC_SZ2")	
		dbSkip()
	Enddo
	
	// Deleta itens que estao na SZ2 e nao estao na DTC_DZ2
 	dbSelectArea("SZ2")
 	dbSetOrder(1)		// Z2_FILIAL+Z2_NOTE+Z2_NUM+Z2_ITEM
 	dbSeek( DTC_SZ1->Z1_FILIAL + DTC_SZ1->Z1_NOTE + DTC_SZ1->Z1_NUM , .F. )
 	Do While SZ2->Z2_FILIAL+SZ2->Z2_NOTE+SZ2->Z2_NUM == DTC_SZ1->Z1_FILIAL + DTC_SZ1->Z1_NOTE + DTC_SZ1->Z1_NUM .and. !Eof()
 	
	 	dbSelectArea("DTC_SZ2") 		
        If !dbSeek( SZ2->Z2_FILIAL + SZ2->Z2_NOTE + SZ2->Z2_NUM + SZ2->Z2_ITEM , .F. )
       	 	dbSelectArea("SZ2")
			Reclock("SZ2",.F.)
				dbDelete()
			MsUnlock()			
		Endif	
                
		dbSelectArea("SZ2")
		dbSkip()
 	
 	Enddo
 	
 	// Grava na tabela de equipamentos os ultimos numero de relatorio e de filme
	dbSelectArea("SZE")
	dbSetOrder(1)		// ZE_FILIAL+ZE_CODEQUI
	dbSeek(xFilial("SZE")+DTC_SZ1->Z1_CODEQUI,.F.)
	Reclock("SZE",.F.)   
		SZE->ZE_NUMRELA := U_UltNumRel(DTC_SZ1->Z1_CODEQUI)
		SZE->ZE_NUMFIL := U_UltNumFilm(DTC_SZ1->Z1_CODEQUI)
	MsUnlock()
			    
	IncProc()		
			
	dbSelectArea("DTC_SZ1")
	dbSkip()

Enddo

// Executa a exclusao das radiografias industriais
Set Deleted Off
// Regua de processamento
dbSelectArea("DTC_SZ1")
dbGoTop()
ProcRegua(Lastrec())

Do While !Eof()

	If Deleted()		// Registro deletado
	
		// Deleta a radiografia industrial
		dbSelectArea("SZ1")
		dbSetOrder(1)		// Z1_FILIAL+Z1_NOTE+Z1_NUM
		If dbSeek( DTC_SZ1->Z1_FILIAL + DTC_SZ1->Z1_NOTE + DTC_SZ1->Z1_NUM , .F. )
		
		 	// Deleta os itens     
			dbSelectArea("SZ2")
			dbSetOrder(1)	// Z2_FILIAL+Z2_NOTE+Z2_NUM+Z2_ITEM
			dbSeek( DTC_SZ1->Z1_FILIAL + DTC_SZ1->Z1_NOTE + DTC_SZ1->Z1_NUM , .F. )
			Do While SZ2->Z2_FILIAL+SZ2->Z2_NOTE+SZ2->Z2_NUM == DTC_SZ1->Z1_FILIAL + DTC_SZ1->Z1_NOTE + DTC_SZ1->Z1_NUM .and. !Eof()
				RecLock('SZ2',.F.)
					dbDelete()
				MsUnLock()
				dbSkip()
			EndDo	 			
		
			// Deleta o cabecalho
			dbSelectArea("SZ1")			
			Reclock("SZ1",.F.)
				dbDelete()
			MsUnlock() 
		
		Endif	
		
	Endif
	
	IncProc()
     
	dbSelectArea("DTC_SZ1")
	dbSkip()

Enddo

Set Deleted On

DTC_SZ1->(dbCloseArea())
DTC_SZ2->(dbCloseArea())

// Exibe mensagem final
MsgInfo("Processamento finalizado!")

// Fecha a janela
oDlg:End()

Return NIL


// Funcao para retornar o ultimo numero do relatorio
User Function UltNumRel(cCodEquip)
Local cQuery,cUltNumRel
Local cAreaAnt := alias()

// Posiciona tabela SZE
dbSelectArea("SZE")
dbSetOrder(1)		// ZE_FILIAL+ZE_CODEQUI
dbSeek(xFilial("SZE")+cCodEquip,.F.)

// Monta a query
cQuery := "SELECT MAX(Z1_NUMRELA) MAXNUMRELA"
cQuery += " FROM "+RetSqlName("SZ1")+" SZ1"
cQuery += " WHERE Z1_FILIAL = '"+xFilial("SZ1")+"'"
cQuery += " AND Z1_CODEQUI = '"+cCodEquip+"'"
cQuery += " AND SZ1.D_E_L_E_T_ <> '*'"
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBSZ1",.T.,.T.)

cUltNumRel := TRBSZ1->MAXNUMRELA

TRBSZ1->(dbCloseArea())
dbSelectArea(cAreaAnt)

Return cUltNumRel


// Funcao para retornar o ultimo numero do filme
User Function UltNumFilm(cCodEquip)
Local cQuery,cUltNumFilm
Local cAreaAnt := alias()

// Monta a query
cQuery := "SELECT MAX(Z2_NUMFILM) MAXNUMFILM"
cQuery += " FROM "+RetSqlName("SZ2")+" SZ2, "+RetSqlName("SZ1")+" SZ1"
cQuery += " WHERE Z2_FILIAL = '"+xFilial("SZ2")+"'"
cQuery += " AND SZ2.D_E_L_E_T_ <> '*'"
// Relacionamento com SZ1
cQuery += " AND Z1_FILIAL = Z2_FILIAL"
cQuery += " AND Z1_NOTE = Z2_NOTE"
cQuery += " AND Z1_NUM = Z2_NUM"
cQuery += " AND Z1_CODEQUI = '"+cCodEquip+"'"
cQuery += " AND SZ1.D_E_L_E_T_ <> '*'"
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBSZ2",.T.,.T.)

cUltNumFilm := TRBSZ2->MAXNUMFILM

TRBSZ2->(dbCloseArea())
dbSelectArea(cAreaAnt)

Return cUltNumFilm