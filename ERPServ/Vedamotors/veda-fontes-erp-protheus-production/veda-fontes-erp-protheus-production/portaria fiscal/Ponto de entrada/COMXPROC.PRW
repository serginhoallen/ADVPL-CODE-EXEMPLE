#INCLUDE "RWMAKE.CH"
#Include 'Protheus.ch'
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  COMXPROC  ºAutor  Willian Wamser    º Data ³  02/09/20       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada utilizado para validação da geração de    º±±
±±ºDesc.     ³ Documentos via TOTVS Colaboração.                          º±±
±±ºObs.      ³ Na chamada do ponto de entrada a tabela SDS estará         º±±
±±ºObs.      ³ posicionada no registro referente ao documento a ser       º±±
±±ºObs.      ³ validado. Lógico: (.T.) para gerar o documento, (.F.)      º±±
±±ºObs.      ³ para não gerar o documento.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*

OBSERVAÇÃO: Removido as alterações para não afetar o sistema.

*/

User Function COMXPROC()

    Local lRet := .T.
    /*Local aArea:= GetArea()
    Local cCodFornec:=""
    Local cNomeForn:=""
    Local cLoja:=""
    Local cDocumento:=""
    Local cSerie:=""
    Local cQuery:=""
    Local cMensagem:=""

    cCodFornec:=SDS->DS_FORNEC
    cLoja:=SDS->DS_LOJA
    cDocumento:=SDS->DS_DOC
    cSerie:=SDS->DS_SERIE

    DBSelectArea("SA2")
    DBSetOrder(1)
    DBSeek(xFilial("SA2")+cCodFornec+cLoja)
    cNomeForn:=SA2->A2_NOME

    RestArea(aArea)

    cMensagem:="O CT-e de número "+AllTrim(cDocumento)+" de série "+AllTrim(cSerie)+" referente a transportadora "+AllTrim(cCodFornec)+"-"+AllTrim(cNomeForn)+" de loja "+AllTrim(cLoja)+" possui as seguintes chaves de NF-e referenciadas mas que não estão registradas nas notas de saídas, o CT-e não será importado."+;
    Chr(13)+Chr(10)+;
    Chr(13)+Chr(10)+;
    "Chaves:"+Chr(13)+Chr(10)

    //DT_FILIAL+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE

    cQuery+=" SELECT "
    cQuery+="     DT_CHVNFO, "
    cQuery+="     DT_NFORI, "
    cQuery+="     DT_SERIORI "
    cQuery+=" FROM "
    cQuery+="     "+RetSqlName("SDT")
    cQuery+=" WHERE "
    cQuery+="     DT_FORNEC='"+cCodFornec+"' "
    cQuery+="     AND "
    cQuery+="     DT_LOJA='"+cLoja+"' "
    cQuery+="     AND "
    cQuery+="     DT_DOC='"+cDocumento+"' "
    cQuery+="     AND "
    cQuery+="     DT_SERIE='"+cSerie+"' "
    cQuery+="     AND "
    cQuery+="     DT_FILIAL='"+xFilial("SDT")+"' "
    cQuery+="     AND "
    cQuery+="     D_E_L_E_T_<>'*' "

    If Select("QRYSDT") <> 0
        QRYSDT->(dbCloseArea())
    End

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSDT"

    While QRYSDT->(!Eof())

        IF(Empty(QRYSDT->DT_NFORI) .and. Empty(QRYSDT->DT_SERIORI))
            cMensagem+=AllTrim(QRYSDT->DT_CHVNFO)+Chr(13)+Chr(10)
            lRet:=.F.
        EndIf
        QRYSDT->(Dbskip())
    End

    If(!lRet)
        Aviso("Importação de CT-e via XML",cMensagem,{"Ok"})

        RecLock("SDS",.F.)
            SDS->DS_STATUS:="R"
        SDS->(MsUnlock())

    EndIf*/

Return lRet
