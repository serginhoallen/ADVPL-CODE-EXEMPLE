#include "rwmake.ch" 
#include "topconn.ch"
#INCLUDE "SET.CH"
#INCLUDE "protheus.CH"

User Function VED121() 

	Private bMostra:=.T.

	Alert("Verifique com o Administrador do sistema. ERRO = Rotina desabilitada, utilize a rotina VEDX121!")


///	U_VED121L()

Return  

User Function VED121N()
	
	Private bMostra:=.F.

	Alert("Verifique com o Administrador do sistema. ERRO = Rotina desabilitada, utilize a rotina VEDX121!")
	
///	U_VED121L()


Return


User Function VED121L()

/**********************************************************************************************************************************************************
Data...........: 12.08.2006
Descricao…: PROGRAMA PARA LIBERACAO DE PEDIDOS - CONFERENCIA E LIBERACAO NA EMBALAGEM
***********************************************************************************************************************************************************/
	
	aInt			:= {} 
	aInternos		:= {} 
	aCabec			:= {}	
	private aHeader	:= {}
	private aCols 	:= {}
	aColsPED		:= {}

	cNum 			:= space(06)

	cLocFis			:= space(20)
	cProduto		:= space(16)
	cDescPro   		:= space(100)
	nQtdPed			:= 0.00
	nQtdLib			:= 0.00
	nCliente		:= Space(50)
	cEstado			:= Space(02)
	nTotSep			:= 0.00
	nMax			:= 0
	nMax2			:= 0
	nLinha			:= 0 
	
		
	cNumAux			:= space(06)
	cProdutoAux		:= space(16)
	cDescProAux		:= space(100)
	nQtdPedAux		:= 0.00
	nQtdPendAux		:= 0.00
	nQtdLibAux		:= 0.00
	
	cPedDtIni		:= "" //armazena a data inicio da separacao do pedido
	cProdDtIni		:= ""
	
	Public oNum, oCliente, nQdisp, oCaixa, oPL, cTrCod, cTranspo
	nQdisp := 0.00 
	cEntreg := space (10)


	AADD(aHeader,{ "Sep." 			, "SEP"		, 	"@!"        ,  1, 0, '' , "û", "C", "" } )
	AADD(aHeader,{ "It.Ped." 	, "ITEM"		, "@!"        ,  3, 0, '' , "û", "C", "" } )
	AADD(aHeader,{ "Cód.Produto" 	, "PRODUTO"		, "@!"        ,  15, 0, '' , "û", "C", "" } )
	AADD(aHeader,{ "Loc.Fis." 		, "cLocFis"   	, "@!",20,0,'',"û","C","" } )
	AADD(aHeader,{ "Qtd.Ped." 		, "nQtdPed"   	, "@E 999999.99",10,2,'',"û","N","" } )  	
	AADD(aHeader,{ "Qtd.Pend." 		, "nQtdPend"   	, "@E 999999.99",10,2,'',"û","N","" } )
	AADD(aHeader,{ "Qtd.Lib." 		, "nQtdLib"   	, "@E 999999.99",10,2,'',"û","N","" } )  		
	AADD(aHeader,{ "Desc.Produto" 	, "cDescPro"   	, "@!",100,0,'',"û","C","" } )
	
	
	lpri	:= .T.
	lpris	:= .T.

	@ 000,000 TO 550,800 DIALOG oDialogo TITLE "Liberação de Pedidos - Cód.Barras"
	 
	//CABEÇALHO
	@ 005,005 SAY "Nr. Pedido: " OF oDialogo PIXEL
	@ 004,050 MSGET oNum VAR cNum Picture "@!" Size 55,10  OF oDialogo PIXEL Valid ValidaNumPed(cNum)
	

	@ 005,120 SAY "Cliente: " OF oDialogo PIXEL
	@ 004,145 MSGET oCliente VAR nCliente When .F. Size 130,10 OF oDialogo PIXEL
	
	If bMostra
		@ 005,330 BUTTON "Libera Pedido"	SIZE 55,10 OF oDialogo Pixel Action _Mata410(.F.)
	EndIf
	
   	nMax  := Len(aHeader)
   	nMax2 := Len(aCols)
	@ 020,005 TO 230, 395 MULTILINE DELETE object oPed
	
	@ 235,162 SAY "Total de Itens separados: " OF oDialogo PIXEL
	@ 235,225 MSGET oTotSep VAR nTotSep Picture "@E 99,999.99" When .F. Size 40,10 OF oDialogo PIXEL
	 	
	//@ 215,10  BUTTON "ORD"	        SIZE 30,20 Action ORDE()                        
	@ 235,005 BUTTON "Imp. Packing List"	SIZE 55,15 OF oDialogo Pixel Action ImpPAC()	
	@ 255,005 BUTTON "Imp. Diferencas"		SIZE 55,15 OF oDialogo Pixel Action ImpDIF()
	
	@ 255,200 BUTTON "Separacao"			SIZE 55,15 OF oDialogo Pixel Action MostraSep()		
	@ 255,260 BUTTON "Gravar"				SIZE 55,15 OF oDialogo Pixel Action _Mata410(.T.)
	@ 255,320 BUTTON "Fechar"				SIZE 55,15 OF oDialogo Pixel Action Close(oDialogo)
	
	//@ 215,280 BMPBUTTON TYPE 1 ACTION _Mata410()
	//@ 215,310 BMPBUTTON TYPE 2 ACTION Close(oDialogo)
	
	ACTIVATE DIALOG oDialogo CENTERED

