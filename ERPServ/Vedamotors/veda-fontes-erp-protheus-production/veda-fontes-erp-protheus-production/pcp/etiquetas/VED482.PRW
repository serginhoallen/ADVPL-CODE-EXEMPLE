#include "rwmake.ch"
#include "PROTHEUS.ch"
#include "topconn.ch"

Static function fAjusSX1(cPerg)
	*******************************

		U_xPutSx1(cPerg,"01","Etiqueta" ,"","","mv_ch1","N",4,0,1,"C","","","","","mv_par01","Pequena","","","","Media","","","Grande","","","Extra Grande","","","","","",{""},{""})
		U_xPutSx1(cPerg,"02","Número de Etiquetas","","","mv_ch2","C",6,0,1,"C","","","","","mv_par02","","","","","","","","","","","","","","","","",{""},{""})
		U_xPutSx1(cPerg,"03","OP","","","mv_ch3","C",11,0,1,"C","","SC2","","","mv_par03","","","","","","","","","","","","","","","","",{""},{""})
		U_xPutSx1(cPerg,"04","Produto","","","mv_ch4","C",15,0,1,"C","","SB1","","","mv_par04","","","","","","","","","","","","","","","","",{""},{""})
		U_xPutSx1(cPerg,"05","Código de Barras" ,"","","mv_ch5","N",4,0,1,"C","","","","","mv_par05","EAN 13","","","","EAN 14","","","Código Produto","","","","","","","","",{""},{""})
		U_xPutSx1(cPerg,"06","Quantidade" ,"","","mv_ch6","N",5,0,1,"C","","","","","mv_par06","","","","","","","","","","","","","","","","",{""},{""})
		
Return

/*/{Protheus.doc} VED482
	(Impressao de etiqueta de produtos para embalagens de produtos e caixas.)
	@type  Static Function
	@author Willian Wamser
	@since 23/01/2023
	@version 1.0.0
	@return nil
/*/

User Function VED482()
	******************************************
	Private cPerg  := ""

	DbSelectArea("Z63")

	cPerg:="VED482"
	fAjusSX1(cPerg)
		
	If(Pergunte(cPerg,.T.))

		If(Empty(mv_par02) .or. mv_par02=='')
			Aviso("Inconsistência","A quantidade de etiquetas a ser impressa não pode ser vazio. Por favor, verifique.",{"Ok"})
			U_VED482()
			Return
		
		Endif

		If(Val(mv_par02)<=0)
			Aviso("Inconsistência","A quantidade de etiquetas a ser impressa não pode ser menor ou igual a zero. Por favor, verifique.",{"Ok"})
			U_VED482()
			Return
		
		Endif				
		        
		If((!Empty(mv_par03) .and. mv_par03<>'') .and. !U_fConsOP(mv_par03))
			Aviso("Inconsistência","O código da OP é inválido. Por favor, verifique.",{"Ok"})
			U_VED482()
			Return
		Endif	
		
        If((Empty(mv_par03) .or. mv_par03=='') .and. (Empty(mv_par04) .or. mv_par04==''))
			Aviso("Inconsistência","O parâmetro 'OP' ou 'Produto' deve ser preenchido. Por favor, verifique.",{"Ok"})
			U_VED482()
			Return
		
		Endif

		If((Empty(mv_par03) .or. AllTrim(mv_par03)=='') .and. !U_ConsProd(mv_par04))
			Aviso("Inconsistência","O código do produto é inválido. Por favor, verifique.",{"Ok"})
			U_VED482()
			Return
		Endif	
        fProcessa()
		U_VED482()
	Else
		Aviso("Etiqueta de rastreio de produto","Operação abortada.",{"Ok"})
	EndIf
	
Return

/*/{Protheus.doc} fProcessa
	(Função para processar e validar os dados dos parâmetros.)
	@type  Static Function
	@author Willian Wamser
	@since 23/01/2023
	@version 1.0.0
	@return nil
/*/

