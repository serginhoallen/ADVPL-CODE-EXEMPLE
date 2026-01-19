
#include 'rwmake.ch'
#Define  CRLF    (chr(13)+chr(10))
#define TAB chr(09) 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³PE_MT100AGR ºAutor ³Microsiga           º Data ³  08/11/13  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³PE apos gravacao do documentos de entrada                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 11                                                      º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT100AGR()
                 
Local aArea		:= GetArea()
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSC2	:= SC2->(GetArea())
Local nQtdOP	:= 0
Local nQtdServ	:= 0
Local cObrig 	:= ''
Local cFilSG2 	:= xFilial( 'SG2' )
Local cFilSH6 	:= xFilial( 'SH6' )
Local cQrySG2 := ''
Local cQrySH6 := ''
Local cMsg := ''


If INCLUI .or. ALTERA //ALTERA É USADO NA CLASSIFICAÇÃOINCLUI
	
	//Testa se NF de entrada é de serviço de BN
	SD1->( dbSetOrder(1) )
	SD1->( dbSeek(xFilial("SD1") + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA,.f.) )
	
	While SD1->( !Eof() ) .And. SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA == SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA
		
		// alterado por Luciano Correa em 31/01/14, a cobranca do servico e no CFOP 1124, as mercadorias que retornam no CFOP 1902 e 1925....
		//If !Empty(SD1->D1_OP) .and. Alltrim(SD1->D1_CF) $ "1902/2902/1925/2925" //Se for retorno de Beneficiamento, devemos trocar o local padrão para o do fornecedor.
		If !Empty(SD1->D1_OP) .and. Alltrim(SD1->D1_CF) $ "1124/2124/1125/2125"
			
			SC2->( dbSetOrder( 1 ) )
			SC2->( dbSeek( xFilial( 'SC2' ) + SD1->D1_OP, .f. ) )          
			
			//cObrig := posicione('SG2', 1, cFilSG2 + SC2->C2_PRODUTO + If( !Empty( SC2->C2_ROTEIRO ), SC2->C2_ROTEIRO, '01' ) + SD1->D1_OP_OPER, 'G2_OBRIG')
			If !Empty(SC2->C2_FORNEC) .and. !Empty(SC2->C2_LOJA) 
				//nPosOPER
				cQrySG2 := "Select G2_OPERAC, G2_RECURSO, G2_OBRIG "+ CRLF
				cQrySG2 += " FROM " + RetSqlName('SG2') + ' SG2 ' + CRLF
				cQrySG2 += " WHERE "+ CRLF
				cQrySG2 += " G2_FILIAL = '" + xFilial('SG2') + "'" + CRLF
				cQrySG2 += " 	AND G2_CODIGO = '" + SC2->C2_ROTEIRO + "'" + CRLF
				cQrySG2 += " 	AND G2_PRODUTO = '"+SC2->C2_PRODUTO+"'" + CRLF 
	         	cQrySG2 += " 	AND G2_OPERAC <= '"+ alltrim(SD1->D1_OP_OPER)  +"'" + CRLF  /*aCols[ i, nPosOPER ]*/
				cQrySG2 += "	AND D_E_L_E_T_ = ''" + CRLF 
				
				//MemoWrite("C:\leef\sg2_"+cValTochar(i)+".txt", cQrySG2)  
				cQrySG2 := ChangeQuery(cQrySG2)
				
				If Select('T_SG2') > 0 
					dbSelectArea('T_SG2') 
					dbCloseArea() 
				EndIf 
				
				dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQrySG2), 'T_SG2', .F., .F.) 
				
				dbSelectArea("T_SG2")
				nQtdServ := SD1->D1_QUANT
				
				while !T_SG2->(EOF())
					
					cQrySH6 := "Select SUM(H6_QTDPROD) SUM"+ CRLF
					cQrySH6 += " FROM " + RetSqlName('SH6') + ' SH6 ' + CRLF
					cQrySH6 += " WHERE "+ CRLF
					cQrySH6 += " H6_FILIAL = '" + xFilial('SH6') + "'" + CRLF
					cQrySH6 += " 	AND H6_OP = '" + SD1->D1_OP + "'" + CRLF 
					cQrySH6 += " 	AND H6_OPERAC = '"+T_SG2->G2_OPERAC+"'" + CRLF 
					cQrySH6 += "	AND SH6.D_E_L_E_T_ = '' GROUP BY H6_QTDPROD " + CRLF 
					
					MemoWrite("C:\leef\sh6_"+T_SG2->G2_OPERAC+".txt", cQrySH6) 
					cQrySH6 := ChangeQuery(cQrySH6)
					
					If Select('T_SH6') > 0 
						dbSelectArea('T_SH6') 
						dbCloseArea() 
					EndIf 
					dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQrySH6), 'T_SH6', .F., .F.) 
					
					cQrySC2 := "Select C2_QUANT QUANT"+ CRLF
					cQrySC2 += " FROM " + RetSqlName('SC2') + ' SC2 ' + CRLF
					cQrySC2 += " WHERE "+ CRLF
					cQrySC2 += " C2_FILIAL = '" + xFilial('SC2') + "'" + CRLF
					cQrySC2 += " 	AND C2_NUM+C2_ITEM+C2_SEQUEN = '" + SD1->D1_OP + "'" + CRLF 
					cQrySC2 += " 	AND SC2.D_E_L_E_T_ = '' " + CRLF 
					
					MemoWrite("C:\leef\sh6_"+T_SG2->G2_OPERAC+".txt", cQrySH6) 
					cQrySC2 := ChangeQuery(cQrySC2)
					
					If Select('T_SC2') > 0 
						dbSelectArea('T_SC2') 
						dbCloseArea() 
					EndIf 
					dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQrySC2), 'T_SC2', .F., .F.) 
				
					If T_SH6->SUM+NQtdServ <= T_SC2->QUANT
						aMata680 := {}
						aadd(aMata680,{"H6_FILIAL"   ,  xFilial("SH6")     	,Nil})
						aadd(aMata680,{"H6_OP"       ,  SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)   	,Nil})
						aadd(aMata680,{"H6_PRODUTO"  ,  SC2->C2_PRODUTO  	,Nil})
						aadd(aMata680,{"H6_LOCAL"    ,  SC2->C2_LOCAL	    ,Nil})
						aadd(aMata680,{"H6_CODROT"   ,  SC2->C2_ROTEIRO	    ,Nil})
						aadd(aMata680,{"H6_OPERAC"   ,  T_SG2->G2_OPERAC    ,Nil})
						// substituido por Luciano Correa em 15/01/14...
						//aadd(aMata680,{"H6_RECURSO"  ,  '699'   	        ,Nil})
						aadd(aMata680,{"H6_RECURSO"  ,  T_SG2->G2_RECURSO   ,Nil})
						aadd(aMata680,{"H6_QTDPROD"  ,  NQtdServ		    ,Nil})
						// inserido por Luciano Correa em 08/08/14...
						aadd(aMata680,{"H6_DATAINI"  ,  dDataBase		  	,Nil})
						aadd(aMata680,{"H6_DATAFIN"  ,  dDataBase		  	,Nil})
						//aadd(aMata680,{"H6_HORAINI"  ,  '00:00'		  		,Nil})
						//aadd(aMata680,{"H6_HORAFIM"  ,  '00:01'		  		,Nil})
						aadd(aMata680,{"H6_TEMPO"  ,  '00:01'		  		,Nil})
						
						lMsErroAuto := .F.
						
						msExecAuto({|x,y|MATA681(x,y)},aMata680, 3 )
						
						If lMsErroAuto
							Mostraerro()
						EndIf
					Else
						if T_SG2->G2_OBRIG == 'N'
							cMsg += TAB+SD1->D1_OP+T_SG2->G2_OPERAC+CRLF
						eNDiF
					EndIf
					
					T_SG2->(DbSkip())
				EndDo
				T_SG2->(dbCloseArea())
			EndIf
		EndIf
		
		SD1->( dbSkip() )
	End
	if alltrim(cMsg) <> ''
	
		cMsg :="As Ordens abaixo não foram apontadas: "+CRLF+cMsg
		MsgAlert(cMsg, "Atenção")
	EndIf
EndIf

RestArea(aAreaSC2)
RestArea(aAreaSD1)
RestArea(aArea)

Return
