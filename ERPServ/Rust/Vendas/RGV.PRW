#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RGVen    º Autor ³George S Rodrigues     º Data ³ 03/07/13 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlerado   ³                                          º Data ³          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ RELATORIO Gerencial de Vendas                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteração ³     														  º±±
±±º          ³ 							                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PROTHEUS10 - RESINAR                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function RGVEN()
// Variaveis Locais
Local   cDesc1      := "Este programa tem como objetivo imprimir o relatorio "
Local   cDesc2      := "de Vendas "
Local   cDesc3      := ""
Local   titulo      := ""
Local   nLin        := 70
Public _cEmpresa     := SM0->M0_CODIGO
// Variaveis Privadas
Private Cabec1      := ""
Private Cabec2      := ""
Private nTipo       := 18
Private aReturn     := {"Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nomeprog    := "RGVEN"
Private cPerg       := "RGVEN"
Private wnrel       := "RGVEN"
Private cString     := "SC5"
Private nLastKey    := 0
Private cbTxt       := "Registro(s) Lido(s)"
Private nCont       := 01
Private m_pag       := 01
private aOrd        := {}
//
ValidPerg()
Pergunte(cPerg,.F.)
//
Private limite      := 220
Private tamanho     := "G"          // MODO PAISAGEM P=80, M=132, G=220
//
// Parametros do relatório
//
// MV_PAR001 = EMISSAO DE
// MV_PAR002 = EMISSAO ATE
// MV_PAR003 = CLIENTE DE
// MV_PAR004 = LOJA DE
// MV_PAR005 = CLIENTE ATE
// MV_PAR006 = LOJA ATE
// MV_PAR007 = TIPO VENDA DE
// MV_PAR008 = TIPO VENDA ATE
// MV_PAR009 = VENDEDOR DE
// MV_PAR010 = VENDEDOR ATE

//                        1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Cabec1      := oemtoansi(" Emissao   N.Pedido    Cliente+Lj    Razão Social                       Estado  Seg_Dest   Tp_Vend   Cod_Vend   Vendedor 1             %Comissao     Valor s/IPI       Valor IPI        Vl c/IPI  ")
// Emissao   N.Pedido    Cliente+Lj    Razão Social                       Estado  Seg_Dest   Tp_Vend   Cod_Vend   Vendedor 1             %Comissao     Valor s/IPI       Valor IPI        Vl c/IPI
//99/99/99     999999     999999-99    XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX      XX       XX         XX      XXXXXX    XXXXXXXXXXXXXXXXXXXX        XXXX   99,999,999.99   99,999,999.99   99,999,999.99
Cabec2      := ''
titulo      := "Relatorio Gerencial de Vendas"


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
// Chama funcao que processa os dados.
//IF _cEmpresa <> '01'
    RptStatus({|lEnd| R10RunReport(Cabec1,Cabec2,Titulo,nLin,@lEnd) }, "Aguarde...", "Imprimindo os dados...", .T.)  //Titulo)
//ELSE
//    Iw_MsgBox("Empresa não está configurada para este relatório !", "Atenção", "INFO")
//Endif
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma R10RunReportºAutor  ³Microsiga           º Data ³  01/04/13   º±±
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

Local nOrdem     := 0
LOCAL _cPedido   := " "
Local _cQry      := " "
LOCAL _cFilial   := SM0->M0_CODFIL
LOCAL _dEmissao  := " "
LOCAL _cPedido   := " "
LOCAL _cCodCli   := " "
LOCAL _cLoja     := " "
LOCAL _cCliente  := " "
LOCAL _cEst      := " "
LOCAL _cSegDes   := " "
LOCAL _cTpVen    := " "
LOCAL _cCodVen1  := " "
LOCAL _cNomVen1  := " "
LOCAL _nComis1   := " "
LOCAL _cIPI      := "S"
LOCAL _nVlTPIPI  := 0
LOCAL _nVlTotal  := 0
local _nVlProd   := _nVlIpi  := 0
LOCAL _nTotG     := _nTotGIP := 0
local _lcont     := .T.
//
// Filtra informações do relatório
// Principal
//
_cQry := "SELECT C5.C5_EMISSAO DTA, C5.C5_NUM PED, C5.C5_CLIENTE COD, C5.C5_LOJACLI LJA, "
_cQry += " A1.A1_NOME NOC, A1.A1_EST EST, "
IF _cEmpresa <> '01'
	_cQry += " C5.C5_XTPVEND TIP, "
ENDIF
IF _cEmpresa <> '04'
	_cQry += " C5.C5_XSEGDES SEGDES, "
ENDIF
_cQry += " C5.C5_VEND1 CDV, C5.C5_COMIS1 COM, "
_cQry += " A3.A3_NREDUZ NOV "
_cQry += "FROM " + retsqlname("SC5") + " C5 "

_cQry += " JOIN " + retsqlname("SA1") +" A1 "
_cQry += " ON A1.A1_FILIAL = '"+xFilial("SA1")+"' "
_cQry += " AND A1.A1_COD = C5.C5_CLIENTE"
_cQry += " AND A1.A1_LOJA = C5.C5_LOJACLI"
_cQry += " AND A1.D_E_L_E_T_<> '*' "

_cQry += " JOIN " + retsqlname("SA3") + " A3 "
_cQry += " ON A3.A3_FILIAL = '"+xFilial("SA3")+"' "
_cQry += " AND A3.A3_COD = C5.C5_VEND1 "
_cQry += " AND A3.D_E_L_E_T_ <> '*' "

_cQry += "WHERE C5.C5_FILIAL = '" + _cFilial + "' AND "
_cQry += " C5.C5_EMISSAO BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "' AND "
_cQry += " C5.C5_CLIENTE BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' AND "
_cQry += " C5.C5_LOJACLI BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND "
IF _cEmpresa <> '01'
	_cQry += " C5.C5_XTPVEND BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' AND "
ENDIF
_cQry += " C5.C5_VEND1 BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "' "
_cQry += " AND C5.D_E_L_E_T_<> '*' "
_cQry += " ORDER BY  C5.C5_NUM, C5.C5_EMISSAO"
//
dbUseArea( .T., "TOPCONN", TcGenQry(,,_cQry), "RGV0", .F., .T.) 
dbEval( { || nCont := nCont + 1 })
SetRegua(nCont)
//
// posiciono no primeiro registro
//
RGV0->(dbGotop())
_cQry := " "
//
While !Eof()
	// Verifico qual a empresa
	IF _cEmpresa <> '01'
		WHILE _lcont = .T. .AND. !EOF()
			IF RGV0->TIP = "OU" .OR. RGV0->TIP = "RP"
				DBSKIP()
				_lcont := .T.
			ELSE
				_lcont  := .F.
				_cTpVen := RGV0->TIP
			Endif  //ELSE
		Enddo
	ENDIF 
	_lcont := .T.
	_cPedido := RGV0->PED
	//
	// Dados da primeira query
	//
	_dEmissao := RGV0->DTA
	_cPedido  := RGV0->PED
	_cCodCli  := RGV0->COD
	_cLoja    := RGV0->LJA
	_cCliente := RGV0->NOC

	IF _cEmpresa <> '01'    // SE NÃO FOR A RUST
	_cTpVen   := RGV0->TIP
	Endif
	
	IF _cEmpresa <> '04'    // SE NÃO FOR A ANANSE
		_cSegDes  := RGV0->SEGDES
	ENDIF
	_cEst     := RGV0->EST
	_cCodVen1 := RGV0->CDV
	_cNomVen1 := RGV0->NOV
	_nComis   := RGV0->COM
	//
	// Query secundária, com base no pedido da query primária
	//
	_cQry := "SELECT C6.C6_NUM PED, C6.C6_ITEM ITE, C6.C6_PRODUTO PRO, B1.B1_IPI IPI, "
	_cQry += " C6.C6_VALOR VLP, (C6.C6_VALOR * (B1_IPI/100)) VLIPI, "
	_cQry += " C6.C6_TES TES, F4_IPI SIPI, F4_ICM SICM, F4_TEXTO TXT "   //          -- F4_TEXTO = 'VENDAS', F4_IPI=F4_ICM = 'S ou N'
	_cQry += "FROM " + retsqlname("SC6") + " C6 JOIN " + retsqlname("SB1") + " B1 ON C6.C6_PRODUTO = B1.B1_COD AND C6.D_E_L_E_T_<> '*' AND B1.D_E_L_E_T_<> '*' "
	_cQry += " JOIN " + retsqlname("SF4") + " F4 ON C6.C6_TES = F4.F4_CODIGO  AND F4.F4_FILIAL = '" + _cFilial + "' AND F4.D_E_L_E_T_<> '*' "
	_cQry += "WHERE C6_BLQ = ' ' AND C6.C6_NUM = '" + _cPedido + "'
	//
	dbUseArea( .T., "TOPCONN", TcGenQry(,,_cQry), "RGV1", .F., .T.)
	dbEval( { || nCont := nCont + 1 })
	SetRegua(nCont)
	RGV1->(dbGotop())
	//
	// Calculo os impostos
	//
	While !Eof()
		// VALOR TOTAL DO PRODUTO POR PEDIDO
		_nVlProd := _nVlProd + RGV1->VLP
		// VALOR TOTAL DO IPI POR PEDIDO
		IF _cIPI = RGV1->SIPI
			_nVlIpi  := _nVlIpi  + RGV1->VLIPI
		ELSE
			_nVlIpi  := _nVlIpi
		ENDIF
		DBSKIP()
	ENDDO
	// TOTAL DO VALOR DO PRODUTO + IPI
	_nVlTPIPI := _nVlProd + _nVlIpi
	//
	dbCloseArea( "RGV1" )
	_cQRY := " "
	dbSelectArea("RGV0")
	//
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//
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
	//
	//         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
	//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	//Emissao    N.Pedido    Cliente+Lj    Razão Social                       Estado  Seg_Dest   Tp_Vend   Cod_Vend   Vendedor 1             %Comissao     Valor s/IPI       Valor IPI        Vl c/IPI
	//99/99/99     999999     999999-99    XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX      XX       XX         XX      XXXXXX    XXXXXXXXXXXXXXXXXXXX        XXXX   99,999,999.99   99,999,999.99   99,999,999.99
	//
	@nLin,000 Psay SUBSTR(_dEMISSAO, 7,2)+"/"+SUBSTR(_dEMISSAO, 5,2)+"/"+SUBSTR(_dEMISSAO, 3,2) //_dEmissao   PICTURE "99/99/99"
	@nLin,014 Psay _cPedido  PICTURE "XXXXXX"
	@NLIN,024 PSAY _cCodCli  PICTURE "XXXXXX"
	@NLIN,030 PSAY "-"
	@NLIN,031 PSAY _cLoja    PICTURE "XX"
	@NLIN,037 PSAY _cCliente PICTURE "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
	@NLIN,075 PSAY _cEst     PICTURE "XX"
	@NLIN,084 PSAY _cSegDes  PICTURE "XX"
	@NLIN,095 PSAY _cTpVen   PICTURE "XX"
	@NLIN,104 PSAY _cCodVen1 PICTURE "XXXXXX"
	@NLIN,112 PSAY _cNomVen1 PICTURE "XXXXXXXXXXXXXXXXXXXX"
	@nLin,138 Psay _nComis   PICTURE "999.99"
	@nLin,147 Psay _nVlProd  PICTURE "@E 99,999,999.99"
	@nLin,163 Psay _nVlIpi   PICTURE "@E 99,999,999.99"
	@nLin,179 Psay _nVlTPIPI PICTURE "@E 99,999,999.99"
	//
	// TOTALIZADORES
	//
	_nTotG     := _nTotG    + _nVlProd
	_nTotGIP   := _nTotGIP  + _nVlIpi
	_nVlTotal  := _nVlTotal + _nVlTPIPI
	//
	nLin++
	_nVlProd := _nVlIpi := _nVlTPIPI := 0
	dbskip()
	//
	//	ENDIF
ENDDO
// Imprime totais
If nLin+9 > 60 //70
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 7
	@nlin, 000 psay replicate("_", 220)
	nlin++
Endif
//
@nlin, 127 psay replicate("_", 65)
nlin++
@nlin, 107 Psay "Total Geral    -->"
@nLin, 147 Psay _nTotG    PICTURE "@E 99,999,999.99"
@nLin, 163 Psay _nTotGIP  PICTURE "@E 99,999,999.99"
@nLin, 179 Psay _nVlTotal Picture "@E 99,999,999.99"
//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//
SET DEVICE TO SCREEN
//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif
//
MS_FLUSH()
dbCloseArea( "RGV0" )
//dbCloseArea( "RGV1" )
//
Return

/*
+-------------------------------------------------------------------------+
| Funcao	 | VALPERG	| Author | George S Rodrigues   | Data | 01/07/13 |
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

Local aArea := GetArea()
PutSx1(cPerg,"01"	,"Emissao de 		  ?","Emissao de 		?","Emissao de 			?","MV_CH1","D",08,00,00,"G","" ,"","","","mv_par01",""		  ,""		   ,""   		,"20110101" ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"02"	,"Emissao ate 		  ?","Emissao ate 		?","Emissao ate 		?","MV_CH2","D",08,00,00,"G","" ,"","","","mv_par02",""		  ,""		   ,""   		,"20110427" ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"03"	,"Do Cliente  	      ?","Cliente de 		?","Cliente de 			?","MV_CH3","C",06,00,00,"G","" ,"","","","mv_par03",""		  ,""		   ,""   		,"        "	," "		," "		," "			,"","","","","","","","","","","","","")
PutSx1(cPerg,"04"	,"Ate o Cliente 	  ?","Cliente ate 		?","Cliente ate 		?","MV_CH4","C",06,00,00,"G","" ,"","","","mv_par04",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"05"	,"Loja 	  			  ?","Loja de 	    	?","Loja de     		?","MV_CH5","C",02,00,00,"G","" ,"","","","mv_par05",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"06"	,"Loja ate	 		  ?","Loja ate   		?","Loja ate  			?","MV_CH6","C",02,00,00,"G","" ,"","","","mv_par06",""		  ,""		   ,""   		,"   	  "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"07"	,"Tipo Venda de 	  ?","TP Venda de  		?","TP Venda de    		?","MV_CH7","C",02,00,00,"G","" ,"","","","mv_par07",""		  ,""		   ,""   		,"        "	," "		," "		," "			,"","","","","","","","","","","","","")
PutSx1(cPerg,"08"	,"Tipo Venda ate      ?","TP Venda ate     	?","TP Venda ate   		?","MV_CH8","C",02,00,00,"G","" ,"","","","mv_par08",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"09"	,"Vendedor de  	      ?","Vendedor de 		?","Vendedor de			?","MV_CH9","C",06,00,00,"G","" ,"","","","mv_par09",""		  ,""		   ,""   		,"        "	," "		," "		," "			,"","","","","","","","","","","","","")
PutSx1(cPerg,"10"	,"Vendedor ate 		  ?","Vendedor ate		?","Vendedor ate 		?","MV_CHA","C",06,00,00,"G","" ,"","","","mv_par10",""		  ,""		   ,""   		,"  	  " ," "		,""			,""				,"","","","","","","","","","","","","")

RestArea(aArea)
RETURN
