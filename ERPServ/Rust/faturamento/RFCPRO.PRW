#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RFCPRO   º Autor ³George S Rodrigues     º Data ³ 04/05/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlerado   ³                                          º Data ³          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ RELATORIO DE FATURAMENTO x PRODUTO (ANALITICO/SINTETICO    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteração ³     														  º±±
±±º          ³ 							                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PROTHEUS10 - RESINAR                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function RFCPRO()
// Variaveis Locais
Local   cDesc1      := "Este programa tem como objetivo imprimir o relatorio "
Local   cDesc2      := "de Faturamento Cliente por Produto"
Local   cDesc3      := ""
Local   titulo      := ""
Local   nLin        := 80
// Variaveis Privadas
Private Cabec1      := ""
Private Cabec2      := ""
Private nTipo       := 18
Private aReturn     := {"Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nomeprog    := "RFCPRO"
Private cPerg       := "RFCPRO"
Private wnrel       := "RFCPRO"
Private cString     := "SD1"  
Private nLastKey    := 0
Private cbTxt       := "registro(s) lido(s)"
Private nCont       := 01
Private m_pag       := 01
private aOrd        := {}


ValidPerg()
Pergunte(cPerg,.F.)

IF MV_PAR01 = 1
	Private limite      := 220
	Private tamanho     := "G"          // MODO PAISAGEM P=80, M=132, G=220
ELSE
	Private limite      := 132
	Private tamanho     := "M"          // MODO PAISAGEM P=80, M=132, G=220
ENDIF
//
// Parametros do relatório
//
// MV_PAR01 = TIPO DE RELATORIO ( ANALITICO / SINTETICO )
// MV_PAR02 = CLIENTE DE
// MV_PAR03 = CLIENTE ATE
// MV_PAR04 = EMISSAO DE
// MV_PAR05 = EMISSAO ATE
// MV_PAR06 = PRODUTO DE
// MV_PAR07 = PRODUTO ATE

// Define se o relatório será Analitico ou Sintético

If mv_par01 = 1  // ANALITICO          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9
	//                        1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	Cabec1      := oemtoansi(" Cliente  Razão Social ")
	//                         999999  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
	Cabec2      := oemtoansi(" Cod.Produto  Descrição                                         Nota Fiscal  Tipo  Emissao             QTD  UN           QTDS   UNS         PR UNIT   TOTAL S/IPI       VALOR IPI      TOTAL C/IPI  ")
	//                         99.99.999XX  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  999999999     xx   99/99/99   99,999,999.99  XX  99,999,999.99   xx   99,999,999.99  99,999,999.99   99,999,999.99    99,999,999.99
	titulo      := "Faturamento Cliente x Produto - Analítico"
Else                        //         1         2         3         4         5         6         7         8         9         0         1         2         3
	//                        1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	Cabec1      := oemtoansi(" Cliente  Razão Social ")
	//                         999999  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
	Cabec2 := oemtoansi(" Cod.Produto  Descrição                                         UN  Qtd 1.Unidade  UNS  Qtd 2.Unidade   TOTAL S/IPI     TOTAL C/IPI  ")
	//					  99.99.999XX  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  XX  99,999,999.99  XX   99,999,999.99  99,999,999.99   99,999,999.99
	titulo      := "Faturamento Cliente x Produto - Sintético"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,cperg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

/*
ExpC1 := SetPrint(ExpC2  , ExpC3  , ExpC4, ExpC5 , ExpC6, ExpC7,...,ExpC8,ExpL1,ExpA1,ExpL2,ExpC9)
Parâmetros
ExpC2 = Alias do Arquivo Principal (Se existir)
ExpC3 = Nome padrão do relatório
ExpC4 = Nome do grupo de perguntas
ExpC5 .. ExpC8 = Descrição do Relatório
ExpL1 = Habilita o Dicionário de Dados

.T. => Habilita (só utilizar em conjunto com a funcão ImpCadast)
.F. => Desabilita
ExpA1 = Array contendo as ordens de indexação do arquivo principal.
ExpL2 = Habilita a alteração da compressão do relatório
.T. => Habilita
.F. => Desabilita
ExpC9 = Classificação do Relatório por Tamanho ( "G", "M" ou "P" )
P = 80 colunas
M = 132 colunas
G = 220 colunas
*/   
//+--------------------
//| Se teclar ESC, sair
//+--------------------
If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

//+-------------------------------------
//| Verificar se sera reduzido ou normal
//+-------------------------------------
nTipo := Iif(aReturn[4] == 1, 15, 18)   

//+--------------------
//| Se teclar ESC, sair
//+--------------------
If nLastKey == 27
   Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|lEnd| R10RunReport(Cabec1,Cabec2,Titulo,nLin,@lEnd) }, "Aguarde...", "Imprimindo os dados...", .T.)  //Titulo)
