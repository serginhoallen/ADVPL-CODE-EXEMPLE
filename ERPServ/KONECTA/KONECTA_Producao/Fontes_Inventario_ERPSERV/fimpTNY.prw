#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE 'Protheus.ch'
//#INCLUDE 'FWMVCDef.ch'
#INCLUDE "TOPCONN.CH"

*----------------------------------*
//FUNCAO UTILIZADA PARA ATESTADO //
*----------------------------------*
User Function fimptny()
       
Private aDds__ := {}
Private aMed_  := {}
Private lFez__ := .F.
Private dDta__ := "" //Dtos(Firstday(Date()))

If MsgYesNo("Confirma a execucao da inclusao em lote dos Atestados ?")	
	//If MsgYesNo("Voce deve estar logado na filial que deseja importar os dados. Deseja prosseguir ?")	
		//CARREGANDO OS DADOS A AJUSTAR
		MsAguarde({|lEnd| fCarDds3_(@lEnd)},"Executando...","Integrando arquivo de atestados...",.T.)
	//EndIf
EndIf     

Aviso( "Atencao", "Rotina concluida!", { "OK" } ) 
Return Nil

//CARREGANDO OS CPF A AJUSTAR
Static Function fCarDds3_(lEnd)

//INCLUINDO DADOS NO ARRAY 
fIncDds__()

//VALIDANDO O CADASTRO MEDICO
fVldTMK()

//CHAMANDO A ROTINA OFICIAL
U_fgrvFM(aDds__)

Return

Static Function fIncDds__()

Local cArqAtu 		:= "C:\TEMP\ATESTADOLOTE.TXT"
Local __cEDILinTxt  := ""
Local nPMed         := 0 
Local lCons__		:= .F.

If ! File(cArqAtu)
	Help(" ",1,"A210NOPEN")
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

