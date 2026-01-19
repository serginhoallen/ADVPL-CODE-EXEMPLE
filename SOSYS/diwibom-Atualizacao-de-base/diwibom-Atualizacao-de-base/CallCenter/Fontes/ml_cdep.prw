#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_CDEP   º Autor ³ Jose Vergani       º Data ³  27/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Consulta de Descontos Promocionais                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para cliente Divibom                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ML_CDEP()

//Declaracao de Variaveis
Local cDesc1         := "Este programa tem como objetivo imprimir relatorio  "
Local cDesc2         := "para a consulta de descontos promocionais de acordo "
Local cDesc3         := "com os parametros informados pelo usuario.          "
Local cPict          := ""
Local titulo         := "Consulta Descontos Promocionais"
Local nLin           := 80
                       //        10        20        30        40        50        60        70        80        90        100       110
                       //0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Local Cabec1         := "Vendedor                            Cliente                                    Quantidade          Valor   Num.NF Data"
Local Cabec2         := ""
Local imprime        := .T.
Local aOrd           := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 132
Private tamanho      := "M"
Private nomeprog     := "MLCDEP"
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "MLCDEP"
Private cString      := "SZ3"
Private _aArqTrb     := {}

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

dbSelectArea("SZ3")
dbSetOrder(1)

// Monta a interface padrao com o usuario
wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//Processamento. RPTSTATUS monta janela com a regua de processamento
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  27/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem
Local cArqTrb
Local cAlias     := "_TRB"
Local _sQuery    := ""
Local cAliasTmp  := ""
Local cAliasTmp2 := ""
Local _nTotFvl   := 0.00
Local _nTotFli   := 0.00
Local _nTotDli   := 0.00
Local _nTotDvl   := 0.00
Local _aAreaQry  := {}
Local _aAreaQry2 := {}
Local aCampos    := {}


//CRIA ARQUIVO TEMPORARIO
u_ArqTrb ("Cria", "_TRB", {{"COD_VEN", "C", 06, 0}, ; // CODIGO DO VENDEDOR
                           {"NUM_NOT", "C", 09, 0}, ; // NUMERO DA NOTA
                           {"COD_CLI", "C", 06, 0}, ; // CODIGO DO CLIENTE
                           {"LOJ_CLI", "C", 02, 0}, ; // LOJA DO CLIENTE
                           {"TOT_FLI", "N", 12, 2}, ; // TOTAL FATURADO - LITROS
                           {"TOT_FVL", "N", 12, 2}, ; // TOTAL FATURADO - VALOR
                           {"TOT_DLI", "N", 12, 2}, ; // TOTAL DEVOLVIDO - LITROS
                           {"TOT_DVL", "N", 12, 2}, ; // TOTAL DEVOLVIDO - VALOR
                           {"DT_NOTA", "D", 08, 0}, ; // DATA DA NOTA (EMISSAO, DEVOLUCAO)
                           {"TP_REG" , "C", 01, 0}}, ; //TIPO DE REGISTRO (1=ENTRADA,2=SAIDA)
                           {"COD_VEN+NUM_NOT+COD_CLI+LOJ_CLI"}, ;
                           _aArqTrb)

