#INCLUDE 'TOTVS.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "FWBROWSE.CH"

/*/{Protheus.doc} FB104COM
Rotina que faz o recebimento de mercadorias após a pre-classificação do documento de entrada.
@type function
@author Bruno Silva
@since 26/07/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB104COM()
	/* INICIO DO BLOCO  - ASSIS 070222 */
	Local dDTULMES 		:= SuperGetMV("MV_ULMES",.F.,STOD(""))
	Local dDtDblMov		:= SuperGetMV("MV_DBLQMOV")
	Local luLFBlq		:= SuperGetMV("LF_BLOQMOV",.F.,.F.)
	Private _cRotina 	:= "Recebimento"
	Private cCadastro 	:= "Recebimento"

	if luLFBlq
		if dDtDblMov >= dDataBase
			MsgAlert("Movimento Bloqueado em " +  dtoc(dDtDblMov) + ".", _cRotina)
			Return
		endif
		if dDTULMES > dDataBase
			MsgAlert("Movimento Fechado em " +  dtoc(dDTULMES) + ".", _cRotina)
			Return
		else
			if month(dDataBase)>1
				//	Nessa condição o recebimento não pode ser efetuado - pois falta o fechamento do estoque de Fevereiro (MV_ULMES =  28/02/2021)
				//	Essa regra poderia ser ativada/desativada através de um parâmetro no SX6.
				if (month(dDTULMES) - month(dDataBase))>1
					MsgAlert("Ultimo Movimento Fechado em " +  dtoc(dDTULMES) + ".", _cRotina)
					Return
				endif
			endif
		endif
	endif
	/* FIM DO BLOCO */

	// O campo deve estar como 1 = Aguardando recebimento
	If ! SF1->F1_SAGUARD == "1"
		MsgAlert("O recebimento só pode ser realizado para os Documentos com o status 'Aguardando Recebimento'.", _cRotina)
		Return
	Else
		Processa( {|| _104COM() }, "Aguarde", "Processando...",.F.)
	EndIf

Return

// Função principal
Static Function _104COM()
	Local aSizeAut  := MsAdvSize(.T.)
	Local aObjects  := {}
	Local aPosObj   := {}
	Local aGetDados := {}
	Local oDlg
	Local aHeader := {}
	Local _k
	Local aCols
	Local aBntAdic	:= {}
	Local lSair
	Local aDados := {}
	Local lMarkAll := .F.
	Local cNumNF
	Local cSerie
	Local cFornece
	Local cLoja
	Local cNomeFor
	Local nX

	// Local nC7Preco := 0
	// Local nC7Quant := 0
	// Local nC7Total := 0

	Private nD1Item
	Private nD1Cod
	Private oOK := LoadBitmap( GetResources(), "LBOK" )
	Private oNO := LoadBitmap( GetResources(), "LBNO" )

	SA2->(dbSetOrder(1))
	SA2->(dbSeek(xFilial("SA2") + SF1->F1_FORNECE + SF1->F1_LOJA))

	Aadd(aHeader, { ""				,"FLAG" 			, "@BMP" 			, 002, 0,".T.","", "C",	"", "V" ,"" , "","","V"})
