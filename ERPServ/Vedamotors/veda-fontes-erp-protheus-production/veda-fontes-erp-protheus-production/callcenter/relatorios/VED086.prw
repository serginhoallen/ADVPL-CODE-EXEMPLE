#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED086     º Autor ³ Carlos E. Reinert º Data ³  11/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Gerência de Call Center por Operador          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function VED086


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cInd
Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := "de acordo com os parametros informados pelo usuario."
Local cDesc3         := "Gerência de Call Center por Operador"
Local cPict          := ""
Local titulo       := "Gerência de Call Center por Operador"
Local nLin         := 80

//01234567890123456789012345678901234567890123456789012345678901234567890123456789
//0         10        20        30        40        50        60        70        80
//Operador
//     UF  Nr. Contatos    UF  Vendas Call-Center    UF  Vendas Faturamento
//     XX  999,999,999     XX  99,999,999,999.99     XX  99,999,999,999.99
//  TOTAL  999,999,999  TOTAL  99,999,999,999.99  TOTAL  99,999,999,999.99
//
//Emissão   Nr.NF   Cliente                              Valor Total        Ori  
//99/99/99  999999  999999 - XxxxxxxxxxXxxxxxxxxxXxxxx   99,999,999,999.99  Xxx  
//                                          TOTAL GERAL  99,999,999,999.99
Local Cabec1       := "     UF  Nr. Contatos    UF  Vendas Call-Center    UF  Vendas Faturamento"
Local Cabec2       := ""
Local imprime      := .T.
Local aOrd := {}   
	   				//01234567890123456789012345678901234567890123456789012345678901234567890123456789     
Private cCabecTmp := "Emissão   Nr.NF   Cliente                              Valor Total        Ori  "
Private nLinIni := 8
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite           := 80
Private tamanho          := "P"
Private nomeprog         := "VED086" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 15
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey        := 0
Private cPerg       := "VED086"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "VED086" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := ""

// Cria grupo de perguntas
ValidPerg()
pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  11/12/09   º±±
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

Local nOrdem

cString := "TRB"
// Cria arquivo temporario de impressao
aCampos:={}
AADD(aCampos,{ "OPER" ,"C",6,0 } )
AADD(aCampos,{ "EST"   ,"C",02,0 } )
AADD(aCampos,{ "NRCONT" ,"N",9,0 } )
AADD(aCampos,{ "VLTMK" ,"N",13,2 } )
AADD(aCampos,{ "VLFAT" ,"N",13,2 } )
cNomArq := CriaTrab(aCampos)        
Private cIdx := "OPER+EST"
IF (SELECT(cString) <> 0)
	dbSELECTAREA(cString)
	dbCLOSEAREA()
EndIf
dbUSEAREA(.T.,__localdriver,cNomArq,cString,nil,.F.)
IndRegua("TRB",cNomArq,cIdx,,,"Selecionando registros...")
	
// Busca estados do operador
cQry := " select X5_DESCRI, X5_CHAVE "
cQry += " from "+RetSQLName("SX5")
cQry += " where X5_FILIAL = '"+xFilial("SX5")+"' "
cQry += " and X5_TABELA = 'ZC' "
cQry += " and X5_DESCRI >= '"+mv_par03+"'"
cQry += " and X5_DESCRI <= '"+mv_par04+"'"
cQry += " and D_E_L_E_T_ <> '*' "
cQry += " order by X5_DESCRI, X5_CHAVE "

If Select("EST") <> 0
   DbSelectArea("EST")
   DbCloseArea("EST")
endif
TCQUERY cQry NEW ALIAS "EST"

cEst := ""
EST->(dbGoTop())
While !EST->(EOF())
    If EST->X5_CHAVE >= mv_par05 .And. EST->X5_CHAVE <= mv_par06
   		cEst += ", '"+EST->X5_CHAVE+"'"
   	EndIf
	EST->(dbSkip())
End      
cEst := SubStr(cEst, 2)

