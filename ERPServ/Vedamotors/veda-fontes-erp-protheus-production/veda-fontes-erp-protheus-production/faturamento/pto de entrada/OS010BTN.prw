#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OS010BTN  ºAutor  ³Fabricio Cargnin    º Data ³  09/28/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Adiciona botão de importação de tabela CSV na enchoice da   º±±
±±º          ³tabela de preços                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function OS010BTN()

	//U_VDICSVTB(1)
	Local nOp     := 1
	Local aButton:={{ "Importar CSV"   , { || U_VDICSVTB(nOp) }, "Importar CSV", "Importar CSV" }}    /// Desativado temporariamente (Erro janela com MVC)

Return aButton
//Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OS010BTN  ºAutor  ³Fabricio Cargnin    º Data ³  09/28/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa importação da tabela de preços CSV                  ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VDICSVTB(nOpC)
	*****************************
	Local aDadCsv:={}
	Local lOK:=.F.
	Local lExtTble  := .F.
	Local aDadDA1   := {}
	Local cChave    := ''

	Private cTabela //:=CriaVar("DA0_CODTAB",.F.)
	Private nMoeda:=1

	Default nOpC:=1

	nOpC := 1
	cTabela:=CriaVar("DA0_CODTAB",.F.)


	Pergunte("OS010BTN",.T.)

	nMoeda:=mv_par02

	If !Empty(mv_par01)
		DA0->(DBSetOrder(1))
		If !DA0->(DBSeek(xFilial("DA0")+mv_par01))
			cTabela:=mv_par01

		Else
			cTabela:=mv_par01
			lExtTble := .T.

			//DA1->(DBSetOrder(1))

			//cChave := xFilial("DA1") + DA0->DA0_CODTAB

			//If DA1->(DbSeek(cChave))

			//	aDadDA1 := GetDA1( xFilial("DA1"), DA1->DA1_CODTAB )

			//Endif


		Endif
	Endif

	aDadCsv:=fLeArqu()

	If nOpC==1  /// Chamada da Alteração da tabela
		If len(aDadCsv)>0
			If !lExtTble
				U_fAddItem(aDadCsv)
			Else
				u_fAltItem(aDadCsv, aDadDA1)
			Endif
		Endif
	Else	//// Chamada do menu inicial (inclui tabela manual)
		MsgRun("Aguarde, gravando dados na nova tabela...",,{|| lOK:=fGeraTab(aDadCsv)} )
		If lOK
			Oms010Alt()
		Endif
	Endif


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OS010BTN  ºAutor  ³Fabricio Cargnin    º Data ³  09/28/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa importação da tabela de preços CSV                  ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fLeArqu()
	*************************

	Local cMascara  := "*.csv"
	Local cTitulo   := "Escolha a planilha CSV"
	Local nMascpad  := 0
	Local cDirini   := "\"
	Local lSalvar   := .T. /*.fabriF. = Salva || .T. = Abre*/
	Local nOpcoes   := GETF_LOCALHARD
	Local lArvore   := .F. /*.T. = apresenta o árvore do servidor || .F. = não apresenta*/
	Local aLinha
	Local aDadCsv	:={}

	targetDir := cGetFile( cMascara, cTitulo, nMascpad, cDirIni, lSalvar, nOpcoes, lArvore)

	nHandle:=FT_FUSE(targetDir)  //abrir

	If nHandle==-1
		Aviso("Erro de abertura","Falha na abertura do arquivo selecionado!",{"Volta"})
		Return aDadCsv
	Endif

	FT_FGOTOP() //vai para o topo

	Procregua(FT_FLASTREC())  //quantos registros para ler

	While !FT_FEOF()
		IncProc()

		//Capturar dados
		cLinha := Upper(FT_FREADLN())  //lendo a linha

		cLinha := StrTran(cLinha,",",".")

		aLinha := StrTokArr(cLinha,";")

		If Len(aLinha) == 2

			cLinha += "''"

			aLinha := StrTokArr(cLinha,";")

			If aLinha[3]== "''"
				aLinha[3] := '0'
			ENdif

		ENdif

		aadd(aDadCsv,aLinha)

		FT_FSKIP()   //proximo registro no arquivo txt
	End

	FT_FUSE()  //fecha o arquivo txt

