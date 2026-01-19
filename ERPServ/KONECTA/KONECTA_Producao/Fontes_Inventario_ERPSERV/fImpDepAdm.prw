#INCLUDE "protheus.ch"   
#INCLUDE "RWMAKE.CH"
#Include "TOPCONN.CH" 

User Function fImpDepAdm()

@ 0,0   TO 160,330 DIALOG oDlg1 TITLE "Integracao/Admissao Dependente"
@ 05,5  TO 050,160  
@ 15,15 SAY "Este programa ira atualizar o cadastro de dependente " // Size 105,13
@ 30,15 SAY "apos conclusao do processo de Admissao.   "  Size 105,13
* 070,020 BMPBUTTON TYPE 05 ACTION Pergunte(cPerg,.t.)
@ 065,060 BMPBUTTON TYPE 1 ACTION Proc__()
@ 065,095 BMPBUTTON TYPE 2 ACTION Close(oDlg1)
ACTIVATE DIALOG oDlg1 CENTERED                                
Return


STATIC FUNCTION Proc__()           

Processa({|| Proc__x()})
Close(oDlg1)
Return
                                                        
Static Function Proc__x()   

Private aFunc_ 	   		:= {}  
Private hij	 			:= 0 
Private __cEDILinTxt 	:= "" 
Private cArqAtu 		:= "C:\TEMP\admissao_dep.TXT"
Private aArqTxt			:= {} 
Private aerro__			:= {}
Private cCpf__			:= ""
Private lCpf__			:= .F.  
Private	lExist__ 		:= .F. 
Private cFil___			:= ""
Private cMat___			:= ""
Private cCodSeq_		:= ""
Private cCpfDep__		:= ""


FT_FUSE(cArqAtu) 
ProcRegua(FT_FLASTREC()) 
FT_FGOTOP() 

While !FT_FEOF()
	
		IncProc()
		  
		__cEDILinTxt 	:= ""
		aArqTxt			:= {}		
		
		__cEDILinTxt 	:= FT_FREADLN()
		__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,";;",";     ;"))
		__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,";;",";     ;"))
		__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,";;",";     ;"))
		__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,":","."))
		__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,",","."))   
		//__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,"/",""))   
		
		If Len(AllTrim(__cEDILinTxt)) > 0
		
			aArqTxt := Separa(__cEDILinTxt , ';' ) 
		
			If Len(aArqTxt) >= 9
				aAdD(aFunc_,{aArqTxt[1],;
							aArqTxt[2],;
							aArqTxt[3],;
							aArqTxt[4],;
							aArqTxt[5],;
							aArqTxt[6],;
							aArqTxt[7],;
							aArqTxt[8],;
							aArqTxt[9],;
							aArqTxt[10],;
							aArqTxt[11],;
							aArqTxt[12],;
							aArqTxt[13],;
							aArqTxt[14],;
							aArqTxt[15],;
							aArqTxt[16],;
							aArqTxt[17],;
							aArqTxt[18]	})

			EndIf

		EndIf

	FT_FSKIP()   
EndDo
FT_FUSE()

If Len(aFunc_) > 0       


dbSelectArea("SRB")
dbGoTop()
dbSetOrder(1)

For hij:= 1 To Len(aFunc_) 

//VALIDANDO CPF
lCpf__  	:= .F.
cCpf__		:= ""      
cFil___		:= ""
cMat___		:= ""  
cCodSeq_	:= ""
cCpfDep__	:= ""
cCpf__		:= AllTrim(aFunc_[HIJ,01])  
cCpfDep__	:= AllTrim(aFunc_[HIJ,09])           		

//CARREGANDO FILIAL MATRICULA - TITULAR
fPsqSra_()

//CARREGANDO A PROX SEQUENCIA
fCrgSeq_()

//VALIDANDO INFORMACAO DO CAMPO SEQUENCIA
If Empty(AllTrim(cCodSeq_))    
	aADd(aErro__,{AllTrim(aFunc_[HIJ,1]),"","","SEQUENCIA DE DEPENDENTE NAO INFORMADA !"}) 
	Loop
EndIf
    
 //SOMENTE GRAVA O NOVO REGISTRO SE OS CODIGOS ESTIVEREM CORRETOS
