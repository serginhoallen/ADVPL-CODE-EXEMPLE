#INCLUDE "RWMAKE.CH" 

USER FUNCTION fImpReemb_() 

Local nOpca := 0
Local aRegs	:={}
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Private lAbortPrint := .F.

cCadastro := OemToAnsi("Importacao de Planilha CSV - Reembolso Benefícios")
cPerg     := Substr("3IMPREEMBX"+Space(10),1,10)

Aadd(aRegs,{cPerg,"01","Arquivo       ?","","","mv_cha","C",030,0,0,"G",""			,"mv_par01"	,""				,"","","","",""			,"","","","",""		,"","","",""}) 
Aadd(aRegs,{cPerg,"02","Beneficio     ?","","","mv_chb","N",001,0,0,"C",""			,"mv_par02"	,"1 - VR"		,"","","","","2 - VT"	,"","","","",""		,"","","",""}) 
aAdd(aRegs,{cPerg,"03","Numero Semana ?","","","mv_chc","C",002,0,0,"G",""			,"mv_par03"	,""				,"","","","",""			,"","","","",""		,"","","",""}) 
aAdd(aRegs,{cPerg,"04","Numero Lote   ?","","","mv_chd","C",005,0,0,"G",""			,"mv_par04"	,""				,"","","","",""			,"","","","",""		,"","","",""}) 

AjustaSx1(aRegs) 	 	
Pergunte(cPerg,.F.)   

AADD(aSays,OemToAnsi("Este programa efetua importacao de arquivo CSV referente a Reembolso de Beneficios"))
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

IF nOpca == 1
	Processa({|lEnd| IrlProc__(),"Importando..."})
Endif

Return( Nil )

Static Function IrlProc__()

Private cArqAtu	 		:= alltrim(mv_par01)
Private lTpPrc_			:= AllTrim(Str(mv_par02))  
Private nNSem__ 	    := alltrim(mv_par03)
Private nNLot__ 	    := alltrim(mv_par04)
Private __cEDILinTxt	:= ""
Private aArqTxt			:= {}  
Private aGrv__			:= {} 
Private aLogx_			:= {} 
Private cChv__			:= ""  
Private cFilt__			:= ""
pRIVATE cFil_			:= ""
Private cMat_			:= ""
Private lFaz__			:= ""
Private cAqRet__  		:= "C:\TEMP\LOG_REEMBOLSO.TXT" 

If ! File(cArqAtu)
	Help(" ",1,"A210NOPEN")
	Return
Endif

FT_FUSE(cArqAtu) // Abre o arquivo Texto
ProcRegua(FT_FLASTREC())
FT_FGOTOP() // Posiciona no inicio do arquivo texto
Private aFunc := {}

While !FT_FEOF()
	
	IncProc()
	
	//-- Verifica se a linha atual esta vazia
	If Empty(AllTrim(FT_FREADLN()))
		FT_FSKIP()//Caso a linha esteja vazia - pula para a proxima
		Loop
	EndIf
	
	aArqTxt := {}
	
	__cEDILinTxt 	:= FT_FREADLN()
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,";;","; ;"))
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,";;","; ;"))
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,";;","; ;"))
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,";;","; ;"))
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,";;","; ;"))
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,",","."))
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,":","."))
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,"-",""))
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,"%",""))

	If Len(AllTrim(__cEDILinTxt)) > 0
		
		aArqTxt := Separa(__cEDILinTxt , ';' ) 	
		
		If Len(aArqTxt) >= 14    
		                                     
			//GRAVA SOMENTE AS INFORMACOES QUE SAO REFERENTE A EMPRESA LOGADA
			If Strzero(Val(AllTrim(aArqTxt[1])),2) == cEmpAnt
			                                    
				If lTpPrc_ == AllTrim(aArqTxt[4])
			
					aADd(aGrv__,{AllTrim(aArqTxt[1]),;
								 StrZero(Val(aArqTxt[2]),2),;
								 StrZero(Val(aArqTxt[3]),6),;
								 AllTrim(aArqTxt[4]),;
								 AllTrim(aArqTxt[5]),;
								 AllTrim(aArqTxt[6]),;
								 AllTrim(aArqTxt[7]),;
								 Val(AllTrim(aArqTxt[8])),;
								 Val(AllTrim(aArqTxt[9])),;
								 Val(AllTrim(aArqTxt[10])),;
								 CtoD(AllTrim(aArqTxt[11])),;
								 AllTrim(aArqTxt[12]),;      
								 CtoD(AllTrim(aArqTxt[13])),;
								 CtoD(AllTrim(aArqTxt[14])),;
								 Space(01) })
				
				Else
					Alert("Tipo de Beneficio selecionado esta digervente do arquivo !")
					Return		
				EndIf   
			Else
				Alert("Empresa selecionada esta digervente do arquivo !")
				Return		
			EndIf 

		else
			Alert("Layout do arquivo invalido !")
			Return	
		EndIf
		
	EndIf
	
	FT_FSKIP()   // Pula de linha