Return aDadCsv


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OS010BTN  ºAutor  ³Microsiga           º Data ³  10/13/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function fAddItem(aDadCsv)
	*******************************
	Local aArea      := GetArea()
	Private lNovo    := .F.
	Private oDlgAtu
	Private cMaskDA1 := PesqPict('DA1', 'DA1_PRCVEN')


//Carregando os modelos de dados do cabeçalho e grid
	Private oModelPad  := FWModelActive()
	Private oModelGrid := oModelPad:GetModel('DA1DETAIL')

//Pegando posições do aHeader
	Private nPosProd   := aScan(oModelGrid:aHeader, {|x| AllTrim(x[2]) == AllTrim("DA1_CODPRO")})
	Private nPosDesc   := aScan(oModelGrid:aHeader, {|x| AllTrim(x[2]) == AllTrim("DA1_DESCRI")})
	Private nPosPrcV   := aScan(oModelGrid:aHeader, {|x| AllTrim(x[2]) == AllTrim("DA1_PRCVEN")})

//Linha Atual
	Private nLinAtu    := oModelGrid:nLine

//Linha encontrada
	Private nLinEnc    := 0

//Gets
	Private oGetCod, cGetCod := Space(TamSX3('B1_COD')[01])
	Private oGetDes, cGetDes := Space(TamSX3('B1_DESC')[01])
	Private oGetPrc, nGetPrc := 0
	Private oGetMsg, cGetMsg := ""


	fConfirmar(aDadCsv)

//Volta pra primeira linha
	oModelGrid:nLine := 1

	RestArea(aArea)
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OS010BTN  ºAutor  ³Fabricio Cargnin    º Data ³  09/28/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa importação da tabela de preços CSV                  ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fConfirmar(aDadCsv)

	Local nLin,nPosItem,nPosCod,cItem, i,nY

//Se for novo, adiciona uma nova linha
	If nOperacao == 3
		oModelGrid:AddLine()
		nLin := Len(oModelGrid:aCols)
		//Senão pega a linha encontrada
	Else
		nLin := nLinEnc
	EndIf

