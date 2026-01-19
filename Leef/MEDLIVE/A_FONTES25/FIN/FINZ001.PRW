#INCLUDE "protheus.ch"
/*/{Protheus.doc} FINZ001
P.E. O ponto de entrada F100BROW sera executado antes do browse da movimentacao bancaria.
@type function
@version  

@author Paulo Soares
@since 06/12/2021
@return variant, return_description
/*/

USER FUNCTION FINZ001()

	Static oGetBem
	Static cGetBem := 'MEDILAR IMP. DIST. PROD. MED. HOSPITALARES'
	Static oGetDtcred
	Static dGetDtcred := ctod("  /  /  ")
	Static oGetDoc
	Static cGetDoc := padr(' ' ,tamsx3('E5_DOCUMEN')[1])
	Static oGetHis
	Static cGetHis := padr(' ' ,tamsx3('E5_HISTOR')[1])
	Static oGetTpMov
	Static cGetTpMov := "TB"
	Static oGetValor
	Static cGetValor := 0
	Static oGetXAgencia
	Static cGetXAgencia := padr(' ' ,tamsx3('A6_AGENCIA')[1])
	Static oGetxBanco
	Static cGetxBanco := padr(' ' ,tamsx3('A6_COD')[1])
	Static oGetXConta
	Static cGetXConta := padr(' ' ,tamsx3('A6_NUMCON')[1])
	Static oGetXNat
	Static cGetXNat := padr(' ' ,tamsx3('A6_COD')[1])
	Static oGetYAgencia
	Static cGetYAgencia := padr(' ' ,tamsx3('A6_AGENCIA')[1])
	Static oGetYBanco
	Static cGetYBanco :=padr(' ' ,tamsx3('A6_COD')[1])
	Static oGetYConta
	Static cGetYConta := padr(' ' ,tamsx3('A6_NUMCON')[1])
	Static oGetYNat
	Static cGetYNat := padr(' ' ,tamsx3('A6_COD')[1])
	Static oGroup1
	Static oGroup2
	Static oGroup3
	Static oSay5
	Static oSay6
	Static oSay7
	Static oSay8
	Static oSayAgencia
	Static oSayBanco
	Static oSayConta
	Static oSayDtaCred
	Static oSayDtCredito
	Static oSayNat
	Static oSayValor
	Static oSayXagecia
	Static oSayXConta
	Static aButtons := {}
	Static oSayXNatureza
	Static oDlg
	Static cFilX
	Static cFily
	Static bConfirma
	Static cCotaXCredito
	Static cCotaXDebito
	Static cCotaYCredito
	Static cCotaYDebito

	DEFINE MSDIALOG oDlg TITLE "Transferência entre c/c Fil" FROM 000, 000  TO 500, 570 COLORS 0, 16777215 PIXEL

	@ 056, 005 GROUP oGroup1 TO 096, 280 PROMPT "Origem" OF oDlg COLOR 0, 16777215 PIXEL
	@ 067, 010 SAY oSayxBanco PROMPT "Banco"   SIZE 025, 007 OF  oDlg  COLORS 0, 16777215 PIXEL
	@ 075, 010 MSGET oGetxBanco VAR cGetxBanco SIZE 045, 010 F3 "SA6ORI" OF oDlg COLORS 0, 16777215 HASBUTTON PIXEL VALID fGetOri()
	@ 067, 060 SAY oSayXagecia PROMPT "Agencia" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 067, 110 SAY oSayXConta PROMPT "Conta" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 067, 159 SAY oSayXNatureza PROMPT "Natureza" SIZE 040, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 075, 062 MSGET oGetXAgencia VAR cGetXAgencia SIZE 045, 010 When .F.  OF oDlg COLORS 0, 16777215 PIXEL
	@ 075, 112 MSGET oGetXConta VAR cGetXConta SIZE 045, 010 When .F.  OF oDlg COLORS 0, 16777215 PIXEL
	@ 075, 165 MSGET oGetXNat VAR cGetXNat SIZE 100, 010  F3 "SED" When .F.  OF oDlg COLORS 0, 16777215 HASBUTTON  PIXEL
	@ 100, 005 GROUP oGroup2 TO 140, 280 PROMPT "Destino" OF oDlg COLOR 0, 16777215 PIXEL
	@ 111, 010 SAY oSayBanco PROMPT "Banco" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 120, 010 MSGET oGetYBanco VAR cGetYBanco  F3 "SA6ORI" SIZE 045, 010 OF oDlg COLORS 0, 16777215 PIXEL VALID fGetDes()
	@ 111, 059 SAY oSayAgencia PROMPT "Agencia" SIZE 025, 007  OF oDlg COLORS 0, 16777215 PIXEL
	@ 111, 112 SAY oSayConta PROMPT "Conta" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 111, 161 SAY oSayNat PROMPT "Natureza" SIZE 040, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 120, 062 MSGET oGetYAgencia VAR cGetYAgencia SIZE 045, 010 When .F.  OF oDlg COLORS 0, 16777215 PIXEL
	@ 120, 115 MSGET oGetYConta VAR cGetYConta SIZE 045, 010 When .F. OF oDlg COLORS 0, 16777215 PIXEL
	@ 120, 167 MSGET oGetYNat VAR cGetYNat SIZE 100, 010  F3 "SED" When .F.  OF oDlg COLORS 0, 16777215 HASBUTTON PIXEL
	@ 143, 005 GROUP oGroup3 TO 240, 280 OF oDlg COLOR 0, 16777215 PIXEL
	@ 155, 009 SAY oSayDtaCred PROMPT "Data Credito" SIZE 050, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 164, 010 MSGET oGetDtcred VAR dGetDtcred SIZE 045, 010 OF oDlg COLORS 0, 16777215 PIXEL  HASBUTTON
	@ 155, 060 SAY oSayValor PROMPT "Valor" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 163, 060 MSGET oGetValor VAR cGetValor PICTURE  "@E 999,999.99" SIZE 045, 010 OF oDlg COLORS 0, 16777215 PIXEL HASBUTTON
	@ 155, 113 SAY oSay5 PROMPT "Tipo Mov." SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 155, 162 SAY oSay6 PROMPT "Numero Doc." SIZE 050, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 163, 112 MSGET oGetTpMov VAR cGetTpMov SIZE 045, 010 When .F.  OF oDlg COLORS 0, 16777215 PIXEL
	@ 164, 162 MSGET oGetDoc VAR cGetDoc SIZE 095, 010 OF oDlg COLORS 0, 16777215 PIXEL
	@ 178, 012 SAY oSay7 PROMPT "Historico" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 187, 010 MSGET oGetHis VAR cGetHis SIZE 250, 010 OF oDlg COLORS 0, 16777215 PIXEL
	@ 203, 010 SAY oSay8 PROMPT "Beneficioario" SIZE 050, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 212, 010 MSGET oGetBem VAR cGetBem SIZE 250, 010 OF oDlg COLORS 0, 16777215 PIXEL

	bConfirma := {|| (fGrava()) } //--

	ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,bConfirma,{||oDlg:End()},,@aButtons))

	// ACTIVATE MSDIALOG oDlg CENTERED
