#INCLUDE "PROTHEUS.CH" 
#INCLUDE "APWEBSRV.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"                   
#INCLUDE "TBICONN.CH"

WSSERVICE CET_APONTA_PRODUCAO Description "Servico responsavel pelo apontamento de produ็ใo. Integra็ใo Portal Apontamento x PCP Protheus"
WSDATA xEmpc 		as String
WSDATA xFilc 		as String
WSDATA xUsuario	as String
WSDATA xOP			as String		OPTIONAL
WSDATA xOperacao	as String		OPTIONAL
WSDATA xRecurso	as String
WSDATA xProduto	as String		OPTIONAL
WSDATA xIniFim		as String   OPTIONAL
WSDATA xData		as String
WSDATA xHora		as String
WSDATA xMotivo		as String		OPTIONAL
WSDATA xQtdProd	as String		OPTIONAL
WSDATA xQtdPerda	as String		OPTIONAL
WSDATA xVetPerda	as String		OPTIONAL
WSDATA xVetTotal	as String		OPTIONAL
WSDATA cReturn	   as String		OPTIONAL
WSDATA xEmpenhos	as String OPTIONAL
WSDATA aDadosSH6	as stDadosSH6	OPTIONAL  
WSDATA xUltOper		as Boolean OPTIONAL  
WSDATA xPT			AS String  OPTIONAL                
WSDATA xLote		AS STRING OPTIONAL    
WSDATA xUsuarios    AS STRING OPTIONAL

WSMETHOD INICIAOP		Description "Registra o inicio de apontamento de uma OP"
WSMETHOD INICIASTP		Description "Registra o inicio de SETUP"
WSMETHOD FINALIZASTP	Description "Registra o fim de SETUP"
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
Static Function fAponta(cOp,cOperac,cRecurso,cOperador,aItem,dDataIni,cHoraIni,dDataFim,cHoraFim,cMod, aEmpenhos, cPT, cLote, aUsuarios)
*****************************************************************************************************************************

Local i,x
Local cRetApon  := "NAO_OK"
Local cRoteiro 	:= ""
Local cQuery	:= ""
Local nPProduto := 2
Local nPQtdProd := 4
Local nPQtdPerda:= 5 
Local nPosUsu   := 0

Local nPPerdas  := 6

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
Local lEncOP	:=SuperGetMV("VD_ENCOPPO",.F.,.F.)   //// Define se as OPs do portal devem ou nใo ser encerradas
Local nPosEmp

Private _CE7cPT:=cPT


cProduto 	:= Padr(aItem[nPProduto],TamSx3("B1_COD")[1])
nQuant   	:= aItem[nPQtdProd]
nPerdas  	:= aItem[nPQtdPerda]

conout("Chamou fun็ใo fAponta")
                                    
/*********************************************
 *REGRA 1: Hora fim 5 minutos                *
 *********************************************/
SC2->(dbSetOrder(1))
SC2->(dbSeek(xFilial("SC2") + cOp))

SB1->(dbSetOrder(1))
SB1->(dbSeek(xFilial("SB1") + cProduto))

If SB1->B1_TIPO<>"PA"
	If !lEncOP
		_CE7cPT	:="P"
	    cPT		:="P"
	Endif
Endif		

/*********************************************
 *REGRA 2: Aponta ๚ltima Opera็ใo do Roteiro *
 *********************************************/
// Regra eliminada na Plasson, pois neste ponto o RECURSO/PRODUTO/OPERACAO ja esta validado
		
/*********************************************
 *REGRA 3: Pega o Recurso do Roteiro.        *
 *********************************************/
//cRecurso := SG2->G2_RECURSO Desabilitado porque eh obrigado informar o recurso agora.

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
	         
	Private	lMsErroAuto := .f.
	Private	lMostraErro := .T.
		
	msExecAuto({|x,y| Mata241(x,y)},aAutoCab, aDados,3)
		
	If lMsErroAuto
	  	lRet:=.F.
		cErro := ""	
		aErro := GetAutoGRLog()
	
		For i := 1 To Len(aErro)
			cErro += aErro[i] + Chr(13)+Chr(10)
		Next i
		conout(cErro)
		    
  	 	cRetApon := "Erro na requisi็ใo de empenho: " + cErro
		SetSoapFault("Aten็ใo","Problema ao efetuar requisi็ใo de empenho: " + cErro)
		Return cRetApon
	Endif              	
