#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออหออออออออออหอออออออหออออออออออออออออออออหออออออหอออออออออออออปฑฑ
ฑฑบFuncao	 บ FATR9001	บ Authorบ  George S Rodriguesบ Data บ 26.09.13    บฑฑ
ฑฑฬออออออออออืออออออออออสอออออออสออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDescricao บ RESUMO DE CLIENTE					                      บฑฑ
ฑฑฬออออออออออืออออออออออหอออออออออออออออหออออออออออออหออออออออออออออออออออนฑฑ
ฑฑบUso		 บ SIGAFAT  บ  				บ Rel Proj	 บ      			  บฑฑ
ฑฑฬออออออออออืออออออออออสอออออออออออออออสออออออออออออสออออออออออออออออออออนฑฑ
ฑฑบAlteracao บ                                                            บฑฑ
ฑฑฬออออออออออืออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบProjeto   บ  RUST / RESINAR                                            บฑฑ
ฑฑศออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function FATR9001()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cDesc1         := "Este programa tem como objetivo imprimir um resumo "
Local cDesc2         := "do cadastro de clientes conforme parametriza็ใo."
Local cDesc3         := ""
Local cPict          := ""
Local titulo         := "CADASTRO DE CLIENTES"  // Titulo do relatorio
Local nLin           := 80 
//                      "0         1         2         3         4         5         6         7         8         9         0         1         2         3
//                      "0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012"
Local Cabec1         := "CODIGO  LOJA RAZAO SOCIAL                            ESTADO MUNICIPIO        CNPJ                   I.ESTADUAL        GRP.TRIB  1.COMPRA    ULT.COMPRA  SEGMENTO "
Local Cabec2         := "                                                           "
Local aOrd           := {}
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 132
Private tamanho      := "G"                                 // MODO PAISAGEM
Private nomeprog     := "FATR9001"     						// Nome do programa para impressao do cabecalho
Private nTipo        := 18                                                                                      
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0 
PRIVATE M_PAG        := 1
Private cPerg        := "FATR9001"      					// Nome do grupo de perguntas
Private wnrel        := "FATR9001"     						// Nome do arquivo usado para impressao em disco
Private cString      := "SA1"
Private nCont        := 1

dbSelectArea("SA1")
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

CLI->(dbCloseArea())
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
LOCAL c_DC  := SPACE(6)
LOCAL c_CC  := SPACE(9)    
LOCAL cFILIAL := SPACE(2)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cSQL := "SELECT A1_COD CODI, A1_LOJA LOJA, A1_NOME NOME, A1_EST ESTA, A1_MUN MUNI, A1_CGC CGC, A1_INSCR INSC, A1_GRPTRIB GRPT, A1_PRICOM PRIC, "
cSQL += " A1_ULTCOM ULTC, A1_SATIV1 SATI "
cSQL += "FROM " + retsqlname("SA1") + " SA1 "
cSQL += "WHERE A1_COD  BETWEEN '" + (MV_PAR01) + "' AND '" + (MV_PAR03) + "' AND "
cSQL += "      A1_LOJA BETWEEN '" + (MV_PAR02) + "' AND '" + (MV_PAR04) + "' AND "
cSQL += "      A1_EST BETWEEN '" + (MV_PAR05) + "' AND '" + (MV_PAR06) + "' AND "
IF MV_PAR07 <> '*'
   cSQL += "      A1_SATIV1 = '" + (MV_PAR07) + "' AND "
