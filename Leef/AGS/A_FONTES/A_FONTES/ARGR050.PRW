#INCLUDE "PROTHEUS.CH"
#Define  CRLF    (chr(13)+chr(10))
#Define C_CODNAT    1
#Define C_DESCNAT   2
#Define C_TOTPREV   3
#Define C_TOTREALIZ 4
#Define C_ANTECIP   5
#Define C_VENCIDOS  6   
#Define C_QTDCOLFIXAS 6
#Define C_QTDMULTNAT 4                              
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³U_ARGR050 ³ Autor ³ Expedito Mendonca Jr  ³ Data ³30/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio especifico de Fluxo de Caixa por natureza.       ³±±
±±³          ³                                                            ³±±
±±³          ³ Obs.: este relatorio esta considerando apenas as           ³±±
±±³          ³ movimentacoes realizadas na moeda 1.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_ARGR050()   					                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function ARGR050()
Local oDlg

// Monta a tela para o processamento
DEFINE MSDIALOG oDlg TITLE OemToAnsi( "Fluxo de Caixa por Natureza" ) FROM 148,66 TO 364,568 PIXEL
	@ 12,17 TO 76,236 LABEL OemtoAnsi("Objetivo") OF oDlg PIXEL 
	@ 21,22 SAY OemToAnsi("Este programa tem por objetivo gerar um arquivo .csv (Excel) com dados de Fluxo de Caixa por Natureza.") OF oDlg PIXEL Size 208,48

	DEFINE SBUTTON FROM 082,017 TYPE 1  ENABLE OF oDlg ACTION Processa( { |lEnd| U_A050Proc(@lEnd) } , "Aguarde...","Gerando fluxo de caixa por natureza..." , .T.)
	DEFINE SBUTTON FROM 082,050 TYPE 2  ENABLE OF oDlg ACTION ( oDlg:End() )
ACTIVATE DIALOG oDlg CENTER

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A050PROC ³ Autor ³ Expedito Mendonca Jr  ³ Data ³30/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Executa o processamento do fluxo de caixa por natureza     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A050PROC()        				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function A050PROC(lEnd)
Local cQuery,cQryCount,cQryOrd,nQtdNat
Local nI,nTotRealiz
Local aTpDescons,aTmp
Private aFluxoNat,nLin
Private cPerg := "ARGR050"
Private dDataRef := Date()
Private nQtDiasRealiz,nQtDiasPrev,nQtdColVar
Private cDirArq, cNomeArq 
Private cPictVal := PesqPict("SE5","E5_VALOR")
Private cTpDescons
Private nSldIni
Private aVDR
Private aFrtVen
Private aMonVen
Private aComVen
Private nPedCom := 0
Private nPedComTot := 0
Private nPedVen := 0
Private nPedVenTot := 0

Private nFrtVen := 0
Private nFrtVenTot := 0

// Cria grupo de perguntas
ARGR050PERG(cPerg)
             
// Abre a tela com as perguntas do processamento
If !Pergunte(cPerg,.T.)
	Return NIL
Endif

//tarasconi em 24.04.2014
If MV_PAR01 > dDataRef
	dDataRef := MV_PAR01     
EndIf

// Define tipos de titulos a serem desconsiderados
aTpDescons := ListAsArray(mv_par14,"/")
cTpDescons := ""
If !Empty(aTpDescons)
	For nI := 1 to Len(aTpDescons)
		cTpDescons += "'"+PadR(aTpDescons[nI],3)+"',"
	Next
	cTpDescons := Substr(cTpDescons,1,Len(cTpDescons)-1)
	cTpDescons := "("+cTpDescons+")"
Endif
                      
// Valida datas 
If mv_par01 > mv_par02
	Alert("Data inicial deve ser menor ou igual a data final")
	Return NIL
Endif

// Verifica se arquivo ja existe
If mv_par11 == 2		// .CSV 
	cDirArq := Alltrim(mv_par12)
	cNomeArq := Alltrim(mv_par13)
	If File(cDirArq+cNomeArq)
		If !MsgYesNo("Arquivo "+cDirArq+cNomeArq+" ja existe, deseja sobrescrever?","Fluxo de caixa por natureza")	
			Return NIL
		Endif
		fErase(cDirArq+cNomeArq)
	Endif	
Endif
	 
// Inicia processamento	
If !MsgYesNo("Confirma processamento?","Fluxo de caixa por natureza")
	Return NIL
Endif
		
// Le o cadastro de naturezas
cQuery := "SELECT ED_CODIGO, ED_DESCRIC"
cQuery += " FROM " + RetSqlName("SED") + " SED"
cQuery += " WHERE ED_FILIAL = '" + xFilial("SED") + "'"
cQuery += " AND ED_CODIGO BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "'"
cQuery += " AND SED.D_E_L_E_T_ <> '*'"
cQryOrd := " ORDER BY ED_CODIGO"
                    
// Primeiro, executa query de contagem dos registros
cQryCount := "SELECT COUNT(*) QTDTOT FROM ("
cQryCount += cQuery + ") TMP"
//MemoWrit( "\ARGR050_1.txt" , cQryCount )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryCount),"TRB",.T.,.T.)
nQtdNat := TRB->QTDTOT
dbCloseArea()
          
// Executa a query de selecao dos registros
cQuery += cQryOrd
//MemoWrit( "\ARGR050_1A.txt" , cQuery )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.T.,.T.)
If Alias() != "TRB"
	Alert("Erro ao executar a query de selecao de naturezas")
	Return NIL
EndIf	
    
// Regua de processamento
//nQtDiasRealiz := IIF( mv_par02 < dDataRef , mv_par02-mv_par01+1 , dDataRef-mv_par01+1 )
nQtDiasRealiz := IIF( mv_par02 < dDataRef , mv_par02-mv_par01+1 , dDataRef-mv_par01 )
nQtDiasPrev   := IIF( mv_par02 < dDataRef , 0 , mv_par02-dDataRef+1 )
nQtdColVar := nQtDiasRealiz + nQtDiasPrev		// Determina a quantidade de dias a ser considerada
ProcRegua(nQtdNat*nQtdColVar)

//tarasconi em 24.04.2014 - para casos em que queremos ter o fluxo fora do periodo de vigencia. exemplo estamos no dia 24.04 mas queremos de 01.05 a 31.05
If nQtDiasRealiz < 0
	nQtDiasRealiz := 0
	nQtDiasPrev   := mv_par02-mv_par01+1   
	nQtdColVar    := nQtDiasPrev+6
EndIf


// Preenche array com dados do fluxo de caixa por natureza
aFluxoNat := {}
Do While !Eof()
            
	nPedVenTot := nPedComTot := 0
	
	// Inicia preenchimento do array
	aAdd( aFluxoNat , Array(C_QTDCOLFIXAS+nQtdColVar) )
	nLin := Len(aFluxoNat)
	      
	// Preenche colunas fixas
	aFluxoNat[nLin,C_CODNAT]  	:= TRB->ED_CODIGO
	aFluxoNat[nLin,C_DESCNAT]  	:= TRB->ED_DESCRIC
	aFluxoNat[nLin,C_TOTPREV]  	:= 0	
	aFluxoNat[nLin,C_TOTREALIZ]	:= 0	
	aFluxoNat[nLin,C_ANTECIP]	:= 0	
	aFluxoNat[nLin,C_VENCIDOS]	:= 0				
	
	// Preenche colunas variaveis
	For nI := 1 to nQtdColVar
		aFluxoNat[ nLin , C_QTDCOLFIXAS+nI ] := 0
	Next
		
	// Preenche as colunas de realizados	
	If !lEnd
		A050Realiz(@lEnd)                  
	Endif	
	
	// Preenche as colunas de previstos
	If !lEnd	
		A050Prev(@lEnd)	
	Endif	
	
	// Preenche a coluna de recebimentos antecipados
	If !lEnd	
		A050RA(@lEnd)		
	Endif	

	// Preenche a coluna de titulos vencidos
	If !lEnd
		A050Venc(@lEnd)	
	Endif	
	
	// Preenche a coluna com o total previsto
	If !lEnd	
		A050TotPrev()
	Endif	
	
	// Verifica se foi cancelado o processamento
	If lEnd
		Alert("Processamento cancelado!")
		Exit
	Endif	
	
	// Preenche a coluna com o total realizado
	nTotRealiz := 0
	For nI := 1 to nQtDiasRealiz
		nTotRealiz += aFluxoNat[ nLin , C_QTDCOLFIXAS+nI ]
	Next
	aFluxoNat[nLin,C_TOTREALIZ]	:= nTotRealiz
	
	//tarasconi em 23.05.2014
	aFluxoNat[nLin,C_TOTPREV]	+= nTotRealiz
	
	// Preenche a coluna com o total previsto
	/*
	nTotPrevis := 0
	For nI := 1 to nQtDiasPrev
		nTotPrevis += aFluxoNat[ nLin , C_QTDCOLFIXAS+nI ]
	Next
	aFluxoNat[nLin,C_TOTPREV]	:= nTotPrevis
    */
    
	dbSelectArea("TRB")
	dbSkip()
		
Enddo
           
If !lEnd

	// Atualiza os valores previstos de acordo com os pedidos multi-natureza
	If MV_PAR08 == 1
		A50PVMultNat(.F.)
	EndIf
	                                                                                        
	// Exclui as linhas com valores previstos e realizados zerados
	If mv_par15 == 2
		aTmp := {}
		For nI := 1 to Len(aFluxoNat)
			If aFluxoNat[nI,C_TOTPREV] != 0 .or. aFluxoNat[nI,C_TOTREALIZ] != 0
				aAdd(aTmp,aFluxoNat[nI])
			Endif	
		Next
		aFluxoNat := aClone(aTmp)
	Endif
		
	// Preenche linhas de Aplicacoes / Emprestimos
	If MV_PAR09 == 1
	EndIf
	
	// Preenche linhas de Saldos Bancarios
	If MV_PAR10 == 1
		nSldIni := 0
		A50SldBanc()
	EndIf
	
Endif	

// Fecha area temporaria
dbSelectArea("TRB")
dbCloseArea()

// Saida da consulta
If !lEnd
	If mv_par11 == 1		// Tela
		A050Tela()
	Else					// Gera o arquivo .csv
		A050GeraCSV()
	Endif
Endif	
	
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A050REALIZ³ Autor ³ Expedito Mendonca Jr  ³ Data ³30/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calcula os valores realizados da natureza no fluxo de      ³±±
±±³          ³ caixa, ou seja, da data inicial ate ontem.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A050REALIZ(@lEnd)   				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A050REALIZ(lEnd)
Local nI,dDiaProc
Local cQuery
              
// Inicia processamento de calculo dos valores realizados
dDiaProc := mv_par01
For nI := 1 to nQtDiasRealiz

	// Verifica se foi cancelado o processamento
	If lEnd
		Exit
	Endif
         
 	// Executa a query do realizado
 	A50QRYREALIZ(dDiaProc,aFluxoNat[nLin,C_CODNAT],.F.)
	      
	// Preenche a linha referente ao dia processado
	aFluxoNat[nLin,C_QTDCOLFIXAS+nI] := TRB_REALIZ->VALOR
	
	// Fecha area temporaria
	dbSelectArea("TRB_REALIZ")
	dbCloseArea()
    
	// Incrementa contadores
	IncProc()
	dDiaProc++
	
Next
    
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A050PREV ³ Autor ³ Expedito Mendonca Jr  ³ Data ³30/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calcula os valores previstos da natureza no fluxo de caixa,³±±
±±³          ³ ou seja, de hoje ate a data final.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A050PREV(@lEnd)     				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A050PREV(lEnd)
Local nI,nJ,dDiaProc
Local cQuery   
//Local nPedCom,nPedVen
Private aPedCom,aPedVen 
//Private aVDR

// Preenche array com saldos de pedidos de compra nas datas
If MV_PAR07 == 1
	A050PedCom(aFluxoNat[nLin,C_CODNAT])
EndIf

// Preenche array com saldos de pedidos de venda nas datas
If MV_PAR08 == 1
	A050PedVen(aFluxoNat[nLin,C_CODNAT])
EndIf

// Preenche array com titulos VDR vencidos que, provavelmente, nao serao pagos. Estes titulos serao considerados para subtrair a previsao de entrada 7 dias apos o vencimento
If MV_PAR16 == 1
	A050VDR(aFluxoNat[nLin,C_CODNAT])
EndIf
              
