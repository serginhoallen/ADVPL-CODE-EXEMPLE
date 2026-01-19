#INCLUDE "PROTHEUS.CH"
#include "RWMAKE.CH"
#include 'topconn.ch'
#INCLUDE "jpeg.ch" 
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"  
#INCLUDE "COLORS.CH" 
#INCLUDE "TBICONN.CH"       
#DEFINE CRLF Chr(13)+Chr(10)

// #include "MATR968.CH"    

//**********************************************************************************
// ZENVIA LTDA                                           							*
// -------------------------------------------------------------------------------  *
// Referencia: AMATR969.PRW                                                         *
// Parâmetros: Nenhum                                                               *
// Tipo......: (X) Programa  ( ) Gatilho                                            *
// -------------------------------------------------------------------------------  *
// Autor.....: Pietro Lopes			                                                *
// Data......: 02/10/2018                                                           *
// Objetivo..: Programa que gera o RPS da Nota Fiscal de Serviço Eletrônica Chargify*
//**********************************************************************************

User Function NOTASERCH(cDoc, cSerie, lWs)

    //SetPrvt("L_USS,L_NFOri,CLIN,NFIS,PESOB")

	Private cPerg     := 'IMPNFSE'
	Private cCadastro := OemToAnsi( 'Impressão da Nota Fiscal de Serviço' )
	Private aSays     := {}
	Private aButtons  := {}
	Private nOpca     := 0
	Private cForValid := ''
	Private lInterface:= .T.
	Private nQuant :=0
	Private nI     :=0
	Private nJ     :=0
	Private cNota:= "" 
	
	DEFAULT cDoc:=""
	DEFAULT cSerie:=""
	DEFAULT lWs:=.F.
	
	If FunName()=="FISA022"
		cDoc:=""
		cSerie:=""
		lWs:=.F.
	EndIf
	
	PutSx1( "IMPNFSE","01","NFSE de"		,"","","mv_ch1","C",09,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","")
	PutSx1( "IMPNFSE","02","NFSE ate"		,"","","mv_ch2","C",09,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","")
	PutSx1( "IMPNFSE","03","Serie"	     	,"","","mv_ch3","C",03,0,0,"G","","","","","mv_par03","","","","","","","","","","","","","","","","")
 	
	Pergunte( cPerg, .F. )
	
	aAdd( aSays, OemToAnsi( 'Este programa tem como objetivo imprimir a' ) )
	aAdd( aSays, OemToAnsi( 'Nota Fiscal de Serviço Eletrônica' ) )
	
	aAdd( aButtons, { 5, .t., {|| Pergunte( cPerg, .t. ) } } )
	aAdd( aButtons, { 1, .t., {|o| nOpca := 1, If( gpconfOK(), FechaBatch(), nOpca:=0 ) } } )
	aAdd( aButtons, { 2, .t., {|o| FechaBatch() } } )
	
	If empty(cDoc) .AND. empty(cSerie)
		FormBatch( cCadastro, aSays, aButtons )
	Else
		mv_par01:=cDoc
		mv_par02:=cDoc
		mv_par03:=cSerie
	EndIf
	
	If !lWs
		nOpca:=1
	EndIf
	
	If nOpca == 1
		Processa( { |lEnd| ProcC110(lWs,mv_par01,mv_par02,mv_par03) }, cCadastro )
		//ProcC110(.T.,mv_par01,mv_par02,mv_par03)
	EndIf
	If lWs
		cNota := ProcC110(lWs,mv_par01,mv_par02,mv_par03)
		Return cNota 
	EndIf
	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcC110  ºAutor  ³Microsiga           º Data ³  05/19/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processamento da Funcao                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                     
Static Function ProcC110(lWs, cDemDE, cDemATE, cPrefixo, cDoc, cSerie)

	Local cSQL := ""


	Private cBitMap := "ZENVIA.JPG"
	Private cBitMapPoa := "poa.jpg" 
	Private oFont10lc:= TFont():New("Lucida Console",9, 10,.T.,.F.,5,.T.,5,.T.,.F.)
	//Private oFont8   := TFont():New("Courier New"   ,9, 08,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont8   := TFont():New("Arial"         ,9, 08,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont8n   := TFont():New("Arial" 	    ,9, 08,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont10  := TFont():New("Arial"         ,9, 10,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont10n := TFont():New("Arial"         ,9, 10,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont12	 := TFont():New("Arial"         ,9, 12,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont12n := TFont():New("Arial"         ,9, 12,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont14 := TFont():New("Arial"         ,9, 14,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont14n := TFont():New("Arial"         ,9, 14,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont18 := TFont():New("Arial"         ,9, 18,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont18n := TFont():New("Arial"         ,9, 18,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont20n := TFont():New("Arial"         ,9, 20,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont24  := TFont():New("Arial"         ,9, 24,.F.,.T.,5,.T.,5,.T.,.F.)
	Private oFont40  := TFont():New("Arial"         ,9, 40,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont1A  := TFont():New("Arial"         ,9, 08,.T.,.F.,5,.T.,5,.T.,.F.)
	
	cFilename 	 := "nota_"+cPrefixo+"_"+cDemDE+"_"+Alltrim(xFilial("SF2"))
	
	If lWs
		cLocal := "\workflow\wsfatura\notas\"			
		MAKEDIR('\workflow')
		MAKEDIR('\workflow\wsfatura')
		MAKEDIR('\workflow\wsfatura\notas')
		IF FILE('\workflow\wsfatura\notas\'+StrTran( cFilename, ".rel", "" )+".pdf")
			If FERASE('\workflow\wsfatura\notas\'+StrTran( cFilename, ".rel", "" )+".pdf") == -1
				conout('arquivo existia mas não conseguiu ser apagado: '+StrTran( cFilename, ".rel", "" )+".pdf")
			Else
			    conout('Arquivo deletado com sucesso: '+StrTran( cFilename, ".rel", "" )+".pdf")
			Endif
		EndIf
	Else 
		cLocal  := "c:\notas\"
		If !ExistDir( "c:\notas" )
			
		nRet := MakeDir( "c:\notas" )
			   
		    If nRet != 0
		         Return(.T.)
		    Endif				
		Endif    
		
		IF FILE('c:\notas\'+StrTran( cFilename, ".rel", "" )+".pdf")
			If FERASE('c:\notas\'+StrTran( cFilename, ".rel", "" )+".pdf") == -1
				conout('arquivo existia mas não conseguiu ser apagado: '+StrTran( cFilename, ".rel", "" )+".pdf")
			Else
			    conout('Arquivo deletado com sucesso: '+StrTran( cFilename, ".rel", "" )+".pdf")
			Endif
		EndIf
	EndIf
	
	lPreview  := .F.
	If !lWs
		lPreview := .T. 
	EndIf
		
	lAdjustToLegacy := .T.   //.F.
	lDisableSetup  := .T.
	oPrint := FWMSPrinter():New(cFilename, IMP_PDF, lAdjustToLegacy,cLocal , lDisableSetup, , , ,.T.,.F. , ,lPreview, )
	oPrint:SetResolution(72) //Tamanho estipulado para a Danfe
	oPrint:SetPortrait()
	oPrint:SetPaperSize(DMPAPER_A4)
	oPrint:SetMargin(0,0,0,0)     
	oPrint:cPathPDF := cLocal // Caso seja utilizada impressão em IMP_PDF 
	cDiretorio := oPrint:cPathPDF
		
	
	//EndIf
	
	cSQL := " SELECT F2_SERIE,"
	cSQL += " 	     F2_DOC,"
	cSQL += " 	     F2_CLIENTE,"
	cSQL += " 	     F2_LOJA, "
	cSQL += " 	     F2_TOTFED, "
	cSQL += " 	     F2_TOTMUN "
	cSQL += " FROM "+RetSQLName("SF2") 
	cSQL += " WHERE F2_FILIAL = '"+xFilial("SF2")+"' "
	cSQL += "   AND F2_SERIE = '"+cPrefixo+"' "
	cSQL += "   AND F2_DOC  BETWEEN '"+cDemDE+"' AND '"+cDEMATE+"' " 
	cSQL += "   AND D_E_L_E_T_<>'*' "
	//cSQL := ChangeQuery(cSQL)
	dbUseArea(.T., "TOPCONN",TCGENQRY(,,cSQL), "TMP01", .F.,.T.)
	
	While TMP01->(!EOF()) 
		cNota:=SFImpNFSE('SF2',TMP01->F2_SERIE, TMP01->F2_DOC, TMP01->F2_CLIENTE, TMP01->F2_LOJA, TMP01->F2_TOTFED, TMP01->F2_TOTMUN)
		TMP01->(dbSkip())
	EndDo
	TMP01->(dbCloseArea())
	
	//If lPreview
     oPrint:Preview()
	//EndIf                      
	
	FreeObj(oPrint)
	oPrint := Nil
	
	If lWs
		Return cFilename 
	EndIf 

Return       

Static Function SFImpNFSE(cOri, cPrefix, cNum, cCliente, cLoja, nTribFed, nTribMun)

	Local nDespesas	:= 0
	Local nValorSer := 0 
	Local nPercTFed := 0
	Local nPercTMun := 0  	
	Local aArea   := GetArea()
	local i:=0
	dbSelectArea(cOri)                   
	dbSetOrder(2)
	dbSeek(xFilial(cOri)+cCliente+cLoja+cNum+cPrefix)
	
	If AllTrim(SF2->F2_SERIE) == 'RPS' .OR. AllTrim(SF2->F2_SERIE) == 'SUB'
		oPrint:StartPage()   // Inicia uma nova página
		nLin := 0
		nLin2 := 0
		nLin3 := 0

		// Mascara geral 0050,0180,3600,2300) // Quadro Grande
		 oPrint:Box  (nLin + 0050,0130,nLin + 2970,2280) // Quadro Grande nfs
		
		//oPrint:Box  (nLin + 0100,0200,nLin + 0300,2300) // Dados da NFSE
		oFontTitulo := TFont():New("Arial"         ,9, 20,.T.,.T.,5,.T.,5,.T.,.F.)
		
		oPrint:Say (nLin + 00105,0570,"NFS-e NOTA FISCAL DE SERVIÇO ELETRÔNICA",oFontTitulo)
		
		oFontnOTA := TFont():New("Arial"         ,9, 18,.T.,.T.,5,.T.,5,.T.,.F.)
		cAno := substr(Dtos(SF2->F2_EMISSAO),1,4)//substr(Dtoc(SF2->F2_EMISSAO),7,4)		
		oPrint:Say (nLin + 0165,0210,"Nº:"+cAno+"/"+AllTrim(cValToChar(Val(substr(SF2->F2_NFELETR,5,11)))),oFont20n)
		
		oPrint:Say(nLin + 0180,0600,"| Emitida em:",oFont12n)   
		oPrint:Say(nLin + 0230,0600,"| "+Dtoc(SF2->F2_EMISSAO),oFont12n)   

		oPrint:Say(nLin + 0180,1100,"| Competência: ",oFont12n)   
		oPrint:Say(nLin + 0230,1100,"| "+Dtoc(SF2->F2_EMISSAO),oFont12n)   
        
		oPrint:Say(nLin + 0180,1600,"| Código de Verificação: ",oFont12n)   
		oPrint:Say(nLin + 0230,1600,"| "+IIF(EMPTY(SF2->F2_CODNFE),'NÃO AUTORIZADA',SF2->F2_CODNFE),oFont12n)

		oPrint:Box  (nLin + 0260,0130,nLin + 0300,2280) // SEPARADOR CABECALHO E DADOS DA EMPRESA
		oPrint:Box  (nLin + 0260,0130,nLin + 0580,2280) // DADOS EMPRESA

		oPrint:SayBitmap (nLin + 0265,0230,cBitMap,0400,0320)
	   	oPrint:Say (nLin + 0320,0730,Alltrim(SM0->M0_NOMECOM),oFont14n)
		oPrint:Say (nLin + 0380,0730,'CNPJ: '+Transform(SM0->M0_CGC, '@R 99.999.999/9999-99') ,oFont14n)
		oPrint:Say (nLin + 0380,1700,'Inscrição Municipal: '+Alltrim(SM0->M0_INSCM),oFont14n)
		oPrint:Say (nLin + 0445,0730, Alltrim(SM0->M0_ENDENT)+", "+Alltrim(SM0->M0_COMPCOB)+", "+Alltrim(SM0->M0_BAIRCOB)+", CEP:"+Transform(SM0->M0_CEPENT, '@R 99999-999') ,oFont14)
		oPrint:Say (nLin + 0500,0730,Alltrim(SM0->M0_CIDCOB)+" - "+Alltrim(SM0->M0_ESTCOB) ,oFont14)
		
		oPrint:Say (nLin + 0560,0730,'Telefone: ' + Transform(Alltrim(SM0->M0_TEL), '@R (99)9999-9999') ,oFont14)  
		oPrint:Say (nLin + 0560,1400,'E-mail: atendimento@zenvia.com' ,oFont14)
         
		SA1->( dbSetOrder( 1 ) )    
		SA1->( dbSeek( xFilial('SA1')+SF2->F2_CLIENTE+SF2->F2_LOJA, .f. ) )
		cNom 		:= SA1->A1_NOME
		cCod 		:= SA1->A1_COD
		cEnd 		:= Alltrim(SA1->A1_END)
		cMun 		:= SA1->A1_MUN+', '+ Alltrim(SA1->A1_BAIRRO)
		cCGC 		:= SA1->A1_CGC
		cInM 		:= SA1->A1_INSCRM
		cEst 		:= SA1->A1_EST 
		cPedido   	:= space(6)		
		L_Uss     	:= .F.
		cDesSub 	:= ""
		cDesItem 	:= "" 
		cPedAtu 	:= ""
		aIteSer     := {}
		xPED_CLI 	:={}                                                     // Numero de Pedido  
		cDoc		:=""
		cTes		:=""
		nDescont	:=0
		
		DbSelectArea("SD2") ; DbSetOrder(7)
		DbSeek( xFilial("SD2") + space(10) + cPrefix + cNum , .T.)
		Do While !Eof() .And. D2_FILIAL + Space(10) + D2_SERIE + D2_DOC <= xFilial("SD2") + Space(10) + cPrefix + cNum
			cPedido   := SD2->D2_PEDIDO
			cDoc   	  := SD2->D2_DOC 
			cTes   	  := SD2->D2_TES
			cCodIss	  := SD2->D2_CODISS
			cDescIss  := Posicione("SX5",1,xFilial("SX5")+"60"+cCodIss,"X5_DESCRI")
	        cCodSer 	:= ""
	        cCodSerMun 	:= ""
	        cDescSer 	:= ""
			cPedAtu := SD2->D2_PEDIDO
				
			dbSelectArea('SD2')
			dbSetOrder(7)
			DbSkip()     
			
		EndDo
		aIteSer := {}

		cOsn 	:= ""//SubStr(SE1->E1_OSN,1,9)
		cNumDem := ""//SE1->E1_NUM
		cDI		:= ""//SE1->E1_DI
		cLIRE	:= ""//SE1->E1_LIRE
		cCONHEC	:= ""//SE1->E1_CONHEC
		cMERCEL	:= ""//SE1->E1_MERCEL
		cIMPCEL	:= ""//SE1->E1_IMPCEL
		cVEICEL	:= ""//SE1->E1_VEICEL
		cEXPCEL	:= ""//SE1->E1_EXPCEL
		cREFCLI	:= ""//SE1->E1_REFCLI                                 
		cMENDEMO:= ""//SE1->E1_MENDEMO                                 		
		vMens5A	:= ""
		cIncrMun:= ""
		cCep    := ""
		cTel    := ""
		xEndEnt	:= ""
		xREC_CLI:= ""
		cRetIss := ""
		cMunRet := ""
		xMenNot1:= ""
		xMenNot2:= ""
		xMenNot3:= ""
		aMemo:= {}  
		cTribMun:= ""
		cDescTrib:= ""
		

		If !Empty(cPedido)		
			dbSelectArea("SC5")
			dbSeek(XFILIAL("SC5") + cPedido,.F.)

			// Quebra as linhas das observações do quadro de discriminação em um array
			If !VAZIO(SC5->C5_OBSNFSE)
				aMemo := StrTokArr(SC5->C5_OBSNFSE, Chr(10))
			EndIf

			If SC5->C5_TIPO $ "DB"
				dbSelectArea("SA2")
				dbSeek(XFILIAL("SA2") + Sf2->F2_CLIENTE + Sf2->F2_Loja)
				
				cIncrMun 	:= SA2->A2_INSCRM
				cCep    	:= SA2->A2_CEP
				cTel    	:= "("+Alltrim(SA2->A2_DDD)+") "+SA2->A2_TEL
				xREC_CLI 	:= ""
			Else
				dbSelectArea("SA1")
				dbSeek(XFILIAL("SA1") + Sf2->F2_CLIENTE + Sf2->F2_Loja)
				
				cIncrMun 	:= SA1->A1_INSCRM
				cCep    	:= SA1->A1_CEP
				cTel    	:= "("+Alltrim(SA1->A1_DDD)+") "+SA1->A1_TEL
				cEmail    	:= SA1->A1_EMAIL
				xREC_CLI 	:= AllTrim(SA1->A1_ENDENT) + "  " +AllTrim(SA1->A1_BAIRROE) + "  " +Transform(SA1->A1_CEPE,"@R 99999-999") /*+ "   " +AllTrim(SA1->A1_MUNENT)+ "  "+ If(SA1->A1_ESTENT<>"EX",SA1->A1_ESTENT,If(Empty(SA1->A1_PAIS2),"",AllTrim(SA1->A1_PAIS2)))*/          // Endereco de Entrega

				cRetIss 	:= SF2->F2_RECISS 				

				If cRetIss == "1"
					If !Upper(SA1->A1_EST) == "EX"
						cMunRet := SA1->A1_COD_MUN
					Else
						cMunRet := "99999"
					EndIf
				EndIf
			EndIf
			
			xMenNot1:= Substring(SC5->C5_MENNOTA,1,42)

			xEndEnt	:= ""
			
			DbSelectArea("SM4")
			DbSetOrder(1)
			If DbSeek(xfilial("SM4")+SC5->C5_MENPAD)
				If !Empty(SM4->M4_FORMULA)            
					vMens5A := ALLTRIM(SM4->M4_FORMULA)
				EndIf
			EndIf
		EndIf

		oPrint:Box  (nLin + 0580,0130,nLin + 0610,2280) // SEPARADOR
		oPrint:Box  (nLin + 0609,0130,nLin + 0940,2280) //DADOS DO TOMADOR DE SERVIÇO
		
		oPrint:Say (nLin + 0640,0180,'Tomador do(s) Serviço(s)',oFont14n)
		oPrint:Line(nLin + 0660,0180,nLin + 0660,2230) //LINHA PARA SEPARAR O TOMADOR
	
		oPrint:Say (nLin + 0720,0180,'CNPJ: '+Transform(cCGC, '@R 99.999.999/9999-99') ,oFont14n)
		oPrint:Say (nLin + 0770,0180,Alltrim(cNom)+"("+Alltrim(cCod)+")",oFont14n)
		oPrint:Say (nLin + 0720,1300,'Inscrição Municipal: '+cInM,oFont14n)
		oPrint:Say (nLin + 0825,0180, Alltrim(cEnd)+", CEP: " +  Transform(cCep, '@R 99999-999'),oFont14)
		oPrint:Say (nLin + 0870,0180,MiddleTrim(cMun)+' - '+Alltrim(cEst)  ,oFont14)
		
		oPrint:Say (nLin + 0920,0180,'Telefone: ' + Alltrim(cTel) ,oFont14)  
		oPrint:Say (nLin + 0920,1150,'E-mail: ' + Alltrim(cEmail),oFont14)

		oPrint:Say (nLin + 0980,0180,'Discriminação do(s) Serviço(s)',oFont14n) 
		oPrint:Line(nLin + 1000,0180,nLin + 1000,2230) //LINHA PARA SEPARAR A DISCRIMINACAO		
		For nx:=1 to len(aMemo)
				//estou verificando se tem algo em branco na posicao, se tiver ele segue, caso nao contenha nada ele pula.
				//foi necessario usar essa funcao pois empty nao estava funcionando
				//If AT(" ", aMemo[nx])==0
				//	Loop
				//EndIf	
				If !Empty(aMemo[nx])		
					oPrint:Say (nLin + 1050,0180,substr(aMemo[nx],1,118),oFont12)//'EXIG. SUSPENSA POR DEC. JUD. - PROC. N 0069705-04.2015.8.21.0001'
				EndIf
				if len(aMemo[nx])>118
					nLin:=nLin+40
					oPrint:Say (nLin + 1050,0180,substr(aMemo[nx],119,100),oFont12)
				EndIf 
				nLin:=nLin+40
		Next
		 
		cQuery := " SELECT TOP 5 LTrim(rTrim(E1_NUM)) AS E1_NUM, E1_VENCREA   "
		cQuery += " ,E1_VLCRUZ-E1_IRRF-(E1_PIS+E1_COFINS+E1_CSLL) AS E1_SALDO, E1_PARCELA "
		cQuery += " ,E1_IRRF,E1_PIS,E1_COFINS,E1_CSLL,E1_TIPO "
		cQuery += " FROM SE1010  "
		cQuery += " WHERE D_E_L_E_T_ != '*' "
		cQuery += " AND E1_PREFIXO  = '"+SF2->F2_SERIE+"' "
		cQuery += " AND E1_NUM  = '"+SF2->F2_DOC+"' "
	  //	cQuery += " AND E1_TIPO  = 'NF' "
	//	cQuery += " AND E1_SALDO > 0 "
		cQuery += " ORDER BY E1_PARCELA "
		TCQuery cQuery ALIAS "TMPSE1" NEW

		TCSetField("TMPSE1","E1_SALDO"	,"N",14,2) 
		TCSetField("TMPSE1","E1_VENCREA","D",8,0) 
        nAux := 1                              
        nValPis := 0
        nValCof := 0
        nValCss := 0
        nValIrr := 0 
        oPrint:Say (nLin + 1390,0180,"Vencimento:" ,oFont10n)
        
		While !TMPSE1->(EOF()) 
		    If Alltrim(TMPSE1->E1_TIPO)=='NF'
		        nValPis += TMPSE1->E1_PIS
		        nValCof += TMPSE1->E1_COFINS
		        nValCss += TMPSE1->E1_CSLL
		        nValIrr += TMPSE1->E1_IRRF
		    	    
			    If nAux == 1
					oPrint:Say (nLin + 1430,0180,TMPSE1->E1_PARCELA +" - "+ DTOC(TMPSE1->E1_VENCREA) +" - R$ "+Transform(TMPSE1->E1_SALDO,"@E 999,999,999.99") ,oFont10n)
				ElseIf nAux == 2
					oPrint:Say (nLin + 1470,0180,TMPSE1->E1_PARCELA +" - "+ DTOC(TMPSE1->E1_VENCREA) +" - R$ "+Transform(TMPSE1->E1_SALDO,"@E 999,999,999.99") ,oFont10n)
				ElseIf nAux == 3
					oPrint:Say (nLin + 1510,0180,TMPSE1->E1_PARCELA +" - "+ DTOC(TMPSE1->E1_VENCREA) +" - R$ "+Transform(TMPSE1->E1_SALDO,"@E 999,999,999.99") ,oFont10n)
				ElseIf nAux == 4
					oPrint:Say (nLin + 1550,0180,TMPSE1->E1_PARCELA +" - "+ DTOC(TMPSE1->E1_VENCREA) +" - R$ "+Transform(TMPSE1->E1_SALDO,"@E 999,999,999.99") ,oFont10n)
				EndIf
			
				nAux++
			EndIf
			TMPSE1->(DbSkip())
		EndDo	
		TMPSE1->(DbCloseArea())
		//oPrint:Box  (0100,0200,3250 ,2300) // Quadro Grande nfs
		 
		If nLin+1740>2090                                       
			oPRINT:ENDPAGE()
			oPrint:StartPage()   // Inicia uma nova página
			nLin := -1350
		EndIf

		cISSST	  := Posicione("SF4",1,xFIlial("SF4")+cTes,"F4_ISSST")
		cDescISSST:= ""
		If !empty(cISSST)
			If Alltrim(cISSST)=="1"
				cDescISSST:= "Tributação no município"
			EndIf
		 	If Alltrim(cISSST)=="2"
				cDescISSST:= "Tributação fora do município"
			EndIf
			If Alltrim(cISSST)=="3"
				cDescISSST:= "Isento"
			EndIf
			If Alltrim(cISSST)=="4"
				cDescISSST:= "Imune"
			EndIf
			If Alltrim(cISSST)=="5"
				cDescISSST:= "Exigibilidade Susp. Judicial"
			EndIf
			If Alltrim(cISSST)=="6"
				cDescISSST:= "Exigibilidade Sup. Proc. Adm."
			EndIf
		EndIf     
        
		
		nAuxLin := 1330
		DbSelectArea("SD2") ; DbSetOrder(7)
		DbSeek( xFilial("SD2") + space(10) + cPrefix + cNum , .T.)
		Do While !Eof() .And. D2_FILIAL + Space(10) + D2_SERIE + D2_DOC <= xFilial("SD2") + Space(10) + cPrefix + cNum
			
			dbSelectArea("SC6")
			dbSetOrder(1)
			dbSeek( xFilial("SC6")+ SD2->D2_PEDIDO + SD2->D2_ITEMPV)
			aAdd(xPED_CLI ,SC6->C6_PEDCLI)
			
			vDesc := ""
			dbSelectArea("SB5")
			dbSetOrder(1)
			If dbSeek( xFilial("SB5")+ Alltrim(SC6->C6_PRODUTO), .F.)
				vDesc := Alltrim(SC6->C6_PRODUTO) + ' ' + AllTrim( SC6->C6_DESCRI )
			Else
				vDesc := Alltrim(SC6->C6_PRODUTO) + ' ' + AllTrim( SC6->C6_DESCRI )
			EndIf
			Desc := if(empty(MemoLine(vDesc,70,2,1,.T.)), vDesc, MemoLine(vDesc,70,1,1,.T.))

			dbSelectArea("SB1")
			dbSetOrder(1)
			If dbSeek( xFilial("SB1")+ Alltrim(SC6->C6_PRODUTO), .F.)
				cTribMun:=SB1->B1_TRIBMUN
				cDescTrib:=Posicione("CCQ",1,xFilial("CCQ")+cTribMun,"CCQ_DESC")
				If !Empty(SB1->B1_ALIQISS)
					nAliqIss := SB1->B1_ALIQISS
				Else
					nAliqIss := GETMV("MV_ALIQISS")
				EndIf
			Else
					nAliqIss := GETMV("MV_ALIQISS")
			EndIf
		
			nAuxLin += 50
			dbSelectArea('SD2')
			dbSetOrder(7)
			DbSkip()     
		EndDo
		
		oPrint:Box  (nLin + 1450,0130,nLin + 1580,2280) //cODIGO DE tRIBUTACAO DO MUNICIPIO
		oPrint:Say (nLin + 1490,0180,'Código de Tributação do município',oFont14n)
		oPrint:Say (nLin + 1540,0180,Alltrim(cTribMun)+" / "+Alltrim(cDescTrib),oFont14)

		oPrint:Box  (nLin + 1580,0130,nLin + 1700,2280) //cODIGO DE tRIBUTACAO DO MUNICIPIO
		oPrint:Say (nLin + 1620,0180,'Subitem Lista de Serviços LC 116/03/ Descrição',oFont14n)
		oPrint:Say (nLin + 1670,0180,Alltrim(cCodIss)+" / "+Alltrim(cDescIss),oFont14)

		oPrint:Box  (nLin + 1700,0130,nLin + 1830,2280) //cODIGO DE tRIBUTACAO DO MUNICIPIO
		If cRetIss == "0" .And. !Empty(cMunRet)   // Conforme conversa com Guilherme em 24/08/2016, ficou definido que
												//  sempre que cliente RECOLHE ISS tributação se dará dentro do municipio.
			cNomeMun := ""
			If CC2->(DbSeek(xFilial("CC2")+SA1->A1_EST+cMunRet))                        
				cNomeMun := CC2->CC2_MUN
			EndIf  
			
			cMunRet := UfIBGEUni(SA1->A1_EST)+cMunRet
			oPrint:Say (nLin + 1740,0180,'Cod/Município da incidência do ISSQN',oFont14n)
			oPrint:Say (nLin + 1790,0180,Alltrim(cMunRet)+' / '+Alltrim(cNomeMun),oFont14)
			
			oPrint:Say (nLin + 1740,1475,'Natureza da Operação:',oFont14n)
			oPrint:Say (nLin + 1790,1475,cDescISSST,oFont14)
		Else
			oPrint:Say (nLin + 1740,0180,'Cod/Município da incidência do ISSQN',oFont14n)
			oPrint:Say (nLin + 1790,0180,'4314902 / Porto Alegre',oFont14)
			oPrint:Say (nLin + 1740,1475,'Natureza da Operação:',oFont14n)
			oPrint:Say (nLin + 1790,1475,cDescISSST,oFont14)
		EndIf 
		
		If Len(xPED_CLI) == 0
			aAdd(xPED_CLI ,"      ")        
		EndIf

		nValISS   := 0         
		nValIR    := 0       
		nValInss  := SF2->F2_VALINSS
		nValBru   := SF2->F2_VALBRUT		
		nDescont  := SF2->F2_DESCONT
		nPercTFed := (nTribFed*100)/nValBru
		nPercTMun := (nTribMun*100)/nValBru 		
		nValRet   := SFRetencao() //busca retencoes
		nAlqIRRF  := Posicione("SD2",3,xFIlial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA,"Str(SD2->D2_ALQIRRF,5,2)")		
		nAuxValor := SF2->F2_VALBRUT-SF2->F2_VALIRRF-nValRet-nValISS
		nValRet	  := SF2->F2_VALIRRF+nValRet+nValISS  
		If nDescont>0
			nValBru   := SF2->F2_VALBRUT+SF2->F2_DESCONT
		End
		If nAuxValor < 0 
			nAuxValor := 0
		Endif
		   
		
        oPrint:Box (nLin + 1830,0130,nLin + 2281,2280) // Quadro de valores
        
        //PRIMEIRA FILA
		oPrint:Say (nLin + 1900,0180,'Valor dos Serviços: ',oFont14n)
		oPrint:Say (nLin + 1900,0700,'R$ '+Transform(nValBru,"@E 999,999,999.99"),oFont14n)
		oPrint:Line(nLin + 1920,0180,nLin + 1920,1025) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 1970,0180,'(-)Descontos: ',oFont14)
		oPrint:Say (nLin + 1970,0700,'R$ '+Transform(nDescont,"@E 999,999,999.99"),oFont14)
		oPrint:Line(nLin + 1990,0180,nLin + 1990,1025) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2040,0180,'(-)Retenções Federais: ',oFont14)
		oPrint:Say (nLin + 2040,0700,'R$ '+Transform(nValRet,"@E 999,999,999.99"),oFont14)
		oPrint:Line(nLin + 2060,0180,nLin + 2060,1025) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2110,0180,'(-)ISS Retido na Fonte: ',oFont14)
		oPrint:Say (nLin + 2110,0700,'R$ '+Transform(nValISS,"@E 999,999,999.99"),oFont14)
		oPrint:Line(nLin + 2130,0180,nLin + 2130,1025) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2180,0180,'Valor Líquido: ',oFont14n)
		oPrint:Say (nLin + 2180,0700,'R$ '+Transform(nAuxValor,"@E 999,999,999.99"),oFont14n)
		
		//SEGUNDA FILA
		oPrint:Say (nLin + 1900,1350,'Valor dos Serviços: ',oFont14n)
		oPrint:Say (nLin + 1900,1900,'R$ '+Transform(nValBru,"@E 999,999,999.99"),oFont14n)
		oPrint:Line(nLin + 1920,1350,nLin + 1920,2230) //LINHA PARA SEPARAR

		oPrint:Say (nLin + 1970,1350,'(-)Deduções: ',oFont14)
		oPrint:Say (nLin + 1970,1900,'R$ '+Transform(0,"@E 999,999,999.99"),oFont14)
		oPrint:Line(nLin + 1990,1350,nLin + 1990,2230) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2040,1350,'(-)Desconto Incondicinado: ',oFont14)
		oPrint:Say (nLin + 2040,1900,'R$ '+Transform(nDescont,"@E 999,999,999.99"),oFont14)
		oPrint:Line(nLin + 2060,1350,nLin + 2060,2230) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2110,1350,'(=)Base de Cálculo: ',oFont14n)
		oPrint:Say (nLin + 2110,1900,'R$ '+Transform(nValBru,"@E 999,999,999.99"),oFont14n)
		oPrint:Line(nLin + 2130,1350,nLin + 2130,2230) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2180,1350,'(x)Alíquota:',oFont14)
		oPrint:Line(nLin + 2200,1350,nLin + 2200,2230) //LINHA PARA SEPARAR 
		
		oPrint:Say (nLin + 2250,1350,'(=)Valor do ISS:',oFont14n)

		cTxtRet := Iif(nValPis>0,'Pis('+AllTrim(Transform(nValPis, "@E 999,999,999.99"))+") ",'')+Iif(nValCof>0,'Cofins('+AllTrim(Transform(nValCof, "@E 999,999,999.99"))+") ",'')+Iif(nValCss>0,'Csll('+AllTrim(Transform(nValCss, "@E 999,999,999.99"))+") ",'')

		cAuxMen := ""
		cAuxMen += Alltrim(SC5->C5_MENNOTA) +'-'+ Alltrim(cMENDEMO)+" "+AllTrim(vMens5A)
			        


		If !Empty(cPedAtu)
			cAuxMen +=  " "+"Ped./Repr.: " + AllTrim(cPedAtu) + "/" + AllTrim(SF2->F2_VEND3)
		EndIf   

		If !Empty(xPed_Cli[1])
			cAuxMen +=  " "+"Ped.Cliente:" + AllTrim(xPed_Cli[1])
		End

		cAuxMen2 := ""
		IF SF2->F2_TIPO<>"B"
			cAuxMen2 +=  " "+"Local de Entrega:"
			
			If !Empty(xEndEnt)
				cAuxMen2 +=  " "+AllTrim(xEndEnt)
			Else
				cAuxMen2 +=  " "+AllTrim(xREC_CLI)
			Endif
		ENDIF

		cAuxMen3 := ""
		If !Empty(xMenNot1) //.or. !Empty(xMenNot2) .or. !Empty(xMenNot3)
			cAuxMen3 += "-"+ AllTrim(xMenNot1) /*+ "-" + AllTrim(xMenNot2)+ "-" + AllTrim(xMenNot3)*/
		EndIf   

		oPrint:Box  (nLin + 2280,0130,nLin + 2400,2280) // Quadro Retencoes
		oPrint:Say (nLin + 2320,0180,'Retenções Federais',oFont14n)
		
		oPrint:Say (nLin + 2380,0180,'PIS(R$):   ',oFont12n)
		oPrint:Say (nLin + 2380,0280,Transform(nValPis,"@E 999,999,999.99"),oFont12)
		
		oPrint:Say (nLin + 2380,0480,'COFINS(R$):   ',oFont12n)
		oPrint:Say (nLin + 2380,0700,Transform(nValCof,"@E 999,999,999.99"),oFont12)
		
		oPrint:Say (nLin + 2380,0880,'CSLL(R$):   ',oFont12n)
		oPrint:Say (nLin + 2380,1040,Transform(nValCss,"@E 999,999,999.99"),oFont12)
		
		oPrint:Say (nLin + 2380,1280,'IR(R$):   ',oFont12n)
		oPrint:Say (nLin + 2380,1430,Transform(nValIrr,"@E 999,999,999.99"),oFont12)
		
		oPrint:Box  (nLin + 2400,0130,nLin + 2560,2280) // Quadro Observacao 
		oPrint:Say (nLin + 2440,0180,'Outras informações:',oFont14n)
		oPrint:Say (nLin + 2490,0180,'Valor aproximado do(s) Tributo(s): R$ '+Alltrim(Transform(nTribFed,"@E 999,999,999.99"))+' ('+Alltrim(Transform(nPercTFed,"@E 999.99"))+'%) Federal e R$ '+Alltrim(Transform(nTribMun,"@E 999,999,999.99"))+' ('+Alltrim(Transform(nPercTMun,"@E 999.99"))+'%) Municipal.',oFont14) 
		oPrint:Say (nLin + 2540,0180,'RPS: '+cDoc,oFont14)
	
		oPrint:Box  (nLin + 2560,0130,nLin + 2770,2280) // Quadro Protocolo
		oPrint:SayBitmap (nLin + 2570,0210,cBitMapPoa,0193,0180)
	   	oPrint:Say (nLin + 2600,0650,Alltrim('Prefeitura de Porto Alegre - Secretaria da Fazenda'),oFont12n)
		oPrint:Say (nLin + 2650,0650,'Rua Siqueira Campos, 1330 - 4 andar - Bairro Centro Histórico - Cep: 90.010.907 - Porto Alegre RS' ,oFont12)
		oPrint:Say (nLin + 2700,0650,'Tel: 156 (opção 4) ou (51) 3289-0140 (chamadas de outras cidades)' ,oFont12)
		oPrint:Say (nLin + 2750,0650,'E-mail: nfse@smf.prefpoa.com.br' ,oFont12)

		oPRINT:ENDPAGE()
	
	EndIf