// copia - Assis em 22022022
//	_aYesField := {"D1_ITEM","D1_COD","D1_SDESCRI","D1_UM","D1_QUANT","D1_VUNIT","D1_TOTAL","D1_ORDEM","D1_VALIPI","D1_VALICM","D1_TES","D1_CC","D1_CONTA","D1_CF","D1_DESC" }	
	_aYesField := {"D1_ITEM","D1_COD","D1_SDESCRI","D1_UM","D1_QUANT","D1_VUNIT","D1_TOTAL","D1_ORDEM","TJ_CODBEM","CTT_DESC01","D1_PEDIDO","D1_ITEMPC","C7_USER","C7_NUMSC","C7_ITEMSC","C7_SOLICIT","C7_OBS"}
	//_aYesField := {"D1_ITEM","D1_COD","D1_SDESCRI","D1_UM","D1_QUANT","D1_VUNIT","D1_TOTAL","D1_ORDEM","D1_VALIPI","D1_VALICM","D1_TES","D1_CC","D1_CONTA","D1_CF","D1_DESC" }
	aTemp := U_NGerHead ("SD1", .T.,,_aYesField,.T.)
	for _k := 1 to len(aTemp)
		Aadd(aHeader, aTemp[_k])
	next _k
	//{"D1_ITEM","D1_COD","D1_UM","D1_QUANT","D1_VUNIT","D1_TOTAL","D1_VALIPI","D1_VALICM","D1_TES","D1_CC","D1_CONTA","D1_CF","D1_DESC" }
	nD1Item	  := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_ITEM" })
	nD1Cod	  := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_COD" })
	nD1Descr  := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_SDESCRI" })
	nD1Um	  := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_UM" })
	nD1Quant  := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_QUANT" })
	nD1Vunit  := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_VUNIT" })
	nD1Total  := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_TOTAL" })
	nD1Ordem    := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_ORDEM" })
	nTJCodBem	:= aScan(aHeader,{|x| Alltrim(x[02]) == "TJ_CODBEM" })	//	Incluir
	nCTTDscC	:= aScan(aHeader,{|x| Alltrim(x[02]) == "CTT_DESC01" })	//	Incluir	--	P/ Conesul, considerar descrição do C.Custos cujo código equivale aos 4 dígitos iniciais do Centro de Custos em uso pelo veículo.
	nD1Ped		:= aScan(aHeader,{|x| Alltrim(x[02]) == "D1_PEDIDO" })	//	Incluir
	nD1ItPed	:= aScan(aHeader,{|x| Alltrim(x[02]) == "D1_ITEMPC" })	//	Incluir
	nC7User		:= aScan(aHeader,{|x| Alltrim(x[02]) == "C7_USER" })	//	Incluir
	nC7NumSc	:= aScan(aHeader,{|x| Alltrim(x[02]) == "C7_NUMSC" })	//	Incluir
	nC7ItSc		:= aScan(aHeader,{|x| Alltrim(x[02]) == "C7_ITEMSC" })	//	Incluir
	nC7Solic	:= aScan(aHeader,{|x| Alltrim(x[02]) == "C7_SOLICIT" })	//	Incluir
	nC7Obs		:= aScan(aHeader,{|x| Alltrim(x[02]) == "C7_OBS" })     //	Incluir

	Processa({|| aCols := aClone(FB104SQL(aHeader))} )

	If Len(aCols) = 0
		MsgInfo("Sem dados a apresentar.","Atenção")
		Return
	EndIf

	AAdd( aObjects, { 100,  100, .T., .T. } )
	aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects, .T. )

	aPosObj[1,1] ++

	oDlg := TDialog():New(0,0,aSizeAut[6],aSizeAut[5],cCadastro,,,,,CLR_BLACK,CLR_WHITE,,,.T.)

	cNumNF := Alltrim(SF1->F1_DOC)
	oSayNF := TSay():Create(oDlg,{||RetTitle("F1_DOC")},aPosObj[1,1],aPosObj[1,2],,/*oFont*/,,,,.T.,CLR_BLACK,CLR_WHITE,070,20)
	oGetNF := TGet():New(aPosObj[1,1],aPosObj[1,2]+25 , { | u | If( PCount() == 0, cNumNF, cNumNF := u ) }, oDlg, 050, 008, "@!", {|| .T.} , 0, 16777215,,.F.,,.T.,,.F., {|| .F.} ,.F.,.F.,,.F.,.F. ,,"cNumNF",,,,.T.  )

	cSerie  := Alltrim(SF1->F1_SERIE)
	oSaySer := TSay():Create(oDlg,{||RetTitle("F1_SERIE")},aPosObj[1,1],aPosObj[1,2] + 85,,/*oFont*/,,,,.T.,CLR_BLACK,CLR_WHITE,070,20)
	oGetSer := TGet():New(aPosObj[1,1],aPosObj[1,2]+105 , { | u | If( PCount() == 0, cSerie, cSerie := u ) }, oDlg, 030, 008, "@!", {|| .T.} , 0, 16777215,,.F.,,.T.,,.F., {|| .F.} ,.F.,.F.,,.F.,.F. ,,"cSerie",,,,.T.  )

	cFornece:= Alltrim(SF1->F1_FORNECE)
	oSayFor := TSay():Create(oDlg,{||RetTitle("F1_FORNECE")},aPosObj[1,1],aPosObj[1,2] + 150,,/*oFont*/,,,,.T.,CLR_BLACK,CLR_WHITE,070,20)
	oGetFor := TGet():New(aPosObj[1,1],aPosObj[1,2]+185 , { | u | If( PCount() == 0, cFornece, cFornece := u ) }, oDlg, 050, 008, "@!", {|| .T.} , 0, 16777215,,.F.,,.T.,,.F., {|| .F.} ,.F.,.F.,,.F.,.F. ,,"cFornece",,,,.T.  )

	cLoja   := Alltrim(SF1->F1_LOJA)
	oSayLoj := TSay():Create(oDlg,{||RetTitle("F1_LOJA")},aPosObj[1,1],aPosObj[1,2] + 250,,/*oFont*/,,,,.T.,CLR_BLACK,CLR_WHITE,070,20)
	oGetLoj := TGet():New(aPosObj[1,1],aPosObj[1,2]+265 , { | u | If( PCount() == 0, cLoja, cLoja := u ) }, oDlg, 025, 008, "@!", {|| .T.} , 0, 16777215,,.F.,,.T.,,.F., {|| .F.} ,.F.,.F.,,.F.,.F. ,,"cLoja",,,,.T.  )

	cNomeFor:= Alltrim(SA2->A2_NOME)
	oSayNom := TSay():Create(oDlg,{||RetTitle("A2_NOME")},aPosObj[1,1],aPosObj[1,2] + 305,,/*oFont*/,,,,.T.,CLR_BLACK,CLR_WHITE,070,20)
	oGetNom := TGet():New(aPosObj[1,1],aPosObj[1,2]+345 , { | u | If( PCount() == 0, cNomeFor, cNomeFor := u ) }, oDlg, 165, 008, "@!", {|| .T.} , 0, 16777215,,.F.,,.T.,,.F., {|| .F.} ,.F.,.F.,,.F.,.F. ,,"cNomeFor",,,,.T.  )

	// F1_VALBRUT
	//nValbrut:= Alltrim(SF1->F1_VALBRUT)
	//oSayVal := TSay():Create(oDlg,{||RetTitle("F1_VALBRUT")},aPosObj[1,1]+12,aPosObj[1,2],,/*oFont*/,,,,.T.,CLR_BLACK,CLR_WHITE,070,20)
	//oGetVal := TGet():New(aPosObj[1,1]+12,aPosObj[1,2]+25 , { | u | If( PCount() == 0, nValbrut, nValbrut := u ) }, oDlg, 040, 008, "@R 999,999,999.99", {|| .T.} , 0, 16777215,,.F.,,.T.,,.F., {|| .F.} ,.F.,.F.,,.F.,.F. ,,"nValbrut",,,,.T.  )

	aGetDados := MsNewGetDados():New(aPosObj[1,1] +30 ,aPosObj[1,2],aPosObj[1,3]*.90,aPosObj[1,4]  ,GD_UPDATE,"AllwaysTrue()","AllwaysTrue()","", {"CNB_CNRSER"},,,/*fieldok*/,/*superdel*/,/*delok*/,oDlg,aHeader,aCols)
	aGetDados:oBrowse:bLDblClick := {|| iif( aGetDados:oBrowse:nColPos == 1, fSelect( 1, aGetDados:oBrowse:nColPos, aGetDados:oBrowse:nAt, aGetDados) ,  aGetDados:EDITCELL() )}

	//AADD( aBntAdic, { "" /*cBitmap*/, {|| fSelect( 2, aGetDados:oBrowse:nColPos, aGetDados:oBrowse:nAt, aGetDados ) } /*bExec*/, "#Inverte Seleção" /*cTitle*/ } )
	//AADD( aBntAdic, { "" /*cBitmap*/, {|| fSelect( 3, aGetDados:oBrowse:nColPos, aGetDados:oBrowse:nAt, aGetDados ) } /*bExec*/, "#Desmarca Todos" /*cTitle*/ } )

	oDlg:lMaximized := .T.
	oDlg:Activate(,,,.T.,{|| },, {|| EnchoiceBar(oDlg,{||  (lSair:=.F.,IIF(fValid(aGetDados:aCols), oDlg:End(),Nil) ) },{|| (lSair:=.T. , oDlg:End() ) },,aBntAdic) } )

	aDados := {}
	lMarkAll := .T.

	If ! lSair
		For nX := 1 to Len(aGetDados:aCols)
			If aGetDados:aCols[nX, 1]:CNAME == oOK:CNAME
				aadd(aDados,aGetDados:aCols[nX])
			EndIf
		Next nX

		If MsgYesNo("Deseja confirmar o recebimento de todos os produtos?", _cRotina)
			//U_ShowArray(aDados)
			fExec103(aDados)
		EndIf
	EndIf