// Inicia processamento de calculo dos valores previstos
dDiaProc := dDataRef
For nI := 1 to nQtDiasPrev

	// Verifica se foi cancelado o processamento
	If lEnd
		Exit
	Endif
	
 	// Executa a query do realizado
 	A50QRYPREV(dDiaProc,aFluxoNat[nLin,C_CODNAT],.F.)	
 	
	// Considera os titulos VDR
	//nVDR := 0
	//If MV_PAR16 == 1
	//	For nJ := 1 to Len(aVDR)
	//		If aVDR[nJ,3]+7 == dDiaProc
	//			nVDR += aVDR[nJ,4]
	//		Endif
	//	Next	
    //EndIf 	
         
	// Considera os pedidos de compra
	nPedCom := 0
	If MV_PAR07 == 1		
		For nJ := 1 to Len(aPedCom)
			If aPedCom[nJ,7] == dDiaProc
				nPedCom += aPedCom[nJ,8]
			Endif
		Next	
    EndIf
    
	// Considera os pedidos de venda
	nPedVen := 0
	If MV_PAR08 == 1
		For nJ := 1 to Len(aPedVen)
			If aPedVen[nJ,7] == dDiaProc
				nPedVen += aPedVen[nJ,8]
			Endif
		Next
    EndIf    
	      

	// Preenche a linha referente ao dia processado
	//aFluxoNat[nLin,C_QTDCOLFIXAS+nQtDiasRealiz+nI] := TRB_PREV->VALOR - nPedCom + nPedVen
	aFluxoNat[nLin,C_QTDCOLFIXAS+nQtDiasRealiz+nI] := TRB_PREV->VALOR - nPedCom + nPedVen //- nVDR
	
	nPedVenTot += nPedVen
	nPedComTot += nPedCom
	//aFluxoNat[nLin,C_TOTPREV]  	+= nPedVen

	// Fecha area temporaria
	dbSelectArea("TRB_PREV")
	dbCloseArea()

    nSum30207 := 0
	// Executa query dos previtos -tratamento VDR
 	A50QRYPREV(dDiaProc,aFluxoNat[nLin,C_CODNAT],.T.)	

	// Preenche com os dados previstos
	dbSelectArea("TRB_PREV")
	Do While !Eof()
				
		If ( Alltrim(aFluxoNat[nLin,C_CODNAT]) == '30207' .and. TRB_PREV->TIPO == 'VDR' )
	
			// Define se o titulo eh considerado de acordo com a quantidade de dias uteis que se passaram desde o seu vencimento
			dDataTmp := TRB_PREV->VENCREA
				
			nGI := 1
			Do While nGI <= 6 //mv_par17
				dDataTmp++
				If DataValida(dDataTmp) == dDataTmp
					nGI++
				Endif
			Enddo
	                    //se estiver vencido a mais de tres dias e for a mesma data de vencimento do fluxo
			//If TRB_PREV->VENCREA-3 < dDiaProc .and. dDataTmp == dDiaProc .and. TRB_PREV->VALOR > 0
			If Date() - TRB_PREV->VENCREA > 3 .and. dDataTmp == dDiaProc .and. TRB_PREV->VALOR > 0
               nSum30207 += TRB_PREV->VALOR * -1
	        EndIf
	
	    EndIf

	 	dbSkip()
	Enddo

	// Preenche a linha referente ao dia processado
	aFluxoNat[nLin,C_QTDCOLFIXAS+nQtDiasRealiz+nI] += nSum30207

	aFluxoNat[nLin,C_TOTPREV]  	+= nSum30207
                
	
	//tarasconi em 17.05.2014 - tratamento valor campo C5_FRTARGO
	//se eu estiver na antureza 20402, entao devo verificar se existe algum pedido em aberto com campo C5_FRTARGO > 0, este valor cai nesta natureza
	If MV_PAR08 == 1

	If Alltrim(aFluxoNat[nLin,C_CODNAT]) == '20402' 

        A050Frt(aFluxoNat[nLin,C_CODNAT]) //Carrega aFrtVen
       
		nFrtVen := 0
		//nFrtVenTot := 0

		For mt := 1 to Len(aFrtVen)
			If aFrtVen[mt,7] == dDiaProc
				nFrtVen += aFrtVen[mt,8]
			Endif
		Next

		aFluxoNat[nLin,C_QTDCOLFIXAS+nQtDiasRealiz+nI] += nFrtVen

		aFluxoNat[nLin,C_TOTPREV]  	+= nFrtVen

	EndIf
	EndIf
	
	
	//tarasconi em 17.05.2014 - tratamento valor campo C5_MONTAG
	//se eu estiver na antureza 20405, entao devo verificar se existe algum pedido em aberto com campo C5_FRTARGO > 0, este valor cai nesta natureza
	If MV_PAR08 == 1

	If Alltrim(aFluxoNat[nLin,C_CODNAT]) == '20405' 

        A050Mon(aFluxoNat[nLin,C_CODNAT]) //Carrega aMonVen
       
		nMonVen := 0
		//nFrtVenTot := 0

		For mt := 1 to Len(aMonVen)
			If aMonVen[mt,7] == dDiaProc
				nMonVen += aMonVen[mt,8]
			Endif
		Next

		aFluxoNat[nLin,C_QTDCOLFIXAS+nQtDiasRealiz+nI] += nMonVen

		aFluxoNat[nLin,C_TOTPREV]  	+= nMonVen

	EndIf
	EndIf
	
	
	//tarasconi em 17.05.2014 - tratamento valor campo C5_COMIS1
	//se eu estiver na antureza 20405, entao devo verificar se existe algum pedido em aberto com campo C5_FRTARGO > 0, este valor cai nesta natureza
	If MV_PAR08 == 1

	If Alltrim(aFluxoNat[nLin,C_CODNAT]) == '20401' 

        A050Com(aFluxoNat[nLin,C_CODNAT]) //Carrega aComVen
       
		nComVen := 0

		For mt := 1 to Len(aComVen)
			If aComVen[mt,7] == dDiaProc
				nComVen += aComVen[mt,8]
			Endif
		Next

		aFluxoNat[nLin,C_QTDCOLFIXAS+nQtDiasRealiz+nI] += nComVen

		aFluxoNat[nLin,C_TOTPREV]  	+= nComVen

	EndIf
	EndIf
	
	
	
	
	// Fecha area temporaria
	dbSelectArea("TRB_PREV")
	dbCloseArea()


	// Incrementa contadores
	IncProc()
	dDiaProc++
	
Next
    
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A050RA   ³ Autor ³ Expedito Mendonca Jr  ³ Data ³30/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calcula os valores de recebimentos antecipados da natureza ³±±
±±³          ³ no fluxo de caixa no periodo.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A050RA()          				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A050RA()    
Local cQuery

// Executa a query dos antecipados
A50QRYRA(aFluxoNat[nLin,C_CODNAT],.F.)
	      
// Preenche a linha referente aos recebimentos antecipados
aFluxoNat[nLin,C_ANTECIP] := TRB_RA->VALOR
	
// Fecha area temporaria
dbSelectArea("TRB_RA")
dbCloseArea()
        
Return NIL
          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A050VENC ³ Autor ³ Expedito Mendonca Jr  ³ Data ³30/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calcula os valores dos saldos dos titulos vencidos da      ³±±
±±³          ³ natureza no fluxo de caixa no periodo.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A050VENC()        				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A050VENC()
Local cQuery

// Executa a query dos vencidos
A50QRYVENC(aFluxoNat[nLin,C_CODNAT],.F.)
                     	      
// Preenche a linha referente aos recebimentos antecipados
aFluxoNat[nLin,C_VENCIDOS] := TRB_VENC->VALOR
	
// Fecha area temporaria
dbSelectArea("TRB_VENC")
dbCloseArea()
        
Return NIL
          
   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A050PEDCOM³ Autor ³ Marcelo Tarasconi     ³ Data ³06/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Define os valores dos pedidos de compra em aberto para     ³±±
±±³          ³ a natureza no fluxo de caixa.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A050PEDCOM(cNaturez) 			                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNaturez                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Expedito    ³06/01/14³ Tratamento das datas                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A050PedCom(cNaturez)
Local cQuery,aParc,nI

// Monta a query
cQuery := "SELECT C7_FILIAL, C7_NUM, C7_ITEM, C7_FORNECE, C7_LOJA, C7_EMISSAO , (Case when C7_DATPRF < '" + DTOS(dDataRef) + "' Then '" + DTOS(dDataRef) + "' Else C7_DATPRF End) DTREF, "
cQuery += " C7_COND COND, ( (C7_QUANT-C7_QUJE)*C7_PRECO ) VALOR"
cQuery += " FROM " + RetSqlName("SC7") + " SC7, "+ RetSqlName("SF4") + " SF4, "+ RetSqlName("SA2") + " SA2"
cQuery += " WHERE C7_FILIAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cQuery += " AND C7_ENCER <> 'E'"
cQuery += " AND C7_RESIDUO <> 'S'"
cQuery += " AND C7_MOEDA = 1"
cQuery += " AND SC7.D_E_L_E_T_ <> '*'"
// Relacionamento com a tabela SA2
cQuery += " AND A2_FILIAL = SUBSTRING(C7_FILIAL,1,2)+'    '"
cQuery += " AND A2_COD = C7_FORNECE"
cQuery += " AND A2_LOJA = C7_LOJA"        
cQuery += " AND A2_NATUREZ = '" + cNaturez + "'"
cQuery += " AND SA2.D_E_L_E_T_ <> '*'"
// Relacionamento com a tabela SF4
cQuery += " AND F4_FILIAL = C7_FILIAL"
cQuery += " AND F4_CODIGO = C7_TES"
cQuery += " AND F4_DUPLIC = 'S'"
cQuery += " AND SF4.D_E_L_E_T_ <> '*'"
	
// Executa a query de selecao dos registros
//MemoWrit( "\ARGR050_6.txt" , cQuery )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB_PC",.T.,.T.)
If Alias() == "TRB_PC"
	TcSetField("TRB_PC","C7_EMISSAO","D",8,0)
	TcSetField("TRB_PC","DTREF","D",8,0)
	TcSetField("TRB_PC","VALOR","N",12,2)
EndIf
     
// Inicia processamento de preenchimento do array de pedidos de compra em aberto com os valores por data
aPedCom := {}		// { C7_FILIAL, C7_NUM, C7_ITEM, C7_FORNECE, C7_LOJACLI, C7_EMISSAO, VENCIMENTO , VALOR DA PARCELA }
Do While !Eof()
         
	// Define as parcelas desta condicao de pagamento
	cFilBkp := cFilAnt
	cFilAnt := TRB_PC->C7_FILIAL
	aParc := Condicao(TRB_PC->VALOR , TRB_PC->COND ,, TRB_PC->DTREF)
	cFilAnt := cFilBkp
	
	For nI := 1 to Len(aParc)
		aAdd( aPedCom , { TRB_PC->C7_FILIAL, TRB_PC->C7_NUM, TRB_PC->C7_ITEM, TRB_PC->C7_FORNECE, TRB_PC->C7_LOJA, TRB_PC->C7_EMISSAO, aParc[nI,1] , aParc[nI,2] } )
	Next	
	         
	dbSelectArea("TRB_PC")
	dbSkip()
Enddo

// Fecha area temporaria
dbSelectArea("TRB_PC")
dbCloseArea()
        
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A050PEDVEN³ Autor ³ Marcelo Tarasconi     ³ Data ³06/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Define os valores dos pedidos de venda em aberto para a    ³±±
±±³          ³ natureza no fluxo de caixa.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A050PEDVEN(cNaturez) 			                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNaturez		                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Expedito    ³06/01/14³ Tratamento das datas                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A050PedVen(cNaturez)
Local cQuery,aParc,nI

// Monta a query
cQuery := "SELECT C5_FILIAL, C5_NUM, C6_ITEM, C5_CLIENTE, C5_LOJACLI, C5_EMISSAO , (Case when C6_ENTREG  < '" + DTOS(dDataRef) + "' Then '" + DTOS(dDataRef) + "' Else C6_ENTREG End) DTREF, "
cQuery += " C5_CONDPAG COND, ( (C6_QTDVEN-C6_QTDENT)*C6_PRCVEN ) VALOR"
cQuery += " FROM " + RetSqlName("SC6") + " SC6, " + RetSqlName("SC5") + " SC5, " + RetSqlName("SE4") + " SE4, " + RetSqlName("SF4") + " SF4" 
cQuery += " WHERE C6_FILIAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cQuery += " AND SC6.C6_BLQ <> 'R'"
cQuery += " AND SC6.D_E_L_E_T_ <> '*'"
cQuery += " AND SC6.C6_NOTA = ' '" //TARASCONI EM 13.05.2014 NAO PRECISO PEGAR OS FATURADOS

// Relacionamento com a tabela SC5
cQuery += " AND C5_FILIAL = C6_FILIAL"
cQuery += " AND C5_NUM = C6_NUM"
cQuery += " AND C5_TIPO NOT IN ('B','D')"
cQuery += " AND C5_NATUREZ = '" + cNaturez + "'"
cQuery += " AND C5_MOEDA = 1"
cQuery += " AND SC5.D_E_L_E_T_ <> '*'"
// Relacionamento com a tabela SE4
cQuery += " AND E4_FILIAL = SUBSTRING(C5_FILIAL,1,2)+'    '"
cQuery += " AND E4_CODIGO = C5_CONDPAG"
cQuery += " AND E4_TIPO <> '9'"
cQuery += " AND SE4.D_E_L_E_T_ <> '*'"
// Relacionamento com a tabela SF4
cQuery += " AND F4_FILIAL = C6_FILIAL"
cQuery += " AND F4_CODIGO = C6_TES"
cQuery += " AND F4_DUPLIC = 'S'"
cQuery += " AND SF4.D_E_L_E_T_ <> '*'"      
	
// Executa a query de selecao dos registros
//MemoWrit( "\ARGR050_7.txt" , cQuery )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB_PV",.T.,.T.)
If Alias() == "TRB_PV"
	TcSetField("TRB_PV","DTREF","D",8,0)
	TcSetField("TRB_PV","C5_EMISSAO","D",8,0)	
	TcSetField("TRB_PV","VALOR","N",12,2)
EndIf
      
