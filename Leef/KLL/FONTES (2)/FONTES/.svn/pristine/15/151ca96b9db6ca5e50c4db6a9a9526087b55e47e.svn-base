#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLA014
Gatilho para preenchimento do Pedido do Cliente + Item
- Via Cadastro Produto x Cliente

@type function
@author Rafael Scheibler
@since 05/11/2021
@version P12.1.25

@return null
/*/

User Function KLLA015()

    If MSGYESNO( "Confirma a exclusão de Empenhos em OPs Inexistentes ?", "APAGA EMPENHOS KLL" )
        Processa( {|| xApagaOP() },  "Lendo empenhos órfãos...", "Excluindo Empenhos..." )
    EndIf

RETURN

//Rotina que apaga os Empenhos de OPs que não existem mais
//Desenvolvida pós implantação MRP
Static Function xApagaOP()

Local aCab   := {}
Local aItens := {}
Local cQuery := ""

PRIVATE lMsErroAuto := .F.

cQuery := "SELECT C2_NUM||C2_ITEM||C2_SEQUEN OP "
cQuery += "FROM "+RetSqlName("SC2")+" WHERE D_E_L_E_T_ = '*' "
cQuery += "AND C2_NUM||C2_ITEM||C2_SEQUEN IN (SELECT DISTINCT D4_OP FROM "+RetSqlName("SD4")+" WHERE D_E_L_E_T_ <> '*') "

cQuery += "UNION "
cQuery += "SELECT DISTINCT D4_OP "
cQuery += "FROM "+RetSqlName("SD4")+" WHERE D4_OP NOT IN (SELECT DISTINCT C2_NUM||C2_ITEM||C2_SEQUEN FROM "+RetSqlName("SC2")+" WHERE D_E_L_E_T_ <> '*') "
cQuery += "AND D_E_L_E_T_ <> '*' AND D4_QUANT > 0 "

DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), "TMP", .F., .F. )

TMP->(DBGotop())

While TMP->(!EOF())

    lMsErroAuto := .f.
    iNCPROC()

    DbSelectArea("SC2")
    DbSetOrder(1)
    IF !DbSeek(xFilial("SC2")+TMP->OP)

        //Monta o cabeçalho com a informação da Ordem de produção que terá os empenhos excluídos.
        aCab := {{"D4_OP",TMP->OP,NIL},{"INDEX",2,Nil}}

        //Executa o MATA381 para exclusão dos empenhos.
        MSExecAuto({|x,y,z| mata381(x,y,z)},aCab,aItens,5)
        If lMsErroAuto
            MostraErro()
        Else
            //Processamento realizado com sucesso
            //Alert("Excluído com sucesso.")
        EndIf
    ENDIF

    TMP->(DBSKIP())
ENDDO

TMP->(dbcLOSEaREA())
Alert("Processo Finalizado!")
Return
