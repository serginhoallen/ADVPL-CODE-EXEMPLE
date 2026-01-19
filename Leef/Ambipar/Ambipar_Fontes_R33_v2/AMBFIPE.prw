#include 'protheus.ch'
#include 'parmtype.ch'

User Function AMBFIPE()
	Local   aArea			:=  GetArea()
	Local   aAreaST9		:=  ST9->(GetArea())
	Local 	nOpcao 			:= 0

	Define MsDialog oDlg1 Title OemToAnsi( "Importação da tabela FIPE a Partir do Arquivo Texto ") From 15 , 30 To 25,75 Of oMainwnd 

	Activate MsDialog oDlg1 On Init EnchoiceBar( oDlg1 , ;
												{ | | nOpcao := 1 , oDlg1:End()  } , ; //Confirmar
												{ | | oDlg1:End() } )//Cancelar

	If nOpcao == 1
		Processa( { || fTextProc( ) } )
	Endif

	RestArea(aAreaST9)
	RestArea(aArea)

return

static function fTextProc()
	Local	aFiltro 		:= {}
	Local	cArquivo		:=	""
	Local 	nNumLinhas		:= 	0
	Local	cTexLine		:=	""
	Local	aInfos			:=	{}
	Local	nI				:=	0
	Local	lGrava 			:= .F.
	Local	nLin			:=	0
	Local	cLin			:= ''
	Local	lDuplica		:= .F.
	Local 	cQuery			:= ''
	Local 	cAliasQRY		:= 	GetNextAlias()

	cArquivo 	:=	cGetFile("Todos (*.csv)|*.csv|","Pesquisa arquivos",0,,.T., GETF_LOCALHARD + GETF_NETWORKDRIVE)

	FT_FUSE(cArquivo)
	FT_FGOTOP()

	nNumLinhas	:= FT_FLastRec()
	ProcRegua( nNumLinhas )

	FT_FGOTOP()

	While !FT_FEOF()
		nLin ++
		IncProc("Carregando Dados Fornecidos...")
		If nLin > 0
			cTexLine := FT_FREADLN()
			lGrava := .F.

			If Empty(AllTrim(cTexLine))
				FT_FSKIP()
				Loop
			EndIf

			// evita duplicitade de informação dentro do array
			aFiltro := StrTokArr( cTexLine , ";" )
			if !ASCAN(aInfos,{|x| x[1] == aFiltro[1]})
				For nI := 1 to Len(aFiltro)
					aFiltro[nI] := Alltrim(aFiltro[nI])
				Next nI
				aadd(aInfos, aFiltro )
			else
				//Ativa alerta e monta linha de mensagem de linhas duplicadas no arquivo CSV
				lDuplica := .T.
				if cLin == ''
				   cLin := alltrim(aFiltro[1])
				elseif AT(alltrim(aFiltro[1]),cLin) == 0 
				   cLin := cLin + ', ' + alltrim(aFiltro[1])
				endif 
			endif

		EndIf
		FT_FSKIP()
	endDo
	
	if lDuplica
		Alert("Há Códigos Duplicados no Arquivo Fornecido (" + cLin + ")." + CRLF + "Esses Códigos Serão Considerados apenas uma vez.")
	endif

	ProcRegua( len(aInfos) )
	
	// Alimenta tabela com os dados do CSV
	for nI := 1 to len(aInfos)
		IncProc("Alimentando Informações no Sistema...")
		cQuery := " SELECT ST9.R_E_C_N_O_  RECNO"
		cQuery += "   FROM " + RetSqlName("ST9") + " ST9 "
		cQuery += "   WHERE ST9.T9_CODBEM = '" + aInfos[nI][01] + "'"
		cQuery += "     AND ST9.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQRY, .F., .T.)
		While (cAliasQry)->( !Eof() )
			ST9->(dbGoTo((cAliasQRY)->RECNO))
			RecLock('ST9', .F.)
			ST9->T9_VALVENA := VAL(aInfos[nI][3])
			ST9->T9_VALCPA	:= VAL(aInfos[nI][3])
			ST9->T9_FIPE	:= aInfos[nI][2]
			MsUnLock()
			(cAliasQry)->( DbSkip() )
		Enddo
		(cAliasQRY)->( dbCloseArea() )
	next nI

return