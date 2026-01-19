#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} CMA150AMNU
Ponto de Entrada para adicionar rotina de Bloqueio e Desbloqueio 
de armazém

@type function
@author Rafael Scheibler
@since 10/12/2020
@version P12.1.25

@return _lRet
/*/

User Function CMA150AMNU()

Local aRotina  := {} //PARAMIXB[1]
Local cUserLog := RetCodUsr()

//Se o Usuário tem permissão adiciona as rotinas no menu "Outras Ações"
IF cUserLog $ Alltrim(GETMV("ES_USRBARM")) .and. FUNNAME() == "AGRA045"
    aAdd( aRotina, { "Bloqueio Arm.", "U_KLLbArm()" , 0, 4, 0, Nil } )  
    aAdd( aRotina, { "Desbloq. Arm.", "U_KLLdbArm()", 0, 4, 0, Nil } ) 
ENDIF

Return (aRotina)


//Rotina de Bloqueio do Armazém
User Function KLLbArm()

Local cSituacao := NNR->NNR_MSBLQL

if cSituacao == "1"
    MsgAlert("Armazém já está bloqueado","ATENCAO")
else
    Reclock("NNR",.F.)
        NNR->NNR_MSBLQL := "1"
    MSUnlock()
    MsgInfo("Armazém " + NNR_CODIGO + " bloqueado!","INFO")
endif

Return

//Rotina para Desbloqueio do Armazém
User Function KLLdbArm()

Local cSituacao := NNR->NNR_MSBLQL

if cSituacao == "2" .or. EMPTY(cSituacao)
    MsgAlert("Armazém já está desbloqueado","ATENCAO")
else
    Reclock("NNR",.F.)
        NNR->NNR_MSBLQL := "2"
    MSUnlock()
    MsgInfo("Armazém " + NNR_CODIGO + " desbloqueado!","INFO")
endif

Return
