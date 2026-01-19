#Include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO3     ºAutor  ³Alexandro           º Data ³  30/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pré cadastro da sequência de abastecimento (DC3).          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VEDT005
*********************
Local nRecno	:= 0
Local lContinua:=.F.
Local nResp:=0
Local nUM:=1
Private nOpcao:=1
Private nAltura:=0
Private nLastro:=0
Private cContagem := ''
Private cEquipe   := ""
Private nWndBar := 1
Private nTela 	:= 1
Private cCodBar := CriaVar("B1_CODBAR" , .F.)
Private cCodEnd := CriaVar("BE_LOCALIZ" , .F.)
Private nQuant 	:= 0
Private lCtrEnd := .T.
Private nQtdCaixa:=0

while nTela == nWndBar

	nOpcao:=1
	nAltura:=0
	nLastro:=0

	TerCls()
	TerCBuffer()	//Libera o buffer de teclado do microterminal
	TerIsQuit() 	//Funcao necessaria para saber se o gerenciador determinou a saida do programa
	TerSay(00,00,"Produto: ")
	cCodBar := CriaVar("B1_CODBAR" , .F.)
	TerGetRead(01,00,@cCodBar,"")
	If TerEsc()
		nTela := 0
		exit
	End
	//procurando pelo codigo do produto ou pelo codigo de barras...
	nRecno := f004Seek(cCodBar)
	//Posicionando no cadastro de apontamento do microterminal
	///SB7->(dbSetOrder(5))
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
		cCodEnd:=""
		While Empty(cCodEnd) 
			TerSay(02,00,"Endereco: ")
			cCodEnd := CriaVar("BE_LOCALIZ" , .F.)
			TerGetRead(03,00,@cCodEnd,"")
			SBE->(DBSetOrder(1))
			If SBE->(DBSeek(xFilial("SBE")+cLocPad+cCodEnd))
				lContinua:=.T.
				Exit 
			Else
				VTAlert("Endereco nao encontrado, verifique o código informado!","Atencao!",.t. , 4000)
				nTela:=1
				cCodEnd:=""
			Endif
			If TerEsc()
				lContinua:=.F.
				nTela := 0
				Exit 
			End
		End
		
		If lContinua
			nOpcao:=1
			While lContinua
				TerSay(04,00,'1-Pick.Avulso')
				TerSay(05,00,'2-Pick.Caixa')
				TerSay(06,00,'3-Pulmao')
				TerGetRead(07,00,@nOpcao,"9" )
				If TerEsc()
					lContinua:=.F.
					nTela := 0
				End
				If nOpcao>=1 .and.nOpcao<=3
					Exit 
				Endif 
			End
		End
		
		If lContinua
			If nOpcao==1
				TerSay(04,00,'1-Pick.Avulso ')
			ElseIf nOpcao==2			
				TerSay(04,00,'2-Pick.Caixa  ')
			Else
				TerSay(04,00,'3-Pulmão      ')
			Endif 
			TerSay(05,00,'              ')
			TerSay(06,00,'              ')
			TerSay(07,00,'              ')
			TerSay(05,00,'Lastro')
			
			nLastro:=0
			While nLastro==0 .and.!TerEsc()
				TerGetRead(05,08,@nLastro,"@E 9,999,999" )
			End 
			
			If TerEsc()
				nTela := 0
				lContinua:=.F.
			End
	
			If lContinua
				TerSay(06,00,'Altura')
				nAltura:=0
				While nAltura==0.and.!TerEsc()
					TerGetRead(06,08,@nAltura,"@E 9,999,999")
				End 
			Endif 
		Endif

		If TerEsc()
			nTela := 0
			exit
		End
		
		If lContinua 

			TerSay(07,00,'Unidade:1=CX 2=UN')
			TerGetRead(07,21,@nUM,"9" )

			nQtdCaixa:=0

			If nUM==1
				TerSay(07,00,'Qtd.P/Cx:  ')
				TerGetRead(07,12,@nQtdCaixa,"@E 9,999,999" )
			Endif 

			TerSay(07,00,'Gravar?(1=Sim,2=Nao)')
			TerGetRead(07,21,@nResp,"9" )

			If lContinua.and.nResp==1
				Reclock("ZWM",.T.)
				ZWM->ZWM_COD:=SB1->B1_COD
				ZWM->ZWM_LOCALI:=cCodEnd
				ZWM->ZWM_LASTRO:=nLastro
				ZWM->ZWM_ALTURA:=nAltura
				ZWM->ZWM_QTDCX:=nQtdCaixa
				If nOpcao==1
					ZWM->ZWM_ESTRUT:="000004"
				ElseIf nOpcao==2
					ZWM->ZWM_ESTRUT:="000001"
				ElseIf nOpcao==3
					ZWM->ZWM_ESTRUT:="000002"
				Endif
				If nUM==1
					ZWM->ZWM_UM:="CX"
				ElseIf nUM==2
					ZWM->ZWM_UM:="UN"
				Else
					ZWM->ZWM_UM:="NI"  /// Não informada
				Endif
				ZWM->(MSUnlock())
			Endif 
		
		Endif 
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
