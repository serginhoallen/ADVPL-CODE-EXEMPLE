#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RELPROP1 º Autor ³Cesar Chena            º Data ³ 01/03/10 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlerado   ³ George Rodrigues                         º Data ³ 27/04/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ RELACAO DE PROPOSTAS COMERCIAIS                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteração ³ Relatório não estava finalizado, não estava atendendo a    º±±
±±º          ³ necessidade do usuário.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PROTHEUS10 - RESINAR                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function RELPROP1()

Local   cDesc1      := "Este programa tem como objetivo imprimir o relatorio "
Local   cDesc2      := "de Relacao de Propostas Comerciais Resinar"
Local   cDesc3      := ""
Local   cPict       := ""
Local   aOrd        := {}
Local   aSaldo      := {}
Local   titulo      := ""
Local   nLin        := 80
Local   Cabec1      := ""
Local   Cabec2      := ""
Local   lImprime    := .T.
Private CbTxt       := ""
Private cPerg       := "RELPROP1"
Private lEnd        := .F.
Private lAbortPrint := .F.
Private tamanho     := "G"
Private nomeprog    := "RELPROP1"
Private nTipo       := 18
Private aReturn     := {"Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cbtxt       := Space(10)
Private cbcont      := 00
Private nCONTFL     := 01
Private m_pag       := 01
Private wnrel       := "RELPROP1"
Private cString     := "SCJ"
Private nQuant      := 0
Private nTot        := 0
Private nTot1       := 0
Private cQuery      := ""
Private cOrdem      := ""
Private nEntrada    := 0
Private nSaida      := 0
Private nSaldoAnt   := 0
Private cCarga		:= ""
Private nTot 		:= 0
Private cTipDev		:= ""
Private cMot		:= ""
PRIVATE nTamObs     := 0
PRIVATE nlinObs     := 0

IF SM0->M0_CODIGO <> "01"

//
Pergunte(cPerg,.T.)
//
If MV_PAR01 = 1 .OR. MV_PAR01 = 3
	Private limite      := 220
ELSE
	Private limite      := 80
ENDIF

//
// Parametros do relatório
//
// MV_PAR01 = TIPO DE RELATORIO ( ANALITICO / SINTETICO / SINTETICO FOL_U )
// MV_PAR02 = STATUS DE PROPOSTAS
// MV_PAR03 = EMISSAO DE
// MV_PAR04 = EMISSAO ATE
// MV_PAR05 = VENDEDOR DE
// MV_PAR06 = VENDEDOR ATE
// MV_PAR07 = CLIENTE DE
// MV_PAR08 = LOJA DE
// MV_PAR09 = CLIENTE ATE
// MV_PAR10 = LOJA ATE
// MV_PAR11 = PROSPECT DE
// MV_PAR12 = LOJA DE
// MV_PAR13 = PROSPECT ATE
// MV_PAR14 = LOJA ATE
// MV_PAR15 = LISTA REVISADAS (S/N)
// MV_PAR16 = LISTA DUPLICADAS (S/N)
// MV_PAR17 = Prev Fechamento de
// MV_PAR18 = Prev Fechamento até

// Define se o relatório será Analitico ou Sintético

If mv_par01 = 1  // ANALITICO
	//                                  1         2         3         4         5         6         7         8         9         0           1         2         3         4         5         6         7         8         9         0       1         2
	//                         1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	Cabec1      := oemtoansi("Num.Prop.  Emissao    Vendedor         Cli/Pro  Cod.Loj Cli/Pro  Nome Cli/Pro                              Cod.Produto      Descricao                        U.M.    Qtde.     Preço.Unit.  Total do Item   Status")
	//                         123456    99/99/99   123456789012345     X        123456-99     1234567890123456789012345678901234567890  123456789012345  123456789012345678901234567890   XX     99999,99   999.999,99    9.999.999,99   1234567890
	titulo      := "Relação de Propostas Comerciais - Analítico"
ElseIF MV_PAR01 = 2
	//                                  1         2         3         4         5         6         7         8         9         0           1         2         3         4         5         6         7         8         9         0       1         2
	//                         1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	Cabec1      := oemtoansi("Num.Prop.  Emissao    Vendedor         Cli/Pro  Cod.Loj Cli/Pro  Nome Cli/Pro                              Total da Proposta   Prev.Fechmto   Status     ")
	//                         123456    99/99/99   123456789012345     X        123456-99     1234567890123456789012345678901234567890       9.999.999,99     99/99/99     1234567890
	titulo      := "Relação de Propostas Comerciais - Sintético"
ELSE
	Cabec1      := oemtoansi("Num.Prop.  Emissao    Vendedor         Cli/Pro  Cod.Loj Cli/Pro  Nome Cli/Pro                              Total da Proposta   Prev.Fechmto   Status        Follow-Up")
	//                         123456    99/99/99   123456789012345     X        123456-99     1234567890123456789012345678901234567890       9.999.999,99     99/99/99     1234567890
	titulo      := "Relação de Propostas Comerciais - Sintético"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,cperg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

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

RptStatus({|lEnd| R10RunReport(Cabec1,Cabec2,Titulo,nLin,@lEnd) },Titulo)
ELSE
	Alert("Nao funciona na empresa Rust !!!")
ENDIF

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma R10RunReportºAutor  ³Microsiga           º Data ³  10/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R10RunReport(Cabec1,Cabec2,Titulo,nLin,lEnd)

Local nOrdem    := 0
Local dultent   := ctod("  /  /  ")
Local nqtdent   := 0
Local nnaoatend := 0
Local natend    := 0
Local ntotreg   := 0

If mv_par02 = " " .OR. mv_par02 = NIL
	mv_par02 := "Z"
Endif
//
// Filtra informações do relatório
//
cQuery := "SELECT CJ_FILIAL,CJ_NUM,CJ_EMISSAO,CJ_CLIENTE,CJ_LOJA,CJ_PROSPE,CJ_LOJPRO,CJ_VEND,CJ_ADVCOML,CJ_PREVFEC,CJ_ENVIADA, "
cQuery += " CJ_DUPLIC,CJ_MOTPERD,CJ_STATUS, "
cQuery += " ISNULL(CONVERT(VARCHAR(2047), CONVERT(VARBINARY(2047), CJ_FOLOWUP)),'') AS FOLOWUP, "
cQUERY += " CK_FILIAL,CK_NUM,CK_ITEM,CK_PRODUTO,CK_DESCRI,CK_UM,CK_QTDVEN,CK_PRCVEN,CK_VALOR "
cQuery += "FROM " + RetSQLname("SCJ") + " CJ, " + RetSQLname("SCK") + " CK "
cQuery += "WHERE CJ.D_E_L_E_T_ <> '*' AND CK.D_E_L_E_T_ <> '*' "
cQuery += " AND CJ.CJ_FILIAL = CK.CK_FILIAL AND CJ.CJ_NUM = CK.CK_NUM"

If mv_par02 <> "Z"
	cQuery += " AND CJ.CJ_STATUS = '"+MV_PAR02+"'"
Endif

cQuery += " AND CJ.CJ_EMISSAO BETWEEN '"+dtos(MV_PAR03)+"' AND '"+dtos(MV_PAR04)+"'"
cQuery += " AND CJ.CJ_VEND BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
cQuery += " AND CJ.CJ_CLIENTE BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR09+"'"
cQuery += " AND CJ.CJ_LOJA BETWEEN '"+MV_PAR08+"' AND '"+MV_PAR10+"'"

//cQuery += " AND CJ.CJ_PREVFEC BETWEEN '"+dtos(MV_PAR17)+"' AND '"+dtos(MV_PAR18)+"'"
//cQuery := cQuery + " AND CJ.CJ_PROSPE BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR13+"'"
//cQuery := cQuery + " AND CJ.CJ_LOJPRO BETWEEN '"+MV_PAR12+"' AND '"+MV_PAR14+"'"
cOrdem := " ORDER BY CK.CK_FILIAL, CK.CK_NUM, CK.CK_ITEM"

cQuery := cQuery + cOrdem

MEMOWRIT("RELPROP1.SQL",cQuery)
cQuery := ChangeQuery(cQuery)
TCQuery cQuery NEW ALIAS "TMP"

dbSelectArea("TMP")
dbGotop()

SetRegua(TMP->(RecCount()) )

dbGotop()
cnumprop :=	TMP->CJ_NUM

ntotvlprop  := 0
ntotvlGeral := 0
nStatus1    := 0
nStatus2    := 0
nStatus3    := 0
nStatus4    := 0
nStatus5    := 0
nStatus6    := 0
vlStatus1   := 0
vlStatus2   := 0
vlStatus3   := 0
vlStatus4   := 0
vlStatus5   := 0
vlStatus6   := 0

If mv_par01 = 1  // analitico
	While !Eof()
		If TMP->CJ_CLIENTE<>"000001"
			If (TMP->CJ_CLIENTE < MV_PAR07 .and. TMP->CJ_LOJA <= MV_PAR08) .or. (TMP->CJ_CLIENTE > MV_PAR09 .and. TMP->CJ_LOJA >= MV_PAR10)
				DbSkip()
				Loop
			Endif
/*	   
		Else
			If !empty(TMP->CJ_PROSPE)
				If (TMP->CJ_PROSPE < MV_PAR11 ) //--.and. TMP->CJ_LOJPRO <= MV_PAR12) //.or. (TMP->CJ_PROSPE > MV_PAR13 .and. TMP->CJ_LOJPRO >= MV_PAR14)
					DbSkip()
					Loop
				Endif
			Endif
*/
		Endif
	
   		If mv_par11 = 2 .and. TMP->CJ_STATUS="R"  // mv_par15 = 2 .and. -> GEORGE  24/03/15, nao lista revisadas
			DbSkip()
			Loop
		Endif
		If mv_par12 = 2 .and. (TMP->CJ_DUPLIC="S" .OR. TMP->CJ_STATUS="E")  // -> mv_par16 = 2 .and. GEORGE 24/03/15, nao lista duplicadas
			DbSkip()
			Loop
		Endif	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o cancelamento pelo usuario...                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lEnd
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao do cabecalho do relatorio. . .                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If nLin > 66
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
		Endif
		
		//            1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
		//   1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		// ("Num.Prop.  Emissao    Vendedor         Cli/Pro  Cod.Loj Cli/Pro  Nome Cli/Pro                              Cod.Produto      Descricao                       U.M.     Qtde.     Preço.Unit.  Total do Item   Status")
		//    123456    99/99/99   123456789012345     X        123456-99     1234567890123456789012345678901234567890  123456789012345  123456789012345678901234567890   XX     99999,99   999.999,99    9.999.999,99   1234567890
		
		@nLin,001	Psay	TMP->CJ_NUM
		@nLin,011	Psay 	STOD(TMP->CJ_EMISSAO)
		@nLin,022	Psay 	POSICIONE("SA3",1,XFILIAL("SA3")+TMP->CJ_VEND,"A3_NREDUZ")
		@nLin,042	Psay	IIF(TMP->CJ_CLIENTE="000001","P","C")
		@nLin,051	Psay 	IIF(TMP->CJ_CLIENTE="000001",TMP->CJ_PROSPE+"-"+TMP->CJ_LOJPRO,TMP->CJ_CLIENTE+"-"+TMP->CJ_LOJA)
		@nLin,065	Psay 	IIF(TMP->CJ_CLIENTE="000001",POSICIONE("SUS",1,XFILIAL("SUS")+TMP->CJ_PROSPE+TMP->CJ_LOJPRO,"US_NOME"),POSICIONE("SA1",1,XFILIAL("SA1")+TMP->CJ_CLIENTE+TMP->CJ_LOJA,"A1_NOME"))
		@nLin,107	Psay 	TMP->CK_PRODUTO
		@nLin,124	Psay 	TMP->CK_DESCRI
		@nLin,157	Psay 	TMP->CK_UM
		@nLin,163	Psay 	TMP->CK_QTDVEN Picture "@E 99999.999"
		@nLin,174	Psay 	TMP->CK_PRCVEN Picture "@E 99,999.99"
		@nLin,188	Psay 	TMP->CK_VALOR Picture "@E 9,999,999.99"
		nLin := nLin + 1 // Avanca a linha de impressao
		
		ntotvlprop  += TMP->CK_VALOR
		ntotvlGeral += TMP->CK_VALOR
		
		cStatusOld := TMP->CJ_STATUS
		dbSelectArea("TMP")
		dbSkip()
		
		If 	TMP->CJ_NUM <> cnumprop .or. eof()
			cStatus := ""
			Do Case
				Case cStatusOld="A"
					cStatus := "Em Aberto"
					nStatus1 += 1
					vlStatus1 += ntotvlprop
				Case cStatusOld="B"
					cStatus := "Efetivada"
					nStatus2 += 1
					vlStatus2 += ntotvlprop
				Case cStatusOld="C"
					cStatus := "Não Efetivada"
					nStatus3 += 1
					vlStatus3 += ntotvlprop
				Case cStatusOld="D"
					cStatus := "Não Enviada"
					nStatus4 += 1
					vlStatus4 += ntotvlprop
				Case cStatusOld="R"
					cStatus := "Revisada"
					nStatus5 += 1
					vlStatus5 += ntotvlprop
				Case cStatusOld="E"
					cStatus := "Em Duplicidade"
					nStatus6 += 1
					vlStatus6 += ntotvlprop
			EndCase
			
			ntotreg += 1
			
			If nLin+5 > 66
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 8
				@nLin,001		Psay 	replicate("-",limite)
				nLin := nLin + 1
				@nLin,160		Psay 	"Total da Proposta:"
				@nLin,188		Psay 	ntotvlprop Picture "@E 9,999,999.99"
				@nLin,205		Psay 	oemtoansi(cStatus)
				nLin := nLin + 1
				@nLin,001		Psay 	replicate("-",limite)
				nLin := nLin + 1
				ntotvlprop := 0
				cnumprop :=	TMP->CJ_NUM
			Else
				@nLin,001		Psay 	replicate("-",limite)
				nLin := nLin + 1
				@nLin,160		Psay 	"Total da Proposta:"
				@nLin,188		Psay 	ntotvlprop Picture "@E 9,999,999.99"
				@nLin,205		Psay 	oemtoansi(cStatus)
				nLin := nLin + 1
				@nLin,001		Psay 	replicate("-",limite)
				nLin := nLin + 1
				ntotvlprop := 0
				cnumprop :=	TMP->CJ_NUM
			Endif
		Endif
	EndDo
Elseif mv_par01 >= 2  // sintetico
	While !Eof()
		If TMP->CJ_CLIENTE<>"000001"
			If (TMP->CJ_CLIENTE < MV_PAR07 .and. TMP->CJ_LOJA <= MV_PAR08) .or. (TMP->CJ_CLIENTE > MV_PAR09 .and. TMP->CJ_LOJA >= MV_PAR10)
				DbSkip()
				Loop
			Endif
			/*
			Else
			If !empty(TMP->CJ_PROSPE)
			If (TMP->CJ_PROSPE < MV_PAR11 .and. TMP->CJ_LOJPRO <= MV_PAR12) //.or. (TMP->CJ_PROSPE > MV_PAR13 .and. TMP->CJ_LOJPRO >= MV_PAR14)
			DbSkip()
			Loop
			Endif
			Endif
			*/
		Endif
		
		If mv_par11 = 2 .and. TMP->CJ_STATUS="R"  //  nao lista revisadas
			DbSkip()
			Loop
		Endif
		
		If mv_par12 = 2 .and. (TMP->CJ_DUPLIC="S" .OR. TMP->CJ_STATUS="E")  //   nao lista duplicadas
			DbSkip()
			Loop
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o cancelamento pelo usuario...                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lEnd
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao do cabecalho do relatorio. . .                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLin > 66
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
		Endif
		cnum     	:= TMP->CJ_NUM
		demissao 	:= TMP->CJ_EMISSAO
		cvend    	:= TMP->CJ_VEND
		ccliente 	:= TMP->CJ_CLIENTE
		cloja    	:= TMP->CJ_LOJA
		cprospe  	:= TMP->CJ_PROSPE
		clojpro  	:= TMP->CJ_LOJPRO
		nvalor   	:= TMP->CK_VALOR
		dprevfec 	:= TMP->CJ_PREVFEC
		cnumprop    := TMP->CJ_NUM
		ntotvlprop  += TMP->CK_VALOR
		ntotvlGeral += TMP->CK_VALOR
		cStatusOld  := TMP->CJ_STATUS
		cFolowup    := TMP->FOLOWUP    				// GEORGE 11/04/2012
		nTamObs		:= len(alltrim(cFolowup))
		
		dbSelectArea("TMP")
		dbSkip()
		
		If 	TMP->CJ_NUM <> cnumprop .or. eof()
			cStatus := ""
			Do Case
				Case cStatusOld="A"
					cStatus := "Em Aberto"
					nStatus1 += 1
					vlStatus1 += ntotvlprop
				Case cStatusOld="B"
					cStatus := "Efetivada"
					nStatus2 += 1
					vlStatus2 += ntotvlprop
				Case cStatusOld="C"
					cStatus := "Não Efetivada"
					nStatus3 += 1
					vlStatus3 += ntotvlprop
				Case cStatusOld="D"
					cStatus := "Não Enviada"
					nStatus4 += 1
					vlStatus4 += ntotvlprop
				Case cStatusOld="R"
					cStatus := "Revisada"
					nStatus5 += 1
					vlStatus5 += ntotvlprop
				Case cStatusOld="E"
					cStatus := "Em Duplicidade"
					nStatus6 += 1
					vlStatus6 += ntotvlprop
			EndCase
			//                                                                                                      1                                                                                                   2
			//            1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
			//   1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
			// ("Num.Prop.  Emissao    Vendedor         Cli/Pro  Cod.Loj Cli/Pro  Nome Cli/Pro                              Cod.Produto      Descricao                       U.M.     Qtde.     Preço.Unit.  Total do Item   Status")
			//    123456    99/99/99   123456789012345     X        123456-99     1234567890123456789012345678901234567890  123456789012345  123456789012345678901234567890   XX     99999,99   999.999,99    9.999.999,99   1234567890
			
			@nLin,001	Psay	cnum
			@nLin,011	Psay 	STOD(demissao)
			@nLin,022	Psay 	POSICIONE("SA3",1,XFILIAL("SA3")+cvend,"A3_NREDUZ")
			@nLin,042	Psay	IIF(ccliente="000001","P","C")
			@nLin,051	Psay 	IIF(ccliente="000001",cprospe+"-"+clojpro,ccliente+"-"+cloja)
			@nLin,065	Psay 	IIF(ccliente="000001",POSICIONE("SUS",1,XFILIAL("SUS")+cprospe+clojpro,"US_NOME"),POSICIONE("SA1",1,XFILIAL("SA1")+ccliente+cloja,"A1_NOME"))
			@nLin,111	Psay 	ntotvlprop Picture "@E 99,999,999.99"
			@nLin,129	Psay 	STOD(dprevfec)
			@nLin,142	Psay 	oemtoansi(cStatus)
			//
			If mv_par01 = 3     // FOLLOW-UP
				//
				//********************* GEORGE - 16/04/2012 ****************************
				//                    IMPRESSAO DO CAMPO MEMO
				_cObserv  := cFolowup
				IF LEN(ALLTRIM(_cObserv)) = 0
					@ nlin,0157  PSAY  oemtoansi(ALLTRIM(_cObserv))
				ELSE
					For _ni := 1 to MlCount(ALLTRIM(_cObserv),58)
						_cLine := Memoline(ALLTRIM(_cObserv),58,_ni,,.T.)
						@ nlin,0157  PSAY  oemtoansi(_cLine)
						nlin++
						
						If nlin > 66
							nlin := 8
							Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
						EndIf
					Next _ni
				ENDIF
			ENDIF
			nLin ++ // Avanca a linha de impressao
			ntotvlprop 	:= 0
			ntotreg     += 1
		Endif
	EndDo
Endif

// Imprime totais
If nLin+10 > 66
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 8
Endif

@nLin,001		Psay 	replicate("-",limite)
nLin := nLin + 1 // Avanca a linha de impressao
@nLin,070		 	Psay 	oemtoansi("Valor Total das Propostas Listadas: ")
@nLin,Pcol()+2		Psay 	ntotvlGeral Picture "@E 99,999,999,999.99"
nLin := nLin + 1 // Avanca a linha de impressao
@nLin,070		 	Psay 	oemtoansi("Propostas Em Aberto...............: ")
@nLin,Pcol()+2		Psay 	vlStatus1 Picture "@E 99,999,999,999.99"
@nLin,Pcol()+6		Psay 	((vlStatus1/ntotvlGeral)*100) Picture "@E 999.99"
@nLin,Pcol()		Psay 	"%"
@nLin,Pcol()+2		Psay 	nStatus1 Picture "@E 9,999,999"
nLin := nLin + 1 // Avanca a linha de impressao
@nLin,070		 	Psay 	oemtoansi("Propostas Efetivadas..............: ")
@nLin,Pcol()+2		Psay 	vlStatus2 Picture "@E 99,999,999,999.99"
@nLin,Pcol()+6		Psay 	((vlStatus2/ntotvlGeral)*100) Picture "@E 999.99"
@nLin,Pcol()		Psay 	"%"
@nLin,Pcol()+2		Psay 	nStatus2 Picture "@E 9,999,999"
nLin := nLin + 1 // Avanca a linha de impressao
@nLin,070		 	Psay 	oemtoansi("Propostas Não Efetivadas..........: ")
@nLin,Pcol()+2		Psay 	vlStatus3 Picture "@E 99,999,999,999.99"
@nLin,Pcol()+6		Psay 	((vlStatus3/ntotvlGeral)*100) Picture "@E 999.99"
@nLin,Pcol()		Psay 	"%"
@nLin,Pcol()+2		Psay 	nStatus3 Picture "@E 9,999,999"
nLin := nLin + 1 // Avanca a linha de impressao
@nLin,070		 	Psay 	oemtoansi("Propostas Não Enviadas............: ")
@nLin,Pcol()+2		Psay 	vlStatus4 Picture "@E 99,999,999,999.99"
@nLin,Pcol()+6		Psay 	((vlStatus4/ntotvlGeral)*100) Picture "@E 999.99"
@nLin,Pcol()		Psay 	"%"
@nLin,Pcol()+2		Psay 	nStatus4 Picture "@E 9,999,999"
nLin := nLin + 1 // Avanca a linha de impressao
@nLin,070		 	Psay 	oemtoansi("Propostas Revisadas...............: ")
@nLin,Pcol()+2		Psay 	vlStatus5 Picture "@E 99,999,999,999.99"
@nLin,Pcol()+6		Psay 	((vlStatus5/ntotvlGeral)*100) Picture "@E 999.99"
@nLin,Pcol()		Psay 	"%"
@nLin,Pcol()+2		Psay 	nStatus5 Picture "@E 9,999,999"
nLin := nLin + 1 // Avanca a linha de impressao
@nLin,070		 	Psay 	oemtoansi("Propostas Em Duplicidade..........: ")
@nLin,Pcol()+2		Psay 	vlStatus6 Picture "@E 99,999,999,999.99"
@nLin,Pcol()+6		Psay 	((vlStatus6/ntotvlGeral)*100) Picture "@E 999.99"
@nLin,Pcol()		Psay 	"%"
@nLin,Pcol()+2		Psay 	nStatus6 Picture "@E 9,999,999"
nLin := nLin + 1 // Avanca a linha de impressao
@nLin,070		 	Psay 	oemtoansi("Total de Propostas Listadas.......: ")
@nLin,Pcol()+25		Psay 	((nstatus1/ntotreg)*100)+((nstatus2/ntotreg)*100)+((nstatus3/ntotreg)*100)+((nstatus4/ntotreg)*100)+((nstatus5/ntotreg)*100)+((nstatus6/ntotreg)*100) Picture "@E 999.99"
@nLin,Pcol()		Psay 	"%"
@nLin,Pcol()+2		Psay 	ntotreg Picture "@E 9,999,999"
nLin := nLin + 1 // Avanca a linha de impressao
@nLin,001		Psay 	replicate("-",limite)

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
dbclosearea( "TMP" )

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³R11CriaSx1º Autor ³ OSMIL SQUARCINE    º Data ³  31/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cria as perguntas no SX1(Dicionario de perguntas).         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RP9CRIASX1()

Local cAlias := Alias()
Local aRegs  := {}
Local  nI    := 0
Local  nJ    := 0

cPerg := PADR(cPerg,6)

dbSelectArea("SX1")
dbSetOrder(1)
// Correto 2011
// X1_GRUPO	   'X1_ORDEM,X1_PERGUNT					'X1_PERSPA					,X1_PERENG				'X1_VARIAVL	'X1_TIPO'X1_TAMANHO	'X1_DECIMAL	'X1_PRESEL	'X1_GSC	'X1_VALID	'X1_VAR01	'X1_DEF01	'X1_DEFSPA1	'X1_DEFENG1	'X1_CNT01	,X1_VAR02	,X1_DEF02	,X1_DEFSPA2	,X1_DEFENG2	,X1_CNT02,X1_VAR03	,X1_DEF03	,X1_DEFSPA3	,X1_DEFENG3 	,X1_CNT03,X1_VAR04,X1_DEF04,X1_DEFSPA4	,X1_DEFENG4	,X1_CNT04,X1_VAR05   ,X1_DEF05  ,X1_DEFSPA5,X1_DEFENG5,X1_CNT05,X1_F3,X1_PYME,X1_GRPSXG	,X1_HELP,X1_PICTURE	,X1_IDFIL
AADD(aRegs,{cPerg,"01"	,"Tipo de Relatorio   ?"	,"Tipo de Relatorio ?"		,"Tipo de Relatorio ?"	,"mv_ch1"	,"N"	,01			,0			,2			,"C"	,""			,"mv_par01"	,"Analitico","Analitico","Analitico",""			,""			,"Sintetico","Sintetico","Sintetico",""		 ,""		,"Sintetico FOL-UP","Sintetico","Sintetico"	,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,""   ,"S"	 ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"02"	,"Status de Propostas ?"	,"Status de Propostas ?" 	,"Status de Propostas ?","mv_ch2"	,"C"	,01			,0			,0			,"C"	,""			,"mv_par02" ,""			,""			,""   		,"Z"		,""			,""			,""			,""			,""		 ,""		,""		 	,""			,""				,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,"ZS" ,"S"	 ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"03"	,"Emissao de ?"		   		,"Emissao de ?"				,"Emissao de ?"			,"mv_ch3"	,"D"	,08			,0			,0			,"G"	,""			,"mv_par03"	,""			,""			,""   		,"20110101" ,""			,""			,""			,""			,""		 ,""		,""		 	,""			,""				,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,""	  ,""	 ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"04"	,"Emissao ate ?"			,"Emissao ate ?"			,"Emissao ate ?"		,"mv_ch4"	,"D"	,08			,0			,0			,"G"	,""			,"mv_par04"	,""			,""			,""   		,"20110427" ,""			,""			,""			,""			,""		 ,""		,""			,""			,""				,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,""	  ,""	 ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"05"	,"Vendedor de ?"			,"Vendedor de ?"			,"Vendedor de ?"		,"mv_ch5"	,"C"	,06			,0			,0			,"G"	,""			,"mv_par05"	,""			,""			,""   		,"027	  "	,""			,""			,""			,""			,""		 ,""		,""		 	,""			,""				,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,"SA3","	S"   ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"06"	,"Vendedor ate ?"			,"Vendedor ate ?"			,"Vendedor ate ?"		,"mv_ch6"	,"C"	,06			,0			,0			,"G"	,""			,"mv_par06"	,""			,""			,""   		,"027	  "	,""			,""			,""			,""			,""		 ,""		,""		 	,""			,""				,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,"SA3","	S"	 ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"07"	,"Cliente de ?"				,"Cliente de ?"				,"Cliente de ?"			,"mv_ch7"	,"C"	,06			,0			,0			,"G"	,""			,"mv_par07"	,""			,""			,""   		,"RU0042  "	,""			,""			,""			,""			,""		 ,""		,""		 	,""			,""		   		,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,"SA1","	S"	 ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"08"	,"Loja de ?"				,"Loja de ?"				,"Loja de ?	"			,"mv_ch8"	,"C"	,02			,0			,0			,"G"	,""			,"mv_par08"	,""			,""			,""   		,"01	  "	,""			,""			,""			,""			,""		 ,""		,""		 	,""			,""				,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,""	  ,""	 ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"09"	,"Cliente ate ?"			,"Cliente ate ?"			,"Cliente ate ?	"		,"mv_ch9"	,"C"	,06			,0			,0			,"G"	,""			,"mv_par09"	,""			,""			,""   		,"RU0042  "	,""			,""			,""			,""			,""		 ,""		,""		 	,""			,""				,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,"SA1","S"	 ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"10"	,"Loja ate ?"				,"Loja ate ?"				,"Loja ate ?	"		,"mv_cha"	,"C"	,02			,0			,0			,"G"	,""			,"mv_par10"	,""			,""			,""   		,"01	  " ,""			,""			,""			,""			,""		 ,""		,""		 	,""			,""				,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,""	  ,""	 ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"11"	,"Lista Revisadas ?"		,"Lista Revisadas ?"		,"Lista Revisadas ?	"	,"mv_chB"	,"N"	,01			,0			,2			,"C"	,""			,"mv_par11"	,"Sim"		,"Sim"		,"Sim"		,""			,""			,"Nao"		,"Nao"		,"Nao"		,""		 ,""		,""		 	,""			,""				,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,""	  ,""	 , ""		,""		,""			,""})
AADD(aRegs,{cPerg,"12"	,"Lista Duplicadas ?"		,"Lista Duplicadas ?"		,"Lista Duplicadas ?"	,"mv_chC"	,"N"	,01			,0			,2			,"C"	,""			,"mv_par12"	,"Sim"		,"Sim"		,"Sim"		,""			,""			,"Nao"		,"Nao"		,"Nao"		,""		 ,""		,""			,""			,""		   		,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,""	  ,""	 ,""		,""		,""			,""})
//AADD(aRegs,{cPerg,"11"	,"Prospect de ?"			,"Prospect de ?"			,"Prospect de ?	"		,"mv_chb"	,"C"	,06			,0			,0			,"G"	,""			,"mv_par11" ,""			,""			,""   		,""			,""			,""			,""			,""			,""		 ,""		,""		 	,""			,""				,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,"SUS","S"	 ,""		,""		,""			,""})
//AADD(aRegs,{cPerg,"12"	,"Loja de ?"				,"Loja de ?"				,"Loja de ?"			,"mv_chc"	,"C"	,02			,0			,0			,"G"	,""			,"mv_par12"	,""			,""			,""   		,""			,""			,""			,""			,""			,""		 ,""		,""		 	,""			,""				,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,""	  ,""	 ,""		,""		,""			,""})
//AADD(aRegs,{cPerg,"13"	,"Prospect ate ?"			,"Prospect ate ?"			,"Prospect ate ?   "	,"mv_chd"	,"C"	,06			,0			,0			,"G"	,""			,"mv_par13"	,""			,""			,""   		,""			,""			,""			,""			,""			,""		 ,""		,""		 	,""			,""				,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,"SUS","S"   ,""		,""		,""			,""})
//AADD(aRegs,{cPerg,"14"	,"Loja ate ?"				,"Loja ate ?"				,"Loja ate ?	"		,"mv_che"	,"C"	,02			,0			,0			,"G"	,""			,"mv_par14"	,""			,""			,""   		,""			,""			,""			,""			,""			,""		 ,""		,""		 	,""			,""		   		,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,""	  ,""	 ,""		,""		,""			,""})
//AADD(aRegs,{cPerg,"17"	,"Previsao Fechamento de ?"	,"."						,"."				 	,"mv_chh"	,"D"	,08			,0			,0			,"G"	,""			,"mv_par17"	,""			,""			,""   		,""			,""			,""			,""			,""			,""		 ,""		,""		 	,""			,""		   		,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,""	  ,""	 ,""		,""		,""			,""})
//AADD(aRegs,{cPerg,"18"	,"Previsao Fechamento ate ?","."						,"."				 	,"mv_chi"	,"D"	,08			,0			,0			,"G"	,""			,"mv_par18"	,""			,""			,""   		,""			,""			,""			,""			,""			,""		 ,""		,""		 	,""			,""				,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,""	  ,""	 ,""		,""		,""			,""})

For i:= 1 to Len(aRegs[i,2])
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:= 1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next j
		MsUnlock()
	Endif
Next i

dbSelectArea(cAlias)

Return Nil