// Chama funcao que processa os dados.
//RptStatus({|lEnd| R10RunReport(@lEnd) }, "Aguarde...", "Imprimindo os dados...", .T.)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma R10RunReportºAutor  ³Microsiga           º Data ³  04/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R10RunReport(Cabec1,Cabec2,Titulo,nLin)
//Static Function R10RunReport(Cabec1,Cabec2,Titulo,nLin,lEnd)

Local nOrdem    := 0

Local _cQry      := ""
local _cNomeView := "FATCLI" + cEmpAnt   // GEORGE 01/12/14
LOCAL _cFilial  := SM0->M0_CODFIL
LOCAL _cCodCli  := " "
LOCAL _cLoja    := " "
LOCAL _cCliente := " "
LOCAL _cProduto := " "
LOCAL _cUnipri  := " "
LOCAL _cUniseg  := " "
LOCAL _nQtdpri  := _nTqtdp  :=0
LOCAL _nQtdseg  := _nTqtds  :=0
LOCAL _nVlUnit 	:= _nTvluni :=0
LOCAL _nvltotsipi := _nTvlsipi:=0
LOCAL _nVlipi     := 0
LOCAL _nVltcipi   := _nTvlcipi:= _nVtlipi := 0
local _nTVLSIPI  := _nTVLCIPI:= 0
local _nTGVLSIPI  := _nTGVLCIPI:= 0
local _lcont := .T.

//
// Filtra informações do relatório
//  1 QUERY DEVOLUCAO - ENTRADA
//
IF MV_PAR01 =  2  
// GEORGE 01/12/14
    _cQry += " IF EXISTS (SELECT TABLE_NAME FROM INFORMATION_SCHEMA.VIEWS WHERE TABLE_NAME = '" + _cNomeView + "')" 
    _cQuery += " DROP VIEW " + _cNomeView   
    
    If TcSQLExec(_cQuery) < 0
	   return(.F.)
    endif
// -----------	
--	_cQry := "DROP VIEW FATCLI"
--	TCSQLExec(_cQry)
	
	_cQry := "CREATE VIEW " + _cNomeView + "(COD_CLI, LJ, CLIENTE, PROD, DESCPRO, QTD, UN, QTDS, TES, UNS, DOC, EMISSAO, ESTADO, TIPO, NFORI, "
	_cQry += "VLUNI, VLTOTSIPI, VLIPI, VLTCIPI) AS "
			 
	_cQry += "SELECT SD1.D1_FORNECE COD_CLI, SD1.D1_LOJA LJ, SA.A1_NREDUZ CLIENTE, SD1.D1_COD PROD, SB1.B1_DESC DESCPRO, SD1.D1_QUANT QTD, " 
	_cQry += "SD1.D1_UM UN, SD1.D1_QTSEGUM QTDS, SD1.D1_TES TES, "

ELSE
	_cQry := "SELECT SD1.D1_FORNECE COD_CLI, SD1.D1_LOJA LJ, SA.A1_NREDUZ CLIENTE, SD1.D1_COD PROD, SB1.B1_DESC DESCPRO ,SD1.D1_QUANT QTD, " 
	_cQry += "SD1.D1_UM UN, SD1.D1_QTSEGUM QTDS, SD1.D1_TES TES, "
	
