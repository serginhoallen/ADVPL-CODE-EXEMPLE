#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณ RFCPRO   บ Autor ณGeorge S Rodrigues     บ Data ณ 04/05/11 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบAlerado   ณ                                          บ Data ณ          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ RELATORIO DE FATURAMENTO x PRODUTO (ANALITICO/SINTETICO    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAltera็ใo ณ     														  บฑฑ
ฑฑบ          ณ 							                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PROTHEUS10 - RESINAR                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function RFCPRO()

Local   cDesc1      := "Este programa tem como objetivo imprimir o relatorio "
Local   cDesc2      := "de Faturamento Cliente por Produto"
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
Private cPerg       := "RFCPRO"
Private lEnd        := .F.
Private lAbortPrint := .F.
Private limite      := 80
Private tamanho     := "P"
Private nomeprog    := "RFCPRO"
Private nTipo       := 18
Private aReturn     := {"Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cbtxt       := Space(10)
Private cbcont      := 00
Private nCONTFL     := 01
Private m_pag       := 01
Private wnrel       := "RFCPRO"
Private cString     := "SD1"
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

Pergunte(cPerg,.T.)
//
// Parametros do relat๓rio
//
// MV_PAR01 = TIPO DE RELATORIO ( ANALITICO / SINTETICO )
// MV_PAR02 = CLIENTE DE
// MV_PAR03 = CLIENTE ATE
// MV_PAR04 = EMISSAO DE
// MV_PAR05 = EMISSAO ATE
// MV_PAR06 = PRODUTO DE
// MV_PAR07 = PRODUTO ATE

// Define se o relat๓rio serแ Analitico ou Sint้tico

If mv_par01 = 1  // ANALITICO
	//                        1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	Cabec1      := oemtoansi("Cliente  Razใo Social ")
	//                         999999  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
	Cabec2      := oemtoansi("Cod.Produto  Descri็ใo                                       Nota Fiscal Tipo Emissao  QTD  UN QTDS  UNS PR UNIT     TOTAL         ")
	//                        99.99.999XX  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  99999999     X   99/99/99 99999 XX 99999 XX R$ 9999,99  R$ 909,999,99  
	titulo      := "Faturamento Cliente x Produto - Analํtico"
Else
	//                        1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	Cabec1      := oemtoansi("Cliente  Razใo Social ")
	//                         999999  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
	Cabec2      := oemtoansi("Cod.Produto  Descri็ใo                                      QTD  UN   QTDS  UNS   PRECO UNITARIO  TOTAL          TOTAL C/IPI ")                                  
	//                        99.99.999XX  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx 99999 XX  99999 XX     R$ 1234567890   R$ 1234567890  R$ 1234567890
	titulo      := "Faturamento Cliente x Produto - Sint้tico"
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
wnrel := SetPrint(cString,NomeProg,cperg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)  
/*
ExpC1 := SetPrint(ExpC2  , ExpC3  , ExpC4, ExpC5 , ExpC6, ExpC7,...,ExpC8,ExpL1,ExpA1,ExpL2,ExpC9)
Parโmetros
ExpC2 = Alias do Arquivo Principal (Se existir)
ExpC3 = Nome padrใo do relat๓rio
ExpC4 = Nome do grupo de perguntas
ExpC5 .. ExpC8 = Descri็ใo do Relat๓rio
ExpL1 = Habilita o Dicionแrio de Dados

.T. => Habilita (s๓ utilizar em conjunto com a funcใo ImpCadast)
	.F. => Desabilita
ExpA1 = Array contendo as ordens de indexa็ใo do arquivo principal.
ExpL2 = Habilita a altera็ใo da compressใo do relat๓rio
	.T. => Habilita
	.F. => Desabilita
ExpC9 = Classifica็ใo do Relat๓rio por Tamanho ( "G", "M" ou "P" )
	P = 80 colunas
	M = 132 colunas
	G = 220 colunas 
*/	
If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|lEnd| R10RunReport(Cabec1,Cabec2,Titulo,nLin,@lEnd) },Titulo)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma R10RunReportบAutor  ณMicrosiga           บ Data ณ  04/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R10RunReport(Cabec1,Cabec2,Titulo,nLin,lEnd)

Local nOrdem    := 0
Local dultent   := ctod("  /  /  ")
Local nqtdent   := 0
Local nnaoatend := 0
Local natend    := 0
Local ntotreg   := 0
Local _cQry     := ""

//
// Filtra informa็๕es do relat๓rio
//  1 QUERY DEVOLUCAO - ENTRADA
// 

