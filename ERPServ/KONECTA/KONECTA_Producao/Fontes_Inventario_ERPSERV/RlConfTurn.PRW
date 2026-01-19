#include "rwmake.ch"     
#include "topconn.ch"

User Function RlConfTurn()

Local nOpca 	:= 0
Local aRegs		:={}
Local cPerg 	:= Substr("01CONFTURN"+Space(10),1,10)
Local aSays		:={ }
Local aButtons	:= { }

Private lAbortPrint := .F.
Private cFilSRA   := ""

cCadastro := OemToAnsi("Geracao de Arquivo - CONF TURNO") 

Aadd(aRegs,{cPerg,"01","Filial      :  ","","","mv_cha","C",002,0,0,"G","","mv_par01","      ","","","","","       ","","","","","","","","","","","","","","","","","","","SM0",""})
aAdd(aRegs,{cPerg,"02","Data Inicial:  ","","","mv_chb","D",008,0,0,"G","","mv_par02","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Data Final  :  ","","","mv_chc","D",008,0,0,"G","","mv_par03","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"04","Tolerancia  : " ,"","","mv_chd","C",005,0,0,"G","","mv_par04","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"05","Periodo     :","","","mv_chd","N",001,0,0,"C","","mv_par05","Aberto","","","","","Fechado","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"06","Nome Arquivo:  ","","","mv_chk","C",060,0,0,"G","naovazio","mv_par06","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
AjustaSx1(aRegs)   
Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("Geracao de Relatório - CONF TURNO ") ) 
AADD(aSays,OemToAnsi("Importante: " ) ) 
AADD(aSays,OemToAnsi(" " ) ) 
AADD(aSays,OemToAnsi("- Esta rotina só será gerada em Arquivo .XML" ) ) 
AADD(aSays,OemToAnsi("- Esta rotina só gera informacoes do periodo ABERTO" ) ) 

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa({|lEnd| fGerH__(),"Gerando Arquivo ... "})
EndIF

Return Nil

Static Function fGerH__()


Private cChv		:= ""
Private cTm1 		:= ""
Private cTm2 		:= ""
Private cTm3 		:= ""
Private cTm4 		:= ""
Private cTm5 		:= ""
Private cTurn__		:= ""
Private cDscT__		:= ""
Private dDta__		:= CTOD("//")
Private nHrS		:= 0 
Private nHrsT		:= 0 
Private nPos		:= 0
Private cTpDia_		:= 0
Private nEnt_		:= 0 
Private nSaid_		:= 0 
Private nIntPdr_	:= 0
Private nTol__		:= 0
Private nJorn_  	:= 0 
Private lGer__		:= .F.
Private lBh__		:= .F.
Private cFil_x	 	:= AllTrim(MV_PAR01)
Private dDtaIni_ 	:= AllTrim(DTOS(mv_par02))
Private dDtaFim_ 	:= AllTrim(DTOS(mv_par03)) 
Private aTurn__		:= {}
Private aSpj__		:= {}
Private oExcel 	 	:= FWMSEXCEL():NEW()  

If !Empty(AllTrim(MV_PAR04)) 
	If Len(AllTrim(MV_PAR04)) == 5
		nTol__ := Val(AllTrim(MV_PAR04))
	Else
		Alert("Tolerancia incorreta !")
		Return
	EndIf
ElseIf Empty(AllTrim(MV_PAR04))
	nTol__ := 0
EndIf

MsAguarde({|lEnd| fCrgTurn(@lEnd)},"Filtrando...","Carregando Turnos...",.T.)

If Len(aTurn__) > 0 	
	MsAguarde({|lEnd| fCrgSPJ(@lEnd)},"Filtrando...","Carregando Tabelas...",.T.)
EndIf

If Len(aSpj__) > 0 	
	MsAguarde({|lEnd| fGrvRl_(@lEnd)},"Executando...","Gerando o relatorio...",.T.)
EndIf

Return

Static Function fGrvRl_(lEnd)

Local cQuery_ 		:= ""

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
cPathArq := AllTrim(mv_par06)   
fErase(cPathArq)

If At(".",Alltrim(cPathArq)) > 0 
	cPathArq := Substr(cPathArq,1,At(".",Alltrim(cPathArq))) + "XML"
Else
	cPathArq := AllTrim(cPathArq) + ".XML"
EndIF  

OEXCEL:ADDWORKSHEET	("FUNCIONARIOS") 
OEXCEL:ADDTABLE 	("FUNCIONARIOS", "CONFERENCIA")   
OEXCEL:ADDCOLUMN	("FUNCIONARIOS", "CONFERENCIA",'FILIAL'		  			 			,1 ,1) 
OEXCEL:ADDCOLUMN	("FUNCIONARIOS", "CONFERENCIA",'MATRICULA'		  					,1 ,1) 
OEXCEL:ADDCOLUMN	("FUNCIONARIOS", "CONFERENCIA",'CPF'			 					,1 ,1) 
OEXCEL:ADDCOLUMN	("FUNCIONARIOS", "CONFERENCIA",'COD_FUNCAO'					 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FUNCIONARIOS", "CONFERENCIA",'DESC_FUNCAO'	 			 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FUNCIONARIOS", "CONFERENCIA",'COD_CC'						 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FUNCIONARIOS", "CONFERENCIA",'DESC_CC'		 			 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FUNCIONARIOS", "CONFERENCIA",'NOME'			 					,1 ,1) 
OEXCEL:ADDCOLUMN	("FUNCIONARIOS", "CONFERENCIA",'DATA ADMISSAO'	   					,1 ,1)
OEXCEL:ADDCOLUMN	("FUNCIONARIOS", "CONFERENCIA",'CODIGO TURNO'		   				,1 ,1)
OEXCEL:ADDCOLUMN	("FUNCIONARIOS", "CONFERENCIA",'DESCRICAO TURNO'	   				,1 ,1)
OEXCEL:ADDCOLUMN	("FUNCIONARIOS", "CONFERENCIA",'CARGA HORARIA'	   					,1 ,1)
OEXCEL:ADDCOLUMN	("FUNCIONARIOS", "CONFERENCIA",'DATA MARCACAO'	   					,1 ,1)
OEXCEL:ADDCOLUMN	("FUNCIONARIOS", "CONFERENCIA",'HORARIO ENTRADA'   					,1 ,1)   
OEXCEL:ADDCOLUMN	("FUNCIONARIOS", "CONFERENCIA",'TABELA HR ENTRADA'	   				,1 ,1)   


If mv_par05 == 1 //PERIODO ABERTO

cQuery_ := ""
cQuery_ := "SELECT * FROM "+ RETSQLNAME("SRA") + " SRA, " + RETSQLNAME("SP8") + " SP8 "
cQuery_ += " WHERE SP8.P8_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SP8.P8_MAT = SRA.RA_MAT "
cQuery_ += " AND SRA.RA_DEMISSA = '' "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') " 
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
cQuery_ += " AND SP8.P8_DATA >= '" + dDtaIni_ + "' " 
cQuery_ += " AND SP8.P8_DATA <= '" + dDtaFim_ + "' " 
If !Empty(cFil_x)
	cQuery_ += " AND SP8.P8_FILIAL = '" + cFil_x + "' "
EndIf
cQuery_ += " AND SP8.P8_TPMARCA IN ('1E') "
cQuery_ += " AND SRA.D_E_L_E_T_ <> '*' "
cQuery_ += " AND SP8.D_E_L_E_T_ <> '*' "
cQuery_ += " ORDER BY SP8.P8_FILIAL, SP8.P8_MAT, SP8.P8_DATA, SP8.P8_TPMARCA "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF()) 

	nHr2	:= 0
	nHr3    := 0 
	cTpDia_	:= 0
	nPos	:= 0
	nEnt_	:= 0 
	nHrsT	:= ""
	cTm1 	:= ""
	cTm2 	:= ""
	cTurn__	:= ARQTRB->P8_TURNO
	cDscT__	:= UPPER(AllTrim(GetAdvFVal( "SR6", "R6_DESC" , XFILIAL("SR6")+cTurn__)))
	lGer__	:= .F.
	dDta__	:= CTOD("//")
	dDta__	:= STOD(ARQTRB->P8_DATA)
	cTpDia_	:= AllTrim(Str(Dow(dDta__)))

	If ARQTRB->P8_TPMARCA == "1E"
		nHrS := ARQTRB->P8_HORA
	Else
		nHrS := 0 
	EndIf

	If nHrS > 0 
			
		If Len(AllTrim(Transform(nHrS,"@R 99.99"))) > 4
			cTm1	:= AllTrim(StrTran(Transform(nHrS,"@R 99.99"),".",":")) + ":00"
		Else
			cTm1	:= "0" + AllTrim(StrTran(Transform(nHrS,"@R 99.99"),".",":")) + ":00"
		EndIf

		nPos := 0
		cTm2 := "00:00:00"
		If ( nPos := Ascan(aSpj__,{ |x| x[1] + x[2] == ARQTRB->P8_TURNO + cTpDia_ } ) ) > 0
			nEnt_	 := aSpj__[nPos,3]
			nJorn_	 := aSpj__[nPos,4]	

			If Len(AllTrim(Transform(nEnt_,"@R 99.99"))) > 4
				cTm2	:= AllTrim(StrTran(Transform(nEnt_,"@R 99.99"),".",":")) + ":00"
			Else
				cTm2	:= "0" + AllTrim(StrTran(Transform(nEnt_,"@R 99.99"),".",":")) + ":00"
			EndIf	
		EndIf

		If nEnt_ > 0 

			nHr2 := SomaHoras(nEnt_,nTol__)
			nHr3 := SubHoras(nEnt_,nTol__)

			If (nHrS < nHr3) .or. (nHrS > nHr2) 
				lGer__	:= .T.
			EndIf

		Else
			lGer__ := .T.
		EndIf

	EndIf

	If lGer__

			oExcel:ADDROW		("FUNCIONARIOS", "CONFERENCIA",	{ARQTRB->RA_FILIAL,;
																ARQTRB->RA_MAT,; 
																ARQTRB->RA_CIC,;																
																ARQTRB->RA_CODFUNC,;
																AllTrim(POSICIONE("SRJ",1,XFILIAL("SRJ") + AllTrim(ARQTRB->RA_CODFUNC),"RJ_DESC")),;
																ARQTRB->RA_CC,;  
																POSICIONE("CTT",1,XFILIAL("CTT") + AllTrim(ARQTRB->RA_CC),"CTT_DESC01"),;
																ARQTRB->RA_NOME,;
																StoD(ARQTRB->RA_ADMISSA),;
																cTurn__,;
																cDscT__,;
																nJorn_,;
																StoD(ARQTRB->P8_DATA),;
																cTm1,;
																cTm2})														
		EndIf
															 		
