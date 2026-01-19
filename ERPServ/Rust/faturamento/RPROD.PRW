#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao	 º RPROD	º Authorº  George S Rodriguesº Data º 22.03.11    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍ×ÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao º  LISTA DE PRODUTO POR DATA DE CRIAÇÃO                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍ×ÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 º SIGAGPE  º  				º Rel Proj	 º      			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍ×ÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracao º                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍ×ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProjeto   º  RUST / RESINAR                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function RPROD()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1         := "Este programa tem como objetivo imprimir uma lista "
Local cDesc2         := "de Produtos cadastrados pelo dia da inclusão."
Local cDesc3         := ""
Local cPict          := ""
Local titulo         := "RESINAR MATERIAIS COMPOSTOS LTDA"  // Titulo do relatorio
Local nLin           := 80 
//                      "0         1         2         3         4         5         6         7         8         9         0         1         2         3
//                      "0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012"
Local Cabec1         := "                          REGISTRO DE CADASTRO DE PRODUTOS "
Local Cabec2         := "                                                           "
Local aOrd           := {}

Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 132
Private tamanho      := "P"                                 // MODO PAISAGEM
Private nomeprog     := "RPROD"      						// Nome do programa para impressao do cabecalho
Private nTipo        := 18                                                                                      
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0 
PRIVATE M_PAG        := 1
Private cPerg        := "RPROD    "      					// Nome do grupo de perguntas
Private wnrel        := "RPROD"     						// Nome do arquivo usado para impressao em disco
Private cString      := "SB1"
Private nCont        := 1

dbSelectArea("SB1")
dbSetOrder(1)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Parametros
MV_PAR01 := DT Cadastro de  ?
MV_PAR02 := DT Cadastro Até ? 
MV_PAR03 := Produto de ?
MV_PAR04 := Produto até ?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

ValidPerg()        // Verifica se está criado os parametros do SX1, caso não esteja o sistema criará os parametros

pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg ,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho)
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

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

RPR->(dbCloseArea())
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  23/08/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cSQL := "SELECT B1_COD BCOD, B1_DESC BDESC, B1_ESPECIF BESP, B1_XCOMP BXCPM, B1_TIPO BTIPO, B1_UM BUM, B1_GRUPO BGP, B1_XSUBFAM BXSUB, B1_ONU BONU,  "
cSQL += " B1_CLARISC BCLAR, B1_ORIGEM BORI,B1_XGREMB BXGRE, B1_XNEMB BXNEM, B1_SEGUM BSEG, B1_CONV BCONV, B1_TIPCONV BTPC, "
IF SM0->M0_CODIGO <> "04" //.AND. SM0->M0_CODFIL = "01"  
	cSQL += " B1_XDENS BXDE, B1_XPERDA BXPER, B1_XDCLASS BXDCLAS, "
	cSQL += " B1_RLEMB01 BRLEM01, B1_XPESO01 XPESO01, B1_XVOL01 BXVOL01,"
	cSQL += " B1_RLEMB02 BRLEM02, B1_XPESO02 XPESO02, B1_XVOL02 BXVOL02,"   
	cSQL += " B1_RLEMB03 BRLEM03, B1_XPESO03 XPESO03, B1_XVOL03 BXVOL03,"  
	cSQL += " B1_RLEMB04 BRLEM04, B1_XPESO04 XPESO04, B1_XVOL04 BXVOL04,"  
	cSQL += " B1_XRELPER BXRPER, B1_XRELEMB BXRLEM, "
ELSE
	PRIVATE BXDE    := BXPER   := BXDCLAS := 0
	PRIVATE BRLEM01 := XPESO01 := BXVOL01 := 0 
	PRIVATE BRLEM02 := XPESO02 := BXVOL02 := 0   
	PRIVATE BRLEM03 := XPESO03 := BXVOL03 := 0 
	PRIVATE BRLEM04 := XPESO04 := BXVOL04 := 0 
	PRIVATE BXRPER  := BXRLEM  := 0	
ENDIF
cSQL += " B1_POSIPI BPIPI, B1_IPI BIPI , B1_PICM BICM, B1_PICMRET BICMR, B1_GRTRIB BGRTRI " 
cSQL += " FROM " + retsqlname("SB1") 
IF !EMPTY(MV_PAR01)
    cSQL += " WHERE B1_DATREF BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02)  + "' AND D_E_L_E_T_ <> '*'"
ELSE            
    cSQL += " WHERE B1_COD BETWEEN '"    +(MV_PAR03)+ "' AND '" + (MV_PAR04) +"' AND D_E_L_E_T_ <> '*'"

ENDIF
dbUseArea( .T., "TOPCONN", TcGenQry(,,cSQL), "RPR", .F., .T.)

dbEval( { || nCont := nCont + 1 })

SetRegua(nCont)

