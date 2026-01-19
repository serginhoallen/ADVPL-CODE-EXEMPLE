#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOPCONN.CH'

User function UTC_EEC001(nTipo)
	Local     aPergs := {}
	Local     aRet := {}
	Local     cBoxProd := SPACE(15)
	Local bOK			:= {|| .T.}
	Local aButtons	:= {}
	Local lCentered	:= .T.
	Local nPosX		:= 0
	Local nPosY		:= 0
	Local oDlg			:= nil
	Local cLoad		:= "EEC_001.PRB"
	Local lCanSave	:= .T.
	Local lUserSave	:= .T.
	Local aFiliais := {"0101","0103"}
	aAdd(aPergs,{1,"Filial" ,Space(4),"@!"   ,"","","", 50,.T.}) // MV_PAR01
	aAdd(aPergs,{1,"Processo" ,Space(15),"@!"   ,"","","", 50,.T.})     // MV_PAR02
	aAdd(aPergs,{1,"Parcela" ,Space(15),"@!"   ,"","","", 50,.T.})     // MV_PAR03
	aAdd(aPergs,{1,"Num Titulo" ,Space(15),"@!"   ,"","","", 50,.F.})     // MV_PAR04
	aAdd(aPergs,{1,"Vl taxa",0,"@E 99,999,999.999999","","","", 50,.F.}) // MV_PAR05
	// 1 - MsGet [ParamBox]
	// [2] : Descrição
	// [3] : String contendo o inicializador do campo
	// [4] : String contendo a Picture do campo
	// [5] : String contendo a validação
	// [6] : Consulta F3
	// [7] : String contendo a validação When
	// [8] : Tamanho do MsGet
	// [9] : Flag .T./.F. Parâmetro Obrigatório ?

	If ParamBox(aPergs ,"Parametros ",aRet,bOK, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )
		If nTipo=0
			Processa({|| Liquidar()}, "Aguarde...")

		Elseif nTipo=1
			Processa({|| LimparDatas()}, "Aguarde...")
		Else
			Processa({|| AlteNUm()}, "Aguarde...")
		EndIf
	Else

	EndIf

return




Static function LimparDatas()


	Local aCab := {}
	Local aIntegra:= {}
	Local oDlg
	Local
	Local nOpc := 99
	Local aBaixa := {}
	lOCAL lControle:= .F.
	Private lMsErroAuto := .F.
	Private lMsHelpAuto := .F.//Indica que todas as mensagens de help devem ser direcionadas para o arquivo de log

	cEEC_FILIAL := PADR( MV_PAR01, TAMSX3("EEC_FILIAL")[1] )
	cEEQ_PREEMB := PADR( MV_PAR02, TAMSX3("EEQ_PREEMB")[1] )
	cEEQ_PARC   := PADR( MV_PAR03, TAMSX3("EEQ_PARC")[1] )
	cEEQ_FINNUM := PADR( MV_PAR04, TAMSX3("EEQ_FINNUM")[1] )
	cEEQ_TX     := PADR( MV_PAR05, TAMSX3("EEQ_TX")[1] )


	If Select( "EEQ" ) > 0
		EEQ->( dbCloseArea() )
	Endif

	dbSelectArea("EEQ")
	dbSetOrder(1)
	IF dbSeek(cEEC_FILIAL+cEEQ_PREEMB+cEEQ_PARC)
		RECLOCK("EEQ", .F.)
		EEQ->EEQ_PGT := CTOD(SPACE(8))
		EEQ->EEQ_FINNUM := ""
		EEQ->EEQ_DTCC:= CTOD(SPACE(8))
		EEQ->EEQ_DTCE:= CTOD(SPACE(8))
		EEQ->EEQ_SOL:= CTOD(SPACE(8))
		EEQ->EEQ_DTNEGO:= CTOD(SPACE(8))
		MSUNLOCK()
	EndIf


Return Nil