// Contatos TLV por estado
cQry := " select A1_EST, Count(*) QTD "
cQry += " from "+RetSQLName("SA1")+" A1, "+RetSQLName("SUA")+" UA "
cQry += " where UA_FILIAL = '"+xFilial("SUA")+"' "
cQry += " and A1_FILIAL = '"+xFilial("SA1")+"' "
cQry += " and UA_CLIENTE = A1_COD "
cQry += " and UA_LOJA = A1_LOJA "
cQry += " and UA_TMK = '1' "
cQry += " and UA_EMISSAO >= '"+DToS(mv_par01)+"' "
cQry += " and UA_EMISSAO <= '"+DToS(mv_par02)+"' "
cQry += " and A1_EST IN ("+cEst+")"
cQry += " and A1.D_E_L_E_T_ <> '*' "
cQry += " and UA.D_E_L_E_T_ <> '*' "
cQry += " group by A1_EST "

If Select("TMP") <> 0
   DbSelectArea("TMP")
   DbCloseArea("TMP")
endif
TCQUERY cQry NEW ALIAS "TMP"

dbSelectArea("TMP")
dbGoTop()
While !TMP->(EOF())
	cOperador := AllTrim(Posicione("SX5",1,xFilial("SX5")+"ZC"+TMP->A1_EST,"X5_DESCRI"))
	If fSeekTRB(cOperador+TMP->A1_EST)
		RecLock(cString, .F.)
		TRB->NRCONT += TMP->QTD
		MsUnlock(cString)
	Else
		RecLock(cString, .T.)
		TRB->OPER := cOperador 
		TRB->EST := TMP->A1_EST
		TRB->NRCONT := TMP->QTD
		TRB->VLTMK := 0
		TRB->VLFAT := 0
		MsUnlock(cString)
	EndIf
	TMP->(dbSkip())     
End
// Contatos TMK por estado
cQry := " select A1_EST, Count(*) QTD "
cQry += " from "+RetSQLName("SA1")+" A1, "+RetSQLName("SUC")+" UC "
cQry += " where UC_FILIAL = '"+xFilial("SUC")+"' "
cQry += " and A1_FILIAL = '"+xFilial("SA1")+"' "
cQry += " and UC_CHAVE = A1_COD+A1_LOJA "
cQry += " and UC_OPERACA = '2' "
cQry += " and UC_DATA >= '"+DToS(mv_par01)+"' "
cQry += " and UC_DATA <= '"+DToS(mv_par02)+"' "
cQry += " and A1_EST IN ("+cEst+")"
cQry += " and UC_ENTIDAD = 'SA1' "
cQry += " and A1.D_E_L_E_T_ <> '*' "
cQry += " and UC.D_E_L_E_T_ <> '*' "
cQry += " group by A1_EST "

DbSelectArea("TMP")
DbCloseArea("TMP")
TCQUERY cQry NEW ALIAS "TMP"

dbSelectArea("TMP")
dbGoTop()
While !TMP->(EOF())
	cOperador := AllTrim(Posicione("SX5",1,xFilial("SX5")+"ZC"+TMP->A1_EST,"X5_DESCRI"))
	If fSeekTRB(cOperador+TMP->A1_EST)
		RecLock(cString, .F.)
		TRB->NRCONT += TMP->QTD
		MsUnlock(cString)
	Else
		RecLock(cString, .T.)
		TRB->OPER := cOperador 
		TRB->EST := TMP->A1_EST
		TRB->NRCONT := TMP->QTD
		TRB->VLTMK := 0
		TRB->VLFAT := 0
		MsUnlock(cString)
	EndIf
	TMP->(dbSkip())     
End

// Faturamento TMK por estado
cQry := " select A1_EST, Sum(D2_TOTAL) VTMK "
cQry += " from "+RetSQLName("SA1")+" A1, "+RetSQLName("SF4")+" F4, "+RetSQLName("SC5")+" C5, "+RetSQLName("SC6")+" C6, "+RetSQLName("SD2")+" D2 "
cQry += " where D2_FILIAL = '"+xFilial("SD2")+"' "
cQry += " and A1_FILIAL = '"+xFilial("SA1")+"' "
cQry += " and F4_FILIAL = '"+xFilial("SF4")+"' "
cQry += " and C5_FILIAL = '"+xFilial("SC5")+"' "
cQry += " and C6_FILIAL = '"+xFilial("SC6")+"' "
cQry += " and D2_PEDIDO = C5_NUM "
cQry += " and D2_PEDIDO = C6_NUM "
cQry += " and D2_ITEMPV = C6_ITEM "
cQry += " and D2_TES = F4_CODIGO "
cQry += " and D2_CLIENTE = A1_COD "
cQry += " and D2_LOJA = A1_LOJA "
cQry += " and D2_EMISSAO >= '"+DToS(mv_par01)+"' "
cQry += " and D2_EMISSAO <= '"+DToS(mv_par02)+"' " 
cQry += " and A1_EST IN ("+cEst+")"
cQry += " and C5_VEND1 NOT IN ('000131','000132') "
cQry += " and Left(C6_PEDCLI, 3) = 'TMK'  "
cQry += " and F4_DUPLIC = 'S' "
cQry += " and A1.D_E_L_E_T_ <> '*' "
cQry += " and F4.D_E_L_E_T_ <> '*' "
cQry += " and C6.D_E_L_E_T_ <> '*' "
cQry += " and C5.D_E_L_E_T_ <> '*' "
cQry += " and D2.D_E_L_E_T_ <> '*' "
cQry += " group by A1_EST "

