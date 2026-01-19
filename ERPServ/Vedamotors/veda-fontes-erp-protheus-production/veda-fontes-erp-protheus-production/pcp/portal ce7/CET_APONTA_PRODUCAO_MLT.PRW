#INCLUDE "PROTHEUS.CH" 
#INCLUDE "APWEBSRV.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"                   
#INCLUDE "TBICONN.CH"

WSSERVICE CET_APONTA_PRODUCAO_MLT Description "Servico responsavel pelo apontamento de produ็ใo. Integra็ใo Portal Apontamento x PCP Protheus"
WSDATA xEmpc 		as String
WSDATA xFilc 		as String
WSDATA xUsuario	as String
WSDATA xOPs			as String		OPTIONAL
WSDATA xOperacao	as String		OPTIONAL
WSDATA xRecurso	as String
WSDATA xProdutos	as String		OPTIONAL
WSDATA xIniFim		as String   OPTIONAL
WSDATA xData		as String
WSDATA xHora		as String
WSDATA xMotivo		as String		OPTIONAL
WSDATA xQtdProds	as String		OPTIONAL
WSDATA xQtdPerdas	as String		OPTIONAL
WSDATA xVetPerda	as String		OPTIONAL
WSDATA xVetTotal	as String		OPTIONAL
WSDATA cReturn	    as String		OPTIONAL
WSDATA xEmpenhos	as String OPTIONAL
WSDATA aDadosSH6	as stDadosSH6	OPTIONAL  
WSDATA xUltOper		as Boolean OPTIONAL  
WSDATA xPT			AS String  OPTIONAL                
WSDATA xLote		AS STRING OPTIONAL    
WSDATA xUsuarios    AS STRING OPTIONAL
WSDATA xIdIni		AS STRING OPTIONAL          
WSDATA xTpApon		AS STRING OPTIONAL              
wsdata XTempos		AS STRING OPTIONAL         
WSDATA XRetrab		As Boolean OPTIONAL
WSDATA xMotCodRef   As STRING OPTIONAL
WSDATA xImprod		As Boolean OPTIONAL
WSDATA xPosComp   As STRING OPTIONAL

WSMETHOD INICIAOP		Description "Registra o inicio de apontamento de uma OP"
WSMETHOD INICIASTP		Description "Registra o inicio de SETUP"
WSMETHOD FINALIZASTP	Description "Registra o fim de SETUP"
WSMETHOD INICIAIMP		Description "Registra o inicio de SETUP"
WSMETHOD PARAREC 		Description "Realiza registro de parada de recurso"

ENDWSSERVICE


/*******************************************************************************************************************
 *                                              Fun็๕es Auxiliares                                                 *
 *******************************************************************************************************************/
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfAponta   บAutor  ณEliandro Cardoso    บ Data ณ  22/10/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta o apontamento da produ็ใo                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fAponta(cOp,cOperac,cRecurso,cOperador,aItem,dDataIni,cHoraIni,dDataFim,cHoraFim,cMod, aEmpenhos, cPT, cLote, aUsuarios, cTpApon,cMotCodRef,cPosComp)
*****************************************************************************************************************************

Local i,x
Local cRetApon  := "NAO_OK"
Local cRoteiro 	:= ""
Local cQuery	:= ""
Local nPProduto := 2
Local nPQtdProd := 4
Local nPQtdPerda:= 5  
Local nPPerdas  := 6
Local nPTempo	:= 7
Local nPosUsu   := 0
Local nPMotPerda:= 1
Local nPQtdMPer := 2
Local aPerdas   := aItem[nPPerdas]
Local cProduto 	:= ""
Local nQuant   	:= 0
Local nPerdas  	:= 0
Local aAutoCab	:= {}
Local aItem
Local aAutoItem	:= {}
Local aIteTemp	:= {}
Local aCampos	:= {}
Local aErro		:= {}
Local cErro		:= "" 
Local aDados	:= {}
Local cHrStpIni := ""
Local cHrStpFim := ""
Local cTimeStp	:= ""        
Local cUpdt		:= ""
Local lDivMil	:=SuperGetMV("VD_PRDVMIL",.F.,.T.)  /// Divide por mil a quantidade digitada no apontamento de produ็ใo quando a unidade de medida do produto for Milheiro (ML)
Local lRegPerda	:=SuperGetMV("VD_PRDVPER",.F.,.T.)  /// Desconta da quantidade produzida a quantidade da perda
Local lValOpera	:=SuperGetMV("VD_VALOPER",.F.,.F.)  /// Valida quantidade da opera็ใo anterior
Local cTempo	:= ""              
Local nOpc681
Local lEncOP	:=SuperGetMV("VD_ENCOPPO",.F.,.F.)   //// Define se as OPs do portal devem ou nใo ser encerradas
Local nPosEmp

Private _CE7cPT:=cPT

//Conout("Entro na fun็ใo fAponta.")

cProduto 	:= Padr(aItem[nPProduto],TamSx3("B1_COD")[1])
nQuant   	:= aItem[nPQtdProd]
nPerdas  	:= aItem[nPQtdPerda]
cTempo		:= aItem[nPTempo]

/*conout("Produto: "+cProduto)
conout("Quantidade: "+Str(nQuant))
conout("Perdas: "+Str(nPerdas))
conout("Tempo: "+cTempo)*/
Conout("")

/*********************************************
 *REGRA 1: Hora fim 5 minutos                *
 *********************************************/
SC2->(dbSetOrder(1))
SC2->(dbSeek(xFilial("SC2") + cOp))

SB1->(dbSetOrder(1))
SB1->(dbSeek(xFilial("SB1") + cProduto))

If cEmpAnt=="01"
	If SB1->B1_TIPO<>"PA"
		If !lEncOP
			_CE7cPT	:="P"
			cPT		:="P"
		Endif
	Else
		If fLastOper(cOP, cOperac)
			If SC2->C2_QUJE+nQuant<=SC2->C2_QUANT .or. 	fHasMP(cOP)
				_CE7cPT	:="P"
				cPT		:="P"
			Endif
		Endif
	Endif
Endif		
Private lAutoErrNoFile:= .T.
Private	lMsErroAuto := .f.
Private	lMostraErro := .T.
		
// Como os empenhos serใo feitos de forma manual, verifico se o array de itens de empenho estแ presente
If len(aEmpenhos) > 0	                
	aDados	:= {}                            
	aAutoCab := {}
	aAdd(aAutoCab, {"D3_TM"      , "501"             , Nil})
	aAdd(aAutoCab, {"D3_EMISSAO" , dDataBase           , Nil})      
	
	FOR nPosEmp := 1 To LEN(aEmpenhos)
		// Caso quantidade empenhada seja diferente de 0 executa devolu็ใo/requisi็ใo
		If	aEmpenhos[nPosEmp][2] > 0  			
			aItem := {}
			
			aAdd(aItem, {"D3_FILIAL"  , xFilial("SD3")   						, Nil})
			aAdd(aItem, {"D3_OP"  , aEmpenhos[nPosEmp][3] , Nil  })						
			aAdd(aItem, {"D3_COD"    , aEmpenhos[nPosEmp][1] , Nil  })
			aAdd(aItem, {"D3_QUANT"  , aEmpenhos[nPosEmp][2] , Nil  })			
			aAdd(aItem, {"D3_CC"  , "099999999" , Nil  })								
			
			aAdd(aDados, aItem)					         
		Endif

	NEXT nPosEmp      
	         
	Private lAutoErrNoFile:= .T.
	Private	lMsErroAuto := .f.
	Private	lMostraErro := .T.

	conout("Executou a fun็ใo MATA241")		
	msExecAuto({|x,y| Mata241(x,y)},aAutoCab, aDados,3)

	MsUnlockAll()	

	If lMsErroAuto
	  	lRet:=.F.
		cErro := ""	
		aErro := GetAutoGRLog()
	
		For i := 1 To Len(aErro)
			cErro += aErro[i] + Chr(13)+Chr(10)
		Next i
		conout("Erro ao executar a fun็ใo MATA241")
		conout(cErro)
		
		    
  	 	cRetApon := "Erro na requisi็ใo de empenho: " + cErro
		SetSoapFault("Aten็ใo","Problema ao efetuar requisi็ใo de empenho: " + cErro)
		Return cRetApon
	Endif              	
Endif                                 

 If lDivMil
    If SB1->B1_UM=="ML"
		nQuant:=nQuant/1000   
		nPerdas:=nPerdas/1000
	Endif
Endif

/**

*******************************************
 *APONTAMENTO PRODUวรO (MODELO 2)            *
 *********************************************/
conout("nQuant: "+cvaltochar(nQuant))
conout("_7lImprod: "+cvaltochar(_7lImprod))
If nQuant > 0 .Or. _7lImprod
	
     If lValOpera

		cQuerySG2:=" SELECT G2_OPERAC, SUM(ISNULL(H6_QTDPROD,0)) H6_QTDPROD FROM "+RetSqlTab("SG2") 
		cQuerySG2+=" INNER JOIN "+RetSqlTab("SC2")+"  ON C2_FILIAL='"+xFilial("SC2")+"' AND C2_NUM='"+Subs(cOp,1,6)+"' AND C2_ITEM='"+Subs(cOp,7,2)+"' AND C2_SEQUEN='"+Subs(cOp,9,3)+"' AND "+RetSqlDel("SC2")
		cQuerySG2+=" LEFT JOIN "+RetSqlTab("SH6")+" ON H6_FILIAL='"+xFilial("SH6")+"' AND H6_OP=C2_NUM+C2_ITEM+C2_SEQUEN AND H6_OPERAC=G2_OPERAC AND "+RetSqlDel("SH6")
		cQuerySG2+=" WHERE "+RetSqlFil("SG2")+" AND "
		cQuerySG2+=" 	G2_PRODUTO=C2_PRODUTO AND "
		cQuerySG2+=" 	G2_CODIGO=(CASE WHEN C2_ROTEIRO=' ' THEN '01' ELSE C2_ROTEIRO END) AND G2_OPERAC<='"+cOperac+"' AND "+RetSqlDel("SG2")
		cQuerySG2+=" GROUP BY G2_OPERAC
		cQuerySG2+=" ORDER BY G2_OPERAC
		
		If Select("SG2VAL") <> 0
			SG2VAL->(dbCloseArea())
		Endif
	
		TCQuery cQuerySG2 Alias "SG2VAL" New  
	
	    If SG2VAL->(!Eof()) .And. !_7lImprod .AND. !_7lRetrab
	    	
	    	nOperAnt:=SG2VAL->H6_QTDPROD
			
	        nOperac :=0
		    While SG2VAL->(!Eof())
		    	nOperac++
		    	
				If SG2VAL->G2_OPERAC<cOperac
		            If SG2VAL->H6_QTDPROD<nQuant
