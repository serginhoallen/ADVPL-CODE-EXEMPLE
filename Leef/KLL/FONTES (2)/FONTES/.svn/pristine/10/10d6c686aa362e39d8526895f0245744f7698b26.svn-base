#INCLUDE "TOTVS.ch"

/*/{Protheus.doc} MT110LOK
PE executado na validação da linha na tela de Solicitação de Compra.
@type function
@version 12.1.27
@author Jorge Alberto - Solutio
@since 20/01/2022
@return logical, .T. para linha correta ou .F. para que não pode passar para o próximo item.
/*/
User Function MT110LOK()

    Local lOk      := PARAMIXB[1]
    Local nPObs    := aScan(aHeader,{|x| Trim(x[2])=="C1_OBS"})
    //Local dEmissao := PARAMIXB[2]
    
    If ( Empty( aCols[n, nPObs] ) .And. .NOT. Empty( cUnidReq ) )
        lOk := .F.
        MsgAlert( 'Quando informado o campo "Unid. Requis.", deverá ser justificada a solicitação no campo "Observacao"', "Solicitação CAPEX" )
    EndIf

Return( lOk )