RPR->(dbGotop())        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o cancelamento pelo usuario...                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lAbortPrint
	@ nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
	RETURN
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do cabecalho do relatorio. . .                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

IncRegua()

SetPrc(0,0)
While !EOF() 

	If nLin >= 54 					// Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif
    @ nlin  , 00 psay "Parte A - Geral" 
    nlin+= 2
    @ nlin, 00 psay "Codigo : " 
    @ NLIN, 09 PSAY BCOD PICTURE("99.99.999XXX")
    nlin++
    @ nlin  , 00 psay "Descrição: " 
    @ NLIN  , 11 PSAY ALLTRIM(BDESC) PICTURE("@!")
    nlin++
    @ nlin  , 00 psay "Descrição Espec: "
    @ NLIN  , 16 PSAY SUBSTR(ALLTRIM(BESP),1,50) PICTURE("@!")
    nlin++
    @ nlin  , 00 psay "Componente: "  
    @ NLIN  , 11 PSAY BXCPM PICTURE("@!")
    @ nlin  , 20 psay "Tipo: "  
    @ NLIN  , 26 PSAY BTIPO PICTURE("XX")
    @ nlin  , 40 psay "Unidade: "
    @ NLIN  , 49 PSAY BUM PICTURE("XX")
    nlin++
    @ nlin  , 00 psay "Grupo: " 
    @ NLIN  , 07 PSAY BGP PICTURE "@R 9999"
    @ nlin  , 15 psay "Sub-Grupo: " 
    @ NLIN  , 26 PSAY BXSUB PICTURE "@R 999"
    @ nlin  , 40 psay "Origem: "
    @ nlin  , 48 psay BORI PICTURE "@R 9"
    nlin++
    @ nlin  , 00 psay "ONU: "         
    @ NLIN  , 06 PSAY BONU PICTURE "@X XXXXXXXXXXXXX"
    @ nlin  , 25 psay "Classe de Risco: "
    @ NLIN  , 43 PSAY BCLAR PICTURE "@X XXXXXXXXXXXX"
    nlin++  
    @ nlin  , 00 psay "Descrição Classe: "
    @ NLIN  , 19 PSAY BXDCLAS PICTURE "@!"
    @ nlin  , 35 psay "Grupo Embalagem: "
    @ nlin  , 51 psay BXGRE PICTURE "XXXXXX"
    nlin++
    @ nlin  , 00 psay "Nome Emb: "
    @ NLIN  , 11 PSAY BXNEM PICTURE "@!"
    nlin++
    @ nlin  , 00 psay "Segunda UM: "
    @ NLIN  , 12 PSAY BSEG  PICTURE  "@!"
    @ nlin  , 20 psay "Fator Conversão: "
    @ NLIN  , 37 PSAY BCONV PICTURE "@E 999.99"
    @ nlin  , 45 psay "Tipo Conversão: "
    @ NLIN  , 61 PSAY BTPC PICTURE "@!"
    nlin++
    @ nlin  , 00 psay "Densidade: " 
    @ NLIN  , 11 PSAY BXDE PICTURE "@E 999.99"
    @ nlin  , 20 psay "Perda: "
    @ NLIN  , 28 PSAY BXPER PICTURE "@E 999.99"
    nlin++
    @ nlin  , 00 psay "Rel Emb 01: " 
    @ nlin  , 12 psay BRLEM01 PICTURE "@E"
    @ nlin  , 20 psay "Peso 01: "
    @ nlin  , 29 psay XPESO01 PICTURE "@E@Z 999,999.99" 
    @ nlin  , 45 psay "Volume 01: "
    @ nlin  , 56 psay BXVOL01 PICTURE "@E@Z 999,999.99" 
    nlin++
    @ nlin  , 00 psay "Rel Emb 02: "
    @ nlin  , 12 psay BRLEM02 PICTURE "@E"
    @ nlin  , 20 psay "Peso 02: "  
    @ nlin  , 29 psay XPESO02 PICTURE "@E@Z 999,999.99" 
    @ nlin  , 45 psay "Volume 02: "  
    @ nlin  , 56 psay BXVOL02 PICTURE "@E@Z 999,999.99" 
    nlin++
    @ nlin  , 00 psay "Rel Emb 03: "
    @ nlin  , 12 psay BRLEM03 PICTURE "@E"
    @ nlin  , 20 psay "Peso 03: " 
    @ nlin  , 29 psay XPESO03 PICTURE "@E@Z 999,999.99" 
    @ nlin  , 45 psay "Volume 03: "
    @ nlin  , 56 psay BXVOL03 PICTURE "@E@Z 999,999.99"  
    nlin++
    @ nlin  , 00 psay "Rel Emb 04: "
    @ nlin  , 12 psay BRLEM04 PICTURE "@E"
    @ nlin  , 20 psay "Peso 04: "
    @ nlin  , 29 psay XPESO04  PICTURE "@E@Z 999,999.99" 
    @ nlin  , 45 psay "Volume 04: "  
    @ nlin  , 56 psay  BXVOL04  PICTURE "@E@Z 999,999.99" 
    nlin++
    @ nlin  , 00 psay "Relação %: "  
    @ nlin  , 11 psay BXRPER picture "@!"
    @ nlin  , 25 psay "Comp Emb A+B: "
    @ nlin  , 42 psay BXRLEM picture "@!"
    nlin +=2         
    @ nlin  , 00 psay "( )Cadastro   ( )Revisão Data: ___/___/___  Visto Responsável: _________________"
    nlin +=2
    @ nlin  , 00 psay "Parte B - Impostos
    nlin +=2
    @ nlin  , 00 psay "Pos IPI/NCM: "
    @ nlin  , 13 psay BPIPI picture "@!"
    nlin++
    @ nlin  , 00 psay "Alíquota IPI: "
    @ nlin  , 14 psay BIPI picture "@!"
    nlin++
    @ nlin  , 00 psay "Alíquota ICMS: "
    @ nlin  , 15 psay BICM picture "@!"
    nlin++
    @ nlin  , 00 psay "Solidário Saída: "
    @ nlin  , 17 psay BICMR picture "@!"
    nlin++
    @ nlin  , 00 psay "Grupo Trib: "
    @ nlin  , 12 psay BGRTRI picture "@!"
    nlin +=2
    @ nlin  , 00 psay "( )Cadastro   ( )Revisão Data: ___/___/___  Visto Responsável: __________________"
    nlin+=2 
    @ nlin  , 00 psay "Visto do Responsável na Conferência Cadastro RUST/Matriz e RUST/Bahia: _________" 
    nlin+=2
    @ nlin  , 00 psay "Observações:"  
    nlin+=2
    @ nlin  , 00 psay replicate("_",80)
    nlin+=2
    @ nlin  , 00 psay replicate("_",80)
    nlin+=2
    @ nlin  , 00 psay replicate("_",80)
    nlin+=2
    @ nlin  , 00 psay replicate("_",80)
    nlin+=2
    @ nlin  , 00 psay replicate("_",80)
    nlin+=2
    @ nlin  , 00 psay replicate("_",80)
    nlin+=2 
    @ nlin  , 00 psay replicate("_",80)
    
	DBSKIP()
  
