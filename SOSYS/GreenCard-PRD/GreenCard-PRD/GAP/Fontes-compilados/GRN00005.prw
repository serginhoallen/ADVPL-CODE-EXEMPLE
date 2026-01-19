#include "PrTopDef.ch"
#include "Protheus.ch"
#include "TbiConn.ch"
/*
Função para ser executado em JOB e processar os vinculo do RA sem a necessidade da API POST
*/
User Function xGeraRA(aParam)

	Local aAreaAtu   := {}
	Local aAreaSC5   := {}
	Local aAreaSC6   := {}
	Local aAreaSE1   := {}
	Local cAliasQry  := ""
    Local cAlSE1Qry  := ""
	Local nOpcAuto   := 4
	Local xAutoCab   := {}
	Local xAutoItens := {}
	Local aAdtPC     := {}
    Local lRAValMais := .T.
    Local cC5Filial  := ""
    Local cC5XBcPre  := ""
    Local nC6Valor   := 0
    Local nE1Saldo   := 0
    Local nFIEValor  := 0
    Local nSaldoC5   := 0
    Local cLastQry   := ""
    Local aMsgErro   := {}
    Local cMsgErro   := ""
    Local cDestino   := ""
    Local cAssunto   := ""
    Local cTexto     := ""
    Local lSendMail  := .F.
    Local nCont      := 1

    Default aParam   := {"01","01"}

    CONOUT("Iniciando abertura de Empresa ----> [xGeraRA]: Empresa - " + aParam[1] + " Filial - " + aParam[2])

    RpcSetEnv( aParam[1], aParam[2] )

	aAreaAtu   := GetArea()
	aAreaSC5   := SC5->(GetArea())
	aAreaSC6   := SC6->(GetArea())
	aAreaSE1   := SE1->(GetArea())
	cAliasQry  := GetNextAlias()
    cDestino   := GetMv("GR_EMLERRO",,"usuario@email.com.br")
    lRAValMais := GetMv("GR_RAMAIOR",,.T.)
    lSendMail  := GetMv("GR_SENDEML",,.F.)

	//Query que filtra todos os pedidos com condiçao de pagamento que aceita Adiantamento
	//e verifica se não tem relacionamento de adiantamento existente
	BeginSql Alias cAliasQry
        SELECT DISTINCT
            SC5.R_E_C_N_O_ AS SC5REC,
            FIE.R_E_C_N_O_ AS FIEREC,
            SUM(SC6.C6_VALOR) AS C6_VALOR
        FROM
            %Table:SC5%  SC5
            INNER JOIN %Table:SE4% SE4
                ON SE4.E4_CODIGO = SC5.C5_CONDPAG
                AND SE4.%notDel%
            INNER JOIN %Table:SC6% SC6
                ON SC6.C6_NUM = SC5.C5_NUM
                AND SC6.C6_FILIAL = SC5.C5_FILIAL
                AND SC6.%notDel%
            INNER JOIN %Table:SE1% SE1
                ON SE1.E1_XBCPRE = SC5.C5_XBCPRE
                AND SE1.E1_FILIAL = SC5.C5_FILIAL
                AND SE1.E1_SALDO > 0
                AND SE1.%notDel%
            LEFT JOIN %Table:FIE% FIE
                ON FIE.FIE_PEDIDO = SC5.C5_NUM
                AND FIE.FIE_FILIAL = SC5.C5_FILIAL
                AND FIE.%notDel%
        WHERE
            SC5.%notDel%
            AND SC5.C5_NOTA = ' '
            AND SE4.E4_CTRADT = '1'
            AND FIE.FIE_PEDIDO IS NULL
            AND SC5.C5_XBCPRE <> ' '
        GROUP BY
            SC5.R_E_C_N_O_,
            FIE.R_E_C_N_O_
	EndSql

    cLastQry := GetLastQuery()

	While (cAliasQry)->(!EOF())

        nC6Valor  := 0
        nE1Saldo  := 0
        nFIEValor := 0
        cAlSE1Qry := GetNextAlias()
        cC5Filial := ""
        cC5XBcPre := ""
        xAutoCab  := {}
        xAutoItens := {}
        aLinha    := {}
        aAdtPC    := {}

        SC5->(DbGoTo((cAliasQry)->SC5REC ))
        aadd(xAutoCab, {"C5_NUM"    , SC5->C5_NUM    , Nil})
        aadd(xAutoCab, {"C5_TIPO"   , SC5->C5_TIPO   , Nil})
        aadd(xAutoCab, {"C5_CLIENTE", SC5->C5_CLIENTE, Nil})
        aadd(xAutoCab, {"C5_LOJACLI", SC5->C5_LOJACLI, Nil})
        aadd(xAutoCab, {"C5_LOJAENT", SC5->C5_LOJAENT, Nil})
        aadd(xAutoCab, {"C5_CONDPAG", SC5->C5_CONDPAG, Nil})

	    SC6->(DbSetOrder(01))
        cChave:=SC5->(C5_FILIAL+C5_NUM)
        SC6->(DbSeek(cChave ))
        Do While SC6->(!Eof() ) .And. SC6->(C6_FILIAL+C6_NUM)==cChave
            nC6Valor += SC6->C6_VALOR

            aLinha := {}
            aadd(aLinha, {"LINPOS"    , "C6_ITEM"      , SC6->C6_ITEM})
            aadd(aLinha, {"AUTDELETA" , "N"            , Nil})
            aadd(aLinha, {"C6_PRODUTO", SC6->C6_PRODUTO, Nil})
            aadd(aLinha, {"C6_QTDVEN" , SC6->C6_QTDVEN , Nil})
            aadd(aLinha, {"C6_PRCVEN" , SC6->C6_PRCVEN , Nil})
            aadd(aLinha, {"C6_PRUNIT" , SC6->C6_PRUNIT , Nil})
            aadd(aLinha, {"C6_VALOR"  , SC6->C6_VALOR  , Nil})
            aadd(aLinha, {"C6_TES"    , SC6->C6_TES    , Nil})
            aadd(aLinha, {"C6_QTDLIB" , SC6->C6_QTDVEN , Nil}) //Efetua a liberacao do item //aadd(aLinha, {"C6_QTDLIB" , SC6->C6_QTDLIB , Nil})
            aAdd(xAutoItens,aClone(aLinha))
            SC6->(DbSkip())
        EndDo

        cC5Filial := SC5->C5_FILIAL
        cC5XBcPre := SC5->C5_XBCPRE

        BeginSql Alias cAlSE1Qry
            SELECT DISTINCT
                SE1.R_E_C_N_O_ AS SE1REC
            FROM
                %Table:SE1% SE1
            WHERE
                SE1.E1_FILIAL = %Exp:cC5Filial%
                AND SE1.E1_XBCPRE = %Exp:cC5XBcPre%
                AND SE1.%notDel%
            GROUP BY
                SE1.R_E_C_N_O_
        EndSql

        nSaldoC5 := nC6Valor

        While (cAlSE1Qry)->(!EOF()) .And. nSaldoC5 > 0

            // Parametros
            // | ExpC1=Numero do Prefixo
            // | ExpC2=Numero do Titulo
            // | ExpC3=Parcela
            // | ExpC4=Tipo
            // | ExpC5=Natureza
            // | ExpC6=Carteira (R/P)
            // | ExpC7=Fornecedor (se ExpC6 = 'R')
            // | ExpN1=Moeda
            // | ExpD1=Data para conversao
            // | ExpD2=Data data baixa a ser considerada (retroativa)
            // | ExpC8=Loja do titulo
            // | ExpC9=Filial do titulo
            // | Expn2=Taxa da Moeda
            // | Expn3=Tipo de data para compor saldo (baixa/dispo/digit)

            // SaldoTit(cPrefixo,cNumero,cParcela,cTipo,cNatureza,cCart,cCliFor,nMoeda,;
            // dData,dDataBaixa,cLoja,cFilTit,nTxMoeda,nTipoData)

            // Tipos de Data (cTipoData ou xTipoData)
            // 0 = Data Da Baixa (E5_DATA) (Default)
            // 1 = Data de Disponibilidade (E5_DTDISPO)
            // 2 = Data de Contabilidação (E5_DTDIGIT)

            SE1->(DbGoTo((cAlSE1Qry)->SE1REC ))
            nE1Saldo := SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZ,'R',SE1->E1_CLIENTE,SE1->E1_MOEDA,Date(),Nil,SE1->E1_LOJA,SE1->E1_FILIAL,Nil,0)
            // nE1Saldo := SE1->E1_SALDO //(SE1->E1_VALOR-SE1->E1_DECRESC)

            If !lRAValMais .And. (nE1Saldo > nSaldoC5)
                CONOUT("RA esta com valor maior que o Pedido de Vendas. Pedido: " + SC5->C5_FILIAL + '/' + SC5->C5_NUM)
                (cAliasQry)->(DbSkip())
                Loop
            Else
                If (nE1Saldo > nSaldoC5)
                    nFIEValor := nSaldoC5
                Else
                    nFIEValor := nE1Saldo
                EndIf
            EndIf

            nSaldoC5 -= nFIEValor

            If nFIEValor > 0 
                aLinha := {}
                aadd(aLinha, {"FIE_FILIAL", SE1->E1_FILIAL , Nil})
                aadd(aLinha, {"FIE_CART"  , "R"            , Nil})
                aadd(aLinha, {"FIE_VALOR" , nFIEValor      , Nil})
                aadd(aLinha, {"FIE_PREFIX", SE1->E1_PREFIXO, Nil})
                aadd(aLinha, {"FIE_NUM"   , SE1->E1_NUM    , Nil})
                aadd(aLinha, {"FIE_PARCEL", SE1->E1_PARCELA, Nil})
                aadd(aLinha, {"FIE_TIPO"  , SE1->E1_TIPO   , Nil})
                aadd(aLinha, {"FIE_CLIENT", SE1->E1_CLIENTE, Nil})
                aadd(aLinha, {"FIE_LOJA"  , SE1->E1_LOJA   , Nil})
                aadd(aLinha, {"FIE_SALDO" , nFIEValor      , Nil})
                aAdd(aAdtPC,aClone(aLinha))
            EndIf

            (cAlSE1Qry)->(DbSkip())

        EndDo

        (cAlSE1Qry)->(DbCloseArea())

        If Len(aAdtPC) > 0

            lMsErroAuto := .F.

            cSvFilAnt := cFilAnt
            
            cFilAnt := SC5->C5_FILIAL

            MATA410(xAutoCab,xAutoItens,nOpcAuto,/*lSimulacao*/,/*cRotina*/,/*cCodCli*/,/*cLoja*/,/*xRatCTBPC*/,aAdtPC,/*xParamAuto*/,/*lSigaDPR*/,/*cFilDef*/,/*aAddFil*/,/*cVDefault*/,/*XAposEsp*/)
            
            cFilAnt := cSvFilAnt

            If lMsErroAuto
                cLogError := AllTrim(MemoRead(NomeAutoLog()))
				MemoWrite("\log_ra\"+dtos(date())+"-"+time()+"-"+strzero(nCont,6)+"-"+NomeAutoLog(),cLogError)
				
                cMsgErro := "Erro ao gravar RA. Pedido: " + SC5->C5_FILIAL + '/' + SC5->C5_NUM + CRLF + "Erro: " + cLogError
				FErase(NomeAutoLog()) 

                aAdd(aMsgErro,cMsgErro)
                CONOUT(cMsgErro)
            Else
                CONOUT("RA vinculado com sucesso. Pedido: " + SC5->C5_FILIAL + '/' + SC5->C5_NUM)
            EndIf
        
        Else

            CONOUT("Não foram encontradas RAs para vínculo. Pedido: " + SC5->C5_FILIAL + '/' + SC5->C5_NUM)

        EndIf

        nCont++
		(cAliasQry)->(DbSkip())
	EndDo

	(cAliasQry)->(DbCloseArea())
	RestArea(aAreaAtu)

    If lSendMail .And. (Len(aMsgErro) > 0)
        cAssunto := "xGeraRA - Ocorreram erros no job - Vínculo de Pedidos x RA"
        cTexto   := "Ocorreram erros ao vincular os Pedidos e RAs" + CRLF
        cTexto   += "Data: " + DtoC(Date()) + " Hora: " + Time() + CRLF
        cTexto   += Varinfo( "Ocorrências:", aMsgErro, , .F. )

        //Envia o e-mail
        u_xSendMail(cDestino,cAssunto,cTexto,,.T.)
    EndIf

    RpcClearEnv()

    CONOUT("Fim do processamento ----> [xGeraRA]: Empresa - " + aParam[1] + " Filial - " + aParam[2])
Return()
