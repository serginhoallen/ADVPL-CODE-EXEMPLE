#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

User Function InSql(cAux)    

	cAux:=STRTRAN(Alltrim(cAux),"\","/")
	cAux:=STRTRAN(cAux,";","/")
	cAux:=STRTRAN(cAux,"|","/")
	cAux1  := ''
	Do While .T.
		nPos    := At('/',cAux)
		If nPos = 0
			Exit
		Endif                                 
		If !empty(cAux1).and.!empty(Substr(cAux,1,nPos-1))
			cAux1+=','
		End
		cAux1  += "'"+Substr(cAux,1,nPos-1)+"'"
		cAux := Substr(cAux,nPos+1)
	End                 
	If !empty(Substr(cAux,1,Len(cAux)-1))
		If !empty(cAux1)
			cAux1+=','
		End
		cAux1 +=( "'"+Substr(cAux,1,Len(cAux)-1)+"'")
	end
Return cAux1


/*
//------------------------------------------------------
USER Function InSql(cInSql, nLenCpo, cChrSep)
//------------------------------------------------------
Local cInRet := ""
LOCAL nForIn := 0        

cInSql:=STRTRAN(Alltrim(cInSql),"\","/")
cInSql:=STRTRAN(cInSql,";","/")
cInSql:=STRTRAN(cInSql,"|","/")

IF nLenCpo==NIL
	nLenCpo := 1
END
IF cChrSep==NIL
	cChrSep:= "/"
END

If At(cChrSep, cInSql) == 0
	
	For nForIn := 1 To Len(cInSql) Step nLenCpo
		If Len(cInRet) > 0
			cInRet += ", "
		Endif
		
		cInRet += "'" + SubStr(cInSql, nForIn, nLenCpo) + "'"
		
	Next
Else
	cInRet := "'" + StrTran(cInSql, cChrSep, "', '") + "'"
EndIf

Return(cInRet)
  */