Endif

/**

*******************************************
 *APONTAMENTO PRODUวรO (MODELO 2)            *
 *********************************************/
If nQuant > 0  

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
	
	    If SG2VAL->(!Eof())
	    	
	    	nOperAnt:=SG2VAL->H6_QTDPROD
	        nOperac :=0
		    While SG2VAL->(!Eof())
		    	nOperac++
		        If SG2VAL->G2_OPERAC<cOperac
		            If SG2VAL->H6_QTDPROD<nQuant
				  	 	cRetApon := "Quantidade digitada ้ maior que a quantidade produzidas nas opera็๕es anteriores"
						SetSoapFault("Aten็ใo","Quantidade digitada ้ maior que a quantidade produzidas nas opera็๕es anteriores")
						Return cRetApon
		            Endif
					If SG2VAL->H6_QTDPROD<nOperAnt
	    				nOperAnt:=SG2VAL->H6_QTDPROD
					Endif
		        Else
		            If nOperac<>1 .and. (SG2VAL->H6_QTDPROD+nQuant)>nOperAnt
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

		Private	lMsErroAuto := .f.
		Private	lMostraErro := .T.
        
        If lDivMil
           SB1->(DBSetOrder(1))
           If SB1->B1_UM=="ML"
           		nQuant:=nQuant/1000
           Endif
        Endif
        
        If lRegPerda
        	nQuant-=nPerdas
        Endif
        
		aAutoCab := {}
		aAdd(aAutoCab,{"H6_FILIAL"  ,xFilial("SH6")    					, Nil})
		aAdd(aAutoCab,{"H6_OP"      ,Padr(cOP,TamSx3("H6_OP")[1])		, Nil})
		aAdd(aAutoCab,{"H6_PRODUTO" ,cProduto							, Nil})
		aAdd(aAutoCab,{"H6_RECURSO" ,cRecurso		 					, Nil})
		aAdd(aAutoCab,{"H6_OPERAC"  ,cOperac           					, Nil})
		aAdd(aAutoCab,{"H6_QTDPROD" ,nQuant    							, Nil})
		aAdd(aAutoCab,{"H6_QTDPERD" ,nPerdas   							, Nil})		
		aAdd(aAutoCab,{"H6_PT"      ,cPt								, Nil})  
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
//		aAdd(aAutoCab,{"AUTASKULT"  ,.T.									, Nil})

////		varinfo("a1", aAutoCab)

///		conout("Chamando apontamento de produ็ใo MATA681")
		
		msExecAuto({|x,y| Mata681(x,y)},aAutoCab,3)
				
		If lMsErroAuto
			lRet:=.F.
	
			cErro := ""
			aErro := GetAutoGRLog()
			For i := 1 To Len(aErro)
				cErro += aErro[i] + Chr(13)+Chr(10)
			Next i
			conout(cErro)
		    
		   cRetApon := "AP. PRODUวรO MOD2: " + cErro
		Else         
		
			cUpdt := " UPDATE ZH6010 "
			cUpdt += " SET ZH6_IDENT = '"+SH6->H6_IDENT+"' "                              
			cUpdt += " WHERE ZH6_FILIAL = '"+xFilial("SH6")+"' "
			cUpdt += " AND ZH6_OP = '"+SH6->H6_OP+"' "
			cUpdt += " AND ZH6_OPERAC = '"+SH6->H6_OPERAC+"' "
			cUpdt += " AND ZH6_IDENT = '' "											
			cUpdt += " AND D_E_L_E_T_ <> '*' "

			TCSQLExec(cUpdt)
		
			cRetApon := "OK"
		
		    If cPT=="T" .and. SH6->H6_PT<>"T"  /// Usuแrio selecionou apontamento total e OP nใo foi totalizada pois ainda existe saldo a produzir --> Chama rotina de encerramento
				
				Private	lMsErroAuto := .f.
				Private	lMostraErro := .T.
		   	
		   		aAutoCab := {}
				aadd(aAutoCab,{"H6_OP" 		, SH6->H6_OP 		,NIL})
				aadd(aAutoCab,{"H6_PRODUTO" , SH6->H6_PRODUTO 	,NIL})
				aadd(aAutoCab,{"H6_SEQ" 	, SH6->H6_SEQ 		,NIL})
				
