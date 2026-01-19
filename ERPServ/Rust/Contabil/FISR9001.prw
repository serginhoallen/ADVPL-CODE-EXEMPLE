#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออหออออออออออหอออออออหออออออออออออออออออออหออออออหอออออออออออออปฑฑ
ฑฑบFuncao	 บ FISR9001	บ Authorบ  George S Rodriguesบ Data บ 02/12/14    บฑฑ
ฑฑฬออออออออออืออออออออออสอออออออสออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDescricao บ LISTA NF DE ENTRADA PARA CONFERสNCIA	                      บฑฑ
ฑฑฬออออออออออืออออออออออหอออออออออออออออหออออออออออออหออออออออออออออออออออนฑฑ
ฑฑบUso		 บ SIGAFIS  บ  				บ Rel Proj	 บ      			  บฑฑ
ฑฑฬออออออออออืออออออออออสอออออออออออออออสออออออออออออสออออออออออออออออออออนฑฑ
ฑฑบAlteracao บ                                                            บฑฑ
ฑฑฬออออออออออืออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบProjeto   บ  RUST / RESINAR / ANANSE                                   บฑฑ
ฑฑศออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function FISR9001()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cDesc1         := "Este programa tem como objetivo imprimir uma lista "
Local cDesc2         := "dos documentos de entrada para confer๊ncia."
Local cDesc3         := ""
Local cPict          := ""
Local titulo         := "Entrada NF por Especie"  // Titulo do relatorio
Local nLin           := 80 
//                      "0         1         2         3         4         5         6         7         8         9         0         1         2         3
//                      "0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012"
Local Cabec1         := "DOCUMENTO  SERIE  ESPECIE  FORNEC  LJ  NOME.FORNECEDOR                   VL.CONTABIL     CFO    DT.ENTRADA "
Local Cabec2         := " "
Local aOrd           := {}
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 80
Private tamanho      := "M"                                 // MODO PAISAGEM
Private nomeprog     := "FISR9001"     						// Nome do programa para impressao do cabecalho
Private nTipo        := 18                                                                                      
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0 
PRIVATE M_PAG        := 1
Private cPerg        := "FISR9001"      					// Nome do grupo de perguntas
Private wnrel        := "FISR9001"     						// Nome do arquivo usado para impressao em disco
Private cString      := "SF3"
Private nCont        := 1

dbSelectArea("SF3")
dbSetOrder(1)

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
Parametros
MV_PAR01 := DT Cadastro de  ?
MV_PAR02 := DT Cadastro At้ ? 
MV_PAR03 := Produto de ?
MV_PAR04 := Produto at้ ?
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/

ValidPerg()        // Verifica se estแ criado os parametros do SX1, caso nใo esteja o sistema criarแ os parametros

pergunte(cPerg,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,cPerg ,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho)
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

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
FIS->(dbCloseArea())

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  23/08/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem
local cAlias := alias()
local nInd := indexord()
local nRec := recno()
local l_cont := .T. 
local cSQL := ''
local cFilial := SM0->M0_FILIAL
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
// Filtra informa็๕es do relat๓rio
//  1 QUERY DEVOLUCAO - ENTRADA
//
// DROPA A VIEW xDES
//
_cQry := "DROP VIEW F3TEMP"
TCSQLExec(_cQry)
//
// CIRA A VIEW PROD
//CSQL += "ORDER BY F3.F3_SERIE,F3.F3_NFISCAL "
//
_cSQL := "CREATE VIEW F3TEMP AS "
_cSQL += "SELECT F3_FILIAL FILIAL, F3_NFISCAL DOC, F3_SERIE SERIE, F3_ESPECIE ESP, F3_CLIEFOR CODEMIT,F3_LOJA LJ, "
_cSQL += "       F3_VALCONT VL, F3_CFO CFO, F3_ENTRADA DTENT, F1_TIPO TIPO "
_cSQL += "FROM " + retsqlname("SF3")+ " F3, " + retsqlname("SF1") + " F1 "
_cSQL += "WHERE F3.F3_FILIAL = '" + cFilial + "' AND "
_cSQL += "(F3.F3_FILIAL = F1.F1_FILIAL AND F3_NFISCAL = F1_DOC AND F3_SERIE = F1_SERIE AND "
_cSQL += "F3.F3_ENTRADA = F1.F1_DTDIGIT ) AND "     
_cSQL += "F3.F3_ENTRADA BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "' AND "    	                 
_cSQL += "F3.F3_ESPECIE = '" + (MV_PAR03) + "' AND "                             			        
_cSQL += "F3.F3_CFO BETWEEN '" + (MV_PAR04) + "' AND '" + (MV_PAR05) + "' AND "								 
_cSQL += "F1.D_E_L_E_T_ <> '*' AND F3.D_E_L_E_T_ <> '*' "
//
TCSQLExec(_cSQL)
//
// QUERY UTILIZADA
// 
//FORNECEDOR
_cQry1 := "SELECT FILIAL, DOC, SERIE, ESP, CODEMIT, LJ, VL, CFO, DTENT, TIPO, A2_NOME NOMEMIT "
_cQry1 += "FROM F3TEMP, " + retsqlname("SA2") + " SA2" 
IF SM0->M0_CODIGO <> "04"
   _cQry1 += " WHERE CODEMIT = A2_COD AND LJ = A2_LOJA AND A2_FILIAL = FILIAL AND TIPO IN ('N','I') AND SA2.D_E_L_E_T_ <> '*' " 
