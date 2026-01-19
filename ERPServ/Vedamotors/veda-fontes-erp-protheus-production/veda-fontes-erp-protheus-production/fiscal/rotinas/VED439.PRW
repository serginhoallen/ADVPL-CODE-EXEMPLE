#include "rwmake.ch"
#include "Totvs.ch"
#include "Protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED439    บAutor  ณWillian Wamser Rosa    บ Data ณ  27/09/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte feito para atualizar as FCI desatualizadas na SC6010. บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED439()
    ***********************
    Local cPerg:="VED439"
    Local i:=0
    
    fAjusSX1(cPerg)
    
    If Pergunte(cPerg,.T.)
        If(Aviso("Itens Pedido - Atualiza FCI","Voc๊ deseja realmente atualizar os itens dos pedidos com a FCI do perํodo escolhido?",{"Sim","Nใo"})=1)
            MsgRun("Aguarde, atualizando c๓digo FCI nos itens dos pedidos..",,{|| i:=U_VED439PR()})
            If(i>0)
                Aviso("Itens Pedido - Atualiza FCI","Processamento realizado com sucesso! "+cValToChar(i)+" registros alterados.",{"Ok"})
            EndIf
        Else
            Aviso("Itens Pedido - Atualiza FCI","Opera็ใo abortada.",{"Ok"})
        EndIf
    Else
        Aviso("Itens Pedido - Atualiza FCI","Opera็ใo abortada.",{"Ok"})
    Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED439    บAutor  ณWillian Wamser Rosa    บ Data ณ  27/09/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para reprocessar campo C6_FCICOD da tabela SC6.      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED439PR()

    Local cQuery:=''
    Local cUpdateSC6:=""
	Local nStatusDel:=0
    Local i:=0

    cQuery+=" SELECT "
    cQuery+="   C6.C6_PRODUTO, "
    cQuery+="   C6.C6_NUM, "
    cQuery+="   C6.C6_ENTREG, "
    cQuery+="   CFD.CFD_COD, "
    cQuery+="   C6.C6_FCICOD, "
    cQuery+="   CFD.CFD_FCICOD, "
    cQuery+="   C6.R_E_C_N_O_ C6_RECNO "
    
    cQuery+=" FROM "+retSqlName("SC6")+" C6 "
    cQuery+="   INNER JOIN "+retSqlName("CFD")+" CFD ON "
    cQuery+="       CFD.CFD_COD = C6.C6_PRODUTO AND CFD.CFD_FCICOD<>'' "
    
    cQuery+=" WHERE "
    //cQuery+="   CFD.CFD_PERVEN = '"+mv_par02+"' "
    cQuery+="   CFD.CFD_PERCAL = '"+mv_par02+"' "
    cQuery+="   AND C6.C6_NOTA =' ' "
    cQuery+="   AND C6.C6_FILIAL ='"+xFilial("SC6")+"' "
    cQuery+="   AND C6.C6_ENTREG >='"+DTOS(mv_par01)+"' "
    cQuery+="   AND CFD.D_E_L_E_T_<>'*' "
    cQuery+="   AND CFD.CFD_FCICOD <> C6.C6_FCICOD "
    cQuery+="   AND C6.D_E_L_E_T_<>'*' "

    If Select("QRYSC6FCI") > 0
        dbSelectARea("QRYSC6FCI")
        dbCloseArea()
    Endif

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSC6FCI"

    If(QRYSC6FCI->(!Eof()))
        While (QRYSC6FCI->(!Eof()) .and. nStatusDel>=0)

            cUpdateSC6:=""
            cUpdateSC6+=" UPDATE "
            cUpdateSC6+="   "+RetSqlName("SC6")+" "
            cUpdateSC6+=" SET "
            cUpdateSC6+="   C6_FCICOD = '"+AllTrim(QRYSC6FCI->CFD_FCICOD)+"'"
            cUpdateSC6+=" WHERE "
            cUpdateSC6+="   R_E_C_N_O_ = "+cValToChar(QRYSC6FCI->C6_RECNO)+" "
            cUpdateSC6+="   AND "
            cUpdateSC6+="   D_E_L_E_T_<>'*' "
            cUpdateSC6+="   AND "
            cUpdateSC6+="   C6_FILIAL='"+xFilial("SC6")+"' "

            nStatusDel := TCSqlExec(cUpdateSC6)

            if (nStatusDel < 0)
                lErro:=.T.
                conout("VED439PR: SC6.R_E_C_N_O_="+cValToChar(QRYSC6FCI->C6_RECNO)+" TCSQLError() " + TCSQLError())
                conout("SQL VED439PR: "+cUpdateSC6)
            endif

            i+=1
            QRYSC6FCI->(DBSkip())

        EndDo
    Else
        Aviso("Itens Pedido - Atualiza FCI","Nใo foi encontrado nenhum item de pedido para alterar a FCI.",{"Ok"})
    EndIf
Return i

Static function fAjusSX1(cPerg)
    *******************************
    Local aArea := GetArea()

    U_XPutSx1(cPerg,"01","Dt. Entrega maior/igual"	        ,"","","mv_ch1","D",08,0,1,"G","",""	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a Data entrega maior ou igual a"},{""},{""})
    U_XPutSx1(cPerg,"02","Perํodo de Cแlculo"	,"","","mv_ch2","C",06,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o periodo do cแlculo, exemplo: 022020"},{""},{""})

    RestArea(aArea)

Return