DbSelectArea("TMP")
DbCloseArea("TMP")
TCQUERY cQry NEW ALIAS "TMP"

While !TMP->(EOF())
	cOperador := AllTrim(Posicione("SX5",1,xFilial("SX5")+"ZC"+TMP->A1_EST,"X5_DESCRI"))
	If fSeekTRB(cOperador+TMP->A1_EST)
		RecLock(cString, .F.)
		TRB->VLTMK += TMP->VTMK
		MsUnlock(cString)
	Else
		RecLock(cString, .T.)
		TRB->OPER := cOperador 
		TRB->EST := TMP->A1_EST
		TRB->NRCONT := 0
		TRB->VLTMK := TMP->VTMK
		TRB->VLFAT := 0
		MsUnlock(cString)
	EndIf
	TMP->(dbSkip())     
End
	
// Faturamento TMK por estado
cQry := " select A1_EST, Sum(D2_TOTAL) VEND "
cQry += " from "+RetSQLName("SA1")+" A1, "+RetSQLName("SF4")+" F4, "+RetSQLName("SC5")+" C5, "+RetSQLName("SC6")+" C6, "+RetSQLName("SD2")+" D2 "
cQry += " where D2_FILIAL = '"+xFilial("SD2")+"' "
cQry += " and A1_FILIAL = '"+xFilial("SA1")+"' "
cQry += " and F4_FILIAL = '"+xFilial("SF4")+"' "
cQry += " and C5_FILIAL = '"+xFilial("SC5")+"' "
cQry += " and C6_FILIAL = '"+xFilial("SC6")+"' "
cQry += " and D2_PEDIDO = C5_NUM "
cQry += " and D2_PEDIDO = C6_NUM "
cQry += " and D2_ITEMPV = C6_ITEM "
cQry += " and D2_TES = F4_CODIGO "
cQry += " and D2_CLIENTE = A1_COD "
cQry += " and D2_LOJA = A1_LOJA "
cQry += " and D2_EMISSAO >= '"+DToS(mv_par01)+"' "
cQry += " and D2_EMISSAO <= '"+DToS(mv_par02)+"' " 
cQry += " and A1_EST IN ("+cEst+")"
cQry += " and C5_VEND1 NOT IN ('000131','000132') "
cQry += " and Left(C6_PEDCLI, 3) <> 'TMK' "
cQry += " and F4_DUPLIC = 'S' "
cQry += " and A1.D_E_L_E_T_ <> '*' "
cQry += " and F4.D_E_L_E_T_ <> '*' "
cQry += " and C6.D_E_L_E_T_ <> '*' "
cQry += " and C5.D_E_L_E_T_ <> '*' "
cQry += " and D2.D_E_L_E_T_ <> '*' "
cQry += " group by A1_EST "

DbSelectArea("TMP")
DbCloseArea("TMP")
TCQUERY cQry NEW ALIAS "TMP"