EndDo
FT_FUSE()    // Fecha o arquivo texto

ProcRegua(Len(aGrv__))

If Len(aGrv__) > 0 
	If lTpPrc_ == "1" //VR
		fGrvSZ4_()
	Else
		fGrvSZ3_()
	EndIf
	fGrLogx()
	cMsg := "Rotina executada com sucesso !"
	Aviso( "Atencao", cMsg, { "OK" } ) 
EndIf

Return      

Static Function fGrvSZ4_()

Local nxn		:= 0  

dbSelectArea("SZ4")
dbSetorder(1)  //FILIAL + MATRICULA + COMPETENCIA + TIPO CALCULO + SEMANA + LOTE
dbGoTop()

For nxn := 1 To Len(aGrv__) 

		cFil_ := ""
		cMat_ := ""
		lFaz__:= ""
		cFil_ := AllTrim(aGrv__[nxn,2])
		cMat_ := AllTrim(aGrv__[nxn,3])
		FVERSRA_()
	
		If lFaz__ == "S"

			If SZ4->(!dbSeek(AllTrim(aGrv__[nxn,2]) + AllTrim(aGrv__[nxn,3]) + AllTrim(aGrv__[nxn,12]) + "3" + nNSem__ + nNLot__))
				RecLock("SZ4",.T.)
			Else
				RecLock("SZ4",.F.)
			EndIf                 
			
				SZ4->Z4_FILIAL 		:= AllTrim(aGrv__[nxn,2])
				SZ4->Z4_MAT    		:= AllTrim(aGrv__[nxn,3])
				SZ4->Z4_CC     		:= AllTrim(aGrv__[nxn,5])
				SZ4->Z4_COD    		:= AllTrim(aGrv__[nxn,6])
				SZ4->Z4_DESC   		:= AllTrim(aGrv__[nxn,7])
				SZ4->Z4_QTD    		:= aGrv__[nxn,8]
				SZ4->Z4_VALUNIT		:= aGrv__[nxn,9]
				SZ4->Z4_VALTOT 		:= aGrv__[nxn,10]
				SZ4->Z4_DATARQ 		:= aGrv__[nxn,11]
				SZ4->Z4_MESANO 		:= AllTrim(aGrv__[nxn,12])
				SZ4->Z4_TIPO   		:= "3"
				SZ4->Z4_UTILDE 		:= aGrv__[nxn,13]
				SZ4->Z4_UTILATE		:= aGrv__[nxn,14]
				SZ4->Z4_SEMANA		:= nNSem__
				SZ4->Z4_NUML		:= nNLot__
				
			SZ4->(MsUnlock())	
			aADd(aLogx_,{cFil_,cMat_,"IMPORTADO COM SUCESSO"})
		else
			aADd(aLogx_,{cFil_,cMat_,"REGISTRO NAO LOCALIZADO"})
		EndIf
	

