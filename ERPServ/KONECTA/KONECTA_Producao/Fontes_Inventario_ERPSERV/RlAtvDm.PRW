#Include "rwmake.ch"
#Include "topconn.ch"

User Function RlAtvDm() 

Local nOpca := 0
Local aRegs	:={},aSays := {},aButtons := {}
Local cCadastro := "Relatorio de Apoio - Ativos/Demitidos "
cPerg := SUBSTR("00SQWE89FULL"+SPACE(10),1,10)
                    
//зддддддддддддддддддддддддддддд©
//Ё Criando os Parametros       |
//юддддддддддддддддддддддддддддды

aAdd(aRegs,{cPerg,'01','Compet (MM/AAAA) ','','','mv_cha','C',006,0,0,'C','','mv_par01','' ,'','','','','',"","","","","","","","",""})
//aAdd(aRegs,{cPerg,'02','Compet ATE (MM/AAAA)','','','mv_chb','C',006,0,0,'C','','mv_par02','' ,'','','','','',"","","","","","","","",""})

AjustaSx1(aRegs) 
Pergunte(cPerg,.F.)
                      
//зддддддддддддддддддддддддддддд©
//Ё Montando a tela do Programa |
//юддддддддддддддддддддддддддддды

AADD(aSays,OemToAnsi("Relatorio de Apoio - Ativos/Demitidos ") )   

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

Private cComp__	 := Substr(AllTrim(mv_par01),3,4) + Substr(AllTrim(mv_par01),1,2)
Private cDem__D	 := (cComp__ + "01")
Private cDem__A	 := DtoS(LastDate(StoD((cComp__ + "01"))))
Private cArq_	 := "C:\TEMP\ADMISSAO_DEMISSAO.XML" 
Private aEmp_	 := {}    
Private cEstCiv__	:= ""
Private cDsSrJ_		:= ""
Private cDsSr6_		:= ""
Private cDsCtt_		:= ""
Private cSit__		:= ""
Private cClss_		:= ""
Private cDDm 		:= ""	
Private cArea_		:= ""
Private cLocal_		:= ""
Private cFilx		:= ""
Private cMatx		:= ""

Private oExcel 	 := FWMSEXCEL():NEW()  

If Empty(cComp__) 
	Alert("Parametros invalidos !")
	RETURN
EndIf

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cArq_)