ENDIF
_cQry += "SD1.D1_SEGUM UNS, SD1.D1_DOC DOC, SD1.D1_EMISSAO EMISSAO,'' ESTADO, SD1.D1_TIPO TIPO,  SD1.D1_NFORI NFORI, -SD1.D1_VUNIT VLUNI,  "
_cQry += "-SD1.D1_TOTAL VLTOTSIPI, -SD1.D1_VALIPI VLIPI, -(SD1.D1_TOTAL + SD1.D1_VALIPI) VLTCIPI  "
_cQry += "FROM " + retsqlname("SD1") + ' SD1 , ' + retsqlname("SA1") + " SA, " + retsqlname("SB1") + " SB1 "
//_cQry += "WHERE SD1.D1_FILIAL = '" + _cFilial + "' AND SD1.D1_FORNECE = SA.A1_COD AND SD1.D1_LOJA = SA.A1_LOJA AND SB1.B1_COD = SD1.D1_COD AND"    // GEORGE - 12/02/15
_cQry += "WHERE SD1.D1_FILIAL BETWEEN '" +(MV_PAR09)+ "' AND '" +(MV_PAR10)+ "' AND SD1.D1_FORNECE = SA.A1_COD AND SD1.D1_LOJA = SA.A1_LOJA AND SB1.B1_COD = SD1.D1_COD AND"
_cQry += " SD1.D1_FORNECE BETWEEN '" +(MV_PAR02)+ "' AND '" +(MV_PAR03)+ "' AND "
_cQry += " SD1.D1_DTDIGIT BETWEEN '" + DTOS(MV_PAR04) + "' AND '" + DTOS(MV_PAR05) + "' AND "
_cQry += " SD1.D1_COD BETWEEN '" +(MV_PAR06)+ "' AND '" +(MV_PAR07)+ "' AND "
_cQry += " SD1.D1_TIPO = 'D' AND SD1.D_E_L_E_T_ <> '*' AND SA.D_E_L_E_T_ <> '*' AND SB1.D_E_L_E_T_ <> '*' "
_cQry += "UNION "
_cQry += "SELECT SD2.D2_CLIENTE COD_CLI, SD2.D2_LOJA LJ, SA.A1_NREDUZ CLIENTE, SD2.D2_COD PROD, SB1.B1_DESC DESCPRO, SD2.D2_QUANT QTD ,SD2.D2_UM UN, "
_cQry += " SD2.D2_QTSEGUM QTDS, SD2.D2_TES TES, SD2.D2_SEGUM UNS, SD2.D2_DOC DOC, SD2.D2_EMISSAO EMISSAO, SD2.D2_EST ESTADO, SD2.D2_TIPO TIPO,'' NFORI, "
_cQry += " SD2.D2_PRUNIT VLUNI, SD2.D2_TOTAL VLTOTSIPI, SD2.D2_VALIPI VLIPI,(SD2.D2_TOTAL + SD2.D2_VALIPI) VLTCIPI "
_cQry += "FROM " + retsqlname("SD2") + ' SD2 , ' + retsqlname("SA1") + " SA, " + retsqlname("SB1") + " SB1 ""
_cQry += " WHERE SD2.D2_FILIAL BETWEEN '" +(MV_PAR09)+ "' AND '" +(MV_PAR10)+ "' AND SD2.D2_CLIENTE = SA.A1_COD AND SD2.D2_LOJA = SA.A1_LOJA AND SB1.B1_COD = SD2.D2_COD AND "
_cQry += " SD2.D2_CLIENTE BETWEEN '" +(MV_PAR02)+ "' AND '"  +(MV_PAR03)+ "' AND "
_cQry += " SD2.D2_EMISSAO BETWEEN '" + DTOS(MV_PAR04) + "' AND '" + DTOS(MV_PAR05) + "' AND "
_cQry += " SD2.D2_COD BETWEEN '" +(MV_PAR06)+ "' AND '" +(MV_PAR07)+ "' AND "  
_cQry += " SD2.D2_TIPO <> 'B' AND SD2.D2_TIPO <> 'D' AND SD2.D_E_L_E_T_ <> '*' AND SA.D_E_L_E_T_ <> '*' AND SB1.D_E_L_E_T_ <> '*' "

