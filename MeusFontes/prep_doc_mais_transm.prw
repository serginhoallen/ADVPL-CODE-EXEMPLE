#include "RWMAKE.CH"
#include "TOPCONN.CH"

////////////////////////////////////////////////////
//        Sérgio Simões- Desenvolvedor ADVPL      //
//        SOSYS - Business Insight                //
//               07/01/2025                       //
////////////////////////////////////////////////////

User Function M460FIM()

	Local cperg  := 'MT461B'
	Local dData  :=  ""
	Local cHora  :=  ""

	Private cNF    :=  ""
	Private cSerie :=  ""

	Pergunte(cPerg, .F.) //Pego os parametros da montagem da carga

	dData :=  MV_PAR14  // Data da NF
	cHora :=  MV_PAR15  // Hora da NF

	dbSelectArea("SF2")
	dbSetOrder(1)
	IF DbSeek(xFilial("SF2")+SF2->F2_DOC+SF2->F2_SERIE)  //Me posiciono na NF
		RecLock("SF2",.F.)
		SF2->F2_DTSAIDA := dData
		SF2->F2_HRSAIDA := cHora
		MsUnlock("SF2")
		dbSelectArea("SF2")
	ENDIF

	cNF    := SF2->F2_DOC
	cSerie := SF2->F2_SERIE

	sfTransNFe()

Return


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


	cAmbiente	:= getCfgAmbiente(@cError, cIdEnt, cModelo)

	if( !empty(cAmbiente))

		cModalidade := getCfgModalidade(@cError, cIdEnt, cModelo)

		if( !empty(cModalidade) )
			cVersao		:= getCfgVersao(@cError, cIdEnt, cModelo)

			lOk := !empty(cVersao)

		endif
	endif

	cRetorno := SpedNFeTrf("SF2",;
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
