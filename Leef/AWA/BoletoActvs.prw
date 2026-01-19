#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "Protheus.CH"

#Define ENTER  Chr(10) + Chr (13) 
/*/


?
Programa   BOLETO    Autor  ACTVS                  Data  21/12/12  
?
Descrio  IMPRESSAO DE BOLETOS                                        
?
Uso        Especifico para Clientes                                    
?


/*/
User Function BOLETOACTVS(aBoletos)

	Local   nOpc 		:= 1
	Local	nX			:= 0
	Local	nJ			:= 0
	Local	aCabec		:= {}
//	Local   aMarked 	:= {}
	Local   cDesc 		:= "Este programa imprime os boletos de"+chr(13)+"cobranca bancaria de acordo com"+chr(13)+"os parametros informados"
	Local 	cQuery		:= ""
//	Local	_lInverte	:= .F.
//	Local	_cMarca		:= GetMark()  
	Local 	_oDlg
//	Local	oMark          
	Local	oBrowse
	Local	oImgMark
	Local	oImgDMark
	Local nI

	Private BB			:= .F.
	Private BRADESCO	:= .F.
	Private ITAU		:= .F.
	Private SAFRA		:= .F.  // Leef - Douglas - 11/11/22 CH63185
	Private	aTitulos	:= {}
	Private cLocPagto	:= ""
	Private Exec    	:= .F.
	Private lMarcar		:= .T.
	Private cIndexName 	:= ''
	Private cIndexKey  	:= ''
	Private cFilter    	:= ''
	Private cPerg		:= "ACTBOL1"
	Private cAliasSE1
	Private lAutoExec

	Private _MV_PAR01
	Private _MV_PAR02
	Private _MV_PAR03
	Private _MV_PAR04
	Private _MV_PAR05
	Private _MV_PAR06
	Private _MV_PAR07
	Private _MV_PAR08
	Private _MV_PAR09
	Private _MV_PAR10
	Private _MV_PAR11
	Private _MV_PAR12
	Private _MV_PAR13
	Private _MV_PAR14
	Private _MV_PAR15
	Private _MV_PAR16
	Private _MV_PAR17
	Private _MV_PAR18
	Private _MV_PAR19
	Private _MV_PAR20
	Private _MV_PAR21
	Private _MV_PAR22
	Private _MV_PAR23
	Private _MV_PAR24
	Private _MV_PAR25
	Private _MV_PAR26
	Private _MV_PAR27

//+--------------------------------------------------------------+
// Cria arquivo temporario                                      
//+--------------------------------------------------------------+
	aEstru := {}
	Aadd(aEstru, { "TITULO","C",09,0 })
	Aadd(aEstru, { "PARCEL","C",02,0 })
	If ( Select ( "T0" ) <> 0 )
		dbSelectArea ( "T0" )
		dbCloseArea ()
	End
	cNomeArq := CriaTrab ( aEstru )
	dbUseArea ( .T.,, cNomeArq, "T0", NIL, .F. )
	IndRegua("T0",cNomeArq,"TITULO+PARCEL",,,"Selecionando registros...")

	aBoletos := IIF(aBoletos==Nil,{},aBoletos)

	lAutoExec := Len(aBoletos) > 0

	dbSelectArea("SE1")

	If !lAutoExec

		ValidPerg()

		If !Pergunte (cPerg,.T.)
			Return
		EndIf

		//Configura os parametros
		_MV_PAR01 := MV_PAR01 //Do Prefixo:
		_MV_PAR02 := MV_PAR02 //Ate o Prefixo:
		_MV_PAR03 := MV_PAR03 //Do Titulo:
		_MV_PAR04 := MV_PAR04 //Ate o Titulo:
		_MV_PAR05 := MV_PAR05 //Da Parcela:
		_MV_PAR06 := MV_PAR06 //Ate a Parcela:
		_MV_PAR07 := MV_PAR07 //Do Banco:
		_MV_PAR08 := MV_PAR08 //Agencia:
		_MV_PAR09 := MV_PAR09 //Conta:
		_MV_PAR10 := MV_PAR10 //SubConta:
		_MV_PAR11 := MV_PAR11 //Do Cliente:
		_MV_PAR12 := MV_PAR12 //Ate o Cliente:
		_MV_PAR13 := MV_PAR13 //Da Loja:
		_MV_PAR14 := MV_PAR14 //Ate a Loja:
		_MV_PAR15 := MV_PAR15 //Da Data de Vencimento:
		_MV_PAR16 := MV_PAR16 //Ate a Data de Vencimento:
		_MV_PAR17 := MV_PAR17 //Da Data Emisso:
		_MV_PAR18 := MV_PAR18 //Ate a Data de Emisso:
		_MV_PAR19 := MV_PAR19 //Do bordero:
		_MV_PAR20 := MV_PAR20 //Ate o Bordero:
		_MV_PAR21 := MV_PAR21 //Selecionar Ttulos:
		_MV_PAR22 := MV_PAR22 //Gerar Bordero

		If Empty(MV_PAR04) .Or. Empty(MV_PAR06) .Or. Empty(MV_PAR12) .Or. Empty(MV_PAR18) .Or. Empty(MV_PAR16) .Or. Empty(MV_PAR14) .Or. Empty(MV_PAR20)
			VerParam("Você deve selecionar um intervalo de valores em todos os parâmetros!")
			Return
		EndIf

		nOpc := Aviso("Impressao do Boleto Laser",cDesc,{"Ok","Cancelar"})
	Else
		//COnfigura os parametros
		_MV_PAR21 := 1
		_MV_PAR22 := 1 //Gerar Bordero

		//Dados do Banco
		_MV_PAR07 := MV_PAR01
		_MV_PAR08 := MV_PAR02
		_MV_PAR09 := MV_PAR03
		_MV_PAR10 := MV_PAR04

	EndIf

	If nOpc == 1

		dbSelectArea("SE1")
		aStruTRB := dbStruct()

		If !lAutoExec

			cQuery := "SELECT  "

			For nI:=1 To Len(aStruTRB)
				cQuery += aStruTRB[nI][1]+","
			Next nI

			cQuery += " SE1.R_E_C_N_O_  AS NREG "
			cQuery += " FROM "+	RetSqlName("SE1") + " SE1 "
			cQuery += " INNER JOIN "+	RetSqlName("SA1") + " SA1 on SA1.D_E_L_E_T_ = '' AND A1_COD = E1_CLIENTE AND A1_LOJA = E1_LOJA "
			cQuery += " WHERE E1_PREFIXO  Between '" + _MV_PAR01 + "' And '" + _MV_PAR02 + "'  "
			cQuery += " AND E1_NUM >= '" 	+ _MV_PAR03 		+ "' And E1_NUM <= '"	+ _MV_PAR04 + "'  "
			cQuery += " AND E1_PARCELA >= '" 	+ _MV_PAR05 		+ "' And E1_PARCELA <= '"	+ _MV_PAR06 + "'  "
			cQuery += " AND E1_CLIENTE >= '" 	+ _MV_PAR11 		+ "' And E1_CLIENTE <= '"	+ _MV_PAR12 + "' "
			cQuery += " AND E1_EMISSAO >= '" 	+ DTOS(_MV_PAR17)	+ "' And E1_EMISSAO <= '"	+ DTOS(_MV_PAR18) + "' "
			cQuery += " AND E1_VENCTO  >= '" 	+ DTOS(_MV_PAR15)	+ "' And E1_VENCTO  <= '" 	+ DTOS(_MV_PAR16) + "' "
			cQuery += " AND E1_LOJA    >= '"	+ _MV_PAR13			+ "' And E1_LOJA    <= '"	+ _MV_PAR14 + "' "
			If _MV_PAR22 == 2 //Nao gera bordero
				cQuery += " AND E1_NUMBOR  >= '"	+ _MV_PAR19			+ "' And E1_NUMBOR  <= '"	+ _MV_PAR20 + "' "
				If !Empty(_MV_PAR07)
					cQuery += " AND E1_PORTADO = '" + _MV_PAR07 + "' "
				Endif
			Else
				cQuery += " AND E1_NUMBCO = '' AND E1_NUMBOR = '' " //Se gera bordero, somente selecionara os titulos sem boleto
			Endif
			cQuery += " AND E1_FILIAL = '"		+ xFilial("SE1")  + "' And E1_SALDO > 0  "
			cQuery += " AND SUBSTRING(E1_TIPO,3,1) != '-' "
			cQuery += " AND E1_TIPO NOT IN ('RA','NCC','PR')
			cQuery += " AND SE1.D_E_L_E_T_ = ' ' "
			//	cQuery += " AND A1_ZGERABO = 'S' "
			cQuery += " ORDER BY E1_PORTADO, E1_CLIENTE, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_EMISSAO "
		EndIf

		If Select("TRB1") <> 0
			dbSelectArea("TRB1")
			dbCloseArea()
		EndIf

		cAliasSE1 := "TRB1"
		cNomeArq:=CriaTrab( aStruTRB, .T. )
		dbUseArea(.T.,__LocalDriver,cNomeArq,cAliasSE1,.T.,.F.)

		If !lAutoExec
			MsAguarde({|| SqlToTrb(cQuery, aStruTRB, cAliasSE1 )},OemToAnsi("Executando Query..."))
		Else
			//Criado no ponto de entrada M460NOTA
			For nX:=1 To Len(aBoletos)
				RecLock(cAliasSE1, .T.)
				For nJ:=1 To Len(aBoletos[nX])
					aDados := aBoletos[nX][nJ]
					&(cAliasSE1+"->"+aDados[1]) := aDados[2]
				Next
				(cAliasSE1)->(MsUnlock())
			Next
		EndIf

		DbSelectArea(cAliasSE1)
		DbGoTOp()

		If _mv_par21 == 1

			dbSelectArea(cAliasSe1)
			dbGoTop()

			While !EoF()
				aTemp := {}
				AADD(aTemp, !lMarcar)
				AADD(aTemp, (cAliasSe1)->E1_PREFIXO)
				AADD(aTemp, (cAliasSe1)->E1_NUM)
				AADD(aTemp, (cAliasSe1)->E1_PARCELA)
				AADD(aTemp, (cAliasSe1)->E1_TIPO)
				AADD(aTemp, (cAliasSe1)->E1_EMISSAO)
				AADD(aTemp, (cAliasSe1)->E1_VENCTO)
				AADD(aTemp, Transform((cAliasSe1)->E1_SALDO,x3Picture("E1_SALDO")))
				AADD(aTemp, (cAliasSe1)->E1_CLIENTE)
				AADD(aTemp, (cAliasSe1)->E1_NOMCLI)
				AADD(aTemp, (cAliasSe1)->E1_NUMBOR)

				//Caso seja execucao automatica, deve verificar a condicao de pagamento
				If lAutoExec
					AADD(aTitulos, aTemp)
				Else
					//Nao deve verificar porque no financeiro tem o esquema de agrupamento de NF
					AADD(aTitulos, aTemp)
				EndIf

				(cAliasSe1)->(DbSkip())
			EndDo

			If Len(aTitulos) == 0
				Alert("Não foram encontrados títulos com os parametros informados!")
				DbSelectArea("SE1")
				RetIndex("SE1")
				FErase(cIndexName+OrdBagExt())
				Return
			EndIf

			AADD(aCabec, "")
			AADD(aCabec, "Prefixo")
			AADD(aCabec, "Documento")
			AADD(aCabec, "Parcela")
			AADD(aCabec, "Tipo")
			AADD(aCabec, "Emissao")
			AADD(aCabec, "Vencimento")
			AADD(aCabec, "Valor")
			AADD(aCabec, "Codigo")
			AADD(aCabec, "Nome")
			AADD(aCabec, "BORDERÔ")

			@ 001,001 TO 400,900 DIALOG _oDlg TITLE "Seleção de Titulos"

			oImgMark 	:= LoadBitmap(GetResources(),'LBTIK')
			oImgDMark	:= LoadBitmap(GetResources(),'LBNO')

			oBrowse:= TCBROWSE():New(001,001,600,170,,aCabec,{},_oDlg,,,,,{||},,_oDlg:oFont,,,,,.F.,,.T.,,.F.,,,)

			oBrowse:SetArray(aTitulos)
			oBrowse:lAdjustColSize 	:= .T.
			oBrowse:bLDblClick		:= {|nRow, nCol| aTitulos[oBrowse:nAt,01] := !aTitulos[oBrowse:nAt,01]}
			oBrowse:bChange			:= {||SetFocus(oBrowse:hWnd)}
			oBrowse:bHeaderClick	:= {|nRow, nCol| If(nCol == 1,(lMarcacao(),oBrowse:Refresh()),Nil) }
			oBrowse:nAt				:= 1
			oBrowse:bLine 			:= {||{ If(	aTitulos[oBrowse:nAt,01],oImgMark,oImgDMark),;
				aTitulos[oBrowse:nAt,02],;
				aTitulos[oBrowse:nAt,03],;
				aTitulos[oBrowse:nAT,04],;
				aTitulos[oBrowse:nAT,05],;
				aTitulos[oBrowse:nAT,06],;
				aTitulos[oBrowse:nAT,07],;
				aTitulos[oBrowse:nAT,08],;
				aTitulos[oBrowse:nAT,09],;
				aTitulos[oBrowse:nAT,10],;
				aTitulos[oBrowse:nAT,11]}}


			@ 180,280 BMPBUTTON TYPE 01 ACTION (Exec := .T.,Close(_oDlg))
			@ 180,310 BMPBUTTON TYPE 02 ACTION (Exec := .F.,Close(_oDlg))
			ACTIVATE DIALOG _oDlg CENTERED
		EndIf
	EndIf

	//Execucao automatica
	If _mv_par21 == 2
		Exec := .T.
	EndIf

	nReg := 0
	For nX:=1 To Len(aTitulos)
		// Alterado Geovani 12/01/17
		//	AADD(aMarked,IIF(_mv_par21 == 2,.T.,aTitulos[nX][1]))
		if mv_par21 == 2
			RecLock("T0",.t.)
			t0->titulo := aTitulos[nX][3]
			t0->parcel := aTitulos[nX][4]
			MsUnLock("T0")
			nReg += 1
		else
			if aTitulos[nX][1]
				RecLock("T0",.t.)
				t0->titulo := aTitulos[nX][3]
				t0->parcel := aTitulos[nX][4]
				MsUnLock("T0")
				nReg += 1
			endif
		endif
	Next

	If nReg > 0

		If Exec
			Processa({|lEnd| MontaRel()})
		Endif

	Else

		Alert("Você deve marcar ao menos um boleto para impressão!")

	Endif

	DbSelectArea("SE1")
	RetIndex("SE1")
	FErase(cIndexName+OrdBagExt())

Return Nil

//------------------------------------------------------------------------------------
// Inverte marcacao
//------------------------------------------------------------------------------------
Static Function lMarcacao()
	Local nX
	For nX:= 1 To Len(aTitulos)
		aTitulos[nX][1] := lMarcar
	Next
	lMarcar := !lMarcar