// Inicia processamento de preenchimento do array de pedidos de venda em aberto com os valores por data
aPedVen := {}		// { C5_FILIAL, C5_NUM, C6_ITEM, C5_CLIENTE, C5_LOJACLI, C5_EMISSAO, VENCIMENTO , VALOR DA PARCELA }
Do While !Eof()
         

	If MV_PAR17 == 1

		dbSelectArea("SC9")
		dbSetOrder(1) //Filial + Peiddo + Item
	    If !dbSeek(xFilial('SC9')+TRB_PV->C5_NUM+TRB_PV->C6_ITEM,.f.)

			dbSelectArea("TRB_PV")
			dbSkip()
		    Loop
	    EndIf
	EndIf                             



	// Define as parcelas desta condicao de pagamento
	cFilBkp := cFilAnt
	cFilAnt := TRB_PV->C5_FILIAL
	aParc := Condicao(TRB_PV->VALOR , TRB_PV->COND ,, TRB_PV->DTREF)
	cFilAnt := cFilBkp	
	
	// Preenche array de pedidos de venda em aberto com os valores por data
	For nI := 1 to Len(aParc)
		aAdd( aPedVen , { TRB_PV->C5_FILIAL, TRB_PV->C5_NUM, TRB_PV->C6_ITEM, TRB_PV->C5_CLIENTE, TRB_PV->C5_LOJACLI, TRB_PV->C5_EMISSAO, aParc[nI,1] , aParc[nI,2] } )
		
	Next

	dbSelectArea("TRB_PV")
	dbSkip()
Enddo

// Fecha area temporaria
dbSelectArea("TRB_PV")
dbCloseArea()
        
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A050TOTPRE³ Autor ³ Expedito Mendonca Jr  ³ Data ³06/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calcula os valores totais previstos no periodo, ou seja,   ³±±
±±³          ³ o valor total dos titulos (nao apenas o saldo),            ³±±
±±³          ³ considerando a data inicial e final informada nos          ³±±
±±³          ³ parametros.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A050TOTPREV()       				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A050TotPrev()
Local cQuery

// Executa a query do total previsto
A50QRYTOTPREV(aFluxoNat[nLin,C_CODNAT],.F.)

// Preenche a linha referente ao dia processado
//aFluxoNat[nLin,C_TOTPREV]  	:= TRB_TOTPREV->VALOR
aFluxoNat[nLin,C_TOTPREV]  	+= TRB_TOTPREV->VALOR - nPedComTot + nPedVenTot
	
// Fecha area temporaria
dbSelectArea("TRB_TOTPREV")
dbCloseArea()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ARGM050PER³ Autor ³ Expedito Mendonca Jr  ³ Data ³30/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria grupo de perguntas do programa ARGR050                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ARGR050PERG(ExpC1)				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Codigo do grupo de perguntas                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function ARGR050PERG(cPerg)
Local aPergs := {},aHelpPor,aHelpEng,aHelpSpa

// Atualiza arquivo de parametros SX1
// aPergs := { 1.PERGUNT,2.PERSPA,3.PERENG,4.VARIAVL,5.TIPO,6.TAMANHO,7.DECIMAL,8.PRESEL,9.GSC,10.VALID,11.VAR01,12.DEF01,13.DEFSPA1,14.DEFENG1,15.CNT01,16.VAR02,17.DEF02,18.DEFSPA2,19.DEFENG2,20.CNT2,
//             21.VAR03,22.DEF03,23.DEFSPA3,24.DEFENG3,25.CNT3,26.VAR04,27.DEF04,28.DEFSPA4,29.DEFENG4,30.CNT4,31.VAR05,32.DEF05,33.DEFSPA5,34.DEFENG5,35.CNT5,36.F3,37.PYME,38.GRPSXG,39.HELPPORT,40.HELPING,41.HELPESP}
aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"")   
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Data de?              ","Data de?               ","Data de?              ","mv_ch1","D",8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"")   
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Data ate?             ","Data ate?              ","Data ate?             ","mv_ch2","D",8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"")   
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Natureza de?          ","Natureza de?           ","Natureza de?          ","mv_ch3","C",10,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SED","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"")   
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Natureza ate?         ","Natureza ate?          ","Natureza ate?         ","mv_ch4","C",10,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SED","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"")   
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Empresa/Filial de?    ","Empresa/Filial de?     ","Empresa/Filial de?    ","mv_ch5","C",6,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","XM0","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"")   
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Empresa/Filial ate?   ","Empresa/Filial ate?    ","Empresa/Filial ate?   ","mv_ch6","C",6,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","XM0","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"")   
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Pedidos de Compra?    ","Pedidos de Compra?    ","Pedidos de Compra?    ","mv_ch7","N",1,0,0,"C","","mv_par07","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa })

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"")   
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Pedidos de Venda?    ","Pedidos de Venda?    ","Pedidos de Venda?    ","mv_ch8","N",1,0,0,"C","","mv_par08","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa })

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"")   
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Aplic./Emprestimos?  ","Aplic./Emprestimos?  ","Aplic./Emprestimos?  ","mv_ch9","N",1,0,0,"C","","mv_par09","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa })

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"")   
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Saldos Bancarios?    ","Saldos Bancarios?    ","Saldos Bancarios?    ","mv_chA","N",1,0,0,"C","","mv_par10","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa })

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"")   
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Saida?               ","Saida?               ","Saida?               ","mv_chB","N",1,0,0,"C","","mv_par11","Tela","Tela","Tela","","","Excel","Excel","Excel","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa })

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"")   
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Diretorio?            ","Diretorio?             ","Diretorio?            ","mv_chC","C",50,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"")   
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Arquivo?              ","Arquivo?               ","Arquivo?              ","mv_chD","C",50,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Informar os tipos de titulos a serem")
aAdd(aHelpPor,"desconsiderados, separados por /")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Tipos desconsiderados ","Tipos desconsiderados ","Tipos desconsiderados ","mv_chE","C",50,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Mostra naturezas com total previsto")
aAdd(aHelpPor,"e realizado zerados?")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Mostra zerados?      ","Mostra zerados?      ","Mostra zerados?      ","mv_chF","N",1,0,0,"C","","mv_par15","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa })

//TARASCONI EM 13.05.2014 - FILTRA PEDIDOS sem lib comercial
aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Filtra pedidos sem Lib. Comercial")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{"Filtra PV sem Lib. Coml?      ","Filtra PV sem Lib. Coml?      ","Filtra PV sem Lib. Coml?      ","mv_chJ","N",1,0,0,"C","","mv_par17","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa })


//AjustaSx1(cPerg,aPergs)
U_GTCFX101(aPergs)
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A50PVMULTN³ Autor ³ Expedito Mendonca Jr  ³ Data ³06/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza os valores previstos de acordo com os pedidos     ³±±
±±³          ³ multi-natureza.  		                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A50PVMultNat(lDet,dDataDet,cNatDet)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lDet,dDataDet,cNatDet                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A50PVMultNat(lDet,dDataDet,cNatDet)
Local cQuery,nI,nPosLin,nPosCol
Private cNatureza,nValParc,dDataParc

// Monta a query
cQuery := "SELECT DISTINCT C5_FILIAL, C5_NUM, C5_CLIENTE, C5_LOJACLI, C5_EMISSAO, C6_ITEM, "
For nI := 1 to C_QTDMULTNAT
	cQuery += " C5_NATUR" + Alltrim(str(nI)) + ", C5_PARC" + Alltrim(str(nI)) + ", C5_DATA" + Alltrim(str(nI)) + ","
Next
cQuery := Substr( cQuery , 1 , Len(cQuery)-1 )
cQuery += " FROM " + RetSqlName("SC5") + " SC5, "+ RetSqlName("SC6") + " SC6, " + RetSqlName("SE4") + " SE4," + RetSqlName("SF4") + " SF4"
cQuery += " WHERE C5_FILIAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cQuery += " AND C5_TIPO NOT IN ('B','D')"
cQuery += " AND C5_NOTA = ' '"
cQuery += " AND C5_MOEDA = 1"
cQuery += " AND SC5.D_E_L_E_T_ <> '*'"
// Relacionamento com a tabela SC6    
cQuery += " AND C6_FILIAL = C5_FILIAL"
cQuery += " AND C6_NUM = C5_NUM"
cQuery += " AND SC6.C6_BLQ <> 'R'"
cQuery += " AND SC6.D_E_L_E_T_ <> '*'"
// Relacionamento com a tabela SE4
//cQuery += " AND E4_FILIAL = '"+xFilial("SE4")+"'"
cQuery += " AND E4_FILIAL = SUBSTRING(C5_FILIAL,1,2)+'    '"
cQuery += " AND E4_CODIGO = C5_CONDPAG"
cQuery += " AND E4_TIPO = '9'"
cQuery += " AND SE4.D_E_L_E_T_ <> '*'"
// Relacionamento com a tabela SF4
cQuery += " AND F4_FILIAL = C6_FILIAL"
cQuery += " AND F4_CODIGO = C6_TES"
cQuery += " AND F4_DUPLIC = 'S'"
cQuery += " AND SF4.D_E_L_E_T_ <> '*'"
	
// Executa a query de selecao dos registros
//MemoWrit( "\ARGR050_9.txt" , cQuery )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB_MULTNAT",.T.,.T.)
If Alias() == "TRB_MULTNAT"
	TcSetField("TRB_MULTNAT","C5_EMISSAO","D",8,0)
	For nI := 1 to C_QTDMULTNAT
		TcSetField("TRB_MULTNAT","C5_DATA"+alltrim(str(nI)),"D",8,0)
		TcSetField("TRB_MULTNAT","C5_PARC"+alltrim(str(nI)),"N",12,2)
	 Next
EndIf
      
// Inicia processamento de atualizacao dos valores previstos de acordo com os pedidos de venda multi-natureza
Do While !Eof()
        

	If MV_PAR17 == 1

		dbSelectArea("SC9")
		dbSetOrder(1) //Filial + Peiddo + Item
	    If !dbSeek(xFilial('SC9')+TRB_MULTNAT->C5_NUM+TRB_MULTNAT->C6_ITEM,.f.)

			dbSelectArea("TRB_MULTNAT")
			dbSkip()
		    Loop
	    EndIf
	EndIf                             

    For nI := 1 to C_QTDMULTNAT    
           	 
        cNatureza := &("TRB_MULTNAT->C5_NATUR"+Alltrim(Str(nI)))
        dDataParc := &("TRB_MULTNAT->C5_DATA"+Alltrim(Str(nI)))
        nValParc  := &("TRB_MULTNAT->C5_PARC"+Alltrim(Str(nI)))

       	
       	If !Empty(cNatureza)
 	        nPosLin := aScan( aFluxoNat , { |x| x[C_CODNAT] == cNatureza } )
 	        
 	        If nPosLin <> 0
 	        
 	        
	 	        If dDataParc < dDataRef		// Data da parcela do pedido menor que a data de hoje, entao, considero o valor previsto para a data de hoje
	 	        	nPosCol := C_QTDCOLFIXAS + (dDataRef - mv_par01 + 1) + 45
	 	        	dDataParc := dDataRef + 45
	 	        Else							// Considero a data da parcela do pedido
	 	        	nPosCol := C_QTDCOLFIXAS + (dDataParc - mv_par01 + 1)
	 	        Endif	
	 	             
	 	        
				//tarasconi em 24.04.2014 - para casos em que queremos ter o fluxo fora do periodo de vigencia. exemplo estamos no dia 24.04 mas queremos de 01.05 a 31.05
				If dDataParc < MV_PAR01 .or. dDataParc > MV_PAR02
	               Loop
				EndIf
				 	        
	 	        
	 	        // Verifico se o vencimento nao extrapola o periodo informado)
	 	        If nPosCol <= (C_QTDCOLFIXAS+nQtdColVar)  
	 	                                                   	        
	  	        	// Verifico se o pedido possui RA vinculado e abato da primeira parcela
	 	        	If nI == 1	
	 	        
		 	        	cQuery := "SELECT SUM( FIE_SALDO ) FIE_SALDO"
		                cQuery += " FROM " + RetSqlName( "FIE" ) + " FIE"
		                cQuery += " WHERE FIE_FILIAL = '" + TRB_MULTNAT->C5_FILIAL + "'"
		                cQuery += " AND FIE_CART = 'R'"
		                cQuery += " AND FIE_PEDIDO = '" + TRB_MULTNAT->C5_NUM + "'"
		                cQuery += " AND FIE_SALDO <> 0"
		                cQuery += " AND FIE.D_E_L_E_T_ <> '*'"
						// Executa a query de selecao dos registros
						//MemoWrit( "\ARGR050_10.txt" , cQuery )
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB_FIE",.T.,.T.)
						If Alias() == "TRB_FIE"
							TcSetField("TRB_FIE","FIE_SALDO","N",12,2)
						EndIf                
						
						nValParc -= TRB_FIE->FIE_SALDO
						
						// Fecha area temporaria
						dbSelectArea("TRB_FIE")
						dbCloseArea()					
						
					Endif	
			   		
			   		If lDet			// Preenche array de detalhamento dos valores previstos de acordo com os pedidos multi-natureza
			   			If cNatureza == cNatDet .and. dDataParc == dDataDet
							aAdd( aDet , { TRB_MULTNAT->C5_FILIAL , "PEDIDO" , TRB_MULTNAT->C5_NUM , " " , " " , ;                    
							                TRB_MULTNAT->C5_CLIENTE , TRB_MULTNAT->C5_LOJACLI , TRB_MULTNAT->C5_EMISSAO , dDataParc , nValParc , ; 
				    			            "" , "" , "" , "" , "" , "" } )		   				
			   			Endif
			   		Else   
			  	 	    // Atualiza valores sinteticos previstos de acordo com os pedidos multi-natureza
		 	    	    aFluxoNat[nPosLin,nPosCol] += nValParc 
		 	    	    
		 	    	    //Alem de somar na coluna do dia, preciso somar na coluna do previsto ou realizado
			 	        If dDataParc < dDataRef		// Data da parcela do pedido menor que a data de hoje, entao, considero o valor previsto para a data de hoje
							aFluxoNat[nPosLin,C_TOTREALIZ]  	+= nValParc
			 	        Else							// Considero a data da parcela do pedido
							aFluxoNat[nPosLin,C_TOTPREV]  	+= nValParc
			 	        Endif	
		 	    	Endif	    
		 	        
	 	    Endif
	 	    Endif
	 	    
	 	Endif        
                          
            
            
            
    Next
    
	dbSelectArea("TRB_MULTNAT")
	dbSkip()
