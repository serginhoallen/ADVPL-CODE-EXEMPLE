////////////////////////////////////////////////////////////////////////////////////////
// Rotina para Inclusáo de Pesquisas
// Autor: Bruno SIlva
// 28/08/2014 
////////////////////////////////////////////////////////////////////////////////////////
   
#include "protheus.ch"
//------------------------- Rotina principal
User Function DW_PESQ()
Private cCadastro := "Manutencao de Pesquisas"
Private aRotina := {}
	AADD( aRotina, {"Pesquisar"  ,"AxPesqui" ,0,1})
	AADD( aRotina, {"Visualizar" ,'U_PmMnt'  ,0,2}) 
	
	AADD( aRotina, {"Incluir"    ,'U_IncPesq' ,0,3})
	
	AADD( aRotina, {"Alterar"    ,'U_PmMnt'  ,0,4})
	AADD( aRotina, {"Excluir"    ,'U_PmMnt'  ,0,5})
	AADD( aRotina, {"Legenda"    ,'U_LegPLMPRD()'  ,0,6})
	                               
	dbSelectArea("ZZD")
	dbSetOrder(1)
	dbGoTop()
   	MBrowse(,,,,"ZZD",,)     
	
   //	mBrowse( ,,,,"ZZD",,,,,,,,,,,,,,)
	
  //	mBrowse(6, 1, 22, 75, "ZZD")
Return

//------------------------- Rotina de inclusão
User Function U_IncPesq( cAlias, nReg, nOpc )
Local oDlg
Local oGet
Local oTPanel1
Local oTPAnel2
Local cCodigo := ZZD->ZZD_COD
Local cDesc := ZZD->ZZD_DESC
Local dDataIni := dDataBase
Local dDataFim := dDataBase    

Private aHeader := {}
Private aCOLS := {}
Private aREG := {}
dbSelectArea( cAlias )
dbSetOrder(1)                                

Mod2aHeader( cAlias )
Mod2aCOLS( cAlias, nReg, nOpc )

DEFINE MSDIALOG oDlg TITLE cCadastro From 8,0 To 28,80 OF oMainWnd
oTPanel1 := TPanel():New(0,0,"",oDlg,NIL,.T.,;
.F.,NIL,NIL,0,16,.T.,.F.)
oTPanel1:Align := CONTROL_ALIGN_TOP
@ 4, 006 SAY "Código:" SIZE 70,7 PIXEL OF oTPanel1
@ 4, 062 SAY "Descricao:" SIZE 70,7 PIXEL OF oTPanel1
@ 4, 166 SAY "Data Inicial:" SIZE 70,7 PIXEL OF oTPanel1
@ 4, 196 SAY "Data Final:" SIZE 70,7 PIXEL OF oTPanel1
@ 3, 026 MSGET cCodigo PICTURE "@!" VALID .T. SIZE 030,7 PIXEL OF oTPanel1
@ 3, 080 MSGET cDesc When .F. SIZE 78,7 PIXEL OF oTPanel1
@ 3, 192 MSGET dDataIni PICTURE "99/99/99" SIZE 40,7 PIXEL OF oTPanel1 
@ 3, 200 MSGET dDataFim PICTURE "99/99/99" SIZE 40,7 PIXEL OF oTPanel1 
oTPanel2 := TPanel():New(0,0,"",oDlg,NIL,.T.,.F.,NIL,NIL,0,16,.T.,.F.)
oTPanel2:Align := CONTROL_ALIGN_BOTTOM
oGet := MSGetDados():New(0,0,0,0,nOpc,"U_Mod2LOk()",".T.","+ZA3_ITEM",.T.)
oGet:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{|| IIF(U_ZZDTOk(cCodigo,cDesc,dDataIni,dDataFim), Mod2GrvI(),( oDlg:End(), NIL ) )},{|| oDlg:End() })
Return

//------------------------- Rotina de Visualização, Alteração e Exclusão
User Function PMMnt( cAlias, nReg, nOpc )
Local oDlg
Local oGet
Local oTPanel1
Local oTPAnel2
Local cDoc := Space(Len(SHC->HC_DOC))
Private aHeader := {}
Private aCOLS := {}
Private aREG := {}
	dbSelectArea( cAlias )
	dbGoTo( nReg )
	cDoc := SHC->HC_DOC
	PMaHeader( cAlias )
	PMaCOLS( cAlias, nReg, nOpc )
	DEFINE MSDIALOG oDlg TITLE cCadastro From 8,0 To 40,130 OF oMainWnd
	oTPanel1 := TPanel():New(0,0,"",oDlg,NIL,.T.,.F.,NIL,NIL,0,16,.T.,.F.)
	oTPanel1:Align := CONTROL_ALIGN_TOP
	@ 4, 062 SAY "Docto:" SIZE 70,7 PIXEL OF oTPanel1
	@ 3, 080 MSGET cDoc When .F. SIZE 50,7 PIXEL OF oTPanel1
	oTPanel2 := TPanel():New(0,0,"",oDlg,NIL,.T.,.F.,NIL,NIL,0,16,.T.,.F.)
	oTPanel2:Align := CONTROL_ALIGN_BOTTOM
	If nOpc == 4		
		//array com campos que podem ser alterados
		aAlter:={"HC_PRODUTO","HC_QUANT","HC_DATA"}
		oGet := MSGetDados():New(0,0,0,0,nOpc,"U_PMLOk()",".T.","+HC_ITEM",.T.,aAlter,,, )
		//MSGetDados():oBrowse:nFreeze     := 1
	Else
		oGet := MSGetDados():New(0,0,0,0,nOpc)
	Endif
	oGet:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	ACTIVATE MSDIALOG oDlg CENTER ON INIT ;
	EnchoiceBar(oDlg,{|| ( IIF(U_PMTOk(cDoc), IIF( nOpc==4, IIf(PMGrvA(cDoc),oDlg:End(),),IIF( nOpc==5, IIf(PMGrvE(cDoc),oDlg:End(),), oDlg:End() )  ),Nil ), ) },{|| oDlg:End() })
	//IIf(PVGrvA(),oDlg:End(),)