///		            	conout("Primeiro IF: Operac "+SG2VAL->G2_OPERAC+ " (SG2VAL->H6_QTDPROD) "+cValToChar(SG2VAL->H6_QTDPROD) + " nQuant "+cValToChar(nQuant) )		            
				  	 	cRetApon := "Quantidade digitada ้ maior que a quantidade produzidas nas opera็๕es anteriores"
						SetSoapFault("Aten็ใo","Quantidade digitada ้ maior que a quantidade produzidas nas opera็๕es anteriores")
						Return cRetApon
		            Endif
					If SG2VAL->H6_QTDPROD<nOperAnt
	    				nOperAnt:=SG2VAL->H6_QTDPROD
					Endif
		        Else
		            If nOperac<>1 .and. (SG2VAL->H6_QTDPROD+nQuant)>nOperAnt                
///		            	conout("Segundo IF: Operac "+SG2VAL->G2_OPERAC+ " (SG2VAL->H6_QTDPROD+nQuant) "+cValToChar(SG2VAL->H6_QTDPROD+nQuant) + " nOperAnt "+cValToChar(nOperAnt) )
				  	 	cRetApon := "Quantidade digitada ้ maior que a quantidade produzidas nas opera็๕es anteriores"
						SetSoapFault("Aten็ใo","Quantidade digitada ้ maior que a quantidade produzidas nas opera็๕es anteriores")
						Return cRetApon
		            Endif
		        Endif
		    	SG2VAL->(DBSkip())
		    End
		
  		Endif

     Endif

	If cMod == "MOD2"         
/*
		cQuery := " SELECT ZH6_OP, ZH6_OPERAC, ZH6_MAT, ZH6_TIPO, ZH6_RECURS, COUNT(*) REGS "
		cQuery += " FROM "+RetSqlName("ZH6")+" ZH6 (NOLOCK) "
		cQuery += " WHERE "+RetSqlCond("ZH6")+" "
		cQuery += "		AND ZH6_OP = '"+cOP+"' "
		cQuery += "		AND ZH6_OPERAC = '"+cOperac+"' "
		cQuery += "		AND ZH6_RECURS = '"+cRecurso+"' "
		cQuery += "		AND ZH6_IDENT  = ' ' "
		cQuery += "		AND ZH6_TIPO  = 'A' "
		cQuery += " GROUP BY ZH6_OP, ZH6_OPERAC, ZH6_MAT, ZH6_TIPO, ZH6_RECURS "
		cQuery += " HAVING COUNT(*)>1 "

		If Select("ZH6DUP") <> 0
			ZH6DUP->(dbCloseArea())
		Endif

		TCQuery cQuery Alias "ZH6DUP" New
		
		If  ZH6DUP->(!Eof()) .and.  ZH6DUP->REGS>1
			lRet:=.F.
		    MsUnlockAll()
		    cRetApon := "Erro no registro das matrํculas para OP (MATRICULAS DUPLICADAS) " + cOP 
		    U_VDEnvMail("A OP/Operacao "+cOP+"/"+cOperac+" estแ com os registros duplicados na tabela ZH6 (verifique)",	"Op com ZH6 duplicado ","fabriciocargnin@engeplus.com.br",,,"OP ZH6")
		    Return	cRetApon	    
		Endif
*/	

/* Setup passou a ser gravado em um registro diferenciado em 25/06/2020

		cQuery := "SELECT R_E_C_N_O_ AS H6RECNO "
		cQuery += "FROM "+RetSqlName("SH6")+" SH6 (NOLOCK) "
		cQuery += "WHERE "+RetSqlCond("SH6")+" "
		cQuery += "AND H6_OP = '"+cOP+"' "
		cQuery += "AND H6_OPERAC = '"+cOperac+"' "
		cQuery += "AND H6_RECURSO = '"+cRecurso+"' "
		cQuery += "AND H6_HREFIM <> '' "
		cQuery += "AND H6_HREINI <> '' "
		cQuery += "AND H6_HORAINI = '' "
		cQuery += "AND H6_HORAFIN = '' "

		If Select("SH6REC") <> 0
			SH6REC->(dbCloseArea())
		Endif

		TCQuery cQuery Alias "SH6REC" New  

		If SH6REC->(!EOF())
			SH6->(dbGoTo(SH6REC->H6RECNO))
			RecLock("SH6",.F.)     
			
			cHrStpIni := SH6->H6_HREINI
			cHrStpFim := SH6->H6_HREFIM	 
			cTimeStp  :=SH6->H6_DIFREAL       			
			SH6->(DbDelete())			
			
			SH6->(MsUnLock())		
		Endif	
*/		
		
		Private lAutoErrNoFile:= .T.
		Private	lMsErroAuto := .f.
		Private	lMostraErro := .T.
        
        If lRegPerda
			nQuant-=nPerdas
			conout("nQuant: "+cvaltochar(nQuant))
        Endif
        
		aAutoCab := {}
		aAdd(aAutoCab,{"H6_FILIAL"  ,xFilial("SH6")    					, Nil})
		aAdd(aAutoCab,{"H6_OP"      ,Padr(cOP,TamSx3("H6_OP")[1])		, Nil})
		aAdd(aAutoCab,{"H6_PRODUTO" ,cProduto							, Nil})
		aAdd(aAutoCab,{"H6_RECURSO" ,cRecurso		 					, Nil})
		aAdd(aAutoCab,{"H6_OPERAC"  ,cOperac           					, Nil})
		If(_7lRetrab) 
			aAdd(aAutoCab,{"H6_QTDPROD" ,0    							, Nil})
		Else
			aAdd(aAutoCab,{"H6_QTDPROD" ,nQuant    						, Nil})
		EndIf
		aAdd(aAutoCab,{"H6_QTDPERD" ,nPerdas   							, Nil})		

		If(_7lRetrab) 
			aAdd(aAutoCab,{"H6_QTDEREP" ,nQuant    						, Nil})
			
		Else
			aAdd(aAutoCab,{"H6_QTDEREP" ,0    							, Nil})
		EndIf

///		aAdd(aAutoCab,{"H6_PT"      ,cPt								, Nil})  
		aAdd(aAutoCab,{"H6_PT"      ,"P"								, Nil})  
		aAdd(aAutoCab,{"H6_DTAPONT" ,dDatabase        					, Nil})		
		aAdd(aAutoCab,{"H6_DATAINI" ,dDataIni        					, Nil})
		aAdd(aAutoCab,{"H6_HORAINI" ,cHoraIni          					, Nil})
		aAdd(aAutoCab,{"H6_DATAFIN" ,dDataFim       	    			, Nil})
		aAdd(aAutoCab,{"H6_HORAFIN" ,cHoraFim          					, Nil})
		aAdd(aAutoCab,{"H6_HREINI" ,cHrStpIni          					, ".T."})
		aAdd(aAutoCab,{"H6_HREFIM" ,cHrStpFim          					, ".T."})				
		aAdd(aAutoCab,{"H6_DIFREAL" ,cTimeStp          					, ".T."})				
		aAdd(aAutoCab,{"H6_OPERADO" ,cOperador		    				, Nil})
		aAdd(aAutoCab,{"H6_LOCAL"   ,SC2->C2_LOCAL     					, Nil})
		aAdd(aAutoCab,{"H6_LOTE"      ,Padr(cLote,TamSx3("H6_LOTE")[1])	, Nil})     		
		aAdd(aAutoCab,{"H6_RATEIO"    ,100								 ,Nil})     		                                             
		aAdd(aAutoCab,{"H6_TPAPON"    ,cValToChar(cTpApon)  			 ,Nil})     
		
		If(nPerdas>0 .or. _7lRetrab)
			aAdd(aAutoCab,{"H6_CDRF"    ,cMotCodRef			  			 ,Nil})
		Else
			aAdd(aAutoCab,{"H6_CDRF"    ,""					  			 ,Nil})
		EndIf
		
		If(_7lRetrab) //Se for retrabalho
			aAdd(aAutoCab,{"H6_RETRABA"    ,"S"				  			 ,Nil})
			
			//Conout("Posicao componente: "+cPosComp)
			If(cPosComp<>"" .and. !Empty(cPosComp))
				aAdd(aAutoCab,{"H6_POSCOMP"    ,cPosComp	 			 ,Nil})
			Else
				aAdd(aAutoCab,{"H6_POSCOMP"    ,""			  			 ,Nil})
			EndIf

		Else	
			aAdd(aAutoCab,{"H6_RETRABA"    ,"N"				  			 ,Nil})
			aAdd(aAutoCab,{"H6_POSCOMP"    ,""				  			 ,Nil})
		EndIf

		If !Empty(cTempo)
			aAdd(aAutoCab,{"H6_TEMPO"    , cTempo			 ,Nil})     		                                             				
		Endif    
		
		nOpc681 := 3
		
		If _7lImprod       
			aAdd(aAutoCab,{"H6_HRIINI" ,cHoraIni          					, Nil}) 
			aAdd(aAutoCab,{"H6_HRIFIM" ,cHoraFim          					, Nil})		
			nOpc681 := 4
		Endif
		
//		aAdd(aAutoCab,{"AUTASKULT"  ,.T.									, Nil})