IF MV_PAR01 =  2        
	TCSQLExec(_cQry)
	_cQry := "SELECT COD_CLI, LJ, CLIENTE, PROD, DESCPRO, UN, UNS, "
	_cQry += " SUM(QTD) QTD, SUM(QTDS) QTDS, SUM(VLUNI) VLUNI, SUM(VLTOTSIPI) VLTOTSIPI, SUM(VLIPI) VLIPI, SUM(VLTCIPI) VLTCIPI "
	IF MV_PAR08 = 1 .OR.  MV_PAR08 = 2 // FINANCEIRO
	   _cQry += "FROM FATCLI, SF4010 F4 "
	   _cQry += "WHERE TES = F4.F4_CODIGO AND F4.F4_FILIAL = '01' AND "
	   IF MV_PAR08 = 1         // SIM
	      _cQry += "F4.F4_DUPLIC = 'S' "
       ELSE                // NAO 
          _cQry += "F4.F4_DUPLIC = 'N' "
       ENDIF
	ELSE                       // AMBOS
	   _cQry += "FROM FATCLI "
	ENDIF
	_cQry += "GROUP BY  COD_CLI, LJ, CLIENTE, PROD, DESCPRO, UN, UNS "
	_cQry += "ORDER BY COD_CLI, LJ, VLTOTSIPI DESC "
    TCQuery _cQry New Alias "FXC"
ELSE      
	TCSQLExec(_cQry)
	_cQry := "SELECT DISTINCT * "
	IF MV_PAR08 = 1 .OR.  MV_PAR08 = 2 // FINANCEIRO
	   _cQry += "FROM FATCLI, SF4010 F4 "
	   _cQry += "WHERE TES = F4.F4_CODIGO AND F4.F4_FILIAL = '01' AND "
	   IF MV_PAR08 = 1         // SIM
	      _cQry += "F4.F4_DUPLIC = 'S' "
       ELSE                // NAO 
          _cQry += "F4.F4_DUPLIC = 'N' "
       ENDIF
	ELSE                       // AMBOS
	   _cQry += "FROM FATCLI "
	ENDIF
   //	_cQry += "GROUP BY  COD_CLI, LJ, CLIENTE, PROD, DESCPRO, UN, UNS "
	_cQry += "ORDER BY COD_CLI, LJ, VLTOTSIPI DESC "
    TCQuery _cQry New Alias "FXC"
   /*
	dbUseArea( .T., "TOPCONN", TcGenQry(,,_cQry), "FXC", .F., .T.)
	dbEval( { || nCont := nCont + 1 })
	SetRegua(nCont)
  */	
