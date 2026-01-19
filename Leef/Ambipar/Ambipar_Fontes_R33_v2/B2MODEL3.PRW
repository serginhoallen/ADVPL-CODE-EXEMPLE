#Include "Protheus.ch"

/*
* Funcao			: B2MODEL3 
* Autor				: DANIEL TORNISIELO
* Data				: 26/06/2018
* Descrição			: 
* Observacoes		: 
*/ 
User Function B2MODEL3(cTitulo,cAlias,aMyEncho,nOpcE,lVirtual,aAltEnchoice,aButtons,nSizeHeader,aCordEnt)
	Local lRet  := .F. 
	Local nOpca := 0
	Local cSaveMenuh
	Local nReg := (cAlias)->(Recno())
	Local nDlgHeight
	Local nGDHeight
	Local aSize		:= MsAdvSize(,.F.,430)
	Local aObjects 	:= {} 
	Local aPosObj  	:= {} 
	Local aSizeAut 	:= MsAdvSize()
	
	Private Altera:=.t.
	Private Inclui:=.t.
	Private lRefresh:=.t.
	Private aTELA:=Array(0,0)
	Private aGets:=Array(0)
	Private bCampo:={|nCPO|Field(nCPO)}
	Private nPosAnt:=9999
	Private nColAnt:=9999
	Private cSavScrVT
	Private cSavScrVP
	Private cSavScrHT
	Private cSavScrHP
	Private CurLen
	Private nPosAtu:=0
	Private oGetDados
	Private oDlg
	Private oEnchoic

	nOpcE := If(nOpcE==Nil,3,nOpcE)
	lVirtual := Iif(lVirtual==Nil,.F.,lVirtual)
	
	If SetMDIChild()
		oMainWnd:ReadClientCoors()
		nDlgHeight := 500
		nGDHeight  := oMainWnd:nBottom
	Else
		nDlgHeight := 420
		nGDHeight  := 70
	EndIf 

	Aadd( aObjects, { 100, 100, .T., .T. } )
	Aadd( aObjects, { 315,  70, .T., .T. } )
	
	aInfo 		:= { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 
	aPosObj 	:= MsObjSize( aInfo, aObjects, .F. )
	
	Default aCordEnt := {aPosObj[1,1],aPosObj[1,2],aPosObj[2,3],aPosObj[2,4]}
	Default nSizeHeader := 110
	 
	DEFINE MSDIALOG oDlg TITLE cTitulo From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	
		EnChoice(cAlias,nReg,nOpcE,,,,aMyEncho,IIf(Len(aCordEnt) == 0,aPosObj[1],aCordEnt),aAltEnchoice,3,,,,,,lVirtual)
	             
	ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||nOpca:=1, iif(!U_fATudoOk(),nOpca:=0,oDlg:End()) },{|| oDlg:End() },,aButtons))
	    
	lRet := (nOpca==1)
	
Return lRet    

//********************************************************************
//* Função: fATudoOk 
//********************************************************************
User Function fATudoOk()
	Local lRet := .T.
	  
	If lRet
		If Empty(M->A1_CGC)
			Alert("Obrigatório o preenchimento do campo: CPF.")
			lRet := .F.	
		EndIf	
	EndIf	
	
	If lRet
		SA1->(dbSetOrder(3)) 
		If SA1->(dbSeek(xFilial("SA1")+ Padr(M->A1_CGC,TamSX3("A1_CGC")[1]) ))
			Alert("CPF já cadastrado.")
			lRet := .F.		
		EndIf
	EndIf 
	
	If lRet
		SA1->(dbSetOrder(1)) 
		If SA1->(dbSeek(xFilial("SA1") + Padr(SubStr(M->A1_CGC,1,TamSX3("A1_COD")[1]),TamSX3("A1_COD")[1]) + Padr(StrZero(val(SubStr(M->A1_CGC,TamSX3("A1_COD")[1]+1,TamSX3("A1_LOJA")[1])),TamSX3("A1_LOJA")[1]),TamSX3("A1_LOJA")[1])  ))
			Alert("Código/Loja " + Padr(SubStr(M->A1_CGC,1,TamSX3("A1_COD")[1]),TamSX3("A1_COD")[1]) + "/" +  Padr(StrZero(val(SubStr(M->A1_CGC,TamSX3("A1_COD")[1]+1,TamSX3("A1_LOJA")[1])),TamSX3("A1_LOJA")[1]),TamSX3("A1_LOJA")[1]) + " já cadastrado.")
			lRet := .F.		
		EndIf
	EndIf		
	
	If lRet
		If Empty(M->A1_NOME)
			Alert("Obrigatório o preenchimento do campo: Nome.")
			lRet := .F.	
		EndIf	
	EndIf
	
	If lRet
		If Empty(M->A1_END)
			Alert("Obrigatório o preenchimento do campo: Endereço.")
			lRet := .F.	
		EndIf	
	EndIf	
	
	If lRet
		If Empty(M->A1_EST)
			Alert("Obrigatório o preenchimento do campo: Estado.")
			lRet := .F.	
		EndIf	
	EndIf	      
	
	If lRet
		If Empty(M->A1_COD_MUN)
			Alert("Obrigatório o preenchimento do campo: Código do Municipio.")
			lRet := .F.	
		EndIf	
	EndIf
	      
	If lRet
		If Empty(M->A1_MUN)
			Alert("Obrigatório o preenchimento do campo: Municipio.")
			lRet := .F.	
		EndIf	
	EndIf	 

	If lRet
		If Empty(M->A1_BAIRRO)
			Alert("Obrigatório o preenchimento do campo: Bairro.")
			lRet := .F.	
		EndIf	
	EndIf 
	
	If lRet
		If Empty(M->A1_CEP)
			Alert("Obrigatório o preenchimento do campo: CEP.")
			lRet := .F.	
		EndIf	
	EndIf 
	
	If lRet
		If Empty(M->A1_DDD)
			Alert("Obrigatório o preenchimento do campo: DDD.")
			lRet := .F.	
		EndIf	
	EndIf 
	
	If lRet
		If Empty(M->A1_TEL)
			Alert("Obrigatório o preenchimento do campo: Telefone.")
			lRet := .F.	
		EndIf	
	EndIf
	
	If lRet
		If Empty(M->A1_ENDCOB)
			Alert("Obrigatório o preenchimento do campo: Endereço de Cobrança.")
			lRet := .F.	
		EndIf	
	EndIf
          
	If lRet
		If Empty(M->A1_EMAIL)
			Alert("Obrigatório o preenchimento do campo: E-mail.")
			lRet := .F.	
		EndIf	
	EndIf
    
	If lRet
		If Empty(M->A1_CODSIAF)
			Alert("Obrigatório o preenchimento do campo: Cod.Mun.SIAF.")
			lRet := .F.	
		EndIf	
	EndIf
Return(lRet)