#include "rwmake.ch"     
#include "topconn.ch"

User Function RlBhNew()

Local nOpca 	:= 0
Local aRegs		:={}
Local cPerg 	:= Substr("44W46JBH"+Space(10),1,10)
Local aSays		:={ }
Local aButtons	:= { }

Private lAbortPrint := .F.
Private cFilSRA   := ""

cCadastro := OemToAnsi("GESTAO PONTO ELETRONICO - New Bco Hrs") 

aAdd(aRegs,{cPerg,'01','Executa a Rotina ?','','','mv_chh','C',01,0,0,'C','           ','mv_par01','1 - Excel    ','','','','','2 - Arquivo','','','','','            ','','','','','              ','','','','','               ','','','','   ','','',''})
AjustaSx1(aRegs)   

Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("GESTAO PONTO ELETRONICO - New Bco Hrs" ) ) 
AADD(aSays,OemToAnsi("Importante: Esta rotina só será gerada em Arquivo .XML" ) ) 

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
		Processa({|lEnd| fGerY__(),"Gerando Arquivo ... "})
Endif

Return Nil

Static Function fGerY__()

Local lCnt__ 	 := mv_par01

If lCnt__ == 1
	fGrArq01()
ElseIf lCnt__ == 2
	fGrArq02()
EndIf

Return

Static Function fGrArq01()

Local cArea_ 	 := ""  
Local cDem__	 := ""  
Local cQuery_ 	 := ""  
Local cLocal_ 	 := ""
Local cCdVrb	 := ""
Local cDsVrb     := ""
Local lFez_		 := .F.
Local oExcel 	 := FWMSEXCEL():NEW()  
Local cPathArq	 := "C:\TEMP\NEW_BH.XML"

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cPathArq)

OEXCEL:ADDWORKSHEET	("FECHAMENTO BH") 
OEXCEL:ADDTABLE 	("FECHAMENTO BH", "BANCO_DE_HORAS")   
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'FILIAL'		  				 			,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'MATRICULA'		  						,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'CPF'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'AREA'			  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'DIRETORIA'		  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'COD_FUNCAO'		  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'DESC_FUNCAO'	 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'COD_CC'			  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'DESC_CC'		 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'NOME'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'SALARIO'		 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'HRS MES'		 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'DTA ADMISSAO'	 						,1 ,1)
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'DTA DEMISSAO'	 						,1 ,1)
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'COD VERBA'		 						,1 ,1)
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'DESC VERBA'		 						,1 ,1)
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'COMPETENCIA'	   						,1 ,1)  
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'QTD ORIG CRED'	   						,1 ,1)  
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'QTD ORIG DEBI'	   						,1 ,1)  
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'SALDO ORIG CRED'	   					,1 ,1)  
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'SALDO ORIG DEBI'	   					,1 ,1)  
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'SALDO ATUAL CRED'	   					,1 ,1)  
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'SALDO ATUAL DEBI'	   					,1 ,1)  
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'STATUS'								    ,1 ,1)  