//GRAVA NO ARQUIVO TEMPORARIO AS INFORMACOES DO QUE FOI FATURADO
_aAreaQry := GetArea()
cAliasTmp := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT A1.A1_VEND, "
_sQuery += "        A1.A1_COD, "
_sQuery += "        A1.A1_LOJA, "
_sQuery += "        A1.A1_GRPVEN, "
_sQuery += "        D2.D2_GRUPO, "
_sQuery += "        SUM(D2.D2_QUANT) AS LITROS, "
_sQuery += "        SUM(D2.D2_TOTAL) AS VALOR, "
_sQuery += "        D2.D2_DOC, "
_sQuery += "        D2.D2_EMISSAO "
_sQuery += "   FROM "+RetSqlName("SD2") + " D2, "
_sQuery += "        "+RetSqlName("SB1") + " B1, "
_sQuery += "        "+RetSqlName("SA1") + " A1, "
_sQuery += "        "+RetSqlName("SF4") + " F4 "
_sQuery += "  WHERE D2.D_E_L_E_T_  = ''"
_sQuery += "    AND B1.D_E_L_E_T_  = ''"
_sQuery += "    AND A1.D_E_L_E_T_  = ''"
_sQuery += "    AND F4.D_E_L_E_T_  = ''"
_sQuery += "    AND D2.D2_FILIAL   = '"+XFILIAL("SD2")+"'"
_sQuery += "    AND B1.B1_FILIAL   = '"+XFILIAL("SB1")+"'"
_sQuery += "    AND A1.A1_FILIAL   = '"+XFILIAL("SA1")+"'"
_sQuery += "    AND F4.F4_FILIAL   = '"+XFILIAL("SF4")+"'"
_sQuery += "    AND D2.D2_COD      = B1.B1_COD "
_sQuery += "    AND D2.D2_CLIENTE  = A1.A1_COD "
_sQuery += "    AND D2.D2_LOJA     = A1.A1_LOJA "
_sQuery += "    AND D2.D2_TES      = F4.F4_CODIGO "
_sQuery += "    AND F4.F4_CALCLIT  = 'S' "
_sQuery += "    AND D2.D2_EMISSAO  BETWEEN '"+DTOS(SZ3->Z3_INICIO)+"' AND '"+DTOS(SZ3->Z3_FIM)+"' "
//FILTRA O CLIENTE
If !EMPTY(SZ3->Z3_CLIENTE) .AND. !EMPTY(SZ3->Z3_LOJA)
   _sQuery += "    AND D2.D2_CLIENTE = '"+SZ3->Z3_CLIENTE+"' "
   _sQuery += "    AND D2.D2_LOJA    = '"+SZ3->Z3_LOJA+"' "
EndIf
//FILTRA O PRODUTO
If EMPTY(SZ3->Z3_GRUPO) .And. EMPTY(SZ3->Z3_SUBGPO) .And. EMPTY(SZ3->Z3_PRODUTO)
   _sQuery += "    AND B1.B1_GRUPO    BETWEEN '00001' AND '000007' "
ElseIf !EMPTY(SZ3->Z3_GRUPO) .And. EMPTY(SZ3->Z3_SUBGPO) .And. EMPTY(SZ3->Z3_PRODUTO)
   _sQuery += "    AND B1.B1_GRUPO  = '"+SZ3->Z3_GRUPO+"' "
ElseIf EMPTY(SZ3->Z3_GRUPO) .And. !EMPTY(SZ3->Z3_SUBGPO) .And. EMPTY(SZ3->Z3_PRODUTO)
   _sQuery += "    AND B1.B1_SUBGPO = '"+SZ3->Z3_SUBGPO+"' "
ElseIf EMPTY(SZ3->Z3_GRUPO) .And. EMPTY(SZ3->Z3_SUBGPO) .And. !EMPTY(SZ3->Z3_PRODUTO)
   _sQuery += "    AND B1.B1_COD    = '"+SZ3->Z3_PRODUTO+"' "
Else
   _sQuery += "    AND B1.B1_GRUPO  = '"+SZ3->Z3_GRUPO+"' "
   _sQuery += "    AND B1.B1_SUBGPO = '"+SZ3->Z3_SUBGPO+"' "
   _sQuery += "    AND B1.B1_COD    = '"+SZ3->Z3_PRODUTO+"' "
EndIf 

