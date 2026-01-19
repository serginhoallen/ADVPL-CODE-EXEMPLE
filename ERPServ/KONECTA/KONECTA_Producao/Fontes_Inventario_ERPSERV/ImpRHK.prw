#INCLUDE "RWMAKE.CH"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH" 
#DEFINE CRLF CHR(13)

USER FUNCTION ImpRHK()

Local nOpca := 0
Local aRegs	:={}
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Private lAbortPrint := .F.
	cCadastro := OemToAnsi("Importacao de Planilha CSV")
cPerg     := Substr("3IKTYUQX"+Space(10),1,10)

Aadd(aRegs,{cPerg,"01","Executa    ?","","","mv_chi","N",001,0,0,"C","","mv_par01"	,"1 - Titular","","","","","2 - Dependente"	,"","","","",""		,"","","",""}) 
AjustaSx1(aRegs) 	 	
Pergunte(cPerg,.F.)   

AADD(aSays,OemToAnsi("Este programa efetua importacao de arquivo CSV com o layout.:"))
AADD(aSays,OemToAnsi("Filial - Matricula - CPF"))
AADD(aSays,OemToAnsi("Tipo (Medica / Odonto) "))  
AADD(aSays,OemToAnsi("Cod Fornec - Tipo Plano - Cod Plano"))  
AADD(aSays,OemToAnsi("Vrb Titular"))  
AADD(aSays,OemToAnsi("Vrb Dependente"))  
AADD(aSays,OemToAnsi("Periodo Inicial"))  

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

IF nOpca == 1
	Processa({|lEnd| IrlProc__(),"Importando..."})
Endif

Return

Static Function IrlProc__()

Local nxy				:= 0 
Local xnj				:= 0
Local nRet 				:= 0 
Local cAqRet__  		:= "C:\TEMP\LOG_IMPORT_ASSISTENCIAS.TXT" 
Private cArqAtu	 		:= ""
Private __cEDILinTxt	:= ""
Private aArqTxt			:= {}  
Private aGrv__			:= {}  
Private aDd__			:= {} 
Private aLogx			:= {}
Private cChv__			:= ""  
Private cFilt__			:= ""

If mv_par01 = 1 
	cArqAtu := "C:\TEMP\benef_sau_odo_tit.txt"
else
	cArqAtu := "C:\TEMP\benef_sau_odo_dep.TXT"
EndIf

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
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,":","."))
	aArqTxt			:= Separa(__cEDILinTxt , ';' ) 
	
	//TITULAR
	If mv_par01 = 1 
		aADd(aDd__,{StrZero(Val(aArqTxt[1]),2),StrZero(Val(aArqTxt[3]),11),aArqTxt[4],aArqTxt[5],aArqTxt[6],aArqTxt[7],aArqTxt[8],aArqTxt[9],aArqTxt[10]})
	//DEPENDENTE
	else
		aADd(aDd__,{StrZero(Val(aArqTxt[1]),2),StrZero(Val(aArqTxt[3]),11),aArqTxt[4],aArqTxt[5],StrZero(Val(aArqTxt[6]),2),aArqTxt[9],aArqTxt[10],aArqTxt[11],aArqTxt[12]})
	EndIf
	
	FT_FSKIP()   // Pula de linha
EndDo
FT_FUSE()    // Fecha o arquivo texto

ProcRegua(Len(aDd__))

If Len(aDd__) > 0
	
	dbSeLectArea("SRA")
	dbSetOrder(5)      //RA_FILIAL+RA_CIC
	dbGoTop()
	
	For nxy := 1 To Len(aDd__)
		
		cChv__	:= aDd__[nxy,1] + aDd__[nxy,2]  //RA_FILIAL+RA_CIC
			
		cFilt__	:= "SRA->RA_FILIAL + SRA->RA_CIC"
		
		If SRA->(dbSeek(cChv__))
			
			While SRA->(!EOF()) .And. cChv__ == &cFilt__
				
				If Empty(SRA->RA_DEMISSA)
					aADd(aGrv__,{SRA->RA_FILIAL, SRA->RA_MAT,SRA->RA_CC,aDd__[nxy,3],aDd__[nxy,4],aDd__[nxy,5],aDd__[nxy,6],aDd__[nxy,7],aDd__[nxy,8],aDd__[nxy,9], SRA->RA_CIC }) 
				Else
					aADd(aLogx,{aDd__[nxy,1], SRA->RA_MAT, aDd__[nxy,2], "Demitido no SRA"})	
				EndIf
				
				SRA->(DbSkip())
			EndDo
		else
			aADd(aLogx,{aDd__[nxy,1], "",aDd__[nxy,2], "Nao localizado no SRA"})	
		EndIf
		
	Next
	
EndIf

If Len(aGrv__) > 0
	If mv_par01 = 1
		fgfvRHK()
	else
		fgfvRHL()
	EndIf
	Aviso("Aviso","Rotina Concluida !", {"Ok"})
Else
	Alert('Nao existe dados para gravacao !')
EndIf

