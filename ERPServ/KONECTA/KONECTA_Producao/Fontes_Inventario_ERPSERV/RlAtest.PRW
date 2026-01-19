#Include "rwmake.ch"
#Include "topconn.ch"

User Function RlAtest()

Local nOpca := 0
Local aRegs	:={},aSays := {},aButtons := {}
Local cCadastro := "Relatorio de Apoio - Atestados "
cPerg := SUBSTR("00UQHJKMY"+SPACE(10),1,10)
                    
//зддддддддддддддддддддддддддддд©
//Ё Criando os Parametros       |
//юддддддддддддддддддддддддддддды

aAdd(aRegs,{cPerg,"01","Filial      :","","","mv_ch1","C",002,0,0,"G","","mv_par01","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Data Inicial:","","","mv_ch2","D",008,0,0,"G","","mv_par02","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Data Final  :","","","mv_ch3","D",008,0,0,"G","","mv_par03","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
AjustaSx1(aRegs) 
Pergunte(cPerg,.F.)
                      
//зддддддддддддддддддддддддддддд©
//Ё Montando a tela do Programa |
//юддддддддддддддддддддддддддддды

AADD(aSays,OemToAnsi("Relatorio de Apoio - Atestados ") )   

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )   

//зддддддддддддддддддддддддддддд©
//Ё Chamando o Programa         |
//юддддддддддддддддддддддддддддды


IF nOpca == 1
		Processa({|lEnd| fGer___(),"Gerando Arquivo ... "})
Endif

Return( Nil )   

Static Function fGer___()

Private cFilx__	 := AllTrim(mv_par01)
Private cDem__D	 := DtoS(mv_par02)
Private cDem__A	 := DtoS(mv_par03)
Private cArq_	 := "C:\TEMP\ATESTADOS.XML" 
Private aEmp_	 := {}    
Private cEstCiv__	:= ""
Private cDsSrJ_		:= ""
Private cDsSr6_		:= ""
Private cDsCtt_		:= ""
Private cDDm 		:= ""	
Private nDiasxx_	:= 0 
Private nHrDixx		:= 0 

Private oExcel 	 := FWMSEXCEL():NEW()  

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cArq_)

