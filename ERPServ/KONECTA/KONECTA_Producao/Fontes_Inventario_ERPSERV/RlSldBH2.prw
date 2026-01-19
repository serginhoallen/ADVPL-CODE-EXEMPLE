#include "rwmake.ch"     
#include "topconn.ch"

User Function RlSldBH2()

Local nOpca 	:= 0 
Local aRegs		:={}
Local cPerg 	:= Substr("414QRBYH"+Space(10),1,10)
Local aSays		:= {}
Local aButtons	:= {}

Private lAbortPrint := .F.
Private cFilSRA   := ""

cCadastro := OemToAnsi("GESTAO PONTO ELETRONICO - New Bco Hrs") 

aAdd(aRegs,{cPerg,'01','Executa a Rotina ?','','','mv_chh','C',01,0,0,'C','           ','mv_par01','1 - Excel    ','','','','','2 - Arquivo','','','','','            ','','','','','              ','','','','','               ','','','','   ','','',''})
AjustaSx1(aRegs)   

Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("GESTAO PONTO ELETRONICO - Saldo BH1 + BH2" ) ) 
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

Private cxFilx	 := ""
Private cPathArq := ""
Private aSld__	 := {}
Private aEmp_	 := {}
Private lCnt__ 	 := mv_par01

MsAguarde({|lEnd| fProc0(@lEnd)},"Executando !","Buscando Saldo periodo aberto...",.T.)

If lCnt__ == 2
	MsAguarde({|lEnd| fProc1(@lEnd)},"Executando !","Gerando arquivo - Saldo BH1 + BH2 ...",.T.)
ElseIf lCnt__ == 1
	MsAguarde({|lEnd| fProc2(@lEnd)},"Executando !","Gerando relatorio - Saldo BH1 + BH2...",.T.)
EndIf

Return


Static Function fProc1(lEnd)

Local cArea_ 	 := ""  
Local cDem__	 := ""  
Local cQuery_ 	 := ""  
Local cLocal_ 	 := ""
Local lFez_		 := .F.
Local nPosBh__ 	 := 0 	
Local nRet	     := 0 
Private nSldP	:= 0
Private	nSldD	:= 0 
Private	nSldT	:= 0 
Private cFix	:= ""
Private cMax	:= ""

cPathArq:= "C:\TEMP\SALDO_BH1_BH2.TXT"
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
	cTxt__	+= "£SALDO"
	cTxt__	+= "£TIPO"
	fWrite(nHandle,cTxt__+Chr(13)+chr(10))