ARQTRB->(dbSkip())
EndDo

If Select("ARQTRB") > 0 
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 	

ElseIf mv_par05 == 2 

	Aviso("Aviso","Rotina Não Disponivel !",{"OK"}) 
	Return

EndIf

/*///////////////////////////////////*/
//   GRAVANDO AS INFORMACOES NO XML  //
/*///////////////////////////////////*/

Aviso("Concluido!","Processamento Concluido !",{"OK"}) 

/*
CRIANDO E FECHANDO O ARQUIVO XML
*/                                              
oExcel:ACTIVATE()
oExcel:GETXMLFILE( cPathArq )

Aviso("Caminho","Arquivo Gerado no Diretorio " + MV_PAR06, {"OK"}) 
Return()                             

Static Function fCrgTurn(lEnd)

Local cQuery_ := ""

cQuery_ += " SELECT DISTINCT(P8_TURNO) TURNO FROM " + RETSQLNAME("SP8")
cQuery_ += " WHERE D_E_L_E_T_ <> '*' "
cQuery_ += " AND P8_TPMARCA IN ('1E') "
cQuery_ += " ORDER BY P8_TURNO "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF()) 
	aADd(aTurn__,{ARQTRB->TURNO})
ARQTRB->(dbSkip())
EndDo

If Select("ARQTRB") > 0 
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 