IF MV_PAR01 =  "2"

	_cQry := "DROP VIEW FATCLI"
	TCSQLExec(_cQry)

	_cQry := "CREATE VIEW FATCLI(COD_CLI,LJ,CLIENTE, PROD, QTD, UN,QTDS,UNS,DOC,EMISSAO,ESTADO,TIPO,NFORI,VLUNI,VLTOTSIPI,VLIPI,VLCIPI) AS "
    _cQry += "SELECT SD1.D1_FORNECE COD_CLIENTE, SD1.D1_LOJA LJ, SA.A1_NREDUZ,  SD1.D1_COD PROD, SD1.D1_QUANT QTD, SD1.D1_UM UN, SD1.D1_QTSEGUM QTD_SEG, "

ELSE
	_cQry := "SELECT SD1.D1_FORNECE COD_CLIENTE, SD1.D1_LOJA LJ, SA.A1_NREDUZ,  SD1.D1_COD PROD, SD1.D1_QUANT QTD, SD1.D1_UM UN, SD1.D1_QTSEGUM QTD_SEG, "

ENDIF 

_cQry += "SD1.D1_SEGUM UN_SEG, SD1.D1_DOC DOC, SD1.D1_EMISSAO EMISSAO,'' ESTADO,  SD1.D1_TIPO TIPO,  SD1.D1_NFORI, -SD1.D1_VUNIT VL_UNIT, "
_cQry += "-SD1.D1_TOTAL VL_TOT_S_IPI, -SD1.D1_VALIPI VL_IPI,-(SD1.D1_TOTAL + SD1.D1_VALIPI) VL_C_IPI "
_cQry += "FROM " + retsqlname("SD1") + '" SD1 , "' + retsqlname("SA1") + " SA "
_cQry += "WHERE SD1.D1_FILIAL = '01' AND SD1.D1_FORNECE = SA.A1_COD AND SD1.D1_LOJA = SA.A1_LOJA AND "
_cQry += " SD1.D1_FORNECE BETWEEN '" +(MV_PAR02)+ "' AND '" +(MV_PAR03)+ "' AND "
_cQry += " SD1.D1_DTDIGIT BETWEEN '" + DTOS(MV_PAR04) + "' AND '" + DTOS(MV_PAR05) + "' AND "
_cQry += " SD1.D1_COD BETWEEN '" +(MV_PAR06)+ "' AND '" +(MV_PAR07)+ "' AND "
_cQry += " SD1.D1_TIPO = 'D' AND SD1.D_E_L_E_T_ <> '*' AND SA.D_E_L_E_T_ <> '*' "
_cQry += "UNION " 
_cQry += "SELECT SD2.D2_CLIENTE COD_CLIENTE, SD2.D2_LOJA LJ, SA.A1_NREDUZ, SD2.D2_COD PROD, SUM(SD2.D2_QUANT) QTD ,SD2.D2_UM UN, "
_cQry += " SUM(SD2.D2_QTSEGUM) QTD_SEG, SD2.D2_SEGUM UN_SEG, SD2.D2_DOC DOC, SD2.D2_EMISSAO EMISSAO, SD2.D2_EST,SD2.D2_TIPO TIPO,'', "
_cQry += " SUM(SD2.D2_PRUNIT) VL_UNIT, SUM(SD2.D2_TOTAL) VL_TOT_S_IPI, SUM(SD2.D2_VALIPI) VL_IPI,SUM((SD2.D2_TOTAL + SD2.D2_VALIPI)) VL_C_IPI "
_cQry += "FROM " + retsqlname("SD2") + '" SD2 , "' + retsqlname("SA1") + " SA "
_cQry += "WHERE SD2.D2_FILIAL = '01' AND SD2.D2_CLIENTE = SA.A1_COD AND SD2.D2_LOJA = SA.A1_LOJA AND "
_cQry += " SD2.D2_CLIENTE BETWEEN '" +(MV_PAR02)+ "' AND '"  +(MV_PAR03)+ "' AND "
_cQry += " SD2.D2_EMISSAO BETWEEN '" + DTOS(MV_PAR04) + "' AND '" + DTOS(MV_PAR05) + "' AND "
_cQry += " SD2.D2_COD BETWEEN '" +(MV_PAR06)+ "' AND '" +(MV_PAR07)+ "' AND "
_cQry += " SD2.D2_TIPO <> 'B' AND SD2.D2_TIPO <> 'D' AND " 
_cQry += " SD2.D_E_L_E_T_ <> '*' AND SA.D_E_L_E_T_ <> '*' "
_cQry += "GROUP BY SD2.D2_CLIENTE, SD2.D2_LOJA, SA.A1_NREDUZ, SD2.D2_COD,SD2.D2_UM,SD2.D2_SEGUM,SD2.D2_DOC, "  
_cQry += "SD2.D2_EMISSAO,SD2.D2_EST,SD2.D2_TIPO " 
	  