If lCpf__ .and. !(lExist__)
    
    //FILIAL + CODIGO
	If !SRB->(DbSeek(cFil___ + cMat___ + cCodSeq_))
	 
	   	SRB->(RecLock("SRB",.T.))
	   	
			SRB->RB_FILIAL	:= cFil___
			SRB->RB_MAT		:= cMat___      
			SRB->RB_COD		:= cCodSeq_      
			SRB->RB_NOME	:= AllTrim(aFunc_[HIJ,3])   
			If AllTrim(aFunc_[HIJ,6]) == "C" 
				SRB->RB_TPDEP	:= "01"
			Else
				SRB->RB_TPDEP	:= "03"
			EndIf
	        SRB->RB_DTNASC 	:= CTOD(AllTrim(aFunc_[HIJ,4]))	  
       		SRB->RB_SEXO	:= AllTrim(aFunc_[HIJ,5])    
       		SRB->RB_GRAUPAR	:= AllTrim(aFunc_[HIJ,6])    
       		SRB->RB_TIPIR	:= AllTrim(aFunc_[HIJ,7])    
       		SRB->RB_TIPSF	:= AllTrim(aFunc_[HIJ,8])    
       		SRB->RB_CIC		:= AllTrim(aFunc_[HIJ,9])           		
       		SRB->RB_XMAE	:= AllTrim(aFunc_[HIJ,18]) 
       		SRB->RB_NOMECMP	:= AllTrim(aFunc_[HIJ,17])        		

		SRB->(MsUnlock())    
		
		//AJUSTANDO OS CAMPOS DE QUANTIDADE DE DEPENDENTE NO SRA
		fAjQSRA__()

	Else
	    
		aADd(aErro__,{AllTrim(aFunc_[HIJ,1]),"","","DEPENDENTE JA CONSTA NO CADASTRO !"}) 
			
	EndIf

Else
                           
	If lExist__
		aADd(aErro__,{AllTrim(aFunc_[HIJ,1]),"","","CPF JA LOCALIZADO NO CADASTRO DE DEPENDENTE - ADMISSAO NAO REALIZADA"})  
	Else
		aADd(aErro__,{AllTrim(aFunc_[HIJ,1]),"","","CPF NAO LOCALIZADO - ADMISSAO NAO REALIZADA"})  
	EndIf
	
EndIf

Next   

EndIf

//GRAVANDO ARQUIVO DE LOG DE ERRO     
iF lEN(aErro__) > 0 
	fGrvlg_()
	Aviso("Atencao","Rotina concluida - com inconsistencias !")
Else
	Aviso("Atencao","Rotina concluida com sucesso !")
eNDiF


    
Return  
  

//PESQUISANDO FILIAL + MATRICULA
Static Function fPsqSra_()

Local cQuery := ""

cQuery  := "SELECT * FROM " + RetSqlName("SRA")
cQuery  += " WHERE D_E_L_E_T_ <> '*' "       
cQuery  += " AND RA_CIC = '" + cCpf__ + "' "
cQuery  += " AND RA_DEMISSA = '' "
cQuery  := ChangeQuery(cQuery)
	
TcQuery cQuery New alias "TMPSRA"   

DbSelectArea("TMPSRA")      
While !Eof()  
		lCpf__  := .T.   
		cFil___	:= TMPSRA->RA_FILIAL
		cMat___	:= TMPSRA->RA_MAT
   	DbSkip()	
EndDO 
	   
If Select("TMPSRA") > 0
   TMPSRA->(DbCloseArea())
EndIF 
		
Return     

//CARREGANDO A PROX SEQUENCIA
Static Function fCrgSeq_()

Local cQuery := ""

cQuery  := "SELECT MAX(RB_COD) RB_COD FROM " + RetSqlName("SRB")
cQuery  += " WHERE D_E_L_E_T_ <> '*' "       
cQuery  += " AND RB_FILIAL = '" + cFil___ + "' "
cQuery  += " AND RB_MAT = '" + cMat___ + "' "
cQuery  := ChangeQuery(cQuery)
	
TcQuery cQuery New alias "TMPSRB"   