////				msExecAuto({|x,y| Mata681(x,y)},aAutoCab,3)
				
				MsExecAuto({|x,Y|MATA680(aAutoCab,7)})
				
				If lMsErroAuto

					   cRetApon := "AP. PRODUวรO MOD2: APONTAMENTO DE PRODUวรO REALIZADO MAS NรO FOI POSSIVEL ENCERRAR A OP. FAVOR CONTATAR  DEPARTAMENTO DE PCP E INFORMAR O NUMERO DA OP."

				Endif
		    Endif

		Endif
	else // MOD1
		conout('AP MODELO 1 TESTE PORTAL')              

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

		msExecAuto({|x,y| Mata250(x,y)},aAutoCab,3)
				
		If lMsErroAuto
			lRet:=.F.              
			cErro := ""
			aErro := GetAutoGRLog()
			For i := 1 To Len(aErro)
				cErro += aErro[i] + Chr(13)+Chr(10)
			Next i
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
			conout("Debug apontamento de perdas")
			varinfo("A", aAutoCab)
			varinfo("B", aAutoItem)
			msExecAuto({|x,y,z| Mata685(x,y,z)},aAutoCab,aAutoItem,3)
		Endif
			
		If lMsErroAuto
			lRet:=.F.
					
			cErro:=""
			aErro := GetAutoGRLog()
			For i := 1 To Len(aErro)
				cErro += aErro[i] + Chr(13)+Chr(10)
			Next i
			conout(cErro)
	    
		    cRetApon := "AP. PERDAS: " + cErro
		Else
			cRetApon := "OK"
		Endif          
    Endif
Endif

Return cRetApon


WSSTRUCT stDadosSH6
	WSDATA aDados  as Array Of itensSH6  optional
EndWsStruct

WSSTRUCT itensSH6
	WSDATA CodOP		as String	optional
	WSDATA CodOperacao as String	optional
	WSDATA CodRecurso	as String	optional
	WSDATA DataIni		as Date		optional
	WSDATA DataFin		as Date		optional
	WSDATA HoraIni		as String	optional
	WSDATA HoraFin		as String	optional
	WSDATA QtdPerd		as FLOAT		optional
	WSDATA QtdProd		as FLOAT		optional
	WSDATA ModApon		as String	optional
EndWsStruct    

WSSTRUCT stDadosEmpenhos
	WSDATA xEmpenhos 	as Array Of dadosEmpenhos  optional
EndWsStruct

WSSTRUCT dadosEmpenhos
	WSDATA product_id	as String  optional
	WSDATA quantity	as Float  optional
	WSDATA ut 			as String  optional
	WSDATA address		as String  optional
EndWsStruct        

WSMETHOD PARAREC WSRECEIVE xEmpc, xFilc, xUsuario, xRecurso, xIniFim, xData, xHora, xMotivo  WSSEND aDadosSH6 WSSERVICE CET_APONTA_PRODUCAO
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
	
	conout("1. Inicio da SH6 em RECLOCK no Recurso")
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
		DisarmTransaction()

		SetSoapFault("Aten็ใo","Inicio de parada nใo encontrado!")
		Return .F.
	else
		SH6REC->(dbCloseArea())
	endIf
	SH6->(dbGoTo(cRecSH6))
	RecLock("SH6",.F.)
	SH6->(DbDelete())
	SH6->(MsUnLock())
	conout("2. Inicio da SH6 em RECLOCK no Recurso |"+cQuery+"|"+cDataIni)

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
		cErro := ""
		aErro := GetAutoGRLog()
		For i := 1 To Len(aErro)
			cErro += aErro[i] + Chr(13)+Chr(10)
		Next i
	    
	    cRet := "PARADA DE RECURSO: " + cErro	
			
		SetSoapFault("Aten็ใo",cRet)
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
endIf


::cReturn := "Recurso parado com sucesso!"

Return lReturn

