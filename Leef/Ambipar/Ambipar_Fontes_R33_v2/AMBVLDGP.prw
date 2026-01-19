#include 'protheus.ch'
#include 'parmtype.ch'

user function AMBVLDGP(cCodGrupo, cNomeUsr, cCodUsr)
	Local	nI			:=	0
	Local	lRet		:=	.F.
	Local	aGrpUsers	:=	{} 
	
	Default	cNomeUsr	:=	cUserName
	Default	cCodUsr		:=	RetCodUsr()

	//Deixar essas duas linhas por causa da rotina que puxa o grupo de usuarios dentro da AMBVLDGP, dá erro de alias not exist
	dbSelectArea("SCR")
	dbSetOrder(1)
		
	aGrpUsers := UsrRetGrp(cNomeUsr, cCodUsr )
	
	For nI := 1 To Len( aGrpUsers )
		If ( aGrpUsers[ nI ] $ cCodGrupo ) .or. FwIsAdmin(cCodUsr)
			lRet := .T.
			Exit
		Endif
	Next nI 	
	
return(lRet)