//20140626 - Para desconsiderar itens que tenham sido devolvidos.
_sQuery += " AND NOT EXISTS ( Select D1_DOC from "+RetSqlName("SD1") + " SD1  "
_sQuery += " 				where SD1.D1_FILIAL = D2.D2_FILIAL " 
_sQuery += " 				and SD1.D1_NFORI = D2.D2_DOC "
_sQuery += " 				and SD1.D1_ITEMORI = D2.D2_ITEM "
_sQuery += " 				and SD1.D1_SERIORI = D2.D2_SERIE "
_sQuery += " 				and SD1.D1_COD = D2.D2_COD "
_sQuery += " 				and SD1.D1_FORNECE = D2.D2_CLIENTE "
_sQuery += " 				and SD1.D1_LOJA = D2.D2_LOJA "
_sQuery += " 				and SD1.D1_TIPO = 'D') "
_sQuery += " GROUP BY A1.A1_VEND, "
_sQuery += "       D2.D2_GRUPO, "
_sQuery += "       A1.A1_COD, "
_sQuery += "       A1.A1_LOJA, "
_sQuery += "       A1.A1_GRPVEN, "
_sQuery += "       D2.D2_DOC, "
_sQuery += "       D2.D2_EMISSAO "
_sQuery += " ORDER BY A1.A1_VEND, "
_sQuery += "       A1.A1_COD, "
_sQuery += "       D2.D2_GRUPO "
_sQuery := ChangeQuery(_sQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.f.,.f.)
TcSetField(cAliasTmp, "D2_EMISSAO", "D")
Do While !(cAliasTmp)->(EOF())
   
   //Verifica o cancelamento pelo usuario
   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif
   
   //CASO O GRUPO DE CLIENTES ESTEJA PREENCHIDO
   //VERIFICA SE O CLIENTE PERTENCE AO GRUPO
   If !EMPTY(SZ3->Z3_GRPCLI) .And. (cAliasTmp)->A1_GRPVEN != SZ3->Z3_GRPCLI
      (cAliasTmp)->(DbSkip())
      Loop
   EndIf
   
   //Verificar se essa nota não foi devolvida.
   
   
   
   DbSelectArea("_TRB")
   DbSetOrder(1)
   If DbSeek((cAliasTmp)->A1_VEND+(cAliasTmp)->D2_DOC+(cAliasTmp)->A1_COD+(cAliasTmp)->A1_LOJA)
      RecLock("_TRB",.F.)
      _TRB->TOT_FLI += (cAliasTmp)->LITROS //ATUALIZA OS LITROS
      _TRB->TOT_FVL += (cAliasTmp)->VALOR  //ATUALIZA OS VALORES
   Else
      RecLock("_TRB",.T.)
      _TRB->COD_VEN := (cAliasTmp)->A1_VEND
      _TRB->NUM_NOT := (cAliasTmp)->D2_DOC
      _TRB->COD_CLI := (cAliasTmp)->A1_COD
      _TRB->LOJ_CLI := (cAliasTmp)->A1_LOJA
      _TRB->TOT_FLI := (cAliasTmp)->LITROS
      _TRB->TOT_FVL := (cAliasTmp)->VALOR
      _TRB->DT_NOTA := (cAliasTmp)->D2_EMISSAO
      _TRB->TP_REG  := "2"
   EndIf
   MsUnlock("_TRB")

   (cAliasTmp)->(dbSkip())
EndDo
(cAliasTmp)->(DbCloseArea())
RestArea(_aAreaQry)

//GRAVA NO ARQUIVO DE TRABALHO AS DEVOLUCOES
_aAreaQry2 := GetArea()
cAliasTmp2 := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT D1.D1_FORNECE, "
_sQuery += "        D1.D1_LOJA, "
_sQuery += "        A3.A3_COD, "
_sQuery += "        A1.A1_GRPVEN, "
_sQuery += "        D1.D1_GRUPO AS GRUPO, "
_sQuery += "        SUM(D1.D1_QUANT) AS DEVOL, "
_sQuery += "        SUM(D1.D1_TOTAL) AS VALOR, "
_sQuery += "        D1.D1_DOC, "
_sQuery += "        D1.D1_DTDIGIT "
_sQuery += " FROM "+RetSqlName("SD1")+" D1, "
_sQuery += "      "+RetSqlName("SA1")+" A1, "
_sQuery += "      "+RetSqlName("SB1")+" B1, "
_sQuery += "      "+RetSqlName("SA3")+" A3  "
_sQuery += "  WHERE A3.A3_FILIAL  = '"+xFilial("SA3")+"' "
_sQuery += "    AND D1.D1_FILIAL  = '"+xFilial("SD1")+"' "
_sQuery += "    AND A1.A1_FILIAL  = '"+xFilial("SA1")+"' "  
_sQuery += "    AND B1.B1_FILIAL  = '"+xFilial("SB1")+"' "
_sQuery += "    AND D1.D_E_L_E_T_ = '' "
_sQuery += "    AND A1.D_E_L_E_T_ = '' "
_sQuery += "    AND B1.D_E_L_E_T_ = '' "
_sQuery += "    AND A3.D_E_L_E_T_ = '' "
_sQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
_sQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
_sQuery += "    AND D1.D1_TIPO    = 'D' "
_sQuery += "    AND D1.D1_CF      = '1411' "
_sQuery += "    AND D1.D1_COD     = B1.B1_COD "
_sQuery += "    AND D1.D1_LOCAL   = '01' "
_sQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+DTOS(SZ3->Z3_INICIO)+"' AND '"+DTOS(SZ3->Z3_FIM)+"' "
//FILTRA O CLIENTE
If !EMPTY(SZ3->Z3_CLIENTE) .And. !EMPTY(SZ3->Z3_LOJA)
   _sQuery += "    AND D1.D1_FORNECE = '"+SZ3->Z3_CLIENTE+"' "
   _sQuery += "    AND D1.D1_LOJA    = '"+SZ3->Z3_LOJA+"' "
