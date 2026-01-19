#INCLUDE "PROTHEUS.CH"
#INCLUDE "rwmake.CH"
#Include 'Totvs.ch'

User Function CT270DLG()
	Local oDlgRec := PARAMIXB
	Local nNCmp:=0
    Local nNN:= 0
	Local aCampoOff := {"cCtq_ItOri","cCtq_ItPar"}
	For nNCmp:=1 to Len(aCampoOff)
        cCmpTmp := aCampoOff[nNCmp]
		nNN := ascan(oDlgRec:acontrols,{|x| upper(alltrim(x:CREADVAR)) = upper(cCmpTmp)})
		if(nNN > 0)
			oDlgRec:acontrols[nNN]:bWhen := {|| .T. = .F.}
		EndIF
	Next
Return(oDlgRec)