Return

Static Function ValidaNumPed(cNumPed)
	//Função de validação da digitação do nr. do pedido
   
	aCols:={}
	DbSelectArea("SC5")
	DbSetOrder(1)
	
	if DbSeek(xFilial("SC5")+cNumPed)
	
		cQry := "SELECT B1_COD C6_PRODUTO, "
		cQry += "B1_DESC AS DESCPRO, "
		cQry += "B1_LOCFIS AS LOCFIS, "		
		cQry += "C6_QTDVEN AS QTDPED, "
		cQry += "(SELECT SUM(C9_QTDLIB) FROM "+RetSqlName("SC9")+" C9 WHERE C9.D_E_L_E_T_ <> '*' AND C9_PRODUTO = B1_COD AND C9_FILIAL = C6_FILIAL AND " 
		cQry += "C9_PEDIDO = C6_NUM AND C9_ITEM = C6_ITEM AND C9_NFISCAL = '' AND C9_BLCRED = '' AND C9_BLEST <> '') AS QTDPEND, C6_ITEM "
		cQry += "FROM "+RetSqlName("SC6")+" C6, "+RetSqlName("SB1")+" B1 "  
		cQry += "WHERE " 
		cQry += " C6_FILIAL =  '" + xFilial("SC6") + "' " 
		cQry += "AND C6_NUM = '" + cNumPed + "'  "
///		cQry += "C6_PRODUTO = B1_COD AND C6_FILIAL = B1_FILIAL "  /// Correção Fabricio 21/11/2017
		cQry += "AND B1_FILIAL='"+xFilial("SB1")+"' AND B1_COD=C6_PRODUTO  "  
		cQry += "AND C6_BLQ <> 'R' "  
		cQry += "AND (SELECT SUM(C9_QTDLIB) FROM "+RetSqlName("SC9")+" C9 WHERE C9.D_E_L_E_T_ <> '*' AND C9_PRODUTO = B1_COD AND C9_FILIAL = C6_FILIAL AND "
		cQry += "C9_PEDIDO = C6_NUM AND C9_ITEM = C6_ITEM AND C9_NFISCAL = '' AND C9_BLCRED = '' AND C9_BLEST <> '') > 0 "
		cQry += "AND B1.D_E_L_E_T_ <> '*' AND C6.D_E_L_E_T_ <> '*' "  
		cQry += "ORDER BY LOCFIS, C6_ITEM "

		If Select("QRY") <> 0
			dbSelectArea("QRY")
			dbCloseArea("QRY")
		Endif	
	
		TCQUERY cQry NEW ALIAS "QRY"	

		DbSelectArea("QRY")
		DbGotop()
				
		if  EOF()  
		 		MsgBox("Pedido Totalmente Faturado, Bloqueado ou Liberado.","Liberação de Pedidos","INFO")      
		 		dlgRefresh(oDialogo)		
				oPed:Refresh()
		  		Return .F.		  		
		endif    	       
		
		//********************************* NOVO 22/02/2008 *************************************************************
		While QRY->(!EOF())
			aAdd(aCols,{space(01),QRY->C6_ITEM,QRY->C6_PRODUTO,QRY->LOCFIS,QRY->QTDPED,QRY->QTDPEND,0.00,QRY->DESCPRO,.F.})
			DbSelectArea("QRY")
			DbSkip()
		End                 
		aColsPED := aCols
		CarregaPL()
		dlgRefresh(oDialogo)		
		oPed:Refresh()     
		//***************************************************************************************************************
		
	 else //REFERENTE BUSCA EM SC5                                                         
	 
		MsgBox("Pedido não existe na base.","Liberação de Pedidos","INFO") 
		cNum := cNumPed  
		dlgRefresh(oDialogo)		
		oPed:Refresh()
		Return .F.
			
	endif			
	
	DbSelectArea("SC5")
	DbSetOrder(1)
	DbSeek(xFilial("SC5")+cNum)
	cEntreg := SC5->C5_ENTREG
	cTrCod  := SC5->C5_TRANSP
	
	DbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)
		nCliente := SA1->A1_NOME
		cEstado	 := SA1->A1_EST

	DbSelectArea("SA4")
	DbSetOrder(1)
	dbGoTop()
	DbSeek(xFilial("SA4")+cTrCod)
    	cTranspo  := SA4->A4_NREDUZ   

	//** OBTENDO DATA/HORA INICIO DA SEPARACAO DO PEDIDO
	cPedDtIni := DataHoraAtu()
	//*************************************************
Return(.T.)

