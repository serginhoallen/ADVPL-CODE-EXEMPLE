#include "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT100AGR ³ Autor ³ Claudio H. Ferreira   ³ Data ³ 03.07.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ PE após a gravação da nota fiscal de entrada               ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes TOTVS                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#Include "rwmake.ch"

/*****************************************************************
* PE para atualizar dados apos a geracao da NF de Entrada
******************************************************************/
User Function MT100AGR()
	Local aCpoAlter 	:= {"CD5_NADIC","CD5_SQADIC","CD5_CODFAB","CD5_VDESDI","CD5_BCIMP", "CD5_DSPAD", "CD5_VLRII", "CD5_VLRIOF","CD5_BSPIS","CD5_ALPIS","CD5_VLPIS","CD5_BSCOF","CD5_ALCOF","CD5_VLCOF"}
	Local nPosProd 		:= 0
	Local nPosItem 		:= 0
	Local aItens		:= {" ","0=Declaração de Importação","1=Declaração Simplificada de Importação"}
	Local aItens2		:= {" ","0=Executado no país","1=Executado no Exterior"}
	Local _i := 0
	Local i  := 0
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

	Private _oCombo
	Private _oCombo2

	_cAlias := Alias()

	If !Inclui
		Return()
	EndIf

	If SF1->F1_EST == "EX"

		_xMens1  := SF1->F1_MENNOTA
		_xMens2  := SF1->F1_MENOTA2
		_xMens3  := SF1->F1_MENOTA3
		_xMens4  := SF1->F1_MENOTA4
		_xMens5  := ""
	
		_aYesFields := {"CD5_NADIC","CD5_SQADIC","CD5_CODFAB","CD5_VDESDI","CD5_BCIMP", "CD5_DSPAD", "CD5_VLRII", "CD5_VLRIOF", "CD5_BSPIS","CD5_ALPIS","CD5_VLPIS","CD5_BSCOF","CD5_ALCOF","CD5_VLCOF"}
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
		@ 089, 005 SAY "Mensagem 1 "
		@ 101, 005 SAY "Mensagem 2 "
		@ 113, 005 SAY "Mensagem 3 "
		@ 125, 005 SAY "Mensagem 4 "
		@ 137, 005 SAY "Mensagem 5 "
	
		@ 005, 070 GET _cDiNum		Picture "@!"						SIZE 080, 11 Valid AtuMens5(_oGetDad:aCols)
		@ 017, 070 GET _cDTReg		Picture "@!"						SIZE 080, 11 Valid AtuMens5(_oGetDad:aCols)
		@ 029, 070 GET _cLocalN		Picture "@!"						SIZE 080, 11 Valid AtuMens5(_oGetDad:aCols)
		@ 041, 070 GET _cUFDes		Picture "@!!"						SIZE 080, 11 F3 "12" Valid AtuMens5(_oGetDad:aCols)
		@ 053, 070 GET _cDTDese		Picture "@!"						SIZE 080, 11 Valid AtuMens5(_oGetDad:aCols)
	
		_oCombo := TComboBox():New(065,070,{|u|if(PCount()>0,_cTpImp:=u,_cTpImp)}, aItens ,100,20,oDlg1,,/*{||Alert('Mudou item da combo')}*/,,,,.T.,,,,,,,,,"_nTpImp")
		_oCombo2 := TComboBox():New(077,070,{|u|if(PCount()>0,_cLocal:=u,_cLocal)}, aItens2,100,20,oDlg1,,/*{||Alert('Mudou item da combo')}*/,,,,.T.,,,,,,,,,"_nLocal")
	
		@ 089, 070 GET _xMens1 		Picture "@!"						SIZE 250, 11
		@ 101, 070 GET _xMens2  	Picture "@!" 						SIZE 250, 11
		@ 113, 070 GET _xMens3  	Picture "@!" 						SIZE 250, 11
		@ 125, 070 GET _xMens4  	Picture "@!" 						SIZE 250, 11
		//@ 137, 070 GET _xMens5  	Picture "@!"						SIZE 250, 11
		oGroup:= TGroup():New(002,180,060,319,"Valores para Rateio entre os Itens",oDlg1,,,.T.)
	
		nTGet1 := 0
		@ 013, 200 SAY "BC Imp. Importação:"
		oTGet1 := TGet():New(010,255,{|u| iif(Pcount()>0,nTGet1:=u,nTGet1) },oGroup,060,010,"@e 999,999,999.99",{|| (FazRateio(@_oGetDad:aCols,nTGet1,nTGet2,nTGet3,_oGetDad) .and. AtuMens5(_oGetDad:aCols)) },0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"nTGet1",,,,)
	
		nTGet2 := 0
		@ 028, 200 SAY "Vl. Imp. Importação:"
		oTGet2 := TGet():New(025,255,{|u| iif(Pcount()>0,nTGet2:=u,nTGet2) },oGroup,060,010,"@e 999,999,999.99",{|| (FazRateio(@_oGetDad:aCols,nTGet1,nTGet2,nTGet3,_oGetDad) .and. AtuMens5(_oGetDad:aCols)) },0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"nTGet2",,,,)
	
		nTGet3 := 0
		@ 043, 200 SAY "Vl. Desp. Aduaneiras:"
		oTGet3 := TGet():New(040,255,{|u| iif(Pcount()>0,nTGet3:=u,nTGet3) },oGroup,060,010,"@e 999,999,999.99",{|| (FazRateio(@_oGetDad:aCols,nTGet1,nTGet2,nTGet3,_oGetDad) .and. AtuMens5(_oGetDad:aCols)) },0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"nTGet3",,,,)
	
		_oGetDad := MsNewGetDados():New(155,005,255,320,GD_UPDATE,"AllwaysTrue()","AllwaysTrue()",,aCpoAlter,/*freeze*/,,/*fieldok*/,/*superdel*/,/*delok*/,/*oFolder:aDialogs[1]*/,_aHead,_aColsCD5)
	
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
			MsUnLock()
			
		Next i
	
		RecLock("SF1",.F.)
		SF1->F1_MENNOTA := _xMens1
		SF1->F1_MENOTA2 := _xMens2
		SF1->F1_MENOTA3 := _xMens3
		SF1->F1_MENOTA4 := _xMens4	
		MsUnlock()
	//SF1->F1_MENNF5 := _xMens5	
	
	Endif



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
			_aColsCD5[Len(_aColsCD5),Len(_aColsCD5[Len(_aColsCD5)])]	:= .F.
		
			SD1->(dbSkip())
		EndDo
	Endif

	aSort(_aColsCD5,,, { |x, y| x[1] < y[1] })

	dbSelectArea(_cAlias)

