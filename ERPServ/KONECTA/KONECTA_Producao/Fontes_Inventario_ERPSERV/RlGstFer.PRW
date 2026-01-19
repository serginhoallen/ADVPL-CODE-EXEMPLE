#Include "rwmake.ch"
#Include "topconn.ch"

User Function RlGstFer()

Local nOpca := 0
Local aRegs	:={},aSays := {},aButtons := {}
Local cCadastro := "Relatorio de Apoio - Gestao de Pessoas "
cPerg := SUBSTR("07CASD876X"+SPACE(10),1,10)
                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando os Parametros       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Aadd(aRegs,{cPerg,"01","Arquivo ?","","","mv_chi","C",030,0,0,"G","","mv_par01","      ","","","","","       ","","","","","","","","",""})
//aAdd(aRegs,{cPerg,'02','Competencia (MM/AAAA)','','','mv_chh','C',006,0,0,'C','','mv_par02','' ,'','','','','',"","","","","","","","",""})
Aadd(aRegs,{cPerg,"01","Executar ?","","","mv_ch1","N",1,0,0,"C","","mv_par01","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","",""})

AjustaSx1(aRegs) 
Pergunte(cPerg,.F.)
                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando a tela do Programa |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(aSays,OemToAnsi("Relatorio de Apoio - Gestao de Ferias ") )   

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamando o Programa         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


IF nOpca == 1
		Processa({|lEnd| fGer___(),"Gerando Arquivo ... "})
Endif

Return( Nil )   

Static Function fGer___()

Local ntn		 := 0 
Local nPos 		 := 0
Local xtx		 := 0
Private cArq_	 := "C:\TEMP\FERIAS.XML"   
Private aEmp_	 := {} 
Private aFer__ 	 := {} 
Private lFez__ 	 := .F.
Private ccxEmp	 := ""
Private cxEmp	 := "" 
Private cDesc__	 := "" 
Private nDiasP_	 := GetMv("MV_XRHDFER") 
Private aUtlFer_ := {}
Private dDUltFI	 := ""
Private dDUltFF	 := ""
Private cFil__ := 	""
Private cMat__ := 	""
Private cNom__ := 	""
Private cCc__ := 	""
Private cDCc__ := 	""
Private cCdF__ := 	""
Private cDFun__ :=	""
Private dDtaAdm := 	""
Private dDtaBas := 	""
Private dDtaBsF := 	""
Private d1Prg_	:= ""
Private nDF1Prg := ""
Private nDA1Prg := ""
Private d2Prg_	:= ""
Private nDF2Prg := ""
Private nDA2Prg := ""
Private d3Prg_	:= ""
Private nDF3Prg := ""
Private nDA3Prg := ""
Private nDias_1 := 	0
Private nDias_2 := 	0
Private nDias_3 := 	0
Private nDiasPg :=  0 
Private nDiasOK := ""
Private nFalt__ :=  ""
Private dDtLmt := 	""

Private oExcel 	 := FWMSEXCEL():NEW()  

If mv_par01 = 2
	RETURN
EndIf

//BUSCANDO INFORMACOES DO CADASTRO DE EMPRESAS
fCarEmp_(@aEmp_) 


//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cArq_)

oExcel:ADDWORKSHEET	("GESTAO_FERIAS") 
oExcel:ADDTABLE 	("GESTAO_FERIAS", "GESTAO_FERIAS")
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'EMPRESA'						,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'FILIAL'						,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'MATRICULA'					,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'NOME'						,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'COD CC'						,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DESC CC'						,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'COD FUNCAO'					,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DESC FUNCAO'					,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DTA ADMISSAO'				,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DATA BASE INICIAL'			,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DATA BASE FINAL'				,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DIAS DE FERIAS VENCIDAS'		,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DIAS FER VENC - DIREITO'		,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DIAS DE FERIAS PROPORCIONAL'	,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DIAS DE FERIAS ANTECIPADAS'	,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DIAS FALTAS - FER VENCIDAS'  ,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DIAS DE FERIAS - SALDO' 		,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DATA LIMITE PARA GOZO'		,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DATA FERIAS INICIAL'			,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DATA FERIAS FINAL'			,1,1)

oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'INI PROG 1º PER'				,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DIAS FER 1º PER'				,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DIAS ABONO 1º PER'			,1,1)

oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'INI PROG 2º PER'				,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DIAS FER 2º PER'				,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DIAS ABONO 2º PER'			,1,1)

oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'INI PROG 3º PER'				,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DIAS FER 3º PER'				,1,1)
oExcel:ADDCOLUMN	("GESTAO_FERIAS", "GESTAO_FERIAS",'DIAS ABONO 3º PER'			,1,1)


    
ccxEmp	 := ""
cxEmp	 := "" 

ccxEmp   := cEmpAnt + "0" 
If cEmpAnt == "01"
	cxEmp 	 := "URANET"
ElseIf cEmpAnt == "03"
	cxEmp 	 := "COMDATA"
Else
	cxEmp 	 := "KONECTA"
EndIf

For xtx := 1 To Len(aEmp_)

	*-------------------------------------*
	*    CARREGANDO PERIODO ABERTO        *
	*-------------------------------------*

	cQuery := ""
	cQuery := "	SELECT * FROM SRA" + cEmpAnt + "0" + " SRA, SRJ020 SRJ, SR6020 SR6, CTT" + cEmpAnt + "0 CTT, SRF" + cEmpAnt + "0" + " SRF "
	cQuery += "	WHERE SRA.D_E_L_E_T_ <> '*'  AND SRJ.D_E_L_E_T_ <> '*' AND CTT.D_E_L_E_T_ <> '*' AND SR6.D_E_L_E_T_ <> '*' AND SRF.D_E_L_E_T_ <> '*' "
	cQuery += "	AND SRA.RA_FILIAL = '" + aEmp_[xtx,2] + "' "
	//cQuery += "	AND SRA.RA_FILIAL = '01' "
	cQuery += "	AND SRA.RA_DEMISSA = '' "
	cQuery += "	AND SRA.RA_FILIAL = CTT.CTT_FILIAL "	
	cQuery += "	AND SRA.RA_CC = CTT.CTT_CUSTO "	
	cQuery += "	AND SRA.RA_CODFUNC = SRJ.RJ_FUNCAO "	
	cQuery += "	AND SRA.RA_TNOTRAB = SR6.R6_TURNO "
	cQuery += " AND SRA.RA_FILIAL = SRF.RF_FILIAL "
	cQuery += " AND SRA.RA_MAT = SRF.RF_MAT "  
	cQuery += " AND SRF.RF_STATUS IN ('','1') "
	cQuery += " AND SRA.RA_CC <> '6500030040' "
	cQuery += " ORDER BY SRA.RA_FILIAL,SRA.RA_MAT, SRF.RF_DATABAS "
	cQuery := CHANGEQUERY(cQuery)                  
		                                   
	If Select("VRB_3") > 0
		dbSelectArea("VRB_3")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQuery NEW ALIAS "VRB_3" 
		                                                                   
	DBSelectArea("VRB_3") 
	dbGoTop()          
	While !VRB_3->(EOF()) 		
		
		lFez__ 		:= .T.
		dDUltFI	    := ""
		dDUltFF		:= ""	

		cFil__ 	:= VRB_3->RA_FILIAL
		cMat__ 	:= VRB_3->RA_MAT
		cNom__ 	:= VRB_3->RA_NOMECMP
		cCc__ 	:= VRB_3->RA_CC
		cDCc__ 	:= VRB_3->CTT_DESC01
		cCdF__ 	:= VRB_3->RA_CODFUNC
		cDFun__	:= VRB_3->RJ_DESC
		dDtaAdm := DtoC(StoD(VRB_3->RA_ADMISSA))
		dDtaBas := DtoC(StoD(VRB_3->RF_DATABAS))
		dDtaBsF := DtoC(StoD(VRB_3->RF_DATAFIM)) 
		nDias_1 := Alltrim(Str(VRB_3->RF_DFERVAT))
		nDias_2 := Alltrim(Str(VRB_3->RF_DFERAAT))
		nDias_3 := Alltrim(Str(VRB_3->RF_DFERANT))
		dDtLmt  := DtoC(StoD(VRB_3->RF_DATAFIM)+nDiasP_)
		nFalt__ := Alltrim(Str(VRB_3->RF_DFALVAT))
		d1Prg_	:= DtoC(StoD(VRB_3->RF_DATAINI))
		nDF1Prg := Alltrim(Str(VRB_3->RF_DFEPRO1))
		nDA1Prg := Alltrim(Str(VRB_3->RF_DABPRO1))
		d2Prg_	:= DtoC(StoD(VRB_3->RF_DATINI2))
		nDF2Prg := Alltrim(Str(VRB_3->RF_DFEPRO2))
		nDA2Prg := Alltrim(Str(VRB_3->RF_DABPRO2))
		d3Prg_	:= DtoC(StoD(VRB_3->RF_DATINI3))
		nDF3Prg := Alltrim(Str(VRB_3->RF_DFEPRO3))
		nDA3Prg := Alltrim(Str(VRB_3->RF_DABPRO3))
		
		nPos := 0
		If ( nPos := Ascan(aFer__,{ |x| x[2] + X[3] == (cFil__ + cMat__)  } ) ) = 0

			fUltFer()

			aADd(aFer__,{cxEmp,;
						 cFil__,;
						 cMat__,; 
						 cNom__,;
						 cCc__,;
						 cDCc__,;
						 cCdF__,;
						 cDFun__,;
						 dDtaAdm,;
						 dDtaBas,;
						 dDtaBsF,;														  														  		
						 nDias_1,;
						 nDias_2,;
						 nDias_3,;
						 dDtLmt,;
						 DtoC(StoD(dDUltFI)),;
						 DtoC(StoD(dDUltFF)),;
						 nFalt__,;
						 d1Prg_	,;
						 nDF1Prg ,;
						 nDA1Prg ,;
						 d2Prg_	,;
						 nDF2Prg ,;
						 nDA2Prg ,;
						 d3Prg_	,;
						 nDF3Prg ,;
						 nDA3Prg })
		EndIf
		
		VRB_3->(dbSkip()) 
	EndDo
				
	If Select("VRB_3") > 0 
		dbSelectArea("VRB_3")
	    dbCloseArea()
	EndIf   