cQuery_ := ""
cQuery_ := "SELECT RA_FILIAL, RA_MAT, RA_CIC,RA_XAREA, RA_XLOCAL, RA_XDIRETO, RA_CODFUNC, RA_CC, RA_NOME, RA_SALARIO, RA_HRSMES, RA_ADMISSA, RA_DEMISSA, SUM(ZH_QUANTP) ZH_QUANTP, SUM(ZH_QUANTN) ZH_QUANTN FROM " + RETSQLNAME("SRA")+" SRA, " + RETSQLNAME("SZH") + " SZH"  
cQuery_ += " WHERE SZH.ZH_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SZH.ZH_MAT = SRA.RA_MAT "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
cQuery_ += " AND SRA.RA_DEMISSA = '' "
cQuery_ += " AND SZH.ZH_STATUS = '1' "
//cQuery_ += " AND SRA.RA_FILIAL = '01' "
cQuery_ += " AND SRA.D_E_L_E_T_ = ' ' "
cQuery_ += " AND SZH.D_E_L_E_T_ = ' ' "
cQuery_ += " group  BY RA_FILIAL, RA_MAT, RA_CIC,RA_XAREA, RA_XLOCAL, RA_XDIRETO, RA_CODFUNC, RA_CC, RA_NOME, RA_SALARIO, RA_HRSMES, RA_ADMISSA, RA_DEMISSA "
cQuery_ += " ORDER BY RA_FILIAL, RA_MAT "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTB") > 0
	dbSelectArea("ARQTB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTB" 
                                                                     
DBSelectArea("ARQTB") 
dbGoTop()          
While !ARQTB->(EOF()) 

	cArea_ 	:= ""
	cDem__	:= CtoD("//")
	nSld__  := 0 
	lFez_	:= .T.
	nSldP	:= 0
	nSldD	:= 0 
	nSldT	:= 0 
	cFix	:= ARQTB->RA_FILIAL														
	cMax	:= ARQTB->RA_MAT

	If AllTrim(ARQTB->RA_XAREA) == "1"
		cArea_	:= "RH"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "2"
		cArea_	:= "OPE"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "3"
		cArea_	:= "PLAN"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "4"
		cArea_	:= "TEC"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "5"
		cArea_	:= "DIR"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "6"
		cArea_	:= "QUALI"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "7"
		cArea_	:= "TREINA"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "8"
		cArea_	:= "APREN"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "9"
		cArea_	:= "FIN"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "10"
		cArea_	:= "CAC"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "11"
		cArea_	:= "MASSO"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "12"
		cArea_	:= "DESENV"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "13"
		cArea_	:= "COMERC"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "14"
		cArea_	:= "ESTAG"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "15"
		cArea_	:= "COMPR"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "16"
		cArea_	:= "JUR"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "17"
		cArea_	:= "ACE"
	Endif

	//LOCAL - 1=7 de Abril;2=Bom Retiro;3=Home;4=Ipanema;5=Libero                                                                             
	cLocal_ := ""
	If ARQTB->RA_XLOCAL == "1"
		cLocal_ := "7 DE ABRIL"
	ElseIf ARQTB->RA_XLOCAL == "2"
		cLocal_ := "BOM RETIRO"
	ElseIf ARQTB->RA_XLOCAL == "3"
		cLocal_ := "HOME"
	ElseIf ARQTB->RA_XLOCAL == "4"
		cLocal_ := "IPANEMA"
	ElseIf ARQTB->RA_XLOCAL == "5"
		cLocal_ := "LIBERO"
	EndIf


	if !Empty(ARQTB->RA_DEMISSA)
		cDem__ := ARQTB->RA_DEMISSA
	Else
		cDem__ := Space(05)
	endif

	nPosBh__ := 0 	
	nSldP    := 0   
	nSldD    := 0  
	nSld__   := 0 
	cSts_	 := ""
	If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] == ARQTB->RA_FILIAL + ARQTB->RA_MAT })) > 0  
		nSldP := aSld__[nPosBh__,3]
		nSldD := aSld__[nPosBh__,4]

		nSldP  := fConvHr(nSldP,'D')
		nSldD  := fConvHr(nSldD,'D')
	EndIf

	If (ARQTB->ZH_QUANTP + nSldP) > (ARQTB->ZH_QUANTN + nSldD)
		
		cSts_	:= "POSITIVO"
		nSld__  := (ARQTB->ZH_QUANTP + nSldP) - (ARQTB->ZH_QUANTN + nSldD)

	ElseIf (ARQTB->ZH_QUANTN + nSldD) > (ARQTB->ZH_QUANTP + nSldP)
		cSts_	:= "NEGATIVO"
		nSld__  := (ARQTB->ZH_QUANTN + nSldD) - (ARQTB->ZH_QUANTP + nSldP)
	EndIf
	
	cTxt__ := ARQTB->RA_FILIAL + "£"
	cTxt__ += ARQTB->RA_MAT + "£"
	cTxt__ += ARQTB->RA_CIC + "£"
	cTxt__ += cArea_ + "£"
	cTxt__ += ARQTB->RA_XDIRETO + "£"
	cTxt__ += ARQTB->RA_CODFUNC + "£"
	cTxt__ += UPPER(AllTrim(GetAdvFVal( "SRJ", "RJ_DESC" , XFILIAL("SRJ") + ARQTB->RA_CODFUNC ))) + "£"
	cTxt__ += ARQTB->RA_CC + "£"
	cTxt__ += UPPER(AllTrim(GetAdvFVal( "CTT", "CTT_DESC01" , XFILIAL("CTT") + ARQTB->RA_CC ))) + "£"
	cTxt__ += ARQTB->RA_NOME + "£"
	cTxt__ += ARQTB->RA_ADMISSA + "£"
	cTxt__ += cDem__ + "£"		
	cTxt__ += AllTrim(Str(nSld__)) + "£"
	cTxt__ += cSts_
	fWrite(nHandle,cTxt__+Chr(13)+chr(10))


ARQTB->(dbSkip())
EndDo

If Select("ARQTB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTB")
    dbCloseArea()
EndIf 

If lFez_
	FClose(nHandle)
	FWAlertSuccess("Arquivo Gerado no Diretorio C:\TEMP\", "Concluido!")
EndIf
	
Return

Static Function fProc2(lEnd)

Local cArea_ 	 := ""  
Local cDem__	 := ""  
Local cQuery_ 	 := ""  
Local cLocal_ 	 := ""
Local lFez_		 := .F.
Local nPosBh__ 	 := 0 	
Local nSldP		 := 0
Local nSldD		 := 0 
Local nSldT		 := 0 
Local cFix		 := ""
Local cMax		 := ""
Local oExcel 	 := FWMSEXCEL():NEW() 

	
cPathArq:= "C:\TEMP\SALDO_BH1_BH2.XML"

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cPathArq)

