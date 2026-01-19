#INCLUDE "RWMAKE.CH"         
#INCLUDE "TOPCONN.CH"

USER FUNCTION ScdSPK(aParam)

Private _lJob 		:= .f.
Private _cEmp 		:= ""
Private _cFil 		:= ""
Private cDscEmp_	:= ""

If aParam == Nil
	_lJob := .F.
Else
	_lJob := aParam[1]
	_cEmp := aParam[2]
	_cFil := aParam[3]
EndIf

If _cEmp == "02"
	cDscEmp_ := "konecta"
Else
	cDscEmp_ := "comdata"
EndIf

//SETANDO O AMBIENTE GPE NA EMPRESA PASSADA NO PARAMETRO DO SCHEDULE
RpcSetEnv(_cEmp, _cFil,, 'GPE' ) 
IArqSPK()
	
Return

Static Function IArqSPK() 

Local nRet     
Local cPathArq 			:= ""
Local __cEDILinTxt 		:= ""
Local aArqTxt			:= {}
Private __cTXT  		:= ""
Private aDados__		:= {}
Private aLog__ 			:= {} 
Private cTip_  			:= ""	 
Private nLinha			:= 0 
Private cErro 			:= ""  
Private lLog_			:= .F.  
Private dDta__			:= DtoS(dDataBase)    
Private aArq__			:= {}
Private cFil_			:= "" 
Private cMat_			:= ""
Private dDtaPgt_		:= CTOD("//") 
Private cCodAbo	 		:= ""      					                  	       	
Private nQtd_			:= 0 
Private cCc_			:= ""
Private cCodEve			:= ""
	
//cPathArq := "C:\TEMP\" + cDscEmp_ + "_abonos.txt"
cPathArq := "\system\integracao\in\" + cDscEmp_ + "_abonos.txt"
	
If !File(cPathArq)
	Help(" ",1,"A210NOPEN")
	Return
Endif
	
If nRet = 2   // 1 = SIM 2 = NAO
	Return Nil
EndIF
	
FT_FUSE(cPathArq) 
ProcRegua(FT_FLASTREC()) 
FT_FGOTOP() 

While !FT_FEOF()
	
		IncProc()
		__cEDILinTxt 	:= ""
		aArqTxt			:= {}
		__cEDILinTxt 	:= FT_FREADLN()											
		
		If !Empty(AllTrim(__cEDILinTxt))
			//aAdD(aArq__,{Separa(__cEDILinTxt,";")}) 
			
			aArqTxt := Separa(__cEDILinTxt , ';' ) 
			If Len(aArqTxt) == 9 
				aAdD(aArq__,{aArqTxt[1], aArqTxt[2], aArqTxt[3], aArqTxt[4], aArqTxt[5], aArqTxt[6], aArqTxt[7], aArqTxt[8], aArqTxt[9] })
			EndIf
		EndIf

	FT_FSKIP()   
EndDo
FT_FUSE()
	
ProcRegua(Reccount())

If Len(aArq__) > 0
	fCarSPK_()		
Else	
	ConOut("Rotina nao executada, deve ser revisto o layout do arquivo !")
	Return
EndIf
	
IF Len(aDados__) > 0 
	aSort(aDados__,,,{ |x,y| x[1] < y[1] })
	fGrvDados__() 	
	ConOut("Concluido","Processo concluido !")
EndIf

If len(aLog__) > 0 
	fImpLog_()
EndIf   

Return

Static Function fCarSPK_()   

Local xxx := 0