Static Function _Mata410(bVlQtd)
Local i
  if MSGBOX("Confirma Liberação?","Liberação de Pedidos","YESNO")	
	
	If !bVlQtd .AND. nTotSep > 0
		Alert("Para liberar parcialmente o saldo do pedido utilize a opção de separação e confirme efetuando a gravação da liberação do pedido.")
		Return .F.
	EndIf
	  	
  	If !bVlQtd 
  		if !MSGBOX("Esta rotina irá liberar todo o saldo do pedido. Confirma?","Liberação de Pedidos","YESNO")	
  			Return .F.
  		EndIf
  	EndIf
  
	//gravando C5_FRETE
	/*DbSelectArea("SC5")
	DbSetOrder(1)
	DbSeek(xFilial("SC5")+cNum)
	RecLock("SC5",.F.)
	SC5->C5_FRETE := nFrete
	MsUnlock()
	*/    
	If !bVlQtd 
		cProErr := ""		
		For i:= 1 To Len(aCOls) 
			If !(aCols[i,9])
				dbSelectArea("SB1")
				dbSetOrder(1)
				dbGOTOp()
				DbSeek(xFilial("SB1")+Substr(aCols[i,3],1,15))	  	
		  		// ************* buscando B2_QATU E B2_RESERVA *************
	            nQdisp		:= 0.00	
	            DbSelectArea("SB2")
	  			DbSetOrder(1)
	  			if DbSeek(xFilial("SB2")+SB1->B1_COD+SB1->B1_LOCPAD)
	  				nQdisp 		:= SB2->B2_QATU - SB2->B2_RESERVA
	  			endif	
	  	        If aCols[i,6] > nQdisp
	  	        	cProErr += chr(13)+"* "+AllTrim(SB1->B1_COD) + " - " + AllTRim(SB1->B1_DESC)
				EndIf
	  		EndIf
		Next        
		If !Empty(cProErr)
			MsgBox("Qtde a Liberar dos itens abaixo não disponível em ESTOQUE:"+chr(13)+cProErr,"Liberação de Pedidos","INFO")
			Return .F.
		EndIf
	EndIf
	
    //liberando itens
	for i:=1 to len(aCols)
        
		If bVlQtd
			nQtL:=aCols[i,7]     
		Else
			nQtL:=aCols[i,6]				
		EndIf
		
		

		if !(aCols[i,9]) .And. nQtL > 0 

			aSaldos:={}

			DbSelectArea("SC6")
			DbSetOrder(2)
			DbSeek(xFilial("SC6")+Substr(aCols[i,3],1,15)+cNum)

			dbSelectArea("SC9")
			dbSetorder(1)
			dbseek(xFilial("SC9")+SC6->C6_NUM+SC6->C6_ITEM)   
		
			While SC9->(!EOF()) .And. SC9->C9_FILIAL = SC6->C6_FILIAL .And. SC9->C9_PEDIDO == SC6->C6_NUM .And. SC9->C9_ITEM == SC6->C6_ITEM .And. nQtL > 0
				if Empty(SC9->C9_BLCRED) .and. !Empty(SC9->C9_BLEST)  .And. Empty(SC9->C9_NFISCAL)
					If nQtL >= SC9->C9_QTDLIB					
						a450Grava(1,.F.,.T.,Nil,aSaldos)    
						nQtL-=SC9->C9_QTDLIB 
					Else
						nSldQtd:=SC9->C9_QTDLIB - nQtL
						//RecLock("SC9",.F.)
						//SC9->C9_QTDLIB:=nQtL
						//MsUnlock()	
						//a450Grava(1,.F.,.T.,Nil,aSaldos)     
						Begin Transaction 
							nVlrCred := 0				
							SC9->(A460Estorna(/*lMata410*/,/*lAtuEmp*/,@nVlrCred))
							MaLibDoFat(SC6->(RecNo()),nSldQtd,.T.,.T.,.F.,.T.,.F.,.F.)  
							SC6->(MaLiberOk({SC9->C9_PEDIDO},.F.))	    
							MaLibDoFat(SC6->(RecNo()),nQtL,.T.,.T.,.F.,.F.,.F.,.F.)  
							SC6->(MaLiberOk({SC9->C9_PEDIDO},.F.))	
						End Transaction	    
						nQtL:=0					
					EndIf
				EndIf
				SC9->(dbSkip())
			EndDo								
		endif
	next i   
	
	//Gravando LOG dos tempos da separacao em PRO03
	cQry := "INSERT INTO PRO03 SELECT ZL_PEDIDO, CAST('" + cPedDtIni + "' AS DATETIME), CAST('" + DataHoraAtu() + "' AS DATETIME), "
	cQry += "ZL_PRODUTO, CAST(ZL_DTITEM AS DATETIME), CAST(ZL_DTITEMF AS DATETIME), ZL_QTDLIB, '" + Substr(CUSUARIO,7,11) + "' " 
	cQry += "FROM "+RetSqlName("SZL")
	cQry += " WHERE ZL_FILIAL = '"+xFilial("SZL")+"' AND ZL_PEDIDO = '"+cNum+"' "  
	TCSQLExec(cQry)

	//Deleta SZL	
	cQry:="DELETE FROM "+RetSqlName("SZL")+" WHERE ZL_FILIAL = '"+xFilial("SZL")+"' AND ZL_PEDIDO = '"+cNum+"' "  
	TCSQLExec(cQry)                                              
	
	MsgBox("Produtos Liberados com Sucesso.","Liberacao","INFO")
	Close(oDialogo)
  endif	
	

