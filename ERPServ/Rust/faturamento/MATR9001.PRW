#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออหออออออออออหอออออออหออออออออออออออออออออหออออออหอออออออออออออปฑฑ
ฑฑบFuncao	 บ MATR9001	บ Authorบ  George S Rodriguesบ Data บ 26.09.13    บฑฑ
ฑฑฬออออออออออืออออออออออสอออออออสออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDescricao บ RESUMO DE PRODUTOS					                      บฑฑ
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

User Function MATR9001()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cDesc1         := "Este programa tem como objetivo imprimir um resumo "
Local cDesc2         := "do cadastro dos produtos conforme parametriza็ใo."
Local cDesc3         := ""
Local cPict          := ""
Local titulo         := "CADASTRO DE PRODUTOS"  // Titulo do relatorio
Local nLin           := 80 
//                      "0         1         2         3         4         5         6         7         8         9         0         1         2         3		 4         5         6         7         8         9         0         1         2
//                      "01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890"
//                       99.99.999ZZ
Local Cabec1         := "CODIGO      GRUPO DESCRICAO                                      		TIPO      UN      CLAS.FIS      ALIQ.IPI      GR.TRIB      CEST      MVASP      ORIGEM      %IMPOST      DT.CADASTRO     Conta                 C.Custo"          
Local Cabec2         := "                                                           "
Local aOrd           := {}
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 220
Private tamanho      := "G"                                 // MODO PAISAGEM
Private nomeprog     := "MATR9001"      						// Nome do programa para impressao do cabecalho
Private nTipo        := 18                                                                                      
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0 
PRIVATE M_PAG        := 1
Private cPerg        := "MATR9001"      					// Nome do grupo de perguntas
Private wnrel        := "MATR9001"     						// Nome do arquivo usado para impressao em disco
Private cString      := "SB1"
Private nCont        := 1

dbSelectArea("SB1")
dbSetOrder(1)

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
Parametros
MV_PAR01 := PRODUTO de  ?
MV_PAR02 := PRODUTO At้ ? 
MV_PAR03 := GRUPO de ?
MV_PAR04 := GRUPO ATE ?
MV_PAR05 := TIPO De  ?
MV_PAR06 := TIPO At้ ? 
MV_PAR07 := ORIGEM De ?
MV_PAR08 := ORIGEM ATE ?
MV_PAR09 := DT.CADASTRO De ?
MV_PAR010 := DT.CADASTRO At้ ? 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/

ValidPerg()        // Verifica se estแ criado os parametros do SX1, caso nใo esteja o sistema criarแ os parametros

pergunte(cPerg,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,cPerg ,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho)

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

PRO->(dbCloseArea()) 

Return

/*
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
*/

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

cSQL := "SELECT B1_COD CODI, B1_GRUPO GRUP, B1_DESC DESCR, B1_TIPO TIPO, B1_UM UNID, B1_SEGUM SEGU, B1_POSIPI POSI, B1_IPI IPI, "
cSQL += "       B1_GRTRIB GRTR, B1_PICMRET PICM, B1_ORIGEM ORIG, B1_IMPNCM IMP ,B1_DTCAD DATR, B1_CEST CEST, B1_CONTA, B1_CC " 
cSQL += "FROM " + retsqlname("SB1") + " B1 " 
cSQL += "WHERE B1_COD  BETWEEN '" + (MV_PAR01) + "' AND '" + (MV_PAR02) + "' AND "
cSQL += "      B1_GRUPO BETWEEN '" + (MV_PAR03) + "' AND '" + (MV_PAR04) + "' AND "
cSQL += "      B1_TIPO BETWEEN '" + (MV_PAR05) + "' AND '" + (MV_PAR06) + "' AND "
cSQL += "      B1_ORIGEM BETWEEN '" + (MV_PAR07) + "' AND '" + (MV_PAR08) + "' AND "
cSQL += "      B1_DTCAD BETWEEN '" + DTOS(MV_PAR09) + "' AND '" + DTOS(MV_PAR10) + "' AND "
cSQL += "      B1.D_E_L_E_T_ <> '*' AND B1.B1_MSBLQL <> '1'"	
cSQL += "ORDER BY B1_COD, B1_DESC" 
 
dbUseArea( .T., "TOPCONN", TcGenQry(,,cSQL), "PRO", .F., .T.)
dbEval( { || nCont := nCont + 1 })
SetRegua(nCont)
PRO->(dbGotop())        

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica o cancelamento pelo usuario...                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If lAbortPrint
	@ nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
	RETURN
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Impressao do cabecalho do relatorio. . .                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

