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
		U_xPutSx1(cPerg,"07","Campo Compativel" ,"","","mv_ch7","N",4,0,1,"C","","","","","mv_par07","Aplicacao","","","","Desc LI","","",/*"Grande"*/"","","",/*"Extra Grande"*/"","","","","","",{""},{""})
Return

/*/{Protheus.doc} VED493
	(Impressao de etiqueta de produtos para embalagens de produtos e caixas.)
	@type  Static Function
	@author Willian Wamser
	@since 22/05/2024
	@version 1.0.0
	@return nil
/*/

User Function VED493()
	******************************************
	Private cPerg  := ""

	cPerg:="VED493"
	fAjusSX1(cPerg)
		
	If(Pergunte(cPerg,.T.))

		If(Empty(mv_par02) .or. mv_par02=='')
			Aviso("Inconsistência","A quantidade de etiquetas a ser impressa não pode ser vazio. Por favor, verifique.",{"Ok"})
			U_VED493()
			Return
		
		Endif

		If(Val(mv_par02)<=0)
			Aviso("Inconsistência","A quantidade de etiquetas a ser impressa não pode ser menor ou igual a zero. Por favor, verifique.",{"Ok"})
			U_VED493()
			Return
		
		Endif				
		        
		If((!Empty(mv_par03) .and. mv_par03<>'') .and. !U_fConsOP(mv_par03))
			Aviso("Inconsistência","O código da OP é inválido. Por favor, verifique.",{"Ok"})
			U_VED493()
			Return
		Endif	
		
        If((Empty(mv_par03) .or. mv_par03=='') .and. (Empty(mv_par04) .or. mv_par04==''))
			Aviso("Inconsistência","O parâmetro 'OP' ou 'Produto' deve ser preenchido. Por favor, verifique.",{"Ok"})
			U_VED493()
			Return
		
		Endif

		If((Empty(mv_par03) .or. AllTrim(mv_par03)=='') .and. !U_ConsProd(mv_par04))
			Aviso("Inconsistência","O código do produto é inválido. Por favor, verifique.",{"Ok"})
			U_VED493()
			Return
		Endif	
        fProcessa()
		U_VED493()
	Else
		Aviso("Etiqueta de retrabalho da Opus","Operação abortada.",{"Ok"})
	EndIf
	
Return

/*/{Protheus.doc} fProcessa
	(Função para processar e validar os dados dos parâmetros.)
	@type  Static Function
	@author Willian Wamser
	@since 22/05/2024
	@version 1.0.0
	@return nil
/*/

Static Function fProcessa()

    Local aDados:={}
        	
	aDados:=conDados(mv_par04,mv_par03)
	
	If(Len(aDados)>0)
					
		If(mv_par01=1)
			fEtPequena(aDados, Val(mv_par02),AllTrim(mv_par03),mv_par06)
		ElseIf(mv_par01=2)
			Aviso("Etiqueta de retrabalho da Opus","Etiqueta média não desenvolvida.",{"Ok"})
		ElseIf(mv_par01=3)
			Aviso("Etiqueta de retrabalho da Opus","Etiqueta grande não desenvolvida.",{"Ok"})
		ElseIf(mv_par01=4)
			Aviso("Etiqueta de retrabalho da Opus","Etiqueta extra grande não desenvolvida.",{"Ok"})
		EndIf
	
	EndIf

Return 

/*/{Protheus.doc} fEtPequena
	(Impressão da etiqueta pequena.)
	@type  Static Function
	@author Willian Wamser
	@since 22/05/2024
	@version 1.0.0
	@param aDados, Array, Array com os dados do produto
	@param aAplicacao, Array, Array com os dados das aplicações do produto
	@param nQtdEtique, Númerico, Quantidade de impressões da etiqueta
	@param cOp, String, código da OP
	@return nil
/*/