RestArea(aArea)
Return Nil                                                         

Static Function SFRetencao()

	Local aArea    := GetArea()
	Local aAreaSE1 := SE1->(GetArea())
	Local nVal     := 0
	
	dbSelectArea("SE1")
	dbSetOrder(1)
	dbSeek( xFilial("SE1") + SF2->F2_PREFIXO + SF2->F2_DOC )
	
While SF2->F2_PREFIXO + SF2->F2_DOC == E1_PREFIXO + E1_NUM .AND. !EOF() .AND. /*EMPTY(E1_BAIXA) .And.*/ !L_USS
	
	If SE1->E1_TIPO $ 'CF-/PI-/CS-/'
		
		nVal += SE1->E1_VALOR
		
		dbSelectArea('SE1')
		dbSkip()
		Loop
		
	EndIf
	
	If SE1->E1_TIPO $ 'IR-/'
		
		nValIR += SE1->E1_VALOR
		
		dbSelectArea('SE1')
		dbSkip()
		Loop
		
	EndIf
	
	If SE1->E1_TIPO $ 'IS-/'
		
		nValISS += SE1->E1_VALOR
		
		dbSelectArea('SE1')
		dbSkip()
		Loop
		
	EndIf
	
	If SE1->E1_TIPO $ 'NF /'
		//Se for a impressao do boleto
		//If SA1->A1_FORMCOB $ '1'
		//	aAdd (aCCB, { SE1->(Recno()) } )//Guardo o recno, depois vou nele e imprimo o boleto
		//EndIf                    	
		
		//Se for a impressao da duplicata
		//If SA1->A1_FORMCOB $ '2'
		//	aAdd (aDuplic, { SE1->(Recno()) } )//Guardo o recno, depois vou nele e imprimo o boleto
		//EndIf
	EndIf
	
	dbSelectArea('SE1')
	dbSkip()
	
	
