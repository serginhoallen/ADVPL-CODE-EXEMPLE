#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE 'Protheus.ch'
#INCLUDE "TOPCONN.CH"

*----------------------------------*
//FUNCAO UTILIZADA PARA ATESTADO //
*----------------------------------*

USER FUNCTION ScdImpTNY(aParam)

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
fimpxtny()
	
Return

Static Function fimpxtny()
       
Private aDds__ := {}
Private aMed_  := {}
Private lFez__ := .F.
Private dDta__ := "" 

fCarDds3_()
ConOut( "ScdImpTNY.: Rotina concluida!") 

Return 

//CARREGANDO OS CPF A AJUSTAR
Static Function fCarDds3_()

//INCLUINDO DADOS NO ARRAY 
fIncDds__()

//VALIDANDO O CADASTRO MEDICO
fVldTMK()

//CHAMANDO A ROTINA OFICIAL
fScdFMx()

Return

Static Function fIncDds__()

Local cArqAtu 		:= ""
Local __cEDILinTxt  := ""
Local nPMed         := 0 
Local lCons__		:= .F.

cArqAtu := "\system\integracao\in\" + cDscEmp_ + "_ATESTA.txt"
//cArqAtu := "C:\TEMP\KONECTA_ATESTA.TXT"

If !File(cArqAtu)
	ConOut("ScdImpTNY.: Arquivo nao localizado !")
	Return
Endif

FT_FUSE(cArqAtu) // Abre o arquivo Texto
ProcRegua(FT_FLASTREC())
FT_FGOTOP() // Posiciona no inicio do arquivo texto

While !FT_FEOF()
	
	IncProc()
	
	//-- Verifica se a linha atual esta vazia
	If Empty(AllTrim(FT_FREADLN()))
		FT_FSKIP()//Caso a linha esteja vazia - pula para a proxima
		Loop
	EndIf
	
	aArqTxt := {}
	
	lCons__			:= .F.
	__cEDILinTxt    := ""
	__cEDILinTxt 	:= FT_FREADLN()
	aArqTxt			:= Separa(__cEDILinTxt , ';' ) 

	If Len(aArqTxt) >= 14	

		aADd(aDds__,{StrZero(Val(aArqTxt[3]),11),;  // 01 - CPF
                     CtoD(aArqTxt[4]),;             // 02 - DATA INICIAL
                     Substr(aArqTxt[5],1,5),;       // 03 - HORA INICIAL
                     CtoD(aArqTxt[6]),;             // 04 - DATA FINAL
                    Substr(aArqTxt[7],1,5),;        // 05 - HORA FINAL
                    aArqTxt[8],;                    // 06 - CID
                    aArqTxt[9],;                    // 07 - CRM
                    aArqTxt[10],;   				// 08 - MOTIVO AFA
                    aArqTxt[11],;                   // 09 - COD ABONO
                    Val(aArqTxt[12]),;              // 10 - DIAS ABONO
                    aArqTxt[13],;                   // 11 - COD AUSENCIA
                    AllTrim(aArqTxt[14]),; 	        // 12 - NOME EMITENTE
					aArqTxt[1]})					//13 - FILIAL DO ARQ

                    If Substr(aArqTxt[9],1,3) == "CRM"
                        nPMed := 0 
                        If ( nPMed := Ascan(aMed_,{ |x| x[1] == AllTrim(aArqTxt[9]) } ) ) = 0
                            aADd(aMed_,{AllTrim(aArqTxt[9]), AllTrim(aArqTxt[14]),aArqTxt[1]})
                        EndIf
                    EndIf
		
	EndIf
	
	FT_FSKIP()   // Pula de linha
EndDo
FT_FUSE()    // Fecha o arquivo texto

Return

Static Function fVldTMK()

Local nxn       := 0 
Local cCod__    := ""
Local cDesc__   := ""
Local cFilx		:= ""