For xxx := 1 To Len(aArq__)

		cErro 		:= ""
		lLog_  		:= .F.   
		cFil_		:= "" 
		cMat_		:= ""
		dDtaPgt_	:= CTOD("//") 
		cCodAbo	 	:= ""      					                  	       	
		nQtd_		:= 0 
		cCc_		:= ""
		cCodEve		:= ""
		
		cFil_		:= AllTrim(aArq__[xxx,1])
		cMat_		:= Strzero(Val(AllTrim(aArq__[xxx,2])),6)
		dDtaPgt_	:= CTOD(AllTrim(aArq__[xxx,4]))
		cCodAbo		:= AllTrim(aArq__[xxx,5])
		nQtd_		:= Val(AllTrim(aArq__[xxx,8]))
		cCc_		:= ""  	
		cCodEve		:= AllTrim(aArq__[xxx,9])
		 	
	   	nLinha ++
		fVerSRA_()
		fValidObrg_()
		If lLog_
			aAdd(aLog__,{cFil_,cMat_,DtoC(dDtaPgt_),cCodAbo,cErro})
		Else
		   aAdd(aDados__,{ STRTRAN(cFil_,";",""), STRTRAN(cMat_,";",""), dDtaPgt_, STRTRAN(cCodAbo,";",""), nQtd_, STRTRAN(cCc_,";",""), STRTRAN(cCodEve,";","") } )
		ENDIF

Next

Return

Static Function fValidObrg_()

	If  Empty(cFil_) 
		cErro += "Registro sem FILIAL. Linha-> '" + AllTrim(Str(nLinha)) + "' " 
		lLog_  		:= .T.   
	EndIf
	If Empty(cMat_)
		cErro += "Registro sem MATRICULA. Linha-> '" + AllTrim(Str(nLinha)) + "' "
		lLog_  		:= .T. 
	EndIf	
	If Empty(dDtaPgt_)
		cErro += "Registro sem DATA DE PAGAMENTO. Linha-> '" + AllTrim(Str(nLinha)) + "' "
		lLog_  		:= .T. 		
	EndIf
	If Empty(cCc_)
		cErro += "Registro sem CENTRO DE CUSTO. Linha-> '" + AllTrim(Str(nLinha)) + "' "
		lLog_  		:= .T. 		
	EndIf 
	If Empty(cCodEve)
		cErro += "Registro sem CODIGO DE EVENTO. Linha-> '" + AllTrim(Str(nLinha)) + "' "
		lLog_  		:= .T. 		
	EndIf  
	If Empty(cCodAbo)
		cErro += "Registro sem CODIGO DE ABONO. Linha-> '" + AllTrim(Str(nLinha)) + "' "
		lLog_  		:= .T. 		
	EndIf	
	If nQtd_ <= 0 
		cErro += "Registro sem QUANTIDADE DE HORAS. Linha-> '" + AllTrim(Str(nLinha)) + "' "
		lLog_  		:= .T. 		
	EndIf

	//VALIDANDO SE EXISTE O ABONO NA TABELA
	If !lLog_
		fVldSP6()
	EndIf

Return