Enddo

// Fecha area temporaria
dbSelectArea("TRB_MULTNAT")
dbCloseArea()
        
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A50SLDBANC³ Autor ³ Expedito Mendonca Jr  ³ Data ³06/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calcula os saldos bancarios do periodo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A50SLDBANC()      				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A50SLDBANC()
Local nI,dDiaProc,lTemSaldo,nSaldo,aTmp
//Local cQuery
                      
// Monta a query
/*cQuery := "SELECT E8_FILIAL, E8_BANCO, E8_AGENCIA, E8_CONTA, E8_DTSALAT, E8_SALATUA"
cQuery += " FROM " + RetSqlName("SE8") + " SE8"
cQuery += " WHERE E8_FILIAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cQuery += " AND E8_DTSALAT BETWEEN '" + DTOS(mv_par01) + "' AND '" + DTOS(mv_par02) + "'"
cQuery += " AND E8_MOEDA = 1"
cQuery += " AND SE8.D_E_L_E_T_ <> '*'"
cQuery += " ORDER BY E8_FILIAL, E8_BANCO, E8_AGENCIA, E8_CONTA, E8_DTSALAT"
	
// Executa a query de selecao dos registros
MemoWrit( "\ARGR050_11.txt" , cQuery )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB_SE8",.T.,.T.)
If Alias() == "TRB_SE8"
	TcSetField("TRB_SE8","E8_DTSALAT","D",8,0)
	TcSetField("TRB_SE8","E8_SALATUA","N",12,2)
EndIf*/

// Inicia preenchimento do array
aAdd( aFluxoNat , Array(C_QTDCOLFIXAS+nQtdColVar) )
nLin := Len(aFluxoNat)
aFluxoNat[nLin,C_CODNAT]	:= "---------------"   
aFluxoNat[nLin,C_DESCNAT]  	:= "### SALDOS BANCARIOS ###"
aFluxoNat[nLin,C_TOTPREV]  	:= 0
aFluxoNat[nLin,C_TOTREALIZ]	:= 0
aFluxoNat[nLin,C_ANTECIP]	:= 0
aFluxoNat[nLin,C_VENCIDOS]	:= 0	
// Preenche colunas variaveis
For nI := 1 to nQtdColVar   
	aFluxoNat[ nLin , C_QTDCOLFIXAS+nI ] := 0
Next	
         
// Inicia processamento para preencher array do fluxo de caixa com os saldos bancarios por data
dbSelectArea("SA6")
dbSetOrder(1)		// A6_FILIAL+A6_COD+A6_AGENCIA+A6_NUMCON
dbGoTop()
Do While !Eof()   

	If !Empty(SA6->A6_AGENCIA) .and. !Empty(SA6->A6_NUMCON)

		// Array temporario com a linha referente a conta bancaria
		aTmp := Array(C_QTDCOLFIXAS+nQtdColVar)
		aTmp[C_CODNAT]		:= Alltrim(SA6->A6_COD) + " - " + Alltrim(SA6->A6_AGENCIA) + "-" + Alltrim(SA6->A6_NUMCON)
		aTmp[C_DESCNAT]  	:= Alltrim(SA6->A6_COD) + " - " + Alltrim(SA6->A6_AGENCIA) + "-" + Alltrim(SA6->A6_NUMCON)
		aTmp[C_TOTPREV]  	:= 0
		aTmp[C_TOTREALIZ]	:= 0
		aTmp[C_ANTECIP]		:= 0
		aTmp[C_VENCIDOS]	:= 0
		
	  	// Preenche colunas variaveis
		lTemSaldo := .F.
		dDiaProc := mv_par01
		For nI := 1 to nQtdColVar   
			nSaldo := SldBco(SA6->A6_COD,SA6->A6_AGENCIA,SA6->A6_NUMCON,dDiaProc,1)
			aTmp[ C_QTDCOLFIXAS+nI ] := nSaldo
			If nSaldo <> 0 //TARASCONI EM 03.09.2014 - ALTERADO PARA QQ VALRO DIFERENTE DE ZERO POIS PODEM EXISTIR VALORES NEGATIVOS
				lTemSaldo := .T.
			Endif
			dDiaProc++
		Next
		
		// Adiciona linha referente aos saldos bancarios
		If lTemSaldo    
			aAdd(aFluxoNat,aClone(aTmp))

			nSldIni += SldBco(SA6->A6_COD,SA6->A6_AGENCIA,SA6->A6_NUMCON,mv_par01-1,1)
		Endif
		
	Endif	

	dbSelectArea("SA6")
	dbSkip()
Enddo
	              
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A050GERACS³ Autor ³ Expedito Mendonca Jr  ³ Data ³30/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gera o arquivo .CSV do fluxo de caixa por natureza.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A050GERACSV()     				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A050GeraCSV()
Local dDiaProc
Local nHdl, cLinha
Local nI

// Cria o arquivo .csv
nHdl := fCreate( cDirArq + cNomeArq , 0 )

// Primeira linha do cabecalho
cLinha := ";DATA DE REFERENCIA;"+dtoc(dDataRef)
fWrite( nHdl , cLinha + CRLF )

// Segunda linha do cabecalho
cLinha := ";;;;;;"
dDiaProc := mv_par01
For nI := 1 to nQtdColVar
	cLinha += FG_CDOW(dDiaProc)+";"
	dDiaProc++
Next
// Grava a linha do arquivo de cabecalho do relatorio
fWrite( nHdl , cLinha + CRLF )


// Terceira linha do cabecalho
cLinha := "Natureza;Descricao;Total Previsto;Total Realizado;Antecipados;Vencidos;"
dDiaProc := mv_par01
For nI := 1 to nQtdColVar
	cLinha += dtoc(dDiaProc)+";"
	dDiaProc++
Next
// Grava a linha do arquivo de cabecalho do relatorio
fWrite( nHdl , cLinha + CRLF )
    
// Linha do saldo inicial
If MV_PAR10 == 1
    cLinha := ";INICIAL;"+Transform(nSldIni,cPictVal)+";"
	fWrite( nHdl , cLinha + CRLF )
Endif

// Grava as linhas detalhe do relatorio
For nI := 1 to Len(aFluxoNat)
                         
	// Define a linha detalhe
	cLinha := aFluxoNat[nI,C_CODNAT]+";"
	cLinha += aFluxoNat[nI,C_DESCNAT]+";"
	cLinha += Transform(aFluxoNat[nI,C_TOTPREV],cPictVal)+";"
	cLinha += Transform(aFluxoNat[nI,C_TOTREALIZ],cPictVal)+";"	
	cLinha += Transform(aFluxoNat[nI,C_ANTECIP],cPictVal)+";"	
	cLinha += Transform(aFluxoNat[nI,C_VENCIDOS],cPictVal)+";"		
	For nJ := 1 to nQtdColVar
		cLinha += Transform(aFluxoNat[nI,C_QTDCOLFIXAS+nJ],cPictVal)+";"
	Next                       
	
	// Grava a linha detalhe
	fWrite( nHdl , cLinha + CRLF )	
		
Next

// Fecha o arquivo texto
fClose( nHdl )
        
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A050TELA ³ Autor ³ Expedito Mendonca Jr  ³ Data ³10/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Mostra o fluxo de caixa na tela                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A050TELA()        				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A050Tela()
Local dDiaProc,nI,nJ,nIni,nTotCol
Private oDlg, oListBox, aListBox
Private aCab

// Define cabecalho
nTotCol := 100
//nTotCol := nQtdColVar + 6
aCab := {"Natureza","Descricao","Total Previsto","Total Realizado"}
dDiaProc := mv_par01
For nI := 1 to nQtDiasRealiz
	aAdd(aCab,dtoc(dDiaProc))
	dDiaProc++
Next
aAdd(aCab,"Antecipados")
aAdd(aCab,"Vencidos")
For nI := 1 to nQtDiasPrev
	aAdd(aCab,dtoc(dDiaProc))
	dDiaProc++
Next
nIni := Len(aCab)+1
For nI := nIni to nTotCol
	aAdd(aCab," ")
	//aAdd(aCab,0)
Next

// Atualiza a Listbox
aListBox := {}
For nI := 1 to Len(aFluxoNat)

	aLinha := {}
	aAdd( aLinha , aFluxoNat[nI,C_CODNAT] )
	aAdd( aLinha , aFluxoNat[nI,C_DESCNAT] )
	aAdd( aLinha , aFluxoNat[nI,C_TOTPREV] )
	aAdd( aLinha , aFluxoNat[nI,C_TOTREALIZ] )	
	For nJ := 1 to nQtDiasRealiz               
		aAdd( aLinha , aFluxoNat[nI,C_QTDCOLFIXAS+nJ] )		
	Next
	aAdd( aLinha , aFluxoNat[nI,C_ANTECIP] )		
	aAdd( aLinha , aFluxoNat[nI,C_VENCIDOS] )			
	For nJ := 1 to nQtDiasPrev
		aAdd( aLinha , aFluxoNat[nI,C_QTDCOLFIXAS+nQtDiasRealiz+nJ] )				
	Next	                                         
	
	For nJ := nIni to nTotCol
		aAdd(aLinha," ")
		//aAdd(aLinha,0)
	Next
		
	aAdd(aListBox,aLinha)
			
Next	

// Monta a tela de exibicao
DEFINE MSDIALOG oDlg TITLE OemToAnsi( "Fluxo de Caixa por Natureza" ) FROM 000,000 TO 420,1200 PIXEL

@ 195,100 BUTTON "&Total Previsto" SIZE 037,012 OF oDlg PIXEL ACTION {A050Det("TP")}
@ 195,160 BUTTON "&Antecipados" SIZE 037,012 OF oDlg PIXEL ACTION {A050Det("AN")}
@ 195,220 BUTTON "&Vencidos" SIZE 037,012 OF oDlg PIXEL ACTION {A050Det("VE")}
@ 195,280 BUTTON "&Detalhar datas" SIZE 040,012 OF oDlg PIXEL ACTION {A050Det("DT")}
DEFINE SBUTTON FROM 195,350 TYPE 1 ACTION (oDlg:End()) ENABLE OF oDlg

DEFINE FONT oFont NAME "Courier New" SIZE 0,-11

//cTeste := "aCab[1],aCab[2],aCab[3],aCab[4],aCab[5],aCab[6],aCab[7],aCab[8],aCab[9],aCab[10],aCab[11],aCab[12],aCab[13],aCab[14],aCab[15],aCab[16],aCab[17],aCab[18],aCab[19],aCab[20],aCab[21],aCab[22],aCab[23],aCab[24],aCab[25],aCab[26],aCab[27],aCab[28],aCab[29],aCab[30],aCab[31],aCab[32],aCab[33],aCab[34],aCab[35],aCab[36],aCab[37],aCab[38],aCab[39],aCab[40]"
//@ 005,000 LISTBOX oListBox FIELDS HEADER cTeste SIZE 600,180 SCROLL PIXEL FONT oFONT ON DBLCLICK(a050Det())

@ 005,000 LISTBOX oListBox FIELDS HEADER aCab[1],aCab[2],aCab[3],aCab[4],aCab[5],aCab[6],aCab[7],aCab[8],aCab[9],aCab[10],aCab[11],aCab[12],aCab[13],aCab[14],aCab[15],;
									    aCab[16],aCab[17],aCab[18],aCab[19],aCab[20],aCab[21],aCab[22],aCab[23],aCab[24],aCab[25],aCab[26],aCab[27],aCab[28],aCab[29],aCab[30],;
									    aCab[31],aCab[32],aCab[33],aCab[34],aCab[35],aCab[36],aCab[37],aCab[38],aCab[39],aCab[40],aCab[41],aCab[42],aCab[43],,aCab[44],aCab[45],;
									    aCab[46],aCab[47],aCab[48],aCab[49],aCab[50],aCab[51],aCab[52],aCab[53],aCab[54],aCab[55],aCab[56],aCab[57],aCab[58],aCab[59],aCab[60],;
									    aCab[61],aCab[62],aCab[63],aCab[64],aCab[65],aCab[66],aCab[67],aCab[68],aCab[69],aCab[70],aCab[71],aCab[72],aCab[73],aCab[74],aCab[75],;
									    aCab[76],aCab[77],aCab[78],aCab[79],aCab[80],aCab[81],aCab[82],aCab[83],aCab[84],aCab[85],aCab[86],aCab[87],aCab[88],aCab[89],aCab[90],;
									    aCab[91],aCab[92],aCab[93],aCab[94],aCab[95],aCab[96],aCab[97],aCab[98],aCab[99],aCab[100] SIZE 600,180 SCROLL PIXEL FONT oFONT ON DBLCLICK(a050Det())



