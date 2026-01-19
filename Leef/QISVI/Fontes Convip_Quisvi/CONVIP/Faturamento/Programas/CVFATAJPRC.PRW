#include "rwmake.ch"
*******************************************************************
***  SIGA ADVANCED - Modulo FATURAMENTO                         ***
***                                                             ***
***  Empr.: CONVIP                                              ***
***  Nome.: CVFATAJPRC.PRW                                      ***
***  Descr: Analise e Ajusta o Preco de Venda do Produto        ***
***  Autor: Alexandre Antunes de Lima - Consultor               ***
***  Data : 13/06/2005                                          ***
*******************************************************************
User Function CvFAjPrc

Local ale
INCLUI := .T.  // Variavel de uso interno do Microsiga

A_EXCLUI := {} // Registros no SZ5 que foram excluidos do Temporario
// para tratamento no fim do programa

SX1_Cad()  // Cadastra parametros

cPerg := "CVAPRC"   // Parametros para Selecao de Registros
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros      (CVAPRC)           ³
//³ mv_par01             Data Inicial       ?                    ³
//³ mv_par02             Data Final         ?                    ³
//³ mv_par03             Perc. Reajuste     ?                    ³
//³ mv_par04             Produto Iniciala   ?
//³ mv_par05             Produto Final      ?                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

//   If !MsgBox("Confirma Processamento?","Confirmacao","YESNO")
//      Return NIL
//   EndIf

//-------------> Dialogo com usuario

@ 000,000 TO 140,300 DIALOG oDlg1 TITLE "Analise de Reajuste de Preco"
@ 010,015 Psay "Este Programa Gera Informacoes para a Analise"  //color "R/W"   //-------------> Botoes de Confirmacao
@ 020,015 Psay "e processamento dos Precos."     //color "R/W"
@ 040,020 BMPBUTTON TYPE 5 ACTION Pergunte(cPerg)
@ 040,060 BMPBUTTON TYPE 1 ACTION fExecutar()
@ 040,100 BMPBUTTON TYPE 2 ACTION Close(oDlg1)

ACTIVATE DIALOG oDlg1 CENTERED

Return NIL

//-------------> Processar Informacoes
Static Function fExecutar

V_DTAINI := mv_par01                                 //  Data Inicial       ?
V_DTAFIM := mv_par02                                 //  Data Final         ?
V_VALMIN := mv_par03                                 //  Perc. Reajuste     ?
V_PRODIN := mv_par04                                 //  Produto Inicial    ?
V_PRODFM := mv_par05                                 //  Produto Final      ?

//Close(oDlg1)

Processa( {|| Carregar() },"Carregando Entradas" )  // Carrega Arquivo Temporario com as Informacoes

//-------------> Matriz para Browse
aCampos := {}
aadd(aCampos,{"C_OK"      ,"X"           ,"@!"})
aadd(aCampos,{"C_CLIENTE" ,"Cliente","@!"})
aadd(aCampos,{"C_LOJA" ,"Loja","@!"})
aadd(aCampos,{"C_DESCCLI" ,"Nome","@!"})
aadd(aCampos,{"C_PRODUTO" ,"Produto"     ,"@!"})
aadd(aCampos,{"C_DESCPRO" ,"Desc.Produto","@!"})
aadd(aCampos,{"C_PRECOATU","Preco Atual" ,"@E 999.999"})
aadd(aCampos,{"C_PRECONOV","Novo Preco"  ,"@E 999.999"})
aadd(aCampos,{"C_DTVINI","Dt.Vig.Inicial","@E 99/99/9999"})
aadd(aCampos,{"C_DTVFIM","Dt.Vig.Final","@E 99/99/9999"})
aadd(aCampos,{"C_MOEDA","Moeda","@E 99"})
aadd(aCampos,{"C_COND","Cond.Pgto.","@!"})
aadd(aCampos,{"C_DESCOND","Descr.Pgto.","@!"})
aadd(aCampos,{"C_HORA","Hora","@!"})
//300,620
//-------------> Dialogo com usuario
@000,000 TO 300,720 DIALOG oDlg2 TITLE "Analise dos Precos de Vendas"
@000,000 TO 150,300 BROWSE "TMP" FIELDS aCampos
@010,300 BUTTON "_Imprimir"        SIZE 55,15 ACTION Execute(Imprime)
@040,300 BUTTON "_Excluir"         SIZE 55,15 ACTION fExcluir()
//@065,300 BUTTON "A_tivar"          SIZE 55,15 ACTION Execute(Ativar)
@100,300 BUTTON "_Salvar"          SIZE 55,15 ACTION fFimSalvar()
@130,300 BUTTON "Sai_r"            SIZE 55,15 ACTION fAbandonar()