EndIf
_sQuery += "    AND B1.B1_ENVDMIS = 'S' "
//FILTRA O PRODUTO
If EMPTY(SZ3->Z3_GRUPO) .And. EMPTY(SZ3->Z3_SUBGPO) .And. EMPTY(SZ3->Z3_PRODUTO)
   _sQuery += "    AND B1.B1_GRUPO    BETWEEN '00001' AND '000007' "
ElseIf !EMPTY(SZ3->Z3_GRUPO) .And. EMPTY(SZ3->Z3_SUBGPO) .And. EMPTY(SZ3->Z3_PRODUTO)
   _sQuery += "    AND B1.B1_GRUPO  = '"+SZ3->Z3_GRUPO+"' "
ElseIf EMPTY(SZ3->Z3_GRUPO) .And. !EMPTY(SZ3->Z3_SUBGPO) .And. EMPTY(SZ3->Z3_PRODUTO)
   _sQuery += "    AND B1.B1_SUBGPO = '"+SZ3->Z3_SUBGPO+"' "
ElseIf EMPTY(SZ3->Z3_GRUPO) .And. EMPTY(SZ3->Z3_SUBGPO) .And. !EMPTY(SZ3->Z3_PRODUTO)
   _sQuery += "    AND B1.B1_COD    = '"+SZ3->Z3_PRODUTO+"' "
Else
   _sQuery += "    AND B1.B1_GRUPO  = '"+SZ3->Z3_GRUPO+"' "
   _sQuery += "    AND B1.B1_SUBGPO = '"+SZ3->Z3_SUBGPO+"' "
   _sQuery += "    AND B1.B1_COD    = '"+SZ3->Z3_PRODUTO+"' "