//Define a linha que será utilizada
	oModelGrid:nLine := nLin

	nPosItem	:=GdFieldPos("DA1_ITEM",oModelGrid:aHeader)
	nPosCod		:=GdFieldPos("DA1_CODPRO",oModelGrid:aHeader)

	If Empty(oModelGrid:acols[Len(oModelGrid:aCols)][nPosCod])
		cItem:=oModelGrid:acols[Len(oModelGrid:aCols)][nPosItem]
	Else
		cItem:=oModelGrid:acols[Len(oModelGrid:acols)][nPosItem]
		cItem:=Soma1(cItem)
		aadd(oModelGrid:acols,Array(Len(oModelGrid:aHeader)+1))
	Endif

	For i:=1 to len(aDadCsv)

		SB1->(DBSetorder(1))

		If SB1->(DBSeek(xFilial("SB1")+aDadCsv[i][1]))

			For nY	:= 1 To Len(oModelGrid:aHeader)
				If ( AllTrim(oModelGrid:aHeader[nY][2]) == "DA1_ITEM" )
					oModelGrid:aCols[Len(oModelGrid:aCols)][nY] := cItem
				ElseIf ( AllTrim(oModelGrid:aHeader[nY][2]) == "DA1_CODPRO" )
					oModelGrid:aCols[Len(oModelGrid:aCols)][nY] := SUBS(Alltrim(aDadCsv[i][1]),1,15)
				ElseIf ( AllTrim(oModelGrid:aHeader[nY][2]) == "DA1_DESCRI" )
					oModelGrid:aCols[Len(oModelGrid:aCols)][nY] := SUBS(SB1->B1_DESC,1,30)
				ElseIf ( AllTrim(oModelGrid:aHeader[nY][2]) == "DA1_PRCVEN" )
					oModelGrid:aCols[Len(oModelGrid:aCols)][nY] := val(STRTRAN(aDadCsv[i][2],",","."))
				ElseIf ( AllTrim(oModelGrid:aHeader[nY][2]) == "DA1_PRCBAS" )
					oModelGrid:aCols[Len(oModelGrid:aCols)][nY] := SB1->B1_PRV1
				Else
					If (oModelGrid:aHeader[nY,2] <> "DA1_REC_WT") .And. (oModelGrid:aHeader[nY,2] <> "DA1_ALI_WT") .And. (oModelGrid:aHeader[nY,2] <> "DA1_DESCRI")
						oModelGrid:aCols[Len(oModelGrid:aCols)][nY] := CriaVar(oModelGrid:aHeader[nY][2])
					EndIf
				EndIf
			Next nY

			If i<len(aDadCsv)

				oModelGrid:AddLine()
				nLin := Len(oModelGrid:aCols)
				oModelGrid:aCOLS[Len(oModelGrid:aCols)][Len(oModelGrid:aHeader)+1] := .F.
				cItem:=Soma1(cItem)
			Endif

		Else

		Endif

	Next i



Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OS010BTN  ºAutor  ³Fabricio Cargnin    º Data ³  10/13/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Geração da tabela de preços                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fGeraTab(aDadCsv)
	*********************************
	Local i
	Local lPri:=.T.
	Local cItem:="0001"

	Begin Transaction

		If len(aDadCsv)>0

			For i:=1 to len(aDadCsv)

				If ValType(aDadCsv[i][1])=="C"

					SB1->(DBSetorder(1))

					If SB1->(DBSeek(xFilial("SB1")+AllTrim(aDadCsv[i][1])))

						If lPri
							fCriaDA0()
							lPri:=.F.
						Endif

						Reclock("DA1",.T.)

						DA1->DA1_FILIAL	:=xFilial("DA1")
						DA1->DA1_CODTAB	:=DA0->DA0_CODTAB
						DA1->DA1_ITEM	:=cItem
						DA1->DA1_CODPRO	:=SB1->B1_COD
						DA1->DA1_PRCVEN	:=val(STRTRAN(aDadCsv[i][2],",","."))
						DA1->DA1_TPOPER	:=CriaVar("DA1_TPOPER",.T.)

						If(Len(aDadCsv[i])=3)
							DA1->DA1_QTDLOT	:=val(STRTRAN(aDadCsv[i][3],",","."))
						Else
							DA1->DA1_QTDLOT	:=CriaVar("DA1_QTDLOT",.T.)
						EndIf

						DA1->DA1_INDLOT	:=CriaVar("DA1_INDLOT",.T.)
						DA1->DA1_MOEDA	:=nMoeda
						DA1->DA1_DATVIG	:=DDATABASE
						DA1->DA1_ATIVO	:="1"

						DA1->(MSUnlock())
						cItem:=Soma1(cItem)

					Else
						DisarmTransaction()
						Alert("Verifique a linha "+Transf(i,"9999")+" do arquivo que possui um produto inválidas. Verifique o arquivo CSV!")
						Return .F.
					Endif

				Else
					DisarmTransaction()
					Alert("Verifique a linha "+Transf(i,"9999")+" do arquivo que possui informações inválidas. Verifique o arquivo CSV!")
					Return .F.
				Endif
			Next i

		Else
			Alert("Nenhum item para importar. Verifique o arquivo CSV!")
		Endif

	End Transaction

Return !lPri


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OS010BTN  ºAutor  ³Fabricio Cargnin    º Data ³  10/13/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria o cabeçalho da tabela de preços                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static function fCriaDA0()
	**************************


	Reclock("DA0",.T.)
	DA0->DA0_FILIAL	:=xFilial("DA0")
	DA0->DA0_CODTAB	:=If(!Empty(cTabela),cTabela, CriaVar("DA0_CODTAB",.T.))
	DA0->DA0_DESCRI	:="TABELA IMPORTADA VIA CSV"
	DA0->DA0_DATDE	:=DDATABASE
	DA0->DA0_HORADE	:=TIME()
	DA0->DA0_DATATE	:=CriaVar("DA0_DATATE",.T.)
	DA0->DA0_HORATE	:=CriaVar("DA0_HORATE",.T.)
	DA0->DA0_ATIVO	:=CriaVar("DA0_ATIVO",.T.)
	DA0->DA0_TPHORA	:=CriaVar("DA0_TPHORA",.T.)
	DA0->DA0_PORTAL	:="2"

	DA0->(MSUnlock())


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OS010BTN  ºAutor  ³Microsiga           º Data ³  10/13/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function fAltItem( aDadCsv, aDadDA1)
	
	Local aNewItem   := {}
	Local nX         := 0
	Private lNovo    := .F.
	Private oDlgAtu
	Private cMaskDA1 := PesqPict('DA1', 'DA1_PRCVEN')

	//Verifico se há no array de itens, algum item a ser incluído na tabela

	For nX := 2 to Len(aDadCsv)
		aAdd(aNewItem,{aDadCsv[nX][1], aDadCsv[nX][2], aDadCsv[nX][3]})
	Next nX


	If Len(aNewItem) > 0

		DelDa1(mv_par01)

		IncDA1(aNewItem)

	ENdif

	alert("Processo finalizado")