If Len(aMed_) > 0

	DBSelectArea("TMK")   
	dbSetOrder(1) //RGC_FILIAL + RGC_KEYLOC
	dbGoTop()    

	For nxn := 1 To Len(aMed_)

		cCod__  := ""
		cCod__  := aMed_[nxn,1]
        cDesc__ := ""
        cDesc__ := aMed_[nxn,2]
		cFilx	:= ""
		cFilx	:= aMed_[nxn,3]

		If cEmpAnt == "01"
			cFilx := Space(02)
		EndIf

		If !(TMK->(dbSeek(cFilx + cCod__)))					
		
			TMK->(RecLock("TMK",.T.))
				TMK->TMK_FILIAL	:= cFilx
				TMK->TMK_CODUSU	:= cCod__
				TMK->TMK_NOMUSU := cDesc__
                TMK->TMK_ENTCLA := Substr(cCod__,1,3)
                TMK->TMK_NUMENT := Substr(cCod__,4,9)
                TMK->TMK_DTINIC := DATE()
                TMK->TMK_QTDHRS := '01:00'
                TMK->TMK_UF     := "SP"
                TMK->TMK_RESAMB := "2"
                TMK->TMK_INDFUN := "1"
                TMK->TMK_SESMT  := "2"
			TMK->(MsUnLock())
		
		EndIf

	Next

	DBSelectArea("TNP")   
	dbSetOrder(1) //TNP_FILIAL + TNP_EMITEN
	dbGoTop()    

	nxn := 0
	For nxn := 1 To Len(aMed_)

		cCod__  := ""
		cCod__  := aMed_[nxn,1]
        cDesc__ := ""
        cDesc__ := aMed_[nxn,2]
		cFilx	:= ""
		cFilx	:= aMed_[nxn,3]

		If cEmpAnt == "01"
			cFilx := Space(02)
		EndIf

		If !(TNP->(dbSeek(cFilx + cCod__)))					
		
			TNP->(RecLock("TNP",.T.))
				TNP->TNP_FILIAL	:= cFilx
				TNP->TNP_EMITEN	:= cCod__
				TNP->TNP_NOME	:= cDesc__
                TNP->TNP_ENTCLA := Substr(cCod__,1,3)
                TNP->TNP_NUMENT := Substr(cCod__,4,9)
                TNP->TNP_INDFUN := "C"
                TNP->TNP_UF     := "SP"
			TNP->(MsUnLock())
		
		EndIf

	Next

EndIf

Return

Static Function fScdFMx()

Local nxn			:= 0
Local cPd           := ""
Private nAtst__     := 0 
Private nSqR8__     := 0
Private cFich__     := ""
Private cMat__      := ""
Private cFil__      := ""
Private cFilTny__   := ""
Private cCpf__      := ""
Private cTp__       := ""
Private cProcs      := ""
Private cAbon__     := ""
Private cDtaIni__   := ""
Private lSr8Cnt__   := .F.
Private lTny__      := .F.
Private lDecl__     := .F.
Private aLog__      := {}
Private cDscEmp_    := ""

If cEmpAnt == "02"
	cDscEmp_ := "konecta"
Else
	cDscEmp_ := "comdata"
EndIf    

If Len(aDds__) <= 0 
	ConOut("ScdImpTNY.: Arquivo Invalido !")
	ConOut("ScdImpTNY.: Rotina Abortada !")
EndIf

