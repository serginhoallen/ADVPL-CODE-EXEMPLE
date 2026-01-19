#Include "Ctba500.Ch"
#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01
#include "topconn.ch"

User Function _RH_PLRFIM()

//cPerg:= padr("GERSEG",len(SX1->X1_GRUPO)," ")
cPerg        :=  padr("PLRFIM",len(SX1->X1_GRUPO)," ")
ValidPerg()
Pergunte(cPerg,.F.)

#IFDEF WINDOWS // Monta a tela do Windows
	
	@ 0,0 TO 135,360 DIALOG oDlg TITLE " Atencao! " // Define janela
	@ 01,02 TO 45,178 // Define box
	// Exibe msg na janela
	@ 10,10 Say " Este programa ira gerar os Valores referentes Contabilizacao      "
	@ 20,10 Say " dos Valores referente ao PLR                                      "
	@ 30,10 Say "                                                                   "
	
	// Define botoes...
	//	@ 50,090 BMPBUTTON TYPE 5 ACTION Pergunte("RH_ADTO") // Este botao executa as perguntas
	@ 50,120 BMPBUTTON TYPE 1 ACTION Continua() // Este botao executa a funcao Continua()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>     @ 50,120 BMPBUTTON TYPE 1 ACTION Execute(Continua) // Este botao executa a funcao Continua()
	@ 50,150 BMPBUTTON TYPE 2 ACTION oDlg:End() //Close(oDlg)       // Este botao fecha a janela e termina
	
	ACTIVATE DIALOG oDlg CENTERED // Ativa a janela
#ENDIF

Return


Static Function Continua()

#IFDEF WINDOWS
	oDlg:End() //Close(oDlg)
	Processa( {|| RunProc() } ) // Monta janela de percentual de processamento (Somente Windows) e chama a rotina RunProc()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>     Processa( {|| Execute(RunProc) } ) // Monta janela de percentual de processamento (Somente Windows) e chama a rotina RunProc()
#ENDIF

Return

Static Function RunProc()

cArq   := "C:\temp\plrfim.txt"
nHdl   := fCreate(cArq)

cQuery := "SELECT RD_FILIAL,RD_CC,RD_PD,RA_TPCONTR,SUM(RD_VALOR) AS VALOR FROM " + RetSqlName('SRD') + " SRD," + RetSqlName('SRA') + " SRA"
cQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
cQuery += " AND SRD.D_E_L_E_T_ <> '*'"
cQuery += " AND RD_DATARQ = '" + substr(dtos(ddatabase),1,6) + "'"
cQuery += " AND RD_ROTEIR = 'PLR'"
cQuery += " AND RD_FILIAL = " + xFilial("SRD")
cQuery += " AND RD_PD IN ('047','562')"
cQuery += " AND RD_FILIAL = RA_FILIAL"
cQuery += " AND RD_MAT = RA_MAT"
cQuery += " GROUP BY RD_FILIAL,RD_CC,RD_PD,RA_TPCONTR"
cQuery += " ORDER BY RD_FILIAL,RD_CC,RD_PD,RA_TPCONTR"

TCQUERY cQuery NEW ALIAS "_TRB4"

_trb4 -> (dbgoTop ())

Do while !eof()
	
	_CTB()
	
	DbSelectArea("_TRB4")
	DbSkip()
EndDo


_Trb4 -> (dbclosearea ())

fClose(nHdl)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os parametros do CON260 do SX1                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPerg2 := PADR("CON260",LEN(SX1->X1_GRUPO)," ")
u_Gr_SX1(cPerg2,"01",1,.T.)
u_Gr_SX1(cPerg2,"02",1,.T.)
u_Gr_SX1(cPerg2,"03",alltrim(cArq),.F.)
u_Gr_SX1(cPerg2,"04","8897",.F.)
u_Gr_SX1(cPerg2,"05",2,.T.)
u_Gr_SX1(cPerg2,"06",497,.F.)

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os parametros do CON260 do SX1                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPerg2 := PADR("CON260",LEN(SX1->X1_GRUPO)," ")
u_grvX1("01",1,cPerg2,.T.)
u_grvX1("02",1,cPerg2,.T.)
u_grvX1("03",alltrim(cArq),cPerg2,.F.)
u_grvX1("04","8897",cPerg2,.F.)
u_grvX1("05",2,cPerg2,.T.)
u_grvX1("06","498",cPerg2,.F.)
//u__Contab()
*/
//_trb -> (dbclosearea ())

//---------------//CHAMA CONTABILIZACAO TXT
CTBA500()
//------------------------------------------

Return

Static Function _Ctb()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera Linhas do TXT                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_Fim := CHR(13)+CHR(10)       // Caracter(es) para final de linha
_Debito   :="                     "
_Codigo   := "204"
_Tipo     := "X"

If _trb4->rd_pd == "047"
	_Credito:= "205050505005"
    _CcCred := Space(09)
    _cItemC := Space(03)
Else
	_Credito:= "105101005027"
    _CcCred := Space(09)
    _cItemC := Space(03)
Endif

If _trb4->rd_pd == "562"
	_Debito := "205050505005"
    _CcDeb  := Space(09)
    _cItemD := Space(03)
Else
	_Debito := IIF(substr(_trb4->rd_cc,1,3)$("115*117"),"305100515035","305051015035")
    _CcDeb  := _trb4->rd_cc
    _cItemD := IIF(substr(_trb4->rd_cc,1,3)$("115*117"),"796","932")
Endif

_Histor   := "VLR VERBA "+_trb4->rd_pd+"-"+POSICIONE("SRV",1,XFILIAL("SRV")+_trb4->rd_pd,"RV_DESC")+" "+SUBSTR(dtos(DDATABASE),5,2)+"/"+SUBSTR(dtos(DDATABASE),1,4)
_Valor    := StrZero((_trb4->valor*100),17,0)
_Resto    := Space(384)
cLin := _Codigo+_Tipo+_Credito+_Debito+_Histor+_Valor+_CcDeb+_CcCred+_cItemC+_cItemD+_Resto+_Fim
fWrite(nHdl,cLin,Len(cLin))

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg()
Local I
Local J

cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Matricula de       ?","                    ","                    ","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})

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
