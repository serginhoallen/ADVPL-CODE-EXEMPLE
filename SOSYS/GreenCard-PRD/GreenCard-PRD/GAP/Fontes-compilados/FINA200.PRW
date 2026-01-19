#Include "Totvs.ch"

User Function FINA200()

aParam := PARAMIXB //{ aValores, nTotAbat, nTotAbImp }

	If  AllTrim(SE1->E1_PREFIXO)=="PRE"
		cMotBx := "PRE"
	Else
		//Tratamento de Juros + Acrescimo
		If Len(aParam) > 0
			If Len(aParam[1]) > 0
				If PARAMIXB[1,9] > 0 //campo juros do arquivo retorno do banco - sem o acrescimo
					nJuros := PARAMIXB[1,9] + SE1->E1_ACRESC
				ENDIF
			EndIf
		EndIF
	EndIf
Return