nxn := 0
For nxn := 1 To Len(aDds__)

    cFilTny__   := ""
    cFil__      := ""
    cMat__      := ""
    cFich__     := ""
    cCpf__      := ""
    cTp__       := ""
    cProcs      := ""
    cPd         := ""
    nSqR8__     := 0
    nAtst__     := 0 
    lTny__      := .F.
    lDecl__     := .F.
    lSr8Cnt__   := .F.
    cDtaIni__   := DtoS(aDds__[nxn,2])

    ConOut("ScdImpTNY.: Processando o registro.:")
    ConOut(aDds__[nxn,1] + " - " + Alltrim(Str(nxn)))

   //BUSCANDO O CODIGO DA FILIAL + FICHA MEDICA
    cCpf__  := aDds__[nxn,1]
    fBscTM0()

    If cEmpAnt == "01"
        cFilTny__ := Space(02)
    Else
        cFilTny__ := cFil__
    EndIf

    //BUSCANDO O NUMERO DO ATESTADO
    fBscTNY()

    If Empty(cFich__) 
        aADd(aLog__,{aDds__[nxn,1], aDds__[nxn,2], "Ficha Medica nao Localizada" })
        Loop
    EndIf

    If Empty(aDds__[nxn,11])
        lDecl__ := .T.
    Else //If Empty(aDds__[nxn,7]) .And. !Empty(aDds__[nxn,11])
        lDecl__ := .F.
        If Empty(aDds__[nxn,7])
            aDds__[nxn,7] := "HOSP"
        EndIf
    EndIf

    *------------------------------------*
    //GRAVANDO INFORMACOES DO ATESTADO //
    *------------------------------------*
    dbSelectArea("TNY")
    dbGoTop()
    dbSetOrder(1) ////TNY_FILIAL+TNY_NUMFIC+DTOS(TNY_DTINIC)+TNY_HRINIC
    
    If !TNY->(DbSeek(cFilTny__ + cFich__ + DtoS(aDds__[nxn,2]) + Substr(aDds__[nxn,3],1,2) ))
	   	TNY->(RecLock("TNY",.T.))

            TNY->TNY_FILIAL  := cFilTny__  
            TNY->TNY_NUMFIC  := cFich__
            TNY->TNY_DTINIC  := aDds__[nxn,2] 
            TNY->TNY_HRINIC  := aDds__[nxn,3]
            TNY->TNY_DTFIM   := aDds__[nxn,4]
            TNY->TNY_HRFIM   := aDds__[nxn,5] 
            TNY->TNY_CID     := aDds__[nxn,6] 
            TNY->TNY_EMITEN  := aDds__[nxn,7] 
            TNY->TNY_CODABO  := aDds__[nxn,9]
            TNY->TNY_NATEST  := nAtst__
            TNY->TNY_DTCONS  := aDds__[nxn,2] 
            TNY->TNY_CODAFA  := aDds__[nxn,11]
            TNY->TNY_TPEFD   := "03"

            If !lDecl__
                TNY->TNY_QTDIAS  := aDds__[nxn,10]
                TNY->TNY_AFRAIS  :=  "40"   
            EndIf
            

        lTny__  := .T.
        aADd(aLog__,{aDds__[nxn,1], aDds__[nxn,2], "Registro importado com sucesso" })
        TNY->(MsUnlock())
    Else
        aADd(aLog__,{aDds__[nxn,1], aDds__[nxn,2], "Informacoes incompletas e/ou incorretas" })
    EndIf

    TNY->(DbCloseArea())

    If lTny__

        If aDds__[nxn,11] == "004"
            cTp__   := "P"
        ElseIf aDds__[nxn,11] == "003"
            cTp__   := "O"
        ElseIf aDds__[nxn,11] == "005"
            cTp__   := "R"
        EndIf 


        *---------------------------------------------------*
        //GRAVANDO INFORMACOES DO AFASTAMENTO DO ATESTADO //
        *---------------------------------------------------*
        //SOMENTE SERA GRAVADO SE FOR ATESTADO, DECLARACAO NAO SERA GRAVADA NO TYZ
        If !lDecl__

            dbSelectArea("TYZ")
            dbGoTop()
            dbSetOrder(1) //TYZ_FILIAL, TYZ_MAT, TYZ_DTSAID, TYZ_TIPO, TYZ_TIPOAF, TYZ_NATEST, R_E_C_D_E_L_
            
            If !TYZ->(DbSeek(cFil__ + cMat__ + DtoS(aDds__[nxn,2])  ))
                TYZ->(RecLock("TYZ",.T.))

                TYZ->TYZ_FILIAL     := cFil__ //aDds__[nxn,13]  
                TYZ->TYZ_SEQ        := "001" 
                TYZ->TYZ_MAT        := cMat__
                TYZ->TYZ_DTSAID     := aDds__[nxn,2]
                TYZ->TYZ_DTALTA     := aDds__[nxn,4]
                TYZ->TYZ_NATEST     := nAtst__ 
                TYZ->TYZ_TIPO       := cTp__
                TYZ->TYZ_TIPOAF     := aDds__[nxn,11] 
            
                TYZ->(MsUnlock())
            EndIf

            TYZ->(DbCloseArea())
        
        EndIf


        *----------------------------------------------*
        //GRAVANDO INFORMACOES DE AUSENCIAS/AFASTADOS //
        *----------------------------------------------*
        //SOMENTE SERA GRAVADO SE FOR ATESTADO, DECLARACAO NAO SERA GRAVADA NO SR8
        If !lDecl__

            //BUSCANDO A SEQUENCIA DO ULTIMO AFASTAMENTO GRAVADO PARA ESTE FUNCIONARIO
            xSeqSr8x()

            If !lSr8Cnt__

                dbSelectArea("SR8")
                dbGoTop()
                dbSetOrder(1) //R8_FILIAL+R8_MAT+DTOS(R8_DATAINI)+R8_TIPO
                
                If !SR8->(DbSeek(cFil__ + cMat__ + DtoS(aDds__[nxn,2])  ))
                    SR8->(RecLock("SR8",.T.))

                    If aDds__[nxn,11] == "003"
                        cPd := "117"    
                    ElseIf aDds__[nxn,11] == "004"
                        cPd := "118"    
                    ElseIf aDds__[nxn,11] == "006"
                        cPd := "116"    
                    ElseIf aDds__[nxn,11] == "009"
                        cPd := "116"    
                    EndIf    

                    SR8->R8_FILIAL      := cFil__ //aDds__[nxn,13]  
                    SR8->R8_MAT         := cMat__
                    SR8->R8_DATA        := Date()
                    SR8->R8_SEQ         := nSqR8__
                    SR8->R8_TIPOAFA     := aDds__[nxn,11]
                    SR8->R8_PD          := cPd
                    SR8->R8_DATAINI     := aDds__[nxn,2]
                    SR8->R8_DURACAO     := aDds__[nxn,10]
                    SR8->R8_DATAFIM     := aDds__[nxn,4]
                    SR8->R8_DIASEMP     := 15
                    SR8->R8_DPAGAR      := aDds__[nxn,10]
                    SR8->R8_CONTINU     := "1"
                    SR8->R8_PROCES      := cProcs
                    SR8->R8_PER         := MesAno(aDds__[nxn,2])
                    SR8->R8_NUMPAGO     := "01"
                    SR8->R8_TPEFD       := aDds__[nxn,8]
                    SR8->R8_NMMED       := aDds__[nxn,12]
                    SR8->R8_CRMMED      := AllTrim(Substr(aDds__[nxn,7],4,99))
                    SR8->R8_CID         := aDds__[nxn,6] 
                    SR8->R8_UFCRM       := "SP"
                    SR8->R8_IDEOC       := "1"
                    SR8->R8_TPEFDAN     := "03"
                
                SR8->(MsUnlock())
                EndIf

                SR8->(DbCloseArea())
            
            EndIf
        
        EndIf
        *------------------------------------*
        //GRAVANDO INFORMACOES DE PRE-ABONO //
        *------------------------------------*
        //GARANTINDO QUE TENHA CODIGO DE ABONO NO ARQUIVO
        If !Empty(AllTrim(aDds__[nxn,9]))
            
            cAbon__ := ""
            cAbon__ := POSICIONE("SP6",1,xFILIAL("SP6") + aDds__[nxn,9], "P6_ABHORAS")

            dbSelectArea("RF0")
            dbGoTop()
            dbSetOrder(1) //RF0_FILIAL+RF0_MAT+DTOS(RF0_DTPREI)+STR(RF0_HORINI,5,2)
            
            If !RF0->(DbSeek(cFil__ + cMat__ + DtoS(aDds__[nxn,2]) + Substr(aDds__[nxn,3],1,2) ))
                
                RF0->(RecLock("RF0",.T.))
            
                RF0->RF0_FILIAL     := cFil__ //aDds__[nxn,13]  
                RF0->RF0_MAT        := cMat__
                RF0->RF0_DTPREI     := aDds__[nxn,2]
                RF0->RF0_HORINI     := Val(StrTran(aDds__[nxn,3],":","."))
                RF0->RF0_DTPREF     := aDds__[nxn,4]
                RF0->RF0_HORFIM     := Val(StrTran(aDds__[nxn,5],":","."))
                RF0->RF0_CODABO     := aDds__[nxn,9]
                RF0->RF0_HORTAB     := "N"
                RF0->RF0_ABONA      := cAbon__
                RF0->RF0_NATEST     := nAtst__
                RF0->RF0_USUAR      := "IMPORTACAO/INTERGRALL"
                RF0->RF0_FLAG       := "G"
            
                RF0->(MsUnlock())
            EndIf

            RF0->(DbCloseArea())

        EndIf

    EndIf

