#Include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO3     ºAutor  ³Alexandro           º Data ³  30/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inventario de material via microterminal.                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VEDT004
*********************
Local 	nRecno	:= 0
Private cContagem := ''
Private cEquipe   := ""
Private nWndBar := 1
Private nTela 	:= 1
Private cCodBar := CriaVar("B1_CODBAR" , .F.)
Private cCodEnd := CriaVar("BE_LOCALIZ" , .F.)
Private nQuant 	:= 0
Private lCtrEnd := .T.

while nTela == nWndBar
	TerCls()
	TerCBuffer()	//Libera o buffer de teclado do microterminal
	TerIsQuit() 	//Funcao necessaria para saber se o gerenciador determinou a saida do programa
	TerSay(00,00,"####################")
	TerSay(01,00,"#  Id. do Produto  #")
	TerSay(02,00,"####################")
	TerSay(03,00,"Produto: ")
	cCodBar := CriaVar("B1_CODBAR" , .F.)
	TerGetRead(04,00,@cCodBar,"")
	
	If TerEsc()
		nTela := 0
		exit
	End
	//procurando pelo codigo do produto ou pelo codigo de barras...
	nRecno := f004Seek(cCodBar)
	//Posicionando no cadastro de apontamento do microterminal
	SB7->(dbSetOrder(5))
	lQuant := .f.
	If nRecno > 0 
		
		if nRecno > 0
			SB1->(DBGoTo(nRecno))
			cProduto := SB1->B1_COD
			cLocPad  := SB1->B1_LOCPAD
		Else
			cProduto := CriaVar("B1_COD",.F.)
			cLocPad  := "01"
		Endif

		lQuant := .T.
		
		If lCtrEnd	/// .and. SB1->B1_LOCALIZ=='S'
			
			TerSay(05,00,"Endereco: ")
			cCodEnd := CriaVar("BE_LOCALIZ" , .F.)
			TerGetRead(06,00,@cCodEnd,"")
			SBE->(DBSetOrder(1))
			If SBE->(DBSeek(xFilial("SBE")+cLocPad+cCodEnd))
				lQuant:=.T.
			Else
				lQuant:=.F.
				VTAlert("Endereco nao encontrado, verifique o código informado!","Atencao!",.t. , 4000)
				nTela:=1
			Endif
		Endif
		
		lInvZero := .F.
		
		If lCtrEnd .and. lQuant
		
			if Empty(cProduto)
				If VTYesNo("Voce nao informou produto. Deseja inventariar este endereço com zero?" , "Atencao!" , .T.)
					lInvZero := .T.
				End
			Else
				SB7->(DBSetOrder(5))                
				If !SB7->(dbSeek(xFilial("SB7") + SB1->B1_COD  + DToS(dDataBase) +  cCodEnd ))
					lApont := .F.
				Else
					lApont := .T.
					If !VTYesNo("Esse produto já foi apontado, gostaria de incluir um novo apontamento para este produto ?" , "Atencao!" , .T.)
						lQuant := .F.
					End
				End	
			Endif		
		End
		
		If lQuant
			if !lInvZero
				cProduto	:= SB1->B1_COD
				cDescr		:= SB1->B1_DESC
				nQuant		:= 0
				TerSay(00,00,substr(cDescr , 1 , 19))
				TerSay(01,00,substr(cDescr , 20, 39))
				TerSay(07,00,"Quantidade:")
				TerGetRead(07,12,@nQuant,"@E 99,999.99", {|| fGrava(SB1->B1_COD,nQuant,lCtrEnd)} )
				
				nQuant:=SB1->B1_CONV 
				
				TerSay(07,00,"Qtd.p/Caixa:")
				TerGetRead(07,13,@nQuant,"@E 99,999.99", {|| If(nQuant<>SB1->B1_CONV,fGravaSB1(SB1->B1_COD,nQuant),.T.) })

			Else
				fGrava(cProduto,0,lCtrEnd)
			Endif
		End
		
		If TerEsc()
			nTela := 0
			exit
		End
	/*Else
		VTAlert("Produto nao encontrado, verifique o codigo de barras ou o codigo do produto!","Atencao!",.t. , 4000)*/
	EndIf
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ANJT004   ºAutor  ³Microsiga           º Data ³  04/30/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Procura pelo produto atraves do codigo, codigo de barras deº±±
±±º          ³ quantidade , ou codigo de barras de volume.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function f004Seek(cCod)
******************************
Local aArea 	:= getArea()
Local aAreaSB1 	:= SB1->(getArea())
Local nRecno	:= 0
Local aRetPE
SB1->(DBSetOrder(1))   //CODIGO DO PRODUTO
If SB1->(DBSeek(XFilial("SB1") + cCod))
	nRecno := SB1->(RecNo())