EndIf
_sQuery += "  GROUP BY A3.A3_COD,  "
_sQuery += "        D1.D1_FORNECE, "
_sQuery += "        D1.D1_LOJA, "
_sQuery += "        D1.D1_GRUPO, "
_sQuery += "        A1.A1_GRPVEN, "
_sQuery += "        D1.D1_DOC, "
_sQuery += "        D1.D1_DTDIGIT "
_sQuery += "  ORDER BY A3.A3_COD,  "
_sQuery += "        D1.D1_GRUPO "
_sQuery := ChangeQuery(_sQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp2,.f.,.f.)
TcSetField(cAliasTmp2, "D1_DTDIGIT", "D")
Do While !(cAliasTmp2)->(EOF())
   
   //Verifica o cancelamento pelo usuario
   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif
   
   //CASO O GRUPO DE CLIENTES ESTEJA PREENCHIDO
   //VERIFICA SE O CLIENTE PERTENCE AO GRUPO
   If !EMPTY(SZ3->Z3_GRPCLI) .And. (cAliasTmp2)->A1_GRPVEN != SZ3->Z3_GRPCLI
      (cAliasTmp2)->(DbSkip())
      Loop
   EndIf
   
   DbSelectArea("_trb")
   DbSetOrder(1)
   If DbSeek((cAliasTmp2)->A3_COD+(cAliasTmp2)->D1_DOC+(cAliasTmp2)->D1_FORNECE+(cAliasTmp2)->D1_LOJA)
      RecLock("_trb",.F.)
      _TRB->TOT_DLI += (cAliasTmp2)->DEVOL //ATUALIZA OS LITROS
      _TRB->TOT_DVL += (cAliasTmp2)->VALOR  //ATUALIZA OS VALORES
   Else
      RecLock("_trb",.T.)
      _TRB->COD_VEN := (cAliasTmp2)->A3_COD
      _TRB->NUM_NOT := (cAliasTmp2)->D1_DOC
      _TRB->COD_CLI := (cAliasTmp2)->D1_FORNECE
      _TRB->LOJ_CLI := (cAliasTmp2)->D1_LOJA
      _TRB->TOT_DLI := (cAliasTmp2)->DEVOL
      _TRB->TOT_DVL := (cAliasTmp2)->VALOR
      _TRB->DT_NOTA := (cAliasTmp2)->D1_DTDIGIT
      _TRB->TP_REG  := "1"
   EndIf
   MsUnlock("_trb")
   
   (cAliasTmp2)->(dbSkip())
EndDo
(cAliasTmp2)->(DbCloseArea())
RestArea(_aAreaQry2)

//u_showtrb("_trb")

//Impressao do cabecalho do relatorio
If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8
Endif

//IMPRIME AS INFORMACOES DO REGISTRO SELECIONADO
@nLin,000 PSAY "Promoção: "+ALLTRIM(SZ3->Z3_CODIGO)+" - "+ALLTRIM(SZ3->Z3_DESCR)
nLin := nLin + 1
@nLin,000 PSAY "Grupo de Clientes: "+ALLTRIM(SZ3->Z3_GRPCLI)+IIF(!EMPTY(SZ3->Z3_GRPCLI),"-"+ALLTRIM(fBuscaCpo("ACY",1,xFilial("ACY")+SZ3->Z3_GRPCLI,"ACY_DESCRI")),SPACE(01))
nLin := nLin + 1
@nLin,000 PSAY "Cliente: "+ALLTRIM(SZ3->Z3_CLIENTE)+IIF(!EMPTY(SZ3->Z3_CLIENTE),"-"+ALLTRIM(fBuscaCpo("SA1",1,xFilial("SA1")+SZ3->Z3_CLIENTE+SZ3->Z3_LOJA,"A1_NOME")),SPACE(01))
nLin := nLin + 1
@nLin,000 PSAY "Data de Inicio: "+DTOC(SZ3->Z3_INICIO)
@nLin,040 PSAY "Data de Fim: "+DTOC(SZ3->Z3_FIM)
nLin := nLin + 1
@nLin,000 PSAY "Grupo de Produtos: "+ALLTRIM(SZ3->Z3_GRUPO)+IIF(!EMPTY(SZ3->Z3_GRUPO),"-"+ALLTRIM(fBuscaCpo("SBM",1,xFilial("SBM")+SZ3->Z3_GRUPO,"BM_DESC")),SPACE(01))
nLin := nLin + 1
@nLin,000 PSAY "SubGrupo de Produtos: "+ALLTRIM(SZ3->Z3_SUBGPO)+IIF(!EMPTY(SZ3->Z3_SUBGPO),"-"+ALLTRIM(TABELA("Z6",SZ3->Z3_SUBGPO)),SPACE(01))
nLin := nLin + 1
@nLin,000 PSAY "Produto: "+ALLTRIM(SZ3->Z3_PRODUTO)+IIF(!EMPTY(SZ3->Z3_PRODUTO),"-"+ALLTRIM(fBuscaCpo("SB1",1,xFilial("SB1")+SZ3->Z3_PRODUTO, "B1_DESC")),SPACE(01))
nLin := nLin + 2