//GERANDO ARQUIVO DE LOG DOS REGISTROS NAO IMPORTADOS
If Len(aLogx) > 0 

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
	Fwrite(nHandle,"FILIAL"+ " ; " + "MATRICULA" + " ; " + "CPF"+Space(8) + " ; " + "STATUS"+SPACE(9) + CHR(13)+CHR(10))

	For xnj := 1 To Len(aLogx)
		Fwrite(nHandle,aLogx[xnj,1] + "     ; " + aLogx[xnj,2] + "          ; " + aLogx[xnj,3] + " ; " + aLogx[xnj,4] + CHR(13)+CHR(10))
	Next

	Fclose(nHandle)

EndIf

Return

Static Function fgfvRHK()

Local klk 	:= 0
Local cFilx	:= ""
Local cMatx	:= ""
Local cTipx	:= ""
Local cCodF_:= ""
Local cTppx	:= ""
Local cCodP	:= ""
Local cVrbt := ""
Local cVrbd := ""
Local cPerI := ""
Local cCpfx	:= ""

dbSelectArea("RHK")
dbSetorder(1) //RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR
dbGoTop()

For klk := 1 To Len(aGrv__)

 	cFilx	:= aGrv__[klk,1]
	cMatx	:= aGrv__[klk,2]
	cTipx	:= aGrv__[klk,4]
	cCodF_	:= aGrv__[klk,5]
	cTppx	:= aGrv__[klk,6]
	cCodP	:= aGrv__[klk,7]
	cVrbt 	:= aGrv__[klk,8]
	cVrbd 	:= aGrv__[klk,9]
	cPerI 	:= aGrv__[klk,10]
	cCpfx	:= aGrv__[klk,11]


	If !RHK->(DbSeek(AllTrim(cFilx) + AllTrim(cMatx) + AllTrim(cTipx) + AllTrim(cCodF_) ))
		
		RHK->(RecLock("RHK",.T.))

			RHK->RHK_FILIAL	:= cFilx
			RHK->RHK_MAT	:= cMatx
			RHK->RHK_TPFORN := cTipx
			RHK->RHK_CODFOR := cCodF_
			RHK->RHK_TPPLAN := cTppx
			RHK->RHK_PLANO  := cCodP
			RHK->RHK_PD		:= cVrbt
			RHK->RHK_PDDAGR := cVrbd
			RHK->RHK_PERINI := Substr(cPerI,5,2) + Substr(cPerI,1,4)
			RHK->RHK_CPF    := cCpfx
			RHK->RHK_DATINI := Ctod("01/" + Substr(cPerI,5,2) + "/" + Substr(cPerI,1,4))
			RHK->RHK_TPCALC := "1"

		RHK->(MsUnLock())
	else
			aADd(aLogx,{cFilx, cMatx,cCpfx, "Ja existe no Cad de PLA"})	
	EndIf
Next

Return	

Static Function fgfvRHL()

Local klk 	:= 0
Local cFilx	:= ""
Local cMatx	:= ""
Local cTipx	:= ""
Local cCodF_:= ""
Local cTppx	:= ""
Local cCodP	:= ""
Local cVrbt := ""
//Local cVrbd := ""
Local cPerI := ""
Local cCpfx	:= ""
Local cSeqDp:= ""

dbSelectArea("RHL")
dbSetorder(1) //RHL_FILIAL+RHL_MAT+RHL_TPFORN+RHL_CODFOR+RHL_CODIGO
dbGoTop()

For klk := 1 To Len(aGrv__)

 	cFilx	:= aGrv__[klk,1]
	cMatx	:= aGrv__[klk,2]
	cTipx	:= aGrv__[klk,4]
	cCodF_	:= aGrv__[klk,5]
	cSeqDp  := aGrv__[klk,6]
	cTppx	:= aGrv__[klk,8]
	cCodP	:= aGrv__[klk,9]
	cVrbt 	:= ""//aGrv__[klk,12]
	cPerI 	:= aGrv__[klk,10]
	cCpfx	:= aGrv__[klk,11]


	If !RHL->(DbSeek(AllTrim(cFilx) + AllTrim(cMatx) + AllTrim(cTipx) + AllTrim(cCodF_) + AllTrim(cSeqDp) ))
		
		RHL->(RecLock("RHL",.T.))

			RHL->RHL_FILIAL	:= cFilx
			RHL->RHL_MAT	:= cMatx
			RHL->RHL_CODIGO	:= cSeqDp
			RHL->RHL_TPFORN := cTipx
			RHL->RHL_CODFOR := cCodF_
			RHL->RHL_TPPLAN := cTppx
			RHL->RHL_PLANO  := cCodP
			RHL->RHL_PD		:= cVrbt
			RHL->RHL_PERINI := Substr(cPerI,5,2) + Substr(cPerI,1,4)
			RHL->RHL_TPCALC := "1"

		RHL->(MsUnLock())
	
	else
	
		aADd(aLogx,{cFilx, cMatx,cCpfx, "Ja existe Dep no Cad de PLA"})	
	
	EndIf
Next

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