Return .t.

Static Function ImpDIF() 
	
	dlgRefresh(oDialogo)
	
	cSavCur1:="";cSavRow1:="";cSavCol1:="";cSavCor1:="";cSavScr1:="";CbTxt:=""
	CbCont:="";cabec1:="";cabec2:="";wnrel:=""
	nOrdem:=0
	tamanho:="M"  //M=132 colunas, P=80 colunas, G=220 colunas
	titulo :="LIBERACAO PEDIDOS - DIFERENCAS PEDIDO X LIBERACAO"
	cDesc1 :="Este relatorio emite a relacao dos produtos com diferencas em relacao ao pedidos original"
	cDesc2 :=""
	cDesc3 :=""
	cString:="SC5"
	aReturn:={ "Especial", 1,"Administracao", 1, 2, 1, "",1 }
	nomeprog:="VED121"
	nLastKey:= 0
	

	cbText   := space(10)
	cbCont   := 0                                                                                                                                                                               
	//           		  10		20		  30		40		  50		60		  70		80		  90		100		  110		120		  130
	//           1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	cabec1  :=  "ENTREGA: "+DTOC(cEntreg)+"  -  CLIENTE: "+cEstado+" / "+SubStr(nCliente,1,31)+ "  -  TRANSP: "+ cTranspo
	cabec2	:=  "ITEM   CODIGO               DESCRICAO PRODUTO                      QTD. PED.   QTD. LIB.     DIF.     OBSERVAÇÕES"

	wnrel   := "DF"+cNum
	
	li          := 80
	m_pag		:= 1
	wnrel 		:= SetPrint(cString,wnrel,,titulo,cDesc1,cDesc2,cDesc3,.T.,{},.T.,Tamanho,,.T.)	

	If LastKey() == 27 .or. nLastKey == 27
 		Return
   Endif
        
   SetDefault(aReturn,cString)
        
   If LastKey() == 27 .OR. nLastKey == 27
 		Return
   Endif

	titulo 	:= "DIFERENCAS PEDIDO X LIBERACAO. PEDIDO NR.: " + cNum

	RptStatus({|| ImpDIFRel() })

Return

Static Function ImpDIFRel()
	lin   := 9
	cReg  := space(06)
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho)	
	
	DbSelectArea("SC6")     	
	DbSetOrder(1)               
	DbGotop()
	DbSeek(xFilial("SC6")+cNum)
	
	While !EOF() .AND. SC6->C6_NUM = cNum
		if (BuscaQtdPed(SC6->C6_PRODUTO)-BuscaQtdLibaCols(SC6->C6_PRODUTO)) > 0
			@ lin, 001 PSAY SC6->C6_ITEM
			@ lin, 007 PSAY SC6->C6_PRODUTO  
			@ lin, 022 PSAY Substr(DescSB1(SC6->C6_PRODUTO),1,40) //busca a descricao do produto
			@ lin, 064 PSAY BuscaQtdPed(SC6->C6_PRODUTO)  PICTURE "@E 999,999.99"  //qtd vendida - qtd ja liberada em sc9 - qtd faturada
			@ lin, 073 PSAY BuscaQtdLibaCols(SC6->C6_PRODUTO)  PICTURE "@E 999,999.99" // qtd liberada na operacao corrente
			@ lin, 085 PSAY BuscaQtdPed(SC6->C6_PRODUTO)-BuscaQtdLibaCols(SC6->C6_PRODUTO) PICTURE "@E 999,999.99"  //diferencas
		    @ lin, 099 PSAY "_____________________________"  //observações
		
			DbSelectArea("SB1")
			DbSetOrder(1)		
			lin++             
			if lin > 72
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho)	
				lin := 9				
			endif
		 endif   		 
		DbSelectArea("SC6")
	 	DbSkip()		 
	End
	
	
	Set Device To Screen

	If aReturn[5] == 1
		Set Printer TO
 		dbCommitall()
  		ourspool(wnrel)
	Endif
	MS_FLUSH()	
Return

Static Function DescSB1(produto)
	cDescSB1 := ""
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+produto)
	cDescSB1 := SB1->B1_DESC
Return(cDescSB1)        

Static Function BuscaQtdPed(produto)
	Local i
	nQtd := 0
	For i:=1 to len(aCols)
		if produto == substr(aCols[i,3],1,15)
			nQtd := aCols[i,6]
			exit
		endif
	Next i

Return(nQtd)