Next

If Len(aLog__) > 0 
    fGrvLg__()
EndIf

Return


Static Function fBscTM0()

Local cQry__ := ""

cQry__ := ""
cQry__ += " SELECT RA_FILIAL, RA_MAT, TM0_NUMFIC, RA_PROCES FROM " + RETSQLNAME("TM0") + " A, " + RETSQLNAME("SRA") + " B "
cQry__ += " WHERE A.D_E_L_E_T_ <> '*' AND B.D_E_L_E_T_ <> '*' "
cQry__ += " AND A.TM0_FILFUN = B.RA_FILIAL "
cQry__ += " AND A.TM0_MAT = B.RA_MAT "
cQry__ += " AND B.RA_DEMISSA = '' "
cQry__ += " AND A.TM0_CPF = '" + cCpf__ + "' "
cQry__ := ChangeQuery(cQry__)
   
If Select("SZXNEW") > 0
      DbSelectArea("SZXNEW")
      DbCloseArea()
EndIF
   
TcQuery cQry__ New Alias "SZXNEW"

DbSelectArea("SZXNEW")
DbGotop()
ProcRegua(SZXNEW->(RecCount() ))
While SZXNEW->(!eof())
    cFil__  := SZXNEW->RA_FILIAL
    cMat__  := SZXNEW->RA_MAT
	cFich__ := SZXNEW->TM0_NUMFIC
    cProcs  := SZXNEW->RA_PROCES
