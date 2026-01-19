#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RGFAT   º Autor ³George S Rodrigues     º Data ³ 01/04/13 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlerado   ³                                          º Data ³          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ RELATORIO Gerencial de Faturamento                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteração ³     														  º±±
±±º          ³ 							                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PROTHEUS10 - RESINAR                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function RGFAT()

// Variaveis Locais
Local   cDesc1      := "Este programa tem como objetivo imprimir o relatorio "
Local   cDesc2      := "de Faturamento Cliente e Vendedor com IPIP"
Local   cDesc3      := ""
Local   titulo      := ""
Local   nLin        := 70
// Variaveis Privadas
Private Cabec1      := ""
Private Cabec2      := ""
Private nTipo       := 18
Private aReturn     := {"Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nomeprog    := "RGFAT"
Private cPerg       := "RGFAT"
Private wnrel       := "RGFAT"
Private cString     := "SF2"
Private nLastKey    := 0
Private cbTxt       := "Registro(s) lido(s)"
Private nCont       := 01
Private m_pag       := 01
private aOrd        := {}
Private limite      := 220
Private tamanho     := "G"          // MODO PAISAGEM P=80, M=132, G=220
// Variavel Publica
Public _cEmpresa     := SM0->M0_CODIGO

//
ValidPerg()
Pergunte(cPerg,.F.)
//
// Parametros do relatório
//
// MV_PAR001 = EMISSAO DE
// MV_PAR002 = EMISSAO ATE
// MV_PAR003 = N.FISCAL DE
// MV_PAR004 = N.FISCAL ATE
// MV_PAR005 = SERIE DE
// MV_PAR006 = SERIE ATE
// MV_PAR007 = CLIENTE DE
// MV_PAR008 = CLIENTE ATE
// MV_PAR009 = LOJA DE
// MV_PAR010 = LOJA ATE
// MV_PAR011 = VENDEDOR DE
// MV_PAR012 = VENDEDOR ATE

IF _cEmpresa <> '01'
	//  RESINAR         1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	Cabec1:= oemtoansi(" Emissao     Nota Fiscal    Cliente    Razão Social                      Estado  N.Pedido  Tp_Vend  Seg_Dest  Cod_Vend  Vendedor 1          %Comissao       Valor c/ IPI ")
                      // Emissao     Nota Fiscal    Cliente    Razão Social                              N.Pedido                     Cod_Vend  Vendedor            %Comissao       Valor
	//                   99/99/99    999999999-XXX  999999     xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxX    xx    xxxxxxxx     xx      xx      xxxxxx    xxxxxxx              xxxxxx         99,999,999.99
ELSE  
    // RUST
	Cabec1:= oemtoansi(" Emissao     Nota Fiscal    Cliente    Razão Social                      Estado  N.Pedido   Seg_Dest Cod_Vend  Vendedor 1     %Comissao       Valor c/ IPI ")
                      // Emissao     Nota Fiscal    Cliente    Razão Social                        xx    N.Pedido       xx   Cod_Vend  Vendedor       %Comissao       Valor
ENDIF
Cabec2:= ''
titulo      := "Relatorio Gerencial de Faturamento"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//
wnrel := SetPrint(cString,NomeProg,cperg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
//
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
//
//+--------------------
//| Se teclar ESC, sair
//+--------------------
//
If nLastKey == 27
	Return
Endif
//
SetDefault(aReturn,cString)
//
//+-------------------------------------
//| Verificar se sera reduzido ou normal
//+-------------------------------------
//
nTipo := Iif(aReturn[4] == 1, 15, 18)
//
//+--------------------
//| Se teclar ESC, sair
//+--------------------
//
If nLastKey == 27
	Return
Endif
//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

IF _cEmpresa <> '01'
	RptStatus({|lEnd| R11RunReSINAR(Cabec1,Cabec2,Titulo,nLin,@lEnd) }, "Aguarde...", "Imprimindo os dados...", .T.)  //Titulo)
ELSE
	RptStatus({|lEnd| R11RunRUST(Cabec1,Cabec2,Titulo,nLin,@lEnd) }, "Aguarde...", "Imprimindo os dados...", .T.)  //Titulo)
//    Iw_MsgBox("O relatório não está configurado para a empresa 'Rust' !", "Atenção", "INFO")
Endif
// Chama funcao que processa os dados.
//RptStatus({|lEnd| R10RunReport(@lEnd) }, "Aguarde...", "Imprimindo os dados...", .T.)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma: R11RunReSINARºAutor  ³Microsiga         º Data ³  01/04/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ RESINAR E ANANSE                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R11RunReSINAR(Cabec1,Cabec2,Titulo,nLin)
//Static Function R10RunReport(Cabec1,Cabec2,Titulo,nLin,lEnd)

Local nOrdem    := 0
Local _cQry     := ""
LOCAL _cFilial  := SM0->M0_CODFIL
LOCAL _dEmissao  := " "
LOCAL _cDoc      := " "
LOCAL _cSerie    := " "
LOCAL _cCodCli   := " "
LOCAL _cLoja     := " "
LOCAL _cCliente  := " "
LOCAL _cPedido   := " "
LOCAL _cEstado   := " " 
LOCAL _cSegDes   := " " 
LOCAL _cCodVen   := " "
LOCAL _cNomVend  := " "
LOCAL _nComis1   := " "
LOCAL _nComis2   := " "
LOCAL _nVltot    := _nVltotal := 0
local _nVlfat    := 0
local _lcont     := .T.
//
// Filtra informações do relatório
//  1 QUERY DEVOLUCAO - ENTRADA
//
_cQry := "SELECT DISTINCT F2_EMISSAO DT_EMISSAO, F2_DOC N_NOTA, F2_SERIE SERIE, D2_PEDIDO PEDIDO, D2_COMIS1 VL_Comis1, D2_COMIS2 VL_Comis2, "
_cQry += " F2_CLIENTE CodCli, F2_LOJA Loja, A1_NREDUZ NomCli, F2_VALBRUT Valor, F2_EST ESTADO, (F2_VALFAT-F2_ICMSRET) Vl_fat, F2_VEND1 CodVend_1, " 
_cQry += " A3_NREDUZ NomVend, "
//
IF _cEmpresa = '02'
	_cQry += "C5_XTPVEND TIP, C5_XSEGDES SEGDES "
ELSE
	_cQry += "C5_XTPVEND TIP "
ENDIF 
//
_cQry += "FROM " + retsqlname("SF2") + ' F2 JOIN ' + retsqlname("SA1") + " A1 ON F2_CLIENTE = A1_COD AND F2_LOJA = A1_LOJA AND F2_DUPL <> '' AND F2.D_E_L_E_T_ <> '*' "
_cQry += " JOIN " + retsqlname("SD2") + " D2 ON F2_DOC = D2_DOC AND F2_SERIE = D2_SERIE AND D2_TIPO = 'N' AND D2.D_E_L_E_T_ <> '*' "
_cQry += " JOIN " + retsqlname("SA3") + " A3 ON A3_COD = F2_VEND1 "     
//
IF _cEmpresa = '02'  // RESINAR
   _cQry += " JOIN " + retsqlname("SC5") + " C5 ON (C5_NUM = D2_PEDIDO OR C5_NOTA = F2_DOC AND C5_SERIE = F2_SERIE) AND C5.C5_XTPVEND BETWEEN '" + (MV_PAR13) + "  ' AND '" + (MV_PAR14) + "' "   // 01/04/15 George
ELSE                 
   _cQry += " JOIN " + retsqlname("SC5") + " C5 ON (C5_NUM = D2_PEDIDO AND C5_NOTA = F2_DOC AND C5_SERIE = F2_SERIE) AND C5.C5_XTPVEND BETWEEN '" + (MV_PAR13) + "  ' AND '" + (MV_PAR14) + "' "   // 01/04/15 George
ENDIF
_cQry += "WHERE F2_EMISSAO BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "' AND "
_cQry += " F2_DOC BETWEEN '" + (MV_PAR03) + "' AND '" + (MV_PAR04) + "' AND "
_cQry += " F2_SERIE BETWEEN '" + (MV_PAR05) + "' AND '" + (MV_PAR06) + "' AND"
_cQry += " F2_CLIENTE BETWEEN '" + (MV_PAR07) + "' AND '" + (MV_PAR08) + "' AND"
_cQry += " F2_LOJA  BETWEEN '" + (MV_PAR09) + "' AND '" + (MV_PAR10) + "' AND "
_cQry += " F2_VEND1 BETWEEN '" + (MV_PAR11) + "' AND '" + (MV_PAR12) + "' AND "
_cQry += " F2_FILIAL BETWEEN '" + (MV_PAR15) + "'  AND '" + (MV_PAR16) + "'                   
_cQry += " ORDER BY F2_EMISSAO, F2_DOC, F2_VEND1 "                   						// GEORGE 02/02/2015

dbUseArea( .T., "TOPCONN", TcGenQry(,,_cQry), "FXG", .F., .T.)
dbEval( { || nCont := nCont + 1 })
SetRegua(nCont)
//
// posiciono no primeiro registro
//
FXG->(dbGotop())
//
//inicializo os totalizadores
//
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
		nLin := 7
		@nlin, 000 psay replicate("_", 220)
		nlin++
	Endif
  
	IF FXG->TIP = "OU" .OR. FXG->TIP = "RP"
	   	DBSKIP()
	ELSE	
		_dEmissao  := FXG->DT_Emissao
		_cDoc      := FXG->N_NOTA
		_cSerie    := FXG->Serie
		_cCodCli   := FXG->CodCli
		_cLoja     := FXG->Loja
		_cCliente  := FXG->NomCli
		_cPedido   := FXG->PEDIDO
		_cEstado   := FXG->ESTADO
		IF _cEmpresa = '02'     // _cEmpresa = '01' .OR. 
		    _cSegDes   := FXG->SEGDES  
		else
	   		_cSegDes   := ''
		endif
		_cCodVen   := FXG->CodVend_1
		_cNomVend  := FXG->NomVend
		_nComis1   := FXG->VL_Comis1
		_nComis2   := FXG->VL_Comis2
		_nVltot    := FXG->Valor
		_nVlfat    := FXG->Vl_Fat
		_cTpVen    := FXG->TIP
		//         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
		//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		//Emissao     Nota Fiscal    Cliente    Razão Social                      Estado  N.Pedido  Tp_Vend  Seg_Dest  Cod_Vend   Vendedor 1   %Comissao  Valor c/ IPI
		//99/99/99    999999999-XXX  999999-99  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxX    XX    xxxxxxxx     xx       XX     xxxxxx     xxxxxxxxx    xxxx       99,999,999.99
		//
		@nLin,001 Psay SUBSTR(_dEMISSAO, 7,2)+"/"+SUBSTR(_dEMISSAO, 5,2)+"/"+SUBSTR(_dEMISSAO, 3,2) //_dEmissao   PICTURE "99/99/99"
		@nLin,013 Psay _cDOC   PicTUre "999999999"
		@NLIN,022 PSAY "-"
		@NLIN,023 PSAY _cSerie  PICTURE "XXX"
		@NLIN,028 PSAY _cCodCli PICTURE "XXXXXX"
		@NLIN,034 PSAY "-"
		@NLIN,035 PSAY _cLoja    PICTURE "99"
		@NLIN,039 PSAY _cCliente PICTURE "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
		@NLIN,075 PSAY _cEstado  PICTURE "XX"
		@nLin,081 Psay _cPedido  PICTURE "XXXXXX"
		@NLIN,094 PSAY _cTpVen   PICTURE "XX" 
		 
		@NLIN,103 PSAY _cSegDes  PICTURE "XX"  
		@nLin,113 Psay _cCodVen  Picture "XXXXXX"
		@nLin,120 Psay _cNomVend Picture "XXXXXXXXXXXXXXX"
		@nLin,138 Psay _nComis1  Picture "999.99"
		@nLin,151 Psay _nVlfat   Picture "@E 99,999,999.99"
		_nVltotal := _nVltotal + _nVlfat
		nLin++    //=2
		dbskip()
	ENDIF
ENDDO

// Imprime totais
If nLin+9 > 60 //70
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 7
	@nlin, 000 psay replicate("_", 220)
	nlin++
Endif
//
@nlin, 151 psay replicate("_", 13)
nlin++
@nlin, 015 Psay "Total Geral    -->"
@nLin, 151 Psay _nVltotal Picture "@E 99,999,999.99"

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
dbclosearea( "FXG" )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma: R11RunRUST  ºAutor  ³Microsiga          º Data ³  01/04/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ RUST                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R11RunRUST(Cabec1,Cabec2,Titulo,nLin)
//Static Function R10RunReport(Cabec1,Cabec2,Titulo,nLin,lEnd)

Local nOrdem    := 0
Local _cQry     := ""
LOCAL _cFilial  := SM0->M0_CODFIL
LOCAL _dEmissao  := " "
LOCAL _cDoc      := " "
LOCAL _cSerie    := " "
LOCAL _cCodCli   := " "
LOCAL _cLoja     := " "
LOCAL _cCliente  := " "
LOCAL _cPedido   := " "
LOCAL _cEstado   := " " 
LOCAL _cSegDes   := " " 
LOCAL _cCodVen   := " "
LOCAL _cNomVend  := " "
LOCAL _nComis1   := " "
LOCAL _nComis2   := " "
LOCAL _nVltot    := _nVltotal := 0
local _nVlfat    := 0
local _lcont     := .T.
//
// Filtra informações do relatório
//  1 QUERY DEVOLUCAO - ENTRADA
//
_cQry := "SELECT DISTINCT F2_EMISSAO DT_EMISSAO, F2_DOC N_NOTA, F2_SERIE SERIE, D2_PEDIDO PEDIDO, D2_COMIS1 VL_Comis1, D2_COMIS2 VL_Comis2, "
_cQry += " F2_CLIENTE CodCli, F2_LOJA Loja, A1_NREDUZ NomCli, F2_VALBRUT Valor, F2_EST ESTADO, (F2_VALFAT-F2_ICMSRET) Vl_fat, F2_VEND1 CodVend_1, " 
_cQry += " A3_NREDUZ NomVend, C5_XSEGDES SEGDES "
_cQry += "FROM " + retsqlname("SF2") + ' F2 JOIN ' + retsqlname("SA1") + " A1 ON F2_CLIENTE = A1_COD AND F2_LOJA = A1_LOJA AND F2_DUPL <> '' AND F2.D_E_L_E_T_ <> '*' "
_cQry += " JOIN " + retsqlname("SD2") + " D2 ON F2_DOC = D2_DOC AND F2_SERIE = D2_SERIE AND D2_TIPO = 'N' AND D2.D_E_L_E_T_ <> '*' "
_cQry += " JOIN " + retsqlname("SA3") + " A3 ON A3_COD = F2_VEND1 " 
_cQry += " JOIN " + retsqlname("SC5") + " C5 ON C5_NUM = D2_PEDIDO AND C5.C5_XSEGDES BETWEEN '" + (MV_PAR13) + "  ' AND '" + (MV_PAR14) + "' "
_cQry += "WHERE F2_EMISSAO BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "' AND "
_cQry += " F2_DOC BETWEEN '" + (MV_PAR03) + "' AND '" + (MV_PAR04) + "' AND "
_cQry += " F2_SERIE BETWEEN '" + (MV_PAR05) + "' AND '" + (MV_PAR06) + "' AND"
_cQry += " F2_CLIENTE BETWEEN '" + (MV_PAR07) + "' AND '" + (MV_PAR08) + "' AND"
_cQry += " F2_LOJA  BETWEEN '" + (MV_PAR09) + "' AND '" + (MV_PAR10) + "' AND "
_cQry += " F2_VEND1 BETWEEN '" + (MV_PAR11) + "' AND '" + (MV_PAR12) + "' AND "  
_cQry += " F2_FILIAL BETWEEN '" + (MV_PAR15) + "'  AND '" + (MV_PAR16) + "'                   
_cQry += " ORDER BY F2_EMISSAO, F2_DOC, F2_VEND1 "

dbUseArea( .T., "TOPCONN", TcGenQry(,,_cQry), "FXR", .F., .T.)
dbEval( { || nCont := nCont + 1 })
SetRegua(nCont)
//
// posiciono no primeiro registro
//
FXR->(dbGotop())
//
//inicializo os totalizadores
//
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
		nLin := 7
		@nlin, 000 psay replicate("_", 220)
		nlin++
	Endif
    	_dEmissao  := FXR->DT_Emissao
		_cDoc      := FXR->N_NOTA
		_cSerie    := FXR->Serie
		_cCodCli   := FXR->CodCli
		_cLoja     := FXR->Loja
		_cCliente  := FXR->NomCli
		_cPedido   := FXR->PEDIDO
		_cEstado   := FXR->ESTADO 
		_cCodVen   := FXR->CodVend_1
		_cNomVend  := FXR->NomVend
		_nComis1   := FXR->VL_Comis1
		_nComis2   := FXR->VL_Comis2
		_nVltot    := FXR->Valor
		_nVlfat    := FXR->Vl_Fat
		//  
		IF _cEmpresa = '04'
			_cSegDes   := " "   
        ELSE 
        	_cSegDes   := FXR->SEGDES
        ENDIF
		//         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
		//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		//Emissao     Nota Fiscal    Cliente    Razão Social                      Estado  N.Pedido  Seg_Dest  Cod_Vend   Vendedor 1   %Comissao  Valor c/ IPI
		//99/99/99    999999999-XXX  999999-99  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxX    XX    xxxxxxxx     xx     xxxxxx     xxxxxxxxx    xxxx       99,999,999.99
		//
		@nLin,001 Psay SUBSTR(_dEMISSAO, 7,2)+"/"+SUBSTR(_dEMISSAO, 5,2)+"/"+SUBSTR(_dEMISSAO, 3,2) //_dEmissao   PICTURE "99/99/99"
		@nLin,013 Psay _cDOC   PicTUre "999999999"
		@NLIN,022 PSAY "-"
		@NLIN,023 PSAY _cSerie  PICTURE "XXX"
		@NLIN,028 PSAY _cCodCli PICTURE "XXXXXX"
		@NLIN,034 PSAY "-"
		@NLIN,035 PSAY _cLoja    PICTURE "99"
		@NLIN,039 PSAY _cCliente PICTURE "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
		@NLIN,075 PSAY _cEstado  PICTURE "XX"
		@nLin,081 Psay _cPedido  PICTURE "XXXXXX"
		@NLIN,094 PSAY _cSegDes   PICTURE "XX"  
		@nLin,104 Psay _cCodVen  Picture "XXXXXX"
		@nLin,111 Psay _cNomVend Picture "XXXXXXXXXXXXXXX"
		@nLin,126 Psay _nComis1  Picture "999.99"
		@nLin,139 Psay _nVlfat   Picture "@E 99,999,999.99"
		_nVltotal := _nVltotal + _nVlfat
		nLin++    //=2
		dbskip()
ENDDO
// Imprime totais
If nLin+9 > 60 //70
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 7
	@nlin, 000 psay replicate("_", 220)
	nlin++
Endif
//
@nlin, 139 psay replicate("_", 13)
nlin++
@nlin, 015 Psay "Total Geral    -->"
@nLin, 139 Psay _nVltotal Picture "@E 99,999,999.99"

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
dbclosearea( "FXR" )

Return

/*
+-------------------------------------------------------------------------+
| Funcao	 | VALPERG	| Author | George S Rodrigues   | Data | 01/04/13 |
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
*/
STATIC FUNCTION VALIDPERG()
//03/04/2013 - ok
Local aArea := GetArea()
PutSx1(cPerg,"01"	,"Emissao de 		  ?","Emissao de 		?","Emissao de 			?","MV_CH1","D",08,00,00,"G","" ,"","","","mv_par01",""		  ,""		   ,""   		,"20110101" ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"02"	,"Emissao ate 		  ?","Emissao ate 		?","Emissao ate 		?","MV_CH2","D",08,00,00,"G","" ,"","","","mv_par02",""		  ,""		   ,""   		,"20110427" ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"03"	,"N. Fiscal de 	      ?","N. Fiscal de 		?","N. Fiscal de 		?","MV_CH3","C",09,00,00,"G","" ,"","","","mv_par03",""		  ,""		   ,""   		,"        "	," "		," "		," "			,"","","","","","","","","","","","","")
PutSx1(cPerg,"04"	,"N. Fiscal ate 	  ?","N. Fiscal ate 	?","N. Fiscal ate 		?","MV_CH4","C",09,00,00,"G","" ,"","","","mv_par04",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"05"	,"Serie de 	          ?","Serie de  		?","Serie de    		?","MV_CH5","C",03,00,00,"G","" ,"","","","mv_par05",""		  ,""		   ,""   		,"        "	," "		," "		," "			,"","","","","","","","","","","","","")
PutSx1(cPerg,"06"	,"Serie ate     	  ?","Serie ate     	?","Serie ate   		?","MV_CH6","C",03,00,00,"G","" ,"","","","mv_par06",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"07"	,"Do Cliente  	      ?","Cliente de 		?","Cliente de 			?","MV_CH7","C",15,00,00,"G","" ,"","","","mv_par07",""		  ,""		   ,""   		,"        "	," "		," "		," "			,"","","","","","","","","","","","","")
PutSx1(cPerg,"08"	,"Ate o Cliente 	  ?","Cliente ate 		?","Cliente ate 		?","MV_CH8","C",15,00,00,"G","" ,"","","","mv_par08",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"09"	,"Loja 	  			  ?","Loja de 	    	?","Loja de     		?","MV_CH9","C",02,00,00,"G","" ,"","","","mv_par09",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"10"	,"Loja ate	 		  ?","Loja ate   		?","Loja ate  			?","MV_CHA","C",02,00,00,"G","" ,"","","","mv_par10",""		  ,""		   ,""   		,"   	  "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"11"	,"Vendedor de  	      ?","Vendedor de 		?","Vendedor de			?","MV_CHB","C",06,00,00,"G","" ,"","","","mv_par11",""		  ,""		   ,""   		,"        "	," "		," "		," "			,"","","","","","","","","","","","","")
PutSx1(cPerg,"12"	,"Vendedor ate 		  ?","Vendedor ate		?","Vendedor ate 		?","MV_CHC","C",06,00,00,"G","" ,"","","","mv_par12",""		  ,""		   ,""   		,"  	  " ," "		,""			,""				,"","","","","","","","","","","","","")

IF _cEmpresa = '01'
   	PutSx1(cPerg,"13","Segmento de      ?","Segmento de     	?","Segmento de   		?","MV_CHD","C",02,00,00,"G","" ,"","","","mv_par14",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
   	PutSx1(cPerg,"14","Segmento ate     ?","Segmento de     	?","Segmento de   		?","MV_CHE","C",02,00,00,"G","" ,"","","","mv_par14",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
ELSE
	PutSx1(cPerg,"13","Tipo Venda de 	?","TP Venda de  		?","TP Venda de    		?","MV_CHD","C",02,00,00,"G","" ,"","","","mv_par13",""		  ,""		   ,""   		,"        "	," "		," "		," "			,"","","","","","","","","","","","","")
	PutSx1(cPerg,"14","Tipo Venda ate 	?","TP Venda ate  	    ?","TP Venda ate   		?","MV_CHE","C",02,00,00,"G","" ,"","","","mv_par14",""		  ,""		   ,""   		,"        "	," "		," "		," "			,"","","","","","","","","","","","","")
ENDIF
PutSx1(cPerg,"15"	,"Filial            ?"," 					 "," 					 ","mv_chF","C",02,0,0,	"G","","   ","","","mv_par15"," "	  ,""		   ,""			,""			," "		," "		," "			,"","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"16"	,"Filial            ?"," 					 "," 					 ","mv_chG","C",02,0,0,	"G","","   ","","","mv_par16"," "     ,""		   ,""			,""			," "		," "		," "			,"","","","","","","","","",{""},{""},{""})

RestArea(aArea)
RETURN