Static Function BuscaQtdLibaCols(produto)
	Local i
	nQtd := 0
	For i:=1 to len(aCols)
		if produto == substr(aCols[i,3],1,15)
			nQtd := aCols[i,7]
			exit
		endif
	Next i

Return(nQtd)

//*************************** EXIBE JANELA PARA SEPARACAO DE PEDIDOS ************************************************************
Static function MostraSep()
	
	cCaixa := "01"       
	private aCampos := {}
			
	AADD(aCampos,{ "ZL_PRODUTO" 	, "Produto", ""})
	AADD(aCampos,{ "ZL_CAIXA" 		, "Caixa", ""   	} )
	AADD(aCampos,{ "ZL_QTDLIB", "Qtd.Lib.", "@E 999999.99" } )  	
	AADD(aCampos,{ "ZL_DESC", "Desc.Produto", "" } )           
	
	dbSelectArea("SZL")     
	dbSetOrder(2)
	cMuda:="ZL_PEDIDO == '"+cNum+"'"
	Set Filter To &cMuda      
	dbGotop()
	
	
	@ 000,000 TO 450,750 DIALOG oPL TITLE "Montagem Packing List"	
    // OBJETOS	
	oDescPro 					:= TSAY():Create(oPL)
	oDescPro:cName 				:= "oDescPro"
	oDescPro:cCaption 			:= "descricao produto"
	oDescPro:nLeft 		   		:= 200
	oDescPro:nTop 		   		:= 030
	oDescPro:nWidth 			:= 250
	oDescPro:nHeight 			:= 34
	oDescPro:lShowHint 			:= .F.
	oDescPro:lReadOnly 			:= .F.
	oDescPro:Align 				:= 0
	oDescPro:lVisibleControl 	:= .T.
	oDescPro:lWordWrap 			:= .T.
	oDescPro:lTransparent 		:= .F.	  
	
	oNqtdPed 					:= TSAY():Create(oPL)
	oNqtdPed:cName 				:= "oNqtdPed"
	oNqtdPed:cCaption 			:= "0.00"
	oNqtdPed:nLeft 		   		:= 500
	oNqtdPed:nTop 		   		:= 030
	oNqtdPed:nWidth 			:= 120
	oNqtdPed:nHeight 			:= 34
	oNqtdPed:lShowHint 			:= .F.
	oNqtdPed:lReadOnly 			:= .F.
	oNqtdPed:Align 				:= 0
	oNqtdPed:lVisibleControl 	:= .T.
	oNqtdPed:lWordWrap 			:= .F.
	oNqtdPed:lTransparent 		:= .F.
	
		
	@ 005,003 SAY "Nr. Caixa: " OF oPL PIXEL
	@ 005,035 SAY "Cód.Produto: " OF oPL PIXEL
	@ 005,100 SAY "Desc.Prod." OF oPL PIXEL
	@ 005,250 SAY "Qtd.Pend." OF oPL PIXEL
	@ 005,320 SAY "Qtd.Lib." OF oPL PIXEL

	@ 015,003 MSGET oCaixa VAR cCaixa Picture "@!" Size 25,10  OF oPL PIXEL
	@ 015,035 MSGET oProdutoAux VAR cProdutoAux Picture "@!" Size 60,10 OF oPL PIXEL F3 "SB1" Valid ValidaProduto(cProdutoAux,cNum)
	@ 015,300 MSGET oQtdLibAux VAR nQtdLibAux Picture "@E 99,999.99" Size 55,10 OF oPL PIXEL Valid  ValidaQtdLib()	
	
	@ 040,005 TO 190,350 BROWSE "SZL" object oBrow Fields aCampos     
	@ 200,220 BUTTON "Deletar"	SIZE 55,15 OF oPL Pixel Action DeletarPL()                                   
	@ 200,280 BUTTON "Confirmar"	SIZE 55,15 OF oPL Pixel Action (CarregaPL(),Close(oPL))
	
		
	ACTIVATE DIALOG oPL CENTERED

Return
//*************************** EXIBE JANELA PARA SEPARACAO DE PEDIDOS ************************************************************
      
Static Function DeletarPL()
	
	RecLock("SZL",.F.)
	dbDelete()
	MsUnlock()      

	CarregaPL()      
	SZL->(dbSetOrder(2))
	SZL->(dbGotop())
	dlgRefresh(oPL)    
	oBrow:oBrowse:Refresh()
	oProdutoAux:SetFocus() 	
	dlgRefresh(oDialogo) 
	
Return 

Static Function CarregaPL()
Local i
	//zerando valor liberado para recalculo
	nTotSep := 0
	
	For i:=1 to len(aColsPED) 
		aColsPED[i,1] := ''
		aColsPED[i,7] := 0		
	Next i
		
	For i:=1 to len(aColsPED)   
		dbSelectArea("SZL")
		dbSetOrder(1)             
		dbSeek(xFilial("SZL")+cNum+alltrim(aColsPED[i,3]))
		While SZL->(!EOF()) .And. SZL->ZL_PEDIDO == cNum .and. alltrim(aColsPED[i,3]) == Alltrim(SZL->ZL_PRODUTO)
				aColsPED[i,1] := '*'
				aColsPED[i,7] := aColsPED[i,7] + SZL->ZL_QTDLIB
				SZL->(dbSkip())
		EndDo		
		If aColsPED[i,1] == '*'
			nTotSep ++
		EndIf
	Next i	             
	aCols := aColsPED
	dlgRefresh(oDialogo)
