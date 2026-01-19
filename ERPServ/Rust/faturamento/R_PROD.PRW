#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
+-------------------------------------------------------------------------+
| Funcao	 | RHFUNC	| Author | George S Rodrigues   | Data | 23.08.05 |
|------------|------------------------------------------------------------|
| Descricao  | LISTA DE FUNCIONÁRIOS POR CENTRO DE CUSTO                  |
|------------|------------------------------------------------------------|
| Uso		 | SIGAGPE    				| Rel Proj	 |      			  |
|------------|------------------------------------------------------------|
| Alteracao  | 22/01/08 Incluido o Cod Centro de Custo                    |
|------------|------------------------------------------------------------|
| Projeto    | ACECO TI                                                   |
+-------------------------------------------------------------------------+
/*/

User Function RHFUNC()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1         := "Este programa tem como objetivo imprimir uma lista "
Local cDesc2         := "de Funcionários por Centro de Custo."
Local cDesc3         := ""
Local cPict          := ""
Local titulo         := "Lista de Funcionários"  // Titulo do relatorio
Local nLin           := 80
//                      "0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012"
Local Cabec1         := "Centro de Custo"
Local Cabec2         := "Funcionário                          Num. CP Serie  Num. RG        Num. CPF        Função                         Dt Admissão"
Local aOrd           := {}
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 132
Private tamanho      := "M"                                 // MODO PAISAGEM
Private nomeprog     := "RHFUNC"      						// Nome do programa para impressao do cabecalho
Private nTipo        := 18                                                                                      
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0 
PRIVATE M_PAG        := 1
Private cPerg        := "RHFUNC    "      						// Nome do grupo de perguntas
Private wnrel        := "RHFUNC"     						// Nome do arquivo usado para impressao em disco
Private cString      := "SRA"
Private nCont        := 1

dbSelectArea("SRA")
dbSetOrder(1)

/*
**********************************************************************************************************
Parametros
MV_PAR01 := DE CENTRO CUSTO ?
MV_PAR02 := ATÉ CENTRO CUSTO ?
***********************************************************************************************************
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

RHF->(dbCloseArea())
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

cSQL := "SELECT RA.RA_NOME RH_FUNC, RA.RA_NUMCP RH_NUMCP, RA.RA_SERCP RH_SERCP, RA.RA_RG RH_RG, RA.RA_CIC RH_CIC, RJ.RJ_DESC RH_FUNCAO, "
cSQL += "RA.RA_ADMISSA RH_ADMISSAO, CT.CTT_DESC01 RH_CC, CT.CTT_CUSTO RH_DC "
                      
If SM0->M0_CODIGO == '02' .and. SM0->M0_CODFIL == '01'       // ACECO MATRIZ
   cSQL += "From SRJ020 RJ INNER JOIN SRA020 RA ON RJ.RJ_FUNCAO = RA.RA_CODFUNC INNER JOIN CTT020 CT ON RA.RA_CC = CT.CTT_CUSTO "
   cFILIAL := '01'	
ELSEIF SM0->M0_CODIGO == '01' .and. SM0->M0_CODFIL == '02'   // SISMETAL                                                
   cSQL += "From SRJ010 RJ INNER JOIN SRA010 RA ON RJ.RJ_FUNCAO = RA.RA_CODFUNC INNER JOIN CTT010 CT ON RA.RA_CC = CT.CTT_CUSTO "
   cFILIAL := '02'
ELSEIF SM0->M0_CODIGO == '03' .and. SM0->M0_CODFIL == '01'   // MONTAITE                                              
   cSQL += "From SRJ020 RJ INNER JOIN SRA030 RA ON RJ.RJ_FUNCAO = RA.RA_CODFUNC INNER JOIN CTT020 CT ON RA.RA_CC = CT.CTT_CUSTO "
   cFILIAL := '01'
ELSEIF SM0->M0_CODIGO == '02' .and. SM0->M0_CODFIL == '03'   // ACECO RJ                                                
   cSQL += "From SRJ020 RJ INNER JOIN SRA020 RA ON RJ.RJ_FUNCAO = RA.RA_CODFUNC INNER JOIN CTT020 CT ON RA.RA_CC = CT.CTT_CUSTO "
   cFILIAL := '03'
ELSEIF SM0->M0_CODIGO == '02' .and. SM0->M0_CODFIL == '04'   // ACECO DF                                                
   cSQL += "From SRJ020 RJ INNER JOIN SRA020 RA ON RJ.RJ_FUNCAO = RA.RA_CODFUNC INNER JOIN CTT020 CT ON RA.RA_CC = CT.CTT_CUSTO "
   cFILIAL := '04' 
ELSEIF SM0->M0_CODIGO == '07' .and. SM0->M0_CODFIL == '01'   // INTERESP                                                
   cSQL += "From SRJ070 RJ INNER JOIN SRA070 RA ON RJ.RJ_FUNCAO = RA.RA_CODFUNC INNER JOIN CTT020 CT ON RA.RA_CC = CT.CTT_CUSTO "
   cFILIAL := '01' 
ELSEIF SM0->M0_CODIGO == '08' .and. SM0->M0_CODFIL == '01'   // EMON                                                 
   cSQL += "From SRJ020 RJ INNER JOIN SRA080 RA ON RJ.RJ_FUNCAO = RA.RA_CODFUNC INNER JOIN CTT020 CT ON RA.RA_CC = CT.CTT_CUSTO "
   cFILIAL := '01'
           
ENDIF  

cSQL += "WHERE RA.RA_FILIAL = '" + cFILIAL + "' AND RA.RA_CC BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
cSQL += "RA.RA_DEMISSA = '' AND " 

IF SM0->M0_CODIGO <> '08' // EMON 
   cSQL += "CT.CTT_CUSTO NOT IN ('8001','8002','8059','8067','8810','8811','8840','8850') AND "
ENDIF 

cSQL += "RA.D_E_L_E_T_ <> '*' AND CT.D_E_L_E_T_ <> '*' AND RJ.D_E_L_E_T_ <> '*' "
cSQL += "ORDER BY RA_CC, RA_NOME  "                

dbUseArea( .T., "TOPCONN", TcGenQry(,,cSQL), "RHF", .F., .T.)

dbEval( { || nCont := nCont + 1 })

SetRegua(nCont)

RHF->(dbGotop())        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o cancelamento pelo usuario...                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lAbortPrint
	@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
	RETURN
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do cabecalho do relatorio. . .                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

IncRegua()
//@ nlin, 000 PSAY CHR(27)+CHR(48)
SetPrc(0,0)
While !EOF() 

	If nLin > 76 					// Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif
	IF l_cont = .T.
		// Imprimo centro de custo                                                   
		c_DC := RH_DC
		c_CC := RH_CC 
		nlin += 1
		@ NLIN,  00 PSAY c_DC + ' - ' + c_CC 	                             // Centro de Custo
		nlin += 2
		L_CONT := .F.
	ENDIF	
	
	@ NLIN,  00 PSAY RH_FUNC 	                                // FUNCIONÁRIO  
	@ nlin,  37 PSAY RH_NUMCP									// CP
	@ nlin,  44 PSAY RH_SERCP									// SERIE
	@ nlin,  52 PSAY RH_RG       //PICTURE                      // RG
	@ nlin,  67 PSAY RH_CIC   	 //picture "@E 9999"            // CPF
	@ nlin,  83 PSAY RH_FUNCAO 	 //picture "@E 9999"            // FUNÇAO 
	IF RH_ADMISSAO <> ''
	  @ nlin,  114 Psay SUBSTR(RH_ADMISSAO,7,2)+"/"+SUBSTR(RH_ADMISSAO,5,2)+"/"+SUBSTR(RH_ADMISSAO,1,4)  // DT_ADMISSÃO
    ENDIF
	nlin += 1
	DBSKIP()
	IF c_CC <> RH_CC
	  l_CONT := .T.
	ENDIF  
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
//            01 , O2,  03                   ,04 ,05 ,06       ,07  ,08 ,09,10,11  ,12 ,   13     ,14 ,15 ,16 ,17 ,18 ,19 ,20 ,21 ,22 ,23 ,24 ,25 ,26 ,27 ,28 ,29 ,30 ,31 ,32 ,33 ,34 ,35 ,36 ,37 ,38    ,39
aAdd(aRegs,{cPerg,"01","Do Centro Custo ?"	 ,"" ,"" ,"MV_CH1" ,"C" ,15  ,0 ,0 ,"G" ,"" ,"MV_PAR01","" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"CTT" ,""})
aAdd(aRegs,{cPerg,"02","Ate Centro Custo?"	 ,"" ,"" ,"MV_CH2" ,"C" ,15  ,0 ,0 ,"G" ,"" ,"MV_PAR02","" ,"" ,"" ,"ZZZZZZZZZ" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"CTT" ,""})
aAdd(aRegs,{cPerg,"03","Menos Centro Custo?" ,"" ,"" ,"MV_CH3" ,"C" ,54 ,0 ,0 ,"G" ,"" ,"MV_PAR03","" ,"" ,"" ,"ZZZZZZZZZ" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,""})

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
