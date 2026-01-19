#INCLUDE "totvs.ch"
#INCLUDE "protheus.ch"                            
#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

User Function HDPFIS02()
	
	Private cPerg := "HDPFIS02"
	Private _dData 
	
	ValidPerg()

	Pergunte(cPerg, .F.)
	
	DEFINE DIALOG oDlg TITLE "Atualizar Informaçoes FCI" FROM 180,180 TO 370,640 PIXEL
	
	oTButton2 := TButton():New(070,038,"Parametros",oDlg,{|| Pergunte(cPerg,.T.)},35,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	oTButton4 := TButton():New(070,088,"Processar",oDlg,{|| _Processa(), Close(oDlg)},35,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	oTButton3 := TButton():New(070,138,"Sair",oDlg,{|| Close(oDlg)},35,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	ACTIVATE DIALOG oDlg CENTERED


Return

Static Function _Processa()
	
	Local cAliasTMP := GetNextAlias()
	Local _dPeriod
	
	_dData 	:= DtoS(mv_par01)
	_dPeriod:= SubStr(_dData,5,2) + SubStr(_dData,1,4)
	
	
	cQuery := "SELECT C6_NUM, C6_PRODUTO, C6_FCICOD, CFD_FCICOD "
	cQuery += "FROM " + RetSQLName("SC6") + " C6 INNER JOIN " + RetSQLName("CFD") + " CFD ON C6.C6_PRODUTO = CFD.CFD_COD "
	cQuery += "WHERE C6.D_E_L_E_T_ = '' AND CFD.D_E_L_E_T_ = '' "
	cQuery += "AND C6_NUM IN (SELECT C5_NUM FROM SC5010 WHERE C5_FILIAL = '0102' AND D_E_L_E_T_ = '' AND C5_NOTA = '' Or C5_LIBEROK<>'E' AND C5_BLQ <> '') "
	//cQuery += "AND C6_CLASFIS IN ('100','110','120','170','190','200','210','220','270','290','300','310','320','370','390','800','810','820','870','890','500','510','520','570','590','551','541') "//551 e 541 INCLUIDO PELO FABBIO- TOTVS  NO DIA 10/07 AS 15:19 A  PEDIDO DA DINARA. 
	// no dia 13/07 retirei a linha acima  com a premissa de que se passou por todos os passos deste fonte, nao tem motivo que ainda prender a CST a este filtro.
	//estamos testando.
	cQuery += "AND CFD_PERCAL = '" + _dPeriod + "' "
	cQuery += "AND C6_FCICOD <> CFD_FCICOD "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), cAliasTMP,.F.,.F.)	
	Memowrite("c:\temp\teste.txt", cQuery )


	(cAliasTMP)->(DBGoTop())

	Do While !(cAliasTMP)->(EOF())
		DbSelectArea("SC6")
		DbSetOrder(2)
		If DbSeek(xFilial("SC6") + (cAliasTMP)->C6_PRODUTO + (cAliasTMP)->C6_NUM)
			Do While !SC6->(EOF()) .AND. SC6->C6_PRODUTO == (cAliasTMP)->C6_PRODUTO
				Reclock("SC6",.F.)
				SC6->C6_FCICOD := (cAliasTMP)->CFD_FCICOD // Atualiza o FCI dos pedidos de acordo com o cadastro
				MsUnlock()
				SC6->(DbSkip())
			EndDo
		EndIf
		(cAliasTMP)->(DbSkip())
	EndDo	
	
Return


Static Function ValidPerg()
	local _aRegsPerg := {}

	//                     PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
	aadd (_aRegsPerg, {01, "Periodo De ", "D", 08, 0,  "",   "", {},"Periodo de  "})
	aadd (_aRegsPerg, {02, "Periodo Ate ", "D", 08, 0,  "",   "", {},"Periodo Ate  "})
	U_ValPerg (cPerg, _aRegsPerg)
Return