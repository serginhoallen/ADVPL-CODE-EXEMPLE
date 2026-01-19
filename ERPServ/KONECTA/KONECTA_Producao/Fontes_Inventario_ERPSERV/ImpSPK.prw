#INCLUDE "RWMAKE.CH"         
#INCLUDE "TOPCONN.CH"

USER FUNCTION IMPSPK(aParam)

Local nOpca := 0
Local aRegs	:={}
Local cPerg := Substr("EXIMPSPK" + Space(10),1,10)
Local aSays:={ }, aButtons:= { }
Private lAbortPrint := .F.
Private cFilSRA   := ""
	
cCadastro := OemToAnsi("Importar Abonos - Coletivos") 
	
Aadd(aRegs,{cPerg,"01","Nome Arquivo?","","","mv_ch1","C",050,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
AjustaSx1(aRegs) 	 	
Pergunte(cPerg,.F.)   
	   
AADD(aSays,OemToAnsi("Importar Abonos - Coletivos" ) ) 		
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa({|lEnd| ImpArqSPK(),"Geracao"})
Endif
	
Return Nil

Static Function ImpArqSPK() 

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
	
cPathArq := AllTrim(mv_par01) 	
	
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
	Alert("Rotina nao executada, deve ser revisto o layout do arquivo !")
	Return
EndIf
	
If len(aLog__) > 0 
	fImpLog_()
EndIf   
	
IF Len(aDados__) > 0 
	aSort(aDados__,,,{ |x,y| x[1] < y[1] })
	fGrvDados__() 	
	Aviso("Concluido","Processo concluido !",{"Ok"})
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
		Else
			SPK->(RECLOCK("SPK",.F.))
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
	cDesc1  := 'Log de Importacao dos Atestados' 
	cDesc2  := ''
	cDesc3  := ''
	cString := 'SX1'
	aOrd    := {}
	aReturn  := { 'Zebrado',1,'Administra‡„o',1,2,1,'',1 }
	NomeProg := "LOGSPK"
	At_Prg   := "LOGSPK"
	nLastKey := 0
	nTamanho := "M"
	Li       := 0
	ContFl   := 1  
	
	cTit := 'Log dos Registros'
	wCabec0 := 1
	wCabec1 := ' '
	
	WnRel  :="LOGSPK" 
	WnRel  :=SetPrint(cString,WnRel,,cTit,cDesc1,cDesc2,cDesc3,.F.,aOrd)
	
	Titulo := 'Log dos Registros'
	
	If nLastKey == 27
	   Return Nil
	Endif
	
	SetDefault(aReturn,cString)
	
	If nLastKey == 27
	   Return Nil
	Endif
	
	RptStatus({|| IMP_REL1() })
	
	STATIC Function IMP_REL1()
	
	Local x := 0 

	SetRegua(Len(aLog__))
	
	If Len(aLog__) > 0              
		
		Impr('                                                               REGISTROS DE LOGS                                      ' )
		Impr('')	
		IMPR(REPLICATE('-',132))  
		Impr('Filial   MAT      DATA          ERRO ' )
		IMPR(REPLICATE('-',132))  
	
		For x := 1 To Len(aLog__)
		     Impr(aLog__[x,1] + Space(05) + aLog__[x,2] + Space(05) + aLog__[x,3] + Space(05) + aLog__[x,5])	
		Next x
		Impr("","P")
	EndIf
	                                                                                                
	Impr('')
	Impr('Total de Logs: ' + Transform(Len(aLog__), '999999') )
	Impr('')
	IMPR(REPLICATE('-',132))                                                                                                  
	Set Device To Screen	
	If aReturn[5] == 1
		Set Printer To
		dbCommitAll()
		OurSpool(WnRel)
	Endif	
	MS_Flush()
RETURN NIL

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
