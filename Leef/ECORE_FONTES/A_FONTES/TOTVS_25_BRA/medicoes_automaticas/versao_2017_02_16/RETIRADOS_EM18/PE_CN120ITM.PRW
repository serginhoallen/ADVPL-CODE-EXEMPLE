#Include "Protheus.ch"
#Include "Rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Funcao³CN120ITM  ³ Desenvolvimento: Ednei Silva     ³ Data ³11/10/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de entrada no encerramento da medicao para gravar    ³±±
±±³          ³ dados nas tabelas de pedidos de venda.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±± CN9 (Contratos)														  ³±±
±± CND (Cabecalho das medicoes) 										  ³±±
±± SC5 (Cabecalho do pedido de venda) 									  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/

User Function CN120ITM()		
local aAreaAnt  := getarea()
Local cAreaAnt := alias()
Local aCab  	:=PARAMIXB[1]
Local aItens	:=PARAMIXB[2]
Local cAliasCNE	:=PARAMIXB[3]
Local nL		:= 0
Local POSCONTRA	:=aScan(aCab,{|x| x[1] == "C5_MDCONTR" })
Local POSMEDICA	:=aScan(aCab,{|x| x[1] == "C5_MDNUMED" })
Local POSPLANIL	:=aScan(aCab,{|x| x[1] == "C5_MDPLANI" })
Local POSCLIENT	:=aScan(aCab,{|x| x[1] == "C5_CLIENTE" })
Local POSLOJA	:=aScan(aCab,{|x| x[1] == "C5_LOJACLI" })
//LOCAL POSITMED	:=aScan(aItens,{|x| x[1,1] == "C6_ITEMED" })

//IF FunName() $ "CNTA120|CNTA121"
IF FunName() $ "CNTA120"

	Private aCampos:={}
	
	aAdd(aCampos,{"C6_CCUSTO","C6_CLVL"  ,"C6_ITEMCC" ,"C6_EC05CR" ,"C6_EC06CR" ,"C6_EC07CR" ,"C6_EC08CR" ,"C6_EC09CR" ,"C6_CLORCC" ,"C6_OPERC" } )
	aAdd(aCampos,{"CNB_CC"	,"CNB_CLVL"  ,"CNB_ITEMCT","CNB_EC05CR","CNB_EC06CR","CNB_EC07CR","CNB_EC08CR","CNB_EC09CR","CNB_CLORCC","CNB_OPERC"} )
	aAdd(aCampos,{"Z3_CC" 	,"Z3_CLVL"   ,"Z3_ITEMCT" ,"Z3_EC05DB" ,"Z3_EC06DB" ,"Z3_EC07DB" ,"Z3_EC08DB" ,"Z3_EC09DB" ,"Z3_CLORCC" ,"Z3_OPERC" } )
	aAdd(aCampos,{"B1_CC" 	,"B1_CLORCAM","B1_ITEMCC" ,"B1_EC05CR" ,"B1_EC06CR" ,"B1_EC07CR" ,"B1_EC08CR" ,"B1_EC09CR" ,"B1_CLORCC" ,"B1_OPERC" } )
	aAdd(aCampos,{"" 	    ,"  "        ," "         ,"  "        ,"   "       ,"   "       ,"   "       ,"   "       ,"  "        ," " } )
	aAdd(aCampos,{"" 	    ,"  "        ," "         ,"  "        ,"   "       ,"   "       ,"   "       ,"   "       ,"  "        ," " } )
	//cabec da medicao
	CND->(dbSetOrder(4))
	CND->(dbSeek(xFilial("CND")+aCab[POSMEDICA,2]))
	
	//contratos
	CN9->(dbSetOrder(1))
	CN9->(dbSeek(xFilial("CN9")+CND->CND_CONTRA+CND->CND_REVISA))
	
	SZ3->(dbSetOrder(1))
	SZ3->(dbSeek( xFilial("SZ3") + CN9->CN9_ACNID ) )
	
	//planilha do contrato
	CNB->(dbSetOrder(1))
	CNB->(dbSeek(xFilial("CNB")+CND->CND_CONTRA+CND->CND_REVISA+aCab[POSPLANIL,2]+CNE->CNE_ITEM))
	
	//PRODUTO DA MEDICAO
	SB1->(dbSetOrder(1))
	SB1->(dbSeek( xFilial("SB1") + CNB->CNB_PRODUT ) )
	
	//CLIENTE
	SA1->(dbSetOrder(1))
	SA1->(dbSeek( xFilial("SA1") + aCab[POSCLIENT,2]+aCab[POSLOJA,2] ) )
	

	fQueEnt() //CND->CND_CONTRA, CND->CND_REVISA, CN9->CN9_ACNID,CNB->CNB_PRODUT, aCab[1,POSCLIENT] )
	
	cMsg:="Account ID:"+CN9->CN9_ACNID+Posicione("SZ3",1,xFilial("SZ3")+CN9->CN9_ACNID,"Z3_DESCRIC")+CHR(13)+CHR(10)
	cMsg+="Product:" +SB1->B1_DESC+CHR(13)+CHR(10)
	cMsg+=" "+CHR(13)+CHR(10)
	
	For nL:=1 to Len(aCampos[1])  
		Aadd(aItens[Len(aItens)],{aCampos[1,nL] ,aCampos[5,nL],nil})   
		SX3->(dbSetOrder(2))
		If SX3->(dbSeek( aCampos[1,nL] ))
			cDescri := X3DescriC()
		else
			cDescri :=aCampos[1,nL]
		End
		cMsg+=cDescri+'='+aCampos[5,nL]+" Origem = "+aCampos[6,nL]+chr(13)+chr(10)
	Next                                                            
	cMsg+="Unid Orcamen ="+SA1->A1_COD+" Origem = Account ID"+chr(13)+chr(10)
	
	Aadd(aItens[Len(aItens)],{"C6_UNIORC ",SA1->A1_COD,nil})
	Aadd(aItens[Len(aItens)],{"C6_EC10C ",CN9->CN9_ACNID,nil})
	
	MSGinfo(cMsg)
	
	/*
	
	Aadd(aItems,{"C6_CCUSTO"  ,aEntCtb[CCUSTO],nil})
	Aadd(aItems,{"C6_CLVL"  ,aEntCtb[CLVL],nil})*/