Return nil


Static Function fGrava()

	Local aFINA100:={}
	PRIVATE lMsErroAuto := .F.

	If Vazio( )
		FWAlertInfo("Banco origem não pode ser vazio", "ATENÇÃO")
	ElseIf Vazio(cGetyBanco)
		FWAlertInfo("Banco destino não pode ser vazio", "ATENÇÃO")
	ElseIf Vazio(cGetValor)
		FWAlertInfo("Valor  não pode ser vazio", "ATENÇÃO")
	ElseIf Vazio(dGetDtcred)
		FWAlertInfo("Data não pode ser vazio", "ATENÇÃO")
	ElseIf Vazio(cCotaxCredito)
		FWAlertInfo("Varifique o cadastro do banco, conta credito em vazia", "ATENÇÃO")
	ElseIf Vazio(cCotayCredito)
		FWAlertInfo("Varifique o cadastro do banco, conta credito em vazia", "ATENÇÃO")
	ElseIf Vazio(cCotaxDebito)
		FWAlertInfo("Varifique o cadastro do banco, conta debito em vazia", "ATENÇÃO")
	ElseIf Vazio(cCotayDebito)
		FWAlertInfo("Varifique o cadastro do banco, conta debito em vazia", "ATENÇÃO")
	Else
// PAGAR 
		_cFilBkp := cFilAnt
		cFilAnt:=cFilX
		BEGIN TRANSACTION
			AADD(aFINA100,{"E5_DATA" ,dDataBase ,Nil})
			AADD(aFINA100,{"E5_MOEDA" ,'M1' ,Nil})
			AADD(aFINA100,{"E5_VALOR" ,cGetValor ,Nil})
			AADD(aFINA100,{"E5_NATUREZ" ,cGetXNat ,Nil})
			AADD(aFINA100,{"E5_BANCO" ,cGetxBanco ,Nil})
			AADD(aFINA100,{"E5_AGENCIA" ,cGetXAgencia ,Nil})
			AADD(aFINA100,{"E5_DEBITO" ,cCotaxCredito,Nil})
			AADD(aFINA100,{"E5_CREDITO" ,cCotaxDebito ,Nil})
			AADD(aFINA100,{"E5_CONTA" ,cGetXConta ,Nil})
			AADD(aFINA100,{"E5_BENEF" ,cGetBem ,Nil})
			AADD(aFINA100,{"E5_HISTOR" ,cGetHis ,Nil})
			AADD(aFINA100,{"E5_TIPODOC" ,'TR' ,Nil})
			MSExecAuto({|x,y,z| FinA100(x,y,z)},0,aFINA100,3)
			If lMsErroAuto
				MostraErro()
			Else
				// RECEBER
				aFINA100:={}
				cFilAnt:=cFily
				AADD(aFINA100,{"E5_DATA" ,dDataBase ,Nil})
				AADD(aFINA100,{"E5_MOEDA" ,'M1' ,Nil})
				AADD(aFINA100,{"E5_VALOR" ,cGetValor ,Nil})
				AADD(aFINA100,{"E5_NATUREZ" ,cGetYNat ,Nil})
				AADD(aFINA100,{"E5_BANCO" ,cGetYBanco ,Nil})
				AADD(aFINA100,{"E5_AGENCIA" ,cGetYAgencia ,Nil})
				AADD(aFINA100,{"E5_DEBITO" ,cCotaYCredito ,Nil})
				AADD(aFINA100,{"E5_CREDITO" ,cCotaYDebito ,Nil})
				AADD(aFINA100,{"E5_CONTA" ,cGetYConta ,Nil})
				AADD(aFINA100,{"E5_BENEF" ,cGetBem ,Nil})
				AADD(aFINA100,{"E5_HISTOR" ,cGetHis ,Nil})
				AADD(aFINA100,{"E5_TIPODOC" ,'TR' ,Nil})
				MSExecAuto({|x,y,z| FinA100(x,y,z)},0,aFINA100,4)
				If lMsErroAuto
					MostraErro()
				Else
					FWAlertSuccess("Mensagem de sucesso", "Sucesso")
					oDlg:End()
				EndIf
			EndIf
		END TRANSACTION
		cFilAnt := _cFilBkp
	EndIf