Return

Static Function fCrgSPJ(lEnd)

Local cQuery_ 	:= ""
Local nxn		:= 0 

For nxn := 1 To Len(aTurn__)

	cQuery_ := ""
	cQuery_ += " SELECT PJ_TURNO, PJ_DIA, PJ_ENTRA1, PJ_HRTOTAL, PJ_HRSINT1 FROM " + RETSQLNAME("SPJ")
	cQuery_ += " WHERE D_E_L_E_T_ <> '*' "
	cQuery_ += " AND PJ_TURNO = '" + AllTrim(aTurn__[nxn,1]) + "' "
	cQuery_ += " AND PJ_HRSINT1 > 0 "
	cQuery_ += " AND PJ_SEMANA = '01' "
	cQuery_ += " ORDER BY PJ_TURNO, PJ_DIA "
	cQuery_ := CHANGEQUERY(cQuery_)                  
									
	If Select("ARTRB") > 0
		dbSelectArea("ARTRB")
		dbCloseArea()
	EndIf

	TCQUERY cQuery_ NEW ALIAS "ARTRB" 
																		
	DBSelectArea("ARTRB") 
	dbGoTop()          
	While !ARTRB->(EOF()) 
		aADd(aSpj__,{ARTRB->PJ_TURNO,ARTRB->PJ_DIA,ARTRB->PJ_ENTRA1, (ARTRB->PJ_HRTOTAL - ARTRB->PJ_HRSINT1)  })
	ARTRB->(dbSkip())
	EndDo

	If Select("ARTRB") > 0 
		dbSelectArea("ARTRB")
		dbCloseArea()
	EndIf 

Next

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