Return




Static Function FazRateio(_aCols,_nBCIMP, _nVLRII, _nDSPAD, _oGet)
	Local nPosBCII	:= GdFieldPos("CD5_BCIMP",_aHead)
	Local nPosVLII	:= GdFieldPos("CD5_VLRII",_aHead)
	Local nPosVLDA	:= GdFieldPos("CD5_DSPAD",_aHead)
	Local nPosProd 	:= GdFieldPos("D1_COD",_aHead)
	Local nPosItem 	:= GdFieldPos("D1_ITEM",_aHead)
	Local nTotalPro	:= SF1->F1_VALMERC
	Local nPerProd	:= 0
	Local _i  := 0
	
	For _i := 1 to Len(_aCols)
	
		SD1->(dbSetOrder(1))
		IF SD1->(MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA+_aCols[_i,nPosProd]+_aCols[_i,nPosITEM]))
		
			nPerProd := SD1->D1_TOTAL / SF1->F1_VALMERC
		
			_aCols[_i,nPosBCII] := Round(_nBCIMP * nPerProd,2)
			_aCols[_i,nPosVLII] := Round(_nVLRII * nPerProd,2)
			_aCols[_i,nPosVLDA] := Round(_nDSPAD * nPerProd,2)
		ENDIF
	next

	_oGet:Refresh()

Return .T.


Static Function AtuMens5(_aCols)
	Local _nTotII       := 0
	Local _nTotPis      := 0
	Local _nTotCof      := 0
	Local _nTotDA       := 0
	Local _i 			:= 0
	
	For _i := 1 to Len(_aCols)
		_nTotII 	+= _aCols[_i,GdFieldPos("CD5_VLRII",_aHead)]
		_nTotPis 	+= _aCols[_i,GdFieldPos("CD5_VLPIS",_aHead)]
		_nTotCof	+= _aCols[_i,GdFieldPos("CD5_VLCOF",_aHead)]
		_nTotDA		+= _aCols[_i,GdFieldPos("CD5_DSPAD",_aHead)]
	Next

	_xMens4 := "PIS: R$ " + AllTrim(Transform(_nTotPis, "@ze 9,999,999,999,999.99")) + " COFINS: R$ " + AllTrim(Transform(_nTotCof, "@ze 9,999,999,999,999.99"))
	_xMens4 += " DI:" + Alltrim(_cDiNum) + "  DATA DE REGISTRO: " + DtoC(_cDTReg)
	_xMens4 += " LOCAL DESEMB.: " + Alltrim(_cLocalN) + " - UF DESEMB.: " + _cUFDes
	_xMens4 += IIF(!Empty(_nTotDA)," D.A.: " + Alltrim(Transform(_nTotDA, "@ze 9,999,999,999,999.99")),"")// + IIF(!Empty(_nTotII)," I.I.: " + Alltrim(Transform(_nTotII, "@ze 9,999,999,999,999.99")),"")

Return .T.