////		varinfo("a1", aAutoCab)

		//conout(aAutoCab <> NIL)
		conout("Opc: "+cvaltochar(nOpc681))
		conout("Executou a fun็ใo MATA681")		
		msExecAuto({|x,y| Mata681(x,y)},aAutoCab,nOpc681)
						
		If lMsErroAuto
			lRet:=.F.
	
			cErro := ""
			aErro := GetAutoGRLog()
			For i := 1 To Len(aErro)
				cErro += aErro[i] + Chr(13)+Chr(10)
			Next i
			conout("Erro ao executar a fun็ใo MATA681")
			conout(cErro)
		    MsUnlockAll()
		   cRetApon := "AP. PRODUวรO MOD2: " + cErro
		Else         
		
			cUpdt := " UPDATE ZH6010 "
			cUpdt += " SET ZH6_IDENT = '"+SH6->H6_IDENT+"' "                              
			cUpdt += " WHERE ZH6_FILIAL = '"+xFilial("SH6")+"' "
			cUpdt += " AND ZH6_OP = '"+SH6->H6_OP+"' "
			cUpdt += " AND ZH6_OPERAC = '"+SH6->H6_OPERAC+"' "
			cUpdt += " AND ZH6_RECURS = '"+SH6->H6_RECURSO+"' "
			cUpdt += " AND ZH6_IDENT = '' "											
			cUpdt += " AND D_E_L_E_T_ <> '*' "

			TCSQLExec(cUpdt)
		
			cRetApon := "OK"
		
		    If cPT=="T" .and. SH6->H6_PT<>"T"  /// Usuแrio selecionou apontamento total e OP nใo foi totalizada pois ainda existe saldo a produzir --> Chama rotina de encerramento
				
				Private lAutoErrNoFile:= .T.
				Private	lMsErroAuto := .f.
				Private	lMostraErro := .T.

		   	
		   		aAutoCab := {}
				aadd(aAutoCab,{"H6_OP" 		, SH6->H6_OP 		,NIL})
				aadd(aAutoCab,{"H6_PRODUTO" , SH6->H6_PRODUTO 	,NIL})
				aadd(aAutoCab,{"H6_SEQ" 	, SH6->H6_SEQ 		,NIL})
				
////				msExecAuto({|x,y| Mata681(x,y)},aAutoCab,3)
				conout("Executou a fun็ใo MATA680")		
				MsExecAuto({|x,Y|MATA680(aAutoCab,7)})
				
				
				If lMsErroAuto

				   conout("Erro ao executar a fun็ใo MATA680")
				   cRetApon := "AP. PRODUวรO MOD2: APONTAMENTO DE PRODUวรO REALIZADO MAS NรO FOI POSSIVEL ENCERRAR A OP. FAVOR CONTATAR  DEPARTAMENTO DE PCP E INFORMAR O NUMERO DA OP."

				Endif

				MsUnlockAll()

		    Endif

		Endif
	else // MOD1
//		conout('AP MODELO 1 TESTE PORTAL')              

		Private lAutoErrNoFile:= .T.
		Private	lMsErroAuto := .f.
		Private	lMostraErro := .T.
		
		// Cria SB2 caso nใo exista
     	dbSelectArea("SB2")
	   	dbSetOrder(1)
   		If !dbSeek(xFilial("SB2")+cProduto+SB1->B1_LOCPAD)
	      	CriaSB2(cProduto,SB1->B1_LOCPAD)
	         MsUnlock()
	    EndIf
	    
		aAutoCab := {}     		
		aAdd(aAutoCab,{"D3_FILIAL"	,xFilial("SD3")						, Nil})
		aAdd(aAutoCab,{"D3_OP"		,Padr(cOP,TamSx3("D3_OP")[1])		, ".T."})
		aAdd(aAutoCab,{"D3_DOC"		,SubStr(cOP,1,9)					, ".T."})
		aAdd(aAutoCab,{"D3_TM"		,"010"								, Nil})
		aAdd(aAutoCab,{"D3_COD"		,cProduto							, Nil})
		aAdd(aAutoCab,{"D3_LOCAL"	,SB1->B1_LOCPAD						,Nil})
		aAdd(aAutoCab,{"D3_UM"		,SB1->B1_UM							, Nil})
		aAdd(aAutoCab,{"D3_CONTA"	,SB1->B1_CONTA						, Nil})
		aAdd(aAutoCab,{"D3_GRUPO"	,SB1->B1_GRUPO						, Nil})
		aAdd(aAutoCab,{"D3_TIPO"	,SB1->B1_TIPO						, Nil})
		aAdd(aAutoCab,{"D3_QUANT"	,nQuant								, ".T."})
		aAdd(aAutoCab,{"D3_USUARIO",cOperador							, Nil})

		conout("Executou a fun็ใo MATA250")		
		msExecAuto({|x,y| Mata250(x,y)},aAutoCab,3)

		MsUnlockAll()	
				
		If lMsErroAuto
			lRet:=.F.              
			cErro := ""
			aErro := GetAutoGRLog()
			For i := 1 To Len(aErro)
				cErro += aErro[i] + Chr(13)+Chr(10)
			Next i
			conout("Erro ao executar a fun็ใo MATA250")
			conout(cErro)
		    
		   cRetApon := "AP. PRODUวรO MOD1: " + cErro
		Else
			cRetApon := "OK"
		Endif	
	endIf // cMOD
Endif
/*********************************************
 *APONTAMENTO PERDAS                         *
 *********************************************/
if cRetApon == "OK"
	
	if nPerdas > 0 .And. .F.
		SC2->(dbSetOrder(1))
		SC2->(dbSeek(xFilial("SC2") + cOp))
	
		SB1->(dbSetOrder(1))
		SB1->(dbSeek(xFilial("SB1") + SC2->C2_PRODUTO))
	
		aAutoCab := {}		
	
		aAdd(aAutoCab,{"BC_OP"      , cOP                 , NIL})
		aAdd(aAutoCab,{"BC_OPERAC"  , cOperac             , NIL})
		aAdd(aAutoCab,{"BC_RECURSO" , cRecurso            , Nil})
		
		aAutoItem := {}
		For i := 1 to Len(aPerdas)
	
				aIteTemp := {}
				aAdd(aIteTemp,{"BC_PRODUTO" , SC2->C2_PRODUTO     		, NIL})
				aAdd(aIteTemp,{"BC_LOCORIG" , SC2->C2_LOCAL      		, Nil})
				aAdd(aIteTemp,{"BC_QUANT"   , aPerdas[i][nPQtdMPer]	, NIL})
				aAdd(aIteTemp,{"BC_MOTIVO"  , aPerdas[i][nPMotPerda]	, NIL})
				aAdd(aIteTemp,{"BC_OPERADO" , cOperador           		, Nil})
				aAdd(aIteTemp,{"BC_DATA"    , dDataIni             	, Nil})
				aadd(aAutoItem,aIteTemp)
		Next i
		
		Private lAutoErrNoFile 	:= .T.
		Private lMsHelpAuto 	:= .T.
		Private lMsErroAuto 	:= .F.
	
		//S๓ aponta perda se for lan็ado no portal
		if Len(aAutoItem) > 0                                       
//			conout("Debug apontamento de perdas")
//			varinfo("A", aAutoCab)
//			varinfo("B", aAutoItem)
			conout("Executou a fun็ใo MATA685")		
			msExecAuto({|x,y,z| Mata685(x,y,z)},aAutoCab,aAutoItem,3)
	
			MsUnlockAll()	

		Endif
			
		If lMsErroAuto
			lRet:=.F.
					
			cErro:=""
			aErro := GetAutoGRLog()
			For i := 1 To Len(aErro)
				cErro += aErro[i] + Chr(13)+Chr(10)
			Next i
			conout("Erro ao executar a fun็ใo MATA685")	
			conout(cErro)
	    
		    cRetApon := "AP. PERDAS: " + cErro
		Else
			cRetApon := "OK"
		Endif          
    Endif
Endif

Return cRetApon


WSMETHOD PARAREC WSRECEIVE xEmpc, xFilc, xUsuario, xRecurso, xIniFim, xData, xHora, xMotivo  WSSEND aDadosSH6 WSSERVICE CET_APONTA_PRODUCAO_MLT
********************************************************************************************************************
Local lReturn  	:= .T.
Local cEmpc		:= ::xEmpc
Local cFilc		:= ::xFilc
Local cRecurso  := ::xRecurso
Local cIniFim	:= ::xIniFim
Local cData		:= ::xData
Local cHora		:= ::xHora
Local cMotivo	:= ::xMotivo
Local nCont		:= 0
Local i
Private lAutoErrNoFile := .T.
Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.

RpcSetType(3)
RpcSetEnv(cEmpc,cFilc,"","","PCP")

If cIniFim == "INI"
	
	cQuery := "SELECT * "
	cQuery += "FROM "+RetSqlName("SH6")+" SH6 (NOLOCK) "
	cQuery += "WHERE "+RetSqlCond("SH6")+" "
	cQuery += "AND H6_RECURSO = '"+cRecurso+"' "
	cQuery += "AND H6_DATAFIN = '' "
	cQuery += "AND (H6_OP <> '' OR H6_PRODUTO <> '') "
	
	If Select("TQRY") <> 0
		TQRY->(dbCloseArea())
	Endif
	
	TCQuery cQuery Alias "TQRY" New
	nCont := 0
	cInfo := ""
	While TQRY->(!EOF())
		If TQRY->H6_OP <> ''
			cInfo += "| OP: "+TQRY->H6_OP+"(Operac: "+TQRY->H6_OPERAC+")"
		else
			cInfo += "| PROD: "+TQRY->H6_PRODUTO+"(Operac: "+TQRY->H6_OPERAC+")"
		endIf
		nCont++
		TQRY->(dbSkip())
	EndDo
	
	If nCont > 0		
		SetSoapFault("Aten็ใo","Nใo ้ possํvel parar este recurso, pois o mesmo possui apontamentos iniciados. "+cInfo)
		Return .F.		
	else
		TQRY->(dbCloseArea())
	endIf	
	
//	conout("1. Inicio da SH6 em RECLOCK no Recurso")
	RecLock("SH6",.T.)
	SH6->H6_FILIAL := xFilial("SH6")
	SH6->H6_RECURSO:= cRecurso
	SH6->H6_DATAINI:= CtoD(cData)
	SH6->H6_HORAINI:= cHora
	SH6->H6_MOTIVO := cMotivo
	SH6->(MsUnLock())
	
	nCont++
	AAdd( ::aDadosSH6:aDados, WSClassNew( "itensSH6" ) )
	//Alimentando campos de retorno do Ws
	::aDadosSH6:aDados[ nCont ]:CodOP	  		:= ''
	::aDadosSH6:aDados[ nCont ]:CodOperacao 	:= ''
	::aDadosSH6:aDados[ nCont ]:CodRecurso 		:= cRecurso
	::aDadosSH6:aDados[ nCont ]:DataIni 		:= CtoD(cData)     
	::aDadosSH6:aDados[ nCont ]:HoraIni 		:= cHora
	::aDadosSH6:aDados[ nCont ]:DataFin 		:= StoD('')
	::aDadosSH6:aDados[ nCont ]:HoraFin 		:= ''
	::aDadosSH6:aDados[ nCont ]:QtdProd 		:= 0
	::aDadosSH6:aDados[ nCont ]:QtdPerd 		:= 0	

	MsUnlockAll()	