SZXNEW->(DbSkip())
EndDo

If Select("SZXNEW") > 0
      DbSelectArea("SZXNEW")
      DbCloseArea()
EndIF

Return

Static Function fBscTNY()

Local cQryT__ := ""

cQryT__ := ""
cQryT__ += " SELECT MAX(TNY_NATEST) ULTNATEST FROM " + RETSQLNAME("TNY")
cQryT__ += " WHERE D_E_L_E_T_ <> '*' "
cQryT__ += " AND TNY_FILIAL = '" + cFilTny__ + "' "
cQryT__ := ChangeQuery(cQryT__)
   
If Select("SZONEW") > 0
      DbSelectArea("SZONEW")
      DbCloseArea()
EndIF
   
TcQuery cQryT__ New Alias "SZONEW"

DbSelectArea("SZONEW")
DbGotop()
ProcRegua(SZONEW->(RecCount() ))
While SZONEW->(!eof())
    nAtst__ := StrZero(Val(SZONEW->ULTNATEST) + 1,10)
SZONEW->(DbSkip())
EndDo

If Select("SZONEW") > 0
      DbSelectArea("SZONEW")
      DbCloseArea()
EndIF

Return

Static Function xSeqSr8x()

Local cQryT__   := ""
Local cQrtx_    := ""

