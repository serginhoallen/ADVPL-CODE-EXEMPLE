#Include "Protheus.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} PEMONCAB 

@Type           Ponto de Entrada disparado nos eventos de geração da Pré-Nota. 
                Por exemplo: U_MONNFNF1 / U_MONNF046 ...

@Description    Atualiza campo personalizado F1_ZZTPPGT com o
                tipo de pagamento (Boleto ou Depósito) e F1_COND com
                condição de pagamento.
                Ambas as informações são inseridas no PE PEMONTOK

@param          aCab - Array {CAMPOS,VALOR, NIL} SF1 "ExecAuto"
@author	        Joaquim Novaes
@since 	        08/11/2024
@version        P12
/*/
//------------------------------------------------------------------- 

User Function PEMONCAB(aCab)

	If Type('_cTipoPag') == 'C'
	    aAdd(aCab, { "F1_ZZTPPGT" , _cTipoPag, Nil })
    EndIf
    If Type('_cF1_COND') == 'C'
	    aAdd(aCab, { "F1_COND"    , _cF1_COND, Nil }) 
    EndIf
    If Type('_cTipoChamado') == 'C'
	    aAdd(aCab, { "F1_ZZTPCHA" , _cTipoChamado, Nil })
    EndIf
    If Type('_cNumChamado') == 'C'
	    aAdd(aCab, { "F1_ZZCHAMA"    , _cNumChamado, Nil }) 
    EndIf

Return(aCab)