WSMETHOD INICIASTP WSRECEIVE xEmpc, xFilc, xUsuario, xOP, xProduto, xOperacao, xRecurso, xData, xHora, xUsuarios  WSSEND aDadosSH6 WSSERVICE CET_APONTA_PRODUCAO
*************************************************************************************************************************************************************************
Local lReturn  	:= .T.
Local cEmpc			:= ::xEmpc
Local cFilc			:= ::xFilc
Local cOperador 	:= ::xUsuario
Local cOP			:= ::xOP
Local cProduto		:= ::xProduto
Local cOperacao	:= ::xOperacao
Local cRecurso  	:= ::xRecurso
Local cData			:= ::xData
Local cHora			:= ::xHora            
Local cUsuarios 	:= ::xUsuarios
Local aUsuarios		:= {}
Local nPosUsu
RpcSetType(3)
RpcSetEnv(cEmpc,cFilc,"","","PCP")      

If !Empty(cUsuarios)
	aUsuarios := &(cUsuarios)
Endif

RecLock("SH6",.T.)
SH6->H6_FILIAL	:= xFilial("SH6")
SH6->H6_OP		:= cOP
SH6->H6_OPERAC	:= cOperacao
SH6->H6_PRODUTO	:= cProduto
SH6->H6_RECURSO	:= cRecurso
SH6->H6_DATAINI	:= CtoD(cData)
SH6->H6_HREINI	:= cHora         
SH6->H6_OPERADO := cOperador
SH6->(MsUnLock())         

If len(aUsuarios) > 0	                	
	FOR nPosUsu := 1 To LEN(aUsuarios)
				
		RecLock("ZH6",.T.)
		ZH6->ZH6_FILIAL := xFilial("ZH6")
		ZH6->ZH6_OP:= cOP
		ZH6->ZH6_OPERAC:= cOperacao
		ZH6->ZH6_MAT := aUsuarios[nPosUsu]
		ZH6->ZH6_PERCEN := (1 / LEN(aUsuarios))            
		ZH6->ZH6_TIPO := "S"		
		ZH6->(MsUnLock())
	NEXT nPosUsu   
Endif

Return .T.


WSMETHOD FINALIZASTP WSRECEIVE xEmpc, xFilc, xUsuario, xOP, xProduto, xOperacao, xRecurso, xData, xHora, xUsuarios  WSSEND aDadosSH6 WSSERVICE CET_APONTA_PRODUCAO
*************************************************************************************************************************************************************************
Local lReturn  	:= .T.
Local cEmpc			:= ::xEmpc
Local cFilc			:= ::xFilc
Local cOperador 	:= ::xUsuario
Local cOP			:= ::xOP
Local cProduto		:= ::xProduto
Local cOperacao	:= ::xOperacao
Local cRecurso  	:= ::xRecurso
Local cData			:= ::xData
Local cHora			:= ::xHora        
Local cUsuarios 	:= ::xUsuarios
Local aUsuarios		:= {}
Local lReturn := .T.
Local cTimeStp:=""

RpcSetType(3)
RpcSetEnv(cEmpc,cFilc,"","","PCP")      

If !Empty(cUsuarios)
	aUsuarios := &(cUsuarios)
Endif

cQuery := "SELECT R_E_C_N_O_ AS H6RECNO "
cQuery += "FROM "+RetSqlName("SH6")+" SH6 "
cQuery += "WHERE "+RetSqlCond("SH6")+" "
cQuery += "AND H6_OP = '"+cOP+"' "
cQuery += "AND H6_OPERAC = '"+cOperacao+"' "
cQuery += "AND H6_RECURSO = '"+cRecurso+"' "
cQuery += "AND H6_HREFIM = '' "
cQuery += "AND H6_HREINI <> '' "

If Select("SH6REC") <> 0
	SH6REC->(dbCloseArea())
Endif

TCQuery cQuery Alias "SH6REC" New  


If SH6REC->(!EOF())
	SH6->(dbGoTo(SH6REC->H6RECNO))

	If cHora>=SH6->H6_HREINI

	    cTimeStp:=fCalcTempo(SH6->H6_HREINI,cHora)
	
		RecLock("SH6",.F.)     
		SH6->H6_DATAFIN	:= CtoD(cData)	
		SH6->H6_HREFIM := cHora
		SH6->H6_DIFREAL:= cTimeStp
		
		SH6->(MsUnLock())

    Else
		lReturn := .F.
		setSoapFault("Aten็ใo", "Hora final invแlida. Setup iniciado เs "+SH6->H6_HREINI+" hs!")
    Endif
