#Include "rwmake.ch"
#Include "protheus.ch"
#Include "topconn.ch"

*-----------------------------------------------*
//FUNCAO UTILIZADA PARA TRANSFRENCIA EM LOTE   //              
*-----------------------------------------------*
User Function TrsfLote()
         
Private aDds__ := {}
Private aDds2_ := {}
Private aFunc__:= {}
Private dDta__ := Dtos(Firstday(Date()))

If MsgYesNo("Confirma a execucao da Transferencia em Lote ?")	
	//CARREGANDO OS DADOS A AJUSTAR
	fCarDds2_()
	If Len(aDds__)
		Aviso( "Atencao", "Rotina concluida!", { "OK" } ) 
	Else
		MsgAlert("Nao existe dados a ajustar !")
		Return
	EndIf	 
EndIf     

Return

//CARREGANDO OS CPF A AJUSTAR
Static Function fCarDds2_()

Local cUpd__	:= ""
Local nxn		:= 0 
Local xnx		:= 0

//INCLUINDO DADOS NO ARRAY 
fIncDds__()
fCarTbl_()

MsgAlert("Quantidade de reajuste.: " + AllTrim(Str(Len(aDds__))))

nxn := 0
For nxn := 1 To Len(aDds__)

	xnx := 0
	For xnx := 1 To Len(aDds2_)

		cTbl__ := ""
		cTbl__ := AllTrim(aDds2_[xnx,1]) + cEmpAnt + "0"

		cVar__ := ""
		cVar__ := AllTrim(aDds2_[xnx,2]) 

		cVar1__ := ""
		cVar1__ := Substr(AllTrim(cVar__),1,AT("_",AllTrim(cVar__))-1)

		cUpd__	:= ""
		cUpd__	:= "UPDATE " + cTbl__ + " SET " + cVar__ + " = '" + AllTrim(aDds__[nxn,4]) + "' "
		cUpd__	+= "WHERE D_E_L_E_T_ <> '*' "
		cUpd__	+= "AND "+ cVar1__ +"_FILIAL = '" + AllTrim(aDds__[nxn,1]) + "' "
		cUpd__	+= "AND "+ cVar1__ +"_MAT = '" + AllTrim(aDds__[nxn,2]) + "' "	
		cUpd__	+= "AND "+ cVar1__ +"_CC = '" + AllTrim(aDds__[nxn,3]) + "' "	
		
		If Substr(cTbl__,1,3) == "SRR"
			cUpd__	+= "AND RR_DATA >= '" + dDta__ + "' "
		EndIf

		TcSqlExec(cUpd__)		
	
	Next
	aADd(aFunc__,{AllTrim(aDds__[nxn,1]), AllTrim(aDds__[nxn,2]), AllTrim(aDds__[nxn,3]), AllTrim(aDds__[nxn,4]),AllTrim(aDds__[nxn,5])  })
Next

If Len(aFunc__) > 0 
	fGrvSre_()
EndIf

Return

Static Function fIncDds__()

Local cArqAtu 		:= "C:\TEMP\TRANSFLOTE.TXT"
Local __cEDILinTxt  := ""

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
	
	__cEDILinTxt    := ""
	__cEDILinTxt 	:= FT_FREADLN()
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,";;",";"))
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,":","."))
	aArqTxt			:= Separa(__cEDILinTxt , ';' ) 

	If Len(aArqTxt) >= 4	
		aADd(aDds__,{StrZero(Val(aArqTxt[1]),2),StrZero(Val(aArqTxt[2]),6),AllTrim(aArqTxt[3]),AllTrim(aArqTxt[4]),AllTrim(aArqTxt[5])})
	EndIf
	
	FT_FSKIP()   // Pula de linha
EndDo
FT_FUSE()    // Fecha o arquivo texto

Return

Static Function fCarTbl_()

aADd(aDds2_,{"SP2","P2_CC"})
aADd(aDds2_,{"SP8","P8_CC"})
aADd(aDds2_,{"SPB","PB_CC"})
aADd(aDds2_,{"SPC","PC_CC"})
//aADd(aDds2_,{"SPG","PG_CC"})
//aADd(aDds2_,{"SPH","PH_CC"})
aADd(aDds2_,{"SPI","PI_CC"})
aADd(aDds2_,{"SPK","PK_CC"})
//aADd(aDds2_,{"SPL","PL_CC"})
aADd(aDds2_,{"SR0","R0_CC"})
aADd(aDds2_,{"SR1","R1_CC"})
aADd(aDds2_,{"SRA","RA_CC"})
aADd(aDds2_,{"SRC","RC_CC"})
//aADd(aDds2_,{"SRD","RD_CC"})
aADd(aDds2_,{"SRI","RI_CC"})
aADd(aDds2_,{"SRK","RK_CC"})
aADd(aDds2_,{"SRL","RL_CC"})
aADd(aDds2_,{"SRO","RO_CC"})
aADd(aDds2_,{"SRR","RR_CC"})
//aADd(aDds2_,{"SRT","RT_CC"})
aADd(aDds2_,{"RG1","RG1_CC"})
aADd(aDds2_,{"RGB","RGB_CC"})

Return

Static Function fGrvSre_()

Local yny 	 := 0 
Local cFil__ := ""
Local cMat__ := ""
Local cCcD__ := ""
Local cCcP__ := ""
Local cDpT__ := ""

dbSelectArea("SRE")
dbSetorder(1) //RE_EMPD, RE_FILIALD, RE_MATD, RE_DATA, R_E_C_N_O_, D_E_L_E_T_
dbGoTop()

For yny := 1 To Len(aFunc__) 

	cFil__ := aFunc__[yny,1]
	cMat__ := aFunc__[yny,2]
	cCcD__ := aFunc__[yny,3]
	cCcP__ := aFunc__[yny,4]
	cDpT__ := aFunc__[yny,5]	

	If !(SRE->(dbSeek(cEmpAnt + cFil__ + cMat__ + dDta__)))		
		SRE->(RecLock("SRE",.T.))	
	EndIf	

	SRE->RE_DATA	:= Stod(dDta__)
	SRE->RE_EMPD	:= cEmpAnt
	SRE->RE_FILIALD := cFil__
	SRE->RE_MATD	:= cMat__
	SRE->RE_CCD		:= cCcD__
	SRE->RE_EMPP	:= cEmpAnt
	SRE->RE_PROCESD := "00001"
	SRE->RE_PROCESP := "00001"
	SRE->RE_FILIALP := cFil__
	SRE->RE_MATP	:= cMat__
	SRE->RE_CCP		:= cCcP__
	SRE->RE_DEPTOD	:= cDpT__
	SRE->RE_DEPTOP	:= cDpT__

	SRE->(MsUnLock()) 	
	
Next

Return
