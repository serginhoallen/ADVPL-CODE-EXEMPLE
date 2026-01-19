#Include "TOTVS.ch"
#Include "TopConn.ch"
//-------------------------------------------------------------------
/*/{Protheus.doc} FCIPROC001
Ponto de entrada na rotina de geração dos dados da FCI (FISA061)
@author  Geison Cargnin
@since   19/08/2022
@version 1.0
/*/
//-------------------------------------------------------------------
User Function FCIPROC001()
***************************
Local aRetFCI := Array(2)
Local cProdFCI := ParamIxb[1]
Local cQryFCI := ""
Local cTpProd := SuperGetMV("VD_FCITPPR",,"PA#ME")

cQryFCI := "SELECT B1_COD, B1_PRV1, B1_YPERFCI "
cQryFCI += "FROM "+RetSQLName("SB1")+" SB1 "
cQryFCI += "WHERE B1_FILIAL = '"+xFilial("SB1")+"' "
cQryFCI += "AND B1_COD = '"+cProdFCI+"' "
cQryFCI += "AND B1_TIPO IN "+FormatIN(cTpProd,"#")+" "
cQryFCI += "AND SB1.D_E_L_E_T_<>'*' "

If Select("QRYFCI")<> 0
    QRYFCI->(DbCloseArea())
End 

TCQuery cQryFCI Alias "QRYFCI" New

If QRYFCI->(!Eof())
    aRetFCI[1] := (QRYFCI->B1_PRV1*QRYFCI->B1_YPERFCI)/100   // CFD_VPARIM 
    aRetFCI[2] := QRYFCI->B1_PRV1     // CFD_VSAIIE
Else 
    aRetFCI[1] := 0
    aRetFCI[2] := 0
EndIf 

Return aRetFCI

//Produtos para TESTE
/*
007520         
0070-75-294
0070-75-251
0070-75-516
0070-75-518