else	
	Begin Transaction
	
	cQuery := "SELECT *,R_E_C_N_O_ AS H6RECNO "
	cQuery += "FROM "+RetSqlName("SH6")+" SH6 (NOLOCK) "
	cQuery += "WHERE "+RetSqlCond("SH6")+" "
	cQuery += "AND H6_RECURSO = '"+cRecurso+"' "
	cQuery += "AND H6_OP = '' "
	cQuery += "AND H6_DATAFIN = ''"
	
	If Select("SH6REC") <> 0
		SH6REC->(dbCloseArea())
	Endif
	
	TCQuery cQuery Alias "SH6REC" New
	nCont := 0
	While SH6REC->(!EOF())
		nCont++
		cRecSH6 = SH6REC->H6RECNO
		cDataIni= SH6REC->H6_DATAINI
		cHoraIni= SH6REC->H6_HORAINI
		cMotivo = SH6REC->H6_MOTIVO
		SH6REC->(dbSkip())
	EndDo

	If nCont == 0
		SetSoapFault("Aten็ใo","Inicio de parada nใo encontrado!")
        DisarmTransaction()
		MsUnlockAll()
		Return .F.
	else
		SH6REC->(dbCloseArea())
	endIf
	SH6->(dbGoTo(cRecSH6))
	RecLock("SH6",.F.)
	SH6->(DbDelete())
	SH6->(MsUnLock())
///	conout("2. Inicio da SH6 em RECLOCK no Recurso |"+cQuery+"|"+cDataIni)

	Private	lMsErroAuto := .f.
	Private	lMostraErro := .T.

	aVetor := {{"H6_RECURSO",cRecurso		,NIL},;
				{"H6_DTAPONT"	,CtoD(cData)	,NIL},;
				{"H6_DATAINI"	,StoD(cDataIni),NIL}, ;
				{"H6_DATAFIN"	,CtoD(cData)	,NIL}, ;           
				{"H6_HORAINI"	,cHoraIni		,NIL},;           
				{"H6_HORAFIN"	,cHora			,NIL},;
				{"H6_MOTIVO"	,cMotivo			,NIL},;
				{"INDEX"			,2					,NIL}}
	MSExecAuto({|x,y| mata682(x,y)},aVetor,3)

	
	If lMsErroAuto
		DisarmTransaction()
		MsUnlockAll()
		cErro := ""
		aErro := GetAutoGRLog()
		For i := 1 To Len(aErro)
			cErro += aErro[i] + Chr(13)+Chr(10)
		Next i
	    
	    cRet := "PARADA DE RECURSO: " + cErro	
			
		SetSoapFault("Aten็ใo",cRet)
		
		MsUnlockAll()	

		Return .F.
	Else
		cRet := "OK"
		nCont := 1
		AAdd( ::aDadosSH6:aDados, WSClassNew( "itensSH6" ) )
		//Alimentando campos de retorno do Ws
		::aDadosSH6:aDados[ nCont ]:CodOP	  		:= ''
		::aDadosSH6:aDados[ nCont ]:CodOperacao 	:= ''
		::aDadosSH6:aDados[ nCont ]:CodRecurso 	:= cRecurso
		::aDadosSH6:aDados[ nCont ]:DataIni 		:= StoD(cDataIni)
		::aDadosSH6:aDados[ nCont ]:HoraIni 		:= cHoraIni
		::aDadosSH6:aDados[ nCont ]:DataFin 		:= CtoD(cData)
		::aDadosSH6:aDados[ nCont ]:HoraFin 		:= cHora
		::aDadosSH6:aDados[ nCont ]:QtdProd 		:= 0
		::aDadosSH6:aDados[ nCont ]:QtdPerd 		:= 0	
	Endif
	
	End Transaction

	MsUnlockAll()	

endIf


::cReturn := "Recurso parado com sucesso!"

Return lReturn

WSMETHOD INICIASTP WSRECEIVE xEmpc, xFilc, xUsuario, xOPs, xProdutos, xOperacao, xRecurso, xData, xHora, xUsuarios, xIdIni  WSSEND aDadosSH6 WSSERVICE CET_APONTA_PRODUCAO_MLT
*************************************************************************************************************************************************************************
Local lReturn  	:= .T.
Local cEmpc			:= ::xEmpc
Local cFilc			:= ::xFilc
Local cOperador 	:= ::xUsuario
Local cOPs			:= ::xOPs
Local cProdutos		:= ::xProdutos        
Local cIdIni		:= ::xIdIni
Local cOperacao		:= ::xOperacao
Local cRecurso  	:= ::xRecurso
Local cData			:= ::xData
Local cHora			:= ::xHora            
Local cUsuarios 	:= ::xUsuarios
Local aUsuarios		:= {}      
Local aOPs			:= &(cOps)
Local aProdutos		:= &(cProdutos)
Local nPosProd		:= 0                  
Local cUpdt			:= ""
Local nPosUsu
Local aAux:={}
RpcSetType(3)
RpcSetEnv(cEmpc,cFilc,"","","PCP")      

If !Empty(cUsuarios)
	aUsuarios := &(cUsuarios)
Endif

If len(aUsuarios) > 0	                	
	For nPosUsu := 1 To Len(aUsuarios)
		If Ascan(aAux,aUsuarios[nPosUsu])=0
			aadd(aAux,aUsuarios[nPosUsu])
		Endif	
	Next nPosUsu   
Endif

aUsuarios:=aAux
     
Begin Transaction
FOR nPosProd := 1 To LEN(aOPs)

	RecLock("SH6",.T.)
	SH6->H6_FILIAL	:= xFilial("SH6")
	SH6->H6_OP		:= aOPs[nPosProd]
	SH6->H6_OPERAC	:= cOperacao
	SH6->H6_PRODUTO	:= aProdutos[nPosProd]
	SH6->H6_RECURSO	:= cRecurso
	SH6->H6_DATAINI	:= CtoD(cData)
	SH6->H6_HREINI	:= cHora         
	SH6->H6_OPERADO := cOperador
	SH6->H6_IDINI	:= cIdIni
	SH6->H6_RETRABA	:= "N"
	SH6->(MsUnLock())    
				
	If len(aUsuarios) > 0	                	
		FOR nPosUsu := 1 To LEN(aUsuarios)
			RecLock("ZH6",.T.)
			ZH6->ZH6_FILIAL := xFilial("ZH6")
			ZH6->ZH6_OP		:= aOPs[nPosProd]
			ZH6->ZH6_OPERAC	:= cOperacao
			ZH6->ZH6_MAT 	:= aUsuarios[nPosUsu]
			ZH6->ZH6_PERCEN := (1 / LEN(aUsuarios))            
			ZH6->ZH6_RECURS	:= cRecurso
			ZH6->ZH6_TIPO 	:= "S"		
			ZH6->(MsUnLock())
		NEXT nPosUsu   
	Endif
NEXT nPosProd  

// Finaliza Paradas de Recursos
cUpdt := " UPDATE SH6010 "
cUpdt += " SET H6_DATAFIN = '"+DToS(CToD(cData))+"', H6_HORAFIN = '"+cHora+"' "                              
cUpdt += " WHERE H6_FILIAL = '"+xFilial("SH6")+"' "
cUpdt += " AND H6_OP = ' ' "			
cUpdt += " AND H6_RECURSO = '"+cRecurso+"' "									
cUpdt += " AND H6_DATAFIN = ' ' "
cUpdt += " AND D_E_L_E_T_ <> '*' "

TCSQLExec(cUpdt)	                       

End Transaction

MsUnlockAll()	

Return .T.


WSMETHOD FINALIZASTP WSRECEIVE xEmpc, xFilc, xUsuario, xOPs, xProdutos, xOperacao, xRecurso, xData, xHora, xUsuarios, xTempos, xQtdProds, xQtdPerdas,xMotCodRef WSSEND aDadosSH6 WSSERVICE CET_APONTA_PRODUCAO_MLT
*************************************************************************************************************************************************************************
Local lReturn  	:= .T.
Local cEmpc			:= ::xEmpc
Local cFilc			:= ::xFilc
Local cOperador 	:= ::xUsuario
Local cOPs			:= ::xOPs
Local cProdutos		:= ::xProdutos
Local cOperacao	:= ::xOperacao
Local cRecurso  	:= ::xRecurso
Local cData			:= ::xData
Local cHora			:= ::xHora        
Local cUsuarios 	:= ::xUsuarios               
Local cTempos		:= ::XTempos
Local aTempos		:= &(cTempos)

Local cQtdProds:= ::xQtdProds
Local aQtdProds:= &(cQtdProds)              
Local cQtdPerdas:= ::xQtdPerdas
Local aQtdPerdas:= &(cQtdPerdas)              

Local cMotCodRef:=::xMotCodRef

Local aUsuarios		:= {}
Local lReturn := .T.
Local cTimeStp:=""   
Local aOPs			:= &(cOPs)
Local aProdutos		:= &(cProdutos)              
Local nPosProd		:= 0
Local i 
Local lDivMil:=.F.
Local lRegPerda:=.F.

/*conout("Qtde Produzida: "+cvaltochar(aQtdProds[1] ))
conout("Qtde Perda: "+cvaltochar(aQtdPerdas[1] ))
conout("Motivo: "+cMotCodRef)*/

RpcSetType(3)
RpcSetEnv(cEmpc,cFilc,"","","PCP")      

lDivMil	:=SuperGetMV("VD_PRDVMIL",.F.,.T.)  /// Divide por mil a quantidade digitada no apontamento de produ็ใo quando a unidade de medida do produto for Milheiro (ML)
lRegPerda	:=SuperGetMV("VD_PRDVPER",.F.,.T.)  /// Desconta da quantidade produzida a quantidade da perda

If !Empty(cUsuarios)
	aUsuarios := &(cUsuarios)
Endif                     

Begin Transaction