Return

// -- Rotina que Classifica a NF Entrada
Static Function fExec103(aDados)

	Local _aArea   := GetArea()
	Local aCabec   := {}
	Local aItens   := {}
	Local aLinha   := {}
	Local nX
	Private lMsHelpAuto := .T.
	Private lMsErroAuto := .F.

	dbSelectArea("SD1")
	SD1->(dbSetOrder(1))

	// Cabeçalho da nota
	aadd(aCabec,{"F1_TIPO"     , SF1->F1_TIPO    , Nil })
	aadd(aCabec,{"F1_FORMUL"   , SF1->F1_FORMUL  , Nil })
	aadd(aCabec,{"F1_DOC"      , SF1->F1_DOC     , Nil })
	aadd(aCabec,{"F1_SERIE"    , SF1->F1_SERIE   , Nil })
	aadd(aCabec,{"F1_EMISSAO"  , SF1->F1_EMISSAO , Nil })
	aadd(aCabec,{"F1_FORNECE"  , SF1->F1_FORNECE , Nil })
	aadd(aCabec,{"F1_LOJA"     , SF1->F1_LOJA    , Nil })
	aadd(aCabec,{"F1_ESPECIE"  , SF1->F1_ESPECIE , Nil })
	aadd(aCabec,{"F1_EST"	   , SF1->F1_EST     , Nil })

	aadd(aCabec,{"F1_COND"	   , SF1->F1_SCOND   , Nil })
	aadd(aCabec,{"E2_NATUREZ"  , SF1->F1_SNATURE , Nil })	//machado 19/01/22 CH 58721
	aadd(aCabec,{"F1_CHVNFE"   , SF1->F1_SCHVNFE , Nil })

	//aadd(aCabec,{"F1_DTDIGIT"  , dDataBase , Nil })

	dbSelectArea("SC7")
	SC7->(dbSetOrder(1))

	nDescTotal := 0
	nDespTotal := 0

	// Itens da nota
	For nX := 1 To Len(aDados)
		If SD1->(dbSeek(xFilial("SD1") + SF1->(F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA) + aDados[nX,nD1Cod] + aDados[nX,nD1Item] ))
			aLinha := {}

			If PadL(AllTrim(SD1->D1_ITEM), TamSX3('D1_ITEM')[1], '0') != PadL(AllTrim(cValToChar(nX)), TamSX3('D1_ITEM')[1], '0')
				RecLock('SD1', .F.)
				SD1->D1_ITEM := PadL(AllTrim(cValToChar(nX)), TamSX3('D1_ITEM')[1], '0')
				SD1->(MsUnlock())
			EndIf

			//aadd(aLinha,{"D1_ITEM"	  , SD1->D1_ITEM   , Nil})
			aadd(aLinha,{"LINPOS",	"D1_ITEM"	  , SD1->D1_ITEM   , Nil})
			aadd(aLinha,{"D1_COD"	  , SD1->D1_COD    , Nil})
			//aadd(aLinha,{"D1_QUANT"	  , SD1->D1_QUANT  , Nil})
			//aadd(aLinha,{"D1_VUNIT"	  , SD1->D1_VUNIT  , Nil})
			//aadd(aLinha,{"D1_TOTAL"	  , SD1->D1_TOTAL  , Nil})

			// aadd(aLinha,{"D1_TES"      , SD1->D1_STES     ,Nil})
			//aadd(aLinha,{"D1_STES"     , SD1->D1_STES     ,Nil})

			aadd(aLinha,{"D1_CF"      , SD1->D1_SCF     ,Nil})

			/*If ! Empty(SD1->D1_SPEDIDO)
				aadd(aLinha,{"D1_PEDIDO"   , SD1->D1_SPEDIDO  ,Nil})
				//aadd(aLinha,{"D1_SPEDIDO"  , SD1->D1_SPEDIDO  ,Nil})
		EndIf
			
		If ! Empty(SD1->D1_SITEMPC)
				aadd(aLinha,{"D1_ITEMPC"   , SD1->D1_SITEMPC  ,Nil})
				//aadd(aLinha,{"D1_SITEMPC"  , SD1->D1_SITEMPC  ,Nil})
		EndIf*/
			
			/*If SC7->(MsSeek( xFilial("SC7") + SD1->(D1_SPEDIDO + D1_SITEMPC )))
		If SC7->C7_DESC > 0
					aadd(aLinha,{"D1_DESC", SC7->C7_DESC  ,Nil})
		EndIf
				
		If SC7->C7_VLDESC > 0
					aadd(aLinha,{"D1_VALDESC", SC7->C7_VLDESC  ,Nil})
		EndIf
				
		If SC7->C7_DESPESA > 0
					aadd(aLinha,{"D1_DESPESA", SC7->C7_DESPESA  ,Nil})
		EndIf
				
				// Rhyan
				// nC7Preco := SC7->C7_PRECO
				// nC7Quant := SC7->C7_QUANT
				// nC7Total := SC7->C7_TOTAL

				// RecLock('SC7', .F.)
				// SC7->C7_PRECO := SD1->D1_VUNIT
				// SC7->C7_QUANT := SD1->D1_QUANT
				// SC7->C7_TOTAL := SD1->D1_TOTAL
				// SC7->(MsUnlock())
				//

				nDescTotal += SC7->C7_VLDESC
				nDespTotal += SC7->C7_DESPESA
	EndIf*/
			
			
			
			aadd(aLinha,{"D1_UM"	  , SD1->D1_UM  , Nil})
						
			aadd(aLinha,{"D1_LOCAL"	  , SD1->D1_LOCAL  , Nil})								
			
	If ! Empty(SD1->D1_SCONTA)
				aadd(aLinha,{"D1_CONTA"    , SD1->D1_SCONTA   ,Nil})
				//aadd(aLinha,{"D1_SCONTA"   , SD1->D1_SCONTA   ,Nil})				
	EndIf
			
	If ! Empty(SD1->D1_SCC)
				aadd(aLinha,{"D1_CC"       , SD1->D1_SCC      ,Nil})
				//aadd(aLinha,{"D1_SCC"      , SD1->D1_SCC      ,Nil})
	EndIf
						
	If ! Empty(SD1->D1_SORDEM)
				aadd(aLinha,{"D1_ORDEM"    , SD1->D1_SORDEM   ,Nil})
				//aadd(aLinha,{"D1_SORDEM"   , SD1->D1_SORDEM   ,Nil})
	EndIf
			
			//aadd(aLinha,{"D1_ORDEM"    , SD1->D1_ORDEM   ,Nil})
			
	If ! Empty(SD1->D1_SNFORI)
				aadd(aLinha,{"D1_NFORI"   , SD1->D1_SNFORI   ,Nil})
				//aadd(aLinha,{"D1_SNFORI"  , SD1->D1_SNFORI   ,Nil})
	EndIf
			
	If ! Empty(SD1->D1_SSERIOR)
				aadd(aLinha,{"D1_SERIORI" , SD1->D1_SSERIOR  ,Nil})
				//aadd(aLinha,{"D1_SERIORI" , SD1->D1_SSERIOR  ,Nil})
	EndIf
			
	If ! Empty(SD1->D1_SITEMOR)
				aadd(aLinha,{"D1_ITEMORI" , SD1->D1_SITEMOR  ,Nil})
				//aadd(aLinha,{"D1_SITEMOR" , SD1->D1_SITEMOR  ,Nil})
	EndIf
									
			// If SD1->D1_SIPI <> SD1->D1_IPI  .and. SD1->D1_SIPI > 0
	If SD1->D1_SIPI > 0
				aadd(aLinha,{"D1_IPI"     , SD1->D1_SIPI    ,Nil})
				//aadd(aLinha,{"D1_SIPI"    , SD1->D1_SIPI    ,Nil})
	EndIf
			
			// If SD1->D1_SBASEIP <> SD1->D1_BASEIPI .and. SD1->D1_SBASEIP > 0							
	If SD1->D1_SBASEIP > 0
				aadd(aLinha,{"D1_BASEIPI" , SD1->D1_SBASEIP ,Nil})
				//aadd(aLinha,{"D1_SBASEIP" , SD1->D1_SBASEIP ,Nil})	
	EndIf
			
			// If SD1->D1_SVALIPI <> SD1->D1_VALIPI  .and. SD1->D1_SVALIPI > 0
	If SD1->D1_SVALIPI > 0
				aadd(aLinha,{"D1_VALIPI"  , SD1->D1_SVALIPI ,Nil})
				//aadd(aLinha,{"D1_SVALIPI" , SD1->D1_SVALIPI ,Nil})
	EndIf
			
			// If SD1->D1_SPICM <> SD1->D1_PICM  .and. SD1->D1_SPICM > 0
	If SD1->D1_SPICM > 0
				aadd(aLinha,{"D1_PICM"     , SD1->D1_SPICM   ,Nil})
				//aadd(aLinha,{"D1_SPICM"    , SD1->D1_SPICM   ,Nil})
	EndIf
			
			// If SD1->D1_SBASEIC <> SD1->D1_BASEICM .and. SD1->D1_SBASEIC > 0
	If SD1->D1_SBASEIC > 0
				aadd(aLinha,{"D1_BASEICM" , SD1->D1_SBASEIC  ,Nil})
				//aadd(aLinha,{"D1_SBASEIC" , SD1->D1_SBASEIC  ,Nil})
	EndIf
			
			// If SD1->D1_SVALICM <> SD1->D1_VALICM .and. SD1->D1_SVALICM > 0 
	If SD1->D1_SVALICM > 0
				aadd(aLinha,{"D1_VALICM"  , SD1->D1_SVALICM  ,Nil})
				//aadd(aLinha,{"D1_SVALICM" , SD1->D1_SVALICM  ,Nil})
	EndIf
			
			// If SD1->D1_SICMSRT <> SD1->D1_ICMSRET .and. SD1->D1_SICMSRT > 0
	If SD1->D1_SICMSRT > 0
				aadd(aLinha,{"D1_ICMSRET" , SD1->D1_SICMSRT ,Nil})
				//aadd(aLinha,{"D1_SICMSRT" , SD1->D1_ICMSRET ,Nil})
	EndIf
			
			// If SD1->D1_SBRICMS <> SD1->D1_BRICMS .and. SD1->D1_SBRICMS > 0
	If SD1->D1_SBRICMS > 0
				aadd(aLinha,{"D1_BRICMS" , SD1->D1_SBRICMS ,Nil})
				//aadd(aLinha,{"D1_SBRICMS" , SD1->D1_BRICMS,Nil})
	EndIf
			
			// Tentativas para resolver problema no recebimento
			aadd(aLinha,{"D1_TIPO"  , SD1->D1_TIPO  ,Nil})
			aadd(aLinha,{"D1_DOC"  , SD1->D1_DOC  ,Nil})
			aadd(aLinha,{"D1_SERIE"  , SD1->D1_SERIE  ,Nil})			
				
			aadd(aLinha,{"D1_QUANT"	  , SD1->D1_SQUANT  , Nil})
			//aadd(aLinha,{"D1_SQUANT"  , SD1->D1_SQUANT  , Nil})
			aadd(aLinha,{"D1_VUNIT"	  , SD1->D1_VUNIT  , Nil})
			aadd(aLinha,{"D1_TOTAL"	  , SD1->D1_TOTAL  , Nil})
			aadd(aLinha,{"D1_TES"      , SD1->D1_STES     ,Nil})
			// aLinha := aClone(FWVetByDic(aLinha, 'SD1'))
									
			aadd(aItens,aLinha)
