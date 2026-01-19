#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ  ATUCG9  บAutor  ณGeorge S Rodrigues  บ Data ณ  08/03/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza a tabela CG9 com os dados do 					  บฑฑ
ฑฑบ            IBPT                                  					  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
USER FUNCTION ATUCG9()

LOCAL IBP_VALIDA := CTOD("  /  /  ")
LOCAL IBP_VERSAO := ''
LOCAL IBP_CODIGO := ''
LOCAL IBP_DESCR  := ''
LOCAL IBP_ALQNAC := 0
LOCAL IBP_ALQIMP := 0 

// TABELA IBPT
DBSELECTAREA("CLK")
DBSETORDER(1)
DBGOTOP()

IBP_VALIDA := CLK_DTFIMV
IBP_VERSAO := CLK_VERSAO

DO WHILE !EOF()
	
	IBP_CODIGO := CLK_CODNCM
	IBP_DESCR := CLK_DESCR
	IBP_ALQNAC := (CLK_ALQNAC+CLK_ALQEST)
	IBP_ALQIMP := (CLK_ALQIMP+CLK_ALQEST)
	
	DBSELECTAREA("CG9")
	RECLOCK("CG9",.F.)
	REPLACE CG9_CODIGO WITH IBP_CODIGO
	REPLACE CG9_DESCR  WITH IBP_DESCR
	REPLACE CG9_ALQNAC WITH IBP_ALQNAC
	REPLACE CG9_ALQIMP WITH IBP_ALQIMP
	REPLACE CG9_VALIDA WITH IBP_VALIDA
	REPLACE CG9_VERSAO WITH IBP_VERSAO
	MSUNLOCK()
	
	DBSELECTAREA("CLK")
	DBSKIP()
	
ENDDO
ALERT("ACABOU...")

RETURN()
