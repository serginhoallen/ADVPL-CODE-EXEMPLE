#INCLUDE "TOTVS.CH"

class Manutencao from ManutencaoCtrl

    data cNomeCli   as String
    data cLocalCli  as String
    data cEstCli    as String
    data aItens     as Array
    data nQtdKm     as Integer
    data nValKm     as Integer
    data vlrTotal   as Integer

    data cCodEqp  as String
    data cCodCli  as String
    data cLojaCli as String

    Method new() Constructor
    Method Set()
    Method GetResult()
    Method ValorTotal()
endClass

Method new() class Manutencao

    ::cNomeCli  := ""
    ::cLocalCli := ""
    ::aItens    := {}
    ::nQtdKm    := 0
    ::nValKm    := 0
    ::vlrTotal  := 0

    ::cCodEqp  := ""
    ::cCodCli  := ""
    ::cLojaCli := ""
    ::cEstCli  :=""

    Return

Method Set(cCodEqp,cCodCli,cLojaCli) class Manutencao
    ::cCodEqp  := cCodEqp
    ::cCodCli  := cCodCli
    ::cLojaCli := cLojaCli
    Return

Method GetResult() class Manutencao

    Local lRet := .F.

    If !empty(::cCodEqp) .and.;
            !empty(::cCodCli) .and.;
            !empty(::cLojaCli)

        If _Super:GetInfoKm(::cCodCli,::cLojaCli)
            If _Super:GetInfoItens(::cCodEqp)
                lRet        := .T.
                ::aItens    := _Super:getItens()
                ::cNomeCli  := _Super:getNomeCli()
                ::cLocalCli := _Super:getLocalCli()
                ::nQtdKm    := _Super:getQtdKm()
                ::nValKm    := _Super:getValKm()
                ::cLoja     := _Super:getLojacli()
                ::cEstCli   := _Super:getEstCli()

                //atualiza valor total
                self:ValorTotal()

            EndIf
        EndIf
    EndIf

    Return lRet

Method ValorTotal() class Manutencao
    ::vlrTotal := 0
    aEval(::aItens,{|x| ::vlrTotal += x[3]*x[4]})
    ::vlrTotal += (::nQtdKm * ::nValKm ) * 2 //IDA E VOLTA
    Return