#include "Protheus.ch"
#include "TopConn.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BOLPEMAIL

PE para complementar os emails, conforme gestor de boletos

@author	Joaquim Novaes Junior
@since	05/02/2021
@version P12

/*/
//-------------------------------------------------------------------

User Function BOLPEMAIL(cEmail)

    Local aAreaAC8 := AC8->(GetArea())
    Local aAreaSU5 := SU5->(GetArea())

    cEmail := AllTrim(cEmail)

    SU5->(dbSetOrder(1))  //Código de Contato
    AC8->(dbSetOrder(2))  //Entidade + Filial Entidade + Código Entidade + Contato

    If AC8->(dbSeek(xFilial("AC8")+"SA1"+SA1->A1_FILIAL+SA1->(A1_COD+A1_LOJA)))
        While !AC8->(Eof()) .AND. AllTrim(AC8->(AC8_FILIAL+AC8_ENTIDA+AC8_FILENT+AC8_CODENT)) == xFilial("AC8")+"SA1"+SA1->A1_FILIAL+SA1->(A1_COD+A1_LOJA)
            If SU5->(dbSeek(xFilial("SU5")+AC8->AC8_CODCON))
                cEmail += IIF(Empty(cEmail),"",";")+AllTrim(SU5->U5_EMAIL)
            EndIf
            
            AC8->(dbSkip())
        End
    EndIf

    RestArea(aAreaAC8)
    RestArea(aAreaSU5)

Return(cEmail)
