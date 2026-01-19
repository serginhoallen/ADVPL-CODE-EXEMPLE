//{IX} 000014 = User Function FB001FAT( cRotina)
//{IX} 000075 = User Function FB001MNT(cAlias,nReg,_nOpcx)
//{IX} 000309 = User Function FB001OBR()
//{IX} 000342 = User Function FB001LOK()
//{IX} 000365 = User Function FB001TOK()
//{IX} 000396 = User Function FB001VLC(cCod, cLoja, cRotina,lVisual)
//{IX} 000464 = Static Function CarregaObr(cCod, cLoja, cRotina)
//{IX} ================================================================================
#Include 'Protheus.ch'
#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

User Function FB001FAT( cRotina)

	///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
	//±±³Programa  ³ FB001FAT ³ Autor ³ Claudio Henrique Ferreira   ³ Data ³ 18/06/15  ³±±
	//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	//±±³Unidade   ³ TRS                                   ³±±
	//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	//±±³Descricao ³ Tela de manutenção de Documento do Cliente                        ³±±
	//±±³          ³                                                                   ³±±
	//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	//±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
	//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	//±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
	//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	//±±³          ³  /  /  ³                                                          ³±±
	//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
	Local cAlias := "SZB"
	Private cCadastro := OemToAnsi("Cadastro de Documentos")
	Private aRotina := {}
	Private _cTipoCF  := ""
	Private _cCodigo  := ""
	Private _cLoja   := ""
	Private _dDataVld   := ctod("")
	Private _cCGC     := ""
	Private _cUF     := ""
	Private _cNreduz    := ""
	Private _cPessoa    := ""
	dbSelectArea(cAlias)
	dbSetOrder(1)



	IF cRotina == "C"
		If !FwIsAdmin()
			If !ALLTRIM(GETMV("MV_BLDOCCL")) $ __cUserID
				If ALLTRIM(GETMV("MV_BLDOCCL"))$__cUserID .OR.FwIsAdmin()
				Help(NIL, NIL, "MV_BLDOCCL", NIL, "Acesso negado para o usuário. ", 1, 0, NIL, NIL, NIL, NIL, NIL, {"Verifique o parâmetro MV_BLDOCCL"})
				Return(.T.)
			EndIf
		EndIf
		EndIf
		_cCodigo  := SA1->A1_COD
		_cLoja   := SA1->A1_LOJA
		_cCGC     := SA1->A1_CGC
		_cUF     := SA1->A1_EST
		_cNreduz    := Alltrim(SA1->A1_NOME)
		_cPessoa := SA1->A1_PESSOA
	ELSE
		_cCodigo  := SA2->A2_COD
		_cLoja   := SA2->A2_LOJA
		_cCGC     := SA2->A2_CGC
		_cUF     := SA2->A2_EST
		_cNreduz    := Alltrim(SA2->A2_NOME)
		_cPessoa := SA2->A2_TIPO
	ENDIF

	_cTipoCF  := cRotina

	U_FB001MNT(,,4)

Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a Funcao                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function FB001MNT(cAlias,nReg,_nOpcx)
	Local aButAdic := {}
	Local nX := 0
	Local nY :=0
	local l:=0
	Private _nOpc  := _nOpcx


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montando aHeader                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aNotFields  := {}
	AADD(aNotFields,"ZB_TIPOCF")
	AADD(aNotFields,"ZB_CODIGO")
	AADD(aNotFields,"ZB_LOJA")
	AADD(aNotFields,"ZB_CGC")
	AADD(aNotFields,"ZB_UF")
	AADD(aNotFields,"ZB_NREDUZ")

	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("SZB")
	nUsado  := 0
	aHeader := {}
	aCols   := {}
	Do While !Eof() .And. SX3->X3_ARQUIVO == "SZB"
		if AllTrim( SX3->X3_CAMPO )  <> "ZB_TIPOCF" .and. ;
				AllTrim( SX3->X3_CAMPO )  <> "ZB_CODIGO" .and. ;
				AllTrim( SX3->X3_CAMPO )  <> "ZB_LOJA" .and. ;
				AllTrim( SX3->X3_CAMPO )  <> "ZB_CGC" .and. ;
				AllTrim( SX3->X3_CAMPO )  <> "ZB_END" .and. ;
				AllTrim( SX3->X3_CAMPO )  <> "ZB_INSCR" .and. ;
				AllTrim( SX3->X3_CAMPO )  <> "ZB_UF" .and. ;
				AllTrim( SX3->X3_CAMPO )  <> "ZB_FILIAL" .and. ;
				AllTrim( SX3->X3_CAMPO )  <> "ZB_NREDUZ"
			AADD(aHeader, {   AllTrim(X3Titulo()),;
				SX3->X3_CAMPO,;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_ARQUIVO,;
				SX3->X3_CONTEXT } )
			nUsado++
		endif

		DbSelectArea("SX3")
		DbSkip()
	Enddo


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montando aCols                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AADD(aCols,Array(nUsado+1))
	For nX := 1 To nUsado
		aCols[Len(aCols)][nX] := CriaVar(aHeader[nX,2],.T.)
	Next nX
	aCols[Len(aCols)][nUsado+1] := .F.

	DbSelectArea("SZB")     // Restricoes das Marcacoes
	xChv := (xFilial()+_cCodigo + _cLoja + _cTipoCF)
	DbSetOrder(1)
	IF DbSeek(xChv)
		aCols := {}
		Do While !Eof() .And. SZB->ZB_FILIAL + SZB->ZB_CODIGO + SZB->ZB_LOJA + SZB->ZB_TIPOCF == xChv
			AADD(aCols,Array(nUsado+1))
			For nX := 1 To nUsado
				If ( aHeader[nX,10] !=  "V" )
					aCols[Len(aCols)][nX] := FieldGet(FieldPos(aHeader[nX,2]))
				Else
					aCols[Len(aCols)][nX] := CriaVar(aHeader[nX,2],.T.)
				EndIf
			Next nX
			SZC->(dbSetOrder(1))
			SZC->(MsSeek(xFilial("SZC")+aCols[Len(aCols)][1]))
			aCols[Len(aCols)][2]        := SZC->ZC_DESCRI
			aCols[Len(aCols)][nUsado+1] := .F.
			DbSelectArea("SZB")
			DbSkip()
		Enddo
	endif
	DbSeek(xChv)



	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis do Rodape do Modelo 2                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//_nTot := 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Titulo da Janela                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTitulo:="Cadastro de Documentos"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Array com descricao dos campos do Cabecalho do Modelo 2      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aC:={}
	// aC[n,1] = Nome da Variavel Ex.:"cCliente"
	// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
	// aC[n,3] = Titulo do Campo
	// aC[n,4] = Picture
	// aC[n,5] = Validacao
	// aC[n,6] = F3
	// aC[n,7] = Se campo e' editavel .t. se nao .f.

	AADD(aC,{"_cCodigo"  ,{15,005} ,"Codigo"    ,"@!"         ,'',"", .F.})
	AADD(aC,{"_cLoja"   ,{15,060} ,"Loja"     ,"@!"         ,'',"", .F.})
	AADD(aC,{"_cCGC"   ,{15,100} ,"CGC"     ,StrTran(PicPes(_cPessoa),"%C","")  ,'',"", .F.})
	AADD(aC,{"_cNreduz "  ,{30,005} ,"Nome  "   ,"@!"         ,'',"", .F.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Array com descricao dos campos do Rodape do Modelo 2         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aR:={}
	// aR[n,1] = Nome da Variavel Ex.:"cCliente"
	// aR[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
	// aR[n,3] = Titulo do Campo
	// aR[n,4] = Picture
	// aR[n,5] = Validacao
	// aR[n,6] = F3
	// aR[n,7] = Se campo e' editavel .t. se nao .f.
	//AADD(aR,{"_cDesc" ,{185,005} ,"Descricao"               ,"@!"              ,,.F.,.F.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Array com coordenadas da GetDados no modelo2                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCGD   := {100,2,200,393}

	aCordw := {115,2,516,750}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Validacoes na GetDados da Modelo 2                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//_cLinhaOk  := "AllwaysTrue()"
	_cLinhaOk  := "ExecBlock('FB001LOK',.F.,.F.)"
	//_cTudoOk   := "AllwaysTrue()"
	_cTudoOk   := "ExecBlock('FB001TOK',.F.,.F.)"

	aADD(aButAdic,{ "Doc. Obrigatórios", {|| U_FB001OBR()}, "Documentos Obrigatórios","Doc. Obrigatórios"})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chamada da Modelo2                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRetMod2:=Modelo2(cTitulo,aC,aR,aCGD,_nOpcx,_cLinhaOk,_cTudoOk,,,,999999,aCordw,,.F.,aButAdic)

	If lRetMod2 .And. (_nOpcx == 3 .Or. _nOpcx == 4)  // Incluiu,Alterou e Confirmou

		aRegNo    := {}
		lGravou   := .F.
		lTravou   := .T.
		nX        := 0
		nY        := 0
		nUsado    := Len(aHeader)
		bCampo    := {|nCPO| Field(nCPO) }

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Guarda os registro para reaproveita-los                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF (_nOpcx == 4)
			DbSelectArea("SZB")     // Restricoes das Marcacoes
			xChv := (xFilial() +  SZB->ZB_CODIGO + SZB->ZB_LOJA + SZB->ZB_TIPOCF)
			DbSetOrder(1)
			DbSeek(xChv)
			Do While !Eof() .And. SZB->ZB_FILIAL + SZB->ZB_CODIGO + SZB->ZB_LOJA + SZB->ZB_TIPOCF == xChv
				IF (_nOpcx == 4)
					AADD(aRegNo,Recno())
				endif
				DbSelectArea("SZB")
				DbSkip()
			Enddo
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os itens                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(aCols)
			lTravou := .F.
			If nX <= Len(aRegNo)
				DbSelectArea("SZB")
				DbGoTo(aRegNo[nX])
				RecLock("SZB",.F.)
				lTravou := .T.
			EndIf
			If ( !aCols[nX][nUsado+1] )
				If !lTravou
					RecLock("SZB",.T.)
				EndIf
				For nY := 1 to Len(aHeader)
					If aHeader[nY][10] <> "V"
						SZB->(FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY]))
					EndIf
				Next nY
				SZB->ZB_FILIAL  := xFilial("SZB")

				SZB->ZB_TIPOCF  := _cTipoCF
				SZB->ZB_CODIGO  := _cCodigo
				SZB->ZB_LOJA  := _cLoja
				SZB->ZB_CGC  := _cCGC
				SZB->ZB_UF   := _cUF
				SZB->ZB_NREDUZ  := _cNreduz
				MsUnLock()

				lGravou := .T.
			Else
				If lTravou
					SZB->(DbDelete())
				EndIf
			EndIf
			MsUnLock()
		Next nX

	Elseif lRetMod2 .And. _nOpcx == 5      // Excluiu e Confirmou

		DbSelectArea("SZB")     // Restricoes das Marcacoes
		DbSetOrder(1)
		For l:=1 To Len(aCols)
			If DbSeek(xFilial("SZB")+_cCodigo+_cLoja+_cTipoCF)
				RecLock("SZB",.F.)
				DbDelete()
				MsUnLock()
			Endif
		Next

	Endif

	SysRefresh()