OEXCEL:ADDWORKSHEET	("SALDO_BH1_BH2_BH") 
OEXCEL:ADDTABLE 	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS")   
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'FILIAL'		  				 			,1 ,1) 
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'MATRICULA'		  						,1 ,1) 
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'CPF'			 							,1 ,1) 
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'AREA'			  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'DIRETORIA'		  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'COD_FUNCAO'		  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'DESC_FUNCAO'	 				 			,1 ,1) 
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'COD_CC'			  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'DESC_CC'		 				 			,1 ,1) 
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'NOME'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'HRS MES'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'SALARIO'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'DTA ADMISSAO'	 						,1 ,1)
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'DTA DEMISSAO'	 						,1 ,1)
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'SALDO '				   					,1 ,1)  
OEXCEL:ADDCOLUMN	("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",'TIPO'								    ,1 ,1)  

cQuery_ := ""
cQuery_ := "SELECT RA_FILIAL, RA_MAT, RA_CIC,RA_XAREA, RA_XLOCAL, RA_XDIRETO, RA_CODFUNC, RA_CC, RA_NOME, RA_SALARIO, RA_HRSMES, RA_ADMISSA, RA_DEMISSA, SUM(ZH_QUANTP) ZH_QUANTP, SUM(ZH_QUANTN) ZH_QUANTN FROM " + RETSQLNAME("SRA")+" SRA, " + RETSQLNAME("SZH") + " SZH"  
cQuery_ += " WHERE SZH.ZH_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SZH.ZH_MAT = SRA.RA_MAT "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
cQuery_ += " AND SRA.RA_DEMISSA = '' "
cQuery_ += " AND SZH.ZH_STATUS = '1' "
//cQuery_ += " AND SRA.RA_FILIAL = '01' "
cQuery_ += " AND SRA.D_E_L_E_T_ = ' ' "
cQuery_ += " AND SZH.D_E_L_E_T_ = ' ' "
cQuery_ += " group  BY RA_FILIAL, RA_MAT, RA_CIC,RA_XAREA, RA_XLOCAL, RA_XDIRETO, RA_CODFUNC, RA_CC, RA_NOME, RA_SALARIO, RA_HRSMES, RA_ADMISSA, RA_DEMISSA "
cQuery_ += " ORDER BY RA_FILIAL, RA_MAT "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTB") > 0
	dbSelectArea("ARQTB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTB" 
                                                                     
DBSelectArea("ARQTB") 
dbGoTop()          
While !ARQTB->(EOF()) 

	cArea_ 	:= ""
	cDem__	:= CtoD("//")
	nSld__  := 0 
	lFez_	:= .T.
	nSldP	:= 0
	nSldD	:= 0 
	nSldT	:= 0 
	cFix	:= ARQTB->RA_FILIAL														
	cMax	:= ARQTB->RA_MAT

	If AllTrim(ARQTB->RA_XAREA) == "1"
		cArea_	:= "RH"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "2"
		cArea_	:= "OPE"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "3"
		cArea_	:= "PLAN"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "4"
		cArea_	:= "TEC"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "5"
		cArea_	:= "DIR"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "6"
		cArea_	:= "QUALI"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "7"
		cArea_	:= "TREINA"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "8"
		cArea_	:= "APREN"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "9"
		cArea_	:= "FIN"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "10"
		cArea_	:= "CAC"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "11"
		cArea_	:= "MASSO"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "12"
		cArea_	:= "DESENV"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "13"
		cArea_	:= "COMERC"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "14"
		cArea_	:= "ESTAG"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "15"
		cArea_	:= "COMPR"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "16"
		cArea_	:= "JUR"
	ElseIf AllTrim(ARQTB->RA_XAREA)  == "17"
		cArea_	:= "ACE"
	Endif

	//LOCAL - 1=7 de Abril;2=Bom Retiro;3=Home;4=Ipanema;5=Libero                                                                             
	cLocal_ := ""
	If ARQTB->RA_XLOCAL == "1"
		cLocal_ := "7 DE ABRIL"
	ElseIf ARQTB->RA_XLOCAL == "2"
		cLocal_ := "BOM RETIRO"
	ElseIf ARQTB->RA_XLOCAL == "3"
		cLocal_ := "HOME"
	ElseIf ARQTB->RA_XLOCAL == "4"
		cLocal_ := "IPANEMA"
	ElseIf ARQTB->RA_XLOCAL == "5"
		cLocal_ := "LIBERO"
	EndIf


	if !Empty(ARQTB->RA_DEMISSA)
		cDem__ := StoD(ARQTB->RA_DEMISSA)
	Else
		cDem__ := CtoD("//")
	endif

	nPosBh__ := 0 	
	nSldP    := 0   
	nSldD    := 0  
	nSld__   := 0 
	cSts_	 := ""
	If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] == ARQTB->RA_FILIAL + ARQTB->RA_MAT })) > 0  
		nSldP := aSld__[nPosBh__,3]
		nSldD := aSld__[nPosBh__,4]

		nSldP  := fConvHr(nSldP,'D')
		nSldD  := fConvHr(nSldD,'D')
	EndIf

	If (ARQTB->ZH_QUANTP + nSldP) > (ARQTB->ZH_QUANTN + nSldD)
		
		cSts_	:= "POSITIVO"
		nSld__  := (ARQTB->ZH_QUANTP + nSldP) - (ARQTB->ZH_QUANTN + nSldD)

	ElseIf (ARQTB->ZH_QUANTN + nSldD) > (ARQTB->ZH_QUANTP + nSldP)
		cSts_	:= "NEGATIVO"
		nSld__  := (ARQTB->ZH_QUANTN + nSldD) - (ARQTB->ZH_QUANTP + nSldP)
	EndIf
	
	If nSld__ > 0 
		oExcel:ADDROW		("SALDO_BH1_BH2_BH", "BANCO_DE_HORAS",{ARQTB->RA_FILIAL,;
															ARQTB->RA_MAT,;
															ARQTB->RA_CIC,;
															cArea_,;
															ARQTB->RA_XDIRETO,;
															ARQTB->RA_CODFUNC,;
															UPPER(AllTrim(GetAdvFVal( "SRJ", "RJ_DESC" , XFILIAL("SRJ") + ARQTB->RA_CODFUNC ))),;
															ARQTB->RA_CC,;  
															UPPER(AllTrim(GetAdvFVal( "CTT", "CTT_DESC01" , XFILIAL("CTT") + ARQTB->RA_CC ))),;
															ARQTB->RA_NOME,;
															ARQTB->RA_HRSMES,;
															ARQTB->RA_SALARIO,;
															StoD(ARQTB->RA_ADMISSA),;
															cDem__,;															
															nSld__,;
															cSts_})	
	EndIf
