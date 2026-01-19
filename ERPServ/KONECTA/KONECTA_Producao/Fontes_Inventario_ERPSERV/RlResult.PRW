#include "rwmake.ch"     
#include "topconn.ch"

User Function RlResult()

Local nOpca 	:= 0
Local aRegs		:={}
Local cPerg 	:= Substr("2RRUI8on"+Space(10),1,10)
Local aSays		:={ }
Local aButtons	:= { }

Private lAbortPrint := .F.
Private cFilSRA   := ""
Private aDTb_	  := {}

cCadastro := OemToAnsi("Geracao de Arquivo - Relatorio Resultados") 

aAdd(aRegs,{cPerg,"01","Filial      :","","","mv_ch1","C",002,0,0,"G","","mv_par01","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Data Inicial:","","","mv_ch2","D",008,0,0,"G","","mv_par02","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Data Final  :","","","mv_ch3","D",008,0,0,"G","","mv_par03","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"04","Periodo     :","","","mv_ch4","N",001,0,0,"C","","mv_par04","Aberto"   ,"","","","","Fechado"    ,"","","","","","","","","","","","","","","","","","","",""})
AjustaSx1(aRegs) 
Pergunte(cPerg,.F.)
   
AADD(aSays,OemToAnsi("Geracao de Relatório - Relatorio Resultados" ) ) 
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

Private cQuery_ 
Private cPathArq := "C:\TEMP\PON_RESULTADOS.XML"
Private cFilxx	 := AllTrim(mv_par01)
Private dDtaIni_ := AllTrim(DTOS(mv_par02))
Private dDtaFim_ := AllTrim(DTOS(mv_par03)) 

Private oExcel 	 := FWMSEXCEL():NEW()  

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cPathArq)

If At(".",Alltrim(cPathArq)) > 0 
	cPathArq := Substr(cPathArq,1,At(".",Alltrim(cPathArq))) + "XML"
Else
	cPathArq := AllTrim(cPathArq) + ".XML"
EndIF  

OEXCEL:ADDWORKSHEET	("RESULTADO - PONTO") 
OEXCEL:ADDTABLE 	("RESULTADO - PONTO", "RESULTADO")   
OEXCEL:ADDCOLUMN	("RESULTADO - PONTO", "RESULTADO",'FILIAL'		  	,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - PONTO", "RESULTADO",'MATRICULA'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - PONTO", "RESULTADO",'CPF'				,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - PONTO", "RESULTADO",'COD_FUNCAO'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - PONTO", "RESULTADO",'DESC_FUNCAO'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - PONTO", "RESULTADO",'COD_CC'			,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - PONTO", "RESULTADO",'DESC_CC'			,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - PONTO", "RESULTADO",'NOME'			,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - PONTO", "RESULTADO",'DATA ADMISSAO'	,1 ,1)
OEXCEL:ADDCOLUMN	("RESULTADO - PONTO", "RESULTADO",'DATA PGTO'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - PONTO", "RESULTADO",'COD VERBA'		,1 ,1) 
OEXCEL:ADDCOLUMN	("RESULTADO - PONTO", "RESULTADO",'DESC VERBA'		,1 ,1)
OEXCEL:ADDCOLUMN	("RESULTADO - PONTO", "RESULTADO",'QUANTIDADE'		,1 ,1) 

//Periodo Aberto
If mv_par04 == 1

	cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPB")+" SPB, "+RETSQLNAME("SRV") + " SRV"  
	cQuery_ += " WHERE SPB.PB_FILIAL = SRA.RA_FILIAL "
	cQuery_ += " AND SPB.PB_MAT = SRA.RA_MAT "
	cQuery_ += " AND SPB.PB_PD = SRV.RV_COD "
	cQuery_ += " AND SRA.RA_DEMISSA = '' "
	cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') " 
	cQuery_ += " AND SPB.PB_DATA >= '" + dDtaIni_ + "' AND SPB.PB_DATA <= '" + dDtaFim_ + "' " 

	If !Empty(cFilxx)
		cQuery_ += " AND SRA.RA_FILIAL = '" + cFilxx + "' "
	EndIf

	cQuery_ += " AND SRA.D_E_L_E_T_ <> '*' "
	cQuery_ += " AND SPB.D_E_L_E_T_ <> '*' "
	cQuery_ += " AND SRV.D_E_L_E_T_ <> '*' "   
	cQuery_ += " ORDER BY SPB.PB_FILIAL, SPB.PB_MAT, SPB.PB_PD "
	cQuery_ := CHANGEQUERY(cQuery_)                  
									
	If Select("ARQTRB") > 0
		dbSelectArea("ARQTRB")
		dbCloseArea()
	EndIf

	TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
																		
	DBSelectArea("ARQTRB") 
	dbGoTop()          
	While !ARQTRB->(EOF())
					

		oExcel:ADDROW		("RESULTADO - PONTO", "RESULTADO",{ARQTRB->RA_FILIAL,;
															ARQTRB->RA_MAT,;
															ARQTRB->RA_CIC,;
															ARQTRB->RA_CODFUNC,; 
															AllTrim(GetAdvFVal( "SRJ", "RJ_DESC" , Space(02) + ARQTRB->RA_CODFUNC,1 ))	,;
															ARQTRB->RA_CC,;
															AllTrim(GetAdvFVal( "CTT", "CTT_DESC01" , ARQTRB->RA_FILIAL + ARQTRB->RA_CC,1 )),;
															ARQTRB->RA_NOME,;
															StoD(ARQTRB->RA_ADMISSA),;
															StoD(ARQTRB->PB_DATA),;
															ARQTRB->RV_COD,;
															ARQTRB->RV_DESC,;
															ARQTRB->PB_HORAS})	
	ARQTRB->(dbSkip())
	EndDo
			
	If Select("ARQTRB") >0
		dbSelectArea("ARQTRB")
		dbCloseArea()
	EndIf    

else
	
	cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPL")+" SPL, "+RETSQLNAME("SRV") + " SRV"  
	cQuery_ += " WHERE SPL.PL_FILIAL = SRA.RA_FILIAL "
	cQuery_ += " AND SPL.PL_MAT = SRA.RA_MAT "
	cQuery_ += " AND SPL.PL_PD = SRV.RV_COD "
	cQuery_ += " AND SRA.RA_DEMISSA = '' "
	cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') " 
	cQuery_ += " AND SPL.PL_DATA >= '" + dDtaIni_ + "' AND SPL.PL_DATA <= '" + dDtaFim_ + "' " 

	If !Empty(cFilxx)
		cQuery_ += " AND SRA.RA_FILIAL = '" + cFilxx + "' "
	EndIf

	cQuery_ += " AND SRA.D_E_L_E_T_ <> '*' "
	cQuery_ += " AND SPL.D_E_L_E_T_ <> '*' "
	cQuery_ += " AND SRV.D_E_L_E_T_ <> '*' "   
	cQuery_ += " ORDER BY SPL.PL_FILIAL, SPL.PL_MAT, SPL.PL_PD "
	cQuery_ := CHANGEQUERY(cQuery_)                  
									
	If Select("ARQTRB") > 0
		dbSelectArea("ARQTRB")
		dbCloseArea()
	EndIf

	TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
																		
	DBSelectArea("ARQTRB") 
	dbGoTop()          
	While !ARQTRB->(EOF())
					

		oExcel:ADDROW		("RESULTADO - PONTO", "RESULTADO",{ARQTRB->RA_FILIAL,;
															ARQTRB->RA_MAT,;
															ARQTRB->RA_CIC,;
															ARQTRB->RA_CODFUNC,; 
															AllTrim(GetAdvFVal( "SRJ", "RJ_DESC" , Space(02) + ARQTRB->RA_CODFUNC,1 ))	,;
															ARQTRB->RA_CC,;
															AllTrim(GetAdvFVal( "CTT", "CTT_DESC01" , ARQTRB->RA_FILIAL + ARQTRB->RA_CC,1 )),;
															ARQTRB->RA_NOME,;
															StoD(ARQTRB->RA_ADMISSA),;
															StoD(ARQTRB->PL_DATA),;
															ARQTRB->RV_COD,;
															ARQTRB->RV_DESC,;
															ARQTRB->PL_HORAS})	
	ARQTRB->(dbSkip())
	EndDo
			
	If Select("ARQTRB") >0
		dbSelectArea("ARQTRB")
		dbCloseArea()
	EndIf    

EndIf

/*///////////////////////////////////*/
//   GRAVANDO AS INFORMACOES NO XML  //
/*///////////////////////////////////*/
Aviso("Gerado","Arquivo Gerado no Diretorio C:\TEMP\",{"Ok"}) 
	
/*
CRIANDO E FECHANDO O ARQUIVO XML
*/                                              
oExcel:ACTIVATE()
oExcel:GETXMLFILE( cPathArq )

Return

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