Static Function fProcessa()

    Local aCabecalho:={}
    Local aAplicacao:={}
    	
	aCabecalho:=conDados(mv_par04,mv_par03)
	
	If(Len(aCabecalho)>0)
	
		aAplicacao:=conAplicac(aCabecalho[1])
		
		If(mv_par01=1)
			fEtPequena(aCabecalho,aAplicacao, Val(mv_par02),AllTrim(mv_par03),mv_par06)
		ElseIf(mv_par01=2)
			Aviso("Etiqueta de rastreio de produto","Etiqueta média não desenvolvida.",{"Ok"})
		ElseIf(mv_par01=3)
			Aviso("Etiqueta de rastreio de produto","Etiqueta grande não desenvolvida.",{"Ok"})
		ElseIf(mv_par01=4)
			fEtExGrand(aCabecalho,aAplicacao, Val(mv_par02),AllTrim(mv_par03),mv_par06)
		EndIf
	
	EndIf

Return 

/*/{Protheus.doc} fEtPequena
	(Impressão da etiqueta pequena.)
	@type  Static Function
	@author Willian Wamser
	@since 23/01/2023
	@version 1.0.0
	@param aProduto, Array, Array com os dados do produto
	@param aAplicacao, Array, Array com os dados das aplicações do produto
	@param nQtdEtique, Númerico, Quantidade de impressões da etiqueta
	@param cOp, String, código da OP
	@return nil
/*/

