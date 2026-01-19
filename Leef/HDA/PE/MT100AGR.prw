#include "rwmake.ch"

/*/{Protheus.doc} MT100AGR
PE após a gravação da nota fiscal de entrada .
@type function
@author Bruno Silva
@since 21/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function MT100AGR()
	Local aCpoAlter 	:= {"CD5_NADIC","CD5_SQADIC","CD5_CODFAB","CD5_VDESDI","CD5_BCIMP", "CD5_DSPAD", "CD5_VLRII", "CD5_VLRIOF","CD5_BSPIS","CD5_ALPIS","CD5_VLPIS","CD5_BSCOF","CD5_ALCOF","CD5_VLCOF", "CD5_CNPJAE", "CD5_UFTERC" }
	Local nPosProd 		:= 0
	Local nPosItem 		:= 0
	Local aItens		:= {" ","0=Declaração de Importação","1=Declaração Simplificada de Importação"}
	Local aItens2		:= {" ","0=Executado no país","1=Executado no Exterior"}

	Local aItens3       := {" ","1=Importação por Conta Própria","2=Importação por Conta e Ordem","3=Importação por Encomenda" }
	Local aItens4       := {" ","1=Maritima","2=Fluvial","3=Lacustre","4=Aerea","5=Postal","6=Ferroviaria","7=Rodoviaria","8=Conduto","9=Meios Proprios","10=Entrada/Saida"}
	
	Local _i
	Local i
	
	//20181108
	Local	cQuery		:= ""
	Local	cAliasTMP	
	Local	nPosQtde
	Local	nPosArma	
	Local	nPosVlr
	Local	lMovimenta	:= .F.
	Local	_aArray		:= {}
	Private	lMsErroAuto
	//20181108
	
	Private _cDiNum  	:= Space(10)
	Private _cDTReg  	:= CtoD("")
	Private _cLocalN 	:= Space(30)
	Private _cUFDes  	:= Space(2)
	Private _cDTDese 	:= CtoD("")
	Private _aHead		:= {}
	Private _aHeadT		:= {}
	Private _aColsCD5	:= {}
	Private _aYesFields	:= {}
	Private _xMens1		:= ""
	Private _xMens2		:= ""
	Private _xMens3		:= ""
	Private _xMens4		:= ""
	Private _xMens5		:= ""
	Private _cTpImp		:= ""
	Private _cLocal		:= ""

	Private _cFormImp   := "1"
	Private _cViaTrans  := "1"
	
	Private _oCombo
	Private _oCombo2

	_cAlias := Alias()
	
	If !Inclui
		Return()
	EndIf
	
	//_ApontOP()

	If SF1->F1_EST == "EX"
	
		_xMens1  := SF1->F1_HMENNF1
		_xMens2  := SF1->F1_HMENNF2
		_xMens3  := SF1->F1_HMENNF3
		_xMens4  := SF1->F1_HMENNF4
		_xMens5  := SF1->F1_HMENNF5
	
		_aYesFields := {"CD5_NADIC","CD5_SQADIC","CD5_CODFAB","CD5_VDESDI","CD5_BCIMP", "CD5_DSPAD", "CD5_VLRII", "CD5_VLRIOF", "CD5_BSPIS","CD5_ALPIS","CD5_VLPIS","CD5_BSCOF","CD5_ALCOF","CD5_VLCOF","CD5_VAFRMM", "CD5_CNPJAE", "CD5_UFTERC" }
		_aHeadT := U_GeraHead ("CD5",.T.,,_aYesFields,.T.)
	
		_aYesFields := {"D1_ITEM", "D1_COD"}
		_aHead := U_GeraHead ("SD1",.T.,,_aYesFields,.T.)
	
		_aYesFields := {"B1_DESC" }
		_aHead2 := U_GeraHead ("SB1",.T.,,_aYesFields,.T.)
	
		For _i := 1 to Len(_aHead2)
			aadd(_aHead, aClone(_aHead2[_i]) )
		Next
	
		For _i := 1 to Len(_aHeadT)
			aadd(_aHead, aClone(_aHeadT[_i]) )
		Next
	
		_GeraCD5()
	
		@ 000, 000 TO 600, 660 DIALOG oDlg1 TITLE  "DADOS PARA NOTAS DE IMPORTAÇÃO"
		@ 005, 005 SAY "Num. DI"
		@ 017, 005 SAY "Data DI"
		@ 029, 005 SAY "Local desemb."
		@ 041, 005 SAY "UF Desembaraço"
		@ 053, 005 SAY "Data Desembaraço"
		@ 065, 005 SAY "Tipo doc. Imp."
		@ 077, 005 SAY "Loc. Execução"
		@ 096, 005 SAY "Mensagem 1 "
		@ 108, 005 SAY "Mensagem 2 "
		@ 120, 005 SAY "Mensagem 3 "
		@ 132, 005 SAY "Mensagem 4 "
		@ 144, 005 SAY "Mensagem 5 "
			
		@ 072, 180 SAY "Via Transp."
		@ 084, 180 SAY "Form. Import."
		_oCombo3 := TComboBox():New(072,220,{|u|if(PCount()>0,_cViaTrans:=u,_cViaTrans)}, aItens4,100,20,oDlg1,,/*{||Alert('Mudou item da combo')}*/,,,,.T.,,,,,,,,,"_cViaTrans")
		_oCombo4 := TComboBox():New(084,220,{|u|if(PCount()>0,_cFormImp:=u,_cFormImp)}, aItens3,100,20,oDlg1,,			/*{||Alert('Mudou item da combo')}*/,,,,.T.,,,,,,,,,"_cFormImp")
		
		@ 005, 070 GET _cDiNum		Picture "@!"						SIZE 080, 11 Valid AtuMens5(_oGetDad:aCols)
		@ 017, 070 GET _cDTReg		Picture "@!"						SIZE 080, 11 Valid AtuMens5(_oGetDad:aCols)
		@ 029, 070 GET _cLocalN		Picture "@!"						SIZE 080, 11 Valid AtuMens5(_oGetDad:aCols)
		@ 041, 070 GET _cUFDes		Picture "@!!"						SIZE 080, 11 F3 "12" Valid AtuMens5(_oGetDad:aCols)
		@ 053, 070 GET _cDTDese		Picture "@!"						SIZE 080, 11 Valid AtuMens5(_oGetDad:aCols)
	
		_oCombo := TComboBox():New(065,070,{|u|if(PCount()>0,_cTpImp:=u,_cTpImp)}, aItens ,100,20,oDlg1,,/*{||Alert('Mudou item da combo')}*/,,,,.T.,,,,,,,,,"_nTpImp")
		_oCombo2 := TComboBox():New(077,070,{|u|if(PCount()>0,_cLocal:=u,_cLocal)}, aItens2,100,20,oDlg1,,/*{||Alert('Mudou item da combo')}*/,,,,.T.,,,,,,,,,"_nLocal")
	
		@ 096, 070 GET _xMens1 		Picture "@!"						SIZE 250, 11
		@ 108, 070 GET _xMens2  	Picture "@!" 						SIZE 250, 11
		@ 120, 070 GET _xMens3  	Picture "@!" 						SIZE 250, 11
		@ 132, 070 GET _xMens4  	Picture "@!" 						SIZE 250, 11
		@ 144, 070 GET _xMens5  	Picture "@!"						SIZE 250, 11
		oGroup:= TGroup():New(002,180,070,319,"Valores para Rateio entre os Itens",oDlg1,,,.T.)
	
		nTGet1 := 0
		@ 013, 200 SAY "BC Imp. Importação:"
		oTGet1 := TGet():New(010,255,{|u| iif(Pcount()>0,nTGet1:=u,nTGet1) },oGroup,060,010,"@e 999,999,999.99",{|| (FazRateio(@_oGetDad:aCols,nTGet1,nTGet2,nTGet3,_oGetDad,nTGet4) .and. AtuMens5(_oGetDad:aCols)) },0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"nTGet1",,,,)
	
		nTGet2 := 0
		@ 028, 200 SAY "Vl. Imp. Importação:"
		oTGet2 := TGet():New(025,255,{|u| iif(Pcount()>0,nTGet2:=u,nTGet2) },oGroup,060,010,"@e 999,999,999.99",{|| (FazRateio(@_oGetDad:aCols,nTGet1,nTGet2,nTGet3,_oGetDad,nTGet4) .and. AtuMens5(_oGetDad:aCols)) },0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"nTGet2",,,,)
	
		nTGet3 := 0
		@ 043, 200 SAY "Vl. Desp. Aduaneiras:"
		oTGet3 := TGet():New(040,255,{|u| iif(Pcount()>0,nTGet3:=u,nTGet3) },oGroup,060,010,"@e 999,999,999.99",{|| (FazRateio(@_oGetDad:aCols,nTGet1,nTGet2,nTGet3,_oGetDad,nTGet4) .and. AtuMens5(_oGetDad:aCols)) },0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"nTGet3",,,,)
		
		// adicionado por Maurício Dani - 26/02/2015
		nTGet4 := 0
		@ 058, 200 SAY "Valor da AFRMM:"
		oTGet3 := TGet():New(055,255,{|u| iif(Pcount()>0,nTGet4:=u,nTGet4) },oGroup,060,010,"@e 999,999,999.99",{|| (FazRateio(@_oGetDad:aCols,nTGet1,nTGet2,nTGet3,_oGetDad,nTGet4) .and. AtuMens5(_oGetDad:aCols)) },0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"nTGet4",,,,)
	
		_oGetDad := MsNewGetDados():New(160,005,260,320,GD_UPDATE,"AllwaysTrue()","AllwaysTrue()",,aCpoAlter,/*freeze*/,,/*fieldok*/,/*superdel*/,/*delok*/,/*oFolder:aDialogs[1]*/,_aHead,_aColsCD5)
	
		@ 265, 300 BMPBUTTON TYPE 1 ACTION oDlg1:END()
	
		ACTIVATE DIALOG oDlg1 CENTERED
	
	
	Endif

	If SF1->F1_EST == "EX"
	// Atualizo a tabela CD5 para nao precisar customizar a parte de Importação no fonte NFESEFAZ
	
		dbSelectArea("CD5")
		CD5->(dbSetOrder(4))
	
		_aColsFin:= _oGetDad:aCols
	
		nPosProd 	:= GdFieldPos("D1_COD",_aHead)
		nPosItem 	:= GdFieldPos("D1_ITEM",_aHead)
	
		For i:= 1 to Len(_aColsFin)
		
			dbSelectArea("SD1")
			SD1->(dbSetOrder(1))
			MsSeek(xFilial("SD1") + SF1->(F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA + _aColsFin[i,nPosProd] +_aColsFin[i,nPosItem]))
		
		// Procura algum registro na CD5 referente a nota, caso não exista, crio o registro
			RecLock("CD5",!CD5->(MsSeek(xFilial("CD5")+SD1->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_ITEM) )))
			//MsgInfo("Atualizando tabela CD5: Nota:" + SD1->D1_DOC ,"MT100AGR")
			CD5->CD5_FILIAL	:= xFilial("CD5")
			CD5->CD5_DOC	:= SD1->D1_DOC
			CD5->CD5_SERIE	:= SD1->D1_SERIE
			CD5->CD5_ESPEC	:= SF1->F1_ESPECIE
			CD5->CD5_FORNEC	:= SD1->D1_FORNECE
			CD5->CD5_LOJA	:= SD1->D1_LOJA
			CD5->CD5_ITEM	:= SD1->D1_ITEM
			CD5->CD5_NDI	:= _cDiNum
			CD5->CD5_DOCIMP := _cDiNum
			CD5->CD5_TPIMP	:= _cTpImp
			CD5->CD5_LOCAL  := _cLocal
			CD5->CD5_LOJEXP := SD1->D1_LOJA
			CD5->CD5_LOJFAB := SD1->D1_LOJA
			CD5->CD5_DTDI	:= _cDTReg
			CD5->CD5_LOCDES	:= _cLocalN
			CD5->CD5_UFDES	:= _cUFDes
			CD5->CD5_DTDES	:= _cDTDese
			CD5->CD5_CODEXP	:= SF1->F1_FORNECE
			CD5->CD5_NADIC	:= cValtoChar(_aColsFin[i,GdFieldPos("CD5_NADIC",_aHead)])
			CD5->CD5_SQADIC	:= cValtoChar(_aColsFin[i,GdFieldPos("CD5_SQADIC",_aHead)])
			CD5->CD5_VDESDI	:= _aColsFin[i,GdFieldPos("CD5_VDESDI",_aHead)]
			CD5->CD5_CODFAB	:= _aColsFin[i,GdFieldPos("CD5_CODFAB",_aHead)]
			CD5->CD5_BCIMP	:= _aColsFin[i,GdFieldPos("CD5_BCIMP",_aHead)]
			CD5->CD5_DSPAD	:= _aColsFin[i,GdFieldPos("CD5_DSPAD",_aHead)]
			CD5->CD5_VLRII	:= _aColsFin[i,GdFieldPos("CD5_VLRII",_aHead)]
			CD5->CD5_VLRIOF	:= _aColsFin[i,GdFieldPos("CD5_VLRIOF",_aHead)]
			CD5->CD5_BSCOF	:= _aColsFin[i,GdFieldPos("CD5_BSCOF",_aHead)]
			CD5->CD5_ALCOF	:= _aColsFin[i,GdFieldPos("CD5_ALCOF",_aHead)]
			CD5->CD5_VLCOF	:= _aColsFin[i,GdFieldPos("CD5_VLCOF",_aHead)]
			CD5->CD5_BSPIS	:= _aColsFin[i,GdFieldPos("CD5_BSPIS",_aHead)]
			CD5->CD5_ALPIS	:= _aColsFin[i,GdFieldPos("CD5_ALPIS",_aHead)]
			CD5->CD5_VLPIS 	:= _aColsFin[i,GdFieldPos("CD5_VLPIS",_aHead)]
			CD5->CD5_VTRANS := _cViaTrans
			CD5->CD5_INTERM := _cFormImp
			CD5->CD5_VAFRMM := _aColsFin[i,GdFieldPos("CD5_VAFRMM",_aHead)]
			
			// Adicionado campos para validar a NF de entrada - TRS - 14/12/2015 
			CD5->CD5_CNPJAE := _aColsFin[i,GdFieldPos("CD5_CNPJAE",_aHead)]
			CD5->CD5_UFTERC := _aColsFin[i,GdFieldPos("CD5_UFTERC",_aHead)]

			MsUnLock()
			
		Next
	
		RecLock("SF1",.F.)
		//MsgInfo("Atualizando tabela SF1: Nota:" + SF1->F1_DOC ,"MT100AGR")
		SF1->F1_HMENNF1 := _xMens1
		SF1->F1_HMENNF2 := _xMens2
		SF1->F1_HMENNF3 := _xMens3
		SF1->F1_HMENNF4 := _xMens4
		SF1->F1_HMENNF5 := _xMens5
		MsUnlock()
		
	Endif

	//20181108
	nPosProd := aScan(aHeader, {|x| AllTrim(x[2])=="D1_COD"})
	nPosQtde := aScan(aHeader, {|x| AllTrim(x[2])=="D1_QUANT"})
	nPosArma := aScan(aHeader, {|x| AllTrim(x[2])=="D1_LOCAL"})
	nPosVlr	 := aScan(aHeader, {|x| AllTrim(x[2])=="D1_TOTAL"})

	For i:= 1 to Len(aCols)
		cAliasTMP := GetNextAlias()
		cQuery := ""
		cQuery += "SELECT B1_COD, B1_COD_OLD, B1_UM FROM SB1010 WHERE D_E_L_E_T_ = '' AND B1_COD_OLD = '" + aCols[i,nPosProd] + "' "
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTMP, .F., .T.)
		If !(cAliasTMP)->(Eof())
			Do While !(cAliasTMP)->(Eof())
				If	(cAliasTMP)->B1_COD <> (cAliasTMP)->B1_COD_OLD
					lMovimenta := .T.
				EndIf
				(cAliasTMP)->(DbSkip())
			EndDo
		Else
			(cAliasTMP)->(DbCloseArea())
			Return .T.
		EndIf

		If lMovimenta
			(cAliasTMP)->(DbGoTop())
			Do While !(cAliasTMP)->(Eof())
				If	(cAliasTMP)->B1_COD <> (cAliasTMP)->B1_COD_OLD					
					//ENTRADA
					_aArray := {}
					Aadd(_aArray,{"D3_TM     ","120"				,Nil})
					Aadd(_aArray,{"D3_Filial ",xFilial("SD3")		,Nil})
					Aadd(_aArray,{"D3_COD    ",(cAliasTMP)->B1_COD	,Nil})
					Aadd(_aArray,{"D3_UM     ",(cAliasTMP)->B1_UM	,Nil})
					Aadd(_aArray,{"D3_QUANT  ",aCols[i, nPosQtde]	,Nil})
					Aadd(_aArray,{"D3_LOCAL  ",aCols[i, nPosArma]	,Nil})
					Aadd(_aArray,{"D3_EMISSAO",dDatabase			,Nil})
					Aadd(_aArray,{"D3_CONTA  ","115010001          ",Nil})
					Aadd(_aArray,{"D3_CUSTO1 ",aCols[i, nPosVlr]	,Nil})

					lMsErroAuto := .F.
					MsExecAuto({|x,y|MATA240(x,y)},_aArray,3)
						
					If lMsErroAuto
						MostraErro()
					EndIf	
				Else
					//SAÍDA
					_aArray := {}
					Aadd(_aArray,{"D3_TM     ","520"				,Nil})
					Aadd(_aArray,{"D3_Filial ",xFilial("SD3")		,Nil})
					Aadd(_aArray,{"D3_COD    ",(cAliasTMP)->B1_COD	,Nil})
					Aadd(_aArray,{"D3_UM     ",(cAliasTMP)->B1_UM	,Nil})
					Aadd(_aArray,{"D3_QUANT  ",aCols[i, nPosQtde]	,Nil})
					Aadd(_aArray,{"D3_LOCAL  ",aCols[i, nPosArma]	,Nil})
					Aadd(_aArray,{"D3_EMISSAO",dDatabase			,Nil})
					Aadd(_aArray,{"D3_CONTA  ","115010001          ",Nil})
					Aadd(_aArray,{"D3_CUSTO1 ",aCols[i, nPosVlr]	,Nil})

					lMsErroAuto := .F.
					MsExecAuto({|x,y|MATA240(x,y)},_aArray,3)
					If lMsErroAuto
						MostraErro()
					EndIf	
				EndIf
				(cAliasTMP)->(DbSkip())
			EndDo
			(cAliasTMP)->(DbCloseArea())
		EndIf
	Next i


