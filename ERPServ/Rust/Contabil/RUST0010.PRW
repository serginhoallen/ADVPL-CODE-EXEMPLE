#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณ RUST0010 บ Autor ณGeorge S Rodrigues     บ Data ณ 22/11/13 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบAlerado   ณ                                          บ Data ณ          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ RELATORIO DE DESONERAวรO DA FOLHA                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAltera็ใo ณ     														  บฑฑ
ฑฑบ          ณ 							                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PROTHEUS10 - RESINAR                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function RU0010()
// Variaveis Locais
Local   cDesc1      := "Este programa tem como objetivo imprimir o relatorio "
Local   cDesc2      := "de Desonera็ใo da folha de pagamento."
Local   cDesc3      := ""
Local   titulo      := ""
Local   nLin        := 80
LOCAL   cCab1       := ""
local   cCab2       := cTitu  := "" 
// Variaveis Privadas
Private Cabec1      := ""
Private Cabec2      := ""
Private nTipo       := 18
Private aReturn     := {"Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nomeprog    := "RU0010"
Private cPerg       := "RU0010"
Private wnrel       := ""
Private cString     := "SFT"   // DESONERAวรO
Private nLastKey    := 0
Private cbTxt       := "Registro(s) lido(s)"
Private nCont       := 01
Private m_pag       := 01
private aOrd        := {}   

ValidPerg()
Pergunte(cPerg,.F.)

Private limite      := 132
Private tamanho     := "M"          // MODO PAISAGEM P=80, M=132, G=220

//
// Parametros do relat๓rio
//
// MV_PAR01 = DATA DE
// MV_PAR02 = DATA ATE
// MV_PAR03 = NCM DE
// MV_PAR04 = NCM DE

// Define se o relat๓rio serแ Analitico ou Sint้tico

If mv_par05 = 1  // ANALITICO
	//                   1        2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9
	//                   1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	cCab1 := oemtoansi("DATA EMISSAO         NCM     DOC-SERIE          VALOR            IPI        SUBTRIB       REC.BRUTA")
	cCab2 := ''
	// 				       99/99/9999   99999999   000005307-3   9999999999   9999999999   9999999999   9999999999"
	ctitu := "DESONERAวรO DA FOLHA - Analitico"
	//
ELSE
	cCab1 := "Periodo: "+substr(dtos(mv_par01),7,2) + "/" +substr(dtos(mv_par01),5,2) + "/" + substr(dtos(mv_par01),1,4)+" a " + substr(dtos(mv_par02),7,2) + "/" +substr(dtos(mv_par02),5,2) + "/" + substr(dtos(mv_par02),1,4) 
    cCab2 := oemtoansi("        NCM           VALOR            IPI        SUBTRIB         REC.BRUTA") 
	cTitu := "DESONERAวรO DA FOLHA - Analitico"
	//
ENDIF 

Cabec1 := cCab1
Cabec2 := cCab2 
titulo := cTitu		      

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
//+--------------------
//| Se teclar ESC, sair
//+--------------------
If nLastKey == 27
	Return
Endif
//
SetDefault(aReturn,cString)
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
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|lEnd| R10RunReport(Cabec1,Cabec2,Titulo,nLin,@lEnd) }, "Aguarde...", "Imprimindo os dados...", .T.)  //Titulo)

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
//
Local nOrdem    := 0
Local _cQry     := ""
Local _cQry1    := ""
LOCAL _cFilial  := SM0->M0_CODFIL
local _nTotal   := 0  
Local _nTVLNF   := _nTIPI  := _nTICMR := 0 
//
// Filtra informa็๕es do relat๓rio
//  1 QUERY DEVOLUCAO - ENTRADA
//
// DROPA A VIEW xDES
//
_cQry := "DROP VIEW xDES"
TCSQLExec(_cQry)
//
// CIRA A VIEW PROD
//
_cQry := "CREATE VIEW xDES(DT_EMISSAO, NCM, NF,SERIE, TES, CFOP, VLNF, IPI, ICMRET, RECBRUTA) AS "
_cQry += "SELECT FT_EMISSAO DT_EMISSAO, FT_POSIPI NCM, FT_NFISCAL, FT_SERIE, D2_TES, D2_CF, FT_VALCONT, "
_cQry += "       FT_VALIPI IPI, FT_ICMSRET ICMRET, (FT_VALCONT - FT_VALIPI - FT_ICMSRET) RECBRUTA "
_cQry += "FROM " + retsqlname("SFT") + ' FT, ' + retsqlname("SD2") + " D2 "
_cQry += "WHERE  FT_EMISSAO BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "' AND "
_cQry += "       FT_DTCANC = '' AND FT_FILIAL = D2_FILIAL AND "
_cQry += "       FT_NFISCAL = D2_DOC AND FT_SERIE = D2_SERIE AND "
_cQry += "       FT_PRODUTO = D2_COD AND FT_ITEM = D2_ITEM AND "
_cQry += "       FT_POSIPI BETWEEN '" + MV_PAR03 + " ' AND '" + MV_PAR04 + "' AND "
_cQry += "       FT.D_E_L_E_T_ <> '*' AND D2.D_E_L_E_T_ <> '*' "
//
TCSQLExec(_cQry)
//
// QUERY UTILIZADA
//
IF MV_PAR05 = 1
	_cQry1 := "SELECT DT_EMISSAO, NCM, NF, SERIE, VLNF, IPI, ICMRET, RECBRUTA "
	_cQry1 += "FROM xDES, " + retsqlname("SF4")
	If SM0->M0_CODIGO <> "04"
	   _cQry1 += " WHERE TES = F4_CODIGO AND F4_DUPLIC = 'S' AND F4_FILIAL = '01' AND (CFOP <> '5201' AND CFOP <> '6201') "
    ELSE
       _cQry1 += " WHERE TES = F4_CODIGO AND F4_DUPLIC = 'S' AND F4_FILIAL = ' ' AND (CFOP <> '5201' AND CFOP <> '6201') "
    ENDIF
	_cQry1 += "ORDER BY NF "