Endif

dbSelectArea(cAreaAnt)
restarea(aAreaAnt)
Return {aCab,aItens}
       
//-----------------------------------------------
Static Function fQueEnt( )
//-----------------------------------------------
Local nX			:= 0
Local nY			:= 0
Local lAchou		:= .F.
                         
/*
aAdd(aCampos,{"C6_CCUSTO","C6_CLVL"  ,"C6_ITEMCC" ,"C6_EC05CR" ,"C6_EC06CR" ,"C6_EC07CR" ,"C6_EC08CR" ,"C6_EC09CR" ,"C6_CLORCC" ,"C6_OPERC" } )
aAdd(aCampos,{"CNB_CC"	,"CNB_CLVL"  ,"CNB_ITEMCT","CNB_EC05CR","CNB_EC06CR","CNB_EC07CR","CNB_EC08CR","CNB_EC09CR","CNB_CLORCC","CNB_OPERC"} )
aAdd(aCampos,{"Z3_CC" 	,"Z3_CLVL"   ,"Z3_ITEMCT" ,"Z3_EC05CR" ,"Z3_EC06CR" ,"Z3_EC07CR" ,"Z3_EC08CR" ,"Z3_EC09CR" ,"Z3_CLORCC" ,"Z3_OPERC" } )
aAdd(aCampos,{"B1_CC" 	,"B1_CLORCAM","B1_ITEMCC" ,"B1_EC05CR" ,"B1_EC06CR" ,"B1_EC07CR" ,"B1_EC08CR" ,"B1_EC09CR" ,"B1_CLORCC" ,"B1_OPERC" } )
aAdd(aCampos,{"" 	    ,"  "        ," "         ,"  "        ,"   "       ,"   "       ,"   "       ,"   "       ,"  "        ," " } )
aAdd(aCampos,{"" 	    ,"  "        ," "         ,"  "        ,"   "       ,"   "       ,"   "       ,"   "       ,"  "        ," " } )
 */


// Array com os campos que serao gravados nas tabelas CNB, SZ3 e SB1
For nX := 1 to Len( aCampos[1] )
	
	lAchou := .F.
	
	//1o nivel  - CONTRATO
	If !Empty( CNB->&( aCampos[2,nX] ) ) // CNB->CNB_??
		aCampos[5,nX]:= CNB->&( aCampos[2,nX] ) 
		aCampos[6,nX]:= "Planilha do Contrato"
		lAchou	:= .T.
	EndIf
	

	//2o nivel - ACCOUNT ID
	If !lAchou // Se nao encontrou na CNB, procura na SZ3
		If !Empty( SZ3->&(aCampos[3,nX]) ) //  Z3_??
			aCampos[5,nX]:= SZ3->&( aCampos[3,nX] ) 
			aCampos[6,nX]:= "Account ID"
			lAchou	:= .T.
		EndIf
		
	EndIf
	
	//3o nivel 
	If !lAchou  // Se nao encontrou na SZ3, procura na SB1 DO PRODUTO DA MEDICAO
		
		If !Empty( SB1->&(aCampos[4,nX]) ) // SB1->B1_CC
			aCampos[5,nX]:= SB1->&( aCampos[4,nX] ) 
			aCampos[6,nX]:= "Cadastro de Produtos"
			lAchou	:= .T.
		EndIf
	END
	
	If !lAchou // Se nao encontrou nehum valor, adiciona uma string vazia
		aCampos[5,nX]:=""
		aCampos[6,nX]:= "Nenhuma Entidade Encontrada na Escadinha"
	EndIf 
	
	If nX==6 //ROLE      
		If Empty(aCampos[5,nX])
			aCampos[5,nX]:="0000000000"
			aCampos[6,nX]:= "Entidade Fixa pois não encontrou regra"
		End
	End
	If nX==7 //employeee
		If Empty(aCampos[5,nX])
			aCampos[5,nX]:="000000000"
			aCampos[6,nX]:= "Entidade Fixa pois não encontrou regra"
		End
	End
	
Next nX

Return 

