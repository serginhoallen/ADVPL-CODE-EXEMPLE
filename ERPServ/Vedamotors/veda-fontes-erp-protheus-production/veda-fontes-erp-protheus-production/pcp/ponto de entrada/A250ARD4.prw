#include "protheus.ch"
#include "topconn.ch"

User Function A250ARD4
**********************
Local aRet:=ParamIXB  //// [1] RECNO sd4, [2] qtd requisitar, [3] produto, [4] local, [7] sld do empenho, [11] op, [12] qtdorigem ,
Local aSave:=SaveArea1({"SC2","SD4","SB1","SH1"})
Local i
Local lAchou:=.F.
Local cQuery:=""
Local cProdMod:=" "
Local nFatorMOD:=1

SH1->(DBSetOrder(1))

/*
If 1<>1   /// Método atual apenas CC de apoio

	If SH1->(DBSeek(xFilial("SH1")+SH6->H6_RECURSO)).and.!Empty(SH1->H1_ZVDCC)
	
		cProdMod:="MOD"+SH1->H1_ZVDCC
	
		If  SB1->(DBSeek(xFilial("SB1")+cProdMod))	
			
			cQuery += " SELECT SUM(D3_QUANT) REQMOD FROM "+RetSqlTab("SD3")
			If FunName()=="MATA681"
				cQuery += " 	LEFT JOIN "+RetSqlTab("ZH6")+" ON ZH6_FILIAL = '"+xFilial("ZH6")+"' AND ZH6_OP = '"+SH6->H6_OP+"' AND ZH6_OPERAC = '"+SH6->H6_OPERAC+"' AND ZH6_IDENT = '"+SH6->H6_IDENT+"' AND ZH6_RECURS = '"+SH6->H6_RECURSO+"' AND ZH6.D_E_L_E_T_ <> '*' AND ZH6_TIPO='A' "
			Else  /// PORTAL
				cQuery += " 	LEFT JOIN "+RetSqlTab("ZH6")+" ON ZH6_FILIAL = '"+xFilial("ZH6")+"' AND ZH6_OP = '"+SH6->H6_OP+"' AND ZH6_OPERAC = '"+SH6->H6_OPERAC+"' AND ZH6_IDENT = ' ' AND ZH6_RECURS = '"+SH6->H6_RECURSO+"' AND ZH6.D_E_L_E_T_ <> '*'  AND ZH6_TIPO='A' "
			Endif 
			cQuery += " WHERE 
			cQuery += " 	D3_FILIAL = '"+xFilial("SD3")+"' "
			cQuery += " 	AND D3_OP = '"+SH6->H6_OP+"' "			
			cQuery += " 	AND D3_IDENT = '"+SH6->H6_IDENT+"' "									
			cQuery += " 	AND D3_COD = 'MOD"+SH1->H1_CCUSTO+"'  "									
			cQuery += " 	AND SD3.D_E_L_E_T_ <> '*' AND D3_ESTORNO<>'S' "
	
			If Select("SH6MOD") <> 0
				SH6MOD->(dbCloseArea())
			Endif
			
			TCQuery cQuery Alias "SH6MOD" New
			
			If SH6MOD->REQMOD>0
	
				SD4->(DBSetOrder(2))
				SB1->(DBSetOrder(2))
	
				If SD4->(DBSeek(xFilial('SD4')+SH6->H6_OP+SB1->B1_COD))
	
					For i:=1 to len(aRet[1]) 
						If aRet[1][i][1]==SD4->(Recno())
							If i<>nPosComp
								aRet[1][i][2]:=SH6MOD->REQMOD
							Endif
							lAchou:=.T.
						Endif
					Next i
					
					If !lAchou
	
						aadd(aRet,{{SD4->(Recno()), ;
									SH6MOD->REQMOD, ;
									SD4->D4_COD,;
									SD4->D4_LOCAL,;
									SD4->D4_TRT,;															//05
									SD4->D4_OPORIG,;      													//06
									SH6MOD->REQMOD,;
									DTOS(SD4->D4_DTVALID),;													//08
									SD4->D4_LOTECTL,;														//09
									SD4->D4_NUMLOTE,;														//10
									SD4->D4_OP,;															//11
									SD4->D4_QTDEORI,;														//12
									SD4->D4_QTDEORI,; 													//13
									SD4->D4_POTENCI	;													//14
										}})
									
			//// [1] RECNO sd4, [2] qtd requisitar, [3] produto, [4] local, [7] sld do empenho, [11] op, [12] qtdorigem ,				
					Endif
				Endif
			Endif
		
		
		Endif

	Endif

	
Else */  /// Método novo com CC de apoio + CC de cooperativa
	
	If SH1->(DBSeek(xFilial("SH1")+SH6->H6_RECURSO)).and. (!Empty(SH1->H1_ZVDCC) .or.!Empty(SH1->H1_ZVDCC2)) 
	
		cProdMod:="MOD"+SH1->H1_ZVDCC2
		SB1->(DBSETORDER(1))
		If !Empty(SH1->H1_ZVDCC2) .and. SB1->(DBSeek(xFilial("SB1")+cProdMod))	
			
			cQuery += " SELECT SUM(D3_QUANT) REQMOD FROM "+RetSqlTab("SD3")
			If FunName()=="MATA681"
				cQuery += " 	INNER JOIN "+RetSqlTab("ZH6")+" ON ZH6_FILIAL = '"+xFilial("ZH6")+"' AND ZH6_OP = '"+SH6->H6_OP+"' AND ZH6_OPERAC = '"+SH6->H6_OPERAC+"' AND ZH6_IDENT = '"+SH6->H6_IDENT+"' AND ZH6_RECURS = '"+SH6->H6_RECURSO+"' AND ZH6.D_E_L_E_T_ <> '*' AND ZH6_TIPO='A' "
			Else  /// PORTAL
				cQuery += " 	INNER JOIN "+RetSqlTab("ZH6")+" ON ZH6_FILIAL = '"+xFilial("ZH6")+"' AND ZH6_OP = '"+SH6->H6_OP+"' AND ZH6_OPERAC = '"+SH6->H6_OPERAC+"' AND ZH6_IDENT = ' ' AND ZH6_RECURS = '"+SH6->H6_RECURSO+"' AND ZH6.D_E_L_E_T_ <> '*'  AND ZH6_TIPO='A' "
			Endif 
			cQuery += " 	INNER JOIN "+RetSqlTab("SRA")+" ON RA_FILIAL = '"+xFilial("SRA")+"' AND RA_MAT=ZH6_MAT AND RA_CC='"+SH1->H1_ZVDCC2+"' AND SRA.D_E_L_E_T_ <> '*'  "

			cQuery += " WHERE 
			cQuery += " 	D3_FILIAL = '"+xFilial("SD3")+"' "
			cQuery += " 	AND D3_OP = '"+SH6->H6_OP+"' "			
			cQuery += " 	AND D3_IDENT = '"+SH6->H6_IDENT+"' "									
			cQuery += " 	AND D3_COD = 'MOD"+SH1->H1_CCUSTO+"'  "									
			cQuery += " 	AND SD3.D_E_L_E_T_ <> '*' AND D3_ESTORNO<>'S' "
	
			If Select("SH6MOD") <> 0
				SH6MOD->(dbCloseArea())
			Endif
			
			TCQuery cQuery Alias "SH6MOD" New
			
			If SH6MOD->REQMOD>0
	
				SD4->(DBSetOrder(2))
				SB1->(DBSetOrder(2))
	
				nFatorMOD:=U_fGetFatMOD(SH6->H6_OP, SH6->H6_OPERAC, SH6->H6_RECURSO)
				
				If SD4->(DBSeek(xFilial('SD4')+SH6->H6_OP+SB1->B1_COD))
	
					For i:=1 to len(aRet[1]) 
						If aRet[1][i][1]==SD4->(Recno())
							If i<>nPosComp
								aRet[1][i][2]:=SH6MOD->REQMOD*nFatorMOD
							Endif
							lAchou:=.T.
						Endif
					Next i
					

					If !lAchou
	
						aadd(aRet,{{SD4->(Recno()), ;
									SH6MOD->REQMOD, ;
									SD4->D4_COD,;
									SD4->D4_LOCAL,;
									SD4->D4_TRT,;															//05
									SD4->D4_OPORIG,;      													//06
									SH6MOD->REQMOD*nFatorMOD,;
									DTOS(SD4->D4_DTVALID),;													//08
									SD4->D4_LOTECTL,;														//09
									SD4->D4_NUMLOTE,;														//10
									SD4->D4_OP,;															//11
									SD4->D4_QTDEORI,;														//12
									SD4->D4_QTDEORI,; 													//13
									SD4->D4_POTENCI	;													//14
										}})
						lAchou:=.T.				
			//// [1] RECNO sd4, [2] qtd requisitar, [3] produto, [4] local, [7] sld do empenho, [11] op, [12] qtdorigem ,				
					Endif
				Endif
			Endif
		
		
		Endif

		cProdMod:="MOD"+SH1->H1_ZVDCC
		SB1->(DBSETORDER(1))
		If !Empty(SH1->H1_ZVDCC) .and. SB1->(DBSeek(xFilial("SB1")+cProdMod))	
			
			cQuery := " SELECT SUM(D3_QUANT) REQMOD FROM "+RetSqlTab("SD3")

			If !lAchou   /// Caso não tenha requisitado CC de cooperativa H1_ZVDCC2 requisita pelo menos um apoio  
			
				If FunName()=="MATA681"
					cQuery += " 	LEFT JOIN "+RetSqlTab("ZH6")+" ON ZH6_FILIAL = '"+xFilial("ZH6")+"' AND ZH6_OP = '"+SH6->H6_OP+"' AND ZH6_OPERAC = '"+SH6->H6_OPERAC+"' AND ZH6_IDENT = '"+SH6->H6_IDENT+"' AND ZH6_RECURS = '"+SH6->H6_RECURSO+"' AND ZH6.D_E_L_E_T_ <> '*' AND ZH6_TIPO='A' "
				Else  /// PORTAL
					cQuery += " 	LEFT JOIN "+RetSqlTab("ZH6")+" ON ZH6_FILIAL = '"+xFilial("ZH6")+"' AND ZH6_OP = '"+SH6->H6_OP+"' AND ZH6_OPERAC = '"+SH6->H6_OPERAC+"' AND ZH6_IDENT = ' ' AND ZH6_RECURS = '"+SH6->H6_RECURSO+"' AND ZH6.D_E_L_E_T_ <> '*'  AND ZH6_TIPO='A' "
				Endif 
			
			Else /// requisita apoios diferentes do CC de cooperativa
			
				If FunName()=="MATA681"
					cQuery += " 	INNER JOIN "+RetSqlTab("ZH6")+" ON ZH6_FILIAL = '"+xFilial("ZH6")+"' AND ZH6_OP = '"+SH6->H6_OP+"' AND ZH6_OPERAC = '"+SH6->H6_OPERAC+"' AND ZH6_IDENT = '"+SH6->H6_IDENT+"' AND ZH6_RECURS = '"+SH6->H6_RECURSO+"' AND ZH6.D_E_L_E_T_ <> '*' AND ZH6_TIPO='A' "
				Else  /// PORTAL
					cQuery += " 	INNER JOIN "+RetSqlTab("ZH6")+" ON ZH6_FILIAL = '"+xFilial("ZH6")+"' AND ZH6_OP = '"+SH6->H6_OP+"' AND ZH6_OPERAC = '"+SH6->H6_OPERAC+"' AND ZH6_IDENT = ' ' AND ZH6_RECURS = '"+SH6->H6_RECURSO+"' AND ZH6.D_E_L_E_T_ <> '*'  AND ZH6_TIPO='A' "
				Endif 
				cQuery += " 	INNER JOIN "+RetSqlTab("SRA")+" ON RA_FILIAL = '"+xFilial("SRA")+"' AND RA_MAT=ZH6_MAT AND RA_CC<>'"+SH1->H1_ZVDCC2+"' AND SRA.D_E_L_E_T_ <> '*'  "
			
			Endif
			cQuery += " WHERE 
			cQuery += " 	D3_FILIAL = '"+xFilial("SD3")+"' "
			cQuery += " 	AND D3_OP = '"+SH6->H6_OP+"' "			
			cQuery += " 	AND D3_IDENT = '"+SH6->H6_IDENT+"' "									
			cQuery += " 	AND D3_COD = 'MOD"+SH1->H1_CCUSTO+"'  "									
			cQuery += " 	AND SD3.D_E_L_E_T_ <> '*' AND D3_ESTORNO<>'S' "
	
			If Select("SH6MOD") <> 0
				SH6MOD->(dbCloseArea())
			Endif
			
			TCQuery cQuery Alias "SH6MOD" New
			
			
			If SH6MOD->REQMOD>0
	
				SD4->(DBSetOrder(2))
				SB1->(DBSetOrder(2))
				lAchou:=.F.

				nFatorMOD:=U_fGetFatMOD(SH6->H6_OP, SH6->H6_OPERAC, SH6->H6_RECURSO)

				If SD4->(DBSeek(xFilial('SD4')+SH6->H6_OP+SB1->B1_COD))
	
					For i:=1 to len(aRet[1]) 
						If aRet[1][i][1]==SD4->(Recno())
							If i<>nPosComp
								aRet[1][i][2]:=SH6MOD->REQMOD*nFatorMOD
							Endif
							lAchou:=.T.
						Endif
					Next i
					
					If !lAchou
	
						aadd(aRet,{{SD4->(Recno()), ;
									SH6MOD->REQMOD, ;
									SD4->D4_COD,;
									SD4->D4_LOCAL,;
									SD4->D4_TRT,;															//05
									SD4->D4_OPORIG,;      													//06
									SH6MOD->REQMOD*nFatorMOD,;
									DTOS(SD4->D4_DTVALID),;													//08
									SD4->D4_LOTECTL,;														//09
									SD4->D4_NUMLOTE,;														//10
									SD4->D4_OP,;															//11
									SD4->D4_QTDEORI,;														//12
									SD4->D4_QTDEORI,; 													//13
									SD4->D4_POTENCI	;													//14
										}})
									
			//// [1] RECNO sd4, [2] qtd requisitar, [3] produto, [4] local, [7] sld do empenho, [11] op, [12] qtdorigem ,				
					Endif
				Endif
			Endif
		
		Endif

	Endif