//IMPRESSAO DOS VALORES FATURADOS
@nLin,000 PSAY " Faturado "
nLin := nLin + 1
@nLin,000 Psay __PrtThinLine()
nLin := nLin + 1

DbSelectArea("_TRB")
DbGoTop()
Do While !Eof()
   
   //Verifica o cancelamento pelo usuario
   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //Impressao do cabecalho do relatorio
   If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif
   
   If _TRB->TP_REG == "2"
	   @nLin,000 PSAY ALLTRIM(_TRB->COD_VEN)+" - "+SUBSTR(ALLTRIM(fBuscaCpo("SA3", 1, xFilial("SA3")+_TRB->COD_VEN,"A3_NOME")),0,30)
	   @nLin,036 PSAY _TRB->COD_CLI + " - " +SUBSTR(ALLTRIM(fBuscaCpo("SA1", 1, xFilial("SA1")+_TRB->COD_CLI+_TRB->LOJ_CLI,"A1_NOME")),0,30)
	   @nLin,077 PSAY _TRB->TOT_FLI Picture "@E 99,999,999.99"
	   @nLin,092 PSAY _TRB->TOT_FVL Picture "@E 99,999,999.99"
	   @nLin,107 PSAY _TRB->NUM_NOT 
	   @nLin,118 PSAY DTOC(_TRB->DT_NOTA)
	   
	   _nTotFli += _TRB->TOT_FLI
	   _nTotFvl += _TRB->TOT_FVL
	   
	   nLin := nLin + 1 // Avanca a linha de impressao
	   
   EndIf
   
   DbSelectArea("_TRB")
   DbSkip()
EndDo

//Impressao do cabecalho do relatorio
If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8
Endif

nLin := nLin + 1

@nLin,000 PSAY "Total Faturado ------------------------------------> "
@nLin,077 PSAY _nTotFli Picture "@E 99,999,999.99"
@nLin,092 PSAY _nTotFvl Picture "@E 99,999,999.99"

nLin := nLin + 2

//Impressao do cabecalho do relatorio
If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8
Endif

//IMPRESSAO DOS VALORES DEVOLVIDOS
@nLin,000 PSAY " Devolvido "
nLin := nLin + 1
@nLin,000 Psay __PrtThinLine()
nLin := nLin + 1

DbSelectArea("_TRB")
DbGoTop()
Do While !Eof()
   
   //Verifica o cancelamento pelo usuario
   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //Impressao do cabecalho do relatorio
   If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif
   
   If _TRB->TP_REG == "1"
	   
	   @nLin,000 PSAY ALLTRIM(_TRB->COD_VEN)+" - "+SUBSTR(ALLTRIM(fBuscaCpo("SA3", 1, xFilial("SA3")+_TRB->COD_VEN,"A3_NOME")),0,30)
	   @nLin,036 PSAY _TRB->COD_CLI+" - "+SUBSTR(ALLTRIM(fBuscaCpo("SA1", 1, xFilial("SA1")+_TRB->COD_CLI+_TRB->LOJ_CLI,"A1_NOME")),0,30)
	   @nLin,077 PSAY _TRB->TOT_DLI Picture "@E 99,999,999.99"
	   @nLin,092 PSAY _TRB->TOT_DVL Picture "@E 99,999,999.99"
	   @nLin,107 PSAY _TRB->NUM_NOT 
	   @nLin,118 PSAY DTOC(_TRB->DT_NOTA)
	   
	   _nTotDli += _TRB->TOT_DLI
	   _nTotDvl += _TRB->TOT_DVL
	   
	   nLin := nLin + 1 // Avanca a linha de impressao
	   
   EndIf
   
   DbSelectArea("_TRB")
   DbSkip()
EndDo

//Impressao do cabecalho do relatorio
If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8
Endif

nLin := nLin + 1

@nLin,000 PSAY "Total Devolvido -----------------------------------> "
@nLin,077 PSAY _nTotDli Picture "@E 99,999,999.99"
@nLin,092 PSAY _nTotDvl Picture "@E 99,999,999.99"

//Finaliza a execucao do relatorio
SET DEVICE TO SCREEN

//Se impressao em disco, chama o gerenciador de impressao
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return