Else        
	lReturn := .F.
	setSoapFault("Aten็ใo", "Inํcio de setup nใo encontrado! Verifique com o administrador do sistema!")
Endif

Return lReturn

WSMETHOD INICIAOP WSRECEIVE xEmpc, xFilc, xUsuario, xOP, xProduto, xOperacao, xRecurso, xIniFim, xData, xHora, xQtdProd, xQtdPerda, xVetPerda, xVetTotal, xEmpenhos, xUltOper, xPT, xLote, xUsuarios  WSSEND aDadosSH6 WSSERVICE CET_APONTA_PRODUCAO
*************************************************************************************************************************************************************************
Local lReturn  	:= .T.
Local cEmpc			:= ::xEmpc
Local cFilc			:= ::xFilc
Local cOperador 	:= ::xUsuario
Local cOP			:= ::xOP
Local cProduto		:= ::xProduto
Local cOperacao	:= ::xOperacao
Local cRecurso  	:= ::xRecurso
Local cIniFim		:= ::xIniFim
Local cData			:= ::xData
Local cHora			:= ::xHora
Local nQtdProd		:= ::xQtdProd
Local nQtdPerda	:= ::xQtdPerda
Local cVetPerda	:= ::xVetPerda
Local cVetTotal	:= ::xVetTotal
Local cEmpenhos	:= ::xEmpenhos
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
Local nPosUsu, l
Private lAutoErrNoFile := .T.
Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.

Default nQtdProd	:= "0"
Default nQtdPerda	:= "0"
Default cVetPerda	:= "{}"
Default cVetTotal	:= ""

nQtdProd	:= Val(nQtdProd)
nQtdPerda	:= Val(nQtdPerda)

aVetPerda	:= &(cVetPerda)
conout(cEmpenhos)
If !Empty(cEmpenhos)
	aEmpenhos	:= &(cEmpenhos)
	conout(varInfo("a1",&(cEmpenhos)))
Endif                

If !Empty(cUsuarios)
   aUsuarios := &(cUsuarios)
Endif

If Trim(cVetTotal)==''
	aadd(aProducao,{cOP,cProduto,cOperacao,nQtdProd,nQtdPerda,aVetPerda})
else
	// {OP,PRODUTO,OP,Q,Q,{ {'MOTIVO',Q},UT }
	conout(cVetTotal)
	aProducao := &(cVetTotal)
endIf

If Empty(cPT)
	cPT := "P"
Endif

RpcSetType(3)
RpcSetEnv(cEmpc,cFilc,"","","PCP")

//Grava log de execu็ใo do WS: Toda chamada de apontamento serแ gravada
/*
RecLock("U7L",.T.)
U7L->U7L_FILIAL := xFilial("U7L")
U7L->U7L_WS		:= 'CET_APONTA_PRODUCAO'
U7L->U7L_METHOD := 'SETPROD'
U7L->U7L_DATLOG := Date()
U7L->U7L_HORLOG := Time()
U7L->U7L_XMLREQ := HttpOtherContent() //XML da requisi็ใo Soap
U7L->(MsUnLock())
*/
If cIniFim == "INI"   //// Inicia Produ็ใo
	
	SC2->(dbSetOrder(1))
	If !SC2->(dbSeek(xFilial("SC2") + AllTrim(cOP)))
		SetSoapFault("Aten็ใo(SC2)","Ordem de Produ็ใo nใo localizada!")
		Return .F.
	Endif
	
	If SC2->C2_QUJE>=SC2->C2_QUANT
		SetSoapFault("Aten็ใo(SC2)","Ordem de Produ็ใo com quantidade total apontada!")
		Return .F.
	endIf
	
	conout("1. Inicio da SH6 em RECLOCK -- Inicio de OP")
	RecLock("SH6",.T.)
	SH6->H6_FILIAL	:= xFilial("SH6")
	SH6->H6_OP		:= cOP
	SH6->H6_OPERAC	:= cOperacao
	SH6->H6_PRODUTO	:= cProduto
	SH6->H6_RECURSO	:= cRecurso
	SH6->H6_DATAINI	:= CtoD(cData)
	SH6->H6_HORAINI	:= cHora
	SH6->H6_OPERADO := cOperador
	SH6->(MsUnLock())
	
	If len(aUsuarios) > 0	                	
		FOR nPosUsu := 1 To LEN(aUsuarios)
				
			RecLock("ZH6",.T.)
			ZH6->ZH6_FILIAL := xFilial("ZH6")
			ZH6->ZH6_OP:= cOP
			ZH6->ZH6_OPERAC:= cOperacao
			ZH6->ZH6_MAT := aUsuarios[nPosUsu]
			ZH6->ZH6_PERCEN := (1 / LEN(aUsuarios))
			ZH6->ZH6_TIPO := "A"
			ZH6->(MsUnLock())
		NEXT nPosUsu   
	Endif	
	
	conout("1. Fim da SH6 em RECLOCK -- Inicio de OP")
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
	