FOR nPosProd := 1 To LEN(aOPs)

	cQuery := "SELECT R_E_C_N_O_ AS H6RECNO "
	cQuery += "FROM "+RetSqlName("SH6")+" SH6 "
	cQuery += "WHERE "+RetSqlCond("SH6")+" "
	cQuery += "AND H6_OP = '"+aOPs[nPosProd]+"' "
	cQuery += "AND H6_OPERAC = '"+cOperacao+"' "
	cQuery += "AND H6_RECURSO = '"+cRecurso+"' "
	cQuery += "AND H6_HREFIM = '' "
	cQuery += "AND H6_HREINI <> '' "     
	
//	conout(cQuery)

	If Select("SH6REC") <> 0
		SH6REC->(dbCloseArea())
	Endif

	TCQuery cQuery Alias "SH6REC" New  


	If SH6REC->(!EOF())
		SH6->(dbGoTo(SH6REC->H6RECNO))

		If cHora>=SH6->H6_HREINI .Or. SH6->H6_DATAINI <> CtoD(cData)

                                                	
		    cTimeStp:=fCalcTempo(SH6->H6_HREINI,cHora)
		    
/*  	Setup passou a ser gravado em um registro diferenciado em 25/06/2020
			RecLock("SH6",.F.)     
			SH6->H6_DATAFIN	:= CtoD(cData)	
			SH6->H6_HREFIM := cHora
			SH6->H6_DIFREAL:= cTimeStp
			SH6->H6_TEMPO := aTempos[nPosProd]			
		
			SH6->(MsUnLock())
*/
			Private lAutoErrNoFile:= .T.
			Private	lMsErroAuto := .f.
			Private	lMostraErro := .T.
	        
	        cTimeStp:=fCalcTempo(SH6->H6_HREINI,cHora)
        
			aAutoCab := {}
			aAdd(aAutoCab,{"H6_FILIAL"  ,xFilial("SH6")    					, Nil})
			aAdd(aAutoCab,{"H6_OP"      ,SH6->H6_OP							, Nil})
			aAdd(aAutoCab,{"H6_RECURSO" ,SH6->H6_RECURSO 					, Nil})
			aAdd(aAutoCab,{"H6_OPERAC"  ,SH6->H6_OPERAC    					, Nil})
			aAdd(aAutoCab,{"H6_PT"      ,"P"								, Nil})  
			aAdd(aAutoCab,{"H6_DTAPONT" ,dDataBase	   						, Nil})		
			aAdd(aAutoCab,{"H6_DATAINI" ,SH6->H6_DATAINI        			, Nil})
			aAdd(aAutoCab,{"H6_HORAINI" ," "    							, ".T."})
			aAdd(aAutoCab,{"H6_DATAFIN" ,CtoD(cData)       	    			, Nil})
			aAdd(aAutoCab,{"H6_HORAFIN" ," "    							, ".T."})

			aAdd(aAutoCab,{"H6_HREINI" ,SH6->H6_HREINI          			, ".T."})
			aAdd(aAutoCab,{"H6_HREFIM" ,cHora          						, ".T."})				
			aAdd(aAutoCab,{"H6_DIFREAL",cTimeStp          					, ".T."})				

			aAdd(aAutoCab,{"H6_OPERADO" ,SH6->H6_OPERADO    				, Nil})
			aAdd(aAutoCab,{"H6_RETRABA" ,"N" 				   				, Nil})

			If(!Empty(aQtdProds[nPosProd]) )
				If lRegPerda
   					aAdd(aAutoCab,{"H6_QTDPROD" ,aQtdProds[nPosProd]-aQtdPerdas[nPosProd]    						, Nil})
				Else
					aAdd(aAutoCab,{"H6_QTDPROD" ,aQtdProds[nPosProd]    						, Nil})
				Endif
			Else
				aAdd(aAutoCab,{"H6_QTDPROD" ,0    							, Nil})
			EndIf

			If(!Empty(aQtdPerdas[nPosProd]) )
				aAdd(aAutoCab,{"H6_QTDPERD" ,aQtdPerdas[nPosProd]   						, Nil})		
			Else
				aAdd(aAutoCab,{"H6_QTDEREP" ,0    							, Nil})
			EndIf

			If(aQtdPerdas[nPosProd]>0 .and. (cMotCodRef<>'') .and. !Empty(cMotCodRef))
				aAdd(aAutoCab,{"H6_CDRF"    ,cMotCodRef			  			 ,Nil})
			Else
				aAdd(aAutoCab,{"H6_CDRF"    ,""					  			 ,Nil})
			EndIf
						
			nOpc681 := 3
			
			msExecAuto({|x,y| Mata681(x,y)},aAutoCab,nOpc681)
					
			If lMsErroAuto
			
				lRet:=.F.
		
				cErro := ""
				aErro := GetAutoGRLog()
				For i := 1 To Len(aErro)
					cErro += aErro[i] + Chr(13)+Chr(10)
				Next i
				conout(cErro)
			    MsUnlockAll()
			   cRetApon := "AP. PRODUวรO MOD2: " + cErro
			Else         
				cIdentAtu:=SH6->H6_IDENT

				SH6->(dbGoTo(SH6REC->H6RECNO))

				RecLock("SH6",.F.)     
				SH6->(DBDelete())	
				SH6->(MsUnLock())

				cUpdt := " UPDATE ZH6010 "
				cUpdt += " SET ZH6_IDENT = '"+cIdentAtu+"' "                              
				cUpdt += " WHERE ZH6_FILIAL = '"+xFilial("SH6")+"' "
				cUpdt += " AND ZH6_OP = '"+SH6->H6_OP+"' "
				cUpdt += " AND ZH6_OPERAC = '"+SH6->H6_OPERAC+"' "
				cUpdt += " AND ZH6_RECURS = '"+SH6->H6_RECURSO+"' "
				cUpdt += " AND ZH6_IDENT = '' "											
				cUpdt += " AND D_E_L_E_T_ <> '*' "
	
				TCSQLExec(cUpdt)
			
				cRetApon := "OK"
			
			Endif	

	    Else
			lReturn := .F.
			DisarmTransaction()
			MsUnlockAll()
			setSoapFault("Aten็ใo", "Hora final invแlida. Setup iniciado เs "+SH6->H6_HREINI+" hs!")
	    Endif
	Else        
		lReturn := .F.
		DisarmTransaction()
		MsUnlockAll()
		setSoapFault("Aten็ใo", "Inํcio de setup nใo encontrado! Verifique com o administrador do sistema!")
	Endif       

NEXT nPosProd            

End Transaction

MsUnlockAll()	

Return lReturn


WSMETHOD INICIAIMP WSRECEIVE xEmpc, xFilc, xUsuario, xOPs, xProdutos, xOperacao, xRecurso, xData, xHora, xUsuarios, xIdIni  WSSEND aDadosSH6 WSSERVICE CET_APONTA_PRODUCAO_MLT
*************************************************************************************************************************************************************************
Local lReturn  	:= .T.
Local cEmpc			:= ::xEmpc
Local cFilc			:= ::xFilc
Local cOperador 	:= ::xUsuario
Local cOPs			:= ::xOPs
Local cProdutos		:= ::xProdutos        
Local cIdIni		:= ::xIdIni
Local cOperacao	:= ::xOperacao
Local cRecurso  	:= ::xRecurso
Local cData			:= ::xData
Local cHora			:= ::xHora            
Local cUsuarios 	:= ::xUsuarios
Local aUsuarios		:= {}      
Local aOPs			:= &(cOps)
Local aProdutos		:= &(cProdutos)
Local nPosProd		:= 0                  
Local cUpdt			:= ""
Local nPosUsu
Local j,i
Local aAux :={}

RpcSetType(3)
RpcSetEnv(cEmpc,cFilc,"","","PCP")      

If !Empty(cUsuarios)
	aUsuarios := &(cUsuarios)
Endif

     
Begin Transaction
FOR nPosProd := 1 To LEN(aOPs)

	RecLock("SH6",.T.)
	SH6->H6_FILIAL	:= xFilial("SH6")
	SH6->H6_OP		:= aOPs[nPosProd]
	SH6->H6_OPERAC	:= cOperacao
	SH6->H6_PRODUTO	:= aProdutos[nPosProd]
	SH6->H6_RECURSO	:= cRecurso
	SH6->H6_DATAINI	:= CtoD(cData)
	SH6->H6_HRIINI	:= cHora         
	SH6->H6_OPERADO := cOperador
	SH6->H6_IDINI	:= cIdIni
	SH6->H6_RETRABA	:= "N"
	SH6->(MsUnLock())    
				
	If len(aUsuarios) > 0	                	

		For nPosUsu := 1 To Len(aUsuarios)
			If Ascan(aAux,aUsuarios[nPosUsu])=0
				aadd(aAux,aUsuarios[nPosUsu])
			Endif	
		Next nPosUsu   
		
		aUsuarios:=aAux
		
		FOR nPosUsu := 1 To LEN(aUsuarios)
			RecLock("ZH6",.T.)
			ZH6->ZH6_FILIAL := xFilial("ZH6")
			ZH6->ZH6_OP:= aOPs[nPosProd]
			ZH6->ZH6_OPERAC:= cOperacao
			ZH6->ZH6_MAT := aUsuarios[nPosUsu]
			ZH6->ZH6_PERCEN := (1 / LEN(aUsuarios))
			ZH6->ZH6_RECURS	:= cRecurso
			ZH6->ZH6_TIPO := "S"		
			ZH6->(MsUnLock())
		NEXT nPosUsu   
	Endif
NEXT nPosProd  

// Finaliza Paradas de Recursos
cUpdt := " UPDATE SH6010 "
cUpdt += " SET H6_DATAFIN = '"+DToS(CToD(cData))+"', H6_HORAFIN = '"+cHora+"' "                              
cUpdt += " WHERE H6_FILIAL = '"+xFilial("SH6")+"' "
cUpdt += " AND H6_OP = ' ' "			
cUpdt += " AND H6_RECURSO = '"+cRecurso+"' "									
cUpdt += " AND H6_DATAFIN = ' ' "
cUpdt += " AND D_E_L_E_T_ <> '*' "

TCSQLExec(cUpdt)	                       

End Transaction

MsUnlockAll()	

Return .T.