Return

//------------------------------------------------------------------------------------
// Impressao dos boletos
//------------------------------------------------------------------------------------

Static Function MontaRel()

	Local oPrint
	Local aDatSacado
	Local aBolText
	//Local lMark			:= .F.
	Local CB_RN_NN  	:= {}
//	Local nX 
	Local i        		:= 1
//	Local n 			:= 0
	Local nRec      	:= 0
//	Local _nVlrAbat 	:= 0
	Local aBitmap   	:= {"" ,"\Bitmaps\Logo_Siga.bmp"}  //Logo da empresa
	Local aBMP			:= aBitMap
	Local nn            := 1
	Local cCli          := ''
	Local aAnexo        := {}
	Local aDadosEmail   := {}
	Private cNosso_Dig	:= ""
	Private aDadosEmp	:= {SM0->M0_NOMECOM                                		,; //Nome da Empresa
	AllTrim(SM0->M0_ENDCOB)                                          			,; //Endereo
	AllTrim(SM0->M0_BAIRCOB)+", "+AllTrim(SM0->M0_CIDCOB)+", "+SM0->M0_ESTCOB 	,; //Complemento
	"CEP: "+Subs(SM0->M0_CEPCOB,1,5)+"-"+Subs(SM0->M0_CEPCOB,6,3)             	,; //CEP
	"PABX/FAX: "+SM0->M0_TEL                                              		,; //Telefones
	"CNPJ: "+Subs(SM0->M0_CGC,1,2)+"."+Subs(SM0->M0_CGC,3,3)+"."+           	;
		Subs(SM0->M0_CGC,6,3)+"/"+Subs(SM0->M0_CGC,9,4)+"-"+                    	;
		Subs(SM0->M0_CGC,13,2)                                             			,; //CGC
	"I.E.: "+Subs(SM0->M0_INSC,1,3)+"."+Subs(SM0->M0_INSC,4,3)+"."+      		;
		Subs(SM0->M0_INSC,7,3)+"."+Subs(SM0->M0_INSC,10,3)                      	}  //I.E


	Private aDadosTit
	Private aDadosBanco

	DbSelectArea(cAliasSE1)
	dbGoTop()

	cPasta	:=	GetMv("LF_LOCBOL",.F.)//"C:\TEMP\"

	If Empty(cPasta)
		Return
	EndIf 


	ProcRegua(nRec)
	cNumArq :=	""
	Do While !(cAliasSE1)->(EOF())

		lAchou := .f.
		if !t0->(dbseek((cAliasSE1)->E1_NUM+(cAliasSE1)->E1_PARCELA))
			(cAliasSE1)->(dbSkip())
			Loop
		Endif

		If cNumArq <> (cAliasSE1)->E1_NUM
			//cNomePDF		:=	AllTrim((cAliasSE1)->E1_NUM)+"_"+AllTrim((cAliasSE1)->E1_PARCELA)+"_"+Alltrim(Posicione("SA1",1,xFilial("SA1")+(cAliasSE1)->E1_CLIENTE+(cAliasSE1)->E1_LOJA,"A1_NOME"))+"_"+Alltrim(Posicione("SA1",1,xFilial("SA1")+(cAliasSE1)->E1_CLIENTE+(cAliasSE1)->E1_LOJA,"A1_CGC"))
			cTransNom	:=	StrTran( Alltrim(Posicione("SA1",1,xFilial("SA1")+(cAliasSE1)->E1_CLIENTE+(cAliasSE1)->E1_LOJA,"A1_NOME")), ".", "" )
			cTransNom	:=	StrTran( cTransNom,',','')
			cTransNom	:=	StrTran( cTransNom,'/','')
			cTransNom	:=	Left(OEMTOANSI( cTransNom ),15)
			cNomePDF	:=	AllTrim((cAliasSE1)->E1_NUM)+"_"+cTransNom+".PDF"
			AADD(aDadosEmail,{cNomePDF,(cAliasSE1)->E1_CLIENTE+(cAliasSE1)->E1_LOJA,})
			
			//TODO FWMSPrinter
			If oPrint <> NIL
				oPrint:EndPage()
				oPrint:Print()
			EndIF
			oPrint := FwMSPrinter():New( cNomePDF, IMP_PDF , .T. , cPasta, .T., , , ,.F. , .F., ,.F. )
			oPrint:SetPortrait()
			oPrint:SetPaperSize(9)
			oPrint:SetMargin(00,00,00,00)
			oPrint:cPathPDF := cPasta
			oPrint:SetViewPDF(.F.)
		EndIf

		cNumArq	:=	(cAliasSE1)->E1_NUM

		//Posiciona o SA6 (Bancos)
		DbSelectArea("SA6")
		DbSetOrder(1)
		If !Empty((caliasSE1)->E1_AGEDEP) .And. _MV_PAR22 == 2
			DbSeek(xFilial("SA6")+(caliasSE1)->E1_PORTADO+(caliasSE1)->E1_AGEDEP+(caliasSE1)->E1_CONTA)
		Else
			DbSeek(xFilial("SA6")+_MV_PAR07+_MV_PAR08+_MV_PAR09)
		Endif

		If Eof()
			MsgBox("Banco/Agência não Encontrado")
			Return()
		Endif
		SEA->(DbSetOrder(1))
		SEA->(DbSeek(xFilial("SEA")+(caliasSE1)->E1_NUMBOR+(caliasSE1)->E1_PREFIXO+(caliasSE1)->E1_NUM+(caliasSE1)->E1_PARCELA+(caliasSE1)->E1_TIPO))

		// ## LEEF - Assis 240921 - 1423
		// Apos teste se o Titulo j est em bordero.
		if _MV_PAR22 == 1 .and. len(alltrim((caliasSE1)->E1_NUMBOR)) >0
			MsgBox("Este titulo ("+(caliasSE1)->E1_PREFIXO+' '+(caliasSE1)->E1_NUM+' '+(caliasSE1)->E1_PARCELA+' '+(caliasSE1)->E1_TIPO+") já está em borderô -> "+(caliasSE1)->E1_NUMBOR )
			// (caliasSE1)->( dbSkip() )
		endif

		//Posiciona o SEE (Parametros banco)
		DbSelectArea("SEE")
		DbSetOrder(1)
		If !Empty((caliasSE1)->E1_AGEDEP) .And. _MV_PAR22 == 2
			DbSeek(xFilial("SEE")+(caliasSE1)->(E1_PORTADO+E1_AGEDEP+E1_CONTA)/*+SEA->EA_SUBCTA*/)
		Else
			DbSeek(xFilial("SEE")+_MV_PAR07+_MV_PAR08+_MV_PAR09+_MV_PAR10)
		Endif
		If see->(Eof())
			MsgBox("Parametros Bancos Não Encontrado")
			Return()
		EndIf
		//Posiciona o SA1 (Cliente)
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1")+(caliasSE1)->(E1_CLIENTE+E1_LOJA))

		If Len(Alltrim(SA1->A1_CGC))== 14
			cCpfCnpj:="CNPJ "+Transform(SA1->A1_CGC,"@R 99.999.999/9999-99")
		Else
			cCpfCnpj:="CPF "+Transform(SA1->A1_CGC,"@R 999.999.999-99")
		Endif
		
		DbSelectArea("SE1")

		//TODO DADOS BANCARIOS

		aDadosBanco  := {SA6->A6_COD                                       				,;   	//Numero do Banco
		SA6->A6_NREDUZ                                       							,;   	//Nome do Banco
		Iif(SA6->A6_COD$"479",StrZero(Val(AllTrim(SA6->A6_AGENCIA)),7),SubStr(StrZero(Val(AllTrim(SA6->A6_AGENCIA)),4),1,4)+If(Empty(SA6->A6_DVAGE),"",if(SA6->A6_COD$"341","","-"+SA6->A6_DVAGE))),;   //Agncia
		Iif(SA6->A6_COD$"479|104",IIF(SA6->A6_COD == '104',AllTrim(SEE->EE_CODEMP),AllTrim(SEE->EE_CODEMP)),AllTrim(SA6->A6_NUMCON))			,;  //Conta Corrente
		Iif(SA6->A6_COD$"479|104","",If(Empty(SA6->A6_DVCTA),"",SA6->A6_DVCTA))  			,;  //Dgito da conta corrente
		AllTrim(/*SEE->EE_CARTEIR*/SEE->EE_CODCART)+Iif(!Empty(AllTrim(SEE->EE_VARIACA)),"-"+SEE->EE_VARIACA,"") }	//Carteira

		aDatSacado   := {AllTrim(SA1->A1_NOME)+" - "+cCpfCnpj             	,;      	//Razo Social
		                AllTrim(SA1->A1_COD )                            					,;      	//Cdigo
						If(!Empty(SA1->A1_ENDCOB),AllTrim(SA1->A1_ENDCOB)+" - "+SA1->A1_BAIRROC,AllTrim(SA1->A1_END)+"-"+SA1->A1_BAIRRO) ,;      //Endereo
						If(!Empty(SA1->A1_MUNC), AllTrim(SA1->A1_MUNC ), AllTrim(SA1->A1_MUN )) ,;      //Cidade
						If(!Empty(SA1->A1_ESTC), SA1->A1_ESTC, SA1->A1_EST) ,;      					//Estado
						If(!Empty(SA1->A1_CEPC), SA1->A1_CEPC, SA1->A1_CEP)  }       					//CEP

						_nSaldo := 0
						_nSaldo := (caliasSE1)->E1_SALDO+(caliasSE1)->E1_SDACRES-(caliasSE1)->E1_SDDECRE
						// _nSaldo -= SomaAbat((caliasSE1)->E1_PREFIXO,(caliasSE1)->E1_NUM,(caliasSE1)->E1_PARCELA,"R",1,,(caliasSE1)->E1_CLIENTE,(caliasSE1)->E1_LOJA)
						// TSCA25 - David - 07/12
						_nSaldo := sfSldImp(_nSaldo, (caliasSE1)->E1_IRRF, (caliasSE1)->E1_CSLL, (caliasSE1)->E1_COFINS, (caliasSE1)->E1_PIS, (caliasSE1)->E1_ISS)

						//Monta o Border
						If lAutoExec .Or. _MV_PAR22 == 1

							cAliasTmp 	:= Alias()
							cRecTmp		:= Recno()
							cBordero 	:= BuscaBorde()

							If Empty(cBordero)
								cBordero := GetMv("MV_NUMBORR",.F.)
								If Empty(cBordero)
									cBordero := "000001"
								Endif
								PutMv("MV_NUMBORR",Soma1(cBordero))
							Endif

							RecLock("SEA",.T.)
							SEA->EA_FILIAL		:= (caliasSE1)->E1_FILIAL
							SEA->EA_PREFIXO 	:= (caliasSE1)->E1_PREFIXO
							SEA->EA_NUM 		:= (caliasSE1)->E1_NUM
							SEA->EA_PARCELA 	:= (caliasSE1)->E1_PARCELA
							SEA->EA_PORTADO 	:= SA6->A6_COD
							SEA->EA_AGEDEP 		:= SA6->A6_AGENCIA
							SEA->EA_SUBCTA 		:= _MV_PAR10
							SEA->EA_DATABOR 	:= (dDataBase)
							SEA->EA_TIPO 		:= (caliasSE1)->E1_TIPO
							SEA->EA_LOJA 		:= (caliasSE1)->E1_LOJA
							SEA->EA_NUMCON 		:= SA6->A6_NUMCON
							SEA->EA_SALDO 		:= (caliasSE1)->E1_SALDO
							SEA->EA_FILORIG 	:= (caliasSE1)->E1_FILORIG
							SEA->EA_CART 		:= "R"
							SEA->EA_NUMBOR 		:= cBordero
							SEA->EA_SITUACA		:= "1"
							SEA->EA_SITUANT     := "0"
							SEA->(MsUnlock())

							DbSelectArea("SE1")
							DbSeek(xFilial("SE1")+(cAliasSE1)->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO))

							RecLock("SE1",.F.)
							SE1->E1_NUMBOR	:= cBordero
							SE1->E1_MOVIMEN	:= dDataBase
							SE1->E1_DATABOR	:= dDataBase
							SE1->E1_SITUACA	:= "1"
							SE1->E1_PORTADO := SA6->A6_COD
							SE1->E1_AGEDEP  := SA6->A6_AGENCIA
							SE1->E1_CONTA   := SA6->A6_NUMCON
							SE1->(MsUnlock())

							SE1->(DbCloseArea())

							DbSelectArea(cAliasTmp)
							DbGoTo(cRecTmp)

						EndIf

						//Tamanho do NOSSO NUMERO
						nTam_NN		:= IIF(SA6->A6_COD == '104',15,IIf( SEE->EE_TAM_NN == 0 , 11 , SEE->EE_TAM_NN ))
						//Define NOSSO NUMERO: Se o titulo j foi impresso, reaproveita, senao, busca do proximo numero gravada na tabela de parametros banco
						If SA6->A6_COD == '341'
							nTam_NN		:=8
							_nNumBco := val(SEE->EE_FAXATU)
							_nBolIni := val(SEE->EE_FAXINI)
							_nBolFim := val(SEE->EE_FAXFIM)
							_nRecno  :=	SEE->(RECNO())
							_cBcoBol := SEE->EE_CODIGO
							_cAgeBol := left(SEE->EE_AGENCIA,4)
							_cDigAge := SEE->EE_DVAGE
							_cDigCon := SEE->EE_DVCTA
							_cCtaBol := Left(alltrim(SEE->EE_CONTA),5)
							_cCodCrt := left(alltrim(SEE->EE_CODCART),3)
							If  Empty((caliasSE1)->E1_NUMBCO)
								cNosso_Num:=StrZero(_nNumBco,8,0)
								cNosso_Dig:=cvaltochar(modulo10(_cAgeBol+_cCtaBol+_cCodCrt+cNosso_Num))
								// cNosso_Dig := cvaltochar(Modulo10(aDadosBanco[3]+aDadosBanco[4]+ALLTRIM(SEE->EE_CODCART)+cNosso_Num))
							else
								cNosso_Num:=left(alltrim((caliasSE1)->E1_NUMBCO),8)
								cNosso_Dig:=cvaltochar(modulo10(_cAgeBol+_cCtaBol+_cCodCrt+cNosso_Num))
							endif
						elseif SA6->A6_COD == '422' //leef
							nTam_NN		:= 8
							_nNumBco := val(SEE->EE_FAXATU)
							_nBolIni := val(SEE->EE_FAXINI)
							_nBolFim := val(SEE->EE_FAXFIM)
							_nRecno  :=	SEE->(RECNO())
							_cBcoBol := SEE->EE_CODIGO
							_cAgeBol := left(SEE->EE_AGENCIA,4)
							_cDigAge := SEE->EE_DVAGE
							_cDigCon := SEE->EE_DVCTA
							_cCtaBol := Left(alltrim(SEE->EE_CONTA),5)
							_cCodCrt := left(alltrim(SEE->EE_CODCART),3)
							If  Empty((caliasSE1)->E1_NUMBCO)
								cNosso_Num:=StrZero(_nNumBco,8,0)
								cNosso_Dig:=cvaltochar(modulo10(_cAgeBol+_cCtaBol+_cCodCrt+ALLTRIM(cNosso_Num)))
								// cNosso_Dig := cvaltochar(Modulo10(aDadosBanco[3]+aDadosBanco[4]+ALLTRIM(SEE->EE_CODCART)+cNosso_Num))
							else
								cNosso_Num:=left(alltrim((caliasSE1)->E1_NUMBCO),8)
								cNosso_Dig:=cvaltochar(modulo10(_cAgeBol+_cCtaBol+_cCodCrt+cNosso_Num))
							endif

						else
							cNosso_Num	:= StrZero( Val( IIf( Empty((caliasSE1)->E1_NUMBCO) , SEE->EE_FAXATU , Substr((caliasSE1)->E1_NUMBCO,1,nTam_NN) ) ) , nTam_NN )
							cNosso_Dig	:= U_SmrtMod10(AllTrim(SA6->A6_AGENCIA)+AllTrim(SA6->A6_NUMCON)+ALLTRIM(SEE->EE_CODCART)+cNosso_Num)
							//cNosso_Num := cNosso_Num + "-" + cNosso_Dig
							cNosso_Dig := Str(cNosso_Dig)
						endif
						If Val(cNosso_Num) == 0
							cNosso_Num := StrZero( 1, nTam_NN )
						Endif
						If Empty( (caliasSE1)->E1_NUMBCO) //Titulo ainda nao impresso, calcula o proximo numero para o proximo boleto que ser impresso futuramente
							DbSelectArea("SEE")
							RecLock("SEE",.f.)
							SEE->EE_FAXATU := StrZero( Val(cNosso_Num) + 1, nTam_NN )
							SEE->(MsUnlock())
						Endif

						//montando codigo de barras
						//Caso o titulo ja tenha sido impresso sera pego o nosso numero do campo E1_NUMBCO
						CB_RN_NN    := Ret_cBarra(	Substr(aDadosBanco[1],1,3)+"9",;
						Subs(aDadosBanco[3],1,4),;
						aDadosBanco[4],;
						aDadosBanco[5],;
						SubStr(aDadosBanco[6],1,2),;
						AllTrim((caliasSE1)->E1_NUM)+AllTrim((caliasSE1)->E1_PARCELA),;
						_nSaldo,;
						(caliasSE1)->E1_VENCREA,;
						SEE->EE_CODEMP,;
						IF(SA6->A6_COD == '422',cNosso_Num+cNosso_Dig,cNosso_Num),;
						SEE->EE_CODCART)

						//aDadosTit    :=  {AllTrim((caliasSE1)->E1_NUM)+AllTrim((caliasSE1)->E1_PARCELA)  ,;             //Nmero do ttulo
						aDadosTit    :=  {AllTrim((caliasSE1)->E1_NUM)  ,; //Nmero do ttulo
						(caliasSE1)->E1_EMISSAO     					,; //Data da emisso do ttulo
						MsDate()   										,; //Data da emisso do boleto
						(caliasSE1)->E1_VENCREA  						,; //Data do vencimento
						_nSaldo											,; //Valor do ttulo
						cNosso_Num+cNosso_Dig,;
							AllTrim((caliasSE1)->E1_TIPO)  					,; //TIPO DO TITULO
						IIF(ALLTRIM(SA6->A6_COD)== '104',SUBSTR(AllTrim((caliasSE1)->E1_PARCELA),2,2),AllTrim((caliasSE1)->E1_PARCELA))} //PARCELA DO TITULO


						//Se o banco for caixa deve conter digito verificado no nosso numero
						If SA6->A6_COD == '104' // Caixa

							cNosso_Dig	:=	Modulo11(ALLTRIM(/*SEE->EE_CARTEIR*/SEE->EE_CODCART)+StrZero(Val(substr(aDadosTit[6],1,len(aDadosTit[6])-2)),15),'',.T.)
							//cNosso_Dig	:=	Modulo11(CB_RN_NN[3],'')
						EndIf

						If ITAU // Itau

							// cNosso_Dig	:=	Modulo10(ALLTRIM(/*SEE->EE_CARTEIR*/SEE->EE_CODCART)+StrZero(Val(substr(aDadosTit[6],1,len(aDadosTit[6])-2)),15),'',.T.)
							//cNosso_Dig	:=	Modulo11(CB_RN_NN[3],'')
							//ALERT(cNosso_Dig)
						EndIf

						//Mensagens boleto
						aBolText  := 	{}
						//Mensagem de desconto
						If (caliasSE1)->E1_DESCFIN > 0
							nValDesc := ((caliasSE1)->E1_DESCFIN * (caliasSE1)->E1_SALDO) / 100
							cDesconto := "DESCONTO DE R$ "+Alltrim(TransForm(nValDesc,"@E 9999,999,999.99"))+" P/ PAGTO ATÉ O VENCIMENTO"
							aAdd( aBolText , cDesconto )
						Endif
						//Mensagem de juros
						If SA6->A6_COD == "422"
						    nValJuros  := ((caliasSE1)->E1_SALDO * SEE->EE_TXJUROS) / 100
							cJuros     := "Após o vencimento, cobrar juros de R$ "+Alltrim(TransForm(nValJuros,"@E 9999,999,999.99")) +" ao dia."
							aAdd( aBolText , cJuros )
						Else
							If (caliasSE1)->E1_VALJUR > 0
								cJuros := "JUROS DE MORA POR DIA - R$ "+Alltrim(TransForm((caliasSE1)->E1_VALJUR,"@E 9999,999,999.99"))
								aAdd( aBolText , cJuros )
							ElseIf (caliasSE1)->E1_PORCJUR > 0
								nValJuros := ((caliasSE1)->E1_PORCJUR * (caliasSE1)->E1_SALDO) / 100
								cJuros    := "JUROS DE MORA POR DIA - R$ "+Alltrim(TransForm(nValJuros,"@E 9999,999,999.99"))
								aAdd( aBolText , cJuros )
						    Endif
						Endif
						//Mensagem para protesto
						If Alltrim(SEE->EE_DIASPRO) <> "00" .And. !Empty(SEE->EE_DIASPRO)
						  // If SA6->A6_COD == "422"
   								//cProstesto := "Protestar após "+alltrim(SEE->EE_DIASPRO)+" dias vencidos."
						  // Else
								cProstesto := "Título sujeito a negativação após "+alltrim(SEE->EE_DIASPRO)+" dias corridos do vencimento."
						   //Endif
							aAdd( aBolText , cProstesto )
						EndIf
						// TRATAMENTO PARA NFSE
						If ( ! Empty( (caliasSE1)->E1_NFELETR) )
							_cNfse := "Nota Fiscal de Serviço: " + AllTrim((caliasSE1)->E1_NFELETR)
							aAdd( aBolText , _cNfse )
						EndIf
						//Outras Mensagens de instrucao
						aAdd( aBolText , SEE->EE_MSG1 ) //Instrucao 1
						aAdd( aBolText , SEE->EE_MSG2 ) //Instrucao 2
						aAdd( aBolText , SEE->EE_MSG3 ) //Instrucao 3

						cLocPagto	:= SEE->EE_LOCPAG //Local para pagamento
						cEspecieD	:= SEE->EE_ESPDOC //Especie Doc
						cAceite		:= SEE->EE_ACEITE //Aceite
						BB			:= Substr(aDadosBanco[1],1,3) == "001"
						BRADESCO	:= Substr(aDadosBanco[1],1,3) == "237"
						ITAU		:= Substr(aDadosBanco[1],1,3) $ "341/655"
						SAFRA		:= Substr(aDadosBanco[1],1,3) $ "422"  // Leef - Douglas - 11/11/22 CH63185
						cValCIP		:= SEE->EE_VALCIP

						If Empty(AllTrim((caliasSE1)->E1_NUMBCO)) //AINDA NO FOI IMPRESSO O TITULO
							SE1->(dbSetOrder(1))
							If SE1->(dbSeek(xFilial("SE1")+(cAliasSE1)->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
								RecLock("SE1",.F.)
								SE1->E1_OCORREN	:= "01" 		//Registro de Titulos
								SE1->E1_INSTR1	:= "00" 		//05-Protestar no 5o. Dia til (1o. Intrs cod.)
								SE1->E1_INSTR2 	:= "00" 		//00-Ausencia de Instruções (2a. Intr. cod.)
								If SAFRA
									SE1->E1_NUMBCO 	:= cNosso_Num+cNosso_Dig
								Else
									SE1->E1_NUMBCO 	:= CB_RN_NN[3] 	//Nosso numero com ou sem digito verificador (depende da configuracao do banco)
								Endif
								SE1->E1_PORTADO	:= SA6->A6_COD
								SE1->(MsUnlock())
							EndIf
						Endif

						oPrint:StartPage()
						//TODO Realiza a impresso
						Impress(oPrint,aBMP,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,CB_RN_NN,cLocPagto,cValCIP,cEspecieD,cAceite)

						(caliasSE1)->( dbSkip() )

						IncProc()
						i++
						
	EndDo
	
	oPrint:EndPage() // Finaliza a pagina
	oPrint:Print()
	//oPrint:Preview()     // Visualiza antes de imprimir

	// envia por email
	For nn:=1 to len(aDadosEmail)
       if nn == 1
	      cCli := aDadosEmail[nn,2]
	   Endif
	   if aDadosEmail[nn,2] <> cCli
          Gomail(cCli,aAnexo)
          cCli:=aDadosEmail[nn,2]
          aAnexo:={}
	   Endif
	   AADD(aAnexo,cPasta+aDadosEmail[nn,1])
	Next
	If len(aAnexo)>0
	   Gomail(cCli,aAnexo)
	Endif

    Return nil

Static Function Gomail(cCli,aAnexo)
		cp5ds:=Alltrim(Posicione("SA1",1,xFilial("SA1")+cCli,"A1_EMAIL"))
	    If EMPTY(cp5ds)
			Alert("Sem e-mail destinatário.")
		Else
         	cp4rm:= "contasareceber@awacomercial.com.br" //ALLTRIM(GetMv("MV_RELACNT"))
		 	cp6ti:= "Boleto AWA Comercial"
 			cp7cp:='<html><head></head>'
			cp7cp+='<body>'
			cp7cp+='    <br>'
			cp7cp+='    <table style="width:80%" id="Fontcalibri">'
			cp7cp+='        <tr>'
			cp7cp+='            <td id="bloco">Prezado Cliente,</td>'
			cp7cp+='        </tr>'
			cp7cp+='        <tr>'
			cp7cp+='            <td id="bloco"><br></td>'
			cp7cp+='        </tr>'
			cp7cp+='        <tr>'
			cp7cp+='            <td id="bloco">Em anexo boleto referente a sua compra com a AWA COMERCIAL.</td>'
			cp7cp+='		</tr>'
			cp7cp+='		<tr>'
			cp7cp+='			<td id="bloco"><strong>O Boleto poderá levar até 24 horas para ser registrado no banco.</strong></td>'
			cp7cp+='		</tr>'
			cp7cp+='		<tr>'
			cp7cp+='						   <td>A Nota Fiscal e XML foram encaminhados automaticamente para o e-mail cadastrado.'
			cp7cp+='						   Caso a modalidade de frete de seu pedido seja FOB, o boleto e CTRC referente ao custo do transporte serão encaminhados diretamente pela transportadora.</td>'
			cp7cp+='        </tr>'
			cp7cp+='        <tr>'
			cp7cp+='            <td id="bloco"><br></td>'
			cp7cp+='        </tr>'
			cp7cp+='        <td id="bloco"> <strong>ATENÇÃO: </strong> Em virtude de FRAUDES que vem ocorrendo no mercado, ressaltamos que todos os nossos boletos são emitidos apenas nos bancos Bradesco, Safra e Itaú, sempre identificados com o número da Nota Fiscal.'
			cp7cp+='					   Solicitamos que confirmem os dados do Beneficiário - AWA Comercial - CNPJ/CPF: 15.411.811/0001-52 antes de realizar os pagamentos.'
			cp7cp+='					   Assim sendo, caso você receba alguma cobrança ou contato mencionando a necessidade de trocar o boleto, não pague! Pois não só é falso, como também não quitará a duplicata que estiver em aberto com a nossa empresa.'
			cp7cp+='					   Caso perceba alguma divergência das informações, favor contatar imediatamente nosso setor financeiro.</td>'
			cp7cp+='        <tr>'
			cp7cp+='            <td id="bloco"><br></td>'
			cp7cp+='        </tr>'
			cp7cp+='        <tr>'
			cp7cp+='            <td id="bloco"><strong>ESSE E-MAIL É ENVIADO AUTOMATICAMENTE</strong></td>'
			cp7cp+='        </tr>'
			cp7cp+='    </table>'
			cp7cp+='    <br><br>'
			cp7cp+='</body>'
			cp7cp+='</html>'

         	cp8at:= aAnexo  

         	u_LFMail(cp4rm,cp5ds,"","", cp6ti, cp7cp, cp8at)
		Endif
Return

//------------------------------------------------------------------------------------
// Imprime pagina
//------------------------------------------------------------------------------------
Static Function Impress(oPrint,aBitmap,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,CB_RN_NN,cLocPagto,cValCIP,cEspecieD,cAceite)

	Local oFont10,nBol
	Local oFont12
	Local oFont16
	Local oFont16n
	Local oFont20
	Local oFont24
	Local i := 0
	Local aCoords1 := {150,1900,250,2300}   // FICHA DO SACADO
	Local aCoords2 := {420,1900,490,2300}   // FICHA DO SACADO
	Local aCoords3 := {1270,1900,1370,2300} // FICHA DO CAIXA
	Local aCoords4 := {1540,1900,1610,2300} // FICHA DO CAIXA
	Local aCoords5 := {2390,1900,2490,2300} // FICHA DE COMPENSACAO
	Local aCoords6 := {2660,1900,2730,2300} // FICHA DE COMPENSACAO
	Local oBrush

	//Parmetros de TFont.New()
	//1.Nome da Fonte (Windows)
	//3.Tamanho em Pixels
	//5.Bold (T/F)
	oFont08  	:= TFont():New("Arial",9,8 ,.T.,.F.,5,.T.,5,.T.,.F.)
	oFont09 	:= TFont():New("Arial",9,9,.T.,.T.,5,.T.,5,.T.,.F.)
	oFont10 	:= TFont():New("Arial",9,10,.T.,.F.,5,.T.,5,.T.,.F.)
	oFont10n 	:= TFont():New("Arial",9,10,.T.,.F.,5,.T.,5,.T.,.F.)
	oFont12n 	:= TFont():New("Arial",9,12,.T.,.F.,5,.T.,5,.T.,.F.)
	oFont14		:= TFont():New("Arial",9,14,.T.,.T.,5,.T.,5,.T.,.F.)
	oFont14n	:= TFont():New("Arial",9,13,.T.,.F.,5,.T.,5,.T.,.F.)
	oFont16 	:= TFont():New("Arial",9,16,.T.,.T.,5,.T.,5,.T.,.F.)
	oFont16n	:= TFont():New("Arial",9,16,.T.,.F.,5,.T.,5,.T.,.F.)
	oFont20		:= TFont():New("Arial",9,20,.T.,.T.,5,.T.,5,.T.,.F.)
	oFont24 	:= TFont():New("Arial",9,24,.T.,.T.,5,.T.,5,.T.,.F.)


	//?
	// Ficha do Caixa                                                     
	//
	//TODO PRIMEIRA SEAO DE IMPRESSAO - COMPROVANTE DE ENTREGA
	oPrint:Line (150,100,150,2300)
	If File(Alltrim(aDadosBanco[1])+".bmp") //Verifica se existe imagem com o logo do banco -> A6_COD + ".bmp"
		oPrint:SayBitMap(84-30,100,Alltrim(aDadosBanco[1])+".bmp",332,82 )  //imagem
	Else
		oPrint:Say  (84,100,aDadosBanco[2],oFont16 )  						//Nome Banco
	Endif
	oPrint:Say  (124,1850,"Comprovante de Entrega"                     ,oFont14)

	oPrint:Line (250,100,250,1300 )
	oPrint:Line (350,100,350,1300 )
	oPrint:Line (420,100,420,2300 )
	oPrint:Line (490,100,490,2300 )

	oPrint:Line (350,400,420,400)
	oPrint:Line (420,500,490,500)
	oPrint:Line (350,725,420,725)
	oPrint:Line (350,850,420,850)

	oPrint:Line (150,1300,490,1300 )
	oPrint:Line (150,2300,490,2300 )
	oPrint:Say  (170,1310 ,"MOTIVOS DE NÂO ENTREGA (para uso do entregador)",oFont10)
	oPrint:Say  (200,1310 ,"|   | Mudou-se"                             	,oFont10)
	oPrint:Say  (230,1310 ,"|   | Recusado"                             	,oFont10)
	oPrint:Say  (270,1310 ,"|   | Desconhecido"                         	,oFont10)

	oPrint:Say  (200,1580 ,"|   | Ausente"                             		,oFont10)
	oPrint:Say  (230,1580 ,"|   | Não Procurado"                            ,oFont10)
	oPrint:Say  (270,1580 ,"|   | Endereço insuficiente"                    ,oFont10)

	oPrint:Say  (200,1930 ,"|   | Não existe o Número"                      ,oFont10)
	oPrint:Say  (230,1930 ,"|   | Falecido"                             	,oFont10)
	oPrint:Say  (270,1930 ,"|   | Outros(anotar no verso)"                  ,oFont10)

	oPrint:Say  (440,1310 ,"Recebi(emos) o bloqueto"                        ,oFont10)
	oPrint:Say  (460,1310 ,"com os dados ao lado."                          ,oFont10)
	oPrint:Line (420,1700,490,1700)
	oPrint:Say  (440,1705 ,"Data"                             				,oFont10)
	oPrint:Line (420,1900,490,1900)
	oPrint:Say  (440,1905 ,"Assinatura"			                            ,oFont10)

	If ITAU
		oPrint:Say  (170,100 ,"Beneficiário"            		,oFont10)
	ElseIf BRADESCO
		oPrint:Say  (170,100 ,"Beneficiário"            		,oFont10)
	Else
		oPrint:Say  (170,100 ,"Cedente"            				,oFont10)
	EndIf
	oPrint:Say  (175,300 ,aDadosEmp[6]         				,oFont14n)
	oPrint:Say  (198,100 ,AllTrim(aDadosEmp[1])				,oFont12)
	oPrint:Say  (225,100 ,aDadosEmp[2]+", "+aDadosEmp[3] 	,oFont10)

	cIndTmp := At("CNPJ",aDatSacado[1])//At("-",aDatSacado[1])
	cCGCTmp := SubStr(aDatSacado[1], cIndTmp+5, Len(aDatSacado[1]))
	cSacado := SubStr(aDatSacado[1],1, cIndTmp-3)

	If ITAU
		oPrint:Say  (270,100 ,"Pagador"   	,oFont10)
	ElseIf BRADESCO .or. SAFRA
		oPrint:Say  (270,100 ,"Pagador"   	,oFont10)
	Else
		oPrint:Say  (270,100 ,"Sacado"   	,oFont10)
	EndIf
	oPrint:Say  (275,300 ,cCGCTmp		,oFont12)
	oPrint:Say  (305,100 ,cSacado    	,oFont12N)

	oPrint:Say  (370,100 ,"Data do Vencimento"                     	,oFont10)
	oPrint:Say  (400,100 ,Substr(DTOS(aDadosTit[4]),7,2)+"/"+Substr(DTOS(aDadosTit[4]),5,2)+"/"+Substr(DTOS(aDadosTit[4]),1,4),oFont12)

	oPrint:Say  (370,405 ,"Nro.Documento"                          	,oFont10)
	oPrint:Say  (400,435 ,aDadosTit[1]+aDadosTit[8]                	,oFont12)

	oPrint:Say  (370,730,"Moeda"                                   	,oFont10)
	oPrint:Say  (400,755,GetMv("MV_SIMB1")                         	,oFont12)

	oPrint:Say  (370,855,"Valor/Quantidade"                      	,oFont10)
	oPrint:Say  (400,865,AllTrim(Transform(aDadosTit[5],"@E 999,999,999.99")),oFont12)

	If ITAU
		oPrint:Say  (440,100 ,"Agencia/Código do Beneficiário"         	,oFont10)
	Elseif BRADESCO .or. SAFRA
		oPrint:Say  (440,100 ,"Agencia/Código do Beneficiário"         	,oFont10)
	Else
		oPrint:Say  (440,100 ,"Agencia/Cod. Cedente"                  	,oFont10)
	EndIf
	if SAFRA
		oPrint:Say  (480,100,"13700"+ "/"+"00"+aDadosBanco[4]+Iif(!Empty(aDadosBanco[5]),aDadosBanco[5],""),oFont12)
	else
		oPrint:Say  (480,100,aDadosBanco[3]+" / "+aDadosBanco[4]+Iif(!Empty(aDadosBanco[5]),"-"+aDadosBanco[5],""),oFont12)
	Endif
	oPrint:Say  (440,505,"Nosso Número"                            	,oFont10)
	If BRADESCO
		oPrint:Say  (480,520,aDadosBanco[6]+"/"+SubStr(aDadosTit[6], Len(aDadosTit[6])-12, 13)       ,oFont12)
	ElseIf BB
		nPosRat := RAT("-",aDadosTit[6])
		If nPosRat > 0
			oPrint:Say  (480,520,Substr(aDadosTit[6],1,nPosRat-1)	,oFont12)
		Else
			oPrint:Say  (480,520,aDadosTit[6]						,oFont12)
		Endif
	ElseIf ITAU
//		oPrint:Say  (480,520,aDadosBanco[6]+"/"+substr(aDadosTit[6],1,len(aDadosTit[6])-1)+'-'+alltrim(cNosso_Dig)        	,oFont12)
		oPrint:Say  (480,520,aDadosBanco[6]+"/"+substr(aDadosTit[6],1,len(aDadosTit[6])-1)+'-'+alltrim(cNosso_Dig)        	,oFont12)
	ElseIf	Substr(aDadosBanco[1],1,3) == "104"
		oPrint:Say  (480,520,ALLTRIM(/*SEE->EE_CARTEIR*/SEE->EE_CODCART)+'/'+StrZero(Val(substr(aDadosTit[6],1,len(aDadosTit[6])-2)),15)+'-'+cNosso_Dig          ,oFont12)
	ElseIf SAFRA
		oPrint:Say  (480,520,substr(aDadosTit[6],1,len(aDadosTit[6])-1)+alltrim(cNosso_Dig),oFont12)
	Else
		oPrint:Say  (480,520,substr(aDadosTit[6],1,len(aDadosTit[6])-2)       						,oFont12)
	EndIf

	For i := 100 to 2300 step 50
		oPrint:Line( 520, i, 520, i+30)
	Next i

	For i := 100 to 2300 step 50
		//oPrint:Line( 880, i, 880, i+30)
		oPrint:Line( 680, i, 680, i+30)
	Next i

	//?
	// Ficha do Sacado                                                     
	//
	//TODO SEGUNDA SEO - Ficha do Sacado
	nAjusLin := 440
	nAjusSAY := 420
	oPrint:Line (1270-nAjusLin,100,1270-nAjusLin,2300)
	oPrint:Line (1270-nAjusLin,650,1170-nAjusLin,650 )
	oPrint:Line (1270-nAjusLin,900,1170-nAjusLin,900 )
	If File(Alltrim(aDadosBanco[1])+".bmp") //Verifica se existe imagem com o logo do banco -> A6_COD + ".bmp"
		oPrint:SayBitMap(1204-50-nAjusSAY,100,Alltrim(aDadosBanco[1])+".bmp",332,82 )  //imagem
	Else
		oPrint:Say  (1204-nAjusSAY,100,aDadosBanco[2],oFont16 ) //Nome Banco (ou imagem)
	Endif
	If BRADESCO
		oPrint:Say  (1182-nAjusSAY+30,680,aDadosBanco[1]+"-2",oFont20 )
	Elseif SAFRA
		oPrint:Say  (1182-nAjusSAY+30,680,"422-7",oFont20 )
	Else
		oPrint:Say  (1182-nAjusSAY+30,680,aDadosBanco[1]+"-"+Modulo11(aDadosBanco[1],aDadosBanco[1],.F.),oFont20 )
	EndIf

	oPrint:Say  (1179-nAjusSAY+30,920,CB_RN_NN[2],oFont14n) // Linha Digitavel

	If ITAU
		oPrint:Say  (1210-nAjusSAY+20,1850,"Recibo do Pagador"                             ,oFont14)
	ElseIf BRADESCO .or. SAFRA
		oPrint:Say  (1210-nAjusSAY+20,1850,"Recibo do Pagador"                             ,oFont14)
	Else
		oPrint:Say  (1210-nAjusSAY+20,1850,"Recibo do Sacado"                              ,oFont14)
	EndIf

	oPrint:Line (1370-nAjusLin,100,1370-nAjusLin,2300 )
	oPrint:Line (1470-nAjusLin,100,1470-nAjusLin,2300 )
	oPrint:Line (1540-nAjusLin,100,1540-nAjusLin,2300 )
	oPrint:Line (1610-nAjusLin,100,1610-nAjusLin,2300 )

	oPrint:Line (1470-nAjusLin,500,1610-nAjusLin,500)
	oPrint:Line (1540-nAjusLin,750,1610-nAjusLin,750)
	oPrint:Line (1470-nAjusLin,1000,1610-nAjusLin,1000)
	oPrint:Line (1470-nAjusLin,1350,1540-nAjusLin,1350)
	oPrint:Line (1470-nAjusLin,1550,1610-nAjusLin,1550)

	oPrint:Say  (1270-nAjusSAY,100 ,"Local de Pagamento"                            ,oFont10)
	oPrint:Say  (1310-nAjusSAY,100 ,cLocPagto        								,oFont12)

	oPrint:Say  (1270-nAjusSAY,1910,"Vencimento"                                    ,oFont10)
	If ITAU
		oPrint:Say  (1310-nAjusSAY,2110,Substr(DTOS(aDadosTit[4]),7,2)+"/"+Substr(DTOS(aDadosTit[4]),5,2)+"/"+Substr(DTOS(aDadosTit[4]),1,4),oFont12)
	Else
		oPrint:Say  (1310-nAjusSAY,2010,Substr(DTOS(aDadosTit[4]),7,2)+"/"+Substr(DTOS(aDadosTit[4]),5,2)+"/"+Substr(DTOS(aDadosTit[4]),1,4),oFont12)
	EndIf

	If ITAU
		oPrint:Say  (1370-nAjusSAY,100 ,"Beneficiário"                                  ,oFont10)
	ElseIf BRADESCO
		oPrint:Say  (1370-nAjusSAY,100 ,"Beneficiário"                                  ,oFont10)
	Else
		oPrint:Say  (1370-nAjusSAY,100 ,"Cedente"                                       ,oFont10)
	EndIf
	oPrint:Say  (1405-nAjusSAY,100 ,AllTrim(aDadosEmp[1])+" - "+aDadosEmp[6]        ,oFont12N)
	oPrint:Say  (1440-nAjusSAY,100 ,aDadosEmp[2]+", "+aDadosEmp[3] 					,oFont10)

	If ITAU
		oPrint:Say  (1370-nAjusSAY,1910,"Agência/Código do Beneficiário"                ,oFont10)
		oPrint:Say  (1410-nAjusSAY,2077,aDadosBanco[3]+"/"+aDadosBanco[4]+Iif(!Empty(aDadosBanco[5]),"-"+aDadosBanco[5],""),oFont12)
	Elseif BRADESCO
		oPrint:Say  (1370-nAjusSAY,1910,"Agência/Código do Beneficiário"                ,oFont10)
		oPrint:Say  (1410-nAjusSAY,2077,aDadosBanco[3]+"/"+aDadosBanco[4]+Iif(!Empty(aDadosBanco[5]),"-"+aDadosBanco[5],""),oFont12)
	Elseif SAFRA
		oPrint:Say  (1370-nAjusSAY,1910,"Agência/Código do Beneficiário"                ,oFont10)
		oPrint:Say  (1410-nAjusSAY,2077,"13700"+"/"+"00"+aDadosBanco[4]+Iif(!Empty(aDadosBanco[5]),aDadosBanco[5],""),oFont12)
	Else
		oPrint:Say  (1370-nAjusSAY,1910,"Agência/Código Cedente"                        ,oFont10)
		oPrint:Say  (1410-nAjusSAY,2010,aDadosBanco[3]+"/"+aDadosBanco[4]+Iif(!Empty(aDadosBanco[5]),"-"+aDadosBanco[5],""),oFont12)
	EndIf

	oPrint:Say  (1470-nAjusSAY,100 ,"Data do Documento"                             ,oFont10)
	oPrint:Say  (1500-nAjusSAY,100 ,Substr(DTOS(aDadosTit[2]),7,2)+"/"+Substr(DTOS(aDadosTit[2]),5,2)+"/"+Substr(DTOS(aDadosTit[2]),1,4),oFont12)

	oPrint:Say  (1470-nAjusSAY,505 ,"Nro.Documento"                                 ,oFont10)
	oPrint:Say  (1500-nAjusSAY,535 ,aDadosTit[1]+aDadosTit[8]                  		,oFont12)

	oPrint:Say  (1470-nAjusSAY,1005,"Espécie Doc."                                  ,oFont10)
	oPrint:Say  (1500-nAjusSAY,1105,cEspecieD                                       ,oFont12)

	oPrint:Say  (1470-nAjusSAY,1355,"Aceite"                                        ,oFont10)
	oPrint:Say  (1500-nAjusSAY,1455,cAceite                                         ,oFont12)

	oPrint:Say  (1470-nAjusSAY,1555,"Data do Processamento"                         ,oFont10)
	oPrint:Say  (1500-nAjusSAY,1655,Substr(DTOS(aDadosTit[2]),7,2)+"/"+Substr(DTOS(aDadosTit[2]),5,2)+"/"+Substr(DTOS(aDadosTit[2]),1,4)                               ,oFont12)

	oPrint:Say  (1470-nAjusSAY,1910,"Nosso Número"                                  ,oFont10)
	If BRADESCO
		//oPrint:Say  (1470,1910,"Cart / Nosso Nmero"                                   ,oFont10)
		oPrint:Say  (1500-nAjusSAY,1930,aDadosBanco[6]+"/"+SubStr(aDadosTit[6], Len(aDadosTit[6])-12, 13)     ,oFont12)
	ElseIf BB
		nPosRat := RAT("-",aDadosTit[6])
		If nPosRat > 0
			oPrint:Say  (1500-nAjusSAY,1930,Substr(aDadosTit[6],1,nPosRat-1),oFont12)
		Else
			oPrint:Say  (1500-nAjusSAY,1930,aDadosTit[6],oFont12)
		Endif
	ElseIf ITAU
		oPrint:Say  (1500-nAjusSAY,2047,aDadosBanco[6]+"/"+substr(aDadosTit[6],1,len(aDadosTit[6])-1)+'-'+Alltrim(cNosso_Dig)        ,oFont12)
	ElseIf	Substr(aDadosBanco[1],1,3) == "104"
		oPrint:Say  (1500-nAjusSAY,1930,ALLTRIM(/*SEE->EE_CARTEIR*/SEE->EE_CODCART)+'/'+StrZero(Val(substr(aDadosTit[6],1,len(aDadosTit[6])-2)),15)+'-'+cNosso_Dig          ,oFont12)
	ElseIf SAFRA
		oPrint:Say  (1500-nAjusSAY,1930,substr(aDadosTit[6],1,len(aDadosTit[6])-1)+Alltrim(cNosso_Dig)        ,oFont12)
	Else
		oPrint:Say  (1500-nAjusSAY,1930,substr(aDadosTit[6],1,len(aDadosTit[6])-2)        ,oFont12)
	EndIf

	oPrint:Say  (1540-nAjusSAY,100 ,"Uso do Banco"                                   ,oFont10)

	If !Empty(cValCIP)
		oPrint:Line(1540-nAjusLin,405,1610-nAjusLin,405)
		oPrint:Say(1540-nAjusSAY,410,"CIP")
		oPrint:Say(1570-nAjusSAY,435,cValCIP,oFont12)
	EndIf

	oPrint:Say  (1540-nAjusSAY,505 ,"Carteira"                                       ,oFont10)
	oPrint:Say  (1570-nAjusSAY,555 ,aDadosBanco[6]                                   ,oFont12)

	oPrint:Say  (1540-nAjusSAY,755 ,"Espécie"                                        ,oFont10)
	oPrint:Say  (1570-nAjusSAY,805 ,GetMv("MV_SIMB1")                                ,oFont12)

	oPrint:Say  (1540-nAjusSAY,1005,"Quantidade"                                     ,oFont10)
	oPrint:Say  (1540-nAjusSAY,1555,"Valor"                                          ,oFont10)

	oPrint:Say  (1540-nAjusSAY,1910,"(=)Valor do Documento"                          ,oFont10)
	If ITAU
		oPrint:Say  (1570-nAjusSAY,2135,AllTrim(Transform(aDadosTit[5],"@E 999,999,999.99")),oFont12)
	Else
		oPrint:Say  (1570-nAjusSAY,2010,AllTrim(Transform(aDadosTit[5],"@E 999,999,999.99")),oFont12)
	EndIf
	If ITAU
		oPrint:Say  (1610-nAjusSAY,100 ,"Instruções de responsabilidade do beneficiário. Qualquer dvida sobre este boleto, contate o beneficiário.",oFont10)
	Elseif BRADESCO
		oPrint:Say  (1610-nAjusSAY,100 ,"Instruções/Texto de responsabilidade do beneficiário",oFont10)
	Elseif SAFRA
		oPrint:Say  (1620-nAjusSAY,100 ,"Todas as informações deste bloqueto são de exclusiva responsabilidade do beneficiário.",oFont10)
		oPrint:Say  (1760-nAjusSAY,100 ,"*ESTE BOLETO REPRESENTA DUPLICATA CEDIDA FIDUCIARIAMENTE AO BANCO SAFRA S/A, ",oFont10)
	    oPrint:Say  (1800-nAjusSAY,100 ,"FICANDO  VEDADO O PAGAMENTO DE QUALQUER OUTRA FORMA QUE NÃO ATRAVÉS DO PRESENTE BOLETO..",oFont10)
	Else
		oPrint:Say  (1610-nAjusSAY,100 ,"Instruções/Texto de responsabilidade do cedente",oFont10)
	EndIf
	For nBol := 1 To 6
		If Len(aBolText) >= nBol
			oPrint:Say  (1630+(40*nBol)-nAjusSAY,100 ,aBolText[nBol],oFont09)
		Endif
	Next nBol

	oPrint:Say  (1610-nAjusSAY,1910,"(-)Desconto/Abatimento"                        ,oFont10)
	oPrint:Say  (1680-nAjusSAY,1910,"(-)Outras Deduções"                            ,oFont10)
	oPrint:Say  (1750-nAjusSAY,1910,"(+)Mora/Multa"                                 ,oFont10)
	oPrint:Say  (1820-nAjusSAY,1910,"(+)Outros Acréscimos"                          ,oFont10)
	oPrint:Say  (1890-nAjusSAY,1910,"(=)Valor Cobrado"                              ,oFont10)

	If ITAU
		oPrint:Say  (1960-nAjusSAY ,100 ,"Pagador:"                                     ,oFont10)
	ElseIf BRADESCO .or. SAFRA
		oPrint:Say  (1960-nAjusSAY ,100 ,"Pagador:"                                     ,oFont10)
	Else
		oPrint:Say  (1960-nAjusSAY ,100 ,"Sacado:"                                      ,oFont10)
	EndIf

	oPrint:Say  (1988-nAjusSAY ,210 ,aDatSacado[1]+" ("+aDatSacado[2]+")"           ,oFont10)
	oPrint:Say  (2030-nAjusSAY ,210 ,aDatSacado[3]                                  ,oFont10)
	oPrint:Say  (2070-nAjusSAY ,210 ,aDatSacado[6]+"  "+aDatSacado[4]+" - "+aDatSacado[5] ,oFont10)

	If ITAU
		oPrint:Say  (1925-nAjusSAY,100 ,"Pagador/Avalista"                              ,oFont10)
	ElseIf BRADESCO
		oPrint:Say  (1925-nAjusSAY,100 ,"Pagador/Avalista"                              ,oFont10)
	Elseif SAFRA
	    oPrint:Say  (1925-nAjusSAY,100 ,"Beneficiário Final"                              ,oFont10)
	Else
		oPrint:Say  (1925-nAjusSAY,100 ,"Sacador/Avalista"                              ,oFont10)
	Endif

	oPrint:Say  (2110-nAjusSAY,1500,"Autenticação Mecânica "                        ,oFont10)


	oPrint:Line (1270-nAjusLin,1900,1960-nAjusLin,1900 )
	oPrint:Line (1680-nAjusLin,1900,1680-nAjusLin,2300 )
	oPrint:Line (1750-nAjusLin,1900,1750-nAjusLin,2300 )
	oPrint:Line (1820-nAjusLin,1900,1820-nAjusLin,2300 )
	oPrint:Line (1890-nAjusLin,1900,1890-nAjusLin,2300 )
	oPrint:Line (1960-nAjusLin,100 ,1960-nAjusLin,2300 )

	oPrint:Line (2105-nAjusLin,100,2105-nAjusLin,2300  )

	For i := 100 to 2300 step 50
		oPrint:Line( 2270-nAjusLin, i, 2270-nAjusLin, i+30)
	Next i


	//?
	// Ficha de Compensacao                                                
	//
	//TODO TERCEIRA SEO - Ficha de Compensacao

	oPrint:Line (2390-nAjusSAY,100,2390-nAjusSAY,2300)
	oPrint:Line (2390-nAjusSAY,650,2290-nAjusSAY,650 )
	oPrint:Line (2390-nAjusSAY,900,2290-nAjusSAY,900 )


	If File(Alltrim(aDadosBanco[1])+".bmp") //Verifica se existe imagem com o logo do banco -> A6_COD + ".bmp"
		IF ITAU
			oPrint:Say  (2334-nAjusSAY,100,"Banco Itaú SA",oFont16 )  //Nome do Banco
		Else
			oPrint:SayBitMap(2324-30-nAjusSAY,100,Alltrim(aDadosBanco[1])+".bmp",332,82 )  //imagem
		EndIf
	Else
		oPrint:Say  (2324-nAjusSAY,100,aDadosBanco[2],oFont16 )  //Nome do Banco
	Endif

	If BRADESCO
		oPrint:Say  (2302-nAjusSAY+50,680,aDadosBanco[1]+"-2",oFont20 )
	elseif SAFRA
		oPrint:Say  (2302-nAjusSAY+50,680,"422-7",oFont20 )
	Else
		oPrint:Say  (2302-nAjusSAY+50,680,aDadosBanco[1]+"-"+Modulo11(aDadosBanco[1],aDadosBanco[1],.F.),oFont20 )
	EndIf
	oPrint:Say  (2324-nAjusSAY+30,920,CB_RN_NN[2],oFont14n) //linha digitavel

	oPrint:Line (2490-nAjusLin,100,2490-nAjusLin,2300 )
	oPrint:Line (2590-nAjusLin,100,2590-nAjusLin,2300 )
	oPrint:Line (2660-nAjusLin,100,2660-nAjusLin,2300 )
	oPrint:Line (2730-nAjusLin,100,2730-nAjusLin,2300 )

	oPrint:Line (2590-nAjusLin,500,2730-nAjusLin,500)
	oPrint:Line (2660-nAjusLin,750,2730-nAjusLin,750)
	oPrint:Line (2590-nAjusLin,1000,2730-nAjusLin,1000)
	oPrint:Line (2590-nAjusLin,1350,2660-nAjusLin,1350)
	oPrint:Line (2590-nAjusLin,1550,2730-nAjusLin,1550)

	oPrint:Say  (2390-nAjusSAY+20,100 ,"Local de Pagamento"                             ,oFont10)
	oPrint:Say  (2440-nAjusSAY,100 ,cLocPagto        								,oFont12)

	oPrint:Say  (2390-nAjusSAY+20,1910,"Vencimento"                                     ,oFont10)
	IF ITAU
		oPrint:Say  (2430-nAjusSAY,2110,Substr(DTOS(aDadosTit[4]),7,2)+"/"+Substr(DTOS(aDadosTit[4]),5,2)+"/"+Substr(DTOS(aDadosTit[4]),1,4),oFont12)
	Else
		oPrint:Say  (2430-nAjusSAY,2010,Substr(DTOS(aDadosTit[4]),7,2)+"/"+Substr(DTOS(aDadosTit[4]),5,2)+"/"+Substr(DTOS(aDadosTit[4]),1,4),oFont12)
	EndIf

	If ITAU
		oPrint:Say  (2490-nAjusSAY,100 ,"beneficiário"                                   ,oFont10)
	ElseIf BRADESCO
		oPrint:Say  (2490-nAjusSAY,100 ,"beneficiário"                                   ,oFont10)
	Else
		oPrint:Say  (2490-nAjusSAY,100 ,"Cedente"                                        ,oFont10)
	EndIf
	oPrint:Say  (2525-nAjusSAY,100 ,AllTrim(aDadosEmp[1])+" - "+aDadosEmp[6]         ,oFont12N)
	oPrint:Say  (2560-nAjusSAY,100 ,aDadosEmp[2]+", "+aDadosEmp[3] ,oFont10)

	If ITAU
		oPrint:Say  (2490-nAjusSAY,1910,"Agência/Código do Beneficiário"                 ,oFont10)
		oPrint:Say  (2530-nAjusSAY,2077,aDadosBanco[3]+"/"+aDadosBanco[4]+Iif(!Empty(aDadosBanco[5]),"-"+aDadosBanco[5],""),oFont12)
	Elseif BRADESCO
		oPrint:Say  (2490-nAjusSAY,1910,"Agência/Código do Beneficiário"                 ,oFont10)
		oPrint:Say  (2530-nAjusSAY,2077,aDadosBanco[3]+"/"+aDadosBanco[4]+Iif(!Empty(aDadosBanco[5]),"-"+aDadosBanco[5],""),oFont12)
	Elseif SAFRA
	    oPrint:Say  (2490-nAjusSAY,1910,"Agência/Código do Beneficiário"                 ,oFont10)
		oPrint:Say  (2530-nAjusSAY,2077,"13700"+"/"+"00"+aDadosBanco[4]+Iif(!Empty(aDadosBanco[5]),aDadosBanco[5],""),oFont12)
	Else
		oPrint:Say  (2490-nAjusSAY,1910,"Agência/Código Cedente"                         ,oFont10)
		oPrint:Say  (2530-nAjusSAY,2010,aDadosBanco[3]+"/"+aDadosBanco[4]+Iif(!Empty(aDadosBanco[5]),"-"+aDadosBanco[5],""),oFont12)
	EndIf

	oPrint:Say  (2590-nAjusSAY,100 ,"Data do Documento"                              ,oFont10)
	oPrint:Say  (2620-nAjusSAY,100 ,Substr(DTOS(aDadosTit[2]),7,2)+"/"+Substr(DTOS(aDadosTit[2]),5,2)+"/"+Substr(DTOS(aDadosTit[2]),1,4),oFont12)

	oPrint:Say  (2590-nAjusSAY,505 ,"Nro.Documento"                                  ,oFont10)
	oPrint:Say  (2620-nAjusSAY,535 ,aDadosTit[1]+aDadosTit[8]                 		,oFont12)

	oPrint:Say  (2590-nAjusSAY,1005,"Espécie Doc."                                   ,oFont10)
	oPrint:Say  (2620-nAjusSAY,1105,cEspecieD                                        ,oFont12)

	oPrint:Say  (2590-nAjusSAY,1355,"Aceite"                                         ,oFont10)
	oPrint:Say  (2620-nAjusSAY,1455,cAceite                                          ,oFont12)

	oPrint:Say  (2590-nAjusSAY,1555,"Data do Processamento"                          ,oFont10)
	oPrint:Say  (2620-nAjusSAY,1655,Substr(DTOS(aDadosTit[2]),7,2)+"/"+Substr(DTOS(aDadosTit[2]),5,2)+"/"+Substr(DTOS(aDadosTit[2]),1,4)                               ,oFont12)

	oPrint:Say  (2590-nAjusSAY,1910,"Nosso Número"                                   ,oFont10)
	If BRADESCO
		oPrint:Say  (2620-nAjusSAY,1930,aDadosBanco[6]+"/"+SubStr(aDadosTit[6], Len(aDadosTit[6])-12, 13)        ,oFont12)
	ElseIf BB
		nPosRat := RAT("-",aDadosTit[6])
		If nPosRat > 0
			oPrint:Say  (2620-nAjusSAY,1930,Substr(aDadosTit[6],1,nPosRat-1),oFont12)
		Else
			oPrint:Say  (2620-nAjusSAY,1930,aDadosTit[6],oFont12)
		Endif
	ElseIf ITAU
		oPrint:Say  (2620-nAjusSAY,2047,aDadosBanco[6]+"/"+substr(aDadosTit[6],1,len(aDadosTit[6])-1)+'-'+Alltrim(cNosso_Dig)        ,oFont12)
	ElseIf Substr(aDadosBanco[1],1,3) == "104"
		oPrint:Say  (2620-nAjusSAY,1930,ALLTRIM(/*SEE->EE_CARTEIR*/SEE->EE_CODCART)+'/'+StrZero(Val(substr(aDadosTit[6],1,len(aDadosTit[6])-2)),15)+'-'+cNosso_Dig        ,oFont12)
	Elseif SAFRA
		oPrint:Say  (2620-nAjusSAY,2047,substr(aDadosTit[6],1,len(aDadosTit[6])-1)+Alltrim(cNosso_Dig)        ,oFont12)
	Else
		oPrint:Say  (2620-nAjusSAY,1930,substr(aDadosTit[6],1,len(aDadosTit[6])-2)        ,oFont12)
	EndIf

	oPrint:Say  (2660-nAjusSAY,100 ,"Uso do Banco"                                   ,oFont10)

	If !Empty(cValCIP)
		oPrint:Line(2660-nAjusSAY,405,2730,405)
		oPrint:Say(2660-nAjusSAY,410,"CIP")
		oPrint:Say(2690-nAjusSAY,435,cValCIP,oFont12)
	EndIf

	oPrint:Say  (2660-nAjusSAY,505 ,"Carteira"                                       ,oFont10)
	oPrint:Say  (2690-nAjusSAY,555 ,aDadosBanco[6]                                   ,oFont12)

	oPrint:Say  (2660-nAjusSAY,755 ,"Espécie"                                        ,oFont10)
	oPrint:Say  (2690-nAjusSAY,805 ,GetMv("MV_SIMB1")                                ,oFont12)

	oPrint:Say  (2660-nAjusSAY,1005,"Quantidade"                                     ,oFont10)
	oPrint:Say  (2660-nAjusSAY,1555,"Valor"                                          ,oFont10)

	oPrint:Say  (2660-nAjusSAY,1910,"(=)Valor do Documento"                          ,oFont10)
	If ITAU
		oPrint:Say  (2690-nAjusSAY,2135,AllTrim(Transform(aDadosTit[5],"@E 999,999,999.99")),oFont12)
	Else
		oPrint:Say  (2690-nAjusSAY,2010,AllTrim(Transform(aDadosTit[5],"@E 999,999,999.99")),oFont12)
	EndIf

	If ITAU
		oPrint:Say  (2730-nAjusSAY,100 ,"Instruções de responsabilidade do beneficiário. Qualquer dúvida sobre este boleto, contate o beneficiário.",oFont10)
	Elseif BRADESCO
		oPrint:Say  (2730-nAjusSAY,100 ,"Instruções/Texto de responsabilidade do beneficiário",oFont10)
	Elseif SAFRA
	    oPrint:Say  (2740-nAjusSAY,100 ,"Todas as informações deste bloqueto são de exclusiva responsabilidade do beneficiário.",oFont10)
	Else	
		oPrint:Say  (2730-nAjusSAY,100 ,"Instruções/Texto de responsabilidade do cedente",oFont10)
	EndIf
	For nBol := 1 To 6
		If Len(aBolText) >= nBol
			oPrint:Say  (2750+(40*nBol)-nAjusSAY,100 ,aBolText[nBol],oFont09)
		Endif
	Next nBol

	oPrint:Say  (2730-nAjusSAY,1910,"(-)Desconto/Abatimento"                         	,oFont10)
	oPrint:Say  (2800-nAjusSAY,1910,"(-)Outras Deduções"                             	,oFont10)
	oPrint:Say  (2870-nAjusSAY,1910,"(+)Mora/Multa"                                 	,oFont10)
	oPrint:Say  (2940-nAjusSAY,1910,"(+)Outros Acréscimos"                           	,oFont10)
	oPrint:Say  (3010-nAjusSAY,1910,"(=)Valor Cobrado"                               	,oFont10)

	If ITAU
		oPrint:Say  (3080-nAjusSAY,100 ,"Pagador"                                        	,oFont10)
	ElseIf BRADESCO .or. SAFRA
		oPrint:Say  (3080-nAjusSAY,100 ,"Pagador"                                        	,oFont10)
	Else
		oPrint:Say  (3080-nAjusSAY,100 ,"Sacado"                                        	,oFont10)
	EndIf
	oPrint:Say  (3108-nAjusSAY,210 ,aDatSacado[1]+" ("+aDatSacado[2]+")"             	,oFont10)
	oPrint:Say  (3148-nAjusSAY,210 ,aDatSacado[3]                                   	,oFont10)
	oPrint:Say  (3188-nAjusSAY,210 ,aDatSacado[6]+"  "+aDatSacado[4]+" - "+aDatSacado[5],oFont10)

	If ITAU
		oPrint:Say  (3228-nAjusSAY,100 ,"Pagador/Avalista"                               	,oFont10)
	Elseif BRADESCO 
		oPrint:Say  (3228-nAjusSAY,100 ,"Pagador/Avalista"                               	,oFont10)
	Elseif SAFRA
	    oPrint:Say  (3228-nAjusSAY,100 ,"Beneficiário Final"                               	,oFont10)
	Else
		oPrint:Say  (3228-nAjusSAY,100 ,"Sacador/Avalista"                               	,oFont10)
	EndIF

	oPrint:Say  (3270-nAjusSAY,1500,"Autenticação Mecânica -"                        	,oFont10)
	oPrint:Say  (3270-nAjusSAY,1850,"Ficha de Compensação"                           	,oFont12)

	oPrint:Line(2390-nAjusLin+20,1900,3080-nAjusLin,1900)
	oPrint:Line(2800-nAjusLin,1900,2800-nAjusLin,2300)
	oPrint:Line(2870-nAjusLin,1900,2870-nAjusLin,2300)
	oPrint:Line(2940-nAjusLin,1900,2940-nAjusLin,2300)
	oPrint:Line(3010-nAjusLin,1900,3010-nAjusLin,2300)
	oPrint:Line(3080-nAjusLin,100 ,3080-nAjusLin,2300)

	//TODO Codigo de barra
	oPrint:Line (3265-nAjusLin,100,3265-nAjusLin,2300)
	//MSBAR("INT25"  ,27.9,1.3,CB_RN_NN[1],oPrint,.F.,,,0.025,1.3,,,,.F.)
	oPrint:FWMSBAR("INT25",65,2, CB_RN_NN[1],oPrint,.F.,nil,nil,0.025,1.0,nil,nil,nil,.F.,nil,nil,.F.)

	/*
	oPrint:FWMSBAR
	cTypeBar Caracter	Cdigo do tipo do cdigo de barras: "EAN13", "EAN8", "UPCA" , "SUP5" , "CODE128","INT25","MAT25,"IND25","CODABAR","CODE3_9"
	nRow	Numrico	Posio relativa  esquerda
	nCol	Numrico	Posio relativa ao topo
	cCode	Caracter	Texto a ser transformado em cdigo de barra
	oPrint	Objeto	Objeto Printer
	lCheck	Lgico	Se calcula o digito de controle. Defautl .T.
	Color	Numrico	Numero da Cor, utilize a "color.ch". Default CLR_BLACK
	lHorz	Lgico	Se imprime na Horizontal. Default .T.
	nWidth	Numrico	Numero do Tamanho da barra. Default 0.025
	nHeigth	Numrico	Numero da Altura da barra. Default 1.5
	lBanner	Lgico	Se imprime a linha com o cdigo embaixo da barra. Default .T.
	cFont	Caracter	Nome do Fonte a ser utilizado. Defautl "Arial"
	cMode	Caracter	Modo do codigo de barras CO. Default ""
	lPrint	Lgico	Se executa o mtodo Print() de oPrinter pela MsBar. Default .T.
	nPFWidth	Numrico	Nmero do ndice de ajuste da largura da fonte. Default 1
	nPFHeigth	Numrico	Nmero do ndice de ajuste da altura da fonte. Default 1
	lCmtr2Pix	Lgico	Utiliza o mtodo Cmtr2Pix() do objeto Printer.Default .T.
	*/
	/*
	
	?
	Parametros 01 cTypeBar String com o tipo do codigo de barras          
	                       "EAN13","EAN8","UPCA" ,"SUP5"   ,"CODE128"     
	                       "INT25","MAT25,"IND25","CODABAR" ,"CODE3_9"    
	           02 nRow     Numero da Linha em centimentros                
	           03 nCol     Numero da coluna em centimentros               
	           04 cCode    String com o conteudo do codigo                
	           05 oPr      Objeto Printer                                 
	           06 lcheck   Se calcula o digito de controle                
	           07 Cor      Numero  da Cor, utilize a "common.ch"          
	           08 lHort    Se imprime na Horizontal                       
	           09 nWidth   Numero do Tamanho da barra em centimetros      
	           10 nHeigth  Numero da Altura da barra em milimetros        
	           11 lBanner  Se imprime o linha em baixo do codigo          
	           12 cFont    String com o tipo de fonte                     
	           13 cMode    String com o modo do codigo de barras CODE128  
	?
	
	
	*/



Return

//------------------------------------------------------------------------------------
// Calcula modulo 10 
//------------------------------------------------------------------------------------
Static Function Modulo10(cData)

	Local L,D,P	:= 0
	Local B    	:= .F.

	L := Len(cData)
	B := .T.
	D := 0

	While L > 0
		P := Val(SubStr(cData, L, 1))
		If (B)
			P := P * 2
			If P > 9
				P := P - 9
			End
		End
		D := D + P
		L := L - 1
		B := !B
	End

	D := 10 - (Mod(D,10))

	If D = 10
		D := 0
	End

Return(D)

// ** novo mdulo 10 de acordo com regra ** //
User Function SmrtMod10(mvValor)

	Local L,D,P,S	:= 0
	Local B    	    := .F.

	L := Len(mvValor)
	B := .T.
	D := 0
	S := 2

	While L > 0
		P := Val(SubStr(mvValor, L, 1))
		If (B)
			P := P * S
			S := IIF(S==1,2,1)
			If P > 9
				P := P - 9
			End
		End
		D := D + P
		L := L - 1
		B := !B
	End

	D := 10 - (Mod(D,10))

	If D == 10
		D := 0
	End

Return D


//------------------------------------------------------------------------------------
// Calcula modulo 11 
//------------------------------------------------------------------------------------
Static Function Modulo11(cData,cBanc,lCalDigi)

	Local L, D, P := 0
	Local nCnt
	Local cCart := ""
	If cBanc == "001" //Banco do Brasil
		L := Len(cdata)
		D := 0
		P := 10
		While L > 0
			P := P - 1
			D := D + (Val(SubStr(cData, L, 1)) * P)
			If P = 2
				P := 10
			End
			L := L - 1
		End
		D := mod(D,11)
		If D == 10
			D := "X"
		Else
			D := AllTrim(Str(D))
		End
	ElseIf cBanc == "237" //Bradesco
		cCart := Alltrim(SEE->EE_CODCART)
		nSoma1 := val(subs(cCart,01,1))   *2
		nSoma2 := val(subs(cCart,02,1))   *7
		nSoma3 := val(subs(cData,01,1))   *6
		nSoma4 := val(subs(cData,02,1))   *5
		nSoma5 := val(subs(cData,03,1))   *4
		nSoma6 := val(subs(cData,04,1))   *3
		nSoma7 := val(subs(cData,05,1))   *2
		nSoma8 := val(subs(cData,06,1))   *7
		nSoma9 := val(subs(cData,07,1))   *6
		nSomaA := val(subs(cData,08,1))   *5
		nSomaB := val(subs(cData,09,1))   *4
		nSomaC := val(subs(cData,10,1))   *3
		nSomaD := val(subs(cData,11,1))   *2

		cDigito := mod(nSoma1+nSoma2+nSoma3+nSoma4+nSoma5+nSoma6+nSoma7+nSoma8+nSoma9+nSomaA+nSomaB+nSomaC+nSomaD,11)

		D := iif(cDigito == 1, "P", iif(cDigito == 0 , "0", strzero(11-cDigito,1)))


	ElseIf cBanc $ "341/655" //ITAU ou VOTORANTIM

		nCnt	:= 0
		cDigito := 0
		nSoma	:= 0
		nBase	:= 0
		aPeso	:= {9,8,7,6,5,4,3,2};

		nBase := Len(aPeso)+1

		FOR nCnt := Len(cData) TO 1 STEP -1
			nBase := IF(--nBase = 0,Len(aPeso),nBase)
			nSoma += Val(SUBS(cData,nCnt,01)) * aPeso[nBase]
		NEXT

		cDigito := 11 - (nSoma % 11)

		DO CASE
		CASE cDigito = 0
			cDigito := "1"
		CASE cDigito > 9
			cDigito := "1"
		CASE cBanc == "422" //Se banco SAFRA
			cDigito := "0"
		OTHERWISE
			cDigito := STR( cDigito, 1, 0 )
		ENDCASE

		D := cDigito
    ElseIf cBanc == "422" //SAFRA

		nStr	:= Len(cData)
		nDvCB   := 0
		nSoma	:= 0
		nBase	:= 1
		//aPeso	:= {9,8,7,6,5,4,3,2};

		//nBase := Len(aPeso)+1
        While nStr > 0
			nBase++
			nSoma += (Val(SubStr(cData, nStr, 1)) * nBase)
			nBase := IIf( nBase = 9, 1, nBase)
			nStr--
	    EndDo
		
		
		//FOR nCnt := Len(cData) TO 1 STEP -1
		//	nBase := IF(--nBase = 0,Len(aPeso),nBase)
		//	nSoma += Val(SUBS(cData,nCnt,01)) * aPeso[nBase]
		//NEXT

		nCBResto := Mod(nSoma,11)//11 - (nSoma % 11)
        
		If	lCalDigi
		nDvCB    := (11 - nCBResto)
		If	(nDvCB == 0 .Or. nDvCB == 1 .Or. nDvCB == 10 .Or. nDvCB == 11)
			nDvCB := 1
		EndIf
	Else
		If		(nCBResto == 10)
			nDvCB := 1
		ElseIf	(nCBResto == 0 .Or. nCBResto == 1)
			nDvCB := 0
		Else
			nDvCB := Abs(11 - nCBResto)
		EndIf
	EndIf
		
		D := nDvCB

	ElseIf cBanc == "479"
		L := Len(cdata)
		D := 0
		P := 1
		While L > 0
			P := P + 1
			D := D + (Val(SubStr(cData, L, 1)) * P)
			If P = 9
				P := 1
			End
			L := L - 1
		End
		D := Mod(D*10,11)
		If D == 10
			D := 0
		End
		D := AllTrim(Str(D))
	Else
		L := Len(cdata)
		D := 0
		P := 1
		While L > 0
			P := P + 1
			D := D + (Val(SubStr(cData, L, 1)) * P)
			If P = 9
				P := 1
			End
			L := L - 1
		End
		D := 11 - (mod(D,11))

		If lCalDigi
			If D > 9
				D := 0
			EndIF
		Else
			If (D == 10 .Or. D == 11)
				D := 1
			Endif
		EndIF
		D := AllTrim(Str(D))
	Endif

Return(D)


//Retorna os strings para inpresso do Boleto
//CB = String para o cd.barras, RN = String com o nmero digitvel
//Cobrana no identificada, nmero do boleto = Ttulo + Parcela
Static Function Ret_cBarra(cBanco,cAgencia,cConta,cDacCC,cCarteira,cNroDoc,nValor,dvencimento,cConvenio,cSequencial,cCarBank)

	Local cCodEmp 		:= StrZero(Val(SubStr(cConvenio,1,7)),7)
	Local cNumSeq 		:= strzero(val(cSequencial),nTam_NN)
	Local cNumSeq1      := strzero(val(cSequencial),9)
	Local bldocnufinal 	:= strzero(val(cNroDoc),9)
	Local blvalorfinal 	:= strzero(int(nValor*100),10)
	Local cNNumSDig 	:= cCpoLivre := cCBSemDig := cCodBarra := cNNum := cFatVenc := ''
	Local cDvn          := " "

	//Fator Vencimento - POSICAO DE 06 A 09
	cFatVenc := STRZERO(dvencimento - CtoD("07/10/1997"),4)

	//Prefixo Nosso Numero
	//Nosso Numero
	cNNum := cNumSeq

	//Campo Livre (Definir campo livre com cada banco)
	If Substr(cBanco,1,3) == "001" //BB
		cCpoLivre := StrZero(0,6) + cCodEmp + cNumSeq + PadR(cCarBank,2) //cCarBank -> Carteira
		//6 + 7 + 10 + 2
	ElseIf Substr(cBanco,1,3) == "237" //BRADESCO
		cDvn := modulo11(cNumSeq,SubStr(cBanco,1,3),.F.)
		cCpoLivre := StrZero(Val(cAgencia),4) + cCarteira + cNumSeq + StrZero(Val(cConta),7) + "0"
		//4 + 2 + 11 + 8
	ElseIf SubStr(cBanco,1,3) $ "341/655" //ITAU ou VOTORANTIM
		cDvn := cValToChar(Modulo10(AllTrim(cAgencia)+AllTrim(cConta)+cCarBank+cNumSeq))
		cDvC := cValToChar(Modulo10(AllTrim(cAgencia)+AllTrim(cConta)))
		cCpoLivre := Alltrim(cCarBank) + cNumSeq + cDvn + strzero(val(cAgencia),4)+AllTrim(cConta)+cDvC+"000"
		//2 + 8 + 1 + 4 + 10
	ElseIf SubStr(cBanco,1,3) == "422" //SAFRA
		//cDvn := modulo11(cNumSeq,SubStr(cBanco,1,3),.F.)
		cCpoLivre := "7" + "13700002199290" + cNumSeq1  + "2"//+ cValToChar(cDvn)
		cCpoLivre := StrTran(cCpoLivre," ","0")
		//1 + 14 + 8 + 2
	ElseIf SubStr(cBanco,1,3) == "104" //CAIXA

		cNumCaixa	:= cCarteira+STRZERO(VAL(cNosso_Num),15)
		cCpoLivre 	:= substr(SEE->EE_CODEMP,1,6)+substr(SEE->EE_CODEMP,8,1)+substr(cNumCaixa,3,3)+substr(cNumCaixa,1,1)+substr(cNumCaixa,6,3)+substr(cNumCaixa,2,1)+substr(cNumCaixa,9,9)
		cDvnCaixa 	:= modulo11(cCpoLivre,'',.T.)
		cCpoLivre 	:= cCpoLivre+cDvnCaixa

	Else
		cCpoLivre := ""
	Endif

	//Dados para Calcular o Dig Verificador G eral
	cCBSemDig := cBanco + cFatVenc + blvalorfinal + cCpoLivre

	//Codigo de Barras Completo
	cCodBarra := cBanco +  Modulo11(cCBSemDig,"SEM_BANCO",.F.) + cFatVenc + blvalorfinal + cCpoLivre
	//	cCodBarra := cBanco + cMoedBol +  MODULO11(cCBSemDig) + cFatVenc + cValFinal + cCpoLivre
	//4 + 1 + 4 + 10 + 6 + 7 + 10 + 2

	//Digito Verificador do Primeiro Campo
	cPrCpo := cBanco + SubStr(cCodBarra,20,5)
	cDvPrCpo := AllTrim(Str(Modulo10(cPrCpo)))

	//Digito Verificador do Segundo Campo
	cSgCpo := SubStr(cCodBarra,25,10)
	cDvSgCpo := AllTrim(Str(Modulo10(cSgCpo)))

	//Digito Verificador do Terceiro Campo
	cTrCpo := SubStr(cCodBarra,35,10)
	cDvTrCpo := AllTrim(Str(Modulo10(cTrCpo)))

	//Digito Verificador Geral
	cDvGeral := SubStr(cCodBarra,5,1)

	//Linha Digitavel
	cLindig := SubStr(cPrCpo,1,5) + "." + SubStr(cPrCpo,6,4) + cDvPrCpo + " "   //primeiro campo
	cLinDig += SubStr(cSgCpo,1,5) + "." + SubStr(cSgCpo,6,5) + cDvSgCpo + " "   //segundo campo
	cLinDig += SubStr(cTrCpo,1,5) + "." + SubStr(cTrCpo,6,5) + cDvTrCpo + " "   //terceiro campo
	cLinDig += " " + cDvGeral              //dig verificador geral
	cLinDig += "  " + SubStr(cCodBarra,6,4)+SubStr(cCodBarra,10,10)  // fator de vencimento e valor nominal do titulo

Return({cCodBarra,cLinDig,cNNum+PadR(cDvn,1)})

/*/
	
	
	?
	Funo    VALIDPERG  Autor  AP5 IDE             Data   07/04/03   
	?
	Descrio  Verifica a existencia das perguntas criando-as caso seja   
	           necessario (caso nao existam).                             
	?
	Uso        Programa principal                                         
	?
	
	
/*/

Static Function ValidPerg()

	PutSx1(cPerg,"01","Do Prefixo:"				,"","","mv_ch1" ,"C",03,0,0,"G","",""		,"","","mv_par01",""  				,"","","",""   			,"","","","","","","","","","","")
	PutSx1(cPerg,"02","Ate o Prefixo:"			,"","","mv_ch2" ,"C",03,0,0,"G","",""		,"","","mv_par02",""  				,"","","",""   			,"","","","","","","","","","","")
	PutSx1(cPerg,"03","Do Titulo:"				,"","","mv_ch3" ,"C",09,0,0,"G","",""		,"","","mv_par03",""				,"","","",""   			,"","","","","","","","","","","")
	PutSx1(cPerg,"04","Ate o Titulo:"			,"","","mv_ch4" ,"C",09,0,0,"G","",""		,"","","mv_par04",""  				,"","","",""  			,"","","","","","","","","","","")
	PutSx1(cPerg,"05","Da Parcela:"				,"","","mv_ch5" ,"C",03,0,0,"G","",""		,"","","mv_par05",""  				,"","","",""  			,"","","","","","","","","","","")
	PutSx1(cPerg,"06","Ate a Parcela:"			,"","","mv_ch6" ,"C",03,0,0,"G","",""		,"","","mv_par06",""  				,"","","",""  			,"","","","","","","","","","","")
	PutSx1(cPerg,"07","Do Banco:"				,"","","mv_ch7" ,"C",03,0,0,"G","","SA6"	,"","","mv_par07",""   				,"","","",""  			,"","","","","","","","","","","")
	PutSx1(cPerg,"08","Agencia:"				,"","","mv_ch8" ,"C",05,0,0,"G","",""		,"","","mv_par08",""   				,"","","",""  			,"","","","","","","","","","","")
	PutSx1(cPerg,"09","Conta:"					,"","","mv_ch9" ,"C",10,0,0,"G","",""		,"","","mv_par09",""  				,"","","",""  			,"","","","","","","","","","","")
	PutSx1(cPerg,"10","SubConta:" 				,"","","mv_ch10","C",03,0,0,"G","",""		,"","","mv_par10",""  				,"","","","" 			,"","","","","","","","","","","")
	PutSx1(cPerg,"11","Do Cliente:"				,"","","mv_ch11","C",09,0,0,"G","","SA1"	,"","","mv_par11",""  				,"","","",""  			,"","","","","","","","","","","")
	PutSx1(cPerg,"12","Ate o Cliente:"			,"","","mv_ch12","C",09,0,0,"G","","SA1"	,"","","mv_par12",""  				,"","","",""  			,"","","","","","","","","","","")
	PutSx1(cPerg,"13","Da Loja:"				,"","","mv_ch13","C",04,0,0,"G","",""		,"","","mv_par13",""   				,"","","",""  			,"","","","","","","","","","","")
	PutSx1(cPerg,"14","Ate a Loja:"				,"","","mv_ch14","C",04,0,0,"G","",""		,"","","mv_par14",""  				,"","","",""  			,"","","","","","","","","","","")
	PutSx1(cPerg,"15","Da Dt. Venc.:"			,"","","mv_ch15","D",08,0,0,"G","",""		,"","","mv_par15",""  				,"","","",""  			,"","","","","","","","","","","")
	PutSx1(cPerg,"16","Ate a Dt. Venc:"			,"","","mv_ch16","D",08,0,0,"G","",""		,"","","mv_par16",""  				,"","","",""   			,"","","","","","","","","","","")
	PutSx1(cPerg,"17","Da Dt. Emissao:"			,"","","mv_ch17","D",08,0,0,"G","",""		,"","","mv_par17",""   				,"","","",""   			,"","","","","","","","","","","")
	PutSx1(cPerg,"18","Ate a Dt. Emis:"			,"","","mv_ch18","D",08,0,0,"G","",""		,"","","mv_par18",""   				,"","","",""   			,"","","","","","","","","","","")
	PutSx1(cPerg,"19","Do bordero:"				,"","","mv_ch19","C",06,0,0,"G","",""		,"","","mv_par19",""				,"","","",""   			,"","","","","","","","","","","")
	PutSx1(cPerg,"20","Ate o Bordero:"			,"","","mv_ch20","C",06,0,0,"G","",""		,"","","mv_par20",""				,"","","",""			,"","","","","","","","","","","")
	PutSx1(cPerg,"21","Selecionar titulos:"		,"","","mv_ch21","N",01,0,0,"C","",""		,"","","mv_par21","Sim"				,"","","","Não"			,"","","","","","","","","","","")
	PutSx1(cPerg,"22","Gerar Bordero:"			,"","","mv_ch22","N",01,0,0,"C","",""		,"","","mv_par22","Sim"				,"","","","Não"			,"","","","","","","","","","","")
Return

Static Function VerParam(mensagem)
	Alert(mensagem)
	U_BOLETOACTVS()
Return

//Busca um bordero com a data atual que no tenha sido transferido
Static Function BuscaBorde()

	Local cRet	:= ""
	Local cQuery:= ""
	Local Temp
	Local cIniBord := "A00001"

	cQuery += "Select EA_NUMBOR From "	+ RetSqlName("SEA")	+ " As SEA "
	cQuery += "Where SEA.EA_AGEDEP = '"	+ _MV_PAR08 		+ "' "
	cQuery += "And SEA.EA_NUMCON = '" 	+ _MV_PAR09 		+ "' "
	cQuery += "And SEA.EA_PORTADO = '" 	+ _MV_PAR07 		+ "' "
	cQuery += "And SEA.EA_SUBCTA = '" 	+ _MV_PAR10 		+ "' "
	cQuery += "And SEA.EA_FILIAL = '" 	+ xFilial("SEA") 	+ "' "
	cQuery += "And SEA.EA_DATABOR = '" 	+ dToS(dDataBase) 	+ "' "
	cQuery += "And SEA.EA_TRANSF = '' "
	cQuery += "And SEA.EA_CART = 'R' "
	//	cQuery += "And SEA.EA_NUMBOR >= '"+cIniBord+"' "
	cQuery += "And SEA.D_E_L_E_T_ = '' "

	TCQUERY cQuery NEW ALIAS (Temp:=GetNextAlias())

	While (Temp)->(!EoF())
		cRet := (Temp)->EA_NUMBOR
		(Temp)->(DbSkip())
	EndDo

	(Temp)->(DbCloseArea())

Return cRet

// ** funo para realizar o desconto de impostos corretamente ** //
Static Function sfSldImp(mvSaldo, mvIrrf, mvCsll, mvCofins, mvPis, mvIss)

	local _nRet := 0

	_nRet := mvSaldo - mvIrrf - mvCsll - mvCofins - mvPis // Alterado Geovani 12/01/17: Retirado - mvIss

Return _nRet




Static FUNCTION Z_DVBCO(_cBco,_char2)
	do case
	case _cBco=="237"`

		_num3 :=(val(subs(_char2,1,1)) * 2) + (val(subs(_char2,2,1)) * 7)

		_num3 :=_num3 +(val(subs(_char2,3,1)) * 6) + (val(subs(_char2,4,1)) * 5) +;
			(val(subs(_char2,5,1)) * 4) + (val(subs(_char2,6,1)) * 3) +;
			(val(subs(_char2,7,1)) * 2) + (val(subs(_char2,8,1)) * 7)

		_num3:=_num3+  (val(subs(_char2,9,1)) * 6) + (val(subs(_char2,10,1)) * 5) +;
			(val(subs(_char2,11,1)) * 4) + (val(subs(_char2,12,1)) * 3) +;
			(val(subs(_char2,13,1)) * 2)

		_num2  := mod(_num3,11)

		if (_num2 == 0) .or. (_num2 == 1)
			if (_num2 == 0)
				_char2 := "0"
			else
				_char2 := "P"
			endif
		else
			_num4  := 11 - _num2
			_char2 := str(_num4,1)
		endif


	case _cBco=="001"  //  && P/ BANCO DO BRASIL
		_num3 := (val(subs(_char2,1,1)) * 7) +;
			(val(subs(_char2,2,1)) * 8) + (val(subs(_char2,3,1)) * 9) +;
			(val(subs(_char2,4,1)) * 2) + (val(subs(_char2,5,1)) * 3) +;
			(val(subs(_char2,6,1)) * 4) + (val(subs(_char2,7,1)) * 5)
		_num3:=_num3+  (val(subs(_char2,8,1)) * 6) + (val(subs(_char2,9,1)) * 7) +;
			(val(subs(_char2,10,1)) * 8) + (val(subs(_char2,11,1)) * 9)
		_num2  := mod(_num3,11)
		if _num2==10
			_char2:="X"
		else
			_char2:=str(_num2,1)
		endif
	case _cBco=="041"    && P/ BANRISUL
		_num3 := (val(subs(_char2,1,1)) * 1) - iif(val(subs(_char2,1,1)) * 1 >9,9,0) +;
			(val(subs(_char2,2,1)) * 2) - iif(val(subs(_char2,2,1)) * 2 >9,9,0) +;
			(val(subs(_char2,3,1)) * 1) - iif(val(subs(_char2,3,1)) * 1 >9,9,0) +;
			(val(subs(_char2,4,1)) * 2) - iif(val(subs(_char2,4,1)) * 2 >9,9,0) +;
			(val(subs(_char2,5,1)) * 1) - iif(val(subs(_char2,5,1)) * 1 >9,9,0)
		_num3:=_num3+ (val(subs(_char2,6,1)) * 2) - iif(val(subs(_char2,6,1)) * 2 >9,9,0) +;
			(val(subs(_char2,7,1)) * 1) - iif(val(subs(_char2,7,1)) * 1 >9,9,0) +;
			(val(subs(_char2,8,1)) * 2) - iif(val(subs(_char2,8,1)) * 2 >9,9,0)
		if _num3<10
			_num2:=_num3
		else
			_num2 := mod(_num3,10)
		endif
		if _num2 == 0
			_num4 := 0
		else
			_num4 := 10 - _num2
		endif
		_char2 := _char2+str(_num4,1)
		_num3 := (val(subs(_char2,1,1)) * 4) +;
			(val(subs(_char2,2,1)) * 3) + (val(subs(_char2,3,1)) * 2) +;
			(val(subs(_char2,4,1)) * 7) + (val(subs(_char2,5,1)) * 6) +;
			(val(subs(_char2,6,1)) * 5) + (val(subs(_char2,7,1)) * 4) +;
			(val(subs(_char2,8,1)) * 3) + (val(subs(_char2,9,1)) * 2)
		if _num3<11
			_num2:=_num3
		else
			_num2 := mod(_num3,11)
		endif
		if _num2 == 1
			IF VAL(RIGHT(_CHAR2,1))+1==10
				_CHAR2:=LEFT(_CHAR2,8)+"0"
			ELSE
				_CHAR2:=LEFT(_CHAR2,8)+STR(VAL(RIGHT(_CHAR2,1))+1,1)
			ENDIF
			_num3 := (val(subs(_char2,1,1)) * 4) +;
				(val(subs(_char2,2,1)) * 3) + (val(subs(_char2,3,1)) * 2) +;
				(val(subs(_char2,4,1)) * 7) + (val(subs(_char2,5,1)) * 6) +;
				(val(subs(_char2,6,1)) * 5) + (val(subs(_char2,7,1)) * 4) +;
				(val(subs(_char2,8,1)) * 3) + (val(subs(_char2,9,1)) * 2)
			if _num3<11
				_num2:=_num3
			else
				_num2 := mod(_num3,11)
			endif
		endif
		if _num2 == 0
			_num4 := 0
		else
			_num4 := 11 - _num2
		endif
		_char2 := right(_char2,1)+str(_num4,1)

	case _cBco=="399"  && P/ HSBC Bamerindus
		_num3 := (val(subs(_char2,1,1)) * 5) +;
			(val(subs(_char2,2,1)) * 4) + (val(subs(_char2,3,1)) * 3) +;
			(val(subs(_char2,4,1)) * 2) + (val(subs(_char2,5,1)) * 7) +;
			(val(subs(_char2,6,1)) * 6) + (val(subs(_char2,7,1)) * 5)
		_num3:=_num3+  (val(subs(_char2,8,1)) * 4) + (val(subs(_char2,9,1)) * 3) +;
			(val(subs(_char2,10,1)) * 2)
		_num2  := Mod(_num3,11)
		if _num2==0 .or. _num2==1
			_char2:="0"
		else
			_char2:=str(11-_num2,1)
		endif
	case _cBco=="033"  && Santander


		_num3 := (val(subs(_char2,01,1)) * 5) +;
			(val(subs(_char2,02,1)) * 4) +;
			(val(subs(_char2,03,1)) * 3) +;
			(val(subs(_char2,04,1)) * 2) +;
			(val(subs(_char2,05,1)) * 9) +;
			(val(subs(_char2,06,1)) * 8) +;
			(val(subs(_char2,07,1)) * 7) +;
			(val(subs(_char2,08,1)) * 6) +;
			(val(subs(_char2,09,1)) * 5)
		_num3:=_num3+(val(subs(_char2,10,1)) * 4) +;
			(val(subs(_char2,11,1)) * 3) +;
			(val(subs(_char2,12,1)) * 2)
		_num2 := mod(_num3,11)
		if _num2 == 0
			_num4 := 0
		else
			_num4 := 11 - _num2
		endif
		if _num2 == 1
			_num4 := 0
		endif
		_char2 := str(_num4,1)


	case _cBco=="748"  && P/ BANCO SiCREDI
		/*_num3 := (val(subs(_char2,01,1)) * 9) +;
			(val(subs(_char2,02,1)) * 8) +;
			(val(subs(_char2,03,1)) * 7) +;
			(val(subs(_char2,04,1)) * 6) +;
			(val(subs(_char2,05,1)) * 5) +;
			(val(subs(_char2,06,1)) * 4) +;
			(val(subs(_char2,07,1)) * 3) +;
			(val(subs(_char2,08,1)) * 2) + 138//176 + 9
		*/

		_num3 := (val(subs(_char2,01,1)) * 4) +;
			(val(subs(_char2,02,1)) * 3) +;
			(val(subs(_char2,03,1)) * 2) +;
			(val(subs(_char2,04,1)) * 9) +;
			(val(subs(_char2,05,1)) * 8) +;
			(val(subs(_char2,06,1)) * 7) +;
			(val(subs(_char2,07,1)) * 6) +;
			(val(subs(_char2,08,1)) * 5) +;
			(val(subs(_char2,09,1)) * 4) +;
			(val(subs(_char2,10,1)) * 3) +;
			(val(subs(_char2,11,1)) * 2) +;
			(val(subs(_char2,12,1)) * 9) +;
			(val(subs(_char2,13,1)) * 8) +;
			(val(subs(_char2,14,1)) * 7) +;
			(val(subs(_char2,15,1)) * 6) +;
			(val(subs(_char2,16,1)) * 5) +;
			(val(subs(_char2,17,1)) * 4) +;
			(val(subs(_char2,18,1)) * 3) +;
			(val(subs(_char2,19,1)) * 2)

		_num2 := int(_num3/11)

		_num2 := _num2 * 11

		_num2 := _num3 - _num2

		if _num2 == 0
			_num4 := 0
		else
			_num4 := 11 - _num2
		endif
		if _num4 == 10 .OR. _num4 == 11
			_num4 := 0
		endif

		_char2 := str(_num4,1)
	case _cBco== "707"

		_num3 :=				iif((val(subs(_char2,01,1)) * 2)<9,(val(subs(_char2,01,1)) * 2),val(substr(str((val(subs(_char2,01,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,01,1)) * 2),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,02,1)) * 1)<9,(val(subs(_char2,02,1)) * 1),val(substr(str((val(subs(_char2,02,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,02,1)) * 1),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,03,1)) * 2)<9,(val(subs(_char2,03,1)) * 2),val(substr(str((val(subs(_char2,03,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,03,1)) * 2),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,04,1)) * 1)<9,(val(subs(_char2,04,1)) * 1),val(substr(str((val(subs(_char2,04,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,04,1)) * 1),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,05,1)) * 2)<9,(val(subs(_char2,05,1)) * 2),val(substr(str((val(subs(_char2,05,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,05,1)) * 2),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,06,1)) * 1)<9,(val(subs(_char2,06,1)) * 1),val(substr(str((val(subs(_char2,06,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,06,1)) * 1),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,07,1)) * 2)<9,(val(subs(_char2,07,1)) * 2),val(substr(str((val(subs(_char2,07,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,07,1)) * 2),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,08,1)) * 1)<9,(val(subs(_char2,08,1)) * 1),val(substr(str((val(subs(_char2,08,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,08,1)) * 1),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,09,1)) * 2)<9,(val(subs(_char2,09,1)) * 2),val(substr(str((val(subs(_char2,09,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,09,1)) * 2),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,10,1)) * 1)<9,(val(subs(_char2,10,1)) * 1),val(substr(str((val(subs(_char2,10,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,10,1)) * 1),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,11,1)) * 2)<9,(val(subs(_char2,11,1)) * 2),val(substr(str((val(subs(_char2,11,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,11,1)) * 2),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,12,1)) * 1)<9,(val(subs(_char2,12,1)) * 1),val(substr(str((val(subs(_char2,12,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,12,1)) * 1),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,13,1)) * 2)<9,(val(subs(_char2,13,1)) * 2),val(substr(str((val(subs(_char2,13,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,13,1)) * 2),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,14,1)) * 1)<9,(val(subs(_char2,14,1)) * 1),val(substr(str((val(subs(_char2,14,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,14,1)) * 1),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,15,1)) * 2)<9,(val(subs(_char2,15,1)) * 2),val(substr(str((val(subs(_char2,15,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,15,1)) * 2),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,16,1)) * 1)<9,(val(subs(_char2,16,1)) * 1),val(substr(str((val(subs(_char2,16,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,16,1)) * 1),2,0),2,1)))
		_num3 :=  _num3+		iif((val(subs(_char2,17,1)) * 2)<9,(val(subs(_char2,17,1)) * 2),val(substr(str((val(subs(_char2,17,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,17,1)) * 2),2,0),2,1)))

		_num2  := (_num3/10)
		_num4  := (_num2-int(_num2))*10

		_num2 := mod(_num3,10)

		if _num4==0
			_char2 := "0"
		else
			_char2 := STR(10-_num4,1)
		endif

	case _cBco=="341"  // && P/ ITAU

		_num3 :=  iif((val(subs(_char2,01,1)) * 1)<9,(val(subs(_char2,01,1)) * 1),val(substr(str((val(subs(_char2,01,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,01,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,02,1)) * 2)<9,(val(subs(_char2,02,1)) * 2),val(substr(str((val(subs(_char2,02,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,02,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,03,1)) * 1)<9,(val(subs(_char2,03,1)) * 1),val(substr(str((val(subs(_char2,03,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,03,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,04,1)) * 2)<9,(val(subs(_char2,04,1)) * 2),val(substr(str((val(subs(_char2,04,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,04,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,05,1)) * 1)<9,(val(subs(_char2,05,1)) * 1),val(substr(str((val(subs(_char2,05,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,05,1)) * 1),2,0),2,1)))

		_num3 :=  _num3+iif((val(subs(_char2,06,1)) * 2)<9,(val(subs(_char2,06,1)) * 2),val(substr(str((val(subs(_char2,06,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,06,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,07,1)) * 1)<9,(val(subs(_char2,07,1)) * 1),val(substr(str((val(subs(_char2,07,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,07,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,08,1)) * 2)<9,(val(subs(_char2,08,1)) * 2),val(substr(str((val(subs(_char2,08,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,08,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,09,1)) * 1)<9,(val(subs(_char2,09,1)) * 1),val(substr(str((val(subs(_char2,09,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,09,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,10,1)) * 2)<9,(val(subs(_char2,10,1)) * 2),val(substr(str((val(subs(_char2,10,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,10,1)) * 2),2,0),2,1)))

		_num3 :=  _num3+iif((val(subs(_char2,11,1)) * 1)<9,(val(subs(_char2,11,1)) * 1),val(substr(str((val(subs(_char2,11,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,11,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,12,1)) * 2)<9,(val(subs(_char2,12,1)) * 2),val(substr(str((val(subs(_char2,12,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,12,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,13,1)) * 1)<9,(val(subs(_char2,13,1)) * 1),val(substr(str((val(subs(_char2,13,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,13,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,14,1)) * 2)<9,(val(subs(_char2,14,1)) * 2),val(substr(str((val(subs(_char2,14,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,14,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,15,1)) * 1)<9,(val(subs(_char2,15,1)) * 1),val(substr(str((val(subs(_char2,15,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,15,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,16,1)) * 2)<9,(val(subs(_char2,16,1)) * 2),val(substr(str((val(subs(_char2,16,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,16,1)) * 2),2,0),2,1)))

		_num3 :=  _num3+iif((val(subs(_char2,17,1)) * 1)<9,(val(subs(_char2,17,1)) * 1),val(substr(str((val(subs(_char2,17,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,17,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,18,1)) * 2)<9,(val(subs(_char2,18,1)) * 2),val(substr(str((val(subs(_char2,18,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,18,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,19,1)) * 1)<9,(val(subs(_char2,19,1)) * 1),val(substr(str((val(subs(_char2,19,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,19,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,20,1)) * 2)<9,(val(subs(_char2,20,1)) * 2),val(substr(str((val(subs(_char2,20,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,20,1)) * 2),2,0),2,1)))

		_num2  := (_num3/10)
		_num4  := (_num2-int(_num2))*10
		if _num4==0
			_char2 := "0"
		else
			_char2 := STR(10-_num4,1)
		endif

	case _cBco == '104'
		if SEE->EE_POSCONV != '2'
			_num3 := (val(subs(_char2,01,1)) * 3) + (val(subs(_char2,02,1)) * 2) +;
				(val(subs(_char2,03,1)) * 9) + (val(subs(_char2,04,1)) * 8) +;
				(val(subs(_char2,05,1)) * 7) + (val(subs(_char2,06,1)) * 6) +;
				(val(subs(_char2,07,1)) * 5) + (val(subs(_char2,08,1)) * 4) +;
				(val(subs(_char2,09,1)) * 3) + (val(subs(_char2,10,1)) * 2)

			_num2  := (_num3/11)+.09
			_num4  := right(ltrim(str(_num2,12,2)),2)
			_num5  := 11-(val(left(_num4,1)))
			_char2 := iif(_num5<=9,str(_num5,1),str(iif(_num4="00",1,0),1))

		else

			_num3 := modulo11(_char2,"104")

			_char2 := _num3

		endif

	endcase
return(_char2)


// Alltrim(right(left(NossoNum(),9),8)) 

// left(NossoNum(),8)