ENDIF   
cSQL += "      A1_ULTCOM BETWEEN '" + DTOS(MV_PAR08) + "' AND '" + DTOS(MV_PAR09) + "' AND "
cSQL += "      SA1.D_E_L_E_T_ <> '*' "	
//
dbUseArea( .T., "TOPCONN", TcGenQry(,,cSQL), "CLI", .F., .T.)
dbEval( { || nCont := nCont + 1 })
SetRegua(nCont)
CLI->(dbGotop())        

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
//CODIGO  LOJA RAZAO SOCIAL                            ESTADO MUNICIPIO       CNPJ               I.ESTADUAL      GRP.TRIB  1.COMPRA   ULT.COMPRA  SEGMENTO "
//999999  99   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XX     XXXXXXXXXXXXXXX 99.999.999/9999-99 999.999.999.999 XXX       99/99/9999 99/99/9999  XXXXXX
SetPrc(0,0)
While !EOF() 
	If nLin >= 54 					// Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif

    @ nlin  , 00 psay CLI->CODI  PICTURE("999999")
    @ nlin  , 08 psay CLI->LOJA  PICTURE("99")
    @ NLIN  , 13 PSAY CLI->NOME  PICTURE("XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX")
    @ nlin  , 55 psay CLI->ESTA  PICTURE("XX")
    @ NLIN  , 60 PSAY CLI->MUNI  PICTURE("XXXXXXXXXXXXXXX")
    @ nlin  , 77 psay CLI->CGC   PICTURE("@R 99.999.999/9999-99")
    @ NLIN  , 99 psay CLI->INSC  PICTURE("@R 999.999.999.999")  
    @ NLIN  ,118 PSAY CLI->GRPT  PICTURE("XXX")
    @ nlin  ,128 psay SUBSTR(CLI->PRIC, 7,2)+"/"+SUBSTR(CLI->PRIC, 5,2)+"/"+SUBSTR(CLI->PRIC, 3,2)
    @ NLIN  ,140 PSAY SUBSTR(CLI->ULTC, 7,2)+"/"+SUBSTR(CLI->ULTC, 5,2)+"/"+SUBSTR(CLI->ULTC, 3,2)
    @ NLIN  ,152 PSAY CLI->SATI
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
//03/04/2013 - ok
Local aArea := GetArea()
PutSx1(cPerg,"01"	,"CLIENTE DE  	    ?","CLIENTE DE  	  ?","CLIENTE DE  	    ?","MV_CH1","C",06,00,00,"G","" ,"","","","mv_par01",""		  ,""		   ,""   		,"        "	," "		," "		," "			,"","","","","","","","","","","","","")
PutSx1(cPerg,"02"	,"LOJA DE	  	    ?","Loja de 	      ?","Loja de    	    ?","MV_CH2","C",02,00,00,"G","" ,"","","","mv_par02",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"03"	,"CLIENTE ATE	    ?","CLIENTE ATE	      ?","CLIENTE ATE	    ?","MV_CH3","C",06,00,00,"G","" ,"","","","mv_par03",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"04"	,"LOJA ATE	  	    ?","Loja de 	      ?","Loja de   	    ?","MV_CH4","C",02,00,00,"G","" ,"","","","mv_par04",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"05"	,"ESTADO DE         ?","ESTADO DE         ?","ESTADO DE         ?","MV_CH5","C",02,00,00,"G","" ,"","","","mv_par05",""		  ,""		   ,""   		,"        "	," "		," "		," "			,"","","","","","","","","","","","","")
PutSx1(cPerg,"06"	,"ESTADO ATE   	    ?","ESTADO ATE   	  ?","ESTADO ATE        ?","MV_CH6","C",02,00,00,"G","" ,"","","","mv_par06",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"07"	,"SEGMENTO   	    ?","SEGMENTO  	      ?","SEGMENTO          ?","MV_CH7","C",06,00,00,"G","" ,"","","","mv_par07",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"08"	,"DT ULT.COMPRA DE  ?","DT ULT.COMPRA DE  ?","DT ULT.COMPRA DE  ?","MV_CH8","D",08,00,00,"G","" ,"","","","mv_par08",""		  ,""		   ,""   		,"20130101" ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"09"	,"DT ULT.COMPRA ATษ ?","DT ULT.COMPRA ATษ ?","DT ULT.COMPRA ATษ ?","MV_CH9","D",08,00,00,"G","" ,"","","","mv_par09",""		  ,""		   ,""   		,"20133112" ," "		,""			,""				,"","","","","","","","","","","","","")

RestArea(aArea)
RETURN

