#Include "protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT100TOK  ºAutor  ³Daniel Tornisielo   º Data ³  22/06/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada para validar se a NFE 				      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function MT100TOK()
	Local lRet 		:= .T.
	Local aArea1 	:= GetArea()
	Local aArea2 	:= SC6->(GetArea())
	Local aArea3 	:= SC7->(GetArea())
	Local aArea4 	:= SD1->(GetArea())
	Local aArea5 	:= SF4->(GetArea())
	Local aAreaSD2 	:= SD2->(GetArea())

	Local nCF		:= GdFieldPos("D1_CF"	,	aHeader)
	Local nBem		:= GdFieldPos("D1_ZZBEM",	aHeader)
	Local nI        := 0
	Local cCFOPRem  := GetMv("ZZ_CFOPREM") //CFOP de Remessa
	Local cLinhas 	:= ""
	
	
	Local cM0_ESTADO	:= SM0->M0_ESTENT
	Local cBloqSerie	:= SuperGetMV("ZZ_BLQSERI",,'')
	Local cBloqUF		:= SuperGetMV("ZZ_BLQSRUF",,'')
	
	
	For nI := 1 To Len(aCols)
		If !aCols[nI,Len(aHeader)+1]
			If AllTrim(aCols[nI,nCF]) $ cCFOPRem .And. Empty(aCols[nI,nBem])
				If nI > 1 .And. !Empty(cLinhas)
					cLinhas += ', '	
				EndIf
				cLinhas += AllTrim(Str(nI)) 
				lRet := .F.
			EndIf
		EndIf
	Next nI
	
	If !Empty(cLinhas)
		If Msgyesno('As linhas ' + cLinhas + ' são de Remessa porém não foi informado o Código do Bem, deseja continuar assim mesmo?','Atenção')
	   		lRet := .T.
		EndIf
	EndIf
	
	If (ALLTRIM(FUNNAME()) != 'MLXMLEAL') .and. (ALLTRIM(FUNNAME()) != 'TMSA500') 
		DbSelectArea("SD1")  
		If FieldPos("D1_ZZGRUPO") > 0
		   
			If lRet
				For nI := 1 To Len(aCols)
					If !GdDeleted(nI)
						lRet := U_fValGru(GdFieldGet("D1_ZZGRUPO",nI),GdFieldGet("D1_COD",nI))
						If !lRet
							Alert("Produto " + AllTrim(GdFieldGet("D1_COD",nI)) + " não pertence ao Grupo " + AllTrim(GdFieldGet("D1_ZZGRUPO",nI)) + ".") 
							Return(lRet)
						EndIf
					EndIf
				Next nI
			EndIf
		
		EndIf    
	EndIf   
//cFormul == "S" // Formulário próprio

	if alltrim(cEspecie) $ "|CTE|CTEOS|"
		if alltrim(aInfAdic[10]) == '' .or. alltrim(aInfAdic[11]) == '' .or. alltrim(aInfAdic[12]) == '' .or. alltrim(aInfAdic[13]) == ''
			Alert("Doctos. Espécie CTE ou CTEOS devem conter dados dos municípios de origem e destino na aba Informações Adicinais [MT100TOK]") 
			Return(.F.)
		endif    
	endif
	
	if (cSerie $ cBloqSerie) .and. (cBloqSerie != '') .and. (cM0_ESTADO $ cBloqUF)
		Alert( "Série de documento bloqueada para lançamento. Favor efetuar nota fiscal de entrada de formulário próprio. [MT100TOK]" )
		RETURN(.F.)
	endif
	

	If (ALLTRIM(FUNNAME()) != 'TMSA500') 
		If Empty(_cChamado) 
			lRet := fChamado()
		EndIf
	EndIf
	
	RestArea(aAreaSD2)
	RestArea(aArea5)
	RestArea(aArea4)
	RestArea(aArea3)
	RestArea(aArea2)
	RestArea(aArea1)
Return(lRet)

***************************************************************
//+-------------------------------------------
//|Função: fChamado 
//+-------------------------------------------
STATIC FUNCTION fChamado()
	Local oSay1     := NIL
	Local oTGet1    := NIL
	Local oDlgCha  	:= NIL
	Local oTButton1 := NIL
	Local oFont		:= NIL
	Local cValor 	:= Space(TamSX3("F1_ZZCHAMA")[1])
	Local nOp		:= 0
	Local lRet		:= .F.  	  
    
	Define Dialog oDlgCha Title "Chamado" From 000,000 To 080,360 Pixel
		oSay1		:= 	TSay():Create(oDlgCha,{ || "Número do Chamado :" },08,05,,oFont,,,,.t.,Nil,)
		oTGet1 		:= 	TGet():New(05,60,bSetGet(cValor),oDlgCha,115,009,"@!",,0,,,.f.,,.t.,,.f.,,.f.,.f.,,.f.,.f.,,,,,,)
		oTButton1	:= 	TButton():New(25,135,"Ok",oDlgCha,{ || nOp := 1 , iif(Empty(cValor),nOp:=0,oDlgCha:End()) },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
	Activate Dialog oDlgCha Centered
	
	If Empty(cValor)
		Alert("Este Documento não pode ser incluido sem o número de chamado!")
		_cChamado := ""
		lRet := .F.
	Else
		If nOp == 1
			_cChamado := cValor
			lRet := .T.
		EndIf         
	EndIf
RETURN(lRet)    