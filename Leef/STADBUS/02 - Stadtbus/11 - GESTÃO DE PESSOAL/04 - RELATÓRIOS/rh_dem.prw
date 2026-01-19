#include "topconn.ch"
#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/07/00
#IFNDEF WINDOWS
	#DEFINE PSAY SAY
#ENDIF

/*/{Protheus.doc} rh_pdm
Declaracao de variaveis utilizadas no programa atraves da funcao SetPrvt, 
que criara somente as variaveis definidas pelo usuario,identificando as 
variaveis publicas do sistema utilizadas no codigo Incluido pelo assistente de conversao do AP5 IDE 
@author Stadtbus
@since 23/08/2000
@version 1.0
/*/User Function rh_dem()        // incluido pelo assistente de conversao do AP5 IDE em 24/07/00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                         

SetPrvt("CSTRING,CDESC1,CDESC2,CDESC3,TAMANHO,ARETURN")
SetPrvt("ALINHA,NLASTKEY,CPERG,TITULO,WNREL,NTIPO")
SetPrvt("NORDEM,AORD,LI,M_PAG,CABEC1,CABEC2")
SetPrvt("CCOND1,_XMAT,_VAR,_CMAT,_CNOME,_DADM")
SetPrvt("_VALOR,CALIAS,AREGS,I,J,")

//* Programa..: ML_ESAL.PRX
//* Autor.....: Ricardo
//* Data......: 13:00pm Set 01,1999
//* Nota......: Evolucao Salarial

#IFNDEF WINDOWS
	// Movido para o inicio do arquivo pelo assistente de conversao do AP5 IDE em 24/07/00 ==>    #DEFINE PSAY SAY
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01     // Matricula De                                 ³
//³ mv_par02     // Matricula Ate                                ³
//³ mv_par03     // Nome De                                      ³
//³ mv_par04     // Nome Ate                                     ³
//³ mv_par05     // Centro Custo De                              ³
//³ mv_par06     // Centro Custo Ate                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString :="SRA"
cDesc1  :="Este programa tem como objetivo, imprimir relatorio de"
cDesc2  :="Admitidos no Perido"
cDesc3  :=""
tamanho :="M"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("RH_XEX",Len(SX1->X1_GRUPO))
//titulo  :="Saldo do Banco de Horas "+ dtoc(mv_par07) + " a " + dtoc(mv_par08)
wnrel   :="ML_DEC"
nTipo   :=0
nOrdem  :=0

ValidPerg()
Pergunte(cPerg,.F.)      // Pergunta no SX1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aOrd :={"CC + Nome","Nome","CC + Admissa","Admissa"}
titulo  :="Admissoes no Mes "+ dtoc(mv_par07) + " a " + dtoc(mv_par08)
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd)                                            

If nLastKey == 27
	Return
Endif
SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif

#IFDEF WINDOWS
	RptStatus({|| RptDetail()})// Substituido pelo assistente de conversao do AP5 IDE em 24/07/00 ==>    RptStatus({|| Execute(RptDetail)})
	Return
	// Substituido pelo assistente de conversao do AP5 IDE em 24/07/00 ==>    Function RptDetail
	Static Function RptDetail()
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa  regua de impressao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)
li     := 80
m_pag  := 1
nOrdem := aReturn[8]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o cabecalho.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1 := "Filial  Mat     Nome                               C.Custo       Data Adm       "
cabec2 := "                                                                                "
//*****     XXX X-------------X XX.XX.XX  X-----------------------X XXX,XXX,XXX.XX   XXX,XX
//*****                1         2         3         4         5         6         7         8         9         0         1         2         3
//*****    0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012


cQuery:=" SELECT * FROM " + RetSqlName("SRA")
cQuery+=" WHERE RA_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
cQuery+=" AND RA_MAT BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"
cQuery+=" AND RA_CC BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
cQuery+=" AND RA_ADMISSA BETWEEN '"+DTOS(MV_PAR07)+"' AND '"+DTOS(MV_PAR08)+"'"
cQuery+=" AND D_E_L_E_T_ <> '*'"
If nordem == 1
cQuery+=" ORDER BY RA_FILIAL, RA_CC, RA_NOME"                                                                         
Endif
If nordem == 2                                                                                                
cQuery+=" ORDER BY RA_FILIAL,RA_NOME"
Endif
If nordem == 3
cQuery+=" ORDER BY RA_FILIAL,RA_CC,RA_ADMISSA"
Endif
If nordem == 4
cQuery+=" ORDER BY RA_FILIAL,RA_ADMISSA
Endif

TCQUERY cQuery NEW ALIAS "TRB"

dBsELECTaREA("TRB")
DbGoTop()

Do While !Eof()
	
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif                                                                                                            
	
	li := li + 1
	@ li, 000 PSAY trb->ra_filial
	@ li, 008 PSAY trb->ra_mat
	@ li, 016 PSAY trb->ra_nome
	@ li, 050 PSAY trb->ra_cc
	@ li, 065 PSAY ctod(substr(trb->ra_admissa,7,2)+"/"+substr(trb->ra_admissa,5,2)+"/"+substr(trb->ra_admissa,1,4))
//    @ li, 078 PSAY  FBuscaCpo("SX5", 1, xFilial("SX5")+ "27" + TRB->RA_RESCRAI, "X5_DESCRI")
	
	DbSelectArea("trb")
	DbSkip()
Enddo

IF li!=80
	Roda(0,"",Tamanho)
Endif
                                                                                                                           
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif
MS_FLUSH() //Libera fila de relatorios em spool (Tipo Rede Netware)

//*FIM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Substituido pelo assistente de conversao do AP5 IDE em 24/07/00 ==> Function ValidPerg
Static Function ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Filial    De  ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
AADD(aRegs,{cPerg,"02","Filial    Ate ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
AADD(aRegs,{cPerg,"03","Matricula De  ?","","","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"04","Matricula Ate ?","","","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"05","C Custo De    ?","","","mv_ch5","C",09,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","CTT",""})
AADD(aRegs,{cPerg,"06","C Custo Ate   ?","","","mv_ch6","C",09,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","CTT",""})
AADD(aRegs,{cPerg,"07","Admissao  De  ?","","","mv_ch7","D",08,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Admissao  Ate ?","","","mv_ch8","D",08,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})


DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	If !DbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j<=Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
DbSelectArea(cAlias)
Return