cQryT__ := ""
//cQryT__ += " SELECT MAX(R8_SEQ) ULTSEQ, R8_DATAINI, R8_DATAFIM FROM " + RETSQLNAME("SR8")
cQryT__ += " SELECT MAX(R8_SEQ) ULTSEQ FROM " + RETSQLNAME("SR8")
cQryT__ += " WHERE D_E_L_E_T_ <> '*' "
cQryT__ += " AND R8_FILIAL = '" + cFil__ + "' "
cQryT__ += " AND R8_MAT = '" + cMat__ + "' "
cQryT__ := ChangeQuery(cQryT__)
   
If Select("SZR8NEW") > 0
      DbSelectArea("SZR8NEW")
      DbCloseArea()
EndIF
   
TcQuery cQryT__ New Alias "SZR8NEW"

DbSelectArea("SZR8NEW")
DbGotop()
ProcRegua(SZR8NEW->(RecCount() ))
While SZR8NEW->(!eof())
    nSqR8__ := StrZero(Val(SZR8NEW->ULTSEQ) + 1,03)
SZR8NEW->(DbSkip())
EndDo

If Select("SZR8NEW") > 0
      DbSelectArea("SZR8NEW")
      DbCloseArea()
EndIF

cQrtx_ := ""
cQrtx_ += " SELECT R8_DATAINI, R8_DATAFIM FROM " + RETSQLNAME("SR8")
cQrtx_ += " WHERE D_E_L_E_T_ <> '*' "
cQrtx_ += " AND R8_FILIAL = '" + cFil__ + "' "
cQrtx_ += " AND R8_MAT = '" + cMat__ + "' "
cQrtx_ += " AND R8_DATAINI >= '" + cDtaIni__ + "' AND R8_DATAFIM <= '" + cDtaIni__ + "' "
cQrtx_ := ChangeQuery(cQrtx_)
   
If Select("SZR8NW") > 0
      DbSelectArea("SZR8NW")
      DbCloseArea()
EndIF
   
TcQuery cQrtx_ New Alias "SZR8NW"

DbSelectArea("SZR8NW")
DbGotop()
ProcRegua(SZR8NW->(RecCount() ))
While SZR8NW->(!eof())
    lSr8Cnt__   := .T.
SZR8NW->(DbSkip())
EndDo

If Select("SZR8NW") > 0
      DbSelectArea("SZR8NW")
      DbCloseArea()
EndIF

Return

Static Function fGrvLg__()

Local x := 0 
Local nRet 		:= 0 
Local cAqRet__  := ""

cAqRet__ := "\system\integracao\atestados\ret\" + cDscEmp_ + "_log_atestado_"
cAqRet__ := cAqRet__ + "_" + DTOS(date())  + "_" + SUBSTR( TIME(), 1, 2) + SUBSTR( TIME(), 4, 2) + SUBSTR( TIME(), 7, 2) + ".TxT"
fErase(cAqRet__)

If File(cAqRet__)
	nRet:= 2
EndIf 
	
If nRet = 2
	Return Nil
EndIF
                  
fErase(cAqRet__)
nHandle	:= FCREATE(cAqRet__)

IF Ferror() # 0 .AND. nHandle = -1
	cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
	ConOut( "ScdImpTNY.: Atencao - Caminho Arq Invalido !") 
    Return
EndIF

aSort(aLog__,,,{ |x,y| x[1] < y[1] })  

For x := 1 To Len(aLog__)
	Fwrite(nHandle,aLog__[x,1]+";"+DtoC(aLog__[x,2])+";"+aLog__[x,3] + CHR(13)+CHR(10))
Next

Fclose(nHandle)

Return
