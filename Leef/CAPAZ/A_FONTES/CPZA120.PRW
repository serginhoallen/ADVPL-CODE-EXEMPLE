#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CPZA120  ³ Autor ³ Expedito Mendonca Jr  ³ Data ³19/06/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exportacao das movimentacoes da Radiografia Industrial     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_CPZA120()              			           			  ³±±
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
User Function CPZA120()
Local oDlg,aDados:={},cPerg := "CPZ120"

// Atualiza arquivo de parametros SX1
// aDados := { 1.PERGUNT,2.PERSPA,3.PERENG,4.VARIAVL,5.TIPO,6.TAMANHO,7.DECIMAL,8.PRESEL,9.GSC,10.VALID,11.VAR01,12.DEF01,13.DEFSPA1,14.DEFENG1,15.CNT01,16.VAR02,17.DEF02,18.DEFSPA2,19.DEFENG2,20.CNT2,
//             21.VAR03,22.DEF03,23.DEFSPA3,24.DEFENG3,25.CNT3,26.VAR04,27.DEF04,28.DEFSPA4,29.DEFENG4,30.CNT4,31.VAR05,32.DEF05,33.DEFSPA5,34.DEFENG5,35.CNT5,36.F3,37.PYME,38.GRPSXG}
aAdd(aDados,{ "Diretorio destino" ,"" ,"" ,"mv_ch1","C",60       ,0,0,"G","U_MYSSVldD(@mv_par01)","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","" })
AjustaSx1( cPerg, aDados )

// Monta a tela para o processamento
DEFINE MSDIALOG oDlg TITLE OemToAnsi( "Exportacao das movimentacoes da Radiografia Industrial" ) FROM 148,66 TO 364,568 PIXEL
	@ 12,17 TO 76,236 LABEL OemtoAnsi("Objetivo") OF oDlg PIXEL 
	@ 21,22 SAY OemToAnsi("Este programa ira exportar as movimentacoes do processo de Radiografia Industrial para que os dados sejam atualizados no servidor da Capaz.") OF oDlg PIXEL Size 208,48

	DEFINE SBUTTON FROM 082,017 TYPE 1  ENABLE OF oDlg ACTION Processa( {||C120Proc(@oDlg)}, "Aguarde...","Exportando movimentacoes...")
	DEFINE SBUTTON FROM 082,050 TYPE 2  ENABLE OF oDlg ACTION ( oDlg:End() )
	DEFINE SBUTTON FROM 082,083 TYPE 5  ENABLE OF oDlg ACTION Pergunte(cPerg,.T.)
ACTIVATE DIALOG oDlg CENTER
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ C120PROC ³ Autor ³ Expedito Mendonca Jr  ³ Data ³19/06/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa a exportacao das movimentacoes.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACProc(@ExpO1)           			           			  ³±±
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
Static Function C120Proc(oDlg)
Local cQuery,nQtdReg
Local cAreaAnt := alias()
Local cFilTmp,cNote,cNum

// Monta a query
cQuery := "SELECT COUNT(*) QTDREG"
cQuery += " FROM "+RetSqlName("SZ1")+" SZ1"
cQuery += " WHERE Z1_FILIAL = '"+xFilial("SZ1")+"'"
cQuery += " AND Z1_ULTATU >= '" + Alltrim(GetMV("ES_RIULTAT")) + "'"
cQuery += " AND SZ1.D_E_L_E_T_ <> '*'"
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBSZ1",.T.,.T.)
nQtdReg := TRBSZ1->QTDREG
dbCloseArea()

// Regua de processamento
ProcRegua(nQtdReg)

cQuery := "SELECT R_E_C_N_O_"
cQuery += " FROM "+RetSqlName("SZ1")+" SZ1"
cQuery += " WHERE Z1_FILIAL = '"+xFilial("SZ1")+"'"
cQuery += " AND Z1_ULTATU >= '" + Alltrim(GetMV("ES_RIULTAT")) + "'"
cQuery += " AND SZ1.D_E_L_E_T_ <> '*'"
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBSZ1",.T.,.T.)

// Cria um arquivo SZ1 e SZ2
dbSelectArea("SZ1")
aEstrut := DbStruct()
dbCreate("\sz1010.dtc",aEstrut,"CTREECDX")		

dbSelectArea("SZ2")
aEstrut := DbStruct()
dbCreate("\sz2010.dtc",aEstrut,"CTREECDX")		

