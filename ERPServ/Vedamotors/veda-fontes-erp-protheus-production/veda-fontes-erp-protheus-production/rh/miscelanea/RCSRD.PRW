/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Programa:		RCSRD
Autor:          Carlos
Data:           30/10/06
Descricao:      Cria a Tabela de fechamento mensal a partir da tabela SRD
Responsavel:	Marita
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
#include "rwmake.ch"
#include "topconn.ch"

User Function RCSRD()
Local j,i
If !MsgYesNO("Programa gera Tabela Fechamento Mensal. Deseja continuar?")
	Return
Endif

cTeste 	:= "SRD001"
PIS		:= ""                         
cMat	:= ""
DTNASC	:= DATE()
VALOR  	:= 0
nConta := 0
	Private aRegistros := {}
	Private aLista := {}
	Private i,j
	dbSelectArea("SX1")
	dbSetOrder(1)   
	cTeste := PADR(cTeste,10)
	AADD(aRegistros,{cTeste,"01","Ano/Mes a Gerar   ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
	For i:=1 to Len(aRegistros)
		If !dbSeek(cTeste+aRegistros[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j <= Len(aRegistros[i])
					FieldPut (j,aRegistros[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next

	
	AjustaPar(cTeste,aRegistros)
	
	If pergunte(cTeste,.t.)
		Processa({ || Converte() })
	Endif

Return

Static Function CONVERTE()
LOCAL nHandle  := 0, nConta := 0
LOCAL aStru := {}
Local ni


cQuery := ""
cQuery += "SELECT * "
cQuery += "FROM SRD010 "
cQuery += "WHERE D_E_L_E_T_ = '' "
cQuery += "AND RD_DATARQ = '"+mv_par01+"' "
cQuery += "ORDER BY RD_FILIAL,RD_MAT"
cQuery := ChangeQuery(cQuery)
If (Select("PLZ") <> 0)
	dbSelectArea("PLZ")
	dbCloseArea()
Endif
TCQuery cQuery NEW ALIAS "PLZ"
For ni := 1 to Len(aStru)
	If (aStru[ni,2] != "C")
		TCSetField("PLZ",aStru[ni,1],aStru[ni,2],aStru[ni,3],aStru[ni,4])
	Endif
Next ni
Procregua(1)

DbSelectArea("PLZ")
DbGotop()

While !EOF()	
	cStr := PLZ->RD_MAT
	Incproc("Lendo arquivo texto... aguarde..."+cStr)

	DbSelectArea("SRC")
	DBGOTOP()
    IF !dbseek(PLZ->RD_FILIAL+PLZ->RD_MAT+PLZ->RD_PD)
			RecLock('SRC',.T.)
			SRC->RC_FILIAL := PLZ->RD_FILIAL
			SRC->RC_MAT	  := PLZ->RD_MAT
			SRC->RC_PD     := PLZ->RD_PD
			SRC->RC_TIPO1  := PLZ->RD_TIPO1
			SRC->RC_HORAS  := PLZ->RD_HORAS
	    	SRC->RC_VALOR  := PLZ->RD_VALOR 
			SRC->RC_CC     := PLZ->RD_CC  
			SRC->RC_TIPO2  := PLZ->RD_TIPO2
			SRC->RC_DATA   := STOD(PLZ->RD_DATPGT)
			nConta++
			MSUNLOCK('SRC')	
	ENDIF	 	
	DbSelectArea("PLZ")
	DBSKIP()
End

msgstop("Quantidade de Registros copiados = "+str(nConta))

RETURN   



Static Function AjustaPar(cGrupo,aPer)
Local _l, _m,_k
	lRetu := .T.
	aReg  := {}
	dbSelectArea("SX1")
	If (FCount() == 41)
		For _l := 1 to Len(aPer)
			Aadd(aReg,{cGrupo,aPer[_l,02],aPer[_l,03],""        ,""        ,aPer[_l,4],aPer[_l,5],;
												aPer[_l,06],aPer[_l,07],aPer[_l,8],aPer[_l,9],aPer[_l,10],;
												aPer[_l,11],aPer[_l,12],""       ,""         ,aPer[_l,13],aPer[_l,14],;
												aPer[_l,15],""         ,""       ,aPer[_l,16],aPer[_l,17],aPer[_l,18],"","",;
												aPer[_l,19],aPer[_l,20],aPer[_l,21],""       ,""         ,aPer[_l,22],;
												aPer[_l,23],aPer[_l,24],""         ,""       ,aPer[_l,25],aPer[_l,26],"","","",""})
		Next _l
	Elseif (FCount() == 26)
		aReg := aPer
	Endif
	
	dbSelectArea("SX1")
	For _l := 1 to Len(aReg)
		If !dbSeek(cGrupo+StrZero(_l,02,00))
			RecLock("SX1",.T.)
			For _m := 1 to FCount()
				FieldPut(_m,aReg[_l,_m])
			Next _m
			MsUnlock("SX1")
		Elseif Alltrim(aReg[_l,3]) <> Alltrim(SX1->X1_PERGUNT)
			RecLock("SX1",.F.)
			For _k := 1 to FCount()
				FieldPut(_k,aReg[_l,_k])
			Next _k
			MsUnlock("SX1")
		Endif
	Next _l
	
Return lRetu
