#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

user function fRevenc()

    local cPrefixo
    local cCCDe := MV_PAR02
    local cCCAte := MV_PAR03
    local DtConDe := MV_PAR04
    local DtConAte := MV_PAR05

    local cQuery := ""
    local cEoL   := chr(13)+chr(10)

    Private cPerg := "FREVENC"

    cQuery := "SELECT SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO,"+cEoL
    cQuery += "SE1.E1_CLIENTE,SE1.E1_LOJA"+cEoL
    cQuery += "SE1.E1_XDTMOV,SE1.E1_VALOR,SE1.E1_VENCTO"+cEoL
    cQuery += "FROM "+RetSqlName("SE1")+" SE1 "+cEoL
    cQuery += "WHERE D_E_L_E_T_ <> '*'"+cEoL
    cQuery += "AND SE1.E1_PREFIXO = '"+cPrefixo+"'"+cEoL
    cQuery += "AND SE1.E1_TIPO = 'DP'"+cEoL
    cQuery += "AND SE1.E1_SALDO = SE1.E1_VALOR"+cEoL
    cQuery += "AND SE1.E1_XAGLKEY = ''"+cEoL
    cQuery += "AND SE1.E1_XOPKEY <> ''"+cEoL
    cQuery += "AND SE1.E1_XDTCON BETWEEN '"+DtoS(DtConDe)+"' AND '"+DtoS(DtConAte)+"'"+cEoL

    MemoWrite("C:\temp\fRevenc.TXT",cQuery)

    cQuery := ChangeQuery(cQuery)

    if Select("XSE1") > 0
        XSE1->(DbCloseArea())
    endif

    TcQuery cQuery New Alias "XSE1"

    while XSE1->(!Eof())

        titFilial := XSE1->E1_FILIAL
        titPref := XSE1->E1_PREFIXO
        titNumero := XSE1->E1_NUM
        titPar := XSE1->E1_PARCELA
        titTipo := XSE1->E1_TIPO


        cCliente := XSE1->E1_CLIENTE
        cLoja := XSE1->E1_LOJA

        //Carrega a condicao de pagamento para o cliente
        DbSelectArea("SA1")
        SA1->(DbSetOrder(1))//A1_FILIAL, A1_COD, A1_LOJA, R_E_C_N_O_, D_E_L_E_T_

        if SA1->(DbSeek(xFilial("SA1")+cCliente+cLoja))
            cCond := iif(!Empty(SA1->A1_COND),SA1->A1_COND,'000') //Caso condicao esteja vazia pegar a vista
        endif

        nTotal := XSE1->E1_VALOR
        dDtMov := XSE1->E1_VALOR

        aParce := Condicao(nTotal,cCond,0,dDtMov,0)

        dVencment := aParce[1][1]
        dVencReal := DataValida(dVencment,.T.)

        VencAtu := XSE1->E1_VENCTO

        if VencAtu <> dVencment

            DbSelectArea("SE1")
            SE1->(DbSetOrder(1))//E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, R_E_C_N_O_, D_E_L_E_T_
            if SE1->(DbSeek(titFilial+titPref+titNumero+titPar+titTipo))
                SE1->(Reclock("SE1",.F.))
                SE1->E1_VENCTO := dVencment
                SE1->E1_VENCREA := dVencReal
                SE1->(msUnlock())
            endif
        endif


        XSE1->(DbSkip())
    enddo
return



Static Function ValidPerg()
    _sAlias	:=	Alias()
    dbSelectArea("SX1")
    dbSetOrder(1)
    cPerg 	:=	PADR(cPerg,10)

    u_xPutSx1(     cPerg,"01","Prefixo             ?","."     ,"."       ,"mv_CH1","N",01,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","")
    u_xPutSx1(     cPerg,"02","C.Custo De          ?","."     ,"."       ,"mv_CH2","C",09,0,0,"G","","CTT","","","MV_PAR02","","","","","","","","","","","","","","","","")
    u_xPutSx1(     cPerg,"03","C.Custo Ate         ?","."     ,"."       ,"mv_CH3","C",09,0,0,"G","","CTT","","","MV_PAR03","","","","","","","","","","","","","","","","")
    u_xPutSx1(     cPerg,"04","Data Contabil De    ?","."     ,"."       ,"mv_CH4","D",08,0,0,"G","","","","","MV_PAR04","","","","","","","","","","","","","","","","")
    u_xPutSx1(     cPerg,"05","Data Contabil Ate   ?","."     ,"."       ,"mv_CH5","D",08,0,0,"G","","","","","MV_PAR05","","","","","","","","","","","","","","","","")


    dbSelectArea(_sAlias)

Return