Return


Static Function ValidaQtdLib()     
            
			nQtdSomaPL := SomaPL()                 

			if (!Empty(cProdutoAux) .and. nQtdLibAux > 0)
				if ((nQtdLibAux + nQtdSomaPL) > nQtdPedAux) .OR. ((nQtdLibAux + nQtdSomaPL) > nQdisp)
					MsgBox("Qtde a Liberar maior do que Qtde do PEDIDO - OU Qtde não disponível em ESTOQUE.","Liberação de Pedidos","INFO")
					Return .F.
				  else       
				  	
				  	
				  	RecLock("SZL",.T.)
				  	SZL->ZL_FILIAL  := xFilial("SZL")
				  	SZL->ZL_PEDIDO  := cNum
				  	SZL->ZL_PRODUTO := cProdutoAux
				  	SZL->ZL_QTDLIB  := nQtdLibAux
				  	SZL->ZL_DESC    := POSICIONE("SB1", 1, XFILIAL("SB1")+Substr(cProdutoAux,1,15), "B1_DESC")     
				  	SZL->ZL_CAIXA   := cCaixa   
				  	SZL->ZL_DTITEM  := cProdDtIni
				  	SZL->ZL_DTITEMF := DataHoraAtu()
				  	MsUnlock()
				  	
				endif
				                     			
				//alimentando aColsPE							
				cProdutoAux := space(16)
				nQtdLibAux  := 0        
				oDescPro:cCaption := ""								
				CarregaPL() 
				SZL->(dbSetOrder(2))
				SZL->(dbgotop())
				dlgRefresh(oPL)    
				oBrow:oBrowse:Refresh()
				oProdutoAux:SetFocus() 	
				dlgRefresh(oDialogo)    			
			  else                  
			  	MsgBox("Dados Insuficientes ou Quantidade Zerada. Preencha as informações corretamente.","Liberação de Pedidos","INFO")	
				oProdutoAux:SetFocus()			  	
			endif
Return(.T.)
                                                                                            
Static Function fRefresh()
    dlgRefresh(oDialogo)    		
Return(.T.)    


