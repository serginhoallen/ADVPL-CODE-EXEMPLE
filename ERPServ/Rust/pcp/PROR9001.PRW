#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PROR9001º Autor ³George S Rodrigues     º Data ³ 04/05/11 º±±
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
*/
User Function PROR9001()
// Variaveis Locais
Local   cDesc1      := "Este programa tem como objetivo imprimir o relatorio "
Local   cDesc2      := "de Movimentação de produtos."
Local   cDesc3      := ""
Local   titulo      := ""
Local   nLin        := 80  
local _cEmpresa     := SM0->M0_CODIGO+SM0->M0_CODFIL
// Variaveis Privadas
Private Cabec1      := " "
Private Cabec2      := " "
Private nTipo       := 18
Private aReturn     := {"Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nomeprog    := "PROR9001"
Private cPerg       := "PRORPE"
Private wnrel       := "PRO9001"
Private cString     := "SD3"
Private nLastKey    := 0
Private cbTxt       := "registro(s) lido(s)"
Private nCont       := 01 
Private m_pag       := 01
private aOrd        := {}
// 
IF _cEmpresa = '0101'
	Iw_MsgBox("Empresa Rust não está configurada para este relatório !", "Atenção", "INFO")
	RETURN
Endif

ValidPerg()
Pergunte(cPerg,.F.)
//

IF MV_PAR09 = 1
	Private limite      := 220
	Private tamanho     := "G"          // MODO PAISAGEM P=80, M=132, G=220
ELSE
	Private limite      := 132
	Private tamanho     := "M"          // MODO PAISAGEM P=80, M=132, G=220
ENDIF

//
// Parametros do relatório
//
// MV_PAR01 = Data de
// MV_PAR02 = Data ate
// MV_PAR03 = Grupo de
// MV_PAR04 = GRUPO ate
// MV_PAR05 = PRODUTO DE
// MV_PAR06 = PRODUTO ATE
// MV_PAR07 = Armazem DE
// MV_PAR08 = Armazem ATE
// MV_PAR09 = Imp. Tipo
//
// Define se o relatório será Analitico ou Sintético
//
If mv_par09 = 1  // ANALITICO          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9
	//                        1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	Cabec1      := oemtoansi("Produto      Descrição                        DT Emissão  Tipo Mov  Grupo   UM  Local   Quantidade     Custo Unit.    Custo Total    Documento   2.UM     2.QTD   OP+Sequencia    ")
	//                        99.99.999XX  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  99/99/99    xxxxxxxx  xxxxx   xx  xx      999999999      999999999      999999999     xxxxxxxxxx   xx    999999999  999999999999
	Cabec2      := oemtoansi(" ")
	//                         
	titulo      := "FECHAMENTO DIÁRIO DA PRODUÇÃO - Analitico"
	
Else         // SINTETICO
	//                                 1        2         3         4         5         6         7         8         9         0         1         2         3
	//                        1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	Cabec1      := oemtoansi(" Produto      Descrição                                  Tipo Mov  Grupo  UM  Local     Quantidade   Custo Total   Custo Unit. ")
	//                         99.99.999XX  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  xxxxx     xxxx   xx  xx        999999999    999999999     9999999999
	Cabec2      := oemtoansi("")
	//
	titulo      := "FECHAMENTO DIÁRIO DA PRODUÇÃO - Sintético "
Endif
//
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
//
RptStatus({|lEnd| R10RunReport(Cabec1,Cabec2,Titulo,nLin,@lEnd) }, "Aguarde...", "Imprimindo os dados...", .T.)  //Titulo)
//
// Chama funcao que processa os dados.
//RptStatus({|lEnd| R10RunReport(@lEnd) }, "Aguarde...", "Imprimindo os dados...", .T.)
//
Return Nil
//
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
//
//Static Function R10RunReport(Cabec1,Cabec2,Titulo,nLin,lEnd)
//
Local nOrdem    := 0
Local _cQry     := ""
LOCAL _cFilial  := SM0->M0_CODFIL
LOCAL _cQTD     := _cQTDSeg := 0
LOCAL _cCTotal  := _cTotUni := 0
LOCAL _cProduto := " "
local _lCont    := .T.
//
// Filtra informações do relatório
//
IF MV_PAR09 = 1    //-- ANALITICO
	_cQry := "SELECT D3.D3_EMISSAO DT, D3.D3_TM TM, D3.D3_GRUPO GP, D3.D3_COD CD, B1.B1_DESC DC, D3.D3_UM UM, D3.D3_LOCAL LO, D3.D3_QUANT QT, D3.D3_CUSTO1 CT, "
	_cQry += "      (D3.D3_CUSTO1/(D3.D3_QUANT+D3.D3_PERDA)) CTU, D3.D3_OP OP, D3.D3_DOC DOC, D3.D3_SEGUM UMS, D3.D3_QTSEGUM QTS, D3.D3_ITEM IT, D3.D3_TRT TR, "
	_cQry += "       D3.D3_LOTECTL LT, D3.D3_NUMLOTE NT "
	_cQry += "FROM " + retsqlname("SD3") + ' D3 INNER JOIN ' + retsqlname("SB1") + " B1 ON D3_COD = B1_COD AND D3_ESTORNO <> 'S' " 
	_cQry += " AND D3.D_E_L_E_T_ <> '*' AND B1.D_E_L_E_T_ <> '*' "
	_cQry += "WHERE D3.D3_EMISSAO BETWEEN '" + DTOS(MV_PAR01) + "'  AND '" + DTOS(MV_PAR02) + "'  AND "
	_cQry += "	    D3.D3_GRUPO BETWEEN '" + (MV_PAR03) + "'  AND '" + (MV_PAR04) + "'  AND "
	_cQry += "	    D3.D3_COD BETWEEN '" + (MV_PAR05) + "'  AND '" + (MV_PAR06) + "'  AND "   
	_cQry += "      D3.D3_TM = '001' AND  D3.D3_CF = 'PR0' AND"
	_cQry += "      D3.D3_LOCAL BETWEEN '" + (MV_PAR07) + "' AND '" + (MV_PAR07) + "'
	_cQry += "ORDER BY D3.D3_COD, D3.D3_EMISSAO"
ELSE  // SINTETICO
	_cQry := "SELECT DISTINCT D3.D3_COD CD, B1.B1_DESC DC, D3.D3_TM TM, D3.D3_GRUPO GP, D3.D3_UM UM, D3.D3_LOCAL LO, SUM(D3.D3_QUANT)QT, SUM(D3.D3_CUSTO1)CT  "
	_cQry += "FROM " + retsqlname("SD3") + ' D3 INNER JOIN ' + retsqlname("SB1") + " B1 ON D3_COD = B1_COD AND D3_ESTORNO <> 'S' AND
	_cQry += " D3.D_E_L_E_T_ <> '*' AND B1.D_E_L_E_T_ <> '*' "
	_cQry += "WHERE D3.D3_EMISSAO BETWEEN '" + DTOS(MV_PAR01) + "'  AND '" + DTOS(MV_PAR02) + "'  AND "
	_cQry += "	  D3.D3_GRUPO BETWEEN '" + (MV_PAR03) + "'  AND '" + (MV_PAR04) + "'  AND "
	_cQry += "	  D3.D3_COD BETWEEN '" + (MV_PAR05) + "'  AND '" + (MV_PAR06) + "'  AND "  
	_cQry += "    D3.D3_TM = '001' AND  D3.D3_CF = 'PR0' AND "
	_cQry += "    D3.D3_LOCAL BETWEEN '" + (MV_PAR07) + "' AND '" + (MV_PAR08) + "'
	_cQry += "GROUP BY D3.D3_COD, B1.B1_DESC, D3.D3_TM, D3.D3_GRUPO, D3.D3_UM, D3.D3_LOCAL "
	_cQry += "ORDER BY D3.D3_COD"
ENDIF
//
dbUseArea( .T., "TOPCONN", TcGenQry(,,_cQry), "FXP", .F., .T.)
dbEval( { || nCont := nCont + 1 })
SetRegua(nCont)
//
// posiciono no primeiro registro
//
FXP->(dbGotop())
//
//inicializo os totalizadores
//
_cCodPro := FXP->CD
If mv_par09 = 1  // analitico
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
		If nLin >= 62
			   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 7
		   //	@nlin, 000 psay replicate("_", 220)
			nlin++
		Endif
		//
		_dEMISSAO   := FXP->DT
		_cTIPOM     := FXP->TM
		_cGrupo     := FXP->GP
		_cCodPro    := FXP->CD
		_cDescr     := FXP->DC
		_cUm        := FXP->UM
		_cLocal     := FXP->LO
		_nQtdpri    := FXP->QT
		_nCusto1    := FXP->CT
		_nCustoU    := FXP->CTU
		_cOP        := FXP->OP
		_cDOC       := FXP->DOC
		_nQtdseg    := FXP->QTS
		_cUniseg    := FXP->UMS
		_nQtdseg    := FXP->QTS
		_cItem      := FXP->IT
		_cSequen    := FXP->TR
		_cLote      := FXP->LT
		_cNumlot    := FXP->NT
		//         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2         3
		//12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		//Produto      Descrição                        DT Emissão  Tipo Mov  Grupo  UM  Local  Quantidade   Custo Unit.    Custo Total   Documento   2.UM  2.QTD       OP+Sequencia    ")
       	//99.99.999XX  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  99/99/99    xxxxxxxx  xxxxx  xx  xx     999999999    999999999      999999999    xxxxxxxxxx   xx    999999999   999999999999		//             123456789012345678901234567890
		//
		@nLin,001 Psay _cCodPro PICTURE "@E 99.99.999XX"
		@nLin,014 Psay _cDescr  PICTURE "XXXXXXXXXXXXXXXXXXXXXXXXXXXX"
		@NLIN,047 PSAY SUBSTR(_dEMISSAO, 7,2)+"/"+SUBSTR(_dEMISSAO, 5,2)+"/"+SUBSTR(_dEMISSAO, 3,2) 
		@NLIN,060 PSAY _cTIPOM  PICTURE "XXX"
		@NLIN,069 PSAY _cGrupo  PICTURE "XXXX"
		@nLin,076 Psay _cUm     PICTURE "XX"
		@nLin,081 Psay _cLocal  Picture "XX"
		@nLin,087 Psay _nQtdpri PICTURE "@E 99999999.99"  
		@nLin,100 Psay _nCustoU Picture "@E 999,999,999.99"
		@nLin,115 Psay _nCusto1 Picture "@E 999,999,999.99"
		@nLin,133 Psay _cDOC    Picture "@!" 
		@nLin,146 Psay _cUniseg Picture "@!" 
		@nLin,148 Psay _nQtdseg Picture "@E 99999999.99" 
    	@nLin,162 Psay _cOP     Picture "@9" 
    	/*
	   	@nLin,136 Psay _cItem   Picture "@!"
		@nLin,142 Psay _cSequen Picture "@!"
		@nLin,145 Psay _cLote   Picture "@!"
		@nLin,153 Psay _cNumlot Picture "@!" 
	
		_cQTD    := _cQTD + _nQtdpri
		_cTotUni := _cTotUni + _nCustoU   
		_cQTDSeg := _cQTDSeg + _nQtdseg
		_cCTotal := _cCTotal + _nCusto1
		*/
		nLin++
		dbskip()
		
	ENDDO
Else // sintetico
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
		If nLin >= 65
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 7
		 //	@nlin, 000 psay replicate("_", 132)
			nlin++
		Endif
		//
		_cCodPro 	:= FXP->CD
		_cDescr     := FXP->DC
		_cTIPOM     := FXP->TM
		_cGrupo     := FXP->GP
		_cUm        := FXP->UM
		_cLocal     := FXP->LO
		_nQtdpri    := FXP->QT
		_nCusto1    := FXP->CT
		//         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
		//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	    //Produto      Descrição                                         Tp_Mov  Grupo  UM  Local     Quantidade    Custo Total  ")
		//99.99.999XX  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx    XXXX   XXXX  XX     XX  99,999,999.99  99,999,999.99  
											 
		@nLin,001 	Psay _cCodPro   Picture "XXXXXXXXXXX"
		@nLin,014 	Psay _cDescr    PicTUre "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
		@nLin,062	Psay _cTIPOM    Picture "XXX"
		@nLin,067	Psay _cGrupo    PICTURE "XXXX"
		@nLin,074	Psay _cUm   	Picture "XX"
		@nLin,080	Psay _cLocal    PICTURE "XX"
		@nLin,084	Psay _nQtdpri   Picture "@E 99,999,999.99"
		@nLin,099	Psay _nCusto1   Picture "@E 99,999,999.99"
  		@nLin,113	Psay (_nCusto1/_nQtdpri) Picture "@E 99,999,999.99"
		nLin++
		//
		dbskip()
		//
	ENDDO
Endif
// Imprime totais
If nLin >= 65//74
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 9
	if mv_par09 = 1
		@nlin, 000 psay replicate("_", 220)
	else
		@nlin, 000 psay replicate("_", 132)
	endif
	nlin++
Endif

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
dbclosearea( "FXP" )

Return .T.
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
PutSx1(cPerg,"01"	,"Data de 		  ?","Data de 		?","Data de		 ?","mv_ch1"	,"D",08,00,00,"G","" ,"","","","mv_par01",""		  ,""		   ,""   		,"20110101" ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"02"	,"Data ate 		  ?","Data ate 		?","Data ate	 ?","mv_ch2"	,"D",08,00,00,"G","" ,"","","","mv_par02",""		  ,""		   ,""   		,"20110427" ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"03"	,"Grupo de 		  ?","Grupo de 		?","Grupo de	 ?","mv_ch3"	,"C",15,00,00,"G","" ,"","","","mv_par03",""		  ,""		   ,""   		,"   	  "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"04"	,"Grupo ate 	  ?","Grupo ate 	?","Grupo ate 	 ?","mv_ch4"	,"C",15,00,00,"G","" ,"","","","mv_par04",""		  ,""		   ,""   		,"  	  " ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"05"	,"Produto de 	  ?","Produto de 	?","produto de 	 ?","mv_ch5"	,"C",15,00,00,"G","" ,"","","","mv_par05",""		  ,""		   ,""   		,"   	  "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"06"	,"Produto ate 	  ?","Produto ate 	?","Produto ate  ?","mv_ch6"	,"C",15,00,00,"G","" ,"","","","mv_par06",""		  ,""		   ,""   		,"  	  " ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"07"	,"Armazem de	  ?","Armazem de	?","Armazem de	 ?","mv_ch7"	,"C",02,00,00,"G","" ,"","","","mv_par07",""		  ,""		   ,""   		,"   	  "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"08"	,"Armazem até 	  ?","Armazem até 	?","Armazem até	 ?","mv_ch8"	,"C",02,00,00,"G","" ,"","","","mv_par08",""		  ,""		   ,""   		,"  	  " ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"09"	,"Imp. Tipo       ?","Imp. Tipo 	?","Imp. Tipo 	 ?","mv_ch9"	,"N",01,00,01,"C","" ,"","","","mv_par09","Analitico","Analitico","Analitico"	,""			,"Sintetico","Sintetico","Sintetico"	,"","","","","","","","","","","","","")

RestArea(aArea)
RETURN