Static Function fEtPequena(aDados,nQtdEtique,cOp,nQuant)
****************************************

	Local _cPorta := "LPT1:9600,n,8,1"
	Local i:=1
	Local j:=1
			
	/*
	aDados
		1 - B1_CODBAR
		2 - DESCRICAO
		3 - INGLES
		4 - ESPANHOL
		5 - B1_APLIC
		6 - B1_YCODEAN
		7 - B1_LOCFIS
        8 - B1_PAISDES
		9 - B1_UN
	*/

	While(i<=nQtdEtique)

		MSCBPRINTER("ARGOX",_cPorta,Nil,) //Seta tipo de impressora
		MSCBCHKSTATUS(.F.)
		MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta

		//1ª ETIQUETA
		MSCBSAY(55,55,SUBSTR(AllTrim(aDados[2]),1,31),"N","2","001,001")	
		
		MSCBSAY(55,52,SUBSTR(AllTrim(aDados[3]),1,31),"N","2","001,001")	
		
		MSCBSAY(55,49,SUBSTR(AllTrim(aDados[4]),1,31),"N","2","001,001")	

		MSCBSAY(55,44,SUBSTR(ALLTRIM(aDados[5]),1,29),"N","2","001,001")	
		MSCBSAY(55,41,SUBSTR(ALLTRIM(aDados[5]),30,30),"N","2","001,001")	
		MSCBSAY(55,38,SUBSTR(ALLTRIM(aDados[5]),60,30),"N","2","001,001")	
		MSCBSAY(55,35,SUBSTR(ALLTRIM(aDados[5]),90,30),"N","2","001,001")	
		MSCBSAY(55,32,SUBSTR(ALLTRIM(aDados[5]),120,30),"N","2","001,001")	
		MSCBSAY(55,29,SUBSTR(ALLTRIM(aDados[5]),150,30),"N","2","001,001")	
		MSCBSAY(55,26,SUBSTR(ALLTRIM(aDados[5]),180,30),"N","2","001,001")	
		MSCBSAY(55,23,SUBSTR(ALLTRIM(aDados[5]),210,30),"N","2","001,001")	
				
		MSCBSAY(55,18,ALLTRIM(aDados[1]),"N","3","001,001")	

		MSCBSAY(55,16,AllTrim("Data:"+DTOC(dDataBase)+" Hora:"+TIME()),"N","1","001,001")	
		MSCBSAY(55,14,"QTD: "+StrZero(nQuant,5)+" "+AllTrim(aDados[9])+" LOC: "+AllTrim(aDados[7]),"N","1","001,001")
		MSCBSAY(55,12,AllTrim("MADE IN "+AllTrim(aDados[8])),"N","1","001,001")	
		
		If(cOp<>'' .and. !Empty(cOp))
			MSCBSAY(55,10,AllTrim("OP: "+cOp),"N","1","001,001")	
		EndIf

		MSCBSAYBAR(65,2,AllTrim(aDados[6]),"N","F",5,.F.,.T.,,,1,2,.F.)
		
		j:=1
		
		i+=1
		
		If(i<=nQtdEtique)
			//2ª ETIQUETA
			
			MSCBSAY(03,55,SUBSTR(AllTrim(aDados[2]),1,31),"N","2","001,001")	
		
			MSCBSAY(03,52,SUBSTR(AllTrim(aDados[3]),1,31),"N","2","001,001")	
			
			MSCBSAY(03,49,SUBSTR(AllTrim(aDados[4]),1,31),"N","2","001,001")	

			MSCBSAY(03,44,SUBSTR(ALLTRIM(aDados[5]),1,29),"N","2","001,001")	
			MSCBSAY(03,41,SUBSTR(ALLTRIM(aDados[5]),30,30),"N","2","001,001")	
			MSCBSAY(03,38,SUBSTR(ALLTRIM(aDados[5]),60,30),"N","2","001,001")	
			MSCBSAY(03,35,SUBSTR(ALLTRIM(aDados[5]),90,30),"N","2","001,001")	
			MSCBSAY(03,32,SUBSTR(ALLTRIM(aDados[5]),120,30),"N","2","001,001")	
			MSCBSAY(03,29,SUBSTR(ALLTRIM(aDados[5]),150,30),"N","2","001,001")	
			MSCBSAY(03,26,SUBSTR(ALLTRIM(aDados[5]),180,30),"N","2","001,001")	
			MSCBSAY(03,23,SUBSTR(ALLTRIM(aDados[5]),210,30),"N","2","001,001")	
					
			MSCBSAY(03,18,ALLTRIM(aDados[1]),"N","3","001,001")	

			MSCBSAY(03,16,AllTrim("Data:"+DTOC(dDataBase)+" Hora:"+TIME()),"N","1","001,001")	
			MSCBSAY(03,14,"QTD: "+StrZero(nQuant,5)+" "+AllTrim(aDados[9])+" LOC: "+AllTrim(aDados[7]),"N","1","001,001")
			MSCBSAY(03,12,AllTrim("MADE IN "+AllTrim(aDados[8])),"N","1","001,001")	
			
			If(cOp<>'' .and. !Empty(cOp))
				MSCBSAY(03,10,AllTrim("OP: "+cOp),"N","1","001,001")	
			EndIf

			MSCBSAYBAR(13,2,AllTrim(aDados[6]),"N","F",5,.F.,.T.,,,1,2,.F.)
			j:=1
			i+=1
		EndIf
			        
		cResult := MSCBEND()
		MemoWrit('VED493BC',cResult)
		
	EndDo		
		