WSMETHOD INICIAOP WSRECEIVE xEmpc, xFilc, xUsuario, xOPs, xProdutos, xOperacao, xRecurso, xIniFim, xData, xHora, xQtdProds, xQtdPerdas, xVetPerda, xVetTotal, xEmpenhos, xUltOper, xPT, xLote, xUsuarios, xIdIni, xTpApon, XTempos, xRetrab,xMotCodRef,xImprod,xPosComp  WSSEND aDadosSH6 WSSERVICE CET_APONTA_PRODUCAO_MLT
*************************************************************************************************************************************************************************
Local lReturn  	:= .T.
Local cEmpc			:= ::xEmpc
Local cFilc			:= ::xFilc
Local cOperador 	:= ::xUsuario
Local cOPs			:= ::xOPs
Local cProdutos		:= ::xProdutos
Local cIdIni		:= ::xIdIni
Local cOperacao	:= ::xOperacao
Local cRecurso  	:= ::xRecurso
Local cIniFim		:= ::xIniFim
Local cData			:= ::xData
Local cHora			:= ::xHora
Local cQtdProds		:= ::xQtdProds
Local cQtdPerdas	:= ::xQtdPerdas
Local cVetPerda		:= ::xVetPerda
Local cVetTotal		:= ::xVetTotal
Local cEmpenhos		:= ::xEmpenhos
Local cPT			:= ::xPT
Local cLote			:= ::xLote
Local nCont			:= 0                     
Local cUsuarios		:= ::xUsuarios
Local aProducao	:= {}
Local aVetPerda	:= {}
Local aEmpenhos	:= {}             
Local aUsuarios := {}
Local cMod			:= "MOD2" // MOD1 ou MOD2
Local cRetEst		:= ""
Local aOPs			:= &(cOps)
Local aProdutos		:= &(cProdutos)
Local aQtdProds		:= &(cQtdProds)
Local aQtdPerdas	:= &(cQtdPerdas)
Local nPosProd		:= 0                
Local cOp			:= ""
Local cProduto		:= ""
Local cTpApon		:= ::xTpApon     
Local cTempos		:= ::XTempos
Local aTempos		:= &(cTempos)     
Local lRetrab		:= ::xRetrab
Local lImprod		:= ::xImprod
Local cPosComp 		:= ::xPosComp
Local nPosUsu,l
Local aAux			:={}
Local cIdentSH6:=""
Local cMotCodRef:=::xMotCodRef

Private lAutoErrNoFile := .T.
Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.

Default cVetPerda	:= "{}"
Default cVetTotal	:= ""       
Default lRetrab		:= .F.

Private _7lRetrab := lRetrab
Private _7lImprod :=lImprod

aVetPerda	:= &(cVetPerda)
//conout(cEmpenhos)
If !Empty(cEmpenhos)
	aEmpenhos	:= &(cEmpenhos)
//	conout(varInfo("a1",&(cEmpenhos)))
Endif                

If !Empty(cUsuarios)
   aUsuarios := &(cUsuarios)
Endif                 	

If Empty(cPT)
	cPT := "P"
Endif

RpcSetType(3)
RpcSetEnv(cEmpc,cFilc,"","","PCP")

/*conout("Produto: "+aProdutos[1])
conout("Opera็ใo: "+cOperacao)*/

If(fConsSG2(aProdutos[1],cOperacao,aOPs[1]))

	If cIniFim == "INI"   //// Inicia Produ็ใo       

		Begin Transaction

		FOR nPosProd := 1 To LEN(aOPs)      
			
			cOp 	 := aOps[nPosProd]
			cProduto := aProdutos[nPosProd]
		
			SC2->(dbSetOrder(1))
			If !SC2->(dbSeek(xFilial("SC2") + AllTrim(cOP)))
				SetSoapFault("Aten็ใo(SC2)","Ordem de Produ็ใo nใo localizada!")
				DisarmTransaction()
				MsUnlockAll()
				Return .F.
			Endif

			fQueryInicio(cOP,cProduto,cOperacao,cRecurso)

			If SH6REC->(!EOF())
				SetSoapFault("Aten็ใo(INI)","Ordem de Produ็ใo "+cOp+" jแ iniciada!")
				Return .F.
			EndIf

	/*	 Fabricio : retirado em 17/02/2017 a pedido de Thagor
			If SC2->C2_QUJE>=SC2->C2_QUANT
				SetSoapFault("Aten็ใo(SC2)","Ordem de Produ็ใo "+cOp+" com quantidade total apontada!")
				Return .F.
			endIf
	*/	
	//		conout("1. Inicio da SH6 em RECLOCK -- Inicio de OP")
			RecLock("SH6",.T.)
			SH6->H6_FILIAL	:= xFilial("SH6")
			SH6->H6_OP		:= cOP
			SH6->H6_OPERAC	:= cOperacao
			SH6->H6_PRODUTO	:= cProduto
			SH6->H6_RECURSO	:= cRecurso
			SH6->H6_DATAINI	:= CtoD(cData)
			SH6->H6_HORAINI	:= cHora
			SH6->H6_OPERADO := cOperador        
			SH6->H6_IDINI   := cIdIni
			SH6->H6_RETRABA	:= "N"
			SH6->(MsUnLock())    
			
			cUpdt := " UPDATE SH6010 "
			cUpdt += " SET H6_DATAFIN = '"+DToS(CToD(cData))+"', H6_HORAFIN = '"+cHora+"' "                              
			cUpdt += " WHERE H6_FILIAL = '"+xFilial("SH6")+"' "
			cUpdt += " AND H6_OP = ' ' "			
			cUpdt += " AND H6_RECURSO = '"+cRecurso+"' "									
			cUpdt += " AND H6_DATAFIN = ' ' "
			cUpdt += " AND D_E_L_E_T_ <> '*' "

			TCSQLExec(cUpdt)	              


			
			If len(aUsuarios) > 0	                	

				For nPosUsu := 1 To Len(aUsuarios)
					If Ascan(aAux,aUsuarios[nPosUsu])=0
						aadd(aAux,aUsuarios[nPosUsu])
					Endif	
				Next nPosUsu   

				aUsuarios:=aAux

				FOR nPosUsu := 1 To LEN(aUsuarios)
					RecLock("ZH6",.T.)
					ZH6->ZH6_FILIAL := xFilial("ZH6")
					ZH6->ZH6_OP:= cOP
					ZH6->ZH6_OPERAC:= cOperacao
					ZH6->ZH6_MAT := aUsuarios[nPosUsu]
					ZH6->ZH6_PERCEN := (1 / LEN(aUsuarios))
					ZH6->ZH6_RECURS	:= cRecurso
					ZH6->ZH6_TIPO := "A"
					ZH6->(MsUnLock())
				NEXT nPosUsu   
			Endif	
		
	///		conout("1. Fim da SH6 em RECLOCK -- Inicio de OP")
			nCont++
		
			AAdd( ::aDadosSH6:aDados, WSClassNew( "itensSH6" ) )
			//Alimentando campos de retorno do Ws
			::aDadosSH6:aDados[ nCont ]:CodOP	  		:= cOP
			::aDadosSH6:aDados[ nCont ]:CodOperacao 	:= cOperacao
			::aDadosSH6:aDados[ nCont ]:CodRecurso		:= cRecurso
			::aDadosSH6:aDados[ nCont ]:DataIni 		:= CtoD(cData)
			::aDadosSH6:aDados[ nCont ]:HoraIni 		:= cHora
			::aDadosSH6:aDados[ nCont ]:DataFin 		:= StoD('')
			::aDadosSH6:aDados[ nCont ]:HoraFin 		:= ''
			::aDadosSH6:aDados[ nCont ]:QtdProd 		:= 0
			::aDadosSH6:aDados[ nCont ]:QtdPerd 		:= 0
		
		NEXT nPosProd    
		
		End Transaction

		MsUnlockAll()	
		
	elseIf cIniFim == "EXC"  //// Exclui apontamento de inicio
		cOp = aOPs[1]	
		cProduto = aProdutos[1]	
		fQueryInicio(cOP,cProduto,cOperacao,cRecurso)
		nCont := 0
		While SH6REC->(!EOF())
			nCont++
			cRecSH6 = SH6REC->H6RECNO
			SH6REC->(dbSkip())
		EndDo
		
		If nCont == 0
			SetSoapFault("Aten็ใo(EXC)","Inicio de produ็ใo nใo encontrado!")
			Return .F.
		else
			SH6REC->(dbCloseArea())
		endIf
		//Deleto o registro que marcou o inicio do apontamento

		SH6->(dbGoTo(cRecSH6))
		lDelZ06:=.F.
		ZH6->(DBSetOrder(2))  /// OP + OPERAวรO
		ZH6->(DBSeek(xFilial("ZH6")+SH6->(PADR(H6_OP,13)+H6_OPERAC)))

		While ZH6->(!Eof()) .and.SH6->(PADR(H6_OP,13)+H6_OPERAC)==ZH6->(PADR(ZH6_OP,13)+ZH6_OPERAC)
			If Empty(ZH6->ZH6_IDENT).and.ZH6->ZH6_RECURS=SH6->H6_RECURSO
				Reclock("ZH6",.F.)
				ZH6->(DBDelete())
				ZH6->(MSUnlock())
				lDelZ06:=	.T.
			Endif
			ZH6->(DBSkip())
		End

		If lDelZ06
			Reclock("SH6",.F.)
			SH6->(DBDelete())
			SH6->(MSUnlock())
		Else      
			SetSoapFault("Aten็ใo(EXC)","Matriculas de Inicio de produ็ใo nใo encontradas!")
			Return .F.
		Endif    
		
		cRet := "OK"
		nCont := 1
		AAdd( ::aDadosSH6:aDados, WSClassNew( "itensSH6" ) )
		//Alimentando campos de retorno do Ws
		::aDadosSH6:aDados[ nCont ]:CodOP	  		:= cOP
		::aDadosSH6:aDados[ nCont ]:CodOperacao 	:= cOperacao
		::aDadosSH6:aDados[ nCont ]:CodRecurso 		:= cRecurso
		::aDadosSH6:aDados[ nCont ]:DataIni 		:= StoD('')
		::aDadosSH6:aDados[ nCont ]:HoraIni 		:= ''
		::aDadosSH6:aDados[ nCont ]:DataFin 		:= StoD('')
		::aDadosSH6:aDados[ nCont ]:HoraFin 		:= ''
		::aDadosSH6:aDados[ nCont ]:QtdProd 		:= 0
		::aDadosSH6:aDados[ nCont ]:QtdPerd 		:= 0
	else
		FOR nPosProd := 1 To LEN(aOPs)
			aadd(aProducao,{aOPs[nPosProd],;
							aProdutos[nPosProd],;
							cOperacao,;
							aQtdProds[nPosProd],;
							aQtdPerdas[nPosProd],;
							aVetPerda, ;
							aTempos[nPosProd]})
		Next nPosProd
		Begin Transaction

		//Aqui inicio o for do aProducao
		For l := 1 To Len(aProducao)
	//		conout("Entrou no for")
			cProduto := PADR(aProducao[l][2],TamSx3("B1_COD")[1])
			cOP		 := PADR(aProducao[l][1],TamSx3("H6_OP")[1])
			cOperacao:= PADR(aProducao[l][3],TamSx3("G2_OPERAC")[1])
			nQtdProd := aProducao[l][4]
			nQtdPerda:= aProducao[l][5]
			
			fQueryInicio(cOP,cProduto,cOperacao,cRecurso) // Busca inicio do apontamento na SH6
			nCont := 0
			
			If SH6REC->(!EOF())
	///			conout("Localizou o Inicio - Deve ser unico ")
				cRecSH6 = SH6REC->H6RECNO
				cDataIni= SH6REC->H6_DATAINI			
				
				If _7lImprod		
					cHoraIni= SH6REC->H6_HRIINI
				Else
					cHoraIni= SH6REC->H6_HORAINI			
				Endif     
				cOperador = SH6REC->H6_OPERADO
			Else
	//			conout("NรO LOCALIZADO o Inicio - Deve ser unico")
				cRetApon := ""
				SH6REC->(dbCloseArea())
				//RecLock("U7L",.F.)
				//U7L->U7L_RETURN := Padr("Recurso nใo informado. Favor informar!",TamSx3("U7L_RETURN")[1])
				//U7L->(MsUnLock())
				SetSoapFault("Atencao(FIN)","Inicio de producao nao encontrado")
				DisarmTransaction()
				MsUnlockAll()
				Return .F.
			Endif      
	//		conout("Passou pelo IF")			
			If SToD(cDataIni) == CToD(cData) .And. AllTrim(cHoraIni) == AllTrim(cHora)
				SetSoapFault("Atencao","Data e hora de apontamento nใo pode ser igual ao inํcio")
				DisarmTransaction()
				MsUnlockAll()
				Return .F.		
			Endif
			
			
			If cMod == "MOD2"
				//Deleto o registro que marcou o inicio do apontamento
	///			conout("Deletando registro "+Transf(cRecSH6,"999999"))
				SH6->(dbGoTo(cRecSH6))
				RecLock("SH6",.F.)
				SH6->(DbDelete())
				SH6->(MsUnLock())
			endIf
			
	///		conout("Localizando produto "+cProduto)
			
			If !SB1->(dbSeek(xFilial("SB1") + cProduto))
				// depois da transacao mesmo, pq o registro foi inserido antes da transacao.
				//RecLock("U7L",.F.)
				//U7L->U7L_RETURN := "Produto " + cProduto + " nใo encontrado!"
				//U7L->(MsUnLock())
				
				SetSoapFault("Aten็ใo","Produto " + cProduto + " nใo encontrado!")
				DisarmTransaction()
				MsUnlockAll()
				Return .F.
			Endif
			
			/************************************************************
			* Depois das valida็๕es, executa o apontamento             *
			************************************************************/
			
			SC2->(dbSetOrder(1))
			
	//		conout("Localizando OP "+cOP)
			
			If SC2->(dbSeek(xFilial("SC2") + cOP)) .and. Empty(SC2->C2_DATRF) 


				cOP := SC2->(C2_NUM + C2_ITEM + C2_SEQUEN)
				//Chama rotina para apontamento da producao
				//Passo a posicao zero porque nesta rotina sempre estara apontando apenas 1 produto por vez.
	//			conout("Chamando fAponta "+cOP)
				
				cRetAp := fAponta(cOp, cOperacao, cRecurso, cOperador, aProducao[l],StoD(cDataIni),cHoraIni,CtoD(cData),cHora,cMod, aEmpenhos, cPT, cLote, aUsuarios, cTpApon,cMotCodRef,cPosComp)
				conout("fAponta | OP:"+cOp+" | Operacao: "+cOperacao+" | Retorno: "+cRetAp)
				If cRetAp <> "OK"
					DisarmTransaction()
					MsUnlockAll()
					///conout("Erro apos chamada fAponta "+cOP)
					
					SetSoapFault("Aten็ใo","Erro Apontamento produto '" + cProduto + "'("+Cop+"): " + cRetAp)
					Return .F.
				ElseIf(cRetAp == "OK" .AND. (At(AllTrim(cOperacao),SuperGetMV("VD412OPERA",.F.,"/C/D/"))<>0))
					
					//conout("SH6REC->H6RECNO: "+CVALTOCHAR(SH6REC->H6RECNO))
					DbSelectArea("SH6")
					//SH6->(dbGoTo(SH6REC->H6RECNO))
					//cIdentSH6:=SH6->H6_IDENT
					//Conout("INICIAOP - entrou")
					Conout("INICIAOP - cIdentSH6: "+SH6->H6_IDENT)
					U_fCadaZ39(cOp,"1",nQtdProd,"E","","1",nQtdProd,SH6->H6_IDENT)
					//Conout("INICIAOP - saiu")
					//(cOp,cLocFab,nQuant,cMoviment,cUsuario,cPendente)
				Endif
			Else			
				SetSoapFault("Aten็ใo","Ordem de produ็ใo '"+cOP+"' nใo localizada ou jแ foi finalizada!")
				DisarmTransaction()
				MsUnlockAll()
				Return .f.
			Endif
			
			cRet := "OK"
			nCont := l
			AAdd( ::aDadosSH6:aDados, WSClassNew( "itensSH6" ) )
			//Alimentando campos de retorno do Ws
			::aDadosSH6:aDados[ nCont ]:CodOP	  		:= cOP
			::aDadosSH6:aDados[ nCont ]:CodOperacao 	:= cOperacao
			::aDadosSH6:aDados[ nCont ]:CodRecurso 	:= cRecurso
			::aDadosSH6:aDados[ nCont ]:DataIni 		:= StoD(cDataIni)
			::aDadosSH6:aDados[ nCont ]:HoraIni 		:= cHoraIni
			::aDadosSH6:aDados[ nCont ]:DataFin 		:= CtoD(cData)
			::aDadosSH6:aDados[ nCont ]:HoraFin 		:= cHora
			::aDadosSH6:aDados[ nCont ]:QtdProd 		:= nQtdProd
			::aDadosSH6:aDados[ nCont ]:QtdPerd 		:= nQtdPerda
			::aDadosSH6:aDados[ nCont ]:ModApon 		:= cMod
	/*		
			If SC2->(dbSeek(xFilial("SC2") + AllTrim(cOP)))
				If SC2->C2_QUANT == SC2->C2_QUJE
					RecLock("SC2",.F.)
					SC2->C2_DATRF = dDataBase
					SC2->(MsUnLock())
				endIf
			endIf
	*/		
		Next l
		
		End Transaction
		MsUnlockAll()
		endIf

		::cReturn := "OP Iniciada com sucesso!"
