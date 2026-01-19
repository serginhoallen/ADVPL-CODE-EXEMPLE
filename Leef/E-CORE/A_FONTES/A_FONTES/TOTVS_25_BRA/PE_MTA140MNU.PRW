
User Function MTA140MNU()
	Local lPegXml  := Findfunction("U_XMLeef")
	if lPegXml
		aAdd(aRotina,{ "(e)Importar XML(Pre-Nota)", "U_XMLeef()", 0 , 2 , 0, .F.})
		aAdd(aRotina,{"Importar NFS-e","Processa({||U_XMLNFSE()},'Importa豫o NFS-e','Importando NFS-e...')" ,0,2,0,.F.})
	endif
Return
/*


If ExistBlock("MTA140MNU")
	ExecBlock("MTA140MNU",.F.,.F.)
EndIf

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//| Adiciona rotinas ao aRotina                                  |
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
If ExistBlock( "MT140ROT" )
*/