ENDIF
// posiciono no primeiro registro
FXC->(dbGotop())
//inicializo os totalizadores
If mv_par01 = 1  // analitico
	While !Eof()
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
		If nLin > 60
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		   	nLin := 9
			@nlin, 000 psay replicate("_", 220)
			nlin++
		Endif
		
		_cCodCli    := FXC->COD_CLI
		_cLoja      := FXC->LJ
		_cCliente   := FXC->CLIENTE
		_cDOC       := FXC->DOC 
		_cTIPO      := FXC->TIPO
		_dEMISSAO   := FXC->EMISSAO
		_cProduto   := FXC->PROD
		_cDescPro   := FXC->DescPro
		_cUnipri    := FXC->UN
		_cUniseg    := FXC->UNS
		_nQtdpri    := FXC->QTD
		_nQtdseg    := FXC->QTDS
		_nVlUnit    := FXC->VLUNI
		_nVltotsipi := FXC->VLTOTSIPI
		_nVlipi     := FXC->VLIPI
		_nVltcipi   := FXC->VLTCIPI     
		//         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
		//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		//Cliente  Razão Social ")
		// 999999  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
		//Cod.Produto  Descrição                                         Nota Fiscal  Tipo  Emissao   QTD            UN   QTDS           UNS  PR UNIT         TOTAL S/IPI    VALOR IPI      TOTAL C/IPI  ")
		//99.99.999XX  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  999999999    xx    99/99/99  99,999,999.99  XX  99,999,999.99   xx   99,999,999.99  99,999,999.99  99,999,999.99  99,999,999.99
	    IF _lCont = .T.
			@nLin,001 	Psay _cCodCli + " - " + _cLoja + " - " + _cCliente
			_lCont := .F.
			nLIN+=2
		endif
		@nLin,001 Psay _cProduto   Picture "XXXXXXXXXXX"
		@nLin,014 Psay _cDescPro   PicTUre "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"   
		@NLIN,064 PSAY _cDOC       PICTURE "999999999" 
		@NLIN,077 PSAY _cTipo      PICTURE "XX" 
		@NLIN,083 PSAY SUBSTR(_dEMISSAO, 7,2)+"/"+SUBSTR(_dEMISSAO, 5,2)+"/"+SUBSTR(_dEMISSAO, 3,2) //_dEmissao   PICTURE "99/99/99"  
		@nLin,093 Psay _nQtdpri    PICTURE "@E 99,999,999.99"
		@nLin,108 Psay _cUnipri    Picture "XX"
		@nLin,112 Psay _nQtdseg 	  PICTURE "@E 99,999,999.99"
		@nLin,128 Psay _cUniseg    Picture "XX"
		@nLin,133 Psay _nVlUnit    Picture "@E 99,999,999.99"
		@nLin,148 Psay _nVltotsipi Picture "@E 99,999,999.99"
		@nLin,164 Psay _nVlipi     Picture "@E 99,999,999.99"
		@nLin,181 Psay _nVltcipi   Picture "@E 99,999,999.99"
		
		nLin+=2
		// soma quantidades
		_nTqtdp  := _nTqtdp    + _nQtdpri
		_nTqtds  := _nTqtds    + _nQtdseg
		// soma valor sem ipi
		_nTvlsipi:= _nTvlsipi  + _nvlunit
		_nTVLSIPI:= _nTVLSIPI + _nVltotsipi
		// soma valor com ipi
		_nTVLCIPI:= _nTVLCIPI + _nVltcipi
		// soma valor ipi
		_nVtlipi:= 	_nVtlipi + _nVlipi
		// soma total geral
		_nTGVLSIPI := _nTGVLSIPI + _nVltotsipi
		_nTGVLCIPI := _nTGVLCIPI + _nVltcipi
		dbskip()
		
		IF _cCodcli <> FXC->COD_CLI
			@nlin,010 Psay "Total Cliente  -->"
			@nLin,093 Psay _nTqtdp    PICTURE "@E 99,999,999.99"
			@nLin,112 Psay _nTqtds    PICTURE "@E 99,999,999.99"
		 	@nLin,133 Psay _nTvlsipi  PICTURE "@E 99,999,999.99"
			@nLin,148 Psay _nTVLSIPI  PICTURE "@E 99,999,999.99"
			@nLin,164 Psay _nVtlipi   Picture "@E 99,999,999.99"
			@nLin,181 Psay _nTVLCIPI  Picture "@E 99,999,999.99"
			// zero os totalizadores
			_nTqtdp  := 0
			_nTqtds  := 0
			//			_nTvluni := 0
			_nTvlsipi:= _nTVLSIPI := _nVtlipi := _nTVLCIPI :=0
			_lCont := .T.
			nlin++
			@nlin, 000 psay replicate("_", 220)
			nlin++
		Endif
 	ENDDO