Return

//------------------------- Montagem do array aHeader
Static Function Mod2aHeader( cAlias )
Local aArea := GetArea()
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek( cAlias )
While !EOF() .And. X3_ARQUIVO == cAlias
	If X3Uso(X3_USADO) .And. cNivel >= X3_NIVEL
		AADD( aHeader, { Trim( X3Titulo() ),;
		X3_CAMPO,;
		X3_PICTURE,;
		X3_TAMANHO,;
		X3_DECIMAL,;
		X3_VALID,;
		X3_USADO,;
		X3_TIPO,;
		X3_ARQUIVO,;
		X3_CONTEXT})
	Endif
	dbSkip()
End
RestArea(aArea)
Return

//------------------------- Montagem do array aCols
Static Function PMaCOLS( cAlias, nReg, nOpc )
Local aArea := GetArea()
Local cChave := ZZD->ZZD_COD
Local nI := 0
If nOpc <> 3
	dbSelectArea( cAlias )
	dbSetOrder(1)
	dbSeek( xFilial( cAlias ) + cChave )
	While !EOF() .And. ZZD->( ZZD_FILIAL + HC_COD ) == xFilial( cAlias ) + cChave
		AADD( aREG, ZZD->( RecNo() ) )
		AADD( aCOLS, Array( Len( aHeader ) + 1 ) )
		For nI := 1 To Len( aHeader )
			If aHeader[nI,10] == "V"
				aCOLS[Len(aCOLS),nI] := CriaVar(aHeader[nI,2],.T.)
			Else
				aCOLS[Len(aCOLS),nI] := FieldGet(FieldPos(aHeader[nI,2]))
			Endif
		Next nI
		aCOLS[Len(aCOLS),Len(aHeader)+1] := .F.
		dbSkip()
	End
Else
	AADD( aCOLS, Array( Len( aHeader ) + 1 ) )
	For nI := 1 To Len( aHeader )
		aCOLS[1, nI] := CriaVar( aHeader[nI, 2], .T. )
	Next nI
	//If Len(aCOLS) > 0 
	 //	aCOLS[1, GdFieldPos("HC_ITEM")] := "01"
	  //	aCOLS[1, Len( aHeader )+1 ] := .F.
	//EndIf 
Endif
Restarea( aArea )
Return

//------------------ Efetivação da inclusão
Static Function Mod2GrvI()
Local aArea := GetArea()
Local nI := 0
Local nX := 0
dbSelectArea("ZZD")
dbSetOrder(1)
For nI := 1 To Len( aCOLS )
	If ! aCOLS[nI,Len(aHeader)+1]
	RecLock("ZZD",.T.)
		ZZD->ZZD_FILIAL := xFilial("ZZD")
		ZZD->ZZD_CODIGO := cCodigo
		ZZD->ZZD_DATA := dData
	For nX := 1 To Len( aHeader )
		FieldPut( FieldPos( aHeader[nX, 2] ), aCOLS[nI, nX] )
	Next nX
MsUnLock()
Endif
Next nI
RestArea(aArea)
Return

//------------------ Efetivação da alteração, exclusao, inclusão
Static Function PMGrvA(_cDoc)
Local aArea := GetArea()
Local nI := 0