Else
	lReturn:=.F.
	fWfErro(aOps[1],aProdutos[1],cOperacao)
	SetSoapFault("ATENวรO","POR FAVOR, ENTRE EM CONTATO COM O SETOR DE ENGENHARIA PARA AVALIAR A ESTIMATIVA DE TEMPO. PRODUTO: "+aProdutos[1]+" | OPERAวรO: "+cOperacao+"")
EndIf
Return lReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณfGeraEstoqueบAutor  ณ LUCAS DA SILVA     บ Data ณ 30/05/2016บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para gerar a movimentacao de estoque do produto     บฑฑ
ฑฑบ          ณ apontado.                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fGeraEstoque(cProduto,cOperacao,cRecurso,nQtdProd,cOP)
Local i
SG2->(DbSetOrder(3))
If SG2->(dbSeek(xFilial("SG2")+cProduto+cOperacao))

	If SG2->G2_C7ESTOQ == 'S'
		SB1->(dbSetOrder(1))
		SB1->(dbSeek(xFilial("SB1")+cProduto))
		
		SH1->(dbSetOrder(1))
		SH1->(dbSeek(xFilial("SH1")+cRecurso))
		// Ver qual o codigo padrao de TM para gerar

		Private	lMsErroAuto := .f.
		Private	lMostraErro := .T.

		aDados := {}
		aAdd(aDados,{"D3_FILIAL" , xFilial("SD3")               	, Nil})
		aAdd(aDados,{"D3_TM"     , "498"                         	, Nil})
	//	aAdd(aDados,{"D3_DOC"    , NextNumero("SD3",2,"D3_DOC",.T.) , Nil})
		aAdd(aDados,{"D3_DOC"    , SubStr(cOP,1,9)					, Nil})
		aAdd(aDados,{"D3_COD"    , cProduto                    		, Nil})
		aAdd(aDados,{"D3_QUANT"  , nQtdProd		                 	, Nil})
		aAdd(aDados,{"D3_LOTECTL", cOP			                 	, Nil})
		aAdd(aDados,{"D3_LOCAL"  , SB1->B1_LOCPAD					, Nil})
		aAdd(aDados,{"D3_LOCALIZ", SH1->H1_ZLOCAL					, Nil})
		
		msExecAuto({|x,y| Mata240(x,y)},aDados,3)

		MsUnlockAll()	
		
		If lMsErroAuto
			lRet:=.F.
		
			cErro := ""
			aErro := GetAutoGRLog()
			For i := 1 To Len(aErro)
				cErro += aErro[i] + Chr(13)+Chr(10)
			Next i
			conout(cErro)
		    
		    cRetApon := "CRIA ESTOQUE: " + cErro
		else
			cRetApon:="OK"
		End
	else
		cRetApon:="OK"
	endIf
else 
	cRetApon := "CRIA ESTOQUE(2): Opera็ใo nใo encontrada!"
endIf