dbSelectArea("TMP")       
dbGoTop()          
While !TMP->(EOF())
	cOperador := AllTrim(Posicione("SX5",1,xFilial("SX5")+"ZC"+TMP->A1_EST,"X5_DESCRI"))
	If fSeekTRB(cOperador+TMP->A1_EST)
		RecLock(cString, .F.)
		TRB->VLFAT += TMP->VEND
		MsUnlock(cString)
	Else
		RecLock(cString, .T.)
		TRB->OPER := cOperador
		TRB->EST := TMP->A1_EST
		TRB->NRCONT := 0
		TRB->VLTMK := 0
		TRB->VLFAT := TMP->VEND
		MsUnlock(cString)
	EndIf
	TMP->(dbSkip())
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionamento do primeiro registro e loop principal. Pode-se criar ³
//³ a logica da seguinte maneira: Posiciona-se na filial corrente e pro ³
//³ cessa enquanto a filial do registro for a filial corrente. Por exem ³
//³ plo, substitua o dbGoTop() e o While !EOF() abaixo pela sintaxe:    ³
//³                                                                     ³
//³ dbSeek(xFilial())                                                   ³
//³ While !EOF() .And. xFilial() == A1_FILIAL                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O tratamento dos parametros deve ser feito dentro da logica do seu  ³
//³ relatorio. Geralmente a chave principal e a filial (isto vale prin- ³
//³ cipalmente se o arquivo for um arquivo padrao). Posiciona-se o pri- ³
//³ meiro registro pela filial + pela chave secundaria (codigo por exem ³
//³ plo), e processa enquanto estes valores estiverem dentro dos parame ³
//³ tros definidos. Suponha por exemplo o uso de dois parametros:       ³
//³ mv_par01 -> Indica o codigo inicial a processar                     ³
//³ mv_par02 -> Indica o codigo final a processar                       ³
//³                                                                     ³
//³ dbSeek(xFilial()+mv_par01,.T.) // Posiciona no 1o.reg. satisfatorio ³
//³ While !EOF() .And. xFilial() == A1_FILIAL .And. A1_COD <= mv_par02  ³
//³                                                                     ³
//³ Assim o processamento ocorrera enquanto o codigo do registro posicio³
//³ nado for menor ou igual ao parametro mv_par02, que indica o codigo  ³
//³ limite para o processamento. Caso existam outros parametros a serem ³
//³ checados, isto deve ser feito dentro da estrutura de laço (WHILE):  ³
//³                                                                     ³
//³ mv_par01 -> Indica o codigo inicial a processar                     ³
//³ mv_par02 -> Indica o codigo final a processar                       ³
//³ mv_par03 -> Considera qual estado?                                  ³
//³                                                                     ³
//³ dbSeek(xFilial()+mv_par01,.T.) // Posiciona no 1o.reg. satisfatorio ³
//³ While !EOF() .And. xFilial() == A1_FILIAL .And. A1_COD <= mv_par02  ³
//³                                                                     ³
//³     If A1_EST <> mv_par03                                           ³
//³         dbSkip()                                                    ³
//³         Loop                                                        ³
//³     Endif                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cOperTmp := ""
nNrCont := 0
nVlTmk := 0
nVlFat := 0
nTtCont := 0
nTtTmk := 0
nTtFat := 0
TRB->(dbGoTop())
While !TRB->(EOF())

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   
   IncRegua()
   
   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Impressao do cabecalho do relatorio. . .                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := nLinIni
   Endif
   
   // Coloque aqui a logica da impressao do seu programa...
   // Utilize PSAY para saida na impressora. Por exemplo:

//01234567890123456789012345678901234567890123456789012345678901234567890123456789
//0         10        20        30        40        50        60        70        80
//Operador
//     UF  Nr. Contatos    UF  Vendas Call-Center    UF  Vendas (Outros)
//     XX  999,999,999     XX  99,999,999,999.99     XX  99,999,999,999.99
//  TOTAL  999,999,999  TOTAL  99,999,999,999.99  TOTAL  99,999,999,999.99
//
//Emissão   Nr.NF   Cliente                              Valor Total        Ori  
//99/99/99  999999  999999 - XxxxxxxxxxXxxxxxxxxxXxxxx   99,999,999,999.99  Xxx  
    
	If cOperTmp <> TRB->OPER
		
		// totais do operador processado
		If !Empty(cOperTmp)
			@nLin,02 PSAY "TOTAL"
			@nLin,09 PSAY Transform(nNrCont, "999,999,999")
			@nLin,22 PSAY "TOTAL"
			@nLin,29 PSAY Transform(nVlTmk, "99,999,999,999.99")
			@nLin,48 PSAY "TOTAL"
			@nLin,55 PSAY Transform(nVlFat, "99,999,999,999.99")
			
			If mv_par07 == 1 
				fImpDetail(cOperTmp, @nLin, Titulo,Cabec1,Cabec2)
			EndIf
			nLin += 2
		EndIf
		
		@nLin,00 PSAY "Operador: " + TRB->OPER + " - " + Upper(AllTrim(Posicione("SU7", 1, xFilial("SU7")+TRB->OPER, "U7_NOME")))
		nTtCont += nNrCont
		nTtTmk += nVlTmk
		nTtFat += nVlFat
		nNrCont := 0
		nVlTmk := 0
		nVlFat := 0
		nLin ++
	EndIf
    
