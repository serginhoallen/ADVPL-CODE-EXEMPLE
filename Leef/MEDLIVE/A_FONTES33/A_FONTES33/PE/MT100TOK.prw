#Include 'Protheus.ch'

User Function MT100TOK()
Local lRet		:= .T.
Local cFornece	:= ""
Local cLoja		:= ""
Local cTipo		:= ""

//MemoWrite("C:\temp\aautocab.txt", VarInfo("aautocab", aautocab, , .F.))
//   MemoWrite("C:\temp\aautoitens.txt", VarInfo("aautoitens", aautoitens, , .F.))
//   alert("fiz")

//ALERT("na saida tudook lLoop é "+if(lLoop,"V","F"))



If FWIsInCallStack( "MATA103" )
	cFornece	:= CA100FOR
	cLoja		:= CLOJA
	cTipo		:= CTIPO

	IF !Empty(cFornece) .and. !Empty(cLoja)
		// Valida os Documentos por Segmento
		IF lRet
			lRet := U_FB001VLC(cFornece,cLoja, IIF(cTipo$"DB","C","F"))
		endif
	Endif
	
	// -- validacao adicionda por Alisson R. Teles em 28/07/15
	if lRet
		for _nX := 1 to len(aCols)
			
			lRet := u_validDE(_nX)
			
			if(!lRet)
				exit
			endIf
		next _nX
	endif
	
Endif

Return lRet