Return cRetApon


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณfGeraBaixa  บAutor  ณLUCAS S DA SILVA    บ Data ณ 30/05/2016บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para gerar a movimentacao de estoque do produto     บฑฑ
ฑฑบ          ณ apontado.                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fGeraBaixa(cProduto,cOperacao,cRecurso,nQtdProd,cOP)
Local i
SG2->(DbSetOrder(3))
SG2->(dbSeek(xFilial("SG2") + cProduto + cOperacao))
SG2->(dbSkip(-1))
cOperacAnt := SG2->G2_OPERAC
//conout('OPERACAO ANTERIOR: '+SG2->G2_OPERAC+"|"+SG2->G2_C7ESTOQ)
If SG2->G2_C7ESTOQ == 'S'
	SB1->(dbSetOrder(1))
	SB1->(dbSeek(xFilial("SB1")+cProduto))

	SH1->(dbSetOrder(1))
	SH1->(dbSeek(xFilial("SH1")+SG2->G2_RECURSO))

	Private	lMsErroAuto := .f.
	Private	lMostraErro := .T.

	aDados := {}
	aAdd(aDados,{"D3_FILIAL"	, xFilial("SD3")               	, Nil})
	aAdd(aDados,{"D3_TM"		, "998"                           	, Nil})
//	aAdd(aDados,{"D3_DOC"		, NextNumero("SD3",2,"D3_DOC",.T.)	, Nil})
	aAdd(aDados,{"D3_DOC"		, SubStr(cOP,1,9)						, Nil})
	aAdd(aDados,{"D3_COD"		, cProduto                    	, Nil})
	aAdd(aDados,{"D3_QUANT"		, nQtdProd		                 	, Nil})
	aAdd(aDados,{"D3_LOTECTL"	, cOP			                 		, Nil})
	aAdd(aDados,{"D3_LOCAL"		, SB1->B1_LOCPAD						, Nil})
	aAdd(aDados,{"D3_LOCALIZ"	, SH1->H1_ZLOCAL						, Nil})
	
	msExecAuto({|x,y| Mata240(x,y)},aDados,3)	

	MsUnlockAll()	

	If lMsErroAuto
		lRet:=.F.

		cErro := ""
		aErro := GetAutoGRLog()
		For i := 1 To Len(aErro)
			cErro += aErro[i] + Chr(13)+Chr(10)
		Next i
		conout(cErro)
	    
	    cRetApon := "BX. ESTOQUE: " + cErro
	else
		cRetApon :="OK"
	End
else
	cRetApon :="OK"
endIf

Return cRetApon

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณfQueryInicioบAutor  ณLucas s Da Silva    บ Data ณ 30/05/2016บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para gerar a query padrao para buscar o inicio de OPบฑฑ
ฑฑบ          ณ para exclusao e apontamento de OP	                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fQueryInicio(cOP,cProduto,cOperacao,cRecurso)

cQuery := "SELECT *,R_E_C_N_O_ AS H6RECNO "
cQuery += "FROM "+RetSqlName("SH6")+" SH6 (NOLOCK) "
cQuery += "WHERE "+RetSqlCond("SH6")+" "
If cOP == '' .and. cProduto <> ''
	cQuery += "AND H6_PRODUTO = '"+cProduto+"'"
else
	cQuery += "AND H6_OP = '"+cOP+"' "
endIf
cQuery += "AND H6_OPERAC = '"+cOperacao+"' "
cQuery += "AND H6_RECURSO = '"+cRecurso+"' "
cQuery += "AND H6_DATAFIN = '' "
/// Registro do Setup
cQuery += "AND H6_HREFIM = '' "
cQuery += "AND H6_HREINI = '' "           

//conout(" fQueryInicio "+cQuery)

If Select("SH6REC") <> 0
	SH6REC->(dbCloseArea())
Endif

TCQuery cQuery Alias "SH6REC" New

Return .T.   



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCET_APONTA_PRODUCAOบAutor  ณFabricio Cargnin บ Data ณ  09/06/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalculo do tempo do Setup                                   บฑฑ
ฑฑบ          ณ(Data inicial e final do setup sใo sempre as mesmas)        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCalcTempo(HrIni,HrFim)
***************************************
Local nHora:=Val(Subs(HrFim,1,2))-Val(Subs(HrIni,1,2))
Local nMinuIni:=Val(Subs(HrIni,4,2))
Local nMinuFim:=Val(Subs(HrFim,4,2))
Local nMinutos:=0

If nMinuFim<nMinuIni 
    nMinutos:=(60-nMinuIni)+nMinuFim
    nHora--
Else
	nMinutos:=nMinuFim-nMinuIni
Endif

cTime:=Strzero(nHora,2)+":"+Strzero(nMinutos,2)

Return cTime



Static Function fLastOper(cOP, cOperac)
***************************************
Local cQuerySG2
Local lRet:=.F.

cQuerySG2:=" SELECT MAX(G2_OPERAC) G2_OPERAC FROM "+RetSqlTab("SG2")
cQuerySG2+=" INNER JOIN "+RetSqlTab("SC2")+"  ON C2_FILIAL='"+xFilial("SC2")+"' AND C2_NUM='"+Subs(cOp,1,6)+"' AND C2_ITEM='"+Subs(cOp,7,2)+"' AND C2_SEQUEN='"+Subs(cOp,9,3)+"' AND "+RetSqlDel("SC2")
cQuerySG2+=" WHERE "+RetSqlFil("SG2")+" AND "
cQuerySG2+=" 	G2_PRODUTO=C2_PRODUTO AND "
cQuerySG2+=" 	G2_CODIGO=(CASE WHEN C2_ROTEIRO=' ' THEN '01' ELSE C2_ROTEIRO END)  AND "+RetSqlDel("SG2")

If Select("SG2VAL") <> 0
	SG2VAL->(dbCloseArea())
Endif

TCQuery cQuerySG2 Alias "SG2VAL" New

lRet:=SG2VAL->G2_OPERAC==cOperac

Return lRet


Static Function fHasMP(cOP)
***************************
Local cQuerySD4
Local lRet:=.F.

cQuerySD4:=" SELECT TOP 1 D4_COD FROM "+RetSqlTab("SD4")
cQuerySD4+=" INNER JOIN "+RetSqlTab("SB1")+"  ON B1_FILIAL='"+xFilial("SB1")+"' AND B1_COD=D4_COD AND B1_TIPO IN ('MP','PS') AND "+RetSqlDel("SB1")
cQuerySD4+=" WHERE "+RetSqlFil("SD4")+" AND "
cQuerySD4+=" 	D4_OP ='"+cOP+"' AND D4_QUANT>0 AND "
cQuerySD4+=" 	"+RetSqlDel("SD4")

If Select("SD4VAL") <> 0
	SD4VAL->(dbCloseArea())
Endif

TCQuery cQuerySD4 Alias "SD4VAL" New

SD4VAL->(DBGotop())

lRet:=!SD4VAL->(Eof())

Return lRet
              
Static Function fConsSG2(cProduto,cOperacao,cOp)

	Local cQuery:=""
	Local lRetorno:=.F.	

	cQuery+=" SELECT "
	cQuery+=" 	G2.G2_ESPTEM "
	cQuery+=" FROM "
	cQuery+=" 	SG2010 G2 "
	cQuery+=" INNER JOIN SC2010 C2 ON "
	cQuery+="		C2.C2_PRODUTO = G2.G2_PRODUTO AND C2.D_E_L_E_T_<>'*' AND C2.C2_FILIAL='"+xFilial("SC2")+"' "
	cQuery+="		AND G2.G2_CODIGO = (CASE "
    cQuery+="		WHEN C2_ROTEIRO = ' ' THEN '01' "
    cQuery+="		ELSE C2_ROTEIRO "
    cQuery+="		END )"
	cQuery+=" WHERE "
	cQuery+="  G2.G2_PRODUTO='"+cProduto+"' "
	cQuery+="  AND "
	cQuery+="  G2.G2_OPERAC='"+cOperacao+"' "
	cQuery+="  AND "
	cQuery+="  G2.D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  G2.G2_FILIAL='"+xFilial("SG2")+"' "
	//cQuery+="  AND "
	//cQuery+="  G2.G2_CODIGO = C2.C2_ROTEIRO "
	cQuery+="  AND "
	cQuery+="  C2.C2_NUM+C2.C2_ITEM+C2.C2_SEQUEN='"+cOp+"' "

	If Select("QRYSG2") <> 0
		QRYSG2->(dbCloseArea())
	Endif

	//conout("fConsSG2: "+cQuery)

	TCQuery cQuery Alias "QRYSG2" New
	
	If(!QRYSG2->(Eof()))

		If(QRYSG2->G2_ESPTEM=='N'.OR. QRYSG2->G2_ESPTEM=='A' .OR. QRYSG2->G2_ESPTEM=='' .OR. EMPTY(QRYSG2->G2_ESPTEM))
			lRetorno:=.T.	
		EndIf

	EndIf

Return lRetorno

Static Function fWfErro(cOP,cProduto,cOperacao)

	Local aDados:={}
	
	cEmails:=AllTrim(SuperGetMV("WSERROEMAI",.F.,"/C/D/"))
	
	AAdd(aDados,{"op",cOP})
	AAdd(aDados,{"produto",cProduto})
	AAdd(aDados,{"descprod",fConsSB1(cProduto)})
	AAdd(aDados,{"operacao",cOperacao})
	AAdd(aDados,{"qtde", TRANSFORM(fConsQtdOP(cOP), "@E 999,999,999.99") })

	//AAdd(aDadosCoo,{"usuario",Lower(AllTrim(UsrRetName(QRYZ19WF->USR_COORDE)))})
	U_WorkFlow("OP "+cOP+" - Estimativa de tempo" ,cEmails,"WFWSERRO",aDados)
	
Return

Static Function fConsQtdOP(cOP)
***************************
	Local cQuery:=""
	Local nRetorno:=0

	cQuery+=" SELECT "
	cQuery+="  C2_QUANT "
	cQuery+=" FROM "
	cQuery+=" "+RetSqlTab("SC2")+" "
	cQuery+=" WHERE "
	cQuery+="  D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  C2_FILIAL='"+xFilial("SC2")+"' "
	cQuery+="  AND "
	cQuery+="  C2_NUM+C2_ITEM+C2_SEQUEN='"+cOP+"' "

	If Select("SC2QTD") <> 0
		SC2QTD->(dbCloseArea())
	Endif

	TCQuery cQuery Alias "SC2QTD" New

	SC2QTD->(DBGotop())

	If(SC2QTD->(!Eof()))
		nRetorno:=SC2QTD->C2_QUANT
	EndIf

Return nRetorno

Static Function fConsSB1(cProduto)

	cRetorno:=""

	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+cProduto)
	cRetorno:=SB1->B1_DESC

Return cRetorno