End

RestArea(aAreaSE1)
RestArea(aArea)
Return(nVal)

Static Function UfIBGEUni (cUf)
Local nX         := 0
Local cRetorno   := ""
Local aUF        := {}

aadd(aUF,{"RO","11"})
aadd(aUF,{"AC","12"})
aadd(aUF,{"AM","13"})
aadd(aUF,{"RR","14"})
aadd(aUF,{"PA","15"})
aadd(aUF,{"AP","16"})
aadd(aUF,{"TO","17"})
aadd(aUF,{"MA","21"})
aadd(aUF,{"PI","22"})
aadd(aUF,{"CE","23"})
aadd(aUF,{"RN","24"})
aadd(aUF,{"PB","25"})
aadd(aUF,{"PE","26"})
aadd(aUF,{"AL","27"})
aadd(aUF,{"SE","28"})
aadd(aUF,{"BA","29"})
aadd(aUF,{"MG","31"})
aadd(aUF,{"ES","32"})
aadd(aUF,{"RJ","33"})
aadd(aUF,{"SP","35"})
aadd(aUF,{"PR","41"})
aadd(aUF,{"SC","42"})
aadd(aUF,{"RS","43"})
aadd(aUF,{"MS","50"})
aadd(aUF,{"MT","51"})
aadd(aUF,{"GO","52"})
aadd(aUF,{"DF","53"})
aadd(aUF,{"EX","99"})

If !Empty(cUF)
	nX := aScan(aUF,{|x| x[1] == cUF})
	If nX == 0
		nX := aScan(aUF,{|x| x[2] == cUF})
		If nX <> 0
			cRetorno := aUF[nX][1]
		EndIf
	Else
		cRetorno := aUF[nX][2]
	EndIf
Else
	cRetorno :=  ""
EndIf

RETURN cRetorno

Static Function MiddleTrim(cText)
    Local cClean := ""
    Local cLast := " "
    Local nLen := Len(cText)
    Local i
    Local cChar
    For i := 1 To nLen
        cChar := Substr(cText, i, 1)
        If cChar != " "
            cClean += cChar
        ElseIf cLast != " "
            cClean += " "
        EndIf
        cLast := cChar
    Next
    If Substr(cClean, Len(cClean), 1) == " "
        cClean := Substr(cClean, 1, Len(cClean) - 1)
    EndIf
Return cClean