Static Function fEtPequena(aProduto,aAplicacao,nQtdEtique,cOp,nQuant)
****************************************

	Local _cPorta := "LPT1:9600,n,8,1"
	Local i:=1
	Local j:=1
		
	Local nPsLnCl1E1:=85
	Local nPsLnCl1E2:=50
	Local nPsLnCl1E3:=15
			
	//Local cBarCode:=""
			
	/*
	aProduto
		1 - B1_COD
		2 - B1_DSCP1
		3 - B1_DSCESP1
		4 - SYA_DESCR
		5 - B1_YCODEAN
		6 - B1_UM
	*/

	/*
	aAplicacao
		1 - Modelo
	*/

	While(i<=nQtdEtique)

		/*cBarCode:=StrTran(FWTimeStamp(2),'/','')
		cBarCode:=StrTran(cBarCode,':','')
		cBarCode:=StrTran(cBarCode,'-','')*/

		MSCBPRINTER("ARGOX",_cPorta,Nil,) //Seta tipo de impressora
		MSCBCHKSTATUS(.F.)
		MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta

		//1ª ETIQUETA
		MSCBSAY(103,038,AllTrim(aProduto[1]),"R","2","001,001")	
		
		MSCBSAYBAR(104,006,AllTrim(aProduto[4]),"I","F",3,.F.,.T.,,,1,2,.F.)

		MSCBSAY(101,038,AllTrim(aProduto[2]),"R","1","001,001")	
		
		MSCBSAY(099,038,AllTrim(aProduto[3]),"R","1","001,001")	
		
		MSCBSAY(097,038,AllTrim("FAB.:"+DTOC(dDataBase)),"R","1","001,001")	

		MSCBSAY(095,038,"QTD: "+StrZero(nQuant,5)+" "+aProduto[6],"R","1","001,001")
		
		MSCBSAY(093,038,"LOC: "+AllTrim(aProduto[7]),"R","1","001,001")
				
		If(cOp<>'' .and. !Empty(cOp))
			MSCBSAY(091,038,AllTrim("OP: "+cOp),"R","1","001,001")	
		EndIf

		MSCBSAY(090,038,AllTrim("MADE IN "+AllTrim(aProduto[5])+" BY ATHENA"),"R","0","001,001")	

		MSCBSAY(087,038,AllTrim("APLICACOES:"),"R","1","002,001")	
		
		

		While (j<=6 .and. j<=Len(aAplicacao))
				MSCBSAY(nPsLnCl1E1,038,AllTrim(aAplicacao[j]),"R","1","001,001")	
				nPsLnCl1E1-=2
				j+=1
		EndDo
		j:=1
		nPsLnCl1E1:=85

		fInsereZ63({AllTrim(aProduto[1]),cOp})
		i+=1
		
		If(i<=nQtdEtique)
			//2ª ETIQUETA
			
			MSCBSAY(068,038,AllTrim(aProduto[1]),"R","2","001,001")	
		
			MSCBSAYBAR(069,006,AllTrim(aProduto[4]),"I","F",3,.F.,.T.,,,1,2,.F.)

			MSCBSAY(066,038,AllTrim(aProduto[2]),"R","1","001,001")	
			
			MSCBSAY(064,038,AllTrim(aProduto[3]),"R","1","001,001")	
			
			MSCBSAY(062,038,AllTrim("FAB.:"+DTOC(dDataBase)),"R","1","001,001")	

			MSCBSAY(060,038,"QTD: "+StrZero(nQuant,5)+" "+aProduto[6],"R","1","001,001")
		
			MSCBSAY(058,038,"LOC: "+AllTrim(aProduto[7]),"R","1","001,001")
			
			If(cOp<>'' .and. !Empty(cOp))
				MSCBSAY(056,038,AllTrim("OP: "+cOp),"R","1","001,001")	
			EndIf

			MSCBSAY(055,038,AllTrim("MADE IN "+AllTrim(aProduto[5])+" BY ATHENA"),"R","0","001,001")	

			MSCBSAY(052,038,AllTrim("APLICACOES:"),"R","1","002,001")	
		
			While (j<=6 .and. j<=Len(aAplicacao))
					MSCBSAY(nPsLnCl1E2,038,AllTrim(aAplicacao[j]),"R","1","001,001")	
					nPsLnCl1E2-=2
					j+=1
			EndDo

			j:=1
			nPsLnCl1E2:=50
			
			fInsereZ63({AllTrim(aProduto[1]),cOp})
			i+=1
		EndIf

		If(i<=nQtdEtique)
			//3ª ETIQUETA
			
			MSCBSAY(33,038,AllTrim(aProduto[1]),"R","2","001,001")	
		
			MSCBSAYBAR(34,006,AllTrim(aProduto[4]),"I","F",3,.F.,.T.,,,1,2,.F.)

			MSCBSAY(31,038,AllTrim(aProduto[2]),"R","1","001,001")	
			
			MSCBSAY(29,038,AllTrim(aProduto[3]),"R","1","001,001")	
			
			MSCBSAY(27,038,AllTrim("FAB.:"+DTOC(dDataBase)),"R","1","001,001")

			MSCBSAY(25,038,"QTD: "+StrZero(nQuant,5)+" "+aProduto[6],"R","1","001,001")
		
			MSCBSAY(23,038,"LOC: "+AllTrim(aProduto[7]),"R","1","001,001")
			
			If(cOp<>'' .and. !Empty(cOp))
				MSCBSAY(21,038,AllTrim("OP: "+cOp),"R","1","001,001")	
			EndIf

			MSCBSAY(20,038,AllTrim("MADE IN "+AllTrim(aProduto[5])+" BY ATHENA"),"R","0","001,001")	

			MSCBSAY(17,038,AllTrim("APLICACOES:"),"R","1","002,001")	

			While (j<=6 .and. j<=Len(aAplicacao))
					MSCBSAY(nPsLnCl1E3,038,AllTrim(aAplicacao[j]),"R","1","001,001")	
					nPsLnCl1E3-=2
					j+=1
			EndDo

			j:=1
			nPsLnCl1E3:=15

			fInsereZ63({AllTrim(aProduto[1]),cOp})
			i+=1
		EndIf
					        
		cResult := MSCBEND()
		MemoWrit('VED482BC',cResult)
		
	EndDo		
		
Return