//	If TRB->NRCONT > 0
		@nLin,05 PSAY TRB->EST
		@nLin,09 PSAY Transform(TRB->NRCONT, "999,999,999")
		nNrCont += TRB->NRCONT
//	EndIf         
//	If TRB->VLTMK > 0
		@nLin,25 PSAY TRB->EST
		@nLin,29 PSAY Transform(TRB->VLTMK, "99,999,999,999.99")
		nVlTmk += TRB->VLTMK
//	EndIf
//	If TRB->VLFAT
		@nLin,51 PSAY TRB->EST
		@nLin,55 PSAY Transform(TRB->VLFAT, "99,999,999,999.99")
		nvlFat += TRB->VLFAT
//	EndIf
	nLin ++ // Avanca a linha de impressao
	
	cOperTmp := TRB->OPER
		
	TRB->(dbSkip()) // Avanca o ponteiro do registro no arquivo
EndDo

// Totais do ultimo operador
If !Empty(cOperTmp)
	nTtCont += nNrCont
	nTtTmk += nVlTmk
	nTtFat += nVlFat
	@nLin,02 PSAY "TOTAL"
	@nLin,09 PSAY Transform(nNrCont, "999,999,999")
	@nLin,22 PSAY "TOTAL"
	@nLin,29 PSAY Transform(nVlTmk, "99,999,999,999.99")
	@nLin,48 PSAY "TOTAL"
	@nLin,55 PSAY Transform(nVlFat, "99,999,999,999.99")
	
	If mv_par07 == 1 
		fImpDetail(cOperTmp, @nLin, Titulo,Cabec1,Cabec2)
	EndIf
EndIf

// totais gerais
nLin += 2
@nLin,00 PSAY "TOTAL GERAL " 
nLin ++
@nLin,00 PSAY "NR.CONT"
@nLin,09 PSAY Transform(nTtCont, "999,999,999")
@nLin,21 PSAY "VL.TMK"
@nLin,29 PSAY Transform(nTtTmk, "99,999,999,999.99")
@nLin,47 PSAY "VL.FAT"
@nLin,55 PSAY Transform(nTtFat, "99,999,999,999.99")
nLin ++
@nLin,21 PSAY "TOTAL DE VENDAS"
@nLin,55 PSAY Transform(nTtTmk + nTtFat, "99,999,999,999.99")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return

Static Function fSeekTRB(cSeek)

	Local bRet := .F.
	
	dbSelectArea(cString)
	dbGoTop()
	While !TRB->(EOF())
		
		If TRB->(&cIdx) == cSeek
			bRet := .T.
			Exit
		EndIf
		
		TRB->(dbSkip())
	End
	
Return bRet