Return


Static Function IncDA1(aNewItem)

	Local nX    := 0
	Local cItem := ''

	For nX := 1 to Len(aNewItem)

		If SB1->(DBSeek(xFilial("SB1")+aNewItem[nX][1]))
			Reclock("DA1",.T.)
			cItem := GetcItem()

			DA1->DA1_FILIAL	:=xFilial("DA1")
			DA1->DA1_CODTAB	:=DA0->DA0_CODTAB
			DA1->DA1_ITEM	:=cItem
			DA1->DA1_CODPRO	:=SB1->B1_COD
			DA1->DA1_PRCVEN	:=val(STRTRAN(aNewItem[nX][2],",","."))
			DA1->DA1_TPOPER	:=CriaVar("DA1_TPOPER",.T.)

			If aNewItem[nX][3] <> '0'
				DA1->DA1_QTDLOT	:=val(STRTRAN(aNewItem[nX][3],",","."))
			EndIf

			DA1->DA1_INDLOT	:=CriaVar("DA1_INDLOT",.T.)
			DA1->DA1_MOEDA	:=nMoeda
			DA1->DA1_DATVIG	:=DDATABASE
			DA1->DA1_ATIVO	:="1"

			DA1->(MSUnlock())

		ENdif
	NExt nX

Return .T.




Static Function GetDa1(cFil, cCodTAb)
	Local aDados := {}
	Local cQuery := ''
	Local cAls   := GetNextAlias()


	cQuery := " SELECT DA1_CODPRO, DA1_PRCVEN, DA1_CODTAB, R_E_C_N_O_ AS RECNO, DA1_QTDLOT
	cQuery += " FROM " + RetSqlName("DA1")
	cQuery += " WHERE DA1_FILIAL = '"+cFil+"' AND DA1_CODTAB = '"+ cCodTAb+"' AND D_E_L_E_T_ = ''

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAls,.T.,.T.)

	While (cAls)->(!Eof())

		aAdd(aDados,{(cAls)->(RECNO),(cAls)->(DA1_CODPRO),(cAls)->(DA1_CODPRO), DA1_QTDLOT  })

		(cAls)->(dbSkip())
	End

	(cAls)->(dbCloseArea())
Return aDados


Static Function GetcItem()

	Local cQuery := ''
	Local cAls   := GetNextAlias()
	Local cItem  := ''

	cQuery := " SELECT MAX(DA1_ITEM) ITEM
	cQuery += " FROM " + RetSqlName("DA1")
	cQuery += " WHERE DA1_FILIAL = '"+xFilial("DA1")+"' AND DA1_CODTAB = '"+ mv_par01+"' AND D_E_L_E_T_ = ''

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAls,.T.,.T.)

	If !Empty( (cAls)->ITEM )
		cItem := Soma1( (cAls)->ITEM )
	Else
		cItem := '001'
	EndIf

	(cAls)->(dbCloseArea())

REturn cItem


Static Function GetLtDa1(cFil, cCodTAb, cCodProd, cLote)
	Local cQuery := ''
	Local cAls   := GetNextAlias()
	Local lRet   := .T.

	iF Empty(cLote)
		cLote := 0.0
	ENdif

	cQuery := " SELECT DA1_CODPRO, DA1_PRCVEN, DA1_CODTAB, R_E_C_N_O_ AS RECNO, DA1_QTDLOT
	cQuery += " FROM " + RetSqlName("DA1")
	cQuery += " WHERE DA1_FILIAL = '"+cFil+"' AND DA1_CODTAB = '"+ cCodTAb+"'
	cQuery += " AND DA1_CODPRO = '"+Alltrim(cCodProd)+"' AND DA1_QTDLOT = "+ cValtoChar(cLote)
	cQuery += " AND D_E_L_E_T_ = ''

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAls,.T.,.T.)

	If  (cAls)->(Eof())
		lRet := .F.
	End

	(cAls)->(dbCloseArea())
Return lRet

Static Function DelDa1(cTabela)

	cQuery := ""

	cQuery := " DELETE FROM " + RetSqlName( "DA1" )
	cQuery += " WHERE DA1_CODTAB = '"+ cTabela + "'"
	
	TcSqlExec( cQuery )

Return Nil