Next

Aviso("Aviso","Dados carregados com sucesso ! Sera inicado o processo de gravacao !", {"ok"})

If Len(aFer__) > 0 

	For ntn := 1 to Len(aFer__)

		nDiasPg := 0
		nFalt__ := ""
		nDiasOK := ""
		nDiasPg := Val(aFer__[ntn,14])
		nFalt__ := aFer__[ntn,18]
		nDiasOK := aFer__[ntn,12]

		If Val(nFalt__) >= 6 .And. Val(nFalt__) <= 14
			nDiasOK := "24"
		ElseIf Val(nFalt__) >= 15 .And. Val(nFalt__) <= 23
			nDiasOK := "18"
		ElseIf Val(nFalt__) >= 24 .And. Val(nFalt__) <= 32
			nDiasOK := "12"
		ElseIf Val(nFalt__) > 32 
			nDiasOK := "0"
		EndIf

		//ABATENDO DIAS ANTECIPADOS DAS FERIAS VENCIDAS
		If nDiasPg > 0 .And. Val(nDiasOK) > 0 
			nDiasPg := (Val(nDiasOK) - nDiasPg)
		EndIf
	
		oExcel:ADDROW		("GESTAO_FERIAS", "GESTAO_FERIAS",{ aFer__[ntn,01],;
																aFer__[ntn,02],;
																aFer__[ntn,03],; 
																aFer__[ntn,04],;
																aFer__[ntn,05],;
																aFer__[ntn,06],;
																aFer__[ntn,07],;
																aFer__[ntn,08],;
																aFer__[ntn,09],;
																aFer__[ntn,10],;
																aFer__[ntn,11],;														  														  		
																aFer__[ntn,12],;
																nDiasOK,;
																aFer__[ntn,13],;
																aFer__[ntn,14],;
																nFalt__,;
																AllTrim(Str(nDiasPg)),;
																aFer__[ntn,15],;
																aFer__[ntn,16],;
																aFer__[ntn,17],;
																aFer__[ntn,19],;
																aFer__[ntn,20],;
																aFer__[ntn,21],;
																aFer__[ntn,22],;
																aFer__[ntn,23],;
																aFer__[ntn,24],;
																aFer__[ntn,25],;
																aFer__[ntn,26],;
																aFer__[ntn,27] })

	Next