ACTIVATE DIALOG oDlg2 CENTERED

DbSelectArea("TMP")
DbCloseArea("TMP")
//fErase(cNomTmp+".DBF")
//fErase(cNomTmp+".CDX")

Return NIL

//-------------------------------------------------------------------
//------------> Carrega Informacoes em Temporario
//-------------------------------------------------------------------

Static Function Carregar

//-----------------------> Criar Temporario <-----------------------------
aEstru := {}              // Matriz para Estrutura
aadd(aEstru,{"C_OK"      ,"C",01,0})
aadd(aEstru,{"C_CLIENTE" ,"C",06,0})
aadd(aEstru,{"C_LOJA"    ,"C",02,0})
aadd(aEstru,{"C_DESCCLI" ,"C",20,0})
aadd(aEstru,{"C_PRODUTO" ,"C",15,0})
aadd(aEstru,{"C_DESCPRO" ,"C",25,0})
aadd(aEstru,{"C_PRECOATU","N",08,3})
aadd(aEstru,{"C_PRECONOV","N",08,3})
aadd(aEstru,{"C_DTVINI","D",08,0})
aadd(aEstru,{"C_DTVFIM","D",08,0})
aadd(aEstru,{"C_MOEDA","N",02,0})
aadd(aEstru,{"C_COND","C",03,0})
aadd(aEstru,{"C_DESCOND","C",20,0})
aadd(aEstru,{"C_HORA","C",08,0})
cNomTmp := CriaTrab(aEstru,.t.)  // Cria Arquivo Temporario RDMAKE
Use &cNomTmp new Exclusive alias TMP
Index On C_CLIENTE+C_PRODUTO TAG IND1 to &cNomTmp
Set Index to &cNomTmp
//------------------------------------------------------------------------

DbSelectArea("SA1")        // Fornecedores
DbSetOrder(1)              // Codigo

DbSelectArea("SB1")        // Produtos
DbSetOrder(1)              // Codigo

DbSelectArea("SZD")        // Itens de Notas Fiscais de Entrada
dbGoTop()

ProcRegua(LastRec())

