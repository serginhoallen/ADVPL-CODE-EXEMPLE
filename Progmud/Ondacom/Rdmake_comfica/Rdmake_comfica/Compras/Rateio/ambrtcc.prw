#include 'protheus.ch'
#include 'parmtype.ch'

#define	_ITEM		1
#define	_CC			2
#define	_CONTA		3
#define	_ITEMCTA	4
#define	_CLVL		5
#define	_PERC		6
#define	_VALOR		7

/*/{Protheus.doc} AMBRTCC
Lê Arquivo de Texto para fazer o rateio do Pedido de Compra

@author 	Henrique Martins
@since 		13/09/2022
@version 	P11.8
@return 	N/A
@description - Solicitado pelo DP para ler um arquivo .csv (separado por ;) dentro do layout específico e importar os dados na tela de rateio do Pedido de Compra 

@obs		Atualização 2019.12.11. Eurai Rapelli - #48908 - Bloqueio Rateio C.C caso haja valor diferente de 100%
/*/
user function AMBRTCC()
	Local 	lCusto			:= 	CtbMovSaldo("CTT")
	Local 	lItem	 		:= 	CtbMovSaldo("CTD")
	Local 	lCLVL	 		:= 	CtbMovSaldo("CTH")
	Local	aHeadSCH		:=	oGetDad:aHeader
	Local 	nPosPerc		:= 	aScan(aHeadSCH,{|x| AllTrim(x[2]) == "CH_PERC" } )
	Local 	nPosItem		:= 	aScan(aHeadSCH,{|x| AllTrim(x[2]) == "CH_ITEM" } )
	Local 	nPosCC			:= 	aScan(aHeadSCH,{|x| AllTrim(x[2]) == "CH_CC"} )
	Local 	nPosConta		:= 	aScan(aHeadSCH,{|x| AllTrim(x[2]) == "CH_CONTA"} )
	Local 	nPosItemCta		:= 	aScan(aHeadSCH,{|x| AllTrim(x[2]) == "CH_ITEMCTA"} )
	Local 	nPosCLVL		:= 	aScan(aHeadSCH,{|x| AllTrim(x[2]) == "CH_CLVL"} )
	Local 	nPosVlRat		:= 	aScan(aHeadSCH,{|x| AllTrim(x[2]) == "CH_XRATEIO"} )
	Local 	nHeader     	:= 	0
	Local	cItem			:=	"00"
	Local	aRatTxt			:=	{}
	Local	nLinRat			:=	0

	aRatTxt := fLerRat()

	If Len(aRatTxt) == 0
		Alert("Arquivo de Rateio inválido!")
		return()
	EndIf

	//-- Se ja foi informado algum rateio, limpar o aCols
	oGetDad:aCols := {}

	For nLinRat := 1 to Len(aRatTxt)
		Aadd(oGetDad:aCols, Array(Len(aHeadSCH) + 1))
		For nHeader := 1 To Len(aHeadSCH)
			If Trim(aHeadSCH[nHeader][2]) <> "CH_ALI_WT" .And. Trim(aHeadSCH[nHeader][2]) <> "CH_REC_WT"
				oGetDad:aCols[Len(oGetDad:aCols)][nHeader] := CriaVar(aHeadSCH[nHeader][2])
			Endif
		Next
		cItem := Soma1(cItem)
		oGetDad:aCols[Len(oGetDad:aCols)][nPosItem]  := cItem
		oGetDad:aCols[Len(oGetDad:aCols)][Len(aHeadSCH)+1] := .F.

		// Interpreto os campos incluida possibilidade de variaveis de memoria
		oGetDad:aCols[Len(oGetDad:aCols)][nPosConta]	:= aRatTxt[nLinRat][_CONTA]


		If lCusto
			oGetDad:aCols[Len(oGetDad:aCols)][nPosCc]	:= aRatTxt[nLinRat][_CC]
		EndIf

		If lItem
			oGetDad:aCols[Len(oGetDad:aCols)][nPosItemCta]	:= aRatTxt[nLinRat][_ITEMCTA]
		EndIf

		If lClVl
			oGetDad:aCols[Len(oGetDad:aCols)][nPosClVl]	:= aRatTxt[nLinRat][_CLVL]
		EndIf

		oGetDad:aCols[Len(oGetDad:aCols)][nPosPerc] := aRatTxt[nLinRat][_PERC]
		oGetDad:aCols[Len(oGetDad:aCols)][nPosVlRat]:= aRatTxt[nLinRat][_VALOR]
	Next nLinRat
return

static function fLerRat()
	Local 	nHdlArq 		:= 	0
	Local 	cArquivo		:= 	""
	Local	aRet			:=	{}

	cArquivo 	:=	cGetFile("Todos (*.csv)|*.csv|","Pesquisa arquivos",0,,.T., GETF_LOCALHARD + GETF_NETWORKDRIVE)

	If !File(cArquivo)
		Help(" ",1,"NAOEXISARQ")
		lRet := .F.
	Else
		Processa( { | lEnd | aRet := fTextProc( cArquivo ) } )
		FClose( nHdlArq )
	EndIf