ARQTB->(dbSkip())
EndDo

If Select("ARQTB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTB")
    dbCloseArea()
EndIf 

/*
CRIANDO E FECHANDO O ARQUIVO XML
*/                                              
oExcel:ACTIVATE()
oExcel:GETXMLFILE( cPathArq )
FWAlertSuccess("Arquivo gerado no Diretorio C:\TEMP\", "Concluido")
	
Return


Static Function fProc0(lEnd)

Local cQuery_ 	:= ""
LOcal nPosBh__  := 0 	
lOCAL nSldP 	:= 0
lOCAL nSldD 	:= 0 
lOCAL nSldT 	:= 0 

cQuery_ := ""
cQuery_ := "SELECT * FROM " + RETSQLNAME("SPI") +" SPI, "  + RETSQLNAME("SP9") + " SP9"
cQuery_ += " WHERE 1=1 "
cQuery_ += " AND SPI.PI_DATA >= '20221216' "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND SPI.PI_STATUS = ' ' "
cQuery_ += " AND SPI.PI_DTBAIX = ' ' "
cQuery_ += " AND SPI.PI_TIPBX = ' ' "
//cQuery_ += " AND SPI.PI_FILIAL = '01' "
cQuery_ += " AND SPI.D_E_L_E_T_ <> '*' "
cQuery_ += " AND SP9.D_E_L_E_T_ <> '*' "
cQuery_ += " order BY PI_FILIAL, PI_MAT, P9_TIPOCOD "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRBX") > 0
	dbSelectArea("ARQTRBX")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRBX" 
                                                                     
DBSelectArea("ARQTRBX") 
dbGoTop()          
While !ARQTRBX->(EOF()) 

		nSldP := 0
		nSldD := 0 
		nSldT := 0 

		nPosBh__ := 0 	     
		If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] == ARQTRBX->PI_FILIAL + ARQTRBX->PI_MAT })) > 0  

				If ARQTRBX->P9_TIPOCOD == "1"
					nSldP := aSld__[nPosBh__,3]
					nSldP :=  SomaHoras(nSldP,ARQTRBX->PI_QUANT)
					aSld__[nPosBh__,3] := nSldP
				EndIf

				If ARQTRBX->P9_TIPOCOD == "2"
					nSldD := aSld__[nPosBh__,4]
					nSldD :=  SomaHoras(nSldD,ARQTRBX->PI_QUANT)
					aSld__[nPosBh__,4] := nSldD
				EndIf
		
		else

			If ARQTRBX->P9_TIPOCOD == "1"
				nSldP :=  ARQTRBX->PI_QUANT
			EndIf

			If ARQTRBX->P9_TIPOCOD == "2"
				nSldD :=  ARQTRBX->PI_QUANT
			EndIf

			aADd(aSld__,{ARQTRBX->PI_FILIAL, ARQTRBX->PI_MAT, nSldP, nSldD })
		EndIf

ARQTRBX->(dbSkip())
EndDo

If Select("ARQTRBX") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRBX")
    dbCloseArea()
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