oListBox:SetArray(aListBox)					
oListBox:bLine := { || 	{ aListBox[oListBox:nAt,1],;
						 aListBox[oListBox:nAt,2],;
						 Transform(aListBox[oListBox:nAt,3],cPictVal),;
						 Transform(aListBox[oListBox:nAt,4],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,5],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,6],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,7],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,8],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,9],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,10],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,11],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,12],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,13],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,14],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,15],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,16],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,17],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,18],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,19],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,20],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,21],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,22],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,23],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,24],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,25],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,26],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,27],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,28],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,29],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,30],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,31],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,32],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,33],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,34],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,35],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,36],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,37],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,38],cPictVal),;
 						 Transform(aListBox[oListBox:nAt,39],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,40],cPictVal)}} //tentei ativar mais de 40 colunas, mas da erro acesses violated on function tdialog
 						 /*
 						 , ;
 						 Transform(aListBox[oListBox:nAt,41],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,42],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,43],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,44],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,45],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,46],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,47],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,48],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,49],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,50],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,51],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,52],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,53],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,54],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,55],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,56],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,57],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,58],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,59],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,60],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,61],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,62],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,63],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,64],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,65],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,66],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,67],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,68],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,69],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,70],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,71],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,72],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,73],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,74],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,75],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,76],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,77],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,78],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,79],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,80],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,81],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,82],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,83],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,84],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,85],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,86],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,87],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,88],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,89],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,90],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,91],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,92],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,93],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,94],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,95],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,96],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,97],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,98],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,99],cPictVal), ;
 						 Transform(aListBox[oListBox:nAt,100],cPictVal) } }	
                         */
ACTIVATE MSDIALOG oDlg CENTERED

Return NIL



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A050DET  ³ Autor ³ Expedito Mendonca Jr  ³ Data ³10/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Detalha o dia                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A050DET()         				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A050Det(cTipo)
Local oDlg02,lOk := .T.
Local oData,dData
Local oDlg03
Local cDescTipo := ""
Local nI,nJ,nValTot
Private aPedCom,aPedVen
//Private aVDR
Private aDet,oDet

// Define tipo de detalhamento, no caso de duplo click
If cTipo == NIL
	If aCab[oListBox:nColPos] == "Total Previsto"
		cTipo := "TP"
	Elseif aCab[oListBox:nColPos] == "Antecipados"
		cTipo := "AN"
	Elseif aCab[oListBox:nColPos] == "Vencidos"
		cTipo := "VE"
	Else	// Datas
		cTipo := "DT"
	Endif
Endif           

If cTipo == "TP"
	cDescTipo := "Total Previsto"
Elseif cTipo == "AN"	
	cDescTipo := "Antecipados"
Elseif cTipo == "VE"
	cDescTipo := "Vencidos"	
Elseif cTipo == "DT"
	lOk := .F.
	dData := ctod(aCab[oListBox:nColPos])
	DEFINE MSDIALOG oDlg02 TITLE "Detalhamento" FROM 001,001 TO 120,280 PIXEL
		@ 010,010 Say "Data:"  Size 080,008  PIXEL of oDlg02
		@ 010,073 MsGet oData VAR dData Size 050,010 of oDlg02 PIXEL
	
		Define sButton oBut1 From 045,065 Type 01 Enable Of oDlg02 Pixel Action (lOk := .T. , oDlg02:End())
		Define sButton oBut2 From 045,100 Type 02 Enable Of oDlg02 Pixel Action oDlg02:End()    
	ACTIVATE MSDIALOG oDlg02 CENTERED	
	cDescTipo := dtoc(dData)
Endif	

If lOk 
                                   	
	// Atualiza o array do detalhamento
	aDet := {}

	If cTipo == "DT"		// Datas

		If dData < dDataRef      		// Detalha realizado		
			// Executa query dos realizados
			A50QRYREALIZ(dData,aListBox[oListBox:nAt,C_CODNAT],.T.)	
			// Preenche  com os dados realizados
			dbSelectArea("TRB_REALIZ")
			Do While !Eof()
				aAdd( aDet , { TRB_REALIZ->E5_FILIAL , TRB_REALIZ->E5_PREFIXO , TRB_REALIZ->E5_NUMERO , TRB_REALIZ->E5_PARCELA , TRB_REALIZ->E5_TIPO , ; 
				                TRB_REALIZ->E5_CLIFOR , TRB_REALIZ->E5_LOJA , TRB_REALIZ->E5_DTDISPO , TRB_REALIZ->E5_DTDISPO , TRB_REALIZ->VALOR , ; 
			    	            TRB_REALIZ->E5_BANCO , TRB_REALIZ->E5_AGENCIA , TRB_REALIZ->E5_CONTA , TRB_REALIZ->E5_RECPAG , TRB_REALIZ->E5_HISTOR , TRB_REALIZ->E5_TIPODOC } )
			 
			 	dbSkip()
			Enddo       
			// Fecha area temporaria
			dbSelectArea("TRB_REALIZ")
			dbCloseArea()					
		Else							// Detalha previsto	            
			// Executa query dos previtos
			A50QRYPREV(dData,aListBox[oListBox:nAt,C_CODNAT],.T.)		
			// Preenche com os dados previstos
			dbSelectArea("TRB_PREV")
			Do While !Eof()
				
				//If Alltrim(TRB_PREV->NATUREZ) == '10106' .and. Alltrim(aListBox[oListBox:nAt,C_CODNAT]) == '30207' .and. TRB_PREV->TIPO == 'VDR'
				If ( Alltrim(aListBox[oListBox:nAt,C_CODNAT]) == '30207' .and. TRB_PREV->TIPO == 'VDR' ) 

					// Define se o titulo eh considerado de acordo com a quantidade de dias uteis que se passaram desde o seu vencimento
					dDataTmp := TRB_PREV->VENCREA
					
					nI := 1
					Do While nI <= 6 //mv_par17
						dDataTmp++
						If DataValida(dDataTmp) == dDataTmp
							nI++
						Endif
					Enddo
                       //se estiver vencido a mais de tres dias e for a mesma data de vencimento do fluxo
					//If TRB_PREV->VENCREA-3 < dData .and. dDataTmp == dData .and. TRB_PREV->VALOR > 0 
					If Date() - TRB_PREV->VENCREA > 3 .and. dDataTmp == dData .and. TRB_PREV->VALOR > 0 
						aAdd( aDet , { TRB_PREV->FILIAL , TRB_PREV->PREFIXO , TRB_PREV->NUM , TRB_PREV->PARCELA , TRB_PREV->TIPO , ; 
				                TRB_PREV->CLIFOR , TRB_PREV->LOJA , TRB_PREV->EMISSAO , TRB_PREV->VENCREA , TRB_PREV->VALOR * -1 , ; 
							    "" , "" , "" , "" , "" , "" } )                                                                 
                    
                    EndIf

				ElseIf TRB_PREV->VENCREA == dData //.and. TRB_PREV->VALOR > 0  tarasconi em 24.04.2014 comentei para poder pegar no contas a pagar 
					aAdd( aDet , { TRB_PREV->FILIAL , TRB_PREV->PREFIXO , TRB_PREV->NUM , TRB_PREV->PARCELA , TRB_PREV->TIPO , ; 
					                TRB_PREV->CLIFOR , TRB_PREV->LOJA , TRB_PREV->EMISSAO , TRB_PREV->VENCREA , TRB_PREV->VALOR , ; 
			    	            "" , "" , "" , "" , "" , "" } )
                EndIf
                

			 	dbSkip()
			Enddo

			// Considera os VDR's
			//If MV_PAR16 == 1                                       
				//A050VDR(aListBox[oListBox:nAt,C_CODNAT])
			//	A050VDR('10106', dData)
			//	For nJ := 1 to Len(aVDR)
			//		If aVDR[nJ,3]+6 == dData
			//			aAdd( aDet , { aVDR[nJ,1] , aVDR[nJ,5] , aVDR[nJ,6] , aVDR[nJ,7] , aVDR[nJ,8] , ;                    
			//			                aVDR[nJ,9] , aVDR[nJ,10] , aVDR[nJ,2] , aVDR[nJ,3] , aVDR[nJ,4]*-1 , ; 
			//    			            "" , "" , "" , "" , "" , "" } )		   				
			//		Endif
			//	Next				
		    //EndIf

			// Considera os pedidos de compra
			If MV_PAR07 == 1
				A050PedCom(aListBox[oListBox:nAt,C_CODNAT])			
				For nJ := 1 to Len(aPedCom)
					If aPedCom[nJ,7] == dData
						aAdd( aDet , { aPedCom[nJ,1] , "PED.COMPRA/ITEM" , aPedCom[nJ,2]+"/"+aPedCom[nJ,3] , " " , " " , ;                    
						                aPedCom[nJ,4] , aPedCom[nJ,5] , aPedCom[nJ,6] , aPedCom[nJ,7] , aPedCom[nJ,8]*-1 , ; 
			    			            "" , "" , "" , "" , "" , "" } )		   				
					Endif
				Next				
		    EndIf
	    
			// Considera os pedidos de venda			
			If MV_PAR08 == 1
		
				// Pedidos de venda com uma natureza
				A050PedVen(aListBox[oListBox:nAt,C_CODNAT])
				For nJ := 1 to Len(aPedVen)
					If aPedVen[nJ,7] == dData
						aAdd( aDet , { aPedVen[nJ,1] , "PEDIDO/ITEM" , aPedVen[nJ,2]+"/"+aPedVen[nJ,3] , " " , " " , ;                    
						                aPedVen[nJ,4] , aPedVen[nJ,5] , aPedVen[nJ,6] , aPedVen[nJ,7] , aPedVen[nJ,8] , ; 
			    			            "" , "" , "" , "" , "" , "" } )		   				
					
					Endif
				Next
				
		    	// Considera dos pedidos de venda multi-natureza
		    	A50PVMultNat(.T.,dData,aListBox[oListBox:nAt,C_CODNAT])				
				

                //tarasconi em 17.05.2014 - tratamento frete C5_FRTARGO
				If Alltrim(aListBox[oListBox:nAt,C_CODNAT]) == '20402'
			        A050Frt(aListBox[oListBox:nAt,C_CODNAT]) //Carrega aFrtVen
			       
					For mt := 1 to Len(aFrtVen)
						If aFrtVen[mt,7] == dData
							aAdd( aDet , { aFrtVen[mt,1] , "FRETE/ITEM" , aFrtVen[mt,2]+"/"+aFrtVen[mt,3] , " " , " " , ;                    
							                aFrtVen[mt,4] , aFrtVen[mt,5] , aFrtVen[mt,6] , aFrtVen[mt,7] , aFrtVen[mt,8] , ; 
				    			            "" , "" , "" , "" , "" , "" } )		   				
	
						Endif
					Next
			    EndIf
			    
                //tarasconi em 17.05.2014 - tratamento frete C5_MONTAG
				If Alltrim(aListBox[oListBox:nAt,C_CODNAT]) == '20405'		        
			        A050Mon(aListBox[oListBox:nAt,C_CODNAT]) //Carrega aMonVen
			       
					For mt := 1 to Len(aMonVen)
						If aMonVen[mt,7] == dData
							aAdd( aDet , { aMonVen[mt,1] , "MONTAGEM/ITEM" , aMonVen[mt,2]+"/"+aMonVen[mt,3] , " " , " " , ;                    
							                aMonVen[mt,4] , aMonVen[mt,5] , aMonVen[mt,6] , aMonVen[mt,7] , aMonVen[mt,8] , ; 
				    			            "" , "" , "" , "" , "" , "" } )		   				
	
						Endif
					Next
	            EndIf



                //tarasconi em 17.05.2014 - tratamento frete C5_MONTAG
				If Alltrim(aListBox[oListBox:nAt,C_CODNAT]) == '20401'		        
			        A050Com(aListBox[oListBox:nAt,C_CODNAT]) //Carrega aMonVen
			       
					For mt := 1 to Len(aComVen)
						If aComVen[mt,7] == dData
							aAdd( aDet , { aComVen[mt,1] , "COMISSAO/ITEM" , aComVen[mt,2]+"/"+aComVen[mt,3] , " " , " " , ;                    
							                aComVen[mt,4] , aComVen[mt,5] , aComVen[mt,6] , aComVen[mt,7] , aComVen[mt,8] , ; 
				    			            "" , "" , "" , "" , "" , "" } )		   				
	
						Endif
					Next
	            EndIf



		    EndIf    			
	    	                 			
			// Fecha area temporaria
			dbSelectArea("TRB_PREV")
			dbCloseArea()	
			























		Endif	
		
	Elseif cTipo == "TP"		// Total Previsto
	
		// Executa a query do total previsto
		A50QRYTOTPREV(aListBox[oListBox:nAt,C_CODNAT],.T.)
		// Preenche com os dados previstos
		dbSelectArea("TRB_TOTPREV")
		Do While !Eof()
			aAdd( aDet , { TRB_TOTPREV->FILIAL , TRB_TOTPREV->PREFIXO , TRB_TOTPREV->NUM , TRB_TOTPREV->PARCELA , TRB_TOTPREV->TIPO , ; 
			                TRB_TOTPREV->CLIFOR , TRB_TOTPREV->LOJA , TRB_TOTPREV->EMISSAO , TRB_TOTPREV->VENCREA , TRB_TOTPREV->VALOR , ; 
		    	            "" , "" , "" , "" , "" , "" } )
		 	dbSkip()
		Enddo		
		
		// Fecha area temporaria
		dbSelectArea("TRB_TOTPREV")
		dbCloseArea()			
					
	Elseif cTipo == "AN"		// Antecipados	
	
		// Executa a query dos antecipados
		A50QRYRA(aListBox[oListBox:nAt,C_CODNAT],.T.)
		// Preenche com os dados dos antecipados
		dbSelectArea("TRB_RA")
		Do While !Eof()
			aAdd( aDet , { TRB_RA->FILIAL , TRB_RA->PREFIXO , TRB_RA->NUM , TRB_RA->PARCELA , TRB_RA->TIPO , ; 
			                TRB_RA->CLIFOR , TRB_RA->LOJA , TRB_RA->EMISSAO , TRB_RA->VENCREA , TRB_RA->VALOR , ; 
		    	            "" , "" , "" , "" , "" , "" } )
		 	dbSkip()
		Enddo			
		
		// Fecha area temporaria
		dbSelectArea("TRB_RA")
		dbCloseArea()					
		
	Elseif cTipo == "VE"		// Vencidos		
	
		// Executa a query dos vencidos
		A50QRYVENC(aListBox[oListBox:nAt,C_CODNAT],.T.)
		// Preenche com os dados dos vencidos
		dbSelectArea("TRB_VENC")
		Do While !Eof()
			
			If TRB_VENC->TIPO == 'VDR' .and. TRB_VENC->VENCREA - dDataBase >= -3
				aAdd( aDet , { TRB_VENC->FILIAL , TRB_VENC->PREFIXO , TRB_VENC->NUM , TRB_VENC->PARCELA , TRB_VENC->TIPO , ; 
				                TRB_VENC->CLIFOR , TRB_VENC->LOJA , TRB_VENC->EMISSAO , TRB_VENC->VENCREA , TRB_VENC->VALOR , ; 
			    	            "" , "" , "" , "" , "" , "" } )

			Else
				aAdd( aDet , { TRB_VENC->FILIAL , TRB_VENC->PREFIXO , TRB_VENC->NUM , TRB_VENC->PARCELA , TRB_VENC->TIPO , ; 
				                TRB_VENC->CLIFOR , TRB_VENC->LOJA , TRB_VENC->EMISSAO , TRB_VENC->VENCREA , TRB_VENC->VALOR , ; 
			    	            "" , "" , "" , "" , "" , "" } )
		 	EndIf
		 	
		 	dbSkip()
		Enddo				
		
		// Fecha area temporaria
		dbSelectArea("TRB_VENC")
		dbCloseArea()					
		
	Endif	
		

	// Exibe os movimentos analiticos
	If Len(aDet) == 0
	
		Alert("Nao foi encontrato nenhum movimento para a natureza "+Alltrim(aListBox[oListBox:nAt,C_CODNAT])+" em " + cDescTipo )
		
	Else	
	        
		// Calcula o valor total 
		nValTot := 0
		For nI := 1 to Len(aDet)
			nValTot += aDet[nI,10]
		Next
		
		// Monta a tela de exibicao
		DEFINE MSDIALOG oDlg03 TITLE OemToAnsi( "Detalhamento" ) FROM 000,000 TO 320,1000 PIXEL
		
			DEFINE SBUTTON FROM 138,350 TYPE 1 ACTION (oDlg03:End()) ENABLE OF oDlg03

			@ 005,008 SAY OemToAnsi("Natureza: ")+aListBox[oListBox:nAt,C_CODNAT]+aListBox[oListBox:nAt,C_DESCNAT] OF oDlg03 PIXEL
			@ 005,138 SAY OemToAnsi("Em: ")+cDescTipo OF oDlg03 PIXEL			
			@ 005,208 SAY OemToAnsi("Total: ")+Transform(nValTot,cPictVal) OF oDlg03 PIXEL						
			
			DEFINE FONT oFont NAME "Courier New" SIZE 0,-11
			@ 015,000 LISTBOX oDet FIELDS HEADER "Filial","Prefixo","Titulo","Parcela","Tipo","Cli/For","Loja","Emissao","Vencto Real","Valor","Banco","Agencia","Conta","Rec/Pag","Historico","Tipodoc" ;
										 SIZE 500,110 SCROLL PIXEL FONT oFONT
			
			oDet:SetArray(aDet)					
			oDet:bLine := { || 	{ aDet[oDet:nAt,1],;
									 aDet[oDet:nAt,2],;
									 aDet[oDet:nAt,3],;
									 aDet[oDet:nAt,4],;
			 						 aDet[oDet:nAt,5],;
			 						 aDet[oDet:nAt,6],;
			 						 aDet[oDet:nAt,7],;
			 						 aDet[oDet:nAt,8],;
			 						 aDet[oDet:nAt,9],;
			 						 Transform(aDet[oDet:nAt,10],cPictVal),;
			 						 aDet[oDet:nAt,11],;
			 						 aDet[oDet:nAt,12],;
			 						 aDet[oDet:nAt,13],;
			 						 aDet[oDet:nAt,14],;
			 						 aDet[oDet:nAt,15],;
			 						 aDet[oDet:nAt,16] } }						
		
		ACTIVATE MSDIALOG oDlg03 CENTERED
		
	Endif	