ELSE
	_cQry1 := "SELECT NCM, SUM(VLNF) VLNF, SUM(IPI) IPI, SUM(ICMRET) ICMRET, SUM(RECBRUTA) RECBRUTA "
	_cQry1 += "FROM xDES, " + retsqlname("SF4")
	If SM0->M0_CODIGO <> "04"	
	   _cQry1 += " WHERE TES = F4_CODIGO AND F4_DUPLIC = 'S' AND F4_FILIAL = '01' AND (CFOP <> '5201' AND CFOP <> '6201')"     
	  ELSE
       _cQry1 += " WHERE TES = F4_CODIGO AND F4_DUPLIC = 'S' AND F4_FILIAL = '  ' AND (CFOP <> '5201' AND CFOP <> '6201')"     
    ENDIF
	_cQry1 += "GROUP BY NCM"
ENDIF
//
dbUseArea( .T., "TOPCONN", TcGenQry(,,_cQry1), "DESx", .F., .T.)
dbEval( { || nCont := nCont + 1 })
SetRegua(nCont)
//
// posiciono no primeiro registro
//
DESx->(dbGotop())
//
//inicializo os totalizadores
//
While !Eof()
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica o cancelamento pelo usuario...                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lEnd
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	//DT_EMISSAO, NCM, NF, SERIE, VLNF, IPI, ICMRET, RECBRUTA
	IF MV_PAR05 = 1
		_dDATA      := DESx->DT_EMISSAO
		_cNCM       := DESx->NCM
		_cNF     	:= DESx->NF
		_cSERIE  	:= DESx->SERIE
		_nVLNF  	:= DESx->VLNF
		_nIPI   	:= DESx->IPI
		_nICMRET   	:= DESx->ICMRET
		_nRECBRUTA 	:= DESx->RECBRUTA
	ELSE
		_cNCM       := DESx->NCM
		_nVLNF  	:= DESx->VLNF
		_nIPI   	:= DESx->IPI
		_nICMRET   	:= DESx->ICMRET
		_nRECBRUTA 	:= DESx->RECBRUTA
		
	ENDIF
	//         1         2         3         4         5         6         7         8         9         0         1         2
	//12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345
	//DATA EMISSAO        NCM     DOC-SERIE        VALOR          IPI      SUBTRIB    REC.BRUTA
	//  99/99/9999   99999999   000005307-3   9999999999   9999999999   9999999999   9999999999"
	//
	IF nLin > 70
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
	//
	IF MV_PAR05 = 1
		@nLin,003 	Psay SUBSTR(_dDATA, 7,2)+"/"+SUBSTR(_dDATA, 5,2)+"/"+SUBSTR(_dDATA, 3,2)
		@nLin,016 	Psay _cNCM      PicTUre "XXXXXXXXX"
		@NLIN,027   PSAY _cNF+"-"+_cSERIE
		@NLIN,041   PSAY _nVLNF     PICTURE "@E 9,999,999.99"
		@nLin,056   Psay _nIPI      PICTURE "@E 9,999,999.99"
		@nLin,071	Psay _nICMRET   Picture "@E 9,999,999.99"
		@nLin,087	Psay _nRECBRUTA PICTURE "@E 9,999,999.99"
	    _nTVLNF := _nTVLNF + _nVLNF
	    _nTIPI  := _nTIPI  + _nIPI
	    _nTICMR := _nTICMR + _nICMRET
		_nTotal := _ntotal + _nRECBRUTA
		nLin++
	ELSE
		@NLIN,003   PSAY _cNCM      PICTURE "XXXXXXXXX"
		@NLIN,015   PSAY _nVLNF     PICTURE "@E 9,999,999.99"
		@nLin,030	Psay _nIPI      PICTURE "@E 9,999,999.99"
		@nLin,045	Psay _nICMRET   Picture "@E 9,999,999.99"
		@nLin,063	Psay _nRECBRUTA PICTURE "@E 9,999,999.99"
		_nTVLNF := _nTVLNF + _nVLNF
	    _nTIPI  := _nTIPI  + _nIPI
	    _nTICMR := _nTICMR + _nICMRET
		_nTotal := _ntotal + _nRECBRUTA
		nLin++
	ENDIF
	//
	dbskip()
	//