IF MV_PAR01 =  "2" 
	TCSQLExec(_cQry)

	_cQry := "SELECT COD_CLI, LJ, CLIENTE, PROD, UN, UNS, "
	_cQry += " SUM(QTD) QTD, SUM(QTDS) QTDS, SUM(VLUNI) VLUNI, SUM(VLTOTSIPI) VLTOTSIPI, SUM(VLIPI) VLIPI, SUM(VLCIPI) VLTCIPI "
	_cQry += "FROM FATCLI  "
	_cQry += "GROUP BY  COD_CLI,LJ,CLIENTE, PROD,UN,UNS "
	_cQry += "ORDER BY VLTOTSIPI DESC "    
	
	TCQuery _cQry New Alias "FXC"
ELSE
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cSQL), "FXC", .F., .T.)
	dbEval( { || nCont := nCont + 1 })
	SetRegua(nCont)
	FXC->(dbGotop())    
ENDIF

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
		Else
			If !empty(TMP->CJ_PROSPE)
				If (TMP->CJ_PROSPE < MV_PAR11 .and. TMP->CJ_LOJPRO <= MV_PAR12) .or. (TMP->CJ_PROSPE > MV_PAR13 .and. TMP->CJ_LOJPRO >= MV_PAR14)
					DbSkip()
					Loop
				Endif
			Endif
		Endif

		If mv_par15 = 2 .and. TMP->CJ_STATUS="R"  // nao lista revisadas
			DbSkip()
			Loop
		Endif

		If mv_par16 = 2 .and. (TMP->CJ_DUPLIC="S" .OR. TMP->CJ_STATUS="E")  // nao lista duplicadas
			DbSkip()
			Loop
		Endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica o cancelamento pelo usuario...                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If lEnd
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Impressao do cabecalho do relatorio. . .                            ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		If nLin > 66
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
		Endif

		//            1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
		//   1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		// ("Num.Prop.  Emissao    Vendedor         Cli/Pro  Cod.Loj Cli/Pro  Nome Cli/Pro                              Cod.Produto      Descricao                       U.M.     Qtde.     Pre็o.Unit.  Total do Item   Status")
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
					cStatus := "Nใo Efetivada"
					nStatus3 += 1
					vlStatus3 += ntotvlprop
				Case cStatusOld="D"
					cStatus := "Nใo Enviada"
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
Elseif mv_par01 = 2  // sintetico
	While !Eof()
		If TMP->CJ_CLIENTE<>"000001"
			If (TMP->CJ_CLIENTE < MV_PAR07 .and. TMP->CJ_LOJA <= MV_PAR08) .or. (TMP->CJ_CLIENTE > MV_PAR09 .and. TMP->CJ_LOJA >= MV_PAR10)
				DbSkip()
				Loop
			Endif
		Else
			If !empty(TMP->CJ_PROSPE)
				If (TMP->CJ_PROSPE < MV_PAR11 .and. TMP->CJ_LOJPRO <= MV_PAR12) .or. (TMP->CJ_PROSPE > MV_PAR13 .and. TMP->CJ_LOJPRO >= MV_PAR14)
					DbSkip()
					Loop
				Endif
			Endif
		Endif

		If mv_par15 = 2 .and. TMP->CJ_STATUS="R"  // nao lista revisadas
			DbSkip()
			Loop
		Endif

		If mv_par16 = 2 .and. (TMP->CJ_DUPLIC="S" .OR. TMP->CJ_STATUS="E")  // nao lista duplicadas
			DbSkip()
			Loop
		Endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica o cancelamento pelo usuario...                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If lEnd
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Impressao do cabecalho do relatorio. . .                            ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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
					cStatus := "Nใo Efetivada"
					nStatus3 += 1
					vlStatus3 += ntotvlprop
				Case cStatusOld="D"
					cStatus := "Nใo Enviada"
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
			// ("Num.Prop.  Emissao    Vendedor         Cli/Pro  Cod.Loj Cli/Pro  Nome Cli/Pro                              Cod.Produto      Descricao                       U.M.     Qtde.     Pre็o.Unit.  Total do Item   Status")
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
			
			nLin 		:= nLin + 1 // Avanca a linha de impressao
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
@nLin,070		 	Psay 	oemtoansi("Propostas Nใo Efetivadas..........: ")
@nLin,Pcol()+2		Psay 	vlStatus3 Picture "@E 99,999,999,999.99"
@nLin,Pcol()+6		Psay 	((vlStatus3/ntotvlGeral)*100) Picture "@E 999.99"
@nLin,Pcol()		Psay 	"%"
@nLin,Pcol()+2		Psay 	nStatus3 Picture "@E 9,999,999"
nLin := nLin + 1 // Avanca a linha de impressao
@nLin,070		 	Psay 	oemtoansi("Propostas Nใo Enviadas............: ")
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

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR11CriaSx1บ Autor ณ OSMIL SQUARCINE    บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cria as perguntas no SX1(Dicionario de perguntas).         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
// X1_GRUPO	   'X1_ORDEM,X1_PERGUNT					'X1_PERSPA					,X1_PERENG				'X1_VARIAVL	'X1_TIPO'X1_TAMANHO	'X1_DECIMAL	'X1_PRESEL	'X1_GSC	'X1_VALID	'X1_VAR01	'X1_DEF01	'X1_DEFSPA1	'X1_DEFENG1	'X1_CNT01	,X1_VAR02	,X1_DEF02	,X1_DEFSPA2	,X1_DEFENG2	,X1_CNT02,X1_VAR03	,X1_DEF03,X1_DEFSPA3,X1_DEFENG3 ,X1_CNT03,X1_VAR04,X1_DEF04,X1_DEFSPA4	,X1_DEFENG4	,X1_CNT04,X1_VAR05   ,X1_DEF05  ,X1_DEFSPA5,X1_DEFENG5,X1_CNT05,X1_F3,X1_PYME,X1_GRPSXG	,X1_HELP,X1_PICTURE	,X1_IDFIL
AADD(aRegs,{cPerg,"01"	,"Tipo de Relatorio   ?"	,"Tipo de Relatorio ?"		,"Tipo de Relatorio ?"	,"mv_ch1"	,"N"	,01			,0			,2			,"C"	,""			,"mv_par01"	,"Analitico","Analitico","Analitico",""			,""			,"Sintetico","Sintetico","Sintetico",""		 ,""		,""		 ,""		,""			,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,""   ,"S"	 ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"02"	,"Cliente de ?"				,"Cliente de ?"				,"Cliente de ?"			,"mv_ch2"	,"C"	,06			,0			,0			,"G"	,""			,"mv_par02"	,""			,""			,""   		,"RU0042  "	,""			,""			,""			,""			,""		 ,""		,""		 ,""		,""			,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,"SA1","	S"	 ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"03"	,"Cliente ate ?"			,"Cliente ate ?"			,"Cliente ate ?	"		,"mv_ch3"	,"C"	,06			,0			,0			,"G"	,""			,"mv_par03"	,""			,""			,""   		,"RU0042  "	,""			,""			,""			,""			,""		 ,""		,""		 ,""		,""			,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,"SA1","S"	 ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"04"	,"Emissao de ?"		   		,"Emissao de ?"				,"Emissao de ?"			,"mv_ch4"	,"D"	,08			,0			,0			,"G"	,""			,"mv_par04"	,""			,""			,""   		,"20110101" ,""			,""			,""			,""			,""		 ,""		,""		 ,""		,""			,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,""	  ,""	 ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"05"	,"Emissao ate ?"			,"Emissao ate ?"			,"Emissao ate ?"		,"mv_ch5"	,"D"	,08			,0			,0			,"G"	,""			,"mv_par05"	,""			,""			,""   		,"20110427" ,""			,""			,""			,""			,""		 ,""		,""		 ,""		,""			,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,""	  ,""	 ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"06"	,"Produto de ?"				,"Produto de ?"				,"produto de ?	"		,"mv_ch6"	,"C"	,15			,0			,0			,"G"	,""			,"mv_par06"	,""			,""			,""   		,"   	  "	,""			,""			,""			,""			,""		 ,""		,""		 ,""		,""			,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,"SB1","S"	 ,""		,""		,""			,""})
AADD(aRegs,{cPerg,"07"	,"Produto ate ?"			,"Produto ate ?"			,"Produto ate ?	"		,"mv_ch7"	,"C"	,15			,0			,0			,"G"	,""			,"mv_par07"	,""			,""			,""   		,"  	  " ,""			,""			,""			,""			,""		 ,""		,""		 ,""		,""			,""      ,""      ,""     ,""			,""			,""		 ,""		 ,""        ,""        ,""        ,""      ,"SB1","S"	 ,""		,""		,""			,""})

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

