#Include "totvs.ch"

User Function tstCGet()
 Local dData		:= DataValida(dDataBase,.F.) // valida se e' dia util
 Local cData		:= DToS(dData) + ".csv"
If dData = dDataBase
	   If Time() >= CValToChar(13) 
		  	cData := DToS(dDataBase) + ".csv"						// data atual
		  Else
			  cData := DToS(DataValida(dDataBase -1,.F.)) + ".csv"	// data anterior
		  EndIf 
EndIf
cTexto := httpGet("https://www4.bcb.gov.br/Download/fechamento/"+ cData) //, "",1200, aHeadStr, @cHeaderGet )
Alert(varInfo("Retorno httpGet", cTexto))   
return
