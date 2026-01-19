#Include "Protheus.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} PEMONCAB 

@Type           Ponto de Entrada disparado nos eventos de geração da Pré-Nota. 
                Por exemplo: U_MONNFNF1 / U_MONNF046 ...

@Description    Atualiza campo personalizado F1_ZZTPPGT com o
                tipo de pagamento (Boleto ou Depósito)

@param          aCab - Array {CAMPOS,VALOR, NIL} SF1 "ExecAuto"
@author	        Joaquim Novaes
@since 	        08/11/2024
@version        P12
/*/
//------------------------------------------------------------------- 

User Function PEMONCAB(aCab)

	Local cLoad			:= "PEMONCAB"
	Local lCanSave		:=	.F.
	Local lUserSave		:=	.F.
	Local lCentered		:= 	.T.
	Local bGetParams	:= {||GetParams(aRet)}
	Local aRet			:=	{}
	Local aParamBox 	:= {}
	Local aTipoPag		:= {"","B=Boleto","D=Depósito"}
	Local cTipoPag		:= ""
	Local cF1_COND      := CriaVar("F1_COND",.F.)
	Local cA2_BANCO     := CriaVar("A2_BANCO",.F.)
	Local cA2_AGENCIA   := CriaVar("A2_AGENCIA",.F.)
	Local cA2_DVAGE     := CriaVar("A2_DVAGE",.F.)
	Local cA2_NUMCON    := CriaVar("A2_NUMCON",.F.)
	Local cA2_DVCTA     := CriaVar("A2_DVCTA",.F.)
    Local cF1_FORNECE := cFornece
    Local cF1_LOJA    := cLoja
    Local cAtualiza_Banco := ".T."
    Local aAreaSA2 := SA2->(GetArea())

    //Pesquisa se Fornecedor/Loja possui banco, agência e conta informados
    SA2->(dbSetOrder(1))
    SA2->(dbSeek(xFilial("SA2")+cF1_FORNECE+cF1_LOJA))
    cA2_BANCO   := SA2->A2_BANCO
    cA2_AGENCIA := SA2->A2_AGENCIA
    cA2_DVAGE   := SA2->A2_DVAGE
    cA2_NUMCON  := SA2->A2_NUMCON
    cA2_DVCTA   := SA2->A2_DVCTA

    If !Empty(cA2_BANCO) .AND. !Empty(cA2_AGENCIA) .AND. !Empty(cA2_NUMCON)
        cAtualiza_Banco := ".F."
    EndIf

	AADD(aParamBox, {1,"Condição Pagamento", cF1_COND,"","ExistCpo('SE4')","SE4",".T.",30,.T.})
	AADD(aParamBox, {1,"Banco"             , cA2_BANCO,"",".T.","SA6",cAtualiza_Banco,30,.T.})
	AADD(aParamBox, {1,"Cod Agência"       , cA2_AGENCIA,"",".T.","",cAtualiza_Banco,60,.T.})
	AADD(aParamBox, {1,"Cta Corrente"      , cA2_NUMCON,"",".T.","",cAtualiza_Banco,80,.T.})
    AADD(aParamBox, {1,"DV Ag Cnab"        , cA2_DVAGE,"",".T.","",cAtualiza_Banco,30,.F.})
	AADD(aParamBox, {1,"DV Cta Cnab"       , cA2_DVCTA,"",".T.","",cAtualiza_Banco,30,.F.})
	AADD(aParamBox, {2,"Tipo de Pagamento" , cTipoPag, aTipoPag	,70		, ".T."	,.T.})

	While Empty(cTipoPag)
		If ParamBox(aParamBox, "Parâmetros", @aRet, bGetParams, , lCentered, , , , cLoad, lCanSave, lUserSave)
			cF1_COND    := aRet[1]
			cTipoPag    := aRet[7]
            cA2_BANCO   := aRet[2]
            cA2_AGENCIA := aRet[3] 
            cA2_NUMCON  := aRet[4]
            cA2_DVAGE   := aRet[5]
            cA2_DVCTA   := aRet[6]

            //Se foi informado dados bancários, Grava em SA2
            If &cAtualiza_Banco
                If SA2->(RecLock("SA2",.F.))
                    SA2->A2_BANCO   := cA2_BANCO
                    SA2->A2_AGENCIA := cA2_AGENCIA
                    SA2->A2_DVAGE   := cA2_DVAGE
                    SA2->A2_NUMCON  := cA2_NUMCON
                    SA2->A2_DVCTA   := cA2_DVCTA
                    MsUnlock()
                EndIf
            EndIf
		EndIf

		If !( cTipoPag $ "DB" ) .OR. Empty(cF1_COND)
			Aviso("Atenção!!!","Informações da tela de parâmetros são obrigatórias.",{"Ok"})
		EndIf
	End

	aAdd(aCab, { "F1_ZZTPPGT" , cTipoPag, Nil })
	aAdd(aCab, { "F1_COND"    , cF1_COND, Nil })

    RestArea(aAreaSA2)

Return(aCab)


//-------------------------------------------------------------------
/*/{Protheus.doc} GetParams

Validação dos Parâmetros informados.

@author	Joaquim Novaes Junior
@since	05/12/2024
@version P12

/*/
//-------------------------------------------------------------------
Static Function GetParams(aRet)

	Local lRet := .T.
	Local cA2_BANCO     := aRet[2]
	Local cA2_AGENCIA   := aRet[3]
	Local cA2_NUMCON    := aRet[4]
    Local aAreaSA6 := SA6->(GetArea())
	
    SA6->(dbSetOrder(1))
    If !SA6->(dbSeek(xFilial("SA6")+cA2_BANCO+cA2_AGENCIA+cA2_NUMCON))
        Aviso("Atenção!!!","Banco, Agência e Conta informados não existe cadastrado.",{"Ok"})
        lRet := .F.
    EndIf

    RestArea(aAreaSA6)

Return(lRet)