Return nil

Static Function fGetOri()
	Local lRet:=.F.

	If ExistChav("SA6", xFilial("SA6")+padr(cGetxBanco ,tamsx3('A6_AGENCIA')[1]))
		lRet:=.F.
	EndIf
	If  (!Vazio(SA6->A6_COD))
		cGetXAgencia:=SA6->A6_AGENCIA
		cGetXConta:=SA6->A6_NUMCON
		cGetXNat:='41211'
		cFilX:=SA6->A6_FLBANCO
		cCotaXCredito:= SA6-> A6_BCONTAC
		cCotaXDebito:= SA6->A6_BCONTAD

		lRet:=.T.

	Else
		lRet:=.F.
	EndIf
Return lRet
Static Function fGetDes()

	Local lRet:=.T.
	If ExistChav("SA6", xFilial("SA6")+padr(cGetYBanco ,tamsx3('A6_AGENCIA')[1]))
		lRet:=.F.
	EndIf
	If  (!Vazio(SA6->A6_COD))
		cGetYAgencia:=SA6->A6_AGENCIA
		cGetYConta:=SA6->A6_NUMCON
		cGetYNat:='41211'
		cFily:=SA6->A6_FLBANCO
		cCotaYCredito:= SA6-> A6_BCONTAC
		cCotaYDebito:= SA6->A6_BCONTAD
		lRet:=.T.
	Else
		lRet:=.F.
	EndIf
Return lRet