//RecLock("SF1",.F.)
//SF1->F1_NOMEFOR := U_NomCliFor("SF1")
//MsUnlock()

	dbSelectArea(_cAlias)

Return


Static Function _GeraCD5()

	If SF1->F1_EST == "EX"
	
		SD1->(dbSetOrder(1))
		SD1->(MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
	
		Do While !SD1->(Eof()) .And. SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
		
			dbSelectArea("CD5")
			CD5->(dbSetOrder(4))
			MsSeek(xFilial("CD5")+SD1->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_ITEM))
		
			AADD(_aColsCD5,Array(Len(_aHead)+1))
			_aColsCD5[Len(_aColsCD5),GdFieldPos("D1_ITEM",_aHead)] 		:= SD1->D1_ITEM
			_aColsCD5[Len(_aColsCD5),GdFieldPos("D1_COD",_aHead)]  		:= SD1->D1_COD
			_aColsCD5[Len(_aColsCD5),GdFieldPos("B1_DESC",_aHead)]		:= FBuscaCpo("SB1",1,xFilial("SB1")+SD1->D1_COD,"B1_DESC")
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_NADIC",_aHead)]	:= CD5->CD5_NADIC
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_SQADIC",_aHead)]	:= CD5->CD5_SQADIC
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_CODFAB",_aHead)]	:= CD5->CD5_CODFAB
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_VDESDI",_aHead)]	:= CD5->CD5_VDESDI
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_BCIMP",_aHead)]	:= CD5->CD5_BCIMP
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_DSPAD",_aHead)]	:= CD5->CD5_DSPAD
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_VLRII",_aHead)]	:= CD5->CD5_VLRII
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_VLRIOF",_aHead)]	:= CD5->CD5_VLRIOF
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_BSCOF",_aHead)]	:= SD1->D1_BASIMP5
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_ALCOF",_aHead)]	:= SD1->D1_ALQIMP5
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_VLCOF",_aHead)]	:= SD1->D1_VALIMP5
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_BSPIS",_aHead)]	:= SD1->D1_BASIMP6
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_ALPIS",_aHead)]	:= SD1->D1_ALQIMP6
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_VLPIS",_aHead)]	:= SD1->D1_VALIMP6
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_VAFRMM",_aHead)]	:= CD5->CD5_VAFRMM
			
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_CNPJAE",_aHead)]	:= CD5->CD5_CNPJAE
			_aColsCD5[Len(_aColsCD5),GdFieldPos("CD5_UFTERC",_aHead)]	:= "RS"
			
			_aColsCD5[Len(_aColsCD5),Len(_aColsCD5[Len(_aColsCD5)])]	:= .F.
		
			SD1->(dbSkip())
		EndDo
	Endif

	aSort(_aColsCD5,,, { |x, y| x[1] < y[1] })

	dbSelectArea(_cAlias)