Else	
	
	aRetPE:=ExecBlock("CBRETEAN",.F.,.F.,{cCod})
	If !Empty(aRetPE[1])
		nRecno := SB1->(RecNo())
	Endif	
End

RestArea(aAreaSB1)
RestArea(aArea)

Return nRecno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ANJT004   ºAutor  ³Alexandro           º Data ³  30/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua a gravacao do inventario na tabela de controle.     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fGrava(cCod , nQuant , lCtrEnd)
***********************************************

Local cRua:=""
Local cPredio:=""
Local cNivel:=""
Local cApartamen:=""

cRua:=Subs(cCodEnd,1,2)
cPredio:=Subs(cCodEnd,3,2)
cNivel:=Subs(cCodEnd,5,2)
cApartamen:=Subs(cCodEnd,7,2)

CONOUT("cRua: "+cRua)
CONOUT("cPredio: "+cPredio)
CONOUT("cNivel: "+cNivel)
CONOUT("cApartamen: "+cApartamen)

cCod := Padr(cCod, TamSx3("B1_COD")[1])


If (cNivel $ "/00/01/") ;
.or. ((val(cPredio)>=21 .and. val(cPredio)<=42) .and. cNivel $"/02/" .and. cRua $ "/AL/AN/");
.or. ((val(cPredio)>=22 .and. val(cPredio)<=42) .and. MOD(val(cPredio),2)=0 .and. cNivel $"/02/" .and. cRua $ "/AP/");
.or. ((val(cPredio)>=2 .and. val(cPredio)<=20) .and. MOD(val(cPredio),2)=0 .and. cNivel $"/02/" .and. cRua $ "/AJ/") //.or. ( cNivel $ "/02/" .and. cRua $ "/AJ/")
	
	Reclock("SBE" , .F.)
	SBE->BE_CODPRO:=cCod
	SBE->(MsUnlock())

Endif 
/*
Reclock("SBE" , .F.)
SBE->BE_ZCODPRO:=cCod
SBE->(MsUnlock())
*/
SB7->(dbSetOrder(5))

If lCtrEnd
	if SB7->(dbSeek(xFilial("SB7") + SB1->B1_COD  + DToS(dDataBase) +  cCodEnd ))
		Reclock("SB7" , .F.)
		SB7->B7_QUANT 	:= nQuant
		SB7->B7_LOCALIZ	:= cCodEnd
		SB7->(MsUnlock())
	Else
		Reclock("SB7" , .T.)
		SB7->B7_FILIAL := xFilial("SB7")
		SB7->B7_COD 	:= cCod
		SB7->B7_LOCAL	:= SB1->B1_LOCPAD
		SB7->B7_TIPO	:= SB1->B1_TIPO
		SB7->B7_DATA   := dDataBase
		SB7->B7_QUANT 	:= nQuant
		SB7->B7_LOCALIZ	:= cCodEnd
		SB7->B7_ORIGEM:="VEDT004"
		SB7->(MsUnlock())
	Endif
End

Return .T.

Static Function fGravaSB1(cCod , nQuant )
*****************************************
cCod := Padr(cCod, TamSx3("B1_COD")[1])

If nQuant<>0
	SB1->(DBSetOrder(1))
	If SB1->(DBSeek(xFilial("SB1")+cCod))
		Reclock("SB1",.f.)
		SB1->B1_SEGUM:="CX"
		SB1->B1_CONV:=nQuant
		SB1->B1_TIPCONV:="D"
		SB1->(MSUnlock())
	endIf
Endif

Return .T.
