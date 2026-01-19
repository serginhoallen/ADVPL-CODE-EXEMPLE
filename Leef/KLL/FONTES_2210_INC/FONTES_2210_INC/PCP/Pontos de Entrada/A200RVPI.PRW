#INCLUDE "TOTVS.CH"

/*---------------------------------------------+
| CRISTIANO OLIVEIRA | A200RVPI   | 10/09/2018 |
+--------------------+------------+------------|
| ATALHO P/ ROTEIRO DE OPERACOES NA TECLA F10  |
+---------------------------------------------*/

User Function A200RVPI()

Local cRet := ""

_cProduto := PARAMIXB[1] //(caractere) - Produto que a estrutura está sendo visualizada.
_cRevProd := PARAMIXB[2] //(caractere) - Revisão do produto que a estrutura está sendo visualizada.
_cProdPI  := PARAMIXB[3] //(caractere) - Produto intermediário a ter a revisão definida.
_cRevPI   := PARAMIXB[4] //(caractere) - Revisão atual do produto intermediário (conforme campo B1_REVATU).

	//Revisão a ser usada no PI
	cRet := _cRevPI

	//Tecla F10
	SETKEY(VK_F10, {|| ROTEOPER() })

	//Tecla F11
	SETKEY(VK_F11, {|| xSaldoF11() })

Return(cRet)

//Tela para visualização de Saldo na tela
Static Function xSaldoF11()

Local aAreaSG1  := SG1->( GetArea() )

Local cProduto := ""

	// COMPONENTE POSICIONADO
	nPosTree := oDbTree:CurrentNodeId
	_cLinhaT := oDBTree:GetCargo() //Pega a chave da linha

	nLenprod := TamSX3("G1_COD")[1]
	nLenTRT  := TamSX3("G1_TRT")[1]
	nPosINI  := nLenprod + nLenTRT + 1

	if nPosTree = "0000001"
		cProduto := ALLTRIM(SubStr(_cLinhaT, 1, TamSX3("G1_COD")[1]))
	else
		cProduto := ALLTRIM(SubStr(_cLinhaT, nPosIni, TamSX3("G2_PRODUTO")[1]))
	ENDIF

dbSelectArea("SB1")
dbSetOrder(1)
IF dbSeek(xFilial("SB1")+cProduto)

	MaViewSB2(SB1->B1_COD)
	
Endif

RestArea(aAreaSG1)

Return

//Tela do Roteiro de Operações - Ajuste novo Rafael Scheibler
Static Function ROTEOPER()

	Local oList
	Local aLinha := {}
	Local aListBox := {}
	Local cProdSG1 := ""
	Local cProdSG2 := ""
	Local nPosTree := 0
	Local cQrySG2  := ""
	// ASSIS 
    Local oViewPE:= FwViewActive()
//Local oVTREE := oView:GetViewObj("V_TREE")



	SETKEY(VK_F10, {||  })

	// PRODUTO ESTRUTURA
	cProdSG1 := SG1->G1_COD

	// COMPONENTE POSICIONADO
	nPosTree := oDbTree:CurrentNodeId
	_cLinhaT  := oDbTree:GetCargo() //Pega a chave da linha

	nLenprod := TamSX3("G1_COD")[1]
	nLenTRT  := TamSX3("G1_TRT")[1]
	nPosINI  := nLenprod + nLenTRT + 1

	if nPosTree = "0000001"
		cProdSG2 := ALLTRIM(SubStr(_cLinhaT, 1, TamSX3("G1_COD")[1]))
	else
		cProdSG2 := ALLTRIM(SubStr(_cLinhaT, nPosIni, TamSX3("G2_PRODUTO")[1]))
	ENDIF

	// ROTEIRO DE OPERACOES
	cQrySG2 := " SELECT SG2.G2_CODIGO,SG2.G2_PRODUTO,SG2.G2_DESCRI,SG2.G2_OPERAC,SG2.G2_RECURSO,SG2.G2_TEMORI,SG2.G2_SETUP,SG2.G2_MAOOBRA,SG2.G2_FERRAM " + CRLF
	cQrySG2 += " FROM "+ RetSqlName("SG2") + " SG2 INNER JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_COD = SG2.G2_PRODUTO AND SB1.B1_OPERPAD = SG2.G2_CODIGO " + CRLF
	cQrySG2 += " WHERE SG2.G2_FILIAL = '" + xFilial("SG2") + "' " + CRLF
	cQrySG2 += " AND SG2.G2_PRODUTO = '" + cProdSG2 + "' " + CRLF
	cQrySG2 += " AND SG2.D_E_L_E_T_ <> '*'  AND SB1.D_E_L_E_T_ <> '*' " + CRLF

	cQrySG2 += "ORDER BY SG2.G2_CODIGO,SG2.G2_OPERAC " + CRLF

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySG2),"TMPSG2",.T.,.T.)

	While TMPSG2->(!EOF())

		AAdd( aLinha, {TMPSG2->G2_CODIGO ,TMPSG2->G2_PRODUTO ,TMPSG2->G2_DESCRI ,TMPSG2->G2_OPERAC ,TMPSG2->G2_RECURSO ,TMPSG2->G2_TEMORI ,TMPSG2->G2_SETUP ,TMPSG2->G2_MAOOBRA ,TMPSG2->G2_FERRAM })

		TMPSG2->(DbSkip())
	EndDo

	TMPSG2->(DbCloseArea())

    // CLONE
    aListBox := ACLONE(aLinha)

	// VERIFICA SE EXISTEM OPERACOES DE ROTEIROS PARA EXIBIR A TELA
	If	Len(aListBox) > 0

		oDlg := MSDialog():New(000, 000, 500, 900, "ROTEIRO DE OPERACAO" ,,,,,,,,,.T.,,,)

		oFont  := TFont():New("Times New Roman",17,17,.T.,.F.,5,.T.,5,.T.,.F.)

		@ 005,005	ListBox	oList;
					Fields	Header "CODIGO", "PRODUTO", "DESCRICAO", "OPERACAO", "RECURSO", "TEMPO_ORI", "SETUP", "MAO_OBRA", "FERRAMENTA";
					Size	440,240;
					Pixel;
					Of		oDlg

		oList:SetArray(aListBox)
		oList:bLine := { || {;
							aListBox[oList:nAt,01],;
							aListBox[oList:nAt,02],;
   							aListBox[oList:nAt,03],;
							aListBox[oList:nAt,04],;
							aListBox[oList:nAt,05],;
							aListBox[oList:nAt,06],;
							aListBox[oList:nAt,07],;
							aListBox[oList:nAt,08],;
							aListBox[oList:nAt,09],;
							}}
		oList:Refresh()

		oDlg:Activate( {||.T.} , , ,.T., , , )
	Else
		MSGALERT("NAO EXISTE ROTEIRO PARA ESTE COMPONENTE DA ESTRUTURA")
	EndIf
	// ASSIS
	SETKEY(VK_F10, {|| ROTEOPER() })
Return(Nil)