Elseif mv_par01 = 2  // sintetico
	While !Eof()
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
		If nLin > 60
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 9
			@nlin, 000 psay replicate("_", 132)
			nlin++
		Endif
		_cCodCli    := FXC->COD_CLI
		_cLoja      := FXC->LJ
		_cCliente  	:= FXC->CLIENTE
		_cProduto   := FXC->PROD
		_cDescPro   := FXC->DescPro
		_cUnipri  	:= FXC->UN
		_cUniseg  	:= FXC->UNS
		_nQtdpri  	:= FXC->QTD
		_nQtdseg   	:= FXC->QTDS
		_nVltotsipi := FXC->VLTOTSIPI
		_nVlipi     := FXC->VLIPI
		_nVltcipi   := FXC->VLTCIPI
		//         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
		//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		//Cliente  Razão Social ")
		// 999999  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
		//Cod.Produto  Descrição                                         UN  QTD            UNS  QTDS           TOTAL           TOTAL C/IPI  ")
		//99.99.999XX  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  XX  99,999,999.99  XX   99,999,999.99  99,999,999.99   99,999,999.99
		IF _lCont = .T.
			@nLin,001 	Psay _cCodCli + " - " + _cLoja + " - " + _cCliente
			_lCont := .F.
			nLIN+=2
			
		endif
		
		@nLin,001 	Psay _cpRODUTO  Picture "XXXXXXXXXXX"
		@nLin,014 	Psay _cDescPro  PicTUre "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
		@nLin,064	Psay _cUnipri   Picture "XX"
		@nLin,068	Psay _nQtdpri   PICTURE "@E 99,999,999.99"
		@nLin,083	Psay _cUniseg   Picture "XX"
		@nLin,088	Psay _nQtdseg   PICTURE "@E 99,999,999.99"
		//		@nLin,082	Psay _nVlUnit    Picture "@E 99,999,999.99"
		@nLin,103	Psay _nVltotsipi Picture "@E 99,999,999.99"
		@nLin,119	Psay _nVltcipi   Picture "@E 99,999,999.99"
		nLin+=2
		_nTqtdp  := _nTqtdp    + _nQtdpri
		_nTqtds  := _nTqtds    + _nQtdseg
		//		_nTvluni := _nTvluni  + _nVlUnit
		_nTvlsipi:= _nTvlsipi + _nVltotsipi
		_nTvlcipi:= _nTvlcipi + _nVltcipi
		
		_nTGVLSIPI:= _nTGVLSIPI + _nVltotsipi
		_nTGVLCIPI:= _nTGVLCIPI + _nVltcipi
		dbskip()
		
		IF _cCodcli <> FXC->COD_CLI
			
			@nlin,010   Psay "Total Cliente  -->"
			@nLin,068	Psay _nTqtdp   PICTURE "@E 99,999,999.99"
			@nLin,088	Psay _nTqtds   PICTURE "@E 99,999,999.99"
			@nLin,103	Psay _nTvlsipi Picture "@E 99,999,999.99"
			@nLin,119	Psay _nTvlcipi Picture "@E 99,999,999.99"
			// zero os totalizadores
			_nTqtdp  := 0
			_nTqtds  := 0
			//			_nTvluni := 0
			_nTvlsipi:= 0
			_nTvlcipi:= 0
			_lCont := .T.
			nlin++
			@nlin, 000 psay replicate("_", 132)
			nlin++
		Endif
	ENDDO
Endif
// Imprime totais
If nLin+9 > 60 //74
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
 	nLin := 9 
	if mv_par01 = 1
		@nlin, 000 psay replicate("_", 220)  
	else 
		@nlin, 000 psay replicate("_", 132)  
	endif
	nlin++
Endif
//
if mv_par01 = 2  // sintetico
	@nlin,015 Psay "Total Geral   -->"
	@nLin,103 Psay _nTGVLSIPI Picture "@E 99,999,999.99"
	@nLin,119 Psay _nTGVLCIPI Picture "@E 99,999,999.99"