Static Function fImpDetail(cOperTmp, nLin, Titulo,Cabec1,Cabec2) //_cOper
	
	// Busca estados do operador
	cQry := " select X5_DESCRI, X5_CHAVE "
	cQry += " from "+RetSQLName("SX5")
	cQry += " where X5_FILIAL = '"+xFilial("SX5")+"' "
	cQry += " and X5_TABELA = 'ZC' "
	cQry += " and RTrim(X5_DESCRI) = '"+AllTrim(cOperTmp)+"'"
	cQry += " and D_E_L_E_T_ <> '*' "
	cQry += " order by X5_DESCRI, X5_CHAVE "
	
	If Select("EST") <> 0
	   DbSelectArea("EST")
	   DbCloseArea("EST")
	endif
	TCQUERY cQry NEW ALIAS "EST"
	
	cEst := ""
	EST->(dbGoTop())
	While !EST->(EOF())
	    If EST->X5_CHAVE >= mv_par05 .And. EST->X5_CHAVE <= mv_par06
	   		cEst += ", '"+AllTrim(EST->X5_CHAVE)+"'"
	   	EndIf
		EST->(dbSkip())
	End      
	cEst := SubStr(cEst, 2)

	// Faturamento do operador
	cQry := " select A1_COD, A1_NOME, D2_DOC, D2_SERIE, C5_ORIGEM, D2_EMISSAO, Sum(D2_TOTAL) D2_TOTAL "
	cQry += " from "+RetSQLName("SA1")+" A1, "+RetSQLName("SF4")+" F4, "+RetSQLName("SC5")+" C5, "+RetSQLName("SC6")+" C6, "+RetSQLName("SD2")+" D2 "
	cQry += " where D2_FILIAL = '"+xFilial("SD2")+"' "
	cQry += " and A1_FILIAL = '"+xFilial("SA1")+"' "
	cQry += " and F4_FILIAL = '"+xFilial("SF4")+"' "
	cQry += " and C5_FILIAL = '"+xFilial("SC5")+"' "
	cQry += " and C6_FILIAL = '"+xFilial("SC6")+"' "
	cQry += " and D2_PEDIDO = C5_NUM "
	cQry += " and D2_PEDIDO = C6_NUM "
	cQry += " and D2_ITEMPV = C6_ITEM "
	cQry += " and D2_TES = F4_CODIGO "
	cQry += " and D2_CLIENTE = A1_COD "
	cQry += " and D2_LOJA = A1_LOJA "
	cQry += " and D2_EMISSAO >= '"+DToS(mv_par01)+"' "
	cQry += " and D2_EMISSAO <= '"+DToS(mv_par02)+"' " 
	cQry += " and A1_EST IN ("+cEst+")"
	cQry += " and C5_VEND1 NOT IN ('000131','000132') "
	cQry += " and F4_DUPLIC = 'S' "
	cQry += " and A1.D_E_L_E_T_ <> '*' "
	cQry += " and F4.D_E_L_E_T_ <> '*' "
	cQry += " and C6.D_E_L_E_T_ <> '*' "
	cQry += " and C5.D_E_L_E_T_ <> '*' "
	cQry += " and D2.D_E_L_E_T_ <> '*' "
	cQry += " group by A1_COD, A1_NOME, D2_DOC, D2_SERIE, C5_ORIGEM, D2_EMISSAO "
	cQry += " order by D2_EMISSAO, D2_DOC "
	
	DbSelectArea("TMP")
	DbCloseArea("TMP")
	TCQUERY cQry NEW ALIAS "TMP"

	dbSelectArea("TMP")       
	dbGoTop()          
	nLin +=2
	@nLin,00 PSAY "DETALHAMENTO DO FATURAMENTO" 
	nLin ++
	@nLin, 00 PSAY cCabecTmp 
	While !TMP->(EOF())
		
		If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
	      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	      nLin := nLinIni
	      @nLin, 00 PSAY cCabecTmp 
	   Endif	

//01234567890123456789012345678901234567890123456789012345678901234567890123456789
//0         10        20        30        40        50        60        70        80
//Emissão   Nr.NF   Cliente                              Valor Total        Ori  
//99/99/99  999999  999999 - XxxxxxxxxxXxxxxxxxxxXxxxx   99,999,999,999.99  Xxx  
//	A1_COD, A1_NOME, D2_DOC, D2_SERIE, C5_ORIGEM, D2_EMISSAO, Sum(D2_TOTAL) D2_TOTAL "
		nLin ++

		@nLin, 00 PSAY DToC(SToD(TMP->D2_EMISSAO))
		@nLin, 10 PSAY TMP->D2_DOC
		@nLin, 18 PSAY TMP->A1_COD + " - " + Left(TMP->A1_NOME, 25)
		@nLin, 55 PSAY Transform(TMP->D2_TOTAL, "99,999,999,999.99")
		@nLin, 74 PSAY TMP->C5_ORIGEM
		
		TMP->(dbSkip())	
	End
	
Return

// Cria SX1 - Perguntas
Static Function ValidPerg()

Local _sAlias := Alias()
Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,10)

AADD(aRegs,{cPerg,"01","Periodo de    ?","","","mv_ch1","D",8 ,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Periodo ate  ?","","","mv_ch2","D",8 ,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Operador de    ?","","","mv_ch3","C",6 ,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SU7","",""})
AADD(aRegs,{cPerg,"04","Operador ate  ?","","","mv_ch4","C",6 ,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SU7","",""})
AADD(aRegs,{cPerg,"05","Estado de?","","","mv_ch5","C",2 ,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","12","",""})
AADD(aRegs,{cPerg,"06","Estado ate ?","","","mv_ch6","C",2 ,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","12","",""})
AADD(aRegs,{cPerg,"07","Detalhar vendas ?","","","mv_chd","N",1 ,0,0,"C","","mv_par07","Sim","","","","","Não","","","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(_sAlias)

Return