Static Function ValidaProduto(cProVal,cNumPed)    
Local i
 //VERIFICA SE O PRODUTO EXISTE NO CADASTRO SB1
 if !Empty(ALLTRIM(cProVal))// .and. !(cProVal==space(16))//VALIDA O EXIT DO GET

  	lTemB1  := .F.
	cSeekB1 := ''
	
	//Verificar a existencia do produto pelo codigo EAN primeiro
	cQry := "SELECT B1_COD FROM "+RetSqlName("SB1")+" WHERE B1_FILIAL =  '" + xFilial("SB1") + "' AND B1_YCODEAN = '" +SUBSTR(cProVal,1,15)+ "' "
	If Select("QRY") <> 0
		dbSelectArea("QRY")
		dbCloseArea()
	Endif	
	TCQUERY cQry NEW ALIAS "QRY"	
	DbSelectArea("QRY");DbGotop()
	cSeekB1 := QRY->B1_COD
	dbSelectArea("QRY");dbCloseArea()
	
	if !empty(cSeekB1)
		lTemB1   := .T.
		cProVal := cSeekB1 + space(15-len(alltrim(cSeekB1)))
		cProdutoAux := cSeekB1 + space(16-len(alltrim(cSeekB1)))
		DbSelectArea("SB1"); DbSetOrder(1)
		DbSeek(xFilial("SB1")+SUBSTR(cProVal,1,15))	  	
	else
		DbSelectArea("SB1"); DbSetOrder(1)
		if DbSeek(xFilial("SB1")+SUBSTR(cProVal,1,15))	  	
			lTemB1 := .T.
		endif
	endif
	if !(lTemB1)
		MsgBox("Produto não existe no Cadastro(SB1)","Liberação de Pedidos","INFO")
		Return .F.
	else
		// ************* buscando B2_QATU E B2_RESERVA *************
		nQdisp		:= 0.00	
		DbSelectArea("SB2")
		DbSetOrder(1)
		if DbSeek(xFilial("SB2")+SB1->B1_COD+SB1->B1_LOCPAD)
			nQdisp 		:= SB2->B2_QATU - SB2->B2_RESERVA
		endif
		//************************************************************************
			
		oDescPro:cCaption := SB1->B1_DESC

		DbSelectArea("SC6")
		DbSetOrder(2)
			
		if DbSeek(xFilial("SC6")+SUBSTR(cProVal,1,15)+cNumPed)
			
				//PROCURANDO PELO PRODUTO NO MULTILINE
					  
				/* Crele - 11/09/2012
				dbSelectArea("SZL")
				dbSetOrder(1)
				If dbSeek(xFilial("SZL")+cNum+SUBSTR(cProVal,1,15)+cCaixa)
					MsgBox("Produto já informado para esta CAIXA.","Liberação de Pedidos","INFO")
					Return .F.
				EndIf      
				*/
				
				
				//VERIFICANDO SE EXISTE EM ACOLSPED DA PRIMEIRA JANELA
				lAchou   := .F.
				For i:=1 to len(aColsPED)
					if trim(aColsPED[i,3]) == trim(cProVal)
						lAchou := .T.	
						nLinha := i							
						exit
					endif     			   									  						  	
				Next i           
					
				if !lAchou 
					MsgBox("Produto Totalmente Faturado, Bloqueado ou Liberado para este Pedido.","Liberação de Pedidos","INFO")
					Return .F.
				endif								
						
				// *****************************************************************************************
				// AQUI CONTINUA PARA O PRODUTO QUE AINDA POSSUI SALDO A SER LIBERADO.
				nQtdPedAux := aColsPED[nLinha, 6] 
				oNqtdPed:cCaption := Transform(nQtdPedAux,"@E 9,999.999")				    
			   // ******************** INCLUINDO ITENS NO MULTILINE
		else
				MsgBox("Produto não existe para este Pedido.","Liberação de Pedidos","INFO") 								
				Return .F.    
		endif //dbseek produto  + pedido
	endif

	/*
	DbSelectArea("SB1")
    DbSetOrder(1)
    if !DbSeek(xFilial("SB1")+SUBSTR(cProVal,1,15))//.OR.!DbSeek(xFilial("SB1")+Posicione("SB1",5,substr(cProval,1,15),"B1_CODIGO"))
      		MsgBox("Produto não existe no Cadastro(SB1)","Liberação de Pedidos","INFO")
	  		Return .F.
	else                                                                                          		
            // ************* buscando B2_QATU E B2_RESERVA *************
            nQdisp		:= 0.00	
            DbSelectArea("SB2")
  			DbSetOrder(1)
  			if DbSeek(xFilial("SB2")+SB1->B1_COD+SB1->B1_LOCPAD)
  				nQdisp 		:= SB2->B2_QATU - SB2->B2_RESERVA
  			endif
  			//************************************************************************
			
			oDescPro:cCaption := SB1->B1_DESC

			DbSelectArea("SC6")
			DbSetOrder(2)
			
			if DbSeek(xFilial("SC6")+SUBSTR(cProVal,1,15)+cNumPed)
					
	   		    	//PROCURANDO PELO PRODUTO NO MULTILINE
				 	      
				 	dbSelectArea("SZL")
				 	dbSetOrder(1)
				 	If dbSeek(xFilial("SZL")+cNum+SUBSTR(cProVal,1,15)+cCaixa)
				  		MsgBox("Produto já informado para esta CAIXA.","Liberação de Pedidos","INFO")
						Return .F.
					EndIf      
					
				   	
				   	//VERIFICANDO SE EXISTE EM ACOLSPED DA PRIMEIRA JANELA
				   	lAchou   := .F.
				   	For i:=1 to len(aColsPED)
				   		if trim(aColsPED[i,3]) == trim(cProVal)
							lAchou := .T.	
							nLinha := i							
							exit
					  	endif     			   									  						  	
					Next i           
					
					if !lAchou 
						MsgBox("Produto Totalmente Faturado, Bloqueado ou Liberado para este Pedido.","Liberação de Pedidos","INFO")
						Return .F.
					endif								
						
					// *****************************************************************************************
					// AQUI CONTINUA PARA O PRODUTO QUE AINDA POSSUI SALDO A SER LIBERADO.
					nQtdPedAux := aColsPED[nLinha, 6] 
				    oNqtdPed:cCaption := Transform(nQtdPedAux,"@E 9,999.999")				    
				   // ******************** INCLUINDO ITENS NO MULTILINE
				else
			 		MsgBox("Produto não existe para este Pedido.","Liberação de Pedidos","INFO") 								
			 		Return .F.    
	  		endif //dbseek produto  + pedido
    endif                      
	*/
  endif //IF QUE VALIDA O EXIT DO GET
  cProdDtIni := DataHoraAtu()
Return(.T.)

Static Function SomaPL()
	nSoma := 0
	dbSelectArea("SZL")
	dbSetOrder(1)
	dbGotop()
	While SZL->(!EOF()) 
		If AllTrim(SZL->ZL_PRODUTO) == AllTrim(cProdutoAux)	
			nSoma += SZL->ZL_QTDLIB
		EndIf
		SZL->(dbSkip())
	EndDo
	
Return(nSoma)                        