ENDDO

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
| Projeto    | ACECO TI                                                   |
+-------------------------------------------------------------------------+
/*/
STATIC FUNCTION VALIDPERG()

Local _sAlias := ALIAS()
Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)

cPerg :=Padr(cPerg,10)
//            01    02    03      04     05     06      07    08     09       10    11   12    13    14    15      16      17     18    19    20     21     22     23    24   25       26      27    28    29    30       31     32    33    34    35      36      37  38    39
//			Grupo/Ordem/Pergunt/PerSPA/PerEng/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/DefSPA1/DefENG1/Cnt01/Var02/Def02/DefSPA2/DefENG2/Cnt02/Var03/Def03/DefSPA3/DefENG3/Cnt03/Var04/Def04/DefSPA4/DefENG4/Cnt04/Var05/Def05/DefSPA5/DefENG5/Cnt05/F3/GRPSXG
//            01 , O2,  03                   ,04 ,05 ,06      ,07  ,08  ,09,10,11 ,12,13 ,14,15,16        ,17,18,19,20,21 ,22,23,24,25,26,27,28 ,29,30,31,32,33               ,34              ,35              ,36 ,37,38,39
aAdd(aRegs,{cPerg,"01","DT Cadastro de ?"	,"" ,"" ,"MV_CH1","D" ,08  ,0 ,0 ,"G","","mv_par01","","","","","","","","","","","","","","","","","Data Inicial","Data Inicial","Data Inicial","","","",""})
aAdd(aRegs,{cPerg,"02","DT Cadastro até?"  	," "," ","mv_CH2","D" ,08  ,0 ,0 ,"G","","mv_par02","","","","","","","","","","","","","","","","","Data Final"  ,"Data Final"  ,"Data Final"  ,"","","",""})
aAdd(aRegs,{cPerg,"03","Produto de     ?"	,""	,""	,"MV_CH3","C" ,15  ,0 ,0 ,"G","","MV_PAR03","","","","","","","","","","","","","","","","",""            ,""            ,""            ,"","","","","","SB1","","","",""})
aAdd(aRegs,{cPerg,"04","Produto Ate    ?"	,""	,""	,"MV_CH4","C" ,15  ,0 ,0 ,"G","","MV_PAR04","","","","","","","","","","","","","","","","",""            ,""            ,""            ,"","","","","","SB1","","","",""})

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

dbSelectArea(_sAlias)

RETURN