/*/{Protheus.doc} fEtExGrand
	(Impressão da etiqueta extra grande.)
	@type  Static Function
	@author Willian Wamser
	@since 23/01/2023
	@version 1.0.0
	@param aProduto, Array, Array com os dados do produto
	@param aAplicacao, Array, Array com os dados das aplicações do produto
	@param nQtdEtique, Númerico, Quantidade de impressões da etiqueta
	@param cOp, String, código da OP
	@return nil
/*/

Static Function fEtExGrand(aProduto,aAplicacao,nQtdEtique,cOp,nQuant)
	****************************************

	Local _cPorta := "LPT1:9600,n,8,1"
	Local i:=1
	Local j:=1
		
	Local nPsLnCl1E1:=82
	Local nPsLnCl2E1:=82
	
	Local nPsLnCl1E2:=29
	Local nPsLnCl2E2:=29
		
	//Local cBarCode:=""
			
	/*
	aProduto
		1 - B1_COD
		2 - B1_DSCP1
		3 - B1_DSCESP1
		4 - SYA_DESCR
		5 - B1_YCODEAN
		6 - B1_UM
	*/

	/*
	aAplicacao
		1 - Modelo
	*/

	While(i<=nQtdEtique)

		/*cBarCode:=StrTran(FWTimeStamp(2),'/','')
		cBarCode:=StrTran(cBarCode,':','')
		cBarCode:=StrTran(cBarCode,'-','')*/

		MSCBPRINTER("ARGOX",_cPorta,Nil,) //Seta tipo de impressora
		MSCBCHKSTATUS(.F.)
		MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta

		//1ª ETIQUETA
		MSCBSAY(100,077,AllTrim(aProduto[1]),"R","2","001,002")	
		
		MSCBSAYBAR(096,040,AllTrim(aProduto[4]),"R","F",6,.F.,.T.,,,1,3,.F.)

		MSCBSAY(097,077,AllTrim(aProduto[2]),"R","2","001,001")	
		
		MSCBSAY(094,077,AllTrim(aProduto[3]),"R","2","001,001")	
		
		MSCBSAY(091,077,AllTrim("FAB.:"+DTOC(dDataBase)),"R","1","001,001")	
		MSCBSAY(091,038,AllTrim("MADE IN "+AllTrim(aProduto[5])+" BY ATHENA"),"R","1","001,001")	

		MSCBSAY(089,077,"QTD: "+StrZero(nQuant,5)+" "+aProduto[6],"R","1","001,001")
		
		MSCBSAY(087,077,"LOC: "+AllTrim(aProduto[7]),"R","1","001,001")
		
		If(cOp<>'' .and. !Empty(cOp))
			MSCBSAY(089,038,AllTrim("OP: "+cOp),"R","1","001,001")	
		EndIf

		MSCBSAY(084,077,AllTrim("APLICACOES:"),"R","1","001,001")	

		While (j<=13 .and. j<=Len(aAplicacao))
				MSCBSAY(nPsLnCl1E1,077,AllTrim(aAplicacao[j]),"R","1","001,001")	
				nPsLnCl1E1-=2
				j+=1
		EndDo
		nPsLnCl1E1:=82

		While (j<=26 .and. j<=Len(aAplicacao))
				MSCBSAY(nPsLnCl2E1,038,AllTrim(aAplicacao[j]),"R","1","001,001")	
				nPsLnCl2E1-=2
				j+=1
		EndDo
		j:=1
		nPsLnCl2E1:=82
		fInsereZ63({AllTrim(aProduto[1]),cOp})		
		i+=1
		
		If(i<=nQtdEtique)
			//2ª ETIQUETA
			MSCBSAY(047,077,AllTrim(aProduto[1]),"R","2","001,002")
			MSCBSAYBAR(043,040,AllTrim(aProduto[4]),"R","F",6,.F.,.T.,,,1,3,.F.)
			
			MSCBSAY(044,077,AllTrim(aProduto[2]),"R","2","001,001")	
			MSCBSAY(041,077,AllTrim(aProduto[3]),"R","2","001,001")	
			
			MSCBSAY(038,077,AllTrim("FAB.:"+DTOC(dDataBase)),"R","1","001,001")	
			MSCBSAY(038,038,AllTrim("MADE IN "+AllTrim(aProduto[5])+" BY ATHENA"),"R","1","001,001")	
			
			MSCBSAY(036,077,"QTD: "+StrZero(nQuant,5)+" "+aProduto[6],"R","1","001,001")
		
			MSCBSAY(034,077,"LOC: "+AllTrim(aProduto[7]),"R","1","001,001")

			If(cOp<>'' .and. !Empty(cOp))
				MSCBSAY(036,038,AllTrim("OP: "+cOp),"R","1","001,001")	
			EndIf

			MSCBSAY(031,077,AllTrim("APLICACOES:"),"R","1","001,001")

			While (j<=13 .and. j<=Len(aAplicacao))
				MSCBSAY(nPsLnCl1E2,077,AllTrim(aAplicacao[j]),"R","1","001,001")	
				nPsLnCl1E2-=2
				j+=1
			EndDo
			nPsLnCl1E2:=29

			While (j<=26 .and. j<=Len(aAplicacao))
				MSCBSAY(nPsLnCl2E2,038,AllTrim(aAplicacao[j]),"R","1","001,001")	
				nPsLnCl2E2-=2
				j+=1
			EndDo
			j:=1
			nPsLnCl2E2:=29

			fInsereZ63({AllTrim(aProduto[1]),cOp})
			i+=1
		EndIf	
					        
		cResult := MSCBEND()
		MemoWrit('VED482BC',cResult)
		
	EndDo
			
