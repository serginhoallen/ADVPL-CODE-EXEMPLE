#Include "rwmake.ch"
#Include "topconn.ch"

User Function fAjstSr8()

Local nOpca := 0
Local aRegs	:={},aSays := {},aButtons := {}
Local cCadastro := "Rotina de Ajuste de Dias Pagos - Lancamentos Ausencias"
cPerg := SUBSTR("00CASGHJHK"+SPACE(10),1,10)
                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando os Parametros       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Aadd(aRegs,{cPerg,"01","Comp Atual (MM/AAAA) ?","","","mv_chA","C",006,0,0,"G","","mv_par01",""		 ,"","","","",""		,"","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Afast De             ?","","","mv_chB","D",008,0,0,"G","","mv_par02",""	     ,"","","","",""		,"","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Afast Ate            ?","","","mv_chC","D",008,0,0,"G","","mv_par03",""		 ,"","","","",""		,"","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"04","Ajustar              ?","","","mv_chg","N",001,0,0,"C","","mv_par04","1 - Sim","","","","","2 - Nao" ,"","","","","","","","","","","","","","","","","","",""})

AjustaSx1(aRegs) 
Pergunte(cPerg,.F.)
                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando a tela do Programa |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(aSays,OemToAnsi("Rotina de Ajuste de Dias Pagos - Lancamentos Ausencias") )   

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamando o Programa         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


IF nOpca == 1
		Processa({|lEnd| fGer___(),"Executando Rotina ... "})
Endif

Return( Nil )   

Static Function fGer___()

Local cDescAfa 		:= ""
Local cQuery 		:= ""
Local lFez__   		:= .F.   
Local nDPgs__		:= 0 
Local cArq_			:= "C:\TEMP\AFAST_VERIFICAR.XML"
Local lUpd__		:= mv_par04
Local cSts__		:= ""
Local cUpd__		:= ""
Private dDtaAfa__	:= Substr(AllTrim(mv_par01),3,4) + Substr(AllTrim(mv_par01),1,2) + "01"
Private dDtaDe_	 	:= DtoS(mv_par02)
Private dDtaAte_ 	:= DtoS(mv_par03)
Private oExcel 	 	:= FWMSEXCEL():NEW()  

cSts__	:= "SIMULADO"
If lUpd__ == 1
	cSts__	:= "AJUSTADO"
EndIf

If lUpd__ == 1
	FWAlertWarning("Apos a execucao desta correcao *nao sera possivel cancelar.", "ATENCAO")

	If FWAlertYesNo("Deseja seguir com a correcao ?", "Importante")
		cSts__	:= "AJUSTADO"
	Else
		Return
	EndIf
EndIf

If At(".",Alltrim(cArq_)) > 0 
	cArq_ := Substr(cArq_,1,At(".",Alltrim(cArq_))) + "XML"
Else
	cArq_ := AllTrim(cArq_) + ".XML"
EndIF   
fErase(cArq_)

OEXCEL:ADDWORKSHEET	("AFASTAMENTOS_INVALIDOS") 
OEXCEL:ADDTABLE 	("AFASTAMENTOS_INVALIDOS", "AFASTAMENTOS_INVALIDOS")   
OEXCEL:ADDCOLUMN	("AFASTAMENTOS_INVALIDOS", "AFASTAMENTOS_INVALIDOS",'FILIAL'				,1 ,1) 
OEXCEL:ADDCOLUMN	("AFASTAMENTOS_INVALIDOS", "AFASTAMENTOS_INVALIDOS",'MATRICULA'				,1 ,1)
OEXCEL:ADDCOLUMN	("AFASTAMENTOS_INVALIDOS", "AFASTAMENTOS_INVALIDOS",'NOME'					,1 ,1)  
OEXCEL:ADDCOLUMN	("AFASTAMENTOS_INVALIDOS", "AFASTAMENTOS_INVALIDOS",'DATA INCLUSAO SR8'		,1 ,1)  
OEXCEL:ADDCOLUMN	("AFASTAMENTOS_INVALIDOS", "AFASTAMENTOS_INVALIDOS",'COD TP AFAST'			,1 ,1)  
OEXCEL:ADDCOLUMN	("AFASTAMENTOS_INVALIDOS", "AFASTAMENTOS_INVALIDOS",'TIPO AFASTAMENTO'		,1 ,1)  
OEXCEL:ADDCOLUMN	("AFASTAMENTOS_INVALIDOS", "AFASTAMENTOS_INVALIDOS",'DTA INICIO AFAST'		,1 ,1)
OEXCEL:ADDCOLUMN	("AFASTAMENTOS_INVALIDOS", "AFASTAMENTOS_INVALIDOS",'DTA FIM AFAST'			,1 ,1)
OEXCEL:ADDCOLUMN	("AFASTAMENTOS_INVALIDOS", "AFASTAMENTOS_INVALIDOS",'DIAS PAGOS'			,1 ,1)
OEXCEL:ADDCOLUMN	("AFASTAMENTOS_INVALIDOS", "AFASTAMENTOS_INVALIDOS",'DIAS PAGOS AJUSTADOS'	,1 ,1)
OEXCEL:ADDCOLUMN	("AFASTAMENTOS_INVALIDOS", "AFASTAMENTOS_INVALIDOS",'STATUS'				,1 ,1)
	
	cQuery := ""
	cQuery := "	SELECT RA_FILIAL, RA_MAT, RA_NOME, R8_DATA, R8_TIPOAFA, R8_DATAINI, R8_DATAFIM, R8_DPAGOS FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SR8") + " B "
	cQuery += "	WHERE 1 = 1 "
	cQuery += "AND A.D_E_L_E_T_ <> '*' "
	cQuery += "AND B.D_E_L_E_T_ <> '*' "
	cQuery += "AND A.RA_FILIAL = B.R8_FILIAL "
	cQuery += "AND A.RA_MAT = B.R8_MAT "
	cQuery += "AND A.RA_DEMISSA = '' "
	cQuery += "AND B.R8_DATA >= '" + dDtaDe_ + "' AND B.R8_DATA <= '" + dDtaAte_ + "' "
	cQuery += "AND B.R8_DATAINI >= '" + dDtaDe_ + "' AND B.R8_DATAINI <= '" + dDtaAte_ + "' "
	cQuery += "AND B.R8_DATAFIM >= '" + dDtaAfa__ + "' " 
	cQuery += "AND B.R8_DPAGOS = 0 "
	cQuery += "ORDER BY RA_FILIAL, RA_MAT "
	cQuery := CHANGEQUERY(cQuery) 
	           
	If Select("SRANEW") > 0
	   SRANew->(DbCloseArea())
	EndIF                    	
	   
	tcQuery cQuery New Alias "SRANEW"
	
	DbSelectArea("SRANEW")      
	While SRANew->(!Eof())		
		lFez__   := .T.   	
		
		nDPgs__		:= 0 
		nDPgs__		:= (DateDiffDay(StoD(SRANew->R8_DATAINI),StoD(dDtaAfa__)-1)) + 1

		cDescAfa := ""
		cDescAfa := ALLTRIM(UPPER(getAdvFVal("RCM","RCM_DESCRI",xFilial("RCM")+SRANew->R8_TIPOAFA,1,"AFASTAMENTO NAO ENCONTRADO")))

		

		oExcel:ADDROW ("AFASTAMENTOS_INVALIDOS", "AFASTAMENTOS_INVALIDOS",{	SRANew->RA_FILIAL,;
																			SRANew->RA_MAT,;
																			SRANew->RA_NOME,;
																			StoD(SRANew->R8_DATA),;
																			SRANew->R8_TIPOAFA,;
																			cDescAfa,;
																			StoD(SRANew->R8_DATAINI),;
																			Stod(SRANew->R8_DATAFIM),;
																			SRANew->R8_DPAGOS,;
																			nDPgs__,;
																			cSts__})	
		If lUpd__ == 1
			cUpd__	:= ""
			cUpd__	:= "UPDATE " + RETSQLNAME("SR8") + " "
			cUpd__	+= "SET R8_DPAGOS = " + Str(nDPgs__)  + ", "
			cUpd__	+= "R8_SDPAGAR = (R8_SDPAGAR - " + Str(nDPgs__)  + ") "
			cUpd__	+= "WHERE 1 = 1 "
			cUpd__	+= "AND R8_FILIAL = '" + SRANew->RA_FILIAL + "' "
			cUpd__	+= "AND R8_MAT = '" + SRANew->RA_MAT + "' "
			cUpd__	+= "AND R8_DATA = '" + SRANew->R8_DATA + "' "
			cUpd__	+= "AND R8_TIPOAFA = '" + SRANew->R8_TIPOAFA + "' "
			cUpd__	+= "AND R8_DATAINI = '" + SRANew->R8_DATAINI + "' "
			cUpd__	+= "AND R8_DPAGOS = 0 "
			TcSqlExec(cUpd__)
		EndIf

  	SRANew->(dbSkip()) 
EndDo

If Select("SRANew") > 0 
	dbSelectArea("SRANew")
    dbCloseArea()
EndIf

If lFez__	

	Aviso("Feito!","Arquivo Gerado no Diretorio C:\TEMP\",{"OK"}) 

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