EndIf
      
If lFez__	

	Alert("Arquivo Gerado no Diretorio C:\TEMP\") 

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

Static Function fUltFer()

Local cQuery := ""

	cQuery := ""
	cQuery := "	SELECT MAX(RH_DATAINI) DTA_INI, RH_FILIAL, RH_MAT, RH_DATAINI, RH_DATAFIM FROM SRA" + cEmpAnt + "0 SRA, SRH" + cEmpAnt + "0 SRH "
	cQuery += "	WHERE SRA.D_E_L_E_T_ <> '*' AND SRH.D_E_L_E_T_ <> '*' "
	cQuery += "	AND SRA.RA_DEMISSA = '' "
	cQuery += " AND SRA.RA_FILIAL = SRH.RH_FILIAL "
	cQuery += " AND SRA.RA_MAT = SRH.RH_MAT "  
	cQuery += " AND SRA.RA_FILIAL = '" + cFil__ + "' "
	cQuery += " AND SRA.RA_MAT = '" + cMat__ + "' "
	cQuery += " GROUP BY RH_FILIAL, RH_MAT, RH_DATAINI, RH_DATAFIM "
	cQuery += " ORDER BY RH_FILIAL, RH_MAT, RH_DATAINI DESC"
	cQuery := CHANGEQUERY(cQuery)                  
		                                   
	If Select("VRB_1") > 0
		dbSelectArea("VRB_1")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQuery NEW ALIAS "VRB_1" 
		                                                                   
	DBSelectArea("VRB_1") 
	dbGoTop()          
	While !VRB_1->(EOF()) 		
		
		lFez__ := .T.

			dDUltFI := VRB_1->RH_DATAINI
			dDUltFF := VRB_1->RH_DATAFIM
			Exit

		VRB_1->(dbSkip()) 

	EndDo
				
	If Select("VRB_1") > 0 
		dbSelectArea("VRB_1")
	    dbCloseArea()
	EndIf   

Return

Static Function fCarEmp_(aEmp_) 
	//aADd(aEmp_,{"01", "01" })
//Return

//Static Function fCarEmp_x(aEmp_)

Local nPos := 0 

dbSelectArea("SM0")
dbGoTop() 
dbSetOrder(1)
While SM0->(!EOF())

	If SM0->M0_CODIGO == cEmpAnt

		nPos := 0 	
		If (nPos := ASCAN(aEmp_,{|x| x[1] + x[2] == SM0->M0_CODIGO + SM0->M0_CODFIL })) = 0 
			aADd(aEmp_,{SM0->M0_CODIGO, SM0->M0_CODFIL })
		EndIf 

	EndIf                                                     
	
SM0->(dbSkip())
EndDo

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