Return

/*/{Protheus.doc} conAplicac
	(Função que obtém todas as aplicações do produto repassado via parâmetro)
	@type  Static Function
	@author Willian Wamser
	@since 23/01/2023
	@version 1.0.0
	@param cProduto, String, código do produto
	@return aRetorno, Array, Array com todas as aplicações do produto.
/*/
Static Function conAplicac(cProduto)
	
	Local cQuery:=""
	Local aRetorno:={}

	cQuery+=" SELECT "
    cQuery+="      Z03_DESCRI+' ('+Z35_ANOINI+'-'+Z35_ANOFIM+')' as MODELO "
    cQuery+=" FROM  "
    cQuery+=" 	"+RetSqlName("Z35")+" Z35 "
    cQuery+=" 		INNER JOIN "+RetSqlName("Z01")+" Z01 ON "
    cQuery+=" 			Z35.Z35_FABRIC=Z01.Z01_CODIGO AND Z01.D_E_L_E_T_<>'*' AND Z01.Z01_FILIAL='"+xFilial("Z01")+"' "
    cQuery+=" 		INNER JOIN "+RetSqlName("Z03")+" Z03 ON "
    cQuery+=" 			Z35.Z35_MODELO=Z03.Z03_CODIGO AND Z03.D_E_L_E_T_<>'*' AND Z03.Z03_FILIAL='"+xFilial("Z03")+"' "
    cQuery+=" WHERE "
    cQuery+=" 	 Z35.D_E_L_E_T_<>'*' "
    cQuery+=" 	 AND "
    cQuery+=" 	 Z35.Z35_FILIAL='"+xFilial("Z35")+"' "
    cQuery+=" 	 AND "
    cQuery+=" 	 Z35.Z35_PRODUT='"+cProduto+"' "


    If Select("QRYZ35") <> 0'
		QRYZ35->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYZ35"
    
	While(QRYZ35->(!Eof()))
       
		AAdd(aRetorno,AllTrim(QRYZ35->MODELO))
		
        QRYZ35->(Dbskip())
    EndDo

Return aRetorno

