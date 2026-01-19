#Include 'RwMake.ch'
#Include 'Protheus.ch'
// Machado - Leef - 19/07/2022 - Impede que se altere pedidos gerados por empenho. 
User Function MT410ACE
    Local aArea    := GetArea()
    Local lContinua:= .T.  
    Local nOpc     := PARAMIXB[1]
    Local lResiduo := IsInCallStack('MA410RESID')
    //Se for inclusão, visualização, resíduo ou exclusao, permite continuar
    If (nOpc == 3) .Or. (nOpc == 2) .Or. (lResiduo) .or. (nOpc == 1)
        lContinua := .T.
       //Senão, mostra mensagem ao usuário
    Else
       if !empty(sc5->c5_lccont)
          MsgAlert("Pedido De Empenho não pode ser manipulado!", "Atenção")
          lContinua := .F.
       endif    
    Endif
    RestArea(aArea)
Return lContinua