Return(.T.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Documentos obrigatórios baseado no segmento do cliente/Fornecedor    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function FB001OBR()
	Local aCodObri := {}
	Local _xi:=0
	IF MsgNoYes("Deseja carregar os documentos Obrigatórios ?")

		aCodObri := aClone(CarregaObr(_cCodigo, _cLoja, _cTipoCF))[02]
		DbSelectArea("SZC")

		For _xi := 1 to Len(aCodObri)
			IF aScan(aCols,{|x| x[01] == aCodObri[_xi] }) == 0

				IF Len(aCols) == 1 .and. Empty(aCols[1,1])
					aCols := {}
				endif

				aADD(aCols,Array(Len(aHeader)+1))

				aCols[Len(aCols),01] := aCodObri[_xi]
				aCols[Len(aCols),02] := FBuscaCPO("SZC",1,xFilial("SZC") + aCodObri[_xi],"ZC_DESCRI")
				aCols[Len(aCols),03] := CtoD("")
				aCols[Len(aCols),04] := .F.
			endif
		next

	Endif

Return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validação da Linha (LInhaOK)                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function FB001LOK()

	Local _aArea := GetArea()
	Local lVolta := .T.

	If !GDDeleted( n )
		If lVolta
			//-- Verifica campos obrigatorios
			lVolta := MaCheckCols( aHeader, aCols, n )
		EndIf
		If lVolta
			//-- Verifica chave duplicada
			lVolta := GDCheckKey( {"ZB_TIPO"}, 4 )
		EndIf

	Endif

	RestArea(_aArea)
Return(lVolta)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validação da Linha (TudoOK)                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function FB001TOK()

	Local _aArea := GetArea()
	Local lVolta := .T.
	Local _xx:=0
	For _xx := 1 to Len(aCols)
		If !GDDeleted( _xx )
			If lVolta
				//-- Verifica campos obrigatorios
				lVolta := MaCheckCols( aHeader, aCols, _xx )
			EndIf
			If lVolta
				//-- Verifica chave duplicada
				lVolta := GDCheckKey( {"ZB_TIPO"}, 4 )
			EndIf

			IF !lVolta
				Exit
			endif

		Endif
	Next

	RestArea(_aArea)
Return(lVolta)



///*
//Validação da Data de validade e docs obrigatorios
//*/
User Function FB001VLC(cCod, cLoja, cRotina,lVisual)
	Local _lRet  := .T.
	//Local cErro  := ""
	Local aCodObri  := {}
	Local aCodSeg  := {}
	LOCAL FILSZC:=XFILIAL("SZC")
	Local _xo:=0
	Default lVisual := .T.

	If FWIsInCallStack( "U_FB501TMK" )

		Return .T.

	Endif

	IF Empty(cLoja)
		Return _lRet
	endif

	aCodObri := aClone(CarregaObr(cCod, cLoja, cRotina))

	_lRet  := aCodObri[01]
	aCodObri:= aCodObri[02]

	IF _lRet
		DbselectArea("SZB")
		SZB->(DbSetorder(1))
		IF SZB->(DbSeek(xFilial("SZB")+cCod + cLoja + cRotina))
			While SZB->(!EOF()) .and. SZB->ZB_FILIAL +SZB->ZB_CODIGO + SZB->ZB_LOJA + SZB->ZB_TIPOCF == xFilial("SZB")+cCod + cLoja + cRotina

				IF aScan(aCodSeg,SZB->ZB_TIPO) == 0
					aADD(aCodSeg,SZB->ZB_TIPO)
				Endif

				If SZB->ZB_DTVALID < dDatabase
					if lVisual
					    cTeliga := "Alerta 1 " + CHR(13)+CHR(10) + POSICIONE("SZC",1,FILSZC+SZB->ZB_TIPO,"ZC_DESCRI")+ " VENCIDO  " + CHR(13)+CHR(10)    //Sérgio chamado 64813
						//alert(POSICIONE("SZC",1,FILSZC+SZB->ZB_TIPO,"ZC_DESCRI")+" VENCIDO")
					endif
					_lRet := .f.
					Exit 
				endif

				SZB->(DBSkip())
			enddo
		elseIF Len(aCodObri) > 0
			if lVisual
				alert("CLIENTE SEM SEGMENTOS")
			endif
			_lRet := .f.
		endif

		IF _lRet
			For _xo := 1 to Len(aCodObri)
				IF aScan(aCodSeg,aCodObri[_xo]) == 0
					if lVisual
						alert("FALTA : "+aCodObri[_xo]+"-"+POSICIONE("SZC",1,FILSZC+aCodObri[_xo],"ZC_DESCRI"))
					endif
					_lRet := .f.
					Exit
				endif
			next
		Endif

		If lVisual .and. !_lRet
	        
			cTeliga := cTeliga + CHR(13)+CHR(10)   +"Alerta 2 "+ CHR(13)+CHR(10) + "Problema na Documentação apresenta bloqueio por falta de documentos obrigatórios ou vencimento dos mesmos.  " + CHR(13)+CHR(10)	//	Sergio chamado 64813
			//cErro := IIF(cRotina == "C", "Cliente", "Fornecedor") + " apresenta bloqueio por falta de documentos obrigatórios ou vencimento dos mesmos." + ;
			//	CHR(13)+ CHR(10) + "Contatar o Setor de Responsabilidade Técnica."
			//MsgInfo(cErro,"Problema na Documentação do " + IIF(cRotina == "C", "Cliente", "Fornecedor"))
		endif
	Endif

return _lRet


Static Function CarregaObr(cCod, cLoja, cRotina)
	Local aCodObri  := {}
	Local _lRet  := .T.
	Local cSegmento1:= ""
	Local cSegmento2:= ""
	Local cSegmento3:= ""
	Local cSegmento4:= ""
	Local cSegmento5:= ""
	Local cSegmento6:= ""
	Local cSegmento7:= ""
	Local cSegmento8:= ""
	Local cErro  := ""

	IF cRotina == "C"
		SA1->(DbSetOrder(1))
		SA1->(DbSeek(xFilial("SA1") + cCod + cLoja))
		cSegmento1 := SA1->A1_SATIV1
		cSegmento2 := SA1->A1_SATIV2
		cSegmento3 := SA1->A1_SATIV3
		cSegmento4 := SA1->A1_SATIV4
		cSegmento5 := SA1->A1_SATIV5
		cSegmento6 := SA1->A1_SATIV6
		cSegmento7 := SA1->A1_SATIV7
		cSegmento8 := SA1->A1_SATIV8
	elseif cRotina == "F"
		SA2->(DbSetOrder(1))
		SA2->(DbSeek(xFilial("SA2") + cCod + cLoja))
		cSegmento1 := SA2->A2_SATIV1
	Endif

	IF Empty(cSegmento1+cSegmento2+cSegmento3+cSegmento4+cSegmento5+cSegmento6+cSegmento7+cSegmento8)
		_lRet := .F.
	else
		cQuery := "SELECT * "
		cQuery += " FROM " + RetSqlTab("SZC")
		cQuery += " WHERE " + RetSqlCond("SZC")
		cQuery += "  AND ZC_CLIFOR = '"+cRotina+"'"
		cQuery += "  AND ZC_OBRIGAT = 'S'"
		cQuery += "  AND (ZC_SEG1 LIKE '%"+cSegmento1+"%'"
		cQuery += "   OR   ZC_SEG2 LIKE '%"+cSegmento1+"%'"
		cQuery += "   OR   ZC_SEG3 LIKE '%"+cSegmento1+"%'"
		cQuery += "   OR   ZC_SEG4 LIKE '%"+cSegmento1+"%'"
		cQuery += "   OR   ZC_SEG5 LIKE '%"+cSegmento1+"%'"
		IF !Empty(cSegmento2)
			cQuery += "   OR  ZC_SEG1 LIKE '%"+cSegmento2+"%'"
			cQuery += "   OR  ZC_SEG2 LIKE '%"+cSegmento2+"%'"
			cQuery += "   OR  ZC_SEG3 LIKE '%"+cSegmento2+"%'"
			cQuery += "   OR  ZC_SEG4 LIKE '%"+cSegmento2+"%'"
			cQuery += "   OR  ZC_SEG5 LIKE '%"+cSegmento2+"%'"
		Endif
		IF !Empty(cSegmento3)
			cQuery += "   OR  ZC_SEG1 LIKE '%"+cSegmento3+"%'"
			cQuery += "   OR  ZC_SEG2 LIKE '%"+cSegmento3+"%'"
			cQuery += "   OR  ZC_SEG3 LIKE '%"+cSegmento3+"%'"
			cQuery += "   OR  ZC_SEG4 LIKE '%"+cSegmento3+"%'"
			cQuery += "   OR  ZC_SEG5 LIKE '%"+cSegmento3+"%'"
		Endif
		IF !Empty(cSegmento4)
			cQuery += "   OR  ZC_SEG1 LIKE '%"+cSegmento4+"%'"
			cQuery += "   OR  ZC_SEG2 LIKE '%"+cSegmento4+"%'"
			cQuery += "   OR  ZC_SEG3 LIKE '%"+cSegmento4+"%'"
			cQuery += "   OR  ZC_SEG4 LIKE '%"+cSegmento4+"%'"
			cQuery += "   OR  ZC_SEG5 LIKE '%"+cSegmento4+"%'"
		Endif
		IF !Empty(cSegmento5)
			cQuery += "   OR  ZC_SEG1 LIKE '%"+cSegmento5+"%'"
			cQuery += "   OR  ZC_SEG2 LIKE '%"+cSegmento5+"%'"
			cQuery += "   OR  ZC_SEG3 LIKE '%"+cSegmento5+"%'"
			cQuery += "   OR  ZC_SEG4 LIKE '%"+cSegmento5+"%'"
			cQuery += "   OR  ZC_SEG5 LIKE '%"+cSegmento5+"%'"
		Endif
		IF !Empty(cSegmento6)
			cQuery += "   OR  ZC_SEG1 LIKE '%"+cSegmento6+"%'"
			cQuery += "   OR  ZC_SEG2 LIKE '%"+cSegmento6+"%'"
			cQuery += "   OR  ZC_SEG3 LIKE '%"+cSegmento6+"%'"
			cQuery += "   OR  ZC_SEG4 LIKE '%"+cSegmento6+"%'"
			cQuery += "   OR  ZC_SEG5 LIKE '%"+cSegmento6+"%'"
		Endif
		IF !Empty(cSegmento7)
			cQuery += "   OR  ZC_SEG1 LIKE '%"+cSegmento7+"%'"
			cQuery += "   OR  ZC_SEG2 LIKE '%"+cSegmento7+"%'"
			cQuery += "   OR  ZC_SEG3 LIKE '%"+cSegmento7+"%'"
			cQuery += "   OR  ZC_SEG4 LIKE '%"+cSegmento7+"%'"
			cQuery += "   OR  ZC_SEG5 LIKE '%"+cSegmento7+"%'"
		Endif
		IF !Empty(cSegmento8)
			cQuery += "   OR  ZC_SEG1 LIKE '%"+cSegmento8+"%'"
			cQuery += "   OR  ZC_SEG2 LIKE '%"+cSegmento8+"%'"
			cQuery += "   OR  ZC_SEG3 LIKE '%"+cSegmento8+"%'"
			cQuery += "   OR  ZC_SEG4 LIKE '%"+cSegmento8+"%'"
			cQuery += "   OR  ZC_SEG5 LIKE '%"+cSegmento8+"%'"
		Endif
		cQuery += " )"

		cQuery += " ORDER BY ZC_CODIGO "

		TCQUERY cQuery NEW ALIAS "TRBSEG"

		DbSelectArea("TRBSEG")
		DbGoTop()
		While !TRBSEG->(Eof())

			aADD(aCodObri, TRBSEG->ZC_CODIGO )

			TRBSEG->(DbSkip())
		End
		TRBSEG->(DbCloseArea())

	Endif

	If !_lRet
		cErro := IIF(cRotina == "C", "Cliente", "Fornecedor") + " sem Segmento(s) informado(s)" + ;
			CHR(13)+ CHR(10) + "Contatar o Setor Financeiro/Cadastro."
		MsgInfo(cErro,"Problema na Documentação do " + IIF(cRotina == "C", "Cliente", "Fornecedor"))
	endif

Return {_lRet,aCodObri}