OEXCEL:ADDWORKSHEET	("ADMISSAO/DEMISSAO") 
OEXCEL:ADDTABLE 	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO")   
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'FILIAL'			,1 ,1)  
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'FILIAL+MATRICULA'	,1 ,1)  
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'MATRICULA'			,1 ,1) 
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'COD CC'		 	,1 ,1)    
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'DESC CC'		  	,1 ,1) 
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'NOME'		  		,1 ,1) 
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'CPF'				,1 ,1)
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'NASCIMENTO'  		,1 ,1) 
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'SEXO'				,1 ,1)
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'ESTADO CIVIL'		,1 ,1)
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'D EST CIVIL'		,1 ,1)
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'ADMISSAO'	  		,1 ,1) 
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'DEMISSAO'	  		,1 ,1)
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'TIPO DEMISSAO'	  	,1 ,1)
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'CLASSIFICACAO'		,1 ,1)
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'VCTO EXP 1'  		,1 ,1) 
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'VCTO EXP 2'  		,1 ,1)
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'SITUACAO'	  		,1 ,1) 
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'DESC SIT'	  		,1 ,1) 
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'COD FUNCAO'		,1 ,1)  
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'DESC FUNCAO'		,1 ,1) 
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'COD GRAU INSTRUCAO'	,1 ,1) 
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'GRAU INSTRUCAO'	,1 ,1) 
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'AREA'			,1 ,1)
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'LOCAL TRABALHO'	,1 ,1)
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'DIRETORIA'	,1 ,1)
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'COD TURNO' 		,1 ,1)  
OEXCEL:ADDCOLUMN	("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",'DESC TURNO'		,1 ,1) 



	*-------------------------------------*
	*    CARREGANDO TODOS FUNCIONARIOS    *  
	*-------------------------------------*		
	cQuery := ""
	cQuery := "	Select * FROM " + RetSqlName("SRA") + " SRA "
	cQuery += "	WHERE SRA.D_E_L_E_T_ <> '*'  "
	//cQuery += "	AND SRA.RA_ADMISSA <= '" + cDem__A + "' "
	//cQuery += "	AND SRA.RA_ADMISSA >= '" + cDem__D + "' "
	cQuery += "	AND (SRA.RA_DEMISSA = '' "
	cQuery += "	OR (SRA.RA_DEMISSA >= '" + cDem__D + "'  AND SRA.RA_DEMISSA <= '" + cDem__A + "') OR SRA.RA_DEMISSA > '"  + cDem__A + "' ) " 	       
	cQuery += "	AND SRA.RA_CATFUNC <> 'A' "  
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
			cClss_		:= ""
			cArea_		:= ""
			cLocal_		:= ""
			cSit__		:= ""

			cFilx		:= SRANEW->RA_FILIAL
			cMatx		:= SRANEW->RA_MAT
			cDDm 		:= ""	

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

			If Empty(SRANEW->RA_SITFOLH)
				cSit__	:= "ATIVO"
			ElseIf SRANEW->RA_SITFOLH == "D"
				cSit__	:= "DEMITIDO"
			ElseIf SRANEW->RA_SITFOLH == "A"
				cSit__	:= "AFASTADO"
			ElseIf SRANEW->RA_SITFOLH == "F"
				cSit__	:= "FERIAS"
			EndIf

			If SRANEW->RA_SITFOLH == "D"
				cDDm := ""
				fbscSRG()
			EndIf


			If SRANEW->RA_RESCRAI == "20"
				cClss_:= "VOLUNTARIO"
			ElseIf SRANEW->RA_RESCRAI == "21"
				cClss_:= "VOLUNTARIO"
			ElseIf Empty(AllTrim(SRANEW->RA_RESCRAI))
				cClss_:= ""
			Else
				cClss_:= "INVOLUNTARIO"
			EndIf

			//AREA 	- 1=RH;2=OPE;3=PLAN;4=TEC;5=DIR;6=QUALI;7=TREINA;8=APREN;9=FIN;10=CAC;11=MASSO;12=DESENV;13=COMERC;14=ESTAG;15=COMPR;16=JUR;17=ACE

			If AllTrim(SRANEW->RA_XAREA) == "1"
				cArea_	:= "RH"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "2"
				cArea_	:= "OPE"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "3"
				cArea_	:= "PLAN"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "4"
				cArea_	:= "TEC"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "5"
				cArea_	:= "DIR"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "6"
				cArea_	:= "QUALI"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "7"
				cArea_	:= "TREINA"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "8"
				cArea_	:= "APREN"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "9"
				cArea_	:= "FIN"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "10"
				cArea_	:= "CAC"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "11"
				cArea_	:= "MASSO"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "12"
				cArea_	:= "DESENV"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "13"
				cArea_	:= "COMERC"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "14"
				cArea_	:= "ESTAG"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "15"
				cArea_	:= "COMPR"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "16"
				cArea_	:= "JUR"
			ElseIf AllTrim(SRANEW->RA_XAREA) == "17"
				cArea_	:= "ACE"
			Endif

			//LOCAL - 1=7 de Abril;2=Bom Retiro;3=Home;4=Ipanema;5=Libero                                                                             
			If AllTrim(SRANEW->RA_XLOCAL) == "1"
				cLocal_ := "7 DE ABRIL"
			ElseIf AllTrim(SRANEW->RA_XLOCAL) == "2"
				cLocal_ := "BOM RETIRO"
			ElseIf AllTrim(SRANEW->RA_XLOCAL) == "3"
				cLocal_ := "HOME"
			ElseIf AllTrim(SRANEW->RA_XLOCAL) == "4"
				cLocal_ := "IPANEMA"
			ElseIf Alltrim(SRANEW->RA_XLOCAL) == "5"
				cLocal_ := "LIBERO"
			ElseIf Alltrim(SRANEW->RA_XLOCAL) == "6"
				cLocal_ := "OSASCO"
			ElseIf Alltrim(SRANEW->RA_XLOCAL) == "7"
				cLocal_ := "RIO"
			ElseIf Alltrim(SRANEW->RA_XLOCAL) == "8"
				cLocal_ := "EMBU"
			ElseIf Alltrim(SRANEW->RA_XLOCAL) == "9"
				cLocal_ := "LIMEIRA"
			EndIf

			oExcel:ADDROW		("ADMISSAO/DEMISSAO", "ADMISSAO/DEMISSAO",{SRANEW->RA_FILIAL,;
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
													 If (empty(SRANEW->RA_DEMISSA),"//",StoD(SRANEW->RA_DEMISSA)),;
													 cDDm,;
													 cClss_,;
													 If (empty(SRANEW->RA_VCTOEXP),"//",StoD(SRANEW->RA_VCTOEXP)),;
 													 If (empty(SRANEW->RA_VCTEXP2),"//",StoD(SRANEW->RA_VCTEXP2)),; 
													 SRANEW->RA_SITFOLH,;
													 cSit__,;
													 SRANEW->RA_CODFUNC,;
													 cDsSrJ_,;
													 SRANEW->RA_GRINRAI,;
													 fDesc("SX5","26"+SRANEW->RA_GRINRAI,"X5_DESCRI"),;
													 cArea_,;
													 cLocal_,;
													 SRANEW->RA_XDIRETO,;
													 SRANEW->RA_TNOTRAB,;
													 cDsSr6_})  
												    

	    SRANew->(DbSkip())
	EndDO  
   
	If Select("SRANEW") > 0
	   SRANew->(DbCloseArea())
	EndIF