EndIf
Next
	
	//If nDescTotal > 0 
	//	aadd(aCabec,{"F1_DESCONT", nDescTotal , Nil })
	//EndIf
	//
	//If nDespTotal > 0
	//	aadd(aCabec,{"F1_DESPESA", nDespTotal , Nil })
	//EndIf
	
	// --------------------------------------------------------
	// Rhyan
	// --------------------------------------------------------
	AADD(aCabec,{"F1_DESCONT"		, SF1->F1_DESCONT 				, Nil})
	AADD(aCabec,{"F1_DESPESA"		, SF1->F1_DESPESA 				, Nil})
	AADD(aCabec,{"F1_FRETE"			, SF1->F1_FRETE 				, Nil})
			
	// ICMS Retido
	AADD(aCabec,{"F1_BRICMS"		, SF1->F1_BRICMS				, Nil})
	AADD(aCabec,{"F1_ICMSRET"		, SF1->F1_ICMSRET				, Nil})

	// ICMS Normal
	AADD(aCabec,{"F1_BASEICM"		, SF1->F1_BASEICM				, Nil})
	AADD(aCabec,{"F1_VALICM"		, SF1->F1_VALICM				, Nil})

	// IPI
	AADD(aCabec,{"F1_BASEIPI"		, SF1->F1_BASEIPI				, Nil})
	AADD(aCabec,{"F1_VALIPI"		, SF1->F1_VALIPI				, Nil})

	// Cofins Retido
	// AADD(aCabec,{"F1_BASCOFI"  		, SF1->F1_BASCOFI				, Nil})	
	// AADD(aCabec,{"F1_VALCOFI"  		, SF1->F1_VALCOFI				, Nil})	

	// PIS Retido
	// AADD(aCabec,{"F1_BASPIS"  		, SF1->F1_BASPIS				, Nil})	
	// AADD(aCabec,{"F1_VALPIS"  		, SF1->F1_VALPIS				, Nil})		

	// CSLL Retido
	// AADD(aCabec,{"F1_BASCSLL"  		, SF1->F1_BASCSLL				, Nil})	
	// AADD(aCabec,{"F1_BASCSLL"  		, SF1->F1_VALCSLL				, Nil})
	// AADD(aCabec,{"E2_BASECSL"		, SF1->F1_BASCSLL				, Nil})
	// AADD(aCabec,{"E2_CSLL"			, SF1->F1_VALCSLL				, Nil})
	// --------------------------------------------------------

	// U_ShowArray(aCabec)
	// U_ShowArray(aItens)
	
	lMsHelpAuto := .T.
	lMsErroAuto := .F.				
	
	MSExecAuto({|x,y,z,w| MATA103(x,y,z,w)},U_OrdAuto(aCabec), aItens,4,.F.) // Alteração

	// Rhyan
	// dbSelectArea("SC7")
	// SC7->(dbSetOrder(1))
	// 
	// For nX := 1 To Len(aDados)
		// If SD1->(dbSeek(xFilial("SD1") + SF1->(F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA) + aDados[nX,nD1Cod] + aDados[nX,nD1Item] ))	
			// If SC7->(MsSeek( xFilial("SC7") + SD1->(D1_SPEDIDO + D1_SITEMPC )))
				// RecLock('SC7', .F.)
					// SC7->C7_PRECO := nC7Preco
					// SC7->C7_QUANT := nC7Quant
					// SC7->C7_TOTAL := nC7Total
				// SC7->(MsUnlock())
			// EndIf
		// EndIf
	// Next
	//
	