STATIC FUNCTION FGRVDADOS__()   

	Local cUpd_  := ""
	Local x := 0 
	
	DBSELECTAREA("SPK")
	DBSETORDER(2)
	DBGOTOP()
	FOR x := 1 TO LEN(aDados__)
		IF !(SPK->(DBSEEK(aDados__[x,1] + aDados__[x,2] + ALLTRIM(DtoS(aDados__[x,3])) + aDados__[x,7] ))     )
			SPK->(RECLOCK("SPK",.T.))
			aAdd(aLog__,{STRTRAN( aDados__[x,1], ";", ""),STRTRAN( aDados__[x,2], ";", ""),aDados__[x,3],STRTRAN( aDados__[x,4], ";", ""),"Importacao OK !"})
		Else
			SPK->(RECLOCK("SPK",.F.))
			aAdd(aLog__,{STRTRAN( aDados__[x,1], ";", ""),STRTRAN( aDados__[x,2], ";", ""),aDados__[x,3],STRTRAN( aDados__[x,4], ";", ""),"Registro retificado !"})
		ENDIF
			
			SPK->PK_FILIAL	:= STRTRAN( aDados__[x,1], ";", "")
			SPK->PK_MAT		:= STRTRAN( aDados__[x,2], ";", "")
			SPK->PK_DATA	:= aDados__[x,3]
			SPK->PK_CODABO	:= STRTRAN( aDados__[x,4], ";", "")
			SPK->PK_HRSABO	:= aDados__[x,5]
			SPK->PK_HORINI	:= 0
			SPK->PK_HORFIM	:= 0
			SPK->PK_CODEVE	:= STRTRAN( aDados__[x,7] , ";", "")
			SPK->PK_CC		:= STRTRAN( aDados__[x,6] , ";", "")
			SPK->PK_FLAG	:= "I"	
    
		SPK->(MSUNLOCK()) 
			
		cUpd_ := "UPDATE " + RETSQLNAME("SPC") + " SET PC_ABONO = '" + AllTrim(aDados__[x,4]) + "' , PC_QTABONO = " +  AllTrim(Str(aDados__[x,5])) 
		cUpd_ += " WHERE PC_ABONO = ' ' AND PC_FILIAL = '" +  AllTrim(aDados__[x,1])  + "' AND PC_MAT  = '" + AllTrim(aDados__[x,2]) + "' AND PC_DATA 	= '" + allTrim(DTOS(aDados__[x,3])) + "' AND PC_PD = '" + AllTrim(aDados__[x,7]) + "' AND D_E_L_E_T_ = ' ' "
		TCSQLEXEC(cUpd_)
		
	NEXT
//MSGALERT(cUpd_)
RETURN

STATIC FUNCTION FVERSRA_()

	dbSelectArea("SRA")
	dbSetOrder(1)
	dbGoTop()
	If !dbSeek(cFil_+ cMat_)
		lLog_ := .T.
		cErro += "Filial + Matricula nao encontrado no Cadastro de Funcionarios. Linha-> '" + AllTrim(Str(nLinha)) + "' " "
	Else
		cCc_  := SRA->RA_CC
	EndIf 
	SRA->(dbCloseArea())

Return                    

Static Function fImpLog_()

Local x 		:= 0 
Local cPatArq 	:= ""
Local cTxt__	:= ""

//cPatArq := "C:\TEMP\" + cDscEmp_ + "_log_abono.txt"
cPatArq := "\system\integracao\in\" + cDscEmp_ + "_log_abono.txt"
fErase(cPatArq)

nHandle	:= FCREATE(cPatArq)
IF Ferror() # 0 .AND. nHandle = -1
	cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
	ConOut(cMsg) 
	Return
EndIF

	If Len(aLog__) > 0              
		
		For x := 1 To Len(aLog__)
			cTxt__	:= ""
			cTxt__	:= (aLog__[x,1] + ";" + aLog__[x,2] + ";" + DtoC(aLog__[x,3]) + ";" + aLog__[x,5])
		    fWrite(nHandle,cTxt__+Chr(13)+chr(10))
		Next x
		
	EndIf

FClose(nHandle)
RETURN

Static Function fVldSP6()

	Local cQry 	:= ""
	Local cTn__	:= ""

	cQry := ""
	cQry += " SELECT * FROM " + RETSQLNAME("SP6")
	cQry += " WHERE D_E_L_E_T_ <> '*' "
	cQry += " AND P6_CODIGO = '" + cCodAbo + "' "
	cQry := CHANGEQUERY(cQry) 
	           
	If Select("SRXXX") > 0
	   SRXXX->(DbCloseArea())
	EndIF                    	
	   
	tcQuery cQry New Alias "SRXXX"
	
	DbSelectArea("SRXXX")      
	While SRXXX->(!Eof())          
	    	cTn__ := "S"
	    SRXXX->(DbSkip())
	EndDO()
	   
	If Select("SRXXX") > 0
	   SRXXX->(DbCloseArea())
	EndIF  

	If cTn__ <> "S"
		lLog_ := .T. 	
		cErro += "CODIGO DE ABONO nao existe. Linha-> '" + AllTrim(Str(nLinha)) + "' "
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