If lFez__	

	/*
	CRIANDO E FECHANDO O ARQUIVO XML
	*/                                              
	oExcel:ACTIVATE()
	oExcel:GETXMLFILE( cArq_ )		
	Aviso("Relatorio", "Arquivo Gerado no Diretorio: C:\TEMP\GESTAO_RH.XML ",{"OK"}) 

Else
	Alert("Nao existe informacao !")
EndIf

Return     

Static Function fbscSRG()

Local cQrxy	:= ""
	
	cQrxy += " SELECT RG_TIPORES FROM " + RETSQLNAME("SRG")
	cQrxy += " WHERE D_E_L_E_T_ <> '*' "
	cQrxy += " AND RG_FILIAL = '" + cFilx + "' "
	cQrxy += " AND RG_MAT = '" + cMatx	+ "' "
	cQrxy := CHANGEQUERY(cQrxy) 
	           
	If Select("SRGNEW") > 0
	   SRGNEW->(DbCloseArea())
	EndIF                    	
	   
	tcQuery cQrxy New Alias "SRGNEW"
	
	DbSelectArea("SRGNEW")      
	While SRGNEW->(!Eof())
		
		If SRGNEW->RG_TIPORES == "01"
			cDDm := "DISPENSA S/JUSTA CAUSA - INDEN"
		ElseIf SRGNEW->RG_TIPORES == "02"
			cDDm := "DISPENSA S/JUSTA CAUSA - TRABA"
		ElseIf SRGNEW->RG_TIPORES == "03"
			cDDm := "PEDIDO DEMISSAO - TRABALHADO  "
		ElseIf SRGNEW->RG_TIPORES == "04"
			cDDm := "PEDIDO DEMISSAO - DESC AVISO  "
		ElseIf SRGNEW->RG_TIPORES == "05"
			cDDm := "PEDIDO DEMISSAO - SEM DESC AVI"
		ElseIf SRGNEW->RG_TIPORES == "06"
			cDDm := "TERMINO DE CONTRATO"
		ElseIf SRGNEW->RG_TIPORES == "07"
			cDDm := "PEDIDO ANT.CONT.EXP. EMPREGADO"
		ElseIf SRGNEW->RG_TIPORES == "08"
			cDDm := "ANT.CONT.EXP. EMPREGADOR"
		ElseIf SRGNEW->RG_TIPORES == "09"
			cDDm := "MENOR APRENDIZ-TERMINO DE CONT"
		ElseIf SRGNEW->RG_TIPORES == "10"
			cDDm := "MENOR APRENDIZ-PEDIDO DEMISSAO"
		ElseIf SRGNEW->RG_TIPORES == "11"
			cDDm := "FALECIMENTO"
		ElseIf SRGNEW->RG_TIPORES == "12"
			cDDm := "DISPENSA COM JUSTA CAUSA"
		ElseIf SRGNEW->RG_TIPORES == "13"
			cDDm := "PEDIDO DEMISSAO C/ JUSTA CAUSA"
		ElseIf SRGNEW->RG_TIPORES == "14"
			cDDm := "APOSENTADORIA POR IDADE - COMP"
		ElseIf SRGNEW->RG_TIPORES == "15"
			cDDm := "ACORDO EMPREGADO E EMPREGADOR"
		ElseIf SRGNEW->RG_TIPORES == "16"
			cDDm := "RESCISAO INDIRETA / ACORDO JUD"
		ElseIf SRGNEW->RG_TIPORES == "17"
			cDDm := "RESC INDIRETA / ACORDO JUD II"
		ElseIf SRGNEW->RG_TIPORES == "18"
			cDDm := "RESCISAO SEM VALOR"
		ElseIf SRGNEW->RG_TIPORES == "19"
			cDDm := "RESCISAO ESTAGIARIO"
		ElseIf SRGNEW->RG_TIPORES == "20"
			cDDm := "MENOR APRENDIZ - DISPENSA"
		ElseIf SRGNEW->RG_TIPORES == "21"
			cDDm := "ACORDO TRABALHADO"
		EndIf

		SRGNEW->(DbSkip())
	EndDO  
   
	If Select("SRGNEW") > 0
	   SRGNEW->(DbCloseArea())
	EndIF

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