ENDDO

// Imprime totais
If nLin+9 > 75
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 9
	@nlin, 000 psay replicate("_", 132)
	nlin++
Endif
//
IF MV_PAR05 = 1
	@nlin,010   Psay "Total Geral   ---------------------------------------------------------------------------"
	nlin++ 
	@NLIN,041   PSAY _nTVLNF  PICTURE "@E 9,999,999.99"
  	@nLin,056	Psay _nTIPI   PICTURE "@E 9,999,999.99"
  	@nLin,071	Psay _nTICMR  Picture "@E 9,999,999.99"
 	@nLin,086	Psay _nTotal  Picture "@E 99,999,999.99"
ELSE                                                                                                    
	@nlin,005   Psay "Total Geral   --------------------------------------------------------"
	nlin++
	@NLIN,015   PSAY _nTVLNF  PICTURE "@E 9,999,999.99"
	@nLin,030	Psay _nTIPI   PICTURE "@E 9,999,999.99"
	@nLin,045	Psay _nTICMR  Picture "@E 9,999,999.99" 
	@nLin,062	Psay _nTotal  Picture "@E 99,999,999.99"
ENDIF
*/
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
FT_PFLUSH()
MS_FLUSH()
// FECHO TODAS AS มREAS DE TRABALHO.
_cQry := "DROP VIEW xDES"   

TCSQLExec(_cQry)
DBCLOSEAREA( "DESx" )

Return

/*/
+-------------------------------------------------------------------------+
| Funcao	 | VALPERG	| Author | George S Rodrigues   | Data | 23.08.05 |
|------------|------------------------------------------------------------|
| Descricao  | Verifica a exist๊ncia das perguntas criando-as caso seja   |
| 		     | necessแrio 												  |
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

PutSx1(cPerg,"01","DATA de:   " 	," "," ","mv_ch1","D",15,0,0,"G","naovazio()",""   ,"","","mv_par01",""			,""			,""			,"",""			,""			,""			,"","","","","","","","","",{"Informe Periodo Inicial"}    ,"","","")
PutSx1(cPerg,"02","DATA at้:  " 	," "," ","mv_ch2","D",15,0,0,"G","naovazio()",""   ,"","","mv_par02",""			,""			,""			,"",""			,""			,""			,"","","","","","","","","",{"Informe Periodo Final"}      ,"","","")
PutSx1(cPerg,"03","NCM de     " 	," "," ","mv_ch3","C",09,0,0,"G",""          ,"XXX","","","mv_par03",""			,""			,""			,"",""			,""			,""			,"","","","","","","","","",{"Informe a ONU"}   	       ,"","","")
PutSx1(cPerg,"04","NCM at้    " 	," "," ","mv_ch4","C",09,0,0,"G",""          ,"XXX","","","mv_par04",""			,""			,""			,"",""			,""			,""			,"","","","","","","","","",{"Informe a ONU"}   	       ,"","","")
PutSx1(cPerg,"05","TIPO RELATำRIO:" ," "," ","mv_ch5","N",01,0,01,"C",""         ,"X","","","mv_par05","Analitico","Analitico","Analitico","","Sintetico" ,"Sintetico","Sintetico","","","","","","","","","",{"Informe o tipo de Relat๓rio"},"","","")

RestArea(aArea)
RETURN
