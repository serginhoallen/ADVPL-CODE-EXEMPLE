#Include "RwMake.ch"
#Include "TopConn.ch"
#Include "Colors.ch"
#Include "ap5mail.ch"
#include 'protheus.ch'
#include "TOTVS.ch"
#Include 'FWMVCDef.ch'

User Function USCriaTMP(aCampos,aIndice,cAliasTmp)
***********************
	/*aCampos:
			[1]Nome
			[2]Tipo (C=Caracter, N=Numerico)
			[3]Tamanho
			[4]Decimal
		aIndice:
			[1]campo1+campo2+campo3...
			Tipo da informação caracter 
	*/
	Local oTmpTable
	Local cTmpAlias := ""
	Local nI := 0
	if ValType(cAliasTmp) == "C"
		cTmpAlias := cAliasTmp
	else
		cTmpAlias := GetNextAlias()
	endif 
	oTmpTable := FWTemporaryTable():New(cTmpAlias,aCampos)
	for nI := 1 To Len(aIndice)
		oTmpTable:AddIndex("ind"+cValToChar(nI),StrToKarr2(aIndice[nI],"+"))
	next nI
	oTmpTable:Create()
Return({oTmpTable,cTmpAlias})