DbSelectArea("TMPSRB")      
While !Eof()
		cCodSeq_ := STrZero(Val(TMPSRB->RB_COD) + 1,2)
	DbSkip()
EndDO()
	   
If Select("TMPSRB") > 0
   TMPSRB->(DbCloseArea())
EndIF 

cQuery  := ""
cQuery  := "SELECT RB_CIC FROM " + RetSqlName("SRB")
cQuery  += " WHERE D_E_L_E_T_ <> '*' "       
cQuery  += " AND RB_FILIAL = '" + cFil___ + "' "
cQuery  += " AND RB_MAT = '" + cMat___ + "' "
cQuery  += " AND RB_CIC = '" + cCpfDep__ + "' "
cQuery  := ChangeQuery(cQuery)
	
TcQuery cQuery New alias "TMPHSRB"   

DbSelectArea("TMPHSRB")      
While !Eof()
		lExist__ := .T.
	DbSkip()
EndDO()
	   
If Select("TMPHSRB") > 0
   TMPHSRB->(DbCloseArea())
EndIF 
		
Return                          

//AJUSTANDO OS CAMPOS DE QUANTIDADE DE DEPENDENTE NO SRA
Static Function  fAjQSRA__()

Local cQuery 	:= ""    
Local cUpd1__	:= ""

cQuery  := "SELECT COUNT(*) QTDSF FROM " + RetSqlName("SRB")
cQuery  += " WHERE D_E_L_E_T_ <> '*' "       
cQuery  += " AND RB_FILIAL = '" + cFil___ + "' "
cQuery  += " AND RB_MAT = '" + cMat___ + "' "
cQuery  += " AND RB_TIPSF IN ('1','2') "
cQuery  += " AND RB_TPDEP = '03' "
cQuery  := ChangeQuery(cQuery)
	
TcQuery cQuery New alias "TMPSXA"   

DbSelectArea("TMPSXA")      
While !Eof()  
		cUpd1__	:= "UPDATE " + RETSQLNAME("SRA") + " SET RA_DEPSF = '" + StrZero(TMPSXA->QTDSF,2) + "' WHERE RA_FILIAL = '" + cFil___ + "' AND RA_MAT = '" + cMat___ + "' "
		TcSqlExec(cUpd1__)
   	DbSkip()	
EndDO                                                                     
	   
If Select("TMPSXA") > 0
   TMPSXA->(DbCloseArea())
EndIF

cUpd1__	:= ""
cQuery  := ""
cQuery  := "SELECT COUNT(*) QTDIR FROM " + RetSqlName("SRB")
cQuery  += " WHERE D_E_L_E_T_ <> '*' "       
cQuery  += " AND RB_FILIAL = '" + cFil___ + "' "
cQuery  += " AND RB_MAT = '" + cMat___ + "' "
cQuery  += " AND RB_TIPIR IN ('1','2','3') "
cQuery  := ChangeQuery(cQuery)
	
TcQuery cQuery New alias "TMPSYA"   

DbSelectArea("TMPSYA")      
While !Eof()  
		cUpd1__	:= "UPDATE " + RETSQLNAME("SRA") + " SET RA_DEPIR = '" + StrZero(TMPSYA->QTDIR,2) + "' WHERE RA_FILIAL = '" + cFil___ + "' AND RA_MAT = '" + cMat___ + "' "
		TcSqlExec(cUpd1__)
   	DbSkip()	
EndDO                                                                     
	   
If Select("TMPSYA") > 0
   TMPSYA->(DbCloseArea())
EndIF  

Return

Static Function fGrvlg_()

Local xxxx		:= 0 
Local cPathArq 	:= "C:\TEMP\LOG_ERRO_ADMISSAO_DEP.TXT"
Local cConteudo := ""     
Local nRet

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

For xxxx := 1 To Len(aErro__)
	
	cConteudo := ""    
	cConteudo := aErro__[xxxx,1] + ";"
	cConteudo += aErro__[xxxx,2] + ";"
	cConteudo += aErro__[xxxx,3] + ";"
	cConteudo += aErro__[xxxx,4] 	

	Fwrite(nHandle,cConteudo+CHR(13)+CHR(10))

Next

Fclose(nHandle)
Return