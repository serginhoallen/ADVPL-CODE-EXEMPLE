#include "rwmake.ch"     
#include "topconn.ch"

User Function RelSPBDesc()

Local nOpca 	:= 0
Local aRegs		:={}
Local cPerg 	:= Substr("2RelSPBDesc"+Space(10),1,10)
Local aSays		:={ }
Local aButtons	:= { }

Private lAbortPrint := .F.
Private cFilSRA   := ""
Private aDTb_	  := {}

cCadastro := OemToAnsi("Geracao de Relatorio - Descontos Excessivos") 

aAdd(aRegs,{cPerg,"01","Data Inicial:","","","mv_ch1","D",008,0,0,"G","","mv_par01","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Data Final  :","","","mv_ch2","D",008,0,0,"G","","mv_par02","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Periodo     :","","","mv_ch3","N",001,0,0,"C","","mv_par03","Aberto","","","","","Fechado","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"04","Nome Arquivo:","","","mv_ch4","C",060,0,0,"G","naovazio","mv_par04","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"05","Qtd Descto  :","","","mv_ch5","C",002,0,0,"G","naovazio","mv_par05","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})

AjustaSx1(aRegs)   

Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("Geracao de Relatorio - Descontos Excessivos" ) ) 
AADD(aSays,OemToAnsi("Importante: Esta rotina só será gerada em Arquivo .XML" ) ) 

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
		Processa({|lEnd| fGerX__(),"Gerando Arquivo ... "})
Endif



Return Nil

Static Function fGerX__()
  
Local cQuery_ 	 := ""
Local cTurn__	 := ""
Local cDscT__	 := ""
Local cEscl__	 := ""
Local cCcc__	 := ""
Local cFunc__    := ""
Local nxn	     := 0
Private nQtd__	 := Val(mv_par05)
Private aDds__	 := {}
Private dDtaIni_ := AllTrim(DTOS(mv_par01))
Private dDtaFim_ := AllTrim(DTOS(mv_par02)) 

Private oExcel 	 := FWMSEXCEL():NEW()  

cPathArq := AllTrim(mv_par04)   

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cPathArq)

If At(".",Alltrim(cPathArq)) > 0 
	cPathArq := Substr(cPathArq,1,At(".",Alltrim(cPathArq))) + "XML"
Else
	cPathArq := AllTrim(cPathArq) + ".XML"
EndIF  