/*/{Protheus.doc} conDados
	(Função que consulta o produto ou OP repassada via parâmetro e retorna os dados em um array.)
	@type  Static Function
	@author Willian Wamser
	@since 23/01/2023
	@version 1.0.0
	@param cProduto, Array, código do produto
	@param cOp, String, código da OP
	@return aRetorno, Array, array com todos os dados do produto.
/*/
Static Function conDados(cProduto,cOp)
	
	Local cQuery:=""
	Local aRetorno:={}

	cQuery+=" SELECT "
    cQuery+=" 	 B1_COD, "
    cQuery+=" 	 B1_YCODEAN, "
    cQuery+=" 	 B1_DSCP1, "
    cQuery+=" 	 B1_DSCESP1, "
    cQuery+=" 	 YA_DESCR, "
	cQuery+=" 	 B1_UM, "
	cQuery+=" 	 B1_LOCFIS "
    cQuery+=" FROM  "
    cQuery+=" 	"+RetSqlName("SB1")+" SB1 "
    cQuery+=" 	    LEFT JOIN "+RetSqlName("SYA")+" SYA ON
	cQuery+=" 	        SYA.YA_CODGI=SB1.B1_PAIS AND SYA.D_E_L_E_T_<>'*' AND SYA.YA_FILIAL='"+xFilial("SYA")+"'
	
	If(cOp<>"" .and. !Empty(cOp))
		cQuery+=" 	    INNER JOIN "+RetSqlName("SC2")+" SC2 ON SC2.C2_PRODUTO = SB1.B1_COD "
		cQuery+=" 	        AND SC2.D_E_L_E_T_ <> '*' "
		cQuery+="        	AND SC2.C2_FILIAL = '"+xFilial("SC2")+"' "
    EndIf
	
	cQuery+=" WHERE "
    cQuery+=" 	 SB1.D_E_L_E_T_<>'*' "
    cQuery+=" 	 AND "
    cQuery+=" 	 SB1.B1_FILIAL='"+xFilial("SB1")+"' "
    cQuery+=" 	 AND "
    cQuery+=" 	 SB1.B1_MSBLQL<>'1' "
    cQuery+=" 	 AND "

	If(cProduto<>"" .and. !Empty(cProduto))

    	cQuery+=" 	 SB1.B1_COD='"+AllTrim(cProduto)+"' "

	ElseIf(cOp<>"" .and. !Empty(cOp))

		cQuery+="	 SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN='"+cOp+"'"

	EndIf

    If Select("QRYSB1") <> 0'
		QRYSB1->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSB1"
    
	If(QRYSB1->(!Eof()))
       
		AAdd(aRetorno,AllTrim(QRYSB1->B1_COD))
		AAdd(aRetorno,AllTrim(QRYSB1->B1_DSCP1))
		AAdd(aRetorno,AllTrim(QRYSB1->B1_DSCESP1))
		AAdd(aRetorno,AllTrim(QRYSB1->B1_YCODEAN))
		AAdd(aRetorno,AllTrim(QRYSB1->YA_DESCR))
		AAdd(aRetorno,AllTrim(QRYSB1->B1_UM))
		AAdd(aRetorno,AllTrim(QRYSB1->B1_LOCFIS))
		    
    EndIf

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  VED482 ºAutor ³ Willian Wamser     		º Data ³ 11/11/21 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para alimentar os dados na tabela SBE010   	      º±±
±±ºDesc.     ³ com os dados.									   	      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*/{Protheus.doc} fProcessa
	(Função para processar e validar os dados dos parâmetros.)
	@type  Static Function
	@author Willian Wamser
	@since 23/01/2023
	@version 1.0.0
	@return nil
/*/

Static Function fInsereZ63(aDados)
		
	Begin Transaction
		
		Reclock("Z63",.T.)

			Z63->Z63_FILIAL=xFilial("Z63")
			Z63->Z63_PRODUT:=aDados[1]
			Z63->Z63_OP:=aDados[2]
			Z63->Z63_DTCADA:=Date()
			Z63->Z63_HRCADA:=Time()
			Z63->Z63_NUSUCA:=UsrRetName(RetCodUsr())
		
		Z63->(MSUnlock())
	
	End Transaction

Return
