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
	Local aRet			:=	{}
	Local aParamBox 	:= {}
	Local aTipoPag		:= {"","B=Boleto","D=Depósito"}
	Local cTipoPag		:= ""
    Local cF1_COND      := CriaVar("F1_COND",.F.)
    
    AADD(aParamBox, {1,"Condição Pagamento", cF1_COND,"","ExistCpo('SE4')","SE4","",30,.T.})
    AADD(aParamBox, {2,"Tipo de Pagamento" , cTipoPag, aTipoPag	,70		, ".T."	,.T.})

    While Empty(cTipoPag)
        If ParamBox(aParamBox, "Parâmetros", @aRet, { || .T.}, , lCentered, , , , cLoad, lCanSave, lUserSave)
            cF1_COND := aRet[1]
            cTipoPag := aRet[2]
        EndIf

        If !( cTipoPag $ "DB" ) .OR. Empty(cF1_COND)
            Aviso("Atenção!!!","Informações da tela de parâmetros são obrigatórias.",{"Ok"})
        EndIf
    End

    aAdd(aCab, { "F1_ZZTPPGT" , cTipoPag, Nil })
    aAdd(aCab, { "F1_COND"    , cF1_COND, Nil })

Return(aCab)