OEXCEL:ADDWORKSHEET	("RESULTADO - SINTETICO") 
OEXCEL:ADDTABLE 	("RESULTADO - SINTETICO", "RESULTADO")   
OEXCEL:ADDCOLUMN	("RESULTADO - SINTETICO", "RESULTADO",'FILIAL'		  	,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - SINTETICO", "RESULTADO",'MATRICULA'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - SINTETICO", "RESULTADO",'CPF'				,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - SINTETICO", "RESULTADO",'COD_FUNCAO'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - SINTETICO", "RESULTADO",'DESC_FUNCAO'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - SINTETICO", "RESULTADO",'COD_CC'			,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - SINTETICO", "RESULTADO",'DESC_CC'			,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - SINTETICO", "RESULTADO",'COD_TURNO'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - SINTETICO", "RESULTADO",'DESC_TURNO'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - SINTETICO", "RESULTADO",'ESCALA'			,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - SINTETICO", "RESULTADO",'NOME'			,1 ,1)  
OEXCEL:ADDCOLUMN	("RESULTADO - SINTETICO", "RESULTADO",'DATA ADMISSAO'	,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - SINTETICO", "RESULTADO",'QUANTIDADE'		,1 ,1) 


OEXCEL:ADDWORKSHEET	("RESULTADO - ANALITICO") 
OEXCEL:ADDTABLE 	("RESULTADO - ANALITICO", "RESULTADO")   
OEXCEL:ADDCOLUMN	("RESULTADO - ANALITICO", "RESULTADO",'FILIAL'		  	,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - ANALITICO", "RESULTADO",'MATRICULA'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - ANALITICO", "RESULTADO",'CPF'				,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - ANALITICO", "RESULTADO",'COD_FUNCAO'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - ANALITICO", "RESULTADO",'DESC_FUNCAO'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - ANALITICO", "RESULTADO",'COD_CC'			,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - ANALITICO", "RESULTADO",'DESC_CC'			,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - ANALITICO", "RESULTADO",'COD_TURNO'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - ANALITICO", "RESULTADO",'DESC_TURNO'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - ANALITICO", "RESULTADO",'ESCALA'			,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - ANALITICO", "RESULTADO",'NOME'			,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - ANALITICO", "RESULTADO",'DATA ADMISSAO'	,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - ANALITICO", "RESULTADO",'COD VERBA'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - ANALITICO", "RESULTADO",'DESC VERBA'		,1 ,1)
OEXCEL:ADDCOLUMN	("RESULTADO - ANALITICO", "RESULTADO",'QUANTIDADE'		,1 ,1) 

If mv_par03 == 1

	cQuery_ := "SELECT RA_FILIAL, RA_MAT, RA_CIC, RA_CODFUNC, RA_CC, RA_TNOTRAB, RA_NOME, RA_SALARIO, RA_ADMISSA, SUM(PB_HORAS) TOTHRS  FROM " + RETSQLNAME("SRA") + " SRA, " + RETSQLNAME("SPB") + " SPB, " + RETSQLNAME("SRV") + " SRV"  
	cQuery_ += " WHERE SPB.PB_FILIAL = SRA.RA_FILIAL "
	cQuery_ += " AND SPB.PB_MAT = SRA.RA_MAT "
	cQuery_ += " AND SPB.PB_PD = SRV.RV_COD "
	cQuery_ += " AND SRA.RA_DEMISSA = '' "
	cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') " 
	cQuery_ += " AND SPB.PB_DATA >= '" + dDtaIni_ + "' AND SPB.PB_DATA <= '" + dDtaFim_ + "' " 
	cQuery_ += " AND SRV.RV_TIPOCOD = '2' "
	cQuery_ += " AND SRA.D_E_L_E_T_ = ' ' "
	cQuery_ += " AND SPB.D_E_L_E_T_ = ' ' "
	cQuery_ += " AND SRV.D_E_L_E_T_ = ' ' "  
	cQuery_ += " GROUP BY RA_FILIAL, RA_MAT, RA_CIC, RA_CODFUNC, RA_CC, RA_TNOTRAB, RA_NOME, RA_SALARIO, RA_ADMISSA " 
	cQuery_ += " ORDER BY RA_FILIAL, RA_MAT "
	cQuery_ := CHANGEQUERY(cQuery_)                  
									
	If Select("ARQTRB") > 0
		dbSelectArea("ARQTRB")
		dbCloseArea()
	EndIf

	TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
																		
	DBSelectArea("ARQTRB") 
	dbGoTop()          
	While !ARQTRB->(EOF())
					
		cCcc__	 := ""
		cFunc__  := ""
		cTurn__  := ""
		cDscT__  := ""
		cEscl__  := ""
		
		cCcc__  := ARQTRB->RA_CC
		cFunc__ := ARQTRB->RA_CODFUNC
		cTurn__ := ARQTRB->RA_TNOTRAB
		cDscT__ := UPPER(AllTrim(GetAdvFVal( "SR6", "R6_DESC" , XFILIAL("SR6") + cTurn__ )))
		cEscl__ := getAdvFVal("SR6","R6_XESCVT",xFilial("SR6")+cTurn__,1,"1")        

		If cEscl__ == "3" //(7 x 1) De Segunda a Sabado
			cEscl__	:= "7x1"
		ElseIf cEscl__ == "2" //(6 x 2) De Segunda a Sabado
			cEscl__	:= "6x1"
		Else
			//De Segunda a Sexta Feira
			cEscl__	:= "5x2"		
		EndIf

		If ARQTRB->TOTHRS >= nQtd__

			aADd(aDds__,{ARQTRB->RA_FILIAL, ARQTRB->RA_MAT})

			oExcel:ADDROW		("RESULTADO - SINTETICO", "RESULTADO",{ARQTRB->RA_FILIAL,;
																ARQTRB->RA_MAT,;
																ARQTRB->RA_CIC,;
																cFunc__,; 
																POSICIONE("SRJ",1,XFILIAL("SRJ") + cFunc__,"RJ_DESC"),;
																cCcc__,;
																POSICIONE("CTT",1,XFILIAL("CTT") + cCcc__ ,"CTT_DESC01"),;
																cTurn__,;
																cDscT__,;
																cEscl__,;
																ARQTRB->RA_NOME,;
																StoD(ARQTRB->RA_ADMISSA),;
																ARQTRB->TOTHRS})

		EndIf	

	ARQTRB->(dbSkip())
	EndDo
			
	If Select("ARQTRB") >0
		dbSelectArea("ARQTRB")
		dbCloseArea()
	EndIf    

	If Len(aDds__) > 0 

		For nxn := 1 To Len(aDds__)
	
			cQuery_ := " "		
			cQuery_ := "SELECT *  FROM " + RETSQLNAME("SRA") + " SRA, " + RETSQLNAME("SPB") + " SPB, " + RETSQLNAME("SRV") + " SRV"  
			cQuery_ += " WHERE SPB.PB_FILIAL = SRA.RA_FILIAL "
			cQuery_ += " AND SPB.PB_MAT = SRA.RA_MAT "
			cQuery_ += " AND SPB.PB_PD = SRV.RV_COD "
			cQuery_ += " AND SRA.RA_DEMISSA = '' "
			cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') " 
			cQuery_ += " AND SRA.RA_FILIAL = '" + aDds__[nxn,1] + "' "
			cQuery_ += " AND SRA.RA_MAT = '" + aDds__[nxn,2] + "' "
			cQuery_ += " AND SPB.PB_DATA >= '" + dDtaIni_ + "' AND SPB.PB_DATA <= '" + dDtaFim_ + "' " 
			cQuery_ += " AND SRV.RV_TIPOCOD = '2' "
			cQuery_ += " AND SRA.D_E_L_E_T_ = ' ' "
			cQuery_ += " AND SPB.D_E_L_E_T_ = ' ' "
			cQuery_ += " AND SRV.D_E_L_E_T_ = ' ' "  
			cQuery_ += " ORDER BY SPB.PB_FILIAL, SPB.PB_MAT, SPB.PB_PD "
			cQuery_ := CHANGEQUERY(cQuery_)                  
											
			If Select("ARQTB") > 0
				dbSelectArea("ARQTB")
				dbCloseArea()
			EndIf

			TCQUERY cQuery_ NEW ALIAS "ARQTB" 
																				
			DBSelectArea("ARQTB") 
			dbGoTop()          
			While !ARQTB->(EOF())
							
				cCcc__	 := ""
				cFunc__  := ""
				cTurn__  := ""
				cDscT__  := ""
				cEscl__  := ""
				
				cCcc__  := ARQTB->RA_CC
				cFunc__ := ARQTB->RA_CODFUNC
				cTurn__ := ARQTB->RA_TNOTRAB
				cDscT__ := UPPER(AllTrim(GetAdvFVal( "SR6", "R6_DESC" , XFILIAL("SR6") + cTurn__ )))
				cEscl__ := getAdvFVal("SR6","R6_XESCVT",xFilial("SR6")+cTurn__,1,"1")        

				If cEscl__ == "3" //(7 x 1) De Segunda a Sabado
					cEscl__	:= "7x1"
				ElseIf cEscl__ == "2" //(6 x 2) De Segunda a Sabado
					cEscl__	:= "6x1"
				Else
					//De Segunda a Sexta Feira
					cEscl__	:= "5x2"		
				EndIf

				oExcel:ADDROW		("RESULTADO - ANALITICO", "RESULTADO",{ARQTB->RA_FILIAL,;
																	ARQTB->RA_MAT,;
																	ARQTB->RA_CIC,;
																	cFunc__,; 
																	POSICIONE("SRJ",1,XFILIAL("SRJ") + cFunc__,"RJ_DESC"),;
																	cCcc__,;
																	POSICIONE("CTT",1,XFILIAL("CTT") + cCcc__ ,"CTT_DESC01"),;
																	cTurn__,;
																	cDscT__,;
																	cEscl__,;
																	ARQTB->RA_NOME,;
																	StoD(ARQTB->RA_ADMISSA),;
																	ARQTB->PB_PD,;
																	ARQTB->RV_DESC,;
																	ARQTB->PB_HORAS})	

			ARQTB->(dbSkip())
			EndDo
	
			If Select("ARQTB") > 0
				dbSelectArea("ARQTB")
				dbCloseArea()
			EndIf

		Next
	EndIf
Else
	Alert("Aguardando validacao final para conclusao do desenvlvimento !")
	Return
EndIf

/*///////////////////////////////////*/
//   GRAVANDO AS INFORMACOES NO XML  //
/*///////////////////////////////////*/
Aviso("Concluido", "Arquivo Gerado no Diretorio " + MV_PAR04, {"OK"}) 
	
/*
CRIANDO E FECHANDO O ARQUIVO XML
*/                                              
oExcel:ACTIVATE()
oExcel:GETXMLFILE( cPathArq )


Static Function AjustaSx1(_aPerg)

Local _n,_aCampos,_nLimite,_x

DbSelectArea("SX1")
DbSetOrder(1)

_aCampos := DbStruct()
_nLimite := Iif(Len(_aPerg[1])<Len(_aCampos), Len(_aPerg[1]), Len(_aCampos))

FOR _n:=1 TO Len(_aPerg)

	IF !DbSeek(_aPerg[_n, 1] + _aPerg[_n, 2], .f.)
		RecLock("SX1", .T.)
			FOR _x:=1 TO _nLimite
				FieldPut(FieldPos(_aCampos[_x, 1]), _aPerg[_n, _x])
			NEXT
		MsUnlock()
	ENDIF  
	
NEXT

RETURN