If !lMsErroAuto
		RecLock("SF1", .F.)
		SF1->F1_SAGUARD := "2"
		SF1->F1_SUSUREC := Alltrim(UsrRetName(__CUSERID))	
		MsUnlock()
		MsgInfo("A nota fiscal "+ Alltrim(SF1->F1_DOC) + " - "+ Alltrim(SF1->F1_SERIE) +" foi Recebida/Classificada com sucesso!", _cRotina)
Else
		MsgInfo("Ocorreu um problema no Recebimento/Classificação na nota fiscal "+ Alltrim(SF1->F1_DOC) + " - "+ Alltrim(SF1->F1_SERIE) +", verifique a tela a seguir.", _cRotina)
		MostraErro()
EndIf
	
	RestArea(_aArea)	
Return

// Verifica se o usuario marcou todos os itens
Static Function fValid(aColsBrw)
	Local lOk := .T.
	Local nY
	For nY := 1 to Len(aColsBrw)
		If aColsBrw[nY, 1]:CNAME != oOK:CNAME
			lOk := .F.										
		EndIf
	Next nY
	
	If !lOk
		MsgAlert("Confirme o recebimento de todos os produtos.", _cRotina)
	EndIf
Return lOk


// -- Monta aCols do Browse
Static Function FB104SQL(aHeader)

	Local aItem		:= {}
	Local cQuery	:= ""
	Local cCRLF		:= CHR(13)+CHR(10)	
	Local nCount	:= 0		
	Local nLenIte	:= 0
	Local aArray	:= Array(Len(aHeader)+1)

	cQuery := " SELECT * " + cCRLF	
	cQuery += " FROM "+RetSqlName("SD1")+" SD1" + cCRLF
	cQuery += " WHERE SD1.D_E_L_E_T_ = '' " + cCRLF
	cQuery += " AND D1_FILIAL = '"+xFilial("SD1")+"' " + cCRLF
	cQuery += " AND D1_DOC = '"+ SF1->F1_DOC +"' " + cCRLF
	cQuery += " AND D1_SERIE = '"+ SF1->F1_SERIE +"' " + cCRLF
	cQuery += " AND D1_FORNECE = '"+ SF1->F1_FORNECE +"' " + cCRLF
	cQuery += " AND D1_LOJA = '"+ SF1->F1_LOJA +"' " + cCRLF
	
	cQuery += " ORDER BY " + cCRLF
	cQuery += " D1_ITEM, D1_COD" + cCRLF
		
	MemoWrite("C:\temp\FB104SQL.txt", cQuery)
	
	TCQuery cQuery New Alias "TRB"

	DbSelectArea("TRB")
	TRB->(DbGoTop())

	Count to nCount
	ProcRegua(nCount)
	
	TRB->(DbGoTop())	
	SB1->(dbSetOrder(1))
	
	While !TRB->(Eof())

		IncProc("Construindo estrutura...")
		
		aADD(aItem,aClone(aArray))
		nLenIte := Len(aItem)
		
		aItem[nLenIte,1]		:= oNO
		aItem[nLenIte,nD1Item]	:= TRB->D1_ITEM
		aItem[nLenIte,nD1Cod]	:= TRB->D1_COD
		
		SB1->(dbSeek(xFilial("SB1") + TRB->D1_COD))		
		aItem[nLenIte,nD1Descr]	:= SB1->B1_DESC
				
		aItem[nLenIte,nD1Um]	:= TRB->D1_UM
		//aItem[nLenIte,nD1Quant]	:= TRB->D1_QUANT
		If TRB->D1_SQUANT > 0
			aItem[nLenIte,nD1Quant]	:= TRB->D1_SQUANT
		Else
			aItem[nLenIte,nD1Quant]	:= TRB->D1_QUANT
		EndIf
		aItem[nLenIte,nD1Vunit]	:= TRB->D1_VUNIT
		aItem[nLenIte,nD1Total]	:= TRB->D1_TOTAL
		
		aItem[nLenIte,nD1Ordem]	:= TRB->D1_ORDEM		
		
		/*aItem[nLenIte,nD1ValIPI]:= TRB->D1_VALIPI
		aItem[nLenIte,nD1ValICM]:= TRB->D1_VALICM
		aItem[nLenIte,nD1Tes]	:= IIF(Empty(TRB->D1_TES),TRB->D1_STES,TRB->D1_TES)
		aItem[nLenIte,nD1CC]	:= TRB->D1_CC
		aItem[nLenIte,nD1Conta]	:= TRB->D1_CONTA
		aItem[nLenIte,nD1CF]	:= TRB->D1_CF
		aItem[nLenIte,nD1Desc]	:= TRB->D1_DESC
		*/
		aItem[nLenIte,nD1Ped]	:= TRB->D1_PEDIDO
		aItem[nLenIte,nD1ItPed]	:= TRB->D1_ITEMPC
		aItem[nLenIte,nC7User]  := UsrFullName(posicione("SC7",1,(xFilial("SD1")+TRB->D1_PEDIDO+TRB->D1_ITEMPC),"C7_USER"))
		aItem[nLenIte,nTJCodBem]:= posicione("STJ",1,(xFilial("SD1")+TRB->D1_ORDEM),"TJ_CODBEM")
		if left(xFilial("SD1"),2) == '02'
			aItem[nLenIte,nCTTDscC] := posicione("CTT",1,(xFilial("CTT")+LEFT(posicione("STJ",1,(xFilial("SD1")+TRB->D1_ORDEM),"TJ_CCUSTO"),4)),"CTT_DESC01")
		else
			aItem[nLenIte,nCTTDscC] := posicione("CTT",1,(xFilial("CTT")+posicione("STJ",1,(xFilial("SD1")+TRB->D1_ORDEM),"TJ_CCUSTO")),"CTT_DESC01")
		endif
		aItem[nLenIte,nC7NumSc]	:= posicione("SC7",1,(xFilial("SD1")+TRB->D1_PEDIDO+TRB->D1_ITEMPC),"C7_NUMSC")
		aItem[nLenIte,nC7ItSc]	:= posicione("SC7",1,(xFilial("SD1")+TRB->D1_PEDIDO+TRB->D1_ITEMPC),"C7_ITEMSC")
		aItem[nLenIte,nC7Solic]	:= posicione("SC7",1,(xFilial("SD1")+TRB->D1_PEDIDO+TRB->D1_ITEMPC),"C7_SOLICIT")
		aItem[nLenIte,nC7Obs]	:= posicione("SC7",1,(xFilial("SD1")+TRB->D1_PEDIDO+TRB->D1_ITEMPC),"C7_OBS")
		aItem[nLenIte,Len(aItem[nLenIte])]	:= .F.

		TRB->(DbSkip())
	EndDo

	TRB->(DbCloseArea())

Return aItem


// -- Marcação Obrowse
Static Function fSelect( nFlag, nColuna, nLinha, oGrid1 )
	Local oOK := LoadBitmap( GetResources(), "LBOK" )
	Local oNO := LoadBitmap( GetResources(), "LBNO" )
	Local nI := 0

	If nColuna == 1 //-- para não executar para outras colunas, pois algumas editam com duplo clique
		If nFlag == 1
			If oGrid1:aCols[ nLinha, 1 ]:CNAME == oOK:CNAME
				oGrid1:aCols[ nLinha, 1 ] := oNO
			Else
				oGrid1:aCols[ nLinha, 1 ] := oOK
			Endif
		ElseIf nFlag == 2
			For nI := 1 To Len( oGrid1:aCols )
				If oGrid1:aCols[ nI, 1 ]:CNAME == oOK:CNAME
					oGrid1:aCols[ nI, 1 ] := oNO
				Else
					oGrid1:aCols[ nI, 1 ] := oOK
				Endif
			Next nI
		Else
			For nI := 1 To Len( oGrid1:aCols )
				oGrid1:aCols[ nI, 1 ] := oNO
			Next nI
		Endif
		oGrid1:oBrowse:Refresh()
	Endif
Return