return(aRet)

static function fTextProc( cArquivo )
	Local	aRatTxt			:=	{}
	Local	nLinRat			:=	0
	Local 	nNumLinhas		:= 	0
	Local	nRateio			:=	0
	Local	cTexLine		:=	""
	Local	aInfos			:=	{}
	Local	nLin			:=	-1 // para usar como item
	Local	nTotal			:=	0
	Local	nPerSaldo		:=	100
	Local 	nPosConta		:= 	aScan(aHeader,{|x| AllTrim(x[2]) == "C7_CONTA" } )
	Local	cConta			:=	aCols[n][nPosConta]

	If Empty(cConta)
		cConta := CriaVar('CH_CONTA', .T.)
	EndIf

	FT_FUSE(cArquivo)
	FT_FGOTOP()

	nNumLinhas	:= FT_FLastRec() //MLCOUNT( cString , 79 )

	ProcRegua( nNumLinhas )

	FT_FGOTOP()

	While !FT_FEOF()
		nLin ++
		IncProc()
		If nLin > 0
			cTexLine := FT_FREADLN()
			//Realiza o tratamento no texto para que a cada existencia de ",", vire uma posicao de array
			cTexLine := StrTran( cTexLine , "." , "" )
			cTexLine := StrTran( cTexLine , "," , "." )
			cTexLine := StrTran( cTexLine , ";" , " ; " )

			aInfos := StrTokArr( cTexLine , ";" )

			CTT->(dbSetOrder(1))
			CTD->(dbSetOrder(1))
			CTH->(dbSetOrder(1))
			If !CTT->(dbSeek(xFilial("CTT")+AllTrim(aInfos[1])))
				Alert("Centro de Custo Inválido! Linha: " + Str(nLin))
				Alert("Importação Cancelada!")
				FT_FUSE()
				Return({})
			ElseIf !CTD->(dbSeek(xFilial("CTD")+AllTrim(aInfos[2])))
				Alert("Ítem Contábil Inválido! Linha: " + Str(nLin))
				Alert("Importação Cancelada!")
				FT_FUSE()
				Return({})
			/*		
			ElseIf !CTH->(dbSeek(xFilial("CTH")+AllTrim(aInfos[3])))
				Alert("Classe de Valor Inválido! Linha: " + Str(nLin))
				Alert("Importação Cancelada!")
				FT_FUSE()
				Return({})
			*/
			Else

				If Val(aInfos[4]) <> 0

					aAdd(aRatTxt,Array(7))
					nLinRat := Len(aRatTxt)
					aRatTxt[nLinRat][_ITEM] 	:= StrZero(nLin ,2)
					aRatTxt[nLinRat][_CC] 		:= AllTrim(aInfos[1])
					aRatTxt[nLinRat][_CONTA] 	:= cConta
					aRatTxt[nLinRat][_ITEMCTA] 	:= AllTrim(aInfos[2])
					aRatTxt[nLinRat][_CLVL] 	:= AllTrim(aInfos[3])
					aRatTxt[nLinRat][_PERC] 	:= 0
					aRatTxt[nLinRat][_VALOR] 	:= Abs( Val(aInfos[4]) )
					nTotal += aRatTxt[nLinRat][_VALOR]

				EndIf

			EndIf

		EndIf
		FT_FSKIP()
	endDo
	FT_FUSE()

	// For nLinRat := 1 to Len(aRatTxt)
	// 	If nLinRat == Len(aRatTxt)
	// 		aRatTxt[nLinRat][_PERC] := nPerSaldo
	// 	Else
	// 		aRatTxt[nLinRat][_PERC] := Round(((aRatTxt[nLinRat][_VALOR]/nTotal)*100),2)
	// 		nPerSaldo -= aRatTxt[nLinRat][_PERC]
	// 	EndIf
	// Next nLinRat

	// Faz Percentual de Rateio
	For nLinRat := 1 to Len(aRatTxt)
		If nLinRat == Len(aRatTxt)
			//Atualização 2019.12.11. Eurai Rapelli - #48908 - Bloqueio Rateio C.C caso haja valor diferente de 100%
			If nPerSaldo <= 0
				If nPerSaldo == 0
					nPerSaldo := -1
				Endif
				nPerSaldo := nPerSaldo*-1
				aRatTxt[nLinRat][_PERC] := nPerSaldo
				If nLinRat >= 2
					aRatTxt[nLinRat-1][_PERC] := aRatTxt[nLinRat-1][_PERC] - ( nPerSaldo + 0.01 )
				Endif
			Else
				aRatTxt[nLinRat][_PERC] := nPerSaldo
			Endif
		Else
			aRatTxt[nLinRat][_PERC] := Round(((aRatTxt[nLinRat][_VALOR]/nTotal)*100),6)
			nPerSaldo -= aRatTxt[nLinRat][_PERC]
		EndIf
	Next nLinRat
return(aRatTxt)