IncRegua() 
//           1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6
// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890"
// CODIO            GRUPO  DESCRICAO                      TIPO  UN  CLAS.FISCAL  ALIQ.IPI  GR.TRIB  MVASP   ORIGEM  DT.CADASTRO  Conta                 C.Custo"
// 999999999999999  9999   XXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XX    XX  XXXXXXXXXX   XXXXX     XXXXXX   XXXXXX  X       XX/XX/XXXX   01234567890123456789  123456789
SetPrc(0,0)
While !EOF() 

	If nLin >= 75 					// Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif                                       
// DETALHE    1         2        3          4         5         6         7         8         9         0         1         2         3
// "0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012"
//  99.99.999ZZ
// "CODIGO      GRUPO DESCRICAO                                      TIPO UN CLAS.FIS ALIQ.IPI GR.TRIB CEST MVASP ORIGEM %IMPORT DT.CADASTRO"

    @ nlin  , 00 psay PRO->CODI  PICTURE("99.99.999XX")
    @ nlin  , 12 psay PRO->GRUP  PICTURE("@R 9999")
    @ NLIN  , 18 PSAY PRO->DESCR PICTURE("@!")
    @ nlin  , 65 psay PRO->TIPO  PICTURE("XX")
    @ NLIN  , 75 PSAY PRO->UNID  PICTURE("XX")
    @ nlin  , 83 psay PRO->POSI  PICTURE("9999999999")
    @ NLIN  , 97 PSAY PRO->IPI   PICTURE ("@E 999.99") 
    @ nlin  , 113 psay PRO->GRTR  PICTURE("999")
    @ nlin  , 122 psay PRO->CEST  PICTURE("9999999999") 
    @ NLIN  , 132 PSAY PRO->PICM  PICTURE("@E 9999.99")
    @ nlin  , 147 psay PRO->ORIG PICTURE("9")  
    @ nlin  , 157 psay PRO->IMP PICTURE("@E 99.99")      
    @ NLIN  , 172 PSAY SUBSTR(PRO->DATR, 7,2)+"/"+SUBSTR(PRO->DATR, 5,2)+"/"+SUBSTR(PRO->DATR, 3,2)
    
    @ nlin  , 186 psay PRO->B1_CONTA PICTURE(X3PICTURE("CT1_CONTA"))
    @ nlin  , 208 psay PRO->B1_CC PICTURE(X3PICTURE("CTT_CUSTO"))  
  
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

/*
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
//26/09/2013 - ok
Local aArea := GetArea()
PutSx1(cPerg,"01"	,"PRODUTO DE      ?","PRODUTO DE  	  ?","PRODUTO DE  	    ?","MV_CH1","C",15,00,00,"G","" ,"","","","mv_par01",""		  ,""		   ,""   		,"        "	," "		," "		," "			,"","","","","","","","","","","","","")
PutSx1(cPerg,"02"	,"PRODUTO ATE	  ?","PRODUTO ATE     ?","PRODUTO ATE	    ?","MV_CH2","C",15,00,00,"G","" ,"","","","mv_par02",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"03"	,"GRUPO DE	  	  ?","GRUPO DE	      ?","GRUPO DE    	    ?","MV_CH3","C",04,00,00,"G","" ,"","","","mv_par03",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"04"	,"GRUPO ATE	  	  ?","GRUPO ATE       ?","GRUPO ATE   	    ?","MV_CH4","C",04,00,00,"G","" ,"","","","mv_par04",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"05"	,"TIPO DE         ?","TIPO DE         ?","TIPO DE           ?","MV_CH5","C",02,00,00,"G","" ,"","","","mv_par05",""		  ,""		   ,""   		,"        "	," "		," "		," "			,"","","","","","","","","","","","","")
PutSx1(cPerg,"06"	,"TIPO ATE   	  ?","TIPO ATE   	  ?","TIPO ATE          ?","MV_CH6","C",02,00,00,"G","" ,"","","","mv_par06",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"07"	,"ORIGEM DE   	  ?","ORIGEM DE       ?","ORIGEM DE         ?","MV_CH7","C",01,00,00,"G","" ,"","","","mv_par07",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"08"	,"ORIGEM ATE   	  ?","ORIGEM ATE      ?","ORIGEM ATE        ?","MV_CH8","C",01,00,00,"G","" ,"","","","mv_par08",""		  ,""		   ,""   		,"        "	," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"09"	,"DT.CADASTRO DE  ?","DT.CADASTRO DE  ?","DT.CADASTRO DE    ?","MV_CH9","D",08,00,00,"G","" ,"","","","mv_par09",""		  ,""		   ,""   		,"20130101" ," "		,""			,""				,"","","","","","","","","","","","","")
PutSx1(cPerg,"10"	,"DT.CADASTRO ATE ?","DT.CADASTRO ATE ?","DT.CADASTRO ATษ   ?","MV_CH10","D",08,00,00,"G","" ,"","","","mv_par10",""	  ,""		   ,""   		,"20133112" ," "		,""			,""				,"","","","","","","","","","","","","")

RestArea(aArea)
RETURN