cQuery_ := ""
cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, " + RETSQLNAME("SZH") + " SZH"  
cQuery_ += " WHERE SZH.ZH_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SZH.ZH_MAT = SRA.RA_MAT "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
//cQuery_ += " AND SRA.RA_FILIAL = '01' "
cQuery_ += " AND SRA.D_E_L_E_T_ = ' ' "
cQuery_ += " AND SZH.D_E_L_E_T_ = ' ' "
cQuery_ += " ORDER BY SZH.ZH_FILIAL, SZH.ZH_MAT, ZH_COMP "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF()) 

	cArea_ 	:= ""
	cDem__	:= CtoD("//")
	cCdVrb  := ""
	cDsVrb  := ""
	lFez_	:= .T.

	If AllTrim(ARQTRB->RA_XAREA) == "1"
		cArea_	:= "RH"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "2"
		cArea_	:= "OPE"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "3"
		cArea_	:= "PLAN"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "4"
		cArea_	:= "TEC"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "5"
		cArea_	:= "DIR"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "6"
		cArea_	:= "QUALI"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "7"
		cArea_	:= "TREINA"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "8"
		cArea_	:= "APREN"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "9"
		cArea_	:= "FIN"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "10"
		cArea_	:= "CAC"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "11"
		cArea_	:= "MASSO"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "12"
		cArea_	:= "DESENV"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "13"
		cArea_	:= "COMERC"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "14"
		cArea_	:= "ESTAG"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "15"
		cArea_	:= "COMPR"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "16"
		cArea_	:= "JUR"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "17"
		cArea_	:= "ACE"
	Endif

	//LOCAL - 1=7 de Abril;2=Bom Retiro;3=Home;4=Ipanema;5=Libero                                                                             
	cLocal_ := ""
	If ARQTRB->RA_XLOCAL == "1"
		cLocal_ := "7 DE ABRIL"
	ElseIf ARQTRB->RA_XLOCAL == "2"
		cLocal_ := "BOM RETIRO"
	ElseIf ARQTRB->RA_XLOCAL == "3"
		cLocal_ := "HOME"
	ElseIf ARQTRB->RA_XLOCAL == "4"
		cLocal_ := "IPANEMA"
	ElseIf ARQTRB->RA_XLOCAL == "5"
		cLocal_ := "LIBERO"
	EndIf

	If ARQTRB->ZH_STATUS == "1"
		cSts_	:= "ABERTO"
	ElseIf ARQTRB->ZH_STATUS == "3"
		cSts_	:= "BLOQUEADO"
	else
		cSts_	:= "FECHADO"
	EndIf

	if !Empty(ARQTRB->RA_DEMISSA)
		cDem__ := StoD(ARQTRB->RA_DEMISSA)
	Else
		cDem__ := CtoD("//")
	endif

	If ARQTRB->ZH_QUANTP > 0 
		cCdVrb  := "556"
		cDsVrb  := "PAGAMENTO DE SALDO DE BH"
	endIf

	If ARQTRB->ZH_QUANTN > 0 
		cCdVrb  := "554"
		cDsVrb  := "DESCONTO DE SALDO DE BH"
	endIf
	
	oExcel:ADDROW		("FECHAMENTO BH", "BANCO_DE_HORAS",{ARQTRB->RA_FILIAL,;
															ARQTRB->RA_MAT,;
															ARQTRB->RA_CIC,;
															cArea_,;
															ARQTRB->RA_XDIRETO,;
															ARQTRB->RA_CODFUNC,;
															UPPER(AllTrim(GetAdvFVal( "SRJ", "RJ_DESC" , XFILIAL("SRJ") + ARQTRB->RA_CODFUNC ))),;
															ARQTRB->RA_CC,;  
															UPPER(AllTrim(GetAdvFVal( "CTT", "CTT_DESC01" , XFILIAL("CTT") + ARQTRB->RA_CC ))),;
															ARQTRB->RA_NOME,;
															ARQTRB->RA_SALARIO,;
															ARQTRB->RA_HRSMES,;
															StoD(ARQTRB->RA_ADMISSA),;
															cDem__,;
															cCdVrb,;
															cDsVrb,;
															ARQTRB->ZH_COMP,;
															ARQTRB->ZH_QTDORIP,;
															ARQTRB->ZH_QTDORIN,;
															ARQTRB->ZH_QTDSLDP,;
															ARQTRB->ZH_QTDSLDN,;
															ARQTRB->ZH_QUANTP,;
															ARQTRB->ZH_QUANTN,;
															cSts_})	

ARQTRB->(dbSkip())
EndDo

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 
	
	
/*///////////////////////////////////*/
//   GRAVANDO AS INFORMACOES NO XML  //
/*///////////////////////////////////*/

