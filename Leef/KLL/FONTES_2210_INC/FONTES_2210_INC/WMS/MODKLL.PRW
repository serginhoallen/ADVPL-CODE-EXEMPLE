#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "AP5MAIL.CH"

User Function MODKLL()

	Local _lViaJob := IsBlind() // Se é sem interface

	If !_lViaJob

		If !Pergunte( "MODKLL", !_lViaJob )
			Return()
		EndIf

	    Processa( {|| xCriaFile( _lViaJob ) }, "Processando..." )

	EndIf

Return()


Static Function xCriaFile( lViaJob )

	Local aArea       := GetArea()
    Local nAux        := 0
    Local oFWMsExcel
    Local oExcel
    Local cDiretorio  := Iif( lViaJob, "\system\", mv_par01 )
    Local cArquivo    := 'modkll.xml'
    Local cArqFull    := AllTrim( cDiretorio ) + cArquivo
    Local cWorkSheet  := "Horas MOD"
    Local cTable      := ""
    Local aColunas    := {}
    Local aEstrut     := {}
    Local aLinhaAux   := {}
    Local cTitulo     := ""
    Local nTotal      := 0
    Local nAtual      := 0

	Private cAliasX3 := GetNextAlias()

    cTable  := "Horas MOD de "+ DtoC(mv_par03) +" a "+ DtoC(mv_par04)

	cQryAux := "SELECT DISTINCT H6_OP, H6_PRODUTO,H6_OPERAC,H6_RECURSO,H6_QTDPROD,'MOD' || H1_CCUSTO AS MOD,"
	cQryAux += "H6_TEMPO,(G2_TEMORI*H6_QTDPROD) AS TEMPO_PADRAO,TO_DATE(H6_DATAFIN, 'YYYYMMDD') AS DATA "
	cQryAux += "FROM SH6010 A "
	cQryAux += "LEFT OUTER JOIN SH1010 B ON H6_RECURSO = H1_CODIGO "
	cQryAux += "LEFT OUTER JOIN SG2010 C ON H6_PRODUTO || H6_OPERAC = G2_PRODUTO || G2_OPERAC "
	cQryAux += "LEFT OUTER JOIN SB1010 D ON H6_PRODUTO = B1_COD "
	cQryAux += "WHERE H6_DATAFIN BETWEEN  '"+ DtoS(mv_par03) +"' AND '"+ DtoS(mv_par04) +"' "
	cQryAux += "AND A.D_E_L_E_T_ <> '*' "
	cQryAux += "AND B.D_E_L_E_T_ <> '*' "
	cQryAux += "AND C.D_E_L_E_T_ <> '*' "
	cQryAux += "AND D.D_E_L_E_T_ <> '*' "
	cQryAux += "AND H6_RECURSO NOT LIKE '900%' "
	cQryAux += "AND B1_OPERPAD = G2_CODIGO "
	If !Empty( mv_par07 )
		cQryAux += "AND H6_OP = '"+ mv_par07 +"' "
	EndIf
	cQryAux += "ORDER BY H6_OP, H6_OPERAC"

	TCQuery cQryAux New Alias "QRY_AUX"

	OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,cAliasX3,"SX3",Nil,.F.)

	dbSelectArea(cAliasX3)
	(cAliasX3)->(dbSetOrder(2))

	aEstrut := QRY_AUX->( dbStruct() )

	If !lViaJob
		ProcRegua( Len( aEstrut ) )
	EndIf

	For nAux := 1 To Len( aEstrut )

		If !lViaJob
			IncProc("Incluindo coluna "+ cValToChar( nAux ) +" de "+ cValToChar( Len( aEstrut ) ) +"...")
		EndIf

		cTitulo := ""

		// Posicionar no campo
		If (cAliasX3)->( dbSeek( aEstrut[nAux][1] ) )
			cTitulo := Alltrim( (cAliasX3)->X3_TITULO )

			If (cAliasX3)->X3_TIPO == 'D'
				TCSetField("QRY_AUX", aEstrut[nAux][1], "D")
			EndIf
		Else
			cTitulo := Capital( Alltrim( aEstrut[nAux][1] ) )
		EndIf

		aAdd( aColunas, cTitulo )
	Next

	//Criando o objeto que irá gerar o conteúdo do Excel
	oFWMsExcel := FWMSExcel():New()
	oFWMsExcel:AddworkSheet(cWorkSheet)
	oFWMsExcel:AddTable(cWorkSheet, cTable)

	//Adicionando as Colunas
	For nAux := 1 To Len( aColunas )
		oFWMsExcel:AddColumn( cWorkSheet, cTable, aColunas[nAux], 1, 1 )
	Next

	//Definindo o total da barra
	If !lViaJob
		DbSelectArea("QRY_AUX")
		QRY_AUX->(DbGoTop())
		Count To nTotal
		ProcRegua(nTotal)
		nAtual := 0
	EndIf

	QRY_AUX->( dbGoTop() )

	While !QRY_AUX->( EoF() )

		If !lViaJob
			nAtual++
			IncProc("Processando registro "+cValToChar(nAtual)+" de "+cValToChar(nTotal)+"...")
		EndIf

		//Criando a linha
		aLinhaAux := Array( Len( aColunas ) )

		For nAux := 1 To Len( aEstrut )
			aLinhaAux[nAux] := &("QRY_AUX->"+ aEstrut[nAux][1])
		Next

		//Adiciona a linha no Excel
		oFWMsExcel:AddRow( cWorkSheet, cTable, aLinhaAux )

		QRY_AUX->( dbSkip() )
	EndDo

	//Ativando o arquivo e gerando o xml
	oFWMsExcel:Activate()
	oFWMsExcel:GetXMLFile( cArqFull )

	//Se tiver o excel instalado
	If !lViaJob .And. MsgYesNo("Deseja abrir o arquivo agora?", "Abrir Arquivo")

		If ApOleClient("msexcel")
			oExcel := MsExcel():New()
			oExcel:WorkBooks:Open(cArqFull)
			oExcel:SetVisible(.T.)
			oExcel:Destroy()
		Else
			//Se existir a pasta do LibreOffice 5
			If ExistDir("C:\Program Files (x86)\LibreOffice 5")
				WaitRun('C:\Program Files (x86)\LibreOffice 5\program\scalc.exe "'+cDiretorio+cArquivo+'"', 1)

			//Senão, abre o XML pelo programa padrão
			Else
				ShellExecute("open", cArquivo, "", cDiretorio, 1)
			EndIf
		EndIf

	EndIf

	QRY_AUX->( dbCloseArea() )

    RestArea(aArea)

Return( Nil )