// EXECAUTO ALTERACAO
Begin TRANSACTION
For nI := 1 To Len( aCOLS )
	
	If GDDeleted(nI)
		///Validação para saber se o regitro exite na tabela antes de excluir
		dbSelectArea("SHC")
		dbSetOrder(4)
		dbSeek( xFilial("SHC") + _cDoc + aCOLS[nI, GdFieldPos("HC_ITEM")] )	
		If Found()		
			if Reclock("SHC", .F.)
				dbDelete() // deleta	
				MSGALert(_cDoc + " - "+ aCOLS[nI, GdFieldPos("HC_ITEM")] + " foi deletado.")
				msunlock()
			Endif			  
		Endif  	   	   			
	Else
		dbSelectArea("SHC")
		dbSetOrder(4)
		dbSeek( xFilial("SHC") + _cDoc + aCOLS[nI, GdFieldPos("HC_ITEM")] )		
		If !Found()
			//Incluir
			dbSelectArea("SHC")
			if Reclock("SHC", .T.)
				SHC->HC_FILIAL  := xFilial('SHC')
				SHC->HC_ITEM    := aCOLS[nI, GdFieldPos("HC_ITEM")]
				SHC->HC_PRODUTO := aCOLS[nI, GdFieldPos("HC_PRODUTO")]
				SHC->HC_DOC     := _cDoc
				SHC->HC_QUANT   := aCOLS[nI, GdFieldPos("HC_QUANT")]
				SHC->HC_DATA    := aCOLS[nI, GdFieldPos("HC_DATA")]	
				//MSGALert(_cDoc + " - "+ aCOLS[nI, GdFieldPos("HC_ITEM")] + " foi incuído.")		
				MsUnlock()
			EndIf			 	
		Else
			//Alterar	
			dbSelectArea("SHC")
			If Reclock("SHC", .F.)			
				//Verifica se ouve alteração no produto
				If SHC->HC_PRODUTO <> aCOLS[nI, GdFieldPos("HC_PRODUTO")]
					MSGALert("Não é possível alterar do campo produto no item "+ aCOLS[nI, GdFieldPos("HC_ITEM")]+". Delete a linha e crie outra.",cCadastro)
				EndIf			
				SHC->HC_QUANT   := aCOLS[nI, GdFieldPos("HC_QUANT")]
				SHC->HC_DATA    := aCOLS[nI, GdFieldPos("HC_DATA")]	
				//MSGALert(_cDoc + " - "+ aCOLS[nI, GdFieldPos("HC_ITEM")] + " foi alterado.")		
				MsUnlock()
			EndIf			
		EndIf
	EndIf	
Next nI
End TRANSACTION

RestArea(aArea)

Return .t.

//------------------ Efetivação da exclusão
Static Function PMGrvE(_cDoc)
Local aArea := GetArea()
Local nI := 0

If !MsgYesNo("Tem certeza que deseja confirmar a exclusao?", cCadastro)
	Return .t.
Endif
// EXCLUSAO
Begin TRANSACTION
For nI := 1 To Len( aCOLS )
	If ! aCOLS[nI,Len(aHeader)+1]
		//Validação para saber se não exite o registro
		dbSelectArea("SHC")
		dbSetOrder(4)
		dbSeek( xFilial("SHC") + _cDoc + aCOLS[nI, GdFieldPos("HC_ITEM")] )	
		If Found()				
			dbSelectArea("SHC")
			If Reclock("SHC", .F.)
				dbDelete()			
				MsUnlock()
				//MSGALert(_cDoc + " - "+ aCOLS[nI, GdFieldPos("HC_ITEM")] + " foi deletado.")
			EndIf
		Else 
			MsgAlert("O documento "+alltrim(_cDoc)+" não foi encontrado.", cCadastro)		
		Endif
	Endif
Next nI
End TRANSACTION
RestArea(aArea)
Return .T.


//------------------ Rotina para validar a linha de dados.

User Function PMLOk()
Local lRet := .T.
Local cMensagem := "Preencher campos obrigatórios."
If !aCOLS[n, Len(aHeader)+1]
	If Empty(aCOLS[n,GdFieldPos("HC_PRODUTO")]) .OR. Empty(aCOLS[n,GdFieldPos("HC_DATA")]) .OR. Empty(aCOLS[n,GdFieldPos("HC_QUANT")])
		MsgAlert(cMensagem,cCadastro)
		lRet := .F.
	Endif
Endif
Return( lRet )


//------------------ Rotina para validar TODAS AS linha
User Function ZZDTOk(_cCod,cDesc,dDtIni,dDtFim)
Local lRet := .T.
Local nI := 0
Local cMensagem := "Faltam informações a serem preenchidas, revise as linhas digitadas."
Local cDoc:= ""
Local cProd := ""
Local nCont := 0

If Empty(_cCod)
	MsgAlert("Preencha o campo Codigo.")
	Return .F.
Endif

For nI := 1 To Len( aCOLS )
	If aCOLS[nI, Len(aHeader)+1]
		Loop
	Endif
	If !aCOLS[nI, Len(aHeader)+1]
		If Empty(aCOLS[n,GdFieldPos("ZZD_COD")]) .OR. Empty(aCOLS[n,GdFieldPos("ZZD_DESC")]) .OR. Empty(aCOLS[n,GdFieldPos("HC_QUANT")])  
			MsgAlert(cMensagem,cCadastro)
			lRet := .F.
			Exit
		Endif						
	Endif
Next nI
Return( lRet )          


//LEGENDA
User Function LegPLMPRD()  
Local aLeg  := {	{ "ENABLE" ,'Executado'}, { "DISABLE",'Aguardando Execução' }}	

BrwLegenda(cCadastro,"Legenda",aLeg)
Return(.T.)