Static function Liquidar()
	Local aCab := {}
	Local aIntegra:= {}
	Local oDlg
	Local nOpc := 99
	Local aBaixa := {}
	lOCAL lControle:= .F.
	Local cCHVSE1 := ''
	Private lMsErroAuto := .F.
	Private lMsHelpAuto := .F.//Indica que todas as mensagens de help devem ser direcionadas para o arquivo de log

	cEEC_FILIAL := PADR( MV_PAR01, TAMSX3("EEC_FILIAL")[1] )
	cEEQ_PREEMB := PADR( MV_PAR02, TAMSX3("EEQ_PREEMB")[1] )
	cEEQ_PARC := PADR( MV_PAR03, TAMSX3("EEQ_PARC")[1] )
	cEEQ_FINNUM := PADR( MV_PAR04, TAMSX3("EEQ_FINNUM")[1] )
	cEEQ_TX := PADR( MV_PAR05, TAMSX3("EEQ_TX")[1] )

	If Select( "EEQ" ) > 0
		EEQ->( dbCloseArea() )
	Endif
	dbSelectArea("EEQ")
	dbSetOrder(1)
	IF dbSeek(cEEC_FILIAL+cEEQ_PREEMB+cEEQ_PARC)
		RECLOCK("EEQ", .F.)
		EEQ->EEQ_PGT := ddatabase
		IF VAL(cEEQ_TX) >0
			EEQ->EEQ_TX := VAL(cEEQ_TX)
			EEQ->EEQ_EQVL := VAL(cEEQ_TX)* EEQ->EEQ_VL
		EndIf
		IF !Empty(cEEQ_FINNUM)
			EEQ->EEQ_FINNUM := cEEQ_FINNUM
		EndIf
		MSUNLOCK()
	EndIf
	// Leef - Assis  21/09/20  14:25  - 49171
	aT_areas:=Getarea()
	dbSelectArea("SE1")
	dbSetOrder(1)
	SE1->(DbSeek(xFilial("SE1")+"EEC"+cEEQ_FINNUM+cEEQ_PARC))
	cCHVSE1:="EEC"+cEEQ_FINNUM+cEEQ_PARC+SE1->E1_TIPO
	if !(SE1->(eof()))
	   	if !(Empty((EEQ->EEQ_PGT)))   // somente se for o pagto final. 
	      	if (SE1->(E1_SALDO))>0.00 .and. (SE1->(E1_SALDO)<(SE1->(E1_VALOR)*0.001))   // Residuo menor que 0.1%   
    			MsgAlert("MSG P/ Denise (49171)" + cEEQ_FINNUM+" "+cEEQ_PARC+ " Ajustando Diferença.", "UTC_EEC001")
				U_LfRsE1(cCHVSE1)
		  	endif
	   	endif
    endif 
	RestArea(aT_areas)
	dbSelectArea("EEQ")
	/// fim ASSIS 49171
	If Select( "EEC" ) > 0
		EEC->( dbCloseArea() )
	Endif
	lControle:= .F.
	IF lControle = .F.
		dbSelectArea("EEC")
		DbSetOrder(1)
		If EEC->(DbSeek(cEEC_FILIAL+cEEQ_PREEMB))
			RECLOCK("EEC", .F.)
			EEC->EEC_STATUS:='A'
			EEC->EEC_STTDESC:='Cambio Contratado                                           '
			MSUNLOCK()
		EndIf
		If Select( "EEC" ) > 0
			EEC->( dbCloseArea() )
		Endif
	EndIf
	ApMsgInfo("Datas limpas com sucesso." )
Return Nil



Static function AlteNUm()
	Local aCab := {}
	Local aIntegra:= {}
	Local oDlg
	Local nOpc := 99
	Local aBaixa := {}
	lOCAL lControle:= .F.
	Private lMsErroAuto := .F.
	Private lMsHelpAuto := .F.//Indica que todas as mensagens de help devem ser direcionadas para o arquivo de log

	cEEC_FILIAL := PADR( MV_PAR01, TAMSX3("EEC_FILIAL")[1] )
	cEEQ_PREEMB := PADR( MV_PAR02, TAMSX3("EEQ_PREEMB")[1] )
	cEEQ_PARC := PADR( MV_PAR03, TAMSX3("EEQ_PARC")[1] )
	cEEQ_FINNUM := PADR( MV_PAR04, TAMSX3("EEQ_FINNUM")[1] )
	cEEQ_TX := PADR( MV_PAR05, TAMSX3("EEQ_TX")[1] )

	If Select( "EEQ" ) > 0
		EEQ->( dbCloseArea() )
	Endif

	dbSelectArea("EEQ")
	dbSetOrder(1)
	IF dbSeek(cEEC_FILIAL+cEEQ_PREEMB+cEEQ_PARC)
		RECLOCK("EEQ", .F.)
		EEQ->EEQ_FINNUM := cEEQ_FINNUM
		MSUNLOCK()
	EndIf


Return Nil