// Abre o arquivo do diretorio \ para armazenar os dados das movimentacoes
dbUseArea(.T.,"CTREECDX","\sz1010.dtc",'DTC_SZ1',.T.,.F.)
dbUseArea(.T.,"CTREECDX","\sz2010.dtc",'DTC_SZ2',.T.,.F.)

dbSelectArea("TRBSZ1")
Do While !Eof()
           
	dbSelectArea("SZ1")
	dbGoTo(TRBSZ1->R_E_C_N_O_)
	
	// Grava o cabecalho
	dbSelectArea("DTC_SZ1")
	Reclock("DTC_SZ1",.T.)
		for nI := 1 to fCount()
			&("DTC_SZ1->"+(Fieldname(nI))) := &("SZ1->"+(Fieldname(nI)))
		next		
	MsUnlock()
                        
 	// Grava os itens      
 	dbSelectArea("SZ2")
 	dbSetOrder(1)		// Z2_FILIAL+Z2_NOTE+Z2_NUM+Z2_ITEM
 	dbSeek(xFilial("SZ2")+SZ1->Z1_NOTE+SZ1->Z1_NUM,.F.)
 	Do While SZ2->Z2_FILIAL+SZ2->Z2_NOTE+SZ2->Z2_NUM == xFilial("SZ2")+SZ1->Z1_NOTE+SZ1->Z1_NUM .and. !Eof()
 	                       
		dbSelectArea("DTC_SZ2")
		Reclock("DTC_SZ2",.T.)
			for nI := 1 to fCount()
				&("DTC_SZ2->"+(Fieldname(nI))) := &("SZ2->"+(Fieldname(nI)))
			next		
		MsUnlock() 	
		
		dbSelectArea("SZ2")
		dbSkip()
 	
 	Enddo
 		
	dbSelectArea("TRBSZ1")
	dbSkip()
	IncProc()
Enddo        

TRBSZ1->(dbCloseArea())

// Envia as radiografias deletadas
cQuery := "SELECT R_E_C_N_O_"
cQuery += " FROM "+RetSqlName("SZ1")+" SZ1"
cQuery += " WHERE Z1_FILIAL = '"+xFilial("SZ1")+"'"
cQuery += " AND Z1_ULTATU >= '" + Alltrim(GetMV("ES_RIULTAT")) + "'"
cQuery += " AND SZ1.D_E_L_E_T_ = '*'"
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBSZ1",.T.,.T.)
Do While !Eof()

	dbSelectArea("SZ1")
	dbGoTo(TRBSZ1->R_E_C_N_O_)
	cFilTmp := SZ1->Z1_FILIAL
	cNote := SZ1->Z1_NOTE
	cNum := SZ1->Z1_NUM
	
	// Confere se não existe registro com a mesma chave e outro recno nao deletado
	dbSelectArea("SZ1")
	dbSetOrder(1)		// Z1_FILIAL+Z1_NOTE+Z1_NUM
	If !dbSeek( cFilTmp+cNote+cNum , .F. )	
	
		dbSelectArea("SZ1")
		dbGoTo(TRBSZ1->R_E_C_N_O_)	
	
		// Grava a radiografia deletada (apenas cabecalho e suficiente)
		dbSelectArea("DTC_SZ1")
		Reclock("DTC_SZ1",.T.)
			for nI := 1 to fCount()
				&("DTC_SZ1->"+(Fieldname(nI))) := &("SZ1->"+(Fieldname(nI)))
			next		
			dbDelete()
		MsUnlock()  
		
	Endif		

	dbSelectArea("TRBSZ1")
	dbSkip()
Enddo
TRBSZ1->(dbCloseArea())

DTC_SZ1->(dbCloseArea())
DTC_SZ2->(dbCloseArea())

COPY FILE ("\sz1010.dtc") TO (Alltrim(mv_par01)+"sz1010.dtc")
//FERASE("\sz1010.dtc")
                     
COPY FILE ("\sz2010.dtc") TO (Alltrim(mv_par01)+"sz2010.dtc")
//FERASE("\sz2010.dtc")

PutMV("ES_RIULTAT",DTOS(Date())+Strtran(Time(),":",""))

// Exibe mensagem final
MsgInfo("Processamento finalizado!")

// Fecha a janela
oDlg:End()

Return NIL