Return


Static Function FazRateio(_aCols,_nBCIMP, _nVLRII, _nDSPAD, _oGet,_nVaFrmm)
	Local nPosBCII	:= GdFieldPos("CD5_BCIMP",_aHead)
	Local nPosVLII	:= GdFieldPos("CD5_VLRII",_aHead)
	Local nPosVLDA	:= GdFieldPos("CD5_DSPAD",_aHead)
	Local nPosVFRM  := GdFieldPos("CD5_VAFRMM",_aHead)
	Local nPosProd 	:= GdFieldPos("D1_COD",_aHead)
	Local nPosItem 	:= GdFieldPos("D1_ITEM",_aHead)
	Local nTotalPro	:= SF1->F1_VALMERC
	Local nPerProd	:= 0
	
	Local _i

	For _i := 1 to Len(_aCols)
	
		SD1->(dbSetOrder(1))
		IF SD1->(MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA+_aCols[_i,nPosProd]+_aCols[_i,nPosITEM]))
		
			nPerProd := SD1->D1_TOTAL / SF1->F1_VALMERC
		
			_aCols[_i,nPosBCII] := Round(_nBCIMP * nPerProd,2)
			_aCols[_i,nPosVLII] := Round(_nVLRII * nPerProd,2)
			_aCols[_i,nPosVLDA] := Round(_nDSPAD * nPerProd,2)
			_aCols[_i,nPosVFRM] := Round(_nVaFrmm * nPerProd,2)
		ENDIF
	next

	_oGet:Refresh()