While !Eof()
	IncProc()
	If Dtos(SZD->ZD_DTFVIGE) >= Dtos(V_DTAINI) .And.  Dtos(SZD->ZD_DTFVIGE) <= Dtos(V_DTAFIM)
		If SZD->ZD_CODPROD >= V_PRODIN .And. SZD->ZD_CODPROD <= V_PRODFM
			
			DbSelectArea("SA1")
			DbSeek(xFilial()+SZD->ZD_CLIENTE+SZD->ZD_LOJA)
			
			DbSelectArea("TMP")
			
			RecLock("TMP",.T.)
			TMP->C_OK       :=	""
			TMP->C_CLIENTE  :=	SZD->ZD_CLIENTE
			TMP->C_LOJA		:=	SZD->ZD_LOJA
			TMP->C_DESCCLI  :=	SA1->A1_NOME
			TMP->C_PRODUTO  :=	SZD->ZD_CODPROD
			TMP->C_DESCPRO  :=	SZD->ZD_DESCR
			TMP->C_PRECOATU :=	SZD->ZD_QUANT
			TMP->C_PRECONOV :=	SZD->ZD_QUANT * ((MV_PAR03/100)+1)
			TMP->C_DTVINI   :=	SZD->ZD_DTAENT
			TMP->C_DTVFIM   :=	SZD->ZD_DTFVIGE
			TMP->C_MOEDA	:=	SZD->ZD_MOEDA
			TMP->C_COND		:=	SZD->ZD_COND
			TMP->C_DESCOND	:=	SZD->ZD_DESCOND
			TMP->C_HORA		:=	SZD->ZD_HORA
			MsUnLock()

		EndIf
	ElseIf SZD->ZD_DTFVIGE == Ctod("  /  /    ")
		If SZD->ZD_CODPROD >= V_PRODIN .And. SZD->ZD_CODPROD <= V_PRODFM
			
			DbSelectArea("SA1")
			DbSeek(xFilial()+SZD->ZD_CLIENTE+SZD->ZD_LOJA)
			
			DbSelectArea("TMP")
			
			RecLock("TMP",.T.)
			
			TMP->C_OK       := "X"
			TMP->C_CLIENTE  := SZD->ZD_CLIENTE
			TMP->C_LOJA		:=	SZD->ZD_LOJA
			TMP->C_DESCCLI  := SA1->A1_NOME
			TMP->C_PRODUTO  := SZD->ZD_CODPROD
			TMP->C_DESCPRO  := SZD->ZD_DESCR
			TMP->C_PRECOATU := SZD->ZD_QUANT
			TMP->C_PRECONOV := SZD->ZD_QUANT * ((MV_PAR03/100)+1)
			TMP->C_DTVINI   := SZD->ZD_DTAENT
			TMP->C_DTVFIM   := SZD->ZD_DTFVIGE
			TMP->C_MOEDA	:=	SZD->ZD_MOEDA
			TMP->C_COND		:=	SZD->ZD_COND
			TMP->C_DESCOND	:=	SZD->ZD_DESCOND
			TMP->C_HORA		:=	SZD->ZD_HORA
			MsUnLock()
		EndIf
		
	EndIf
	DbSelectArea("SZD")
	DbSkip()
End

DbSelectArea("TMP")
DbGoTop()

dlgRefresh(oDlg1)

Return NIL


//-------------------------------------------------------------
//------------> Imprimir relatorio
//-------------------------------------------------------------
Static Function Imprime
ExecBlock("EST002")
DbSelectArea("TMP")
DbSetorder(1)
DbGoTop()
dlgRefresh(oDlg1)

Return NIL

//-------------------------------------------------------------
//------------> Salvar Informacoes no Produto
//-------------------------------------------------------------

Static Function fFimSalvar

dbSelectArea("TMP")
dbGoTop()

While !Eof()
	dbSelectArea("SZD")
	dbSetOrder(2)
	dbSeek(xFilial("SZD")+TMP->C_CLIENTE+TMP->C_LOJA+TMP->C_PRODUTO)
	
	If !Eof()
		While TMP->C_CLIENTE+TMP->C_LOJA+TMP->C_PRODUTO == SZD->ZD_CLIENTE+SZD->ZD_LOJA+SZD->ZD_CODPROD
			If SZD->ZD_DTFVIGE == Ctod("  /  /    ")
				dbSelectArea("SZD")
				RecLock("SZD",.F.)
					SZD->ZD_DTFVIGE := dDataBase
				MsUnLock()
			EndIf
			dbSkip()
		End
	EndIf
	DbSelectArea("TMP")
	DbSkip()
End

dbSelectArea("TMP")
dbGoTop()