ELSE
	@nlin,015 Psay "Total Geral   -->"
	@nLin,148 Psay _nTGVLSIPI Picture "@E 99,999,999.99"
	@nLin,181 Psay _nTGVLCIPI Picture "@E 99,999,999.99"
ENDIF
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
dbclosearea( "FXC" )

Return 
/*/
+-------------------------------------------------------------------------+
| Funcao	 | VALPERG	| Author | George S Rodrigues   | Data | 23.08.05 |
|------------|------------------------------------------------------------|
| Descricao  | Verifica a existência das perguntas criando-as caso seja   |
| 		     | necessário 												  |
|------------|------------------------------------------------------------|
| Uso		 | SIGAGPE 			       | Rel Proj	 |      			  |
|------------|------------------------------------------------------------|
| Alteracao  |                                                            |
|------------|------------------------------------------------------------|
| Projeto    |RUST / RESINAR                                              |
+-------------------------------------------------------------------------+
/*/
STATIC FUNCTION VALIDPERG()
//06/05/2011 - ok
Local aArea := GetArea()
PutSx1(cPerg,"01"	,"Tipo de Relatorio ?","Tipo de Relatorio ?","Tipo de Relatorio ?","mv_ch1"	,"N",01,00,01,"C","" ,"","","","mv_par01","Analitico","Analitico","Analitico"	,""			,"Sintetico","Sintetico","Sintetico"	,"","","","","","","","","","","","","")
PutSx1(cPerg,"02"	,"Do Cliente  	    ?","Cliente de 		  ?","Cliente de 		?","mv_ch2"	,"C",06,00,00,"G","" ,"","","","mv_par02",""		  ,""		   ,""   		,"RU0042  "	," "		," "		," "			,"","","","","","","","","","","","","")
PutSx1(cPerg,"03"	,"Ate o Cliente 	?","Cliente ate 	  ?","Cliente ate 		?","mv_ch3"	,"C",06,00,00,"G","" ,"","","","mv_par03",""		  ,""		   ,""   		,"RU0042  "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"04"	,"Emissao de 		?","Emissao de 		  ?","Emissao de 		?","mv_ch4"	,"D",08,00,00,"G","" ,"","","","mv_par04",""		  ,""		   ,""   		,"20110101" ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"05"	,"Emissao ate 		?","Emissao ate 	  ?","Emissao ate 		?","mv_ch5"	,"D",08,00,00,"G","" ,"","","","mv_par05",""		  ,""		   ,""   		,"20110427" ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"06"	,"Produto de 		?","Produto de 		  ?","produto de 		?","mv_ch6"	,"C",15,00,00,"G","" ,"","","","mv_par06",""		  ,""		   ,""   		,"   	  "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"07"	,"Produto ate 		?","Produto ate 	  ?","Produto ate 		?","mv_ch7"	,"C",15,00,00,"G","" ,"","","","mv_par07",""		  ,""		   ,""   		,"  	  " ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"08"	,"Gera Financeiro   ?","Gera Financeiro   ?","Gera Financeiro  	?","mv_ch8"	,"N",01,00,01,"C","" ,"","","","mv_par08","Sim"       ,"Sim"       ,"Sim"       ,""			,"Não"      ,"Não"      ,"Não"	        ,"Ambos","Ambos","Ambos","","","","","","","","","","")
PutSx1(cPerg,"09"	,"Filial            ?"," 				   "," 					 ","mv_ch9" ,"C",02,00,00,"G","" ,"","","","mv_par09"," "	      ,""		   ,""			,""			," "		," "		," "			,"","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"10"	,"Filial            ?"," 				   "," 					 ","mv_chA" ,"C",02,00,00,"G","" ,"","","","mv_par10"," "         ,""		   ,""			,""			," "		," "		," "			,"","","","","","","","","",{""},{""},{""})

RestArea(aArea)
RETURN