Return

/*/{Protheus.doc} conDados
	(Função que consulta o produto ou OP repassada via parâmetro e retorna os dados em um array.)
	@type  Static Function
	@author Willian Wamser
	@since 22/05/2024
	@version 1.0.0
	@param cProduto, Array, código do produto
	@param cOp, String, código da OP
	@return aRetorno, Array, array com todos os dados do produto.
/*/
Static Function conDados(cProduto,cOp)
	
	Local cQuery:=""
	Local aRetorno:={}
	Local cAplicacao:=""

	Private INCLUI:=.F.

	cQuery+=" SELECT TOP 1 "
	cQuery+="     SB1.B1_CODBAR, "
	cQuery+="     SB1.B1_DSCP1 DESCRICAO, "
	cQuery+="     SB1.B1_DSCIT1 ITALIANO, "
	cQuery+="     SB1.B1_DSCESP1 ESPANHOL, "
	cQuery+="     SB1.B1_DSCIN1 INGLES, "
	cQuery+="     SB1.B1_APLIC, "
	cQuery+="     SB1.B1_DESC_GI, "
	cQuery+="     SB1.B1_YCODEAN, "
	cQuery+="     SB1.B1_LOCFIS, "
	cQuery+="     SB1.B1_UM, "
	cQuery+="     SC2.C2_NUM + SC2.C2_ITEM + SC2.C2_SEQUEN OPERACAO, "
	cQuery+="     SZV.ZV_GEN01 TEXTO, "
	cQuery+="     SZV.ZV_GEN02 TEXTO2, "
	cQuery+="     SZV.ZV_GEN03 TEXTO3, "
	cQuery+="     SB1.B1_PAISDES, "
	cQuery+="     SZV.ZV_GEN04 TEXTO4, "
	cQuery+="     SZV.ZV_GEN05 TEXTO5, "
	cQuery+="     SZV.ZV_GEN06 TEXTO6, "
	cQuery+="     SC2.C2_CLIENTE CLIENTE "
	
	cQuery+=" FROM "+RetSqlName("SB1")+" SB1 "
	cQuery+="	LEFT JOIN "+RetSqlName("SC2")+" SC2 ON "
	cQuery+="		SB1.B1_COD = SC2.C2_PRODUTO AND SC2.D_E_L_E_T_ <> '*' AND SC2.C2_FILIAL = '"+xFilial("SC2")+"'"
	
	cQuery+="	LEFT JOIN "+RetSqlName("SZV")+" SZV ON "
	cQuery+="		SB1.B1_GRVENDA = SZV.ZV_GRUPO AND SZV.D_E_L_E_T_ <> '*' AND SZV.ZV_FILIAL = '"+xFilial("SZV")+"'"

	cQuery+=" WHERE "
	cQuery+="     SB1.D_E_L_E_T_ <> '*' "
	cQuery+="     AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
	
	If(cProduto<>"" .and. !Empty(cProduto))
		cQuery+="     AND SB1.B1_COD='"+mv_par04+"' "
	ElseIf(cOp<>"" .and. !Empty(cOp))
		cQuery+="     AND SC2.C2_NUM + SC2.C2_ITEM + SC2.C2_SEQUEN = '"+mv_par03+"' "
	EndIf

    If Select("QRYSB1") <> 0'
		QRYSB1->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSB1"
    
	If(QRYSB1->(!Eof()))
       
		AAdd(aRetorno,AllTrim(QRYSB1->B1_CODBAR))
		AAdd(aRetorno,AllTrim(QRYSB1->DESCRICAO))
		AAdd(aRetorno,AllTrim(QRYSB1->INGLES))
		AAdd(aRetorno,AllTrim(QRYSB1->ESPANHOL))
		
		If(mv_par07=1)
			AAdd(aRetorno,AllTrim(QRYSB1->B1_APLIC))
		ElseIf(mv_par07=2)
			cAplicacao:=E_MSMM(QRYSB1->B1_DESC_GI)
			AAdd(aRetorno,AllTrim(cAplicacao))
		EndIf
		
		AAdd(aRetorno,AllTrim(QRYSB1->B1_YCODEAN))
		AAdd(aRetorno,AllTrim(QRYSB1->B1_LOCFIS))
        AAdd(aRetorno,AllTrim(QRYSB1->B1_PAISDES))
		AAdd(aRetorno,AllTrim(QRYSB1->B1_UM))		
		    
    EndIf

Return aRetorno