Next

Return  


Static Function fGrvSZ3_()

Local nxn		:= 0  

dbSelectArea("SZ3")
dbSetorder(1)  //FILIAL + MATRICULA + COMPETENCIA + TIPO CALCULO + SEMANA + LOTE
dbGoTop()

For nxn := 1 To Len(aGrv__) 

		cFil_ := ""
		cMat_ := ""
		lFaz__:= ""
		cFil_ := AllTrim(aGrv__[nxn,2])
		cMat_ := AllTrim(aGrv__[nxn,3]) 
		FVERSRA_()
	
		If lFaz__ == "S"
	
			If SZ3->(!dbSeek(AllTrim(aGrv__[nxn,2]) + AllTrim(aGrv__[nxn,3]) + AllTrim(aGrv__[nxn,12]) + "3" + nNSem__ + nNLot__))
				RecLock("SZ3",.T.)
			Else
				RecLock("SZ3",.F.)
			EndIf                 
			
				SZ3->Z3_FILIAL 		:= AllTrim(aGrv__[nxn,2])
				SZ3->Z3_MAT    		:= AllTrim(aGrv__[nxn,3])
				SZ3->Z3_CC     		:= AllTrim(aGrv__[nxn,5])
				SZ3->Z3_COD    		:= AllTrim(aGrv__[nxn,6])
				SZ3->Z3_DESC   		:= AllTrim(aGrv__[nxn,7])
				SZ3->Z3_QTD    		:= aGrv__[nxn,8]
				SZ3->Z3_VALUNIT		:= aGrv__[nxn,9]
				SZ3->Z3_VALTOT 		:= aGrv__[nxn,10]
				SZ3->Z3_DATARQ 		:= aGrv__[nxn,11]
				SZ3->Z3_MESANO 		:= AllTrim(aGrv__[nxn,12])
				SZ3->Z3_TIPO   		:= "3"
				SZ3->Z3_UTILDE 		:= aGrv__[nxn,13]
				SZ3->Z3_UTILATE		:= aGrv__[nxn,14]
				SZ3->Z3_SEMANA		:= nNSem__
				SZ3->Z3_NUML		:= nNLot__
				
			SZ3->(MsUnlock())	
			aADd(aLogx_,{cFil_,cMat_,"IMPORTADO COM SUCESSO"})
		else
			aADd(aLogx_,{cFil_,cMat_,"REGISTRO NAO LOCALIZADO"})
		EndIf
	

Next

Return  

STATIC FUNCTION FVERSRA_()

	dbSelectArea("SRA")
	dbSetOrder(1)
	dbGoTop()
	If dbSeek(cFil_+ cMat_)
		lFaz__ := "S"
	EndIf 
	SRA->(dbCloseArea())

Return   

STATIC FUNCTION fGrLogx()

Local xnj  := 0 
Local NRET := 0 

If Len(aLogx_) > 0 
    
	If File(cAqRet__)
		nRet:= Aviso("Atencao","Arquivo ja existe, continua ?",{"SIM","NAO"})
	EndIf 
		
	If nRet = 2
		Return Nil
	EndIF
					
	fErase(cAqRet__)
	nHandle	:= FCREATE(cAqRet__)

	IF Ferror() # 0 .AND. nHandle = -1
		cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
		Aviso( "Atencao", cMsg, { "OK" } ) 
		Return
	EndIF

	//Cabecalho do LOG
	Fwrite(nHandle,"FILIAL"+ " ; " + "MATRICULA" + " ; " + "DETALHE DO LOG"  + CHR(13)+CHR(10))

	For xnj := 1 To Len(aLogx_)
		Fwrite(nHandle,aLogx_[xnj,1] + "     ; " + aLogx_[xnj,2] + "    ; " + aLogx_[xnj,3] + CHR(13)+CHR(10))
	Next

	Fclose(nHandle)

EndIf
Return

//* AJUSATNDO GRUPO DE PERGUNTAS *//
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

