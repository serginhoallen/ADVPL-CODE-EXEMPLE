#INCLUDE "Protheus.ch"
#DEFINE CRLF chr(13)+chr(10)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ M241BUT  ³ Autor ³ Jeferson Dambros      ³ Data ³ Set/2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de Entrada para inclusao de botoes de usuario na     ³±±
±±³          ³ barra de  ferramentas da rotina de inclusao em Movimentos  ³±±
±±³          ³ Internos Modelo II.  Eh chamado pela funcao A241Inclui().  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M241BUT()	                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Argos                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function M241BUT()
	Local aArea 	:= GetArea()
	Local aButtons	:= {}
	
	// Detalhando:
	// aButtons := { {x,y,z}}
	// Onde: 
	// x: BITMAP DO BOTAO
	// Y: BLOCO DE CODIGO ASSOCIADO
	// z: HINT DO BOTAO
	Aadd(aButtons , {'CONTAINR',{||U_ARGA010()}, 'Empenho'})

	RestArea(aArea)
	
Return(aButtons)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ARGA010	ºAutor  ³Jeferson Dambros    º Data ³  Set/2012   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Preencher o Acols com os produtos da Ordem de Producao     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Argos                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ARGA010()

	Local aArea := GetArea()
	Local cPerg	:= PadR("ARGA010",Len( SX1->X1_GRUPO ))
	Local aPerg := {}
	Local nN	:= 0

	Private cBMV_PAR01 := ''
	Private cBMV_PAR02 := ''
	Private cBMV_PAR03 := ''
	Private cBMV_PAR04 := ''
	
	//      		1        2         						3       4     	 5  6		7       8    9   	10    			11    			12    			13    			14     	15      16     
	//..  Grupo    Ordem    Perguntas            		Variavel  	Tipo 	Tam Dec  Variavel   GSC  F3  	Def01 			Def02 			Def03			Def04			Def05	Valid 	Picture
	aAdd( aPerg , { "01", "Ordem de Producao De?"		, "mv_ch1",	"C",	11, 0,	"MV_PAR01"	,"G","SC2"	,""				,""				,""				,""				,""		,""		,""} )
	aAdd( aPerg , { "02", "Ordem de Producao Ate?"		, "mv_ch2",	"C",	11, 0,	"MV_PAR02"	,"G","SC2"	,""				,""				,""				,""				,""		,""		,""} )
	aAdd( aPerg , { "03", "Local De?"					, "mv_ch3",	"C",	 2, 0,	"MV_PAR03"	,"G",""		,""				,""				,""				,""				,""		,""		,""} )
	aAdd( aPerg , { "04", "Local Ate?"					, "mv_ch4",	"C",	 2, 0,	"MV_PAR04"	,"G",""		,""				,""				,""				,""				,""		,""		,""} )
	
	dbSelectArea("SX1")
	dbSetOrder(1)
	For nn := 1 to Len( aPerg )
		If !dbSeek(cPerg + aPerg[nn,01] )
			
			RecLock("SX1",.T.)
				Replace ; 
				X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
				X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
				X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
				X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
				X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
				X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
				X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
				X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15],;
				X1_Picture With aPerg[nn,16]
			MsUnlock()
		End
	Next nn                                                      
	
	//tarasconi em 31/10/2013 - bkp parametros MV_PAR..
	cBMV_PAR01 := MV_PAR01 
	cBMV_PAR02 := MV_PAR02
	cBMV_PAR03 := MV_PAR03
	cBMV_PAR04 := MV_PAR04

	//-- Mostra a Pergunta
    If Pergunte(cPerg, .T.)
   		Processa({|| BuscarOP()}, "Aguarde!", "Processando..." ) 
    EndIf

	MV_PAR01 := cBMV_PAR01
	MV_PAR02 := cBMV_PAR02
	MV_PAR03 := cBMV_PAR03
	MV_PAR04 := cBMV_PAR04

	RestArea(aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BuscarOP	ºAutor  ³Jeferson Dambros    º Data ³  Set/2012   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Preencher o Acols com os produtos da Ordem de Producao     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Argos                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BuscarOP() 

	Local cQuery 	:= ""
	Local nRegistro	:= 0
	
	Local nPosProd	:= AScan(aHeader,{|x| AllTrim(x[2]) == "D3_COD"})
	// inserido por Luciano Corrêa em 27/12/12...
	Local nPosDescr	:= AScan(aHeader,{|x| AllTrim(x[2]) == "D3_DESCRI"})
	Local nPosConta	:= AScan(aHeader,{|x| AllTrim(x[2]) == "D3_CONTA"})
	Local nPosUM	:= AScan(aHeader,{|x| AllTrim(x[2]) == "D3_UM"})
	Local nPosQuant	:= AScan(aHeader,{|x| AllTrim(x[2]) == "D3_QUANT"})
	Local nPosOP	:= AScan(aHeader,{|x| AllTrim(x[2]) == "D3_OP"})
	Local nPosLocal	:= AScan(aHeader,{|x| AllTrim(x[2]) == "D3_LOCAL"})
	Local nPosGrupo	:= AScan(aHeader,{|x| AllTrim(x[2]) == "D3_GRUPO"})
	Local nPosLote	:= AScan(aHeader,{|x| AllTrim(x[2]) == "D3_LOTECTL"})
	Local nPosSLote	:= AScan(aHeader,{|x| AllTrim(x[2]) == "D3_NUMLOTE"})
	Local nPosDtLot	:= AScan(aHeader,{|x| AllTrim(x[2]) == "D3_DTVALID"})
	
	cQuery := " SELECT	C2_LOCAL,"				+ CRLF
	cQuery += "			C2_UM,"					+ CRLF
	cQuery += "			C2_GRUPO,"				+ CRLF
	cQuery += "			C2_NUM,"				+ CRLF
	cQuery += "			C2_ITEM,"				+ CRLF
	cQuery += "			C2_SEQUEN,"				+ CRLF
	cQuery += "			D4_COD,"				+ CRLF
	cQuery += "			D4_QUANT,"				+ CRLF
	// incluído por Luciano Corrêa em 27/12/12...
	cQuery += "			D4_LOCAL,"				+ CRLF
	cQuery += "			D4_TRT,"				+ CRLF
	cQuery += "			D4_LOTECTL,"			+ CRLF
	cQuery += "			D4_NUMLOTE,"			+ CRLF 
	cQuery += "			D4_DTVALID"				+ CRLF 
	cQuery += " FROM		" + RetSQLName("SC2") + " SC2"				+ CRLF                
	cQuery += " INNER JOIN 	" + RetSqlName("SD4") + " SD4" 				+ CRLF  
	cQuery += " 		ON 	D4_FILIAL  	= '"+ xFilial("SD4") +"'"		+ CRLF
	cQuery += " 		AND D4_OP		= C2_NUM + C2_ITEM + C2_SEQUEN"	+ CRLF
	cQuery += " WHERE 	SC2.C2_FILIAL	= '"+ xFilial("SC2") +"'"		+ CRLF	 
	cQuery += " 	AND	SC2.C2_NUM + SC2.C2_ITEM + SC2.C2_SEQUEN BETWEEN '"+ MV_PAR01 +"' AND '"+ MV_PAR02 +"'"+ CRLF	 
	cQuery += " 	AND	SC2.D_E_L_E_T_ 	<> '*'" 				+ CRLF  
	// incluído por Luciano Corrêa em 27/12/12...
	cQuery += " 	AND	SD4.D4_COD not like 'MOD%'"				+ CRLF  
	cQuery += " 	AND	SD4.D4_QUANT 	> 0" 					+ CRLF  
    // incluido por Tarasconi em 05.10.2013 
	cQuery += " 	AND	SD4.D4_LOCAL BETWEEN '"+ MV_PAR03 +"' AND '"+ MV_PAR04 +"'"+ CRLF	 
	cQuery += " 	AND	SD4.D_E_L_E_T_ 	<> '*'" 				+ CRLF     
	cQuery += " ORDER BY C2_NUM, C2_ITEM, C2_SEQUEN, D4_COD"	+ CRLF 
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TB1", .F., .T.)
	
	TCSetField("TB1","D4_DTVALID","D",8,0)
	
	Count To nRegistro 
	ProcRegua(nRegistro)

	If nRegistro == 0
		MsgInfo("Verifique os parametros.","ATENCAO!" )
		TB1->( dbCloseArea() )
		Return	
	EndIf    

	TB1->(dbGoTop())
	While TB1->(!EOF())
	
		IncProc()                                   
		
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek( xFilial("SB1") + TB1->D4_COD, .f. )
		
			//Nao pode pegar os produtos do 99 pois eles ja estao la...
			If SB1->B1_LOCPAD == GetMv('MV_LOCPROC')
				dbSelectArea("TB1")
				dbSkip()	
			    Loop
			EndIf 
	
		// comentado por Luciano Corrêa em 27/12/12...
		//If SB1->B1_APROPRI == "I"
		//	dbSelectArea("TB1")
		//	dbSkip()	
		//    Loop
		//EndIf 
	    
	    /* trecho substituído por Luciano Corrêa em 27/12/12...
	    
		//-- Se o codigo do produto nao estiver preenchido, adiciono linha no acols
		If !Empty(aCols[oGet:oBrowse:nAt,nPosProd]) 
			oGet:AddLine()
		EndIf	
		
		aCols[oGet:oBrowse:nAt, nPosProd]	:= TB1->D4_COD  
		// incluído por Luciano Corrêa em 27/12/12...
		aCols[oGet:oBrowse:nAt, nPosDescr] 	:= SB1->B1_DESC
		aCols[oGet:oBrowse:nAt, nPosConta] 	:= SB1->B1_CONTA
		// substituído por Luciano Corrêa em 27/12/12...
		//aCols[oGet:oBrowse:nAt, nPosUM] 	:= TB1->C2_UM
		aCols[oGet:oBrowse:nAt, nPosUM] 	:= SB1->B1_UM
		aCols[oGet:oBrowse:nAt, nPosQuant]	:= TB1->D4_QUANT
		// incluído por Luciano Corrêa em 27/12/12...
		If SB1->B1_APROPRI == "I"
			aCols[oGet:oBrowse:nAt, nPosLocal]	:= SB1->B1_LOCPAD
		Else
			aCols[oGet:oBrowse:nAt, nPosOP]		:= (TB1->C2_NUM + TB1->C2_ITEM + TB1->C2_SEQUEN)
			aCols[oGet:oBrowse:nAt, nPosLocal]	:= TB1->D4_LOCAL
		EndIf
		// substituído por Luciano Corrêa em 27/12/12...
		//aCols[oGet:oBrowse:nAt, nPosLocal]	:= TB1->C2_LOCAL
		//aCols[oGet:oBrowse:nAt, nPosGrupo]	:= TB1->C2_GRUPO
		aCols[oGet:oBrowse:nAt, nPosGrupo]	:= SB1->B1_GRUPO
		aCols[oGet:oBrowse:nAt, nPosLote]	:= TB1->D4_LOTECTL
		aCols[oGet:oBrowse:nAt, nPosSLote]	:= TB1->D4_NUMLOTE
		aCols[oGet:oBrowse:nAt, nPosDtLot]	:= TB1->D4_DTVALID
		*/
		
		// Se a primeira linha esta em branco remove a mesma do acols
		If Empty(aCols[1,nPosCod])
			ADEL(aCols,1)
			ASIZE(aCols,Len(aCols)-1)
		EndIf
		// Adiciona item no acols
		AADD(aCols,Array(Len(aHeader)+1))
		// Preenche conteudo do acols
		For nx:=1 to Len(aHeader)
			cCampo:=Alltrim(aHeader[nx,2])
			If IsHeadRec(cCampo)
				aCols[Len(aCols)][nx] := 0
			ElseIf IsHeadAlias(cCampo)
				aCols[Len(aCols)][nx] := "SD3"			
			Else
				aCols[Len(aCols)][nx] := CriaVar(cCampo,.F.)
			EndIf
		Next nx
		aCOLS[Len(aCols)][Len(aHeader)+1] := .F.
		// Preenche campos especificos
		
		GDFieldPut("D3_COD",TB1->D4_COD,Len(aCols))
		GDFieldPut("D3_DESCRI",SB1->B1_DESC,Len(aCols))
		GDFieldPut("D3_UM",SB1->B1_UM,Len(aCols))
		GDFieldPut("D3_SEGUM",SB1->B1_SEGUM,Len(aCols))
		GDFieldPut("D3_QUANT",TB1->D4_QUANT,Len(aCols))

		If SB1->B1_APROPRI == "I"
			GDFieldPut("D3_LOCAL",RetFldProd(SB1->B1_COD,"B1_LOCPAD"),Len(aCols))
		Else
			GDFieldPut("D3_OP",(TB1->C2_NUM + TB1->C2_ITEM + TB1->C2_SEQUEN),Len(aCols))
			GDFieldPut("D3_TRT",TB1->D4_TRT,Len(aCols))
			GDFieldPut("D3_LOCAL",TB1->D4_LOCAL,Len(aCols))
		EndIf
		GDFieldPut("D3_CONTA",SB1->B1_CONTA,Len(aCols))
		GDFieldPut("D3_ITEMCTA",SB1->B1_ITEMCC,Len(aCols))
		GDFieldPut("D3_LOTECTL",TB1->D4_LOTECTL,Len(aCols))
		GDFieldPut("D3_NUMLOTE",TB1->D4_NUMLOTE,Len(aCols))
		GDFieldPut("D3_DTVALID",TB1->D4_DTVALID,Len(aCols))
		//	If ! Empty(cTM) .and. SF5->F5_TIPO=="D"
		//		GDFieldPut("D3_LOCALIZ",Space(15),Len(aCols))
		//		GDFieldPut("D3_NUMSERI",Space(20),Len(aCols))
		//	Else
		//		GDFieldPut("D3_LOCALIZ",aEstrutura[i,8],Len(aCols))
		//		GDFieldPut("D3_NUMSERI",aEstrutura[i,9],Len(aCols))
		//	EndIf
		
		// Executa gatilhos e validacoes
		If ExistTrigger("D3_COD")
			RunTrigger(2,Len(aCols),,"D3_COD")
		EndIf
		If ExistTrigger("D3_QUANT")
			RunTrigger(2,Len(aCols),,"D3_QUANT")
		EndIf
		If ExistTrigger("D3_LOCAL")
			RunTrigger(2,Len(aCols),,"D3_LOCAL")
		EndIf
		If ExistTrigger("D3_OP")
			RunTrigger(2,Len(aCols),,"D3_OP")
		EndIf
        
		dbSelectArea("TB1")
		dbSkip()	
	EndDo
	dbSelectArea("TB1")
	dbCloseArea()   
	
	//Atualiza o objeto
	oGet:Refresh()
	
Return