While !Eof()
	dbSelectArea("SZD")
	RecLock("SZD",.T.)
		SZD->ZD_FILIAL	:=	xFilial("SZD")
		SZD->ZD_CLIENTE	:=	TMP->C_CLIENTE
		SZD->ZD_LOJA	:=	TMP->C_LOJA
		SZD->ZD_CODPROD	:=	TMP->C_PRODUTO
		SZD->ZD_DESCR	:=	TMP->C_DESCPRO
		SZD->ZD_QUANT	:=	TMP->C_PRECONOV
		SZD->ZD_DTAENT	:=	dDataBase
		SZD->ZD_MOEDA	:=	TMP->C_MOEDA
		SZD->ZD_COND	:=	TMP->C_COND
		SZD->ZD_DESCOND	:=	TMP->C_DESCOND
		SZD->ZD_HORA	:=	TMP->C_HORA
	MsUnLock()
	DbSelectArea("TMP")
	DbSkip()
End

dlgRefresh(oDlg1)
Close(oDlg2)

Return NIL

//-------------------------------------------------------------
//------------> Abandonar Informacoes
//-------------------------------------------------------------
Static Function fAbandonar

If !MsgBox("Sair do Sistema?","Abandonar","YESNO")
	Return NIL
EndIf

Close(oDlg2)

Return NIL

//-------------------------------------------------------------
//------------> Excluir Item
//-------------------------------------------------------------
Static Function fExcluir

If !MsgBox("Excluir Item da Lista?","Excluir","YESNO")
	Return NIL
EndIf

Delete
//DbGoTop()

dlgRefresh(oDlg1)

Return NIL

//-------------------------------------------
//---------------> Cadastro de parametros SX1

Static function sx1_cad()

cARQ   := alias()   // Salva Alias do Arquivo Atual

cGRUPO := "CVAPRC"  // Alterar para nome parametros do RDMAKE

dbselectarea("SX1") // Arquivo de parametros
dbsetorder(1)
dbseek(cGRUPO,.T.)
if found()
	dbselectarea(cARQ)
	return NIL
endif

tt       := 0                              // Tentativas de bloqueio

nORDEM   := 0                              // Numero de Ordem

// -------> Array     @00,000 say s contendo dados dos parametros

mPERGUNT := {"Data Inicial       ?",;
"Data Final         ?",;
"Perc. Reajuste     ?",;
"Produto Inicial    ?",;
"Produto Final      ?"}


mVARIAVL := {"mv_ch1","mv_ch2","mv_ch3","mv_ch4","mv_ch5"}
mTIPO    := {"D","D","N","C","C"}
mTAMANHO := {08,08,08,15,15}
mDECIMAL := {00,00,03,00,00}
mGSC     := {"G","G","G","G","G"}
mDEF01   := {"","","","",""}
mDEF02   := {"","","","",""}
mDEF03   := {"","","","",""}
mVAR01   := {"mv_par01","mv_par02","mv_par03","mv_par04","mv_par05"}

// Grava Parametros
for nORDEM := 1 to len(mPERGUNT)
	for tt := 1 to 6
		if reclock("SX1",.T.)
			replace X1_GRUPO   with cGRUPO
			replace X1_ORDEM   with strzero(nORDEM,2)
			replace X1_PERGUNT with mPERGUNT[nORDEM]
			replace X1_VARIAVL with mVARIAVL[nORDEM]
			replace X1_TIPO    with mTIPO[nORDEM]
			replace X1_TAMANHO with mTAMANHO[nORDEM]
			replace X1_DECIMAL with mDECIMAL[nORDEM]
			replace X1_GSC     with mGSC[nORDEM]
			replace X1_DEF01   with mDEF01[nORDEM]
			replace X1_DEF02   with mDEF02[nORDEM]
			replace X1_DEF03   with mDEF03[nORDEM]
			replace X1_VAR01   with mVAR01[nORDEM]
			dbunlock()
			exit
		endif
	next
next
dbcommit()
dbselectarea(cARQ)

return NIL