ELSE 
   _cQry1 += " WHERE CODEMIT = A2_COD AND LJ = A2_LOJA AND TIPO IN ('N','I') AND SA2.D_E_L_E_T_ <> '*' " 
ENDIF
_cQry1 += "UNION ALL "
//CLIENTE
_cQry1 += "SELECT FILIAL, DOC, SERIE, ESP, CODEMIT, LJ, VL, CFO, DTENT, TIPO, A1_NOME NOMEMIT "
_cQry1 += "FROM F3TEMP, " + retsqlname("SA1") + " SA1"
_cQry1 += " WHERE CODEMIT = A1_COD AND LJ = A1_LOJA AND TIPO IN ('B','D') AND SA1.D_E_L_E_T_ <> '*' "
//_cQry1 += " ORDER BY SERIE,DOC "
_cQry1 += " ORDER BY DOC "      										// George 26/02/2015

//
dbUseArea( .T., "TOPCONN", TcGenQry(,,_cQry1), "FIS", .F., .T.)
dbEval( { || nCont := nCont + 1 })
SetRegua(nCont)
FIS->(dbGotop())        
//
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica o cancelamento pelo usuario...                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//
If lAbortPrint
	@ nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
	RETURN
Endif
//
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Impressao do cabecalho do relatorio. . .                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//
IncRegua()
//0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012"
//DOCUMENTO  SERIE  ESPECIE  FORNEC  LJ  NOME.FORNECEDOR                   VL.CONTABIL     CFO    DT.ENTRADA "
//999999999   99    SPED     999999  99  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX    99.999.999,99   99999  99/99/9999 
//999999999   99    XXXXX    XXXXXX  99  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   999.999.999.99   99999  99/99/9999
SetPrc(0,0)
While !EOF() 
   
	If nLin >= 65 					// Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif

    @ nlin  , 00 psay FIS->DOC     	PICTURE("999999999")
    @ nlin  , 11 psay FIS->SERIE 	PICTURE("99")
    @ NLIN  , 18 PSAY FIS->ESP   	PICTURE("XXXXX")
    @ nlin  , 27 psay FIS->CODEMIT 	PICTURE("XXXXXX")
    @ NLIN  , 35 PSAY FIS->LJ    	PICTURE("99")
    @ nlin  , 39 psay FIS->NOMEMIT  PICTURE("XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX")
    @ NLIN  , 71 psay FIS->VL    	PICTURE("@R 999,999,999.99")  
    @ NLIN  , 89 PSAY FIS->CFO   	PICTURE("99999")
    @ nlin  , 96 psay SUBSTR(FIS->DTENT, 7,2)+"/"+SUBSTR(FIS->DTENT, 5,2)+"/"+SUBSTR(FIS->DTENT, 3,2)
    nlin++
	DBSKIP()
  
ENDDO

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
| Projeto    | ACECO TI                                                   |
+-------------------------------------------------------------------------+
/*/
STATIC FUNCTION VALIDPERG()

Local aArea := GetArea()
PutSx1(cPerg,"01"	,"DT ENTRADA DE ?","DT ENTRADA DE ?","DT ENTRADA DE ?","MV_CH1","D",08,00,00,"G","" ,"","","","mv_par01",""		  ,""		   ,""   		,"20130101" ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"02"	,"DT ENTRADA ATษ?","DT ENTRADA ATษ?","DT ENTRADA ATษ?","MV_CH2","D",08,00,00,"G","" ,"","","","mv_par02",""		  ,""		   ,""   		,"20133112" ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"03"	,"ESPECIE  	    ?","ESPECIE  	  ?","ESPECIE  	    ?","MV_CH3","C",05,00,00,"G","" ,"","","","mv_par03",""		  ,""		   ,""   		,"        "	," "		," "		," "			,"","","","","","","","","","","","","")
PutSx1(cPerg,"04"	,"CFO DE	  	?","CFO DE	  	  ?","CFO DE	  	?","MV_CH4","C",05,00,00,"G","" ,"","","","mv_par04",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"05"	,"CFO ATษ       ?","CFO ATษ       ?","CFO ATษ       ?","MV_CH5","C",05,00,00,"G","" ,"","","","mv_par05",""		  ,""		   ,""   		,"        "	," "		," "		," "			,"","","","","","","","","","","","","")

RestArea(aArea)
RETURN