elseIf cIniFim == "EXC"  //// Exclui apontamento de inicio
	
	fQueryInicio(cOP,cProduto,cOperacao,cRecurso)
	nCont := 0
	While SH6REC->(!EOF())
		nCont++
		cRecSH6 = SH6REC->H6RECNO
		SH6REC->(dbSkip())
	EndDo
	
	If nCont == 0
		//RecLock("U7L",.F.)
		//U7L->U7L_RETURN := Padr("Recurso nใo informado. Favor informar!",TamSx3("U7L_RETURN")[1])
		//U7L->(MsUnLock())
		
		SetSoapFault("Aten็ใo(EXC)","Inicio de produ็ใo nใo encontrado!")
		Return .F.
	else
		SH6REC->(dbCloseArea())
	endIf
	//Deleto o registro que marcou o inicio do apontamento
	SH6->(dbGoTo(cRecSH6))
	RecLock("SH6",.F.)
	SH6->(DbDelete())
	SH6->(MsUnLock())
	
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
	Begin Transaction
	conout("ENTROU NO ELSE")
	//Aqui inicio o for do aProducao
	For l := 1 To Len(aProducao)
		conout("Entrou no for")
		cProduto := PADR(aProducao[l][2],TamSx3("B1_COD")[1])
		cOP		 := PADR(aProducao[l][1],TamSx3("H6_OP")[1])
		cOperacao:= PADR(aProducao[l][3],TamSx3("G2_OPERAC")[1])
		nQtdProd := aProducao[l][4]
		nQtdPerda:= aProducao[l][5]
		
		fQueryInicio(cOP,cProduto,cOperacao,cRecurso) // Busca inicio do apontamento na SH6
		nCont := 0
		
		If SH6REC->(!EOF())
			conout("Localizou o Inicio - Deve ser unico ")
			cRecSH6 = SH6REC->H6RECNO
			cDataIni= SH6REC->H6_DATAINI
			cHoraIni= SH6REC->H6_HORAINI     
			cOperador = SH6REC->H6_OPERADO
		Else
			conout("NรO LOCALIZADO o Inicio - Deve ser unico")
			cRetApon := ""
			SH6REC->(dbCloseArea())
			DisarmTransaction()
			//RecLock("U7L",.F.)
			//U7L->U7L_RETURN := Padr("Recurso nใo informado. Favor informar!",TamSx3("U7L_RETURN")[1])
			//U7L->(MsUnLock())
			SetSoapFault("Aten็ใo(FIN)","Inicio de produ็ใo nใo encontrado - "+cRetApon)
			Return .F.
		Endif
		
		conout("cMod "+cMod)
		
		If cMod == "MOD2"
			//Deleto o registro que marcou o inicio do apontamento
			conout("Deletando registro "+Transf(cRecSH6,"999999"))
			SH6->(dbGoTo(cRecSH6))
			RecLock("SH6",.F.)
			SH6->(DbDelete())
			SH6->(MsUnLock())
		endIf
		
		conout("Localizando produto "+cProduto)
		
		If !SB1->(dbSeek(xFilial("SB1") + cProduto))
			DisarmTransaction()
			// depois da transacao mesmo, pq o registro foi inserido antes da transacao.
			//RecLock("U7L",.F.)
			//U7L->U7L_RETURN := "Produto " + cProduto + " nใo encontrado!"
			//U7L->(MsUnLock())
			
			SetSoapFault("Aten็ใo","Produto " + cProduto + " nใo encontrado!")
			Return .F.
		Endif
		
		/************************************************************
		* Depois das valida็๕es, executa o apontamento             *
		************************************************************/
		
		SC2->(dbSetOrder(1))
		
		conout("Localizando OP "+cOP)
		
		lAchou := .F.
		cDatRF := ""
		conout("OP:"+cOP)
		If SC2->(dbSeek(xFilial("SC2") + cOP))
			If Empty(SC2->C2_DATRF)  .and. SC2->C2_QUANT > SC2->C2_QUJE
				lAchou := .T.
				conout("OP:"+cOP)
			else
				cDatRF := SC2->C2_DATRF
			Endif
		EndIf
		
		If lAchou
			cOP := SC2->(C2_NUM + C2_ITEM + C2_SEQUEN)
			//Chama rotina para apontamento da producao
			//Passo a posicao zero porque nesta rotina sempre estara apontando apenas 1 produto por vez.
			conout("Chamando fAponta "+cOP)
			
			cRetAp := fAponta(cOp, cOperacao, cRecurso, cOperador, aProducao[l],StoD(cDataIni),cHoraIni,CtoD(cData),cHora,cMod, aEmpenhos, cPT, cLote, aUsuarios)
			If cRetAp <> "OK"
				DisarmTransaction()
				MsUnlockAll()
				conout("Erro apos chamada fAponta "+cOP)
				
				SetSoapFault("Aten็ใo","Erro Apontamento produto '" + cProduto + "'("+Cop+"): " + cRetAp)
				Return .F.
			Endif
		Else
			DisarmTransaction()
			
			If (Empty(cDatRF))
				SetSoapFault("Aten็ใo","Ordem de produ็ใo '"+cOP+"' nใo encontrada!")
			else
				SetSoapFault("Aten็ใo","Ordem de produ็ใo '"+cOP+"' jแ foi finalizada!")
			endIf
			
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