/*
CRIANDO E FECHANDO O ARQUIVO XML
*/                                              
oExcel:ACTIVATE()
oExcel:GETXMLFILE( cPathArq )

If lFez_
	FWAlertSuccess("Arquivo Gerado no Diretorio C:\TEMP\","Gerado") 
EndIf

Return

Static Function fGrArq02()

Local nRet		 := 0 
Local cArea_ 	 := ""  
Local cDem__	 := ""  
Local cQuery_ 	 := ""  
Local cLocal_ 	 := ""
Local cCdVrb	 := ""
Local cDsVrb     := ""
Local cTxt__	 := ""	
Local lFez_		 := .F.
Local cPathArq	 := "C:\TEMP\NEW_BH2.TXT"

	//TRATAMENTO PARA CRIACAO DO ARQUIVO//
	fErase(cPathArq)

	If File(cPathArq)
		nRet:= Aviso("Atencao","Arquivo ja existe, continua ?",{"SIM","NAO"})
	EndIf
	
	If nRet = 2   // 1 = SIM 2 = NAO
		Return Nil
	EndIF

	nHandle	:= FCREATE(cPathArq)

	IF Ferror() # 0 .AND. nHandle = -1
		cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
		Aviso( "Atencao", cMsg, { "OK" } ) 
		Return
	EndIF

	cTxt__	:= ""
	cTxt__	+= "£FILIAL"
	cTxt__	+= "£MATRICULA"
	cTxt__	+= "£CPF"
	cTxt__	+= "£AREA"
	cTxt__	+= "£DIRETORIA"
	cTxt__	+= "£COD_FUNCAO"
	cTxt__	+= "£DESC_FUNCAO"
	cTxt__	+= "£COD_CC"
	cTxt__	+= "£DESC_CC"
	cTxt__	+= "£NOME"
	cTxt__	+= "£DTA_ADMISSAO"
	cTxt__	+= "£DTA_DEMISSAO"
	cTxt__	+= "£COD_VERBA"
	cTxt__	+= "£DESC_VERBA"
	cTxt__	+= "£COMPETENCIA"
	cTxt__	+= "£QTD ORIG CRED"
	cTxt__	+= "£QTD ORIG DEBI"
	cTxt__	+= "£SALDO ORIG CRED"
	cTxt__	+= "£SALDO ORIG DEBI"
	cTxt__	+= "£SLD_CREDITO"
	cTxt__	+= "£SLD_DEBITO"
	cTxt__	+= "£STATUS"
	fWrite(nHandle,cTxt__+Chr(13)+chr(10))

cQuery_ := ""
cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, " + RETSQLNAME("SZH") + " SZH"  
cQuery_ += " WHERE SZH.ZH_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SZH.ZH_MAT = SRA.RA_MAT "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
//cQuery_ += " AND SRA.RA_FILIAL = '01' "
cQuery_ += " AND SRA.D_E_L_E_T_ = ' ' "
cQuery_ += " AND SZH.D_E_L_E_T_ = ' ' "
cQuery_ += " ORDER BY SZH.ZH_FILIAL, SZH.ZH_MAT, ZH_COMP "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF()) 

	cArea_ 	:= ""
	cDem__	:= CtoD("//")
	cCdVrb  := ""
	cDsVrb  := ""
	lFez_	:= .T.

	If AllTrim(ARQTRB->RA_XAREA) == "1"
		cArea_	:= "RH"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "2"
		cArea_	:= "OPE"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "3"
		cArea_	:= "PLAN"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "4"
		cArea_	:= "TEC"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "5"
		cArea_	:= "DIR"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "6"
		cArea_	:= "QUALI"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "7"
		cArea_	:= "TREINA"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "8"
		cArea_	:= "APREN"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "9"
		cArea_	:= "FIN"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "10"
		cArea_	:= "CAC"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "11"
		cArea_	:= "MASSO"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "12"
		cArea_	:= "DESENV"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "13"
		cArea_	:= "COMERC"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "14"
		cArea_	:= "ESTAG"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "15"
		cArea_	:= "COMPR"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "16"
		cArea_	:= "JUR"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "17"
		cArea_	:= "ACE"
	Endif

	//LOCAL - 1=7 de Abril;2=Bom Retiro;3=Home;4=Ipanema;5=Libero                                                                             
	cLocal_ := ""
	If ARQTRB->RA_XLOCAL == "1"
		cLocal_ := "7 DE ABRIL"
	ElseIf ARQTRB->RA_XLOCAL == "2"
		cLocal_ := "BOM RETIRO"
	ElseIf ARQTRB->RA_XLOCAL == "3"
		cLocal_ := "HOME"
	ElseIf ARQTRB->RA_XLOCAL == "4"
		cLocal_ := "IPANEMA"
	ElseIf ARQTRB->RA_XLOCAL == "5"
		cLocal_ := "LIBERO"
	EndIf

	If ARQTRB->ZH_STATUS == "1"
		cSts_	:= "ABERTO"
	ElseIf ARQTRB->ZH_STATUS == "3"
		cSts_	:= "BLOQUEADO"
	else
		cSts_	:= "FECHADO"
	EndIf

	if !Empty(ARQTRB->RA_DEMISSA)
		cDem__ := ARQTRB->RA_DEMISSA
	Else
		cDem__ := Space(04)
	endif

	If ARQTRB->ZH_QUANTP > 0 
		cCdVrb  := "556"
		cDsVrb  := "PAGAMENTO DE SALDO DE BH"
	endIf

	If ARQTRB->ZH_QUANTN > 0 
		cCdVrb  := "554"
		cDsVrb  := "DESCONTO DE SALDO DE BH"
	endIf
	
	cTxt__ := ARQTRB->RA_FILIAL + "£"
	cTxt__ += ARQTRB->RA_MAT + "£"
	cTxt__ += ARQTRB->RA_CIC + "£"
	cTxt__ += cArea_ + "£"
	cTxt__ += ARQTRB->RA_XDIRETO + "£"
	cTxt__ += ARQTRB->RA_CODFUNC + "£"
	cTxt__ += UPPER(AllTrim(GetAdvFVal( "SRJ", "RJ_DESC" , XFILIAL("SRJ") + ARQTRB->RA_CODFUNC ))) + "£"
	cTxt__ += ARQTRB->RA_CC + "£"
	cTxt__ += UPPER(AllTrim(GetAdvFVal( "CTT", "CTT_DESC01" , XFILIAL("CTT") + ARQTRB->RA_CC ))) + "£"
	cTxt__ += ARQTRB->RA_NOME + "£"
	cTxt__ += ARQTRB->RA_ADMISSA + "£"
	cTxt__ += cDem__ + "£"
	cTxt__ += cCdVrb + "£"
	cTxt__ += cDsVrb + "£"
	cTxt__ += ARQTRB->ZH_COMP + "£"
	cTxt__ += AllTrim(Str(ARQTRB->ZH_QTDORIP)) + "£"
	cTxt__ += AllTrim(Str(ARQTRB->ZH_QTDORIN)) + "£"
	cTxt__ += AllTrim(Str(ARQTRB->ZH_QTDSLDP)) + "£"
	cTxt__ += AllTrim(Str(ARQTRB->ZH_QTDSLDN)) + "£"
	cTxt__ += AllTrim(Str(ARQTRB->ZH_QUANTP)) + "£"
	cTxt__ += AllTrim(Str(ARQTRB->ZH_QUANTN)) + "£"
	cTxt__ += cSts_
	fWrite(nHandle,cTxt__+Chr(13)+chr(10))

ARQTRB->(dbSkip())
EndDo

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 

If lFez_
	FClose(nHandle)
	FWAlertSuccess("Arquivo Gerado no Diretorio C:\TEMP\", "Concluido!")
EndIf	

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