Static Function ImpPAC

	dlgRefresh(oDialogo)
	
	cSavCur1:="";cSavRow1:="";cSavCol1:="";cSavCor1:="";cSavScr1:="";CbTxt:=""
	CbCont:="";cabec1:="";cabec2:="";cabec3:="";wnrel:=""
	nOrdem:=0
	tamanho:="M"  //M=132 colunas, P=80 colunas, G=220 colunas
	titulo :="LIBERACAO PEDIDOS - DIFERENCAS PEDIDO X LIBERACAO"
	cDesc1 :="Este relatorio emite a relacao dos produtos com diferencas em relacao ao pedidos original"
	CDesc2 :=""
	cDesc3 :=""
	cString:="SC5"
	aReturn:={ "Especial", 1,"Administracao", 1, 2, 1, "",1 }
	nomeprog:="VED121"
	nLastKey:= 0

	cbText   := space(10)
	cbCont   := 0                                                                                                                                                                               
	//			          10		20		  30	   40   	 50		   60		 70 	   80
	//           12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	cabec1	:=  "NR. PALETE    CAIXA      CÓD. PRODUTO            QUANTIDADE     |     NR. PALETE    CAIXA      CÓD. PRODUTO            QUANTIDADE"
	cabec2	:= ""
	wnrel    	:= "PL"+cNum
	
	li          := 80
	m_pag		:= 1
	
	wnrel 		:= SetPrint(cString,wnrel,,titulo,cDesc1,cDesc2,cDesc3,.T.,{},.T.,Tamanho,,.T.)

	If LastKey() == 27 .or. nLastKey == 27
 		Return
   Endif
        
   SetDefault(aReturn,cString)
        
   If LastKey() == 27 .OR. nLastKey == 27
 		Return
   Endif

	titulo 	:= "PACKING LIST (GERAL) PEDIDO NR.: " + cNum

	RptStatus({|| ImpPACRel() })

Return

Static Function ImpPACRel()
	lin   := 8
	cReg  := space(06)
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho)	
	
	dbSelectArea("SZL")
	Set Filter To 
	dbSetOrder(2)
	cCaixaAnt := ""
	bCol2 := .F.
	dbGotop()
	dbSeek(xFilial("SZL")+cNum)
	While SZL->(!EOF()) .And. SZL->ZL_PEDIDO = cNum
		
		If SZL->ZL_CAIXA <> cCaixaAnt
			If bCol2
				lin ++
			EndIf
			bCol2 := .F.
		EndIf
		
		If !bCol2
			@ lin, 015 PSAY SZL->ZL_CAIXA
			@ lin, 025 PSAY SZL->ZL_PRODUTO
			@ lin, 049 PSAY SZL->ZL_QTDLIB PICTURE "@E 999,999.99"
			@ lin, 064 PSAY "|"    
		Else
			@ lin, 085 PSAY SZL->ZL_CAIXA
			@ lin, 095 PSAY SZL->ZL_PRODUTO
			@ lin, 119 PSAY SZL->ZL_QTDLIB PICTURE "@E 999,999.99"
			lin++
		EndIf
		
		bCol2 := !bCol2
				             
		if lin > 72
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho) 
			lin := 8				
		endif
		cCaixaAnt := SZL->ZL_CAIXA
	  	SZL->(dbSkip())
	EndDo          
	
	//quebrando a página para impressão das caixas
	cCaixaAnt := ""	
	bCol2 := .F.
	dbSelectArea("SZL")
	dbSetOrder(2)
	dbSeek(xFilial("SZL")+cNum)
	While SZL->(!EOF()) .And. SZL->ZL_PEDIDO = cNum				 
	   	
	  	titulo 	:= "PACKING LIST CAIXA: " + SZL->ZL_CAIXA
	  		  	
	  	if (SZL->ZL_CAIXA <> cCaixaAnt .OR. lin > 72)
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho)	
			lin := 8  
			bCol2 := .F.				  	
	  	endif	
		                                                     '
		If !bCol2
			@ lin, 015 PSAY SZL->ZL_CAIXA
			@ lin, 025 PSAY SZL->ZL_PRODUTO
			@ lin, 049 PSAY SZL->ZL_QTDLIB PICTURE "@E 999,999.99"
			@ lin, 064 PSAY "|"    
		Else
			@ lin, 085 PSAY SZL->ZL_CAIXA
			@ lin, 095 PSAY SZL->ZL_PRODUTO
			@ lin, 119 PSAY SZL->ZL_QTDLIB PICTURE "@E 999,999.99"
			lin++
		EndIf
		
		cCaixaAnt := SZL->ZL_CAIXA
		bCol2 := !bCol2		
	  	
		SZL->(dbSkip())
	EndDo

	Set Device To Screen

	If aReturn[5] == 1
		Set Printer TO
 		dbCommitall()
  		ourspool(wnrel)
	Endif
	MS_FLUSH()	
Return

Static Function DataHoraAtu()
	//** OBTENDO DATA E HORA ATUAL
	cQr := "SELECT CONVERT(VARCHAR, GETDATE(), 109) AS DATAHORA"  
	If Select("QRY") <> 0
		dbSelectArea("QRY")
		dbCloseArea("QRY")
	Endif	
	
	TCQUERY cQr NEW ALIAS "QRY"

	cDataHora := QRY->DATAHORA
	//*************************************************
Return cDataHora                                          