Return .T.


Static Function AtuMens5(_aCols)
	Local _nTotII       := 0
	Local _nTotPis      := 0
	Local _nTotCof      := 0
	Local _nTotDA       := 0
	Local _i

	For _i := 1 to Len(_aCols)
		_nTotII 	+= _aCols[_i,GdFieldPos("CD5_VLRII",_aHead)]
		_nTotPis 	+= _aCols[_i,GdFieldPos("CD5_VLPIS",_aHead)]
		_nTotCof	+= _aCols[_i,GdFieldPos("CD5_VLCOF",_aHead)]
		_nTotDA		+= _aCols[_i,GdFieldPos("CD5_DSPAD",_aHead)]
	Next

	_xMens5 := "PIS: R$ " + AllTrim(Transform(_nTotPis, "@ze 9,999,999,999,999.99")) + " COFINS: R$ " + AllTrim(Transform(_nTotCof, "@ze 9,999,999,999,999.99"))
	_xMens5 += " DI:" + Alltrim(_cDiNum) + "  DATA DE REGISTRO: " + DtoC(_cDTReg)
	_xMens5 += " LOCAL DESEMB.: " + Alltrim(_cLocalN) + " - UF DESEMB.: " + _cUFDes
	_xMens5 += IIF(!Empty(_nTotDA)," D.A.: " + Alltrim(Transform(_nTotDA, "@ze 9,999,999,999,999.99")),"")// + IIF(!Empty(_nTotII)," I.I.: " + Alltrim(Transform(_nTotII, "@ze 9,999,999,999,999.99")),"")