Endif

Return NIL



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A50QRYREAL³ Autor ³ Expedito Mendonca Jr  ³ Data ³10/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Query dos realizados                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A50QRYREALIZ(dDiaProc,cNaturez,lDet)					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dDiaProc,cNaturez,lDet                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A50QRYREALIZ(dDiaProc,cNaturez,lDet)
Local cSelect,cFrom,cWhere
Local cQuery
         
If lDet
	cSelect := "SELECT E5_FILIAL, E5_DTDISPO, E5_BANCO, E5_AGENCIA, E5_CONTA, (Case when E5_RECPAG = 'R' Then E5_VALOR Else E5_VALOR * -1 End) VALOR, E5_RECPAG, E5_HISTOR, E5_TIPODOC, E5_PREFIXO, E5_NUMERO, E5_PARCELA, E5_TIPO, E5_CLIFOR, E5_LOJA"
Else
	cSelect := "SELECT SUM( Case when E5_RECPAG = 'R' Then E5_VALOR Else E5_VALOR * -1 End ) VALOR"
Endif

cFrom := " FROM " + RetSqlName("SE5") + " SE5"
cWhere := " WHERE E5_FILIAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cWhere += " AND E5_DTDISPO = '" + DTOS(dDiaProc) + "'"
If Alltrim(cNaturez) == '30204' //SE FOR NATUREZA 30204, DEVO SOMENTE PGAR OS QUE SAO IMP, OS QUE SAO DIFERENTES DE IMP DEVEM SER LANCADAS NA 30207...
	cWhere += " AND E5_NATUREZ = '" + cNaturez + "' AND E5_RECPAG = 'R' AND E5_TIPO <> 'DUR' "
ElseIf Alltrim(cNaturez) == '30207' 
	cWhere += " AND  (  ( E5_NATUREZ = '" + cNaturez + "' ) OR ( E5_NATUREZ = '30204' AND E5_RECPAG = 'P' )     ) "
Else
	cWhere += " AND E5_NATUREZ = '" + cNaturez + "'"
EndIf
cWhere += " AND E5_SITUACA <> 'C'"
cWhere += " AND E5_MOTBX NOT IN ('CEC','CMP','FAT','LIQ') " //tarasconi em 30.03.2014
cWhere += " AND E5_TIPODOC NOT IN ('DC','JR','MT','CH','CM','D2','J2','M2','C2','V2','CP') " //tarasconi em 30.03.2014 'DC','JR','MT','CM','D2','J2','M2','C2','V2','CP','TL'

//cWhere += "  AND E5_TIPO NOT IN " + cTpDescons + "

//TARASCONI EM 06.06.2014 - TRATAMENTO VDR, para estorno de VDR devemos mostrar.
//cWhere += " AND ( ( E5_TIPO NOT IN ('VDR') ) OR ( E5_RECPAG = 'P' AND E5_TIPO IN ('VDR') AND E5_TIPODOC = 'E2' AND E5_PREFIXO <> 'IMP' )  )" 

//TARASCONI EM 06.06.2014 - TRATAMENTO VDR, para estorno de VDR devemos mostrar. INCLUIDO TRATAMENTO CANCELAMENTO DE REEMBOLSO
cWhere += " AND ( ( E5_TIPO NOT IN ('VDR') ) OR ( E5_RECPAG = 'R' AND E5_TIPO IN ('VDR') AND E5_TIPODOC = 'TR' )  OR ( E5_RECPAG = 'P' AND E5_TIPO IN ('VDR') AND E5_TIPODOC = 'E2' AND E5_PREFIXO <> 'IMP' )  )" 

cWhere += " AND SE5.D_E_L_E_T_ <> '*'"

cQuery := cSelect+cFrom+cWhere

// Executa a query de selecao dos registros
//MemoWrit( "\ARGR050_2.txt" , cQuery )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB_REALIZ",.T.,.T.)
If Alias() == "TRB_REALIZ"
	TcSetField("TRB_REALIZ","VALOR","N",12,2)
	If lDet                                  
		TcSetField("TRB_REALIZ","E5_DTDISPO","D",8,0)	
	Endif
EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A50QRYPREV³ Autor ³ Expedito Mendonca Jr  ³ Data ³10/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Query dos previstos                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A50QRYPREV(dDiaProc,cNaturez,lDet)					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dDiaProc,cNaturez,lDet                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A50QRYPREV(dDiaProc,cNaturez,lDet)
Local cSelect1,cFrom1,cWhere1
Local cSelect2,cFrom2,cWhere2
Local cQuery            
         
// SE1
If lDet
	cSelect1 := "SELECT E1_FILIAL FILIAL, E1_EMISSAO EMISSAO, E1_VENCREA VENCREA, ( Case when E1_TIPO IN ('"+MV_CRNEG+"') Then E1_SALDO * -1 Else E1_SALDO End ) VALOR," 
	cSelect1 += " E1_PREFIXO PREFIXO, E1_NUM NUM, E1_PARCELA PARCELA, E1_TIPO TIPO, E1_CLIENTE CLIFOR, E1_LOJA LOJA, E1_NATUREZ NATUREZ "
Else
	cSelect1 := "SELECT SUM( Case when E1_TIPO IN ('"+MV_CRNEG+"') Then E1_SALDO * -1 Else E1_SALDO End ) VALOR"
Endif     

cFrom1  := " FROM " + RetSqlName("SE1") + " SE1"
cWhere1 := " WHERE E1_FILIAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"

If Alltrim(cNaturez) == '30207' .and. lDet
	cWhere1 += " AND ( ( E1_NATUREZ = '10106' AND E1_TIPO = 'VDR' ) "
	cWhere1 += " OR  ( E1_NATUREZ = '30207' AND E1_TIPO <> 'VDR' ) ) "
	//cWhere1 += " OR  ( E1_NATUREZ = '30204' AND E1_PREFIXO <> 'IMP' ) )
Else
	cWhere1 += " AND E1_VENCREA = '" + DTOS(dDiaProc) + "'"
	cWhere1 += " AND E1_TIPO NOT IN " + cTpDescons
	cWhere1 += " AND E1_NATUREZ = '" + cNaturez + "'"
EndIf

cWhere1 += " AND E1_MOEDA = 1"
cWhere1 += " AND E1_SALDO <> 0"
cWhere1 += " AND SE1.D_E_L_E_T_ <> '*'"
	  
// SE2	
If lDet
	cSelect2 := "SELECT E2_FILIAL FILIAL, E2_EMISSAO EMISSAO, E2_VENCREA VENCREA, ( Case when E2_TIPO IN ('"+MV_CPNEG+"') Then E2_SALDO Else E2_SALDO * -1 End ) VALOR," 
	cSelect2 += " E2_PREFIXO PREFIXO, E2_NUM NUM, E2_PARCELA PARCELA, E2_TIPO TIPO, E2_FORNECE CLIFOR, E2_LOJA LOJA, E2_NATUREZ NATUREZ "
Else
	cSelect2 := "SELECT SUM( Case when E2_TIPO IN ('"+MV_CPNEG+"') Then E2_SALDO Else E2_SALDO * -1 End ) VALOR"
Endif     
	
cFrom2 := " FROM " + RetSqlName("SE2") + " SE2"
cWhere2 := " WHERE E2_FILIAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cWhere2 += " AND E2_VENCREA = '" + DTOS(dDiaProc) + "'"
cWhere2 += " AND E2_NATUREZ = '" + cNaturez + "'"
cWhere2 += " AND E2_MOEDA = 1" 
cWhere2 += " AND E2_SALDO <> 0"
cWhere2 += " AND E2_TIPO NOT IN " + cTpDescons
cWhere2 += " AND SE2.D_E_L_E_T_ <> '*'"	
                                           
cQuery := cSelect1+cFrom1+cWhere1 + " UNION " + cSelect2+cFrom2+cWhere2
If !lDet
	cQuery := "SELECT SUM(TMP.VALOR) VALOR FROM ( " + cQuery + " ) TMP"
