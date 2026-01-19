#INCLUDE "RWMAKE.CH"         
#INCLUDE "TOPCONN.CH"

USER FUNCTION IMPSRF(aParam)

Local nOpca := 0
Local aRegs	:={}
Local cPerg := Substr("EXIMPSPK" + Space(10),1,10)
Local aSays:={ }, aButtons:= { }
Private lAbortPrint := .F.
Private cFilSRA   := ""
	
cCadastro := OemToAnsi("Importar Programacao de Ferias") 
	
Aadd(aRegs,{cPerg,"01","Nome Arquivo?","","","mv_ch1","C",050,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
AjustaSx1(aRegs) 	 	
Pergunte(cPerg,.F.)   
	   
AADD(aSays,OemToAnsi("Importar Programacao de Ferias" ) ) 		
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa({|lEnd| ImpArqSrf(),"Geracao"})
Endif
	
Return Nil

Static Function ImpArqSrf() 

Local nRet     
Local __cEDILinTxt 		:= ""
Private __cTXT  		:= ""
Private aDados__		:= {}
Private aLog__ 			:= {} 
Private cTip_  			:= ""	 
Private nLinha			:= 0 
Private cErro 			:= ""  
Private lNew__			:= .F.
Private lLog_			:= .F.      
Private aArq__			:= {}
Private cFil_			:= ""
Private cMat_			:= ""
Private dDtaProg_		:= ""
Private dDtaBIni_       := ""
Private nQtdF_			:= 0
Private nQtdA_			:= 0
Private cAdi13			:= ""
Private cPathArq 		:= ""
	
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
		__cEDILinTxt := ""
		__cEDILinTxt := FT_FREADLN()											
		
		If !Empty(AllTrim(__cEDILinTxt))
			aAdD(aArq__,{Separa(__cEDILinTxt,";")}) 
		EndIf

	FT_FSKIP()   
EndDo
FT_FUSE()
	
ProcRegua(Reccount())
							   
fCarSRF_()		
	
If len(aLog__) > 0 
	fImpLog_()
	fGerRet()
EndIf   
	
IF Len(aDados__) > 0 
	aSort(aDados__,,,{ |x,y| x[1] < y[1] })
	fGrvDados__() 	
	MsgAlert("Processo concluido !")
EndIf

Return

Static Function fCarSRF_()   

Local xxx := 0

For xxx := 1 To Len(aArq__)

		cErro 		:= ""
		lLog_  		:= .F.   
		cFil_		:= ""
		cMat_		:= ""
		dDtaProg_	:= ""
		dDtaBIni_   := ""
		nQtdF_		:= 0
		nQtdA_		:= 0
		cAdi13		:= ""
		
		cFil_		:= Strzero(Val(AllTrim(aArq__[xxx,1,1])),2)
		cMat_		:= Strzero(Val(AllTrim(aArq__[xxx,1,2])),6)
		dDtaProg_	:= CTOD(AllTrim(aArq__[xxx,1,3]))
		nQtdF_		:= Val(AllTrim(aArq__[xxx,1,4]))
		nQtdA_		:= Val(AllTrim(aArq__[xxx,1,5]))
		cAdi13		:= AllTrim(aArq__[xxx,1,6])
		dDtaBIni_	:= CTOD(AllTrim(aArq__[xxx,1,7]))
		 	
	   	nLinha ++
		fVerSRA_()
		fValidObrg_()
		If lLog_
			aAdd(aLog__,{cFil_,cMat_,dDtaProg_,nQtdF_,nQtdA_,cAdi13,dDtaBIni_,cErro})
		Else
		   aAdd(aDados__,{cFil_,cMat_,dDtaProg_,nQtdF_,nQtdA_,cAdi13,dDtaBIni_} )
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
	If Empty(dDtaProg_)
		cErro += "Registro sem DATA DE PROGRAMACAO. Linha-> '" + AllTrim(Str(nLinha)) + "' "
		lLog_  		:= .T. 		
	EndIf
	If Empty(dDtaBIni_)
		cErro += "Registro sem DATA BASE INICIAL. Linha-> '" + AllTrim(Str(nLinha)) + "' "
		lLog_  		:= .T. 		
	EndIf
	If nQtdF_ == 0
		cErro += "Registro sem DIAS DE FERIAS. Linha-> '" + AllTrim(Str(nLinha)) + "' "
		lLog_  		:= .T. 		
	EndIf 
	If Empty(cAdi13)
		cErro += "Registro sem OPCAO DE ADIANT DO 13 SALARIO. Linha-> '" + AllTrim(Str(nLinha)) + "' "
		lLog_  		:= .T. 		
	EndIf  
Return

STATIC FUNCTION FGRVDADOS__()   

	Local cUpd_  := ""
	Local nP13_	 := 0
	
	FOR x := 1 TO LEN(aDados__)

		cUpd_  := ""
		nP13_  := 0 

		If AllTrim(aDados__[x,6]) == "S"
			nP13_ := 50
		EndIf

		//ESTE UPDATE SERA EXECUTADO SOMENTE QUANDO HOUVER NENHUMA PROGRAMACAO ANTERIOR
		cUpd_ := "UPDATE " + RETSQLNAME("SRF") + " SET "
		cUpd_ += "RF_DATINI2 = '" +  DTOS(aDados__[x,3])  + "', "
		cUpd_ += "RF_DFEPRO2 = " + AllTrim(Str(aDados__[x,4])) + ", "
		cUpd_ += "RF_DABPRO2 = " + AllTrim(Str(aDados__[x,5])) + ", "
		cUpd_ += "RF_PERC13S = " + AllTrim(Str(nP13_)) 
		cUpd_ += " WHERE RF_FILIAL	= '" +  aDados__[x,1]  + "' AND RF_MAT  = '" + aDados__[x,2] + "' AND RF_DATABAS = '" + DTOS(aDados__[x,7]) + "' AND RF_DATAINI <> '' AND RF_DATINI2 = '' AND D_E_L_E_T_ <> '*' " 
		TCSQLEXEC(cUpd_)

		//ESTE UPDATE SERA EXECUTADO SOMENTE QUANDO NAO HOUVER NENHUMA PROGRAMACAO ANTERIOR
		cUpd_ := "UPDATE " + RETSQLNAME("SRF") + " SET "
		cUpd_ += "RF_DATAINI = '" +  DTOS(aDados__[x,3])  + "', "
		cUpd_ += "RF_DFEPRO1 = " + AllTrim(Str(aDados__[x,4])) + ", "
		cUpd_ += "RF_DABPRO1 = " + AllTrim(Str(aDados__[x,5])) + ", "
		cUpd_ += "RF_PERC13S = " + AllTrim(Str(nP13_)) 
		cUpd_ += " WHERE RF_FILIAL	= '" +  aDados__[x,1]  + "' AND RF_MAT  = '" + aDados__[x,2] + "' AND RF_DATABAS = '" + DTOS(aDados__[x,7]) + "' AND RF_DATAINI = '' AND D_E_L_E_T_ <> '*' " 
		TCSQLEXEC(cUpd_)
	
	Next


RETURN

STATIC FUNCTION FVERSRA_()

	dbSelectArea("SRA")
	dbSetOrder(1)
	dbGoTop()
	If !dbSeek(cFil_+ cMat_)
		lLog_ := .T.
		cErro += "Filial + Matricula nao encontrado no Cadastro de Funcionarios. Linha-> '" + AllTrim(Str(nLinha)) + "' " "
	EndIf 
	dbCloseArea("SRA")

Return                    

Static Function fImpLog_()
	cDesc1  := 'Log de Importacao das Programacoes de Ferias' 
	cDesc2  := ''
	cDesc3  := ''
	cString := 'SX1'
	aOrd    := {}
	aReturn  := { 'Zebrado',1,'Administra‡„o',1,2,1,'',1 }
	NomeProg := "LOGSRF"
	At_Prg   := "LOGSRF"
	nLastKey := 0
	nTamanho := "M"
	Li       := 0
	ContFl   := 1  
	
	cTit := 'Log dos Registros'
	wCabec0 := 1
	wCabec1 := ' '
	
	WnRel  :="LOGSRF" 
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
	
	SetRegua(Len(aLog__))
	
	If Len(aLog__) > 0              
		
		Impr('                                                               REGISTROS DE LOGS                                      ' )
		Impr('')	
		IMPR(REPLICATE('-',132))  
		Impr('Filial   MAT      ERRO ' )
		IMPR(REPLICATE('-',132))  
	
		For x := 1 To Len(aLog__)
		     Impr(aLog__[x,1] + Space(05) + aLog__[x,2] + Space(05) + aLog__[x,8])	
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

Static Function fGerRet()

Local nRet 		:= 0 
Local cAqRet__  := Substr(cPathArq,1,At(".",Alltrim(cPathArq))-1) + "_RETORNO.TXT"

    
If File(cAqRet__)
	nRet:= Aviso("Atencao","Arquivo ja existe, continua ?",{"SIM","NAO"})
EndIf 
	
If nRet = 2
	Return Nil
EndIF
                  
nHandle	:= FCREATE(cAqRet__)

IF Ferror() # 0 .AND. nHandle = -1
	cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
	Aviso( "Atencao", cMsg, { "OK" } ) 
    Return
EndIF

aSort(aLog__,,,{ |x,y| x[1] < y[1] })  

For x := 1 To Len(aLog__)
	Fwrite(nHandle,aLog__[x,1]+";"+aLog__[x,2]+";"+DtoC(aLog__[x,3])+";"+AllTrim(Str(aLog__[x,4]))+";"+AllTrim(Str(aLog__[x,5]))+";"+aLog__[x,6]+";"+DtoC(aLog__[x,7])+";"+aLog__[x,8]+CHR(13)+CHR(10))
Next

Fclose(nHandle)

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