///Endif

///Fabricio 28/05/20
If Type("_CE7cPT")<>"U"   //// 	Tipo do apontamento selecionado no portal (Total ou Parcial)
   If SH6->H6_PT<>_CE7cPT
	   Reclock("SH6",.f.)
	   SH6->H6_PT:=_CE7cPT
	   SH6->(MSUnlock())
	   If SD3->D3_IDENT==SH6->H6_IDENT .and. SD3->D3_OP==SH6->H6_OP .and. SD3->D3_CF='PR0'
		   Reclock("SD3",.f.)
		   SD3->D3_PARCTOT:=_CE7cPT
		   SD3->(MSUnlock())
	   Endif
   Endif
Endif

RestArea1(aSave)

Return aRet


User Function fGetFatMOD(cOP,cOperac,cRecurso)
**********************************************
Local nFatorMOD:=1

SH1->(DBSetOrder(1))

If SH1->(DBSeek(xFilial("SH1")+cRecurso)) .and. SH1->H1_VFATMOD=="S"
	SC2->(DBSetOrder(1))
	If SC2->(DBSeek(xFilial("SC2")+Padr(cOP,11)))
		SG2->(DBSetOrder(1))
		If SG2->(DBSeek(xFilial("SG2")+SC2->C2_PRODUTO+If(Empty(SC2->C2_ROTEIRO),"01",SC2->C2_ROTEIRO)+cOperac))
			If SG2->G2_VFATMOD<>0
				nFatorMOD:=SG2->G2_VFATMOD/100
			Endif
		Endif
	Endif 
Endif

Return nFatorMOD
