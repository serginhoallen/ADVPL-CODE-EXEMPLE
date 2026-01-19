Static Function sfTransNFe()

	Local	lRetTrans	:= .T.
	Local	iX
	Local	cIdEnt		:=  RetIdEnti()
	Local	cAmbiente
	Local	cModalidade
	Local	cVersao
	Local	lOk			:= .F.
	Local	lEnd		:= .F.
	Local	cError		:= ""
	Local	cModelo		:= "55"
	Local	cErrorTrans	:= ""


	cAmbiente	:= getCfgAmbiente(@cError, cIdEnt, cModelo) //Pego o ambiente Prod/Homolog

	if( !empty(cAmbiente))

		cModalidade := getCfgModalidade(@cError, cIdEnt, cModelo) //Sefaz ou CTE

		if( !empty(cModalidade) )
			cVersao		:= getCfgVersao(@cError, cIdEnt, cModelo) //Versão do SEFAZ 

			lOk := !empty(cVersao)

		endif
	endif

	cRetorno := SpedNFeTrf("SF2",; //Função que realiza a transmissão da nota
		cSerie/*cSerie*/,;
		cNf/*cNotaIni*/,;
		cNf/*cNotaFim*/,;
		cIdEnt,;
		cAmbiente,;
		cModalidade,;
		cVersao,;
		@lEnd,;
		.F./*lCte*/,;
		.T.)

	If !("Você concluiu com sucesso a transmissão do Protheus para o TOTVS Services SPED." $ cRetorno)
		conout(cErrorTrans	+= cRetorno)
	Endif

	If !Empty(cErrorTrans) .and. !lExterna
		conout("Transmissão com problemas." + cErrorTrans,"Transmissão Sefaz!",ProcName(0) + "."  + Alltrim(Str(ProcLine(0))))
	Endif

	if empty(cErrorTrans)
		conout("Nota "+cNF+" Transmitida: "+cRetorno)
	endif

Return