Return lReturn



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณfGeraEstoqueบAutor  ณ LUCAS DA SILVA     บ Data ณ 30/05/2016บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออส	ออออออฯอออออออออออนฑฑ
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
		aAdd(aDados,{"D3_TM"     , "498"                         , Nil})
	//	aAdd(aDados,{"D3_DOC"    , NextNumero("SD3",2,"D3_DOC",.T.), Nil})
		aAdd(aDados,{"D3_DOC"    , SubStr(cOP,1,9)					, Nil})
		aAdd(aDados,{"D3_COD"    , cProduto                    	, Nil})
		aAdd(aDados,{"D3_QUANT"  , nQtdProd		                 	, Nil})
		aAdd(aDados,{"D3_LOTECTL", cOP			                 	, Nil})
		aAdd(aDados,{"D3_LOCAL"  , SB1->B1_LOCPAD						, Nil})
		aAdd(aDados,{"D3_LOCALIZ", SH1->H1_ZLOCAL						, Nil})
		
		msExecAuto({|x,y| Mata240(x,y)},aDados,3)
		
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
conout('OPERACAO ANTERIOR: '+SG2->G2_OPERAC+"|"+SG2->G2_C7ESTOQ)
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


User Function FTESTEAPO
***********************
/*

aItem==>{}
Local nPProduto := 2
Local nPQtdProd := 4
Local nPQtdPerda:= 5 
Local nPosUsu   := 0
Local nPPerdas  := 6 Array com perdas
*/

//fAponta(cOp		,cOperac,cRecurso,cOperador,aItem				,dDataIni			,cHoraIni,dDataFim			,cHoraFim,cMod, aEmpenhos, cPT, cLote, aUsuarios)
aAponta:={,"281370Z",,188,17,{}}
fAponta("36002201001","DC","000010","1 PESSOA",aAponta,CTOD("09/12/2016"),"09:00",CTOD("09/12/2016"),"09:10","MOD2", {}			, "P", "TESTE", {"1 PESSOA"})

Return