Endif

// Executa a query de selecao dos registros
//MemoWrit( "\ARGR050_3.txt" , cQuery )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB_PREV",.T.,.T.)
If Alias() == "TRB_PREV"
	TcSetField("TRB_PREV","VALOR","N",12,2)
	If lDet                                  
		TcSetField("TRB_PREV","EMISSAO","D",8,0)	
		TcSetField("TRB_PREV","VENCREA","D",8,0)			
	Endif	
EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A50QRYTOTP³ Autor ³ Expedito Mendonca Jr  ³ Data ³10/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Query dos total previsto                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A50QRYTOTPREV(cNaturez,lDet)							      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNaturez,lDet			                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A50QRYTOTPREV(cNaturez,lDet)
Local cSelect1,cFrom1,cWhere1
Local cSelect2,cFrom2,cWhere2
Local cQuery
         
// SE1
If lDet
//	cSelect1 := "SELECT E1_FILIAL FILIAL, E1_EMISSAO EMISSAO, E1_VENCREA VENCREA, ( Case when E1_TIPO IN ('"+MV_CRNEG+"') Then E1_VLCRUZ * -1 Else E1_VLCRUZ End ) VALOR," 
	cSelect1 := "SELECT E1_FILIAL FILIAL, E1_EMISSAO EMISSAO, E1_VENCREA VENCREA, ( Case when E1_TIPO IN ('"+MV_CRNEG+"') Then E1_SALDO * -1 Else E1_SALDO End ) VALOR," 
	cSelect1 += " E1_PREFIXO PREFIXO, E1_NUM NUM, E1_PARCELA PARCELA, E1_TIPO TIPO, E1_CLIENTE CLIFOR, E1_LOJA LOJA"
Else
//	cSelect1 := "SELECT SUM( Case when E1_TIPO IN ('"+MV_CRNEG+"') Then E1_VLCRUZ * -1 Else E1_VLCRUZ End ) VALOR"
	cSelect1 := "SELECT SUM( Case when E1_TIPO IN ('"+MV_CRNEG+"') Then E1_SALDO * -1 Else E1_SALDO End ) VALOR"
Endif
cFrom1  := " FROM " + RetSqlName("SE1") + " SE1"
cWhere1 := " WHERE E1_FILIAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cWhere1 += " AND E1_VENCREA BETWEEN '" + DTOS(mv_par01) + "' AND '" + DTOS(mv_par02) + "'"
cWhere1 += " AND E1_NATUREZ = '" + cNaturez + "'"
cWhere1 += " AND E1_MOEDA = 1"
cWhere1 += " AND E1_TIPO NOT IN " + cTpDescons
cWhere1 += " AND SE1.D_E_L_E_T_ <> '*'"
	    
// SE2	
If lDet
	//cSelect2 := "SELECT E2_FILIAL FILIAL, E2_EMISSAO EMISSAO, E2_VENCREA VENCREA, ( Case when E2_TIPO IN ('"+MV_CPNEG+"') Then E2_VLCRUZ Else E2_VLCRUZ * -1 End ) VALOR," 
	cSelect2 := "SELECT E2_FILIAL FILIAL, E2_EMISSAO EMISSAO, E2_VENCREA VENCREA, ( Case when E2_TIPO IN ('"+MV_CPNEG+"') Then E2_SALDO Else E2_SALDO * -1 End ) VALOR," 
	cSelect2 += " E2_PREFIXO PREFIXO, E2_NUM NUM, E2_PARCELA PARCELA, E2_TIPO TIPO, E2_FORNECE CLIFOR, E2_LOJA LOJA"
Else
	//cSelect2 := "SELECT SUM( Case when E2_TIPO IN ('"+MV_CPNEG+"') Then E2_VLCRUZ Else E2_VLCRUZ * -1 End ) VALOR"
	cSelect2 := "SELECT SUM( Case when E2_TIPO IN ('"+MV_CPNEG+"') Then E2_SALDO Else E2_SALDO * -1 End ) VALOR"
Endif
cFrom2  := " FROM " + RetSqlName("SE2") + " SE2"
cWhere2 := " WHERE E2_FILIAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"

If Alltrim(cNaturez) == '20201'
	cWhere2 += " AND E2_NATUREZ = '" + cNaturez + "' "
	cWhere2 += " AND E2_VENCREA >= '" + DTOS(dDataRef) + "'"
Else
	cWhere2 += " AND E2_VENCREA BETWEEN '" + DTOS(mv_par01) + "' AND '" + DTOS(mv_par02) + "'"
	cWhere2 += " AND E2_NATUREZ = '" + cNaturez + "'"
EndIf

cWhere2 += " AND E2_MOEDA = 1"
cWhere2 += " AND E2_TIPO NOT IN " + cTpDescons
cWhere2 += " AND SE2.D_E_L_E_T_ <> '*'"	

cQuery := cSelect1+cFrom1+cWhere1 + " UNION " + cSelect2+cFrom2+cWhere2
If !lDet
	cQuery := "SELECT SUM(TMP.VALOR) VALOR FROM ( " + cQuery + " ) TMP"
Endif

// Executa a query de selecao dos registros
//MemoWrit( "\ARGR050_8.txt" , cQuery )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB_TOTPREV",.T.,.T.)
If Alias() == "TRB_TOTPREV"
	TcSetField("TRB_TOTPREV","VALOR","N",12,2)
	If lDet                                  
		TcSetField("TRB_TOTPREV","EMISSAO","D",8,0)	
		TcSetField("TRB_TOTPREV","VENCREA","D",8,0)			
	Endif		
EndIf                                   

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A50QRYRA  ³ Autor ³ Expedito Mendonca Jr  ³ Data ³10/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Query dos antecipados                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A50QRYRA(cNaturez,lDet)								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNaturez,lDet  			                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A50QRYRA(cNaturez,lDet)
Local cSelect,cFrom,cWhere
Local cQuery
         
If lDet
	cSelect := "SELECT E1_FILIAL FILIAL, E1_EMISSAO EMISSAO, E1_VENCREA VENCREA, ( Case when E1_TIPO IN ('"+MV_CRNEG+"') Then E1_SALDO * -1 Else E1_SALDO End ) VALOR," 
	cSelect += " E1_PREFIXO PREFIXO, E1_NUM NUM, E1_PARCELA PARCELA, E1_TIPO TIPO, E1_CLIENTE CLIFOR, E1_LOJA LOJA"
Else
	cSelect := "SELECT SUM(E1_SALDO) VALOR"
Endif
cFrom  := " FROM " + RetSqlName("SE1") + " SE1"
cWhere := " WHERE E1_FILIAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cWhere += " AND E1_VENCREA BETWEEN '" + DTOS(mv_par01) + "' AND '" + DTOS(dDataRef) + "'"
cWhere += " AND E1_NATUREZ = '" + cNaturez + "'"
cWhere += " AND E1_TIPO = 'RA '"
cWhere += " AND E1_MOEDA = 1"
cWhere += " AND E1_SALDO <> 0"
cWhere += " AND SE1.D_E_L_E_T_ <> '*'"

cQuery := cSelect+cFrom+cWhere

// Executa a query de selecao dos registros
//MemoWrit( "\ARGR050_4.txt" , cQuery )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB_RA",.T.,.T.)
If Alias() == "TRB_RA"
	TcSetField("TRB_RA","VALOR","N",12,2)
	If lDet                                  
		TcSetField("TRB_RA","EMISSAO","D",8,0)	
		TcSetField("TRB_RA","VENCREA","D",8,0)			
	Endif		
EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A50QRYVENC³ Autor ³ Expedito Mendonca Jr  ³ Data ³10/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Query dos vencidos                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A50QRYVENC(cNaturez,lDet)							      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNaturez,lDet  			                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A50QRYVENC(cNaturez,lDet)
Local cSelect,cFrom,cWhere
Local cQuery
         
If lDet
	cSelect := "SELECT E1_FILIAL FILIAL, E1_EMISSAO EMISSAO, E1_VENCREA VENCREA, ( Case when E1_TIPO IN ('"+MV_CRNEG+"') Then E1_SALDO * -1 Else E1_SALDO End ) VALOR," 
	cSelect += " E1_PREFIXO PREFIXO, E1_NUM NUM, E1_PARCELA PARCELA, E1_TIPO TIPO, E1_CLIENTE CLIFOR, E1_LOJA LOJA"
Else
	cSelect := "SELECT SUM(E1_SALDO) VALOR"
Endif                                          
cFrom  := " FROM " + RetSqlName("SE1") + " SE1"
cWhere := " WHERE E1_FILIAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cWhere += " AND E1_VENCREA BETWEEN '" + DTOS(mv_par01) + "' AND '" + DTOS(dDataRef-1) + "'"
cWhere += " AND E1_NATUREZ = '" + cNaturez + "'"                      
cWhere += " AND E1_TIPO <> '" + MV_CRNEG + "'"		// Desconsidera as NCC's
cWhere += " AND E1_TIPO <> 'RA '"		// Desconsidera RA´s
cWhere += " AND E1_MOEDA = 1"
cWhere += " AND E1_SALDO <> 0"
cWhere += " AND E1_TIPO NOT IN " + cTpDescons 

cWhere += " AND SE1.D_E_L_E_T_ <> '*'"

cQuery := cSelect+cFrom+cWhere

// Executa a query de selecao dos registros
MemoWrit( "\ARGR050_5.txt" , cQuery )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB_VENC",.T.,.T.)
If Alias() == "TRB_VENC"
	TcSetField("TRB_VENC","VALOR","N",12,2)
	If lDet                                  
		TcSetField("TRB_VENC","EMISSAO","D",8,0)	
		TcSetField("TRB_VENC","VENCREA","D",8,0)			
	Endif			
EndIf

Return NIL
               

// ListAsArray
Static Function ListAsArray( cList, cDelimiter, nTamArr )

Local nPos            // Position of _cDelimiter in _cList
Local aList:={}

// Loop while there are more items to extract
While ( nPos := AT( cDelimiter, cList ) ) <> 0
	
	// Add the item to _aList and remove it from _cList
	aAdd( aList, SubStr( cList, 1, nPos - 1 ) )
	cList := SubStr( cList, nPos + 1 )
End
aAdd( aList, cList )                         // Add final element

Return( aList )











/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A050VDR   ³ Autor ³ Expedito Mendonca Jr  ³ Data ³10/02/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Define os valores dos titulos a receber tipo VDR vencidos  ³±±
±±³          ³ onde ja se passaram n dias e o cliente nao pagou,          ³±±
±±³          ³ ou seja, provavelmente, nao pagara e, desta forma, estes   ³±±
±±³          ³ titulos vao aparecer no fluxo de caixa como um compromisso ³±±
±±³          ³ a pagar, ou seja, a Argos provavelmente tera que devolver  ³±±
±±³          ³ ao banco o valor recebido.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A050VDR(cNaturez)    			                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNaturez		                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Argos Guindastes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A050VDR(cNaturez)
Local nI,dDataTmp
Local cSelect,cFrom,cWhere
Local cQuery             

// SE1
cSelect := "SELECT E1_FILIAL FILIAL, E1_EMISSAO EMISSAO, E1_VENCREA VENCREA, E1_SALDO VALOR," 
cSelect += " E1_PREFIXO PREFIXO, E1_NUM NUM, E1_PARCELA PARCELA, E1_TIPO TIPO, E1_CLIENTE CLIFOR, E1_LOJA LOJA"

cFrom  := " FROM " + RetSqlName("SE1") + " SE1"

cWhere := " WHERE E1_FILIAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cWhere += " AND E1_VENCREA <= '" +  DTOS(dDataRef-1) + "'"
//cWhere += " AND E1_NATUREZ = '" + cNaturez + "'"
cWhere += " AND E1_TIPO = 'VDR'"
cWhere += " AND E1_MOEDA = 1"
cWhere += " AND E1_SALDO <> 0"
cWhere += " AND SE1.D_E_L_E_T_ <> '*'"

cQuery := cSelect+cFrom+cWhere
	  
// Executa a query de selecao dos registros
//MemoWrit( "\ARGR050_12.txt" , cQuery )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB_VDR",.T.,.T.)
If Alias() == "TRB_VDR"
	TcSetField("TRB_VDR","VALOR","N",12,2)
	//If lDet                                  
		TcSetField("TRB_VDR","EMISSAO","D",8,0)	
		TcSetField("TRB_VDR","VENCREA","D",8,0)			
	//Endif	
EndIf
      
// Inicia processamento de preenchimento do array de titulos do tipo VDR que provavelmente nao serao pagos pelos clientes
aVDR := {}		// { E1_FILIAL, E1_EMISSAO, E1_VENCREA, VALOR, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_CLIENTE, E1_LOJA }
Do While !Eof()
         
	// Define se o titulo eh considerado de acordo com a quantidade de dias uteis que se passaram desde o seu vencimento
	dDataTmp := TRB_VDR->VENCREA
	
	nI := 1
	Do While nI <= 6 //mv_par17
		dDataTmp++
		If DataValida(dDataTmp) == dDataTmp
			nI++
		Endif
	Enddo
	
	
	// Preenche array com os titulos VDR vencidos considerados
	If TRB_VDR->VENCREA-3 < dDataRef .and. dDataTmp == dDataRef   //dDataRef > dDataTmp
		aAdd( aVDR , { TRB_VDR->FILIAL, TRB_VDR->EMISSAO, TRB_VDR->VENCREA, TRB_VDR->VALOR, TRB_VDR->PREFIXO, TRB_VDR->NUM, TRB_VDR->PARCELA, TRB_VDR->TIPO, TRB_VDR->CLIFOR, TRB_VDR->LOJA } )
	Endif

	dbSelectArea("TRB_VDR")
	dbSkip()