Return .T.


Static Function _ApontOP()
	Local _aDados := {}
	SD1->(dbSetOrder(1))
	SD1->(MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
	
	Do While !SD1->(Eof()) .And. SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
		if !empty(SD1->D1_OP)
			aadd(_aDados, {SD1->D1_OP, SD1->D1_COD, SD1->D1_LOCAL, SD1->D1_QUANT})
		endif
		SD1->(dbSkip())
	EndDo

	IF len(_aDados) > 0
		if MsgyesNo("Existem OP's a apontar para essa NF. Deseja apontar?")
			For _i:=1 to len(_aDados)
				
				PROCESSA({||Aponta(_aDados[_i])})
			next _i
		endif
	endif

return


Static Function Aponta(_aDados)

	_aAutoSD3 := {	{"D3_OP"	  	,_aDados[1] ,NIL},;
		{"D3_COD" 		,_aDados[2] ,NIL},;
		{"D3_EMISSAO" 	,dDataBase	,NIL},;
		{"D3_TM" 		,"010"		,NIL},;
		{"D3_LOCAL" 	,_aDados[3] ,NIL},;
		{"D3_QUANT"		,_aDados[4] ,NIL}}

// Ordena array cfe. ordem dos campos no SX3 para evitar dor de cabeca com validacoes e gatilhos.
	_aAutoSD3 := aclone (U_OrdAuto (_aAutoSD3))

	BEGIN TRANSACTION

		lMSErroAuto := .F.
		msExecAuto({|x| MATA250(x)},_aAutoSD3,3)
		If lmserroauto
			
			Alert("ERRO na Gravação da OP : "+_aDados[1]+CHR(13)+" Verifique na tela que sera aberto na sequencia qual erro e faca os ajustes necessarios. ")
			mostraerro()
			DisarmTransaction()
		else
			MsgInfo("OP " + Alltrim(_aDados[1]) + " apontada com sucesso.")
		endif
		
	END TRANSACTION

return