OEXCEL:ADDWORKSHEET	("ATESTADOS") 
OEXCEL:ADDTABLE 	("ATESTADOS", "ATESTADOS")   
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'FILIAL'				,1 ,1)  
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'FILIAL+MATRICULA'	,1 ,1)  
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'MATRICULA'			,1 ,1) 
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'COD CC'		 		,1 ,1)    
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'DESC CC'		  		,1 ,1) 
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'NOME'		  		,1 ,1) 
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'CPF'					,1 ,1)
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'NASCIMENTO'  		,1 ,1) 
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'SEXO'				,1 ,1)
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'ESTADO CIVIL'		,1 ,1)
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'D EST CIVIL'			,1 ,1)
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'ADMISSAO'	  		,1 ,1) 
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'SITUACAO'	  		,1 ,1) 
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'COD FUNCAO'			,1 ,1)  
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'DESC FUNCAO'			,1 ,1) 
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'DATA INICIO'			,1 ,1)  
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'DATA FIM'			,1 ,1)
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'COD ABONO'			,1 ,1) 
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'DESC ABONO'			,1 ,1)
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'HORA INICIO'			,1 ,1) 
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'HORA FIM'			,1 ,1) 
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'QTDE HRS'			,1 ,1) 
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'QTDE DIA'			,1 ,1) 
OEXCEL:ADDCOLUMN	("ATESTADOS", "ATESTADOS",'TIPO'				,1 ,1) 



	*-------------------------------------*
	*    CARREGANDO TODOS FUNCIONARIOS    *  
	*-------------------------------------*		
	cQuery := ""
	cQuery := "	Select * FROM " + RetSqlName("SRA") + " SRA, " + RETSQLNAME("RF0") + " RF0 "
	cQuery += "	WHERE SRA.D_E_L_E_T_ <> '*' AND RF0.D_E_L_E_T_ <> '*'   "
	cQuery += "	AND SRA.RA_FILIAL = RF0.RF0_FILIAL "
	cQuery += "	AND SRA.RA_MAT = RF0.RF0_MAT "
	If !Empty(cFilx__)
		cQuery += " AND SRA.RA_FILIAL = '" + cFilx__ + "' " 
	EndIf
	cQuery += "AND ((RF0.RF0_DTPREI >= '" + cDem__D + "' AND RF0.RF0_DTPREF <= '" + cDem__A + "') "
	cQuery += "OR (RF0.RF0_DTPREF >= '" + cDem__D + "' AND RF0.RF0_DTPREF <= '" + cDem__A + "') "   
	cQuery += "OR (RF0.RF0_DTPREI <= '" + cDem__D + "' AND RF0.RF0_DTPREF >= '" + cDem__A + "')) "
	cQuery += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
	cQuery += " ORDER BY RA_FILIAL, RA_MAT "
	cQuery := CHANGEQUERY(cQuery) 
	           
	If Select("SRANEW") > 0
	   SRANew->(DbCloseArea())
	EndIF                    	
	   
	tcQuery cQuery New Alias "SRANEW"
	
	DbSelectArea("SRANEW")      
	While SRANew->(!Eof())
			
			lFez__   	:= .T.  
			cEstCiv__	:= ""
			cDsSrJ_		:= ""
			cDsSr6_		:= ""
			cDsCtt_		:= ""
			cDDm 		:= ""	
			nHrDixx		:= 0 
			nDiasxx_	:= 0 
			nDiasxx_	:= (DateDiffDay(StoD(SRANEW->RF0_DTPREI),StoD(SRANEW->RF0_DTPREF))) 

			//ACRESCENTANDO O DIA DE INICIO DE ATESTADO
			If nDiasxx_ > 0
				nDiasxx_ += 1
			else
				nHrDixx	:= SubHoras(SRANEW->RF0_HORFIM,SRANEW->RF0_HORINI)
				iF nHrDixx > 6 //ESTOU CONSIDERANDO QUE ABONOS MAIORES QUE 6 HORAS SERA DO DIA INTEIRO
					nHrDixx := 0 
					nDiasxx_:= 1
				EndIf
			EndIf

			cDsCtt_  := AllTrim(GetAdvFVal( "CTT", "CTT_DESC01" , SRANEW->RA_FILIAL + SRANEW->RA_CC,1 ))
			cDsSrJ_  := AllTrim(GetAdvFVal( "SRJ", "RJ_DESC" , Space(02) + SRANEW->RA_CODFUNC,1 ))	
			cDsSr6_  := AllTrim(GetAdvFVal( "SR6", "R6_DESC" , Space(02) + SRANEW->RA_TNOTRAB,1 ))
			
		
			If SRANEW->RA_ESTCIVI == "S"
				cEstCiv__:= "SOLTEIRO"
			ElseIf SRANEW->RA_ESTCIVI == "C"
				cEstCiv__:= "CASADO"
			ElseIf SRANEW->RA_ESTCIVI == "D"
				cEstCiv__:= "DIVORCIADO"				
			ElseIf SRANEW->RA_ESTCIVI == "M"
				cEstCiv__:= "UNIAO ESTAVEL"	
			ElseIf SRANEW->RA_ESTCIVI == "Q"
				cEstCiv__:= "DESQUITADO"	
			ElseIf SRANEW->RA_ESTCIVI == "V"
				cEstCiv__:= "VIUVO"
			EndIf


			oExcel:ADDROW		("ATESTADOS", "ATESTADOS",{SRANEW->RA_FILIAL,;
													 SRANEW->RA_FILIAL + SRANEW->RA_MAT,;
													 SRANEW->RA_MAT,;
													 SRANEW->RA_CC,;
													 cDsCtt_,;
													 SRANEW->RA_NOMECMP,;
													 SRANEW->RA_CIC,;   
													 StoD(SRANEW->RA_NASC),;
													 SRANEW->RA_SEXO,; 
													 SRANEW->RA_ESTCIVI,;
													 cEstCiv__,;
													 StoD(SRANEW->RA_ADMISSA),;
													 SRANEW->RA_SITFOLH,;
													 SRANEW->RA_CODFUNC,;
													 cDsSrJ_,;
													 StoD(SRANEW->RF0_DTPREI),;
													 StoD(SRANEW->RF0_DTPREF),;
													 SRANEW->RF0_CODABO,;
													 AllTrim(GetAdvFVal( "SP6", "P6_DESC" , Space(02) + SRANEW->RF0_CODABO,1 )),;
													 SRANEW->RF0_HORINI,;
													 SRANEW->RF0_HORFIM,;
													 nHrDixx,;
													 nDiasxx_,;
													 "RFB - PREABONO"})  
												    

	    SRANew->(DbSkip())
	EndDO  
   
	If Select("SRANEW") > 0
	   SRANew->(DbCloseArea())
	EndIF

    *-------------------------------------*
	*    CARREGANDO TODOS FUNCIONARIOS    *  
	*-------------------------------------*		
	cQuery := ""
	cQuery := "	Select * FROM " + RetSqlName("SRA") + " SRA, " + RETSQLNAME("SPK") + " SPK "
	cQuery += "	WHERE SRA.D_E_L_E_T_ <> '*' AND SPK.D_E_L_E_T_ <> '*'   "
	cQuery += "	AND SRA.RA_FILIAL = SPK.PK_FILIAL "
	cQuery += "	AND SRA.RA_MAT = SPK.PK_MAT "
	If !Empty(cFilx__)
		cQuery += " AND SPK.PK_FILIAL = '" + cFilx__ + "' " 
	EndIf
	cQuery += " AND SPK.PK_DATA >= '" + cDem__D + "' " 
	cQuery += " AND SPK.PK_DATA <= '" + cDem__A + "' " 
	cQuery += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
	cQuery += " ORDER BY RA_FILIAL, RA_MAT "
	cQuery := CHANGEQUERY(cQuery) 
	           
	If Select("SRANEW") > 0
	   SRANew->(DbCloseArea())
	EndIF                    	
	   
	tcQuery cQuery New Alias "SRANEW"
	
	DbSelectArea("SRANEW")      
	While SRANew->(!Eof())
			
			lFez__   	:= .T.  
			cEstCiv__	:= ""
			cDsSrJ_		:= ""
			cDsSr6_		:= ""
			cDsCtt_		:= ""
			cDDm 		:= ""	
			nDiasxx_	:= 0 
			nHrDixx		:= 0 

			iF SRANEW->PK_HRSABO >= 6 //ESTOU CONSIDERANDO QUE ABONOS MAIORES QUE 6 HORAS SERA DO DIA INTEIRO
				nDiasxx_:= 1
			EndIf

			cDsCtt_  := AllTrim(GetAdvFVal( "CTT", "CTT_DESC01" , SRANEW->RA_FILIAL + SRANEW->RA_CC,1 ))
			cDsSrJ_  := AllTrim(GetAdvFVal( "SRJ", "RJ_DESC" , Space(02) + SRANEW->RA_CODFUNC,1 ))	
			cDsSr6_  := AllTrim(GetAdvFVal( "SR6", "R6_DESC" , Space(02) + SRANEW->RA_TNOTRAB,1 ))
			
		
			If SRANEW->RA_ESTCIVI == "S"
				cEstCiv__:= "SOLTEIRO"
			ElseIf SRANEW->RA_ESTCIVI == "C"
				cEstCiv__:= "CASADO"
			ElseIf SRANEW->RA_ESTCIVI == "D"
				cEstCiv__:= "DIVORCIADO"				
			ElseIf SRANEW->RA_ESTCIVI == "M"
				cEstCiv__:= "UNIAO ESTAVEL"	
			ElseIf SRANEW->RA_ESTCIVI == "Q"
				cEstCiv__:= "DESQUITADO"	
			ElseIf SRANEW->RA_ESTCIVI == "V"
				cEstCiv__:= "VIUVO"
			EndIf


			oExcel:ADDROW		("ATESTADOS", "ATESTADOS",{SRANEW->RA_FILIAL,;
													 SRANEW->RA_FILIAL + SRANEW->RA_MAT,;
													 SRANEW->RA_MAT,;
													 SRANEW->RA_CC,;
													 cDsCtt_,;
													 SRANEW->RA_NOMECMP,;
													 SRANEW->RA_CIC,;   
													 StoD(SRANEW->RA_NASC),;
													 SRANEW->RA_SEXO,; 
													 SRANEW->RA_ESTCIVI,;
													 cEstCiv__,;
													 StoD(SRANEW->RA_ADMISSA),;
													 SRANEW->RA_SITFOLH,;
													 SRANEW->RA_CODFUNC,;
													 cDsSrJ_,;
													 StoD(SRANEW->PK_DATA),;
													 Stod(SRANEW->PK_DATA),;
													 SRANEW->PK_CODABO,;
													 AllTrim(GetAdvFVal( "SP6", "P6_DESC" , Space(02) + SRANEW->PK_CODABO,1 )),;
													 SRANEW->PK_HORINI,;
													 SRANEW->PK_HORFIM,;
													 SRANEW->PK_HRSABO,;
													 nDiasxx_,;
													 "SPK - ABONO"})  
												    

	    SRANew->(DbSkip())
	EndDO  
   
	If Select("SRANEW") > 0
	   SRANew->(DbCloseArea())
	EndIF

If lFez__	

	Aviso("Relatorio", "Arquivo Gerado no Diretorio: C:\TEMP\ATESTADOS.XML ",{"OK"}) 

	/*
	CRIANDO E FECHANDO O ARQUIVO XML
	*/                                              
	oExcel:ACTIVATE()
	oExcel:GETXMLFILE( cArq_ )		

Else

	Alert("Nao existe informacao !")
	
EndIf

	
oExcel := FreeObj(oExcel)

Return     

Static FUNCTION AjustaSx1(_aPerg)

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
