#INCLUDE "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "PARMTYPE.CH"

/*/{Protheus.doc} KLLC6POSI()
Rotina de inicialização do campo C6_POSIPI - Erro na MATA712

@type function
@author Rafael Scheibler
@since 08/09/2021 
@version P12.1.25

@return null
/*/
User Function KLLC6POSI()

Local cRet := ""

IF "MATA712" $ FUNNAME()

    IF TYPE("C6_PRODUTO") <> "U"
        cRet := Posicione("SB1",1,xFilial("SB1")+SC6->C6_PRODUTO,"SB1->B1_POSIPI")
    ELSE
        cRet := ""
    ENDIF
ELSE
    IF "MATA410" $ FUNNAME() .AND. INCLUI .AND. (TYPE("CCADASTRO") <> "U" .AND. "COPIAR" $ UPPER(CCADASTRO))
        cRet := Posicione("SB1",1,xFilial("SB1")+GDFieldGet("C6_PRODUTO",Len(aCols)),"SB1->B1_POSIPI")
    ELSEIF "MATA410" $ FUNNAME() .AND. !INCLUI
        cRet := Posicione("SB1",1,xFilial("SB1")+GDFieldGet("C6_PRODUTO",Len(aCols)),"SB1->B1_POSIPI")
    ELSE
        cRet := " "
    ENDIF
ENDIF

Return cRet
