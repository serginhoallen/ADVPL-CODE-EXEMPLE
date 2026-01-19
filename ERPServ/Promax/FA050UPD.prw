#include "totvs.ch"

User Function FA050UPD()

    Local lRet    := .T. 
    Local cTitulo := "FA050UPD"
    Local cHelp := ""
    Local aSolucao := {}

    cHelp    := "Estou no PE FA050UPD do título!"
    aSolucao := {"Com esse Ponto de Entrada, podemos pré-validar a INCLUSÃO/ALTERAÇÃO/EXCLUSÃO do título. "}
    Help( NIL, NIL, cTitulo, NIL, cHelp, 1, 0, NIL, NIL, NIL, NIL, NIL, aSolucao )


Return lRet
