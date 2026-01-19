#INCLUDE "protheus.ch"

User Function DL150BEX()
************************
Local nOpcao := PARAMIXB[1]
Local lRet := .T.
Local cPerg:="VDDL150"
Local aSave:=GetArea()

DbSelectArea("ZCD")

If nOpcao == 1 .and. DCF->DCF_ORIGEM=="SC9" //-- Execução do Serviço
    fAjusteSX1(cPerg)
    If Pergunte(cPerg,.T.).and.!Empty(mv_par01)
        ZCD->(DBSetOrder(1))
        If ZCD->(DBSeek(xFilial("ZCD")+PADR(DCF->DCF_DOCTO,6)))
            ReClock("ZCD",.f.)
            ZCD->ZCD_USUARI:=mv_par01
            ZCD->(MSUnlock())
        Else
            ReClock("ZCD",.T.)
            ZCD->ZCD_FILIAL:=xFilial("ZCD")
            ZCD->ZCD_DOC:=DCF->DCF_DOCTO
            ZCD->ZCD_USUARI:=mv_par01
            ZCD->(MSUnlock())
        Endif 
    Endif


    Pergunte("DLA150",.F.)
EndIf

RestArea(aSave)

Return lRet


Static Function fAjusteSX1(cPerg)
*********************************

u_XPutSx1(cPerg,"01","Usuário"			,""	,""	,"mv_ch5","C",06,0,0,"G","",""		,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""},"")


Return 