Enddo

// Fecha area temporaria
dbSelectArea("TRB_VDR")
dbCloseArea()
        
Return NIL










































*****************************************************************************************************************************************************************
*****************************************************************************************************************************************************************
*****************************************************************************************************************************************************************
Static Function A050Frt(cNaturez)
Local cQuery,aParc,nI

// Monta a query
cQuery := "SELECT C5_FRTARGO, C5_FILIAL, C5_NUM, C6_ITEM, C5_CLIENTE, C5_LOJACLI, C5_EMISSAO , C6_ENTREG, (Case when C6_ENTREG  < '" + DTOS(dDataRef) + "' Then '" + DTOS(dDataRef) + "' Else C6_ENTREG End) DTREF, "
cQuery += " C5_CONDPAG COND, ( (C6_QTDVEN-C6_QTDENT)*C6_PRCVEN ) VALOR"
cQuery += " FROM " + RetSqlName("SC6") + " SC6, " + RetSqlName("SC5") + " SC5, " + RetSqlName("SE4") + " SE4, " + RetSqlName("SF4") + " SF4" 
cQuery += " WHERE C6_FILIAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cQuery += " AND SC6.C6_BLQ <> 'R'"
cQuery += " AND SC6.D_E_L_E_T_ <> '*'"
cQuery += " AND SC6.C6_NOTA = ' '" //TARASCONI EM 13.05.2014 NAO PRECISO PEGAR OS FATURADOS

// Relacionamento com a tabela SC5
cQuery += " AND C5_FILIAL = C6_FILIAL"
cQuery += " AND C5_NUM = C6_NUM"
cQuery += " AND C5_TIPO NOT IN ('B','D')"
//cQuery += " AND C5_NATUREZ = '" + cNaturez + "'" a natureza nao necessariamente é a 20402, pode ser qq uma, desde que tenha C5_FRTARGO
cQuery += " AND C5_MOEDA = 1"
cQuery += " AND C5_FRTARGO > 0"
cQuery += " AND SC5.D_E_L_E_T_ <> '*'"
// Relacionamento com a tabela SE4
cQuery += " AND E4_FILIAL = SUBSTRING(C5_FILIAL,1,2)+'    '"
cQuery += " AND E4_CODIGO = C5_CONDPAG"
//cQuery += " AND E4_TIPO <> '9'"
cQuery += " AND SE4.D_E_L_E_T_ <> '*'"
// Relacionamento com a tabela SF4
cQuery += " AND F4_FILIAL = C6_FILIAL"
cQuery += " AND F4_CODIGO = C6_TES"
cQuery += " AND F4_DUPLIC = 'S'"
cQuery += " AND SF4.D_E_L_E_T_ <> '*'"      
	
// Executa a query de selecao dos registros
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB_PV",.T.,.T.)
If Alias() == "TRB_PV"
	TcSetField("TRB_PV","DTREF","D",8,0)
	TcSetField("TRB_PV","C5_EMISSAO","D",8,0)	
	TcSetField("TRB_PV","VALOR","N",12,2)
EndIf
      
// Inicia processamento de preenchimento do array de pedidos de venda em aberto com os valores por data
aFrtVen := {}		// { C5_FILIAL, C5_NUM, C6_ITEM, C5_CLIENTE, C5_LOJACLI, C5_EMISSAO, VENCIMENTO , VALOR DA PARCELA }
Do While !Eof()
         
	If MV_PAR17 == 1

		dbSelectArea("SC9")
		dbSetOrder(1) //Filial + Peiddo + Item
	    If !dbSeek(xFilial('SC9')+TRB_PV->C5_NUM+TRB_PV->C6_ITEM,.f.)

			dbSelectArea("TRB_PV")
			dbSkip()
		    Loop
	    EndIf
	EndIf                             

	aAdd( aFrtVen , { TRB_PV->C5_FILIAL, TRB_PV->C5_NUM, TRB_PV->C6_ITEM, TRB_PV->C5_CLIENTE, TRB_PV->C5_LOJACLI, TRB_PV->C5_EMISSAO, If(TRB_PV->DTREF>=stod(TRB_PV->C6_ENTREG),stod(TRB_PV->C6_ENTREG)+45,stod(TRB_PV->C6_ENTREG)+30) , TRB_PV->c5_FRTARGO*-1 } )
		
	dbSelectArea("TRB_PV")
	dbSkip()
Enddo

// Fecha area temporaria
dbSelectArea("TRB_PV")
dbCloseArea()
        
Return NIL



*****************************************************************************************************************************************************************
*****************************************************************************************************************************************************************
*****************************************************************************************************************************************************************
Static Function A050Mon(cNaturez)
Local cQuery,aParc,nI

// Monta a query
cQuery := "SELECT C5_MONTAG, C5_FILIAL, C5_NUM, C6_ITEM, C5_CLIENTE, C5_LOJACLI, C5_EMISSAO , C6_ENTREG, (Case when C6_ENTREG  < '" + DTOS(dDataRef) + "' Then '" + DTOS(dDataRef) + "' Else C6_ENTREG End) DTREF, "
cQuery += " C5_CONDPAG COND, ( (C6_QTDVEN-C6_QTDENT)*C6_PRCVEN ) VALOR"
cQuery += " FROM " + RetSqlName("SC6") + " SC6, " + RetSqlName("SC5") + " SC5, " + RetSqlName("SE4") + " SE4, " + RetSqlName("SF4") + " SF4" 
cQuery += " WHERE C6_FILIAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cQuery += " AND SC6.C6_BLQ <> 'R'"
cQuery += " AND SC6.D_E_L_E_T_ <> '*'"
cQuery += " AND SC6.C6_NOTA = ' '" //TARASCONI EM 13.05.2014 NAO PRECISO PEGAR OS FATURADOS

// Relacionamento com a tabela SC5
cQuery += " AND C5_FILIAL = C6_FILIAL"
cQuery += " AND C5_NUM = C6_NUM"
cQuery += " AND C5_TIPO NOT IN ('B','D')"
//cQuery += " AND C5_NATUREZ = '" + cNaturez + "'" a natureza nao necessariamente é a 20402, pode ser qq uma, desde que tenha C5_FRTARGO
cQuery += " AND C5_MOEDA = 1"
cQuery += " AND C5_MONTAG > 0"
cQuery += " AND SC5.D_E_L_E_T_ <> '*'"
// Relacionamento com a tabela SE4
cQuery += " AND E4_FILIAL = SUBSTRING(C5_FILIAL,1,2)+'    '"
cQuery += " AND E4_CODIGO = C5_CONDPAG"
//cQuery += " AND E4_TIPO <> '9'"
cQuery += " AND SE4.D_E_L_E_T_ <> '*'"
// Relacionamento com a tabela SF4
cQuery += " AND F4_FILIAL = C6_FILIAL"
cQuery += " AND F4_CODIGO = C6_TES"
cQuery += " AND F4_DUPLIC = 'S'"
cQuery += " AND SF4.D_E_L_E_T_ <> '*'"      
	
// Executa a query de selecao dos registros
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB_PV",.T.,.T.)
If Alias() == "TRB_PV"
	TcSetField("TRB_PV","DTREF","D",8,0)
	TcSetField("TRB_PV","C5_EMISSAO","D",8,0)	
	TcSetField("TRB_PV","VALOR","N",12,2)
EndIf
      
// Inicia processamento de preenchimento do array de pedidos de venda em aberto com os valores por data
aMonVen := {}		// { C5_FILIAL, C5_NUM, C6_ITEM, C5_CLIENTE, C5_LOJACLI, C5_EMISSAO, VENCIMENTO , VALOR DA PARCELA }
Do While !Eof()
         
	If MV_PAR17 == 1

		dbSelectArea("SC9")
		dbSetOrder(1) //Filial + Peiddo + Item
	    If !dbSeek(xFilial('SC9')+TRB_PV->C5_NUM+TRB_PV->C6_ITEM,.f.)

			dbSelectArea("TRB_PV")
			dbSkip()
		    Loop
	    EndIf
	EndIf                             

	aAdd( aMonVen , { TRB_PV->C5_FILIAL, TRB_PV->C5_NUM, TRB_PV->C6_ITEM, TRB_PV->C5_CLIENTE, TRB_PV->C5_LOJACLI, TRB_PV->C5_EMISSAO, If(TRB_PV->DTREF>=stod(TRB_PV->C6_ENTREG),stod(TRB_PV->C6_ENTREG)+45,stod(TRB_PV->C6_ENTREG)+30) , TRB_PV->C5_MONTAG*-1 } )
		
	dbSelectArea("TRB_PV")
	dbSkip()
Enddo

// Fecha area temporaria
dbSelectArea("TRB_PV")
dbCloseArea()
        
Return NIL


*****************************************************************************************************************************************************************
*****************************************************************************************************************************************************************
*****************************************************************************************************************************************************************
Static Function A050Com(cNaturez)
Local cQuery,aParc,nI

// Monta a query
cQuery := "SELECT C5_COMIS1, C5_FILIAL, C5_NUM, C6_ITEM, C5_CLIENTE, C5_LOJACLI, C5_EMISSAO , C6_ENTREG, (Case when C6_ENTREG  < '" + DTOS(dDataRef) + "' Then '" + DTOS(dDataRef) + "' Else C6_ENTREG End) DTREF, "
cQuery += " C5_CONDPAG COND, ( (C6_QTDVEN-C6_QTDENT)*C6_PRCVEN ) VALOR"
cQuery += " FROM " + RetSqlName("SC6") + " SC6, " + RetSqlName("SC5") + " SC5, " + RetSqlName("SE4") + " SE4, " + RetSqlName("SF4") + " SF4" 
cQuery += " WHERE C6_FILIAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cQuery += " AND SC6.C6_BLQ <> 'R'"
cQuery += " AND SC6.D_E_L_E_T_ <> '*'"
cQuery += " AND SC6.C6_NOTA = ' '" //TARASCONI EM 13.05.2014 NAO PRECISO PEGAR OS FATURADOS

// Relacionamento com a tabela SC5
cQuery += " AND C5_FILIAL = C6_FILIAL"
cQuery += " AND C5_NUM = C6_NUM"
cQuery += " AND C5_TIPO NOT IN ('B','D')"
//cQuery += " AND C5_NATUREZ = '" + cNaturez + "'" a natureza nao necessariamente é a 20402, pode ser qq uma, desde que tenha C5_FRTARGO
cQuery += " AND C5_MOEDA = 1"
cQuery += " AND C5_COMIS1 > 0"
cQuery += " AND SC5.D_E_L_E_T_ <> '*'"
// Relacionamento com a tabela SE4
cQuery += " AND E4_FILIAL = SUBSTRING(C5_FILIAL,1,2)+'    '"
cQuery += " AND E4_CODIGO = C5_CONDPAG"
//cQuery += " AND E4_TIPO <> '9'"
cQuery += " AND SE4.D_E_L_E_T_ <> '*'"
// Relacionamento com a tabela SF4
cQuery += " AND F4_FILIAL = C6_FILIAL"
cQuery += " AND F4_CODIGO = C6_TES"
cQuery += " AND F4_DUPLIC = 'S'"
cQuery += " AND SF4.D_E_L_E_T_ <> '*'"      
	
// Executa a query de selecao dos registros
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB_PV",.T.,.T.)
If Alias() == "TRB_PV"
	TcSetField("TRB_PV","DTREF","D",8,0)
	TcSetField("TRB_PV","C5_EMISSAO","D",8,0)	
	TcSetField("TRB_PV","VALOR","N",12,2)
EndIf
      
// Inicia processamento de preenchimento do array de pedidos de venda em aberto com os valores por data
aComVen := {}		// { C5_FILIAL, C5_NUM, C6_ITEM, C5_CLIENTE, C5_LOJACLI, C5_EMISSAO, VENCIMENTO , VALOR DA PARCELA }
Do While !Eof()
         
	If MV_PAR17 == 1

		dbSelectArea("SC9")
		dbSetOrder(1) //Filial + Peiddo + Item
	    If !dbSeek(xFilial('SC9')+TRB_PV->C5_NUM+TRB_PV->C6_ITEM,.f.)

			dbSelectArea("TRB_PV")
			dbSkip()
		    Loop
	    EndIf
	EndIf                             

	aAdd( aComVen , { TRB_PV->C5_FILIAL, TRB_PV->C5_NUM, TRB_PV->C6_ITEM, TRB_PV->C5_CLIENTE, TRB_PV->C5_LOJACLI, TRB_PV->C5_EMISSAO, If(TRB_PV->DTREF>=stod(TRB_PV->C6_ENTREG),stod(TRB_PV->C6_ENTREG)+45,stod(TRB_PV->C6_ENTREG)+30) , TRB_PV->VALOR*(TRB_PV->C5_COMIS1/100) * -1} )
		
	dbSelectArea("TRB_PV")
	dbSkip()
Enddo

// Fecha area temporaria
dbSelectArea("TRB_PV")
dbCloseArea()
        
Return NIL
