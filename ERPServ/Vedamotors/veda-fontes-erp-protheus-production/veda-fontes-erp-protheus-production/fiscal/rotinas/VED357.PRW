#include "rwmake.ch"
#include "Totvs.ch"
#include "Protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED357    บAutor  ณWillian Wamser Rosa    บ Data ณ  13/03/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte para reprocessar campo C6_VALIMP da tabela SC6        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED357()
    ***********************
    Local cPerg:="VED357"
    fAjusSX1(cPerg)

    If Pergunte(cPerg,.T.)
        MsgRun("Aguarde, recalculando pedidos conforme a TES..",,{|| U_VED357PR(mv_par01,mv_par02,mv_par03,mv_par04,mv_par05,mv_par06)})
        Aviso("Reprocessa Tes dos Pedidos","Processamento realizado com sucesso!",{"Ok"})
    Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED357    บAutor  ณWillian Wamser Rosa    บ Data ณ  13/03/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para reprocessar campo C6_VALIMP da tabela SC6.       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED357PR(dDataIni,dDataFin,cPedIni,cPedFin,dDtEntIni,dDtEntFin)
    Local nValor:=0
    Local cQuery:=''
    Local cTes:=""
    Local cClassif:=""
    Local cMensagem:=""
    Local cOrigem:=""
    Local cCFOP:=""

    Private aHeader := {}
    Private aCols :={}
    Private nUsado := 0
    Private N:=1 

    cCFOP:=AllTrim(SUPERGETMV("VD357CFOP",.F.,"") )
    cCFOP:=alltrim(StrTran(cCFOP,",","','"))

    aadd(aHeader,{	"Tipo Saida",;
        "C6_TES", "@9",;
        3,;
        0,;
        "A410MultT()",;
        "€€€€€€€€€€€€€€",;
        "C",;
        "SF4",;
        " ",;
        " ",;
        " ",;
        " ",;
        " ",;
        " ",;
        " ",;
        " "})

    cQuery+=" SELECT "
    cQuery+="   SC6.C6_NUM, "
    cQuery+="   SC6.C6_ITEM, "
    cQuery+="   SC6.C6_PRODUTO, "
    cQuery+="   SC6.C6_QTDVEN, "
    cQuery+="   SC6.C6_PRCVEN, "
    cQuery+="   SC6.C6_TES, "
    cQuery+="   SC6.C6_VALOR, "
    cQuery+="   SC6.C6_VALDESC, "
    cQuery+="   SC5.C5_CLIENTE, "
    cQuery+="   SC5.C5_LOJACLI, "
    cQuery+="   SC5.C5_TIPO, "
    cQuery+="   SC5.C5_TIPOCLI, "
    cQuery+="   SC5.C5_LOJAENT, "
    cQuery+="   SC6.C6_FILIAL "
    cQuery+=" FROM  "
    cQuery+="   "+retSqlName("SC6")+" SC6 "

    cQuery+="       INNER JOIN "+retSqlName("SC5")+"  SC5 ON  "
    cQuery+="           SC5.C5_NUM = SC6.C6_NUM AND SC5.C5_FILIAL = '"+xFilial("SC5")+"' "

    cQuery+="       INNER JOIN "+retSqlName("SA1")+" SA1 ON "
    cQuery+="           SA1.A1_COD = SC5.C5_CLIENTE AND SA1.A1_LOJA=SC5.C5_LOJACLI AND SA1.A1_FILIAL = '"+xFilial("SA1")+"' AND SA1.A1_CTAREC IN ('3101300001','3101300005','3101300004') "

    cQuery+=" WHERE "
    cQuery+="   SC6.C6_NOTA = '' "
    cQuery+="   AND "
    cQuery+="   SC5.C5_EMISSAO BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFin)+"' "
    cQuery+="   AND "
    cQuery+="   SC5.C5_ENTREG BETWEEN '"+DTOS(dDtEntIni)+"' AND '"+DTOS(dDtEntFin)+"' "
    cQuery+="   AND "
    cQuery+="   SC5.D_E_L_E_T_<>'*' "
    cQuery+="   AND "
    cQuery+="   SC6.D_E_L_E_T_<>'*' "
    cQuery+="   AND "
    cQuery+="   SC6.C6_NUM BETWEEN  '"+cPedIni+"' AND '"+cPedFin+"' "
    cQuery+="   AND "
    cQuery+="   SC6.C6_OPER IN ('01') " //VENDA DE MERCADORIA
    cQuery+="   AND "
    cQuery+="   SC5.C5_TIPO='N' " // PEDIDOS NORMAIS
    cQuery+="   AND "
    cQuery+="   SC6.C6_FILIAL = '"+xFilial("SC6")+"' "
    cQuery+="   AND "
    cQuery+="   SC6.C6_BLQ<>'R' " //PEDIDOS QUE NรO SรO RESIDUOS
    cQuery+="   AND "
    cQuery+="   SC6.C6_CF IN ('"+cCFOP+"') "
    cQuery+="   AND "
    cQuery+="   SC6.C6_NOTA=' ' "
    cQuery+=" ORDER BY SC6.C6_NUM,SC6.C6_PRODUTO "

    If Select("QRYSC6TES") > 0
        dbSelectARea("QRYSC6TES")
        dbCloseArea()
    Endif

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSC6TES"

    If(QRYSC6TES->(!Eof()))
        While (QRYSC6TES->(!Eof()))

            cOrigem:=U_ConsuSB1(QRYSC6TES->C6_PRODUTO)[1][6]

            AAdd(aCols,{QRYSC6TES->C6_TES})

            cTes:= MaTesInt(2,;
                "01",;
                QRYSC6TES->C5_CLIENTE,;
                QRYSC6TES->C5_LOJACLI,;
                "C",;
                QRYSC6TES->C6_PRODUTO,;
                "C6_TES")

            //MAFISINI
            //1	cCodCliFor	    C๓digo Cliente/Fornecedor
            //2	cLoja	        Loja do Cliente/Fornecedor
            //3	cCliFor	        C:Cliente , F:Fornecedor
            //4	cTipoNF	        Tipo da NF( "N","D","B","C","P","I" )
            //5	cTpCliFor   	Tipo do Cliente/Fornecedor
            //6	aRelImp	        Rela็ใo de Impostos que suportados no arquivo
            //7	cTpComp	        Tipo de complemento
            //8	lInsere     	Permite Incluir Impostos no Rodap้ .T./.F.
            //9	cAliasP     	Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
            //10	cRotina	    Nome da rotina que esta utilizando a fun็ใo
            //11	cTipoDoc	Tipo de documento
            //12	cEspecie	Esp้cie do documento
            //13	cCodProsp	C๓digo e Loja do Prospect
            //14	cGrpCliFor	Grupo Cliente
            //15	cRecolheISS	Recolhe ISS
            //16	cCliEnt	    C๓digo do cliente de entrega na nota fiscal de saํda
            //17	cLojEnt	    Loja do cliente de entrega na nota fiscal de saํda
            //18	aTransp	    Informa็๕es do transportador [01]-UF,[02]-TPTRANS
            //19	lEmiteNF	Se esta emitindo nota fiscal ou cupom fiscal (Sigaloja)
            //20	lCalcIPI	Define se calcula IPI (SIGALOJA)
            //21	cPedido     Pedido de Venda
            //22	cCliFat	    Cliente do Faturamento
            //23	cLojcFat	Loja do Cliente do Faturamento
            //24	nTotPed	    Total do Pedido
            //25	dDtEmiss 	Data de emissใo do documento. Inicialmente s๓ ้ diferente de dDataBase nas notas de entrada (MATA103 e MATA910)
            //26	cTpFrete	Tipo de Frete informado no pedido
            //27	lCalcPCC	Indica se Calcula (PIS,COFINS,CSLL), independente da TES estar configurada para Gerar Duplicata (F4_DUPLIC)
            //28	lCalcINSS	Indica se Calcula (INSS), independente da TES estar configurada para Gerar Duplicata (F4_DUPLIC)
            //29	lCalcIRRF	Indica se Calcula (IRRF), independente da TES estar configurada para Gerar Duplicata (F4_DUPLIC)
            //30	cTpCompl	Tipo de Complemento
            //31	cCltdest	Cliente de destino de transporte (Notas de entrada de transporte)
            //32	cLjtdest	Loja de destino de transporte (Notas de entrada de transporte)

            _tipo := 'C'
            if QRYSC6TES->C5_TIPO $ "DB"
                _tipo := 'F'
            endif

            MaFisIni(QRYSC6TES->C5_CLIENTE/*1*/, QRYSC6TES->C5_LOJACLI/*2*/, _tipo/*3*/, QRYSC6TES->C5_TIPO/*4*/, QRYSC6TES->C5_TIPOCLI/*5*/,MaFisRelImp("",{"SC5","SC6"})/*6*/,/*7*/,/*8*/,"SB1"/*9*/,"VED357"/*10*/)

            //MAFISADD
            // 1-Codigo do Produto ( Obrigatorio )
            // 2-Codigo do TES ( Opcional )
            // 3-Quantidade ( Obrigatorio )
            // 4 -Preco Unitario ( Obrigatorio )
            // 5 -Valor do Desconto ( Opcional )
            // 6 -Numero da NF Original ( Devolucao/Benef )
            // 7 -Serie da NF Original ( Devolucao/Benef )
            // 8 -RecNo da NF Original no arq SD1/SD2
            // 9 -Valor do Frete do Item ( Opcional )
            // 10-Valor da Despesa do item ( Opcional )
            // 11-Valor do Seguro do item ( Opcional )
            // 12-Valor do Frete Autonomo ( Opcional )
            // 13-Valor da Mercadoria ( Obrigatorio )
            // 14-Valor da Embalagem ( Opiconal )
            // 15-RecNo do SB1
            // 16-RecNo do SF4
            // 17-Item
            // 18-Despesas nao tributadas - Portugal
            // 19-Tara - Portugal
            // 20-CFO
            // 21-Array para o calculo do IVA Ajustado (opcional)
            // 22-Concepto
            // 23-Base Veiculo
            // 24-Lote Produto
            // 25-Sub-Lote Produto
            // 26-Valor do Abatimento ISS
            // 27-Codigo ISS
            // 28-Classifica็ใo Fiscal
            // 29-Cod. do Produto Fiscal
            // 30-Recno do Produto Fiscal
            // 31-NCM do produto Fiscal

            cCodProdut:=AllTrim(QRYSC6TES->C6_PRODUTO)

            MaFisAdd(cCodProdut/*1*/ , cTes/*QRYSC6TES->C6_TES*//*2*/, QRYSC6TES->C6_QTDVEN/*3*/, QRYSC6TES->C6_PRCVEN/*4*/, QRYSC6TES->C6_VALDESC/*5*/, ""/*6*/, ""/*7*/, /*8*/, 0/*9*/, 0/*10*/, 0/*11*/, 0/*12*/, QRYSC6TES->C6_VALOR /*(QRYSC6TES->C6_QTDVEN*QRYSC6TES->C6_PRCVEN)*/ /*13*/, 0/*14*/,0/*15*/)

            _nValIpi := MaFisRet(1,"IT_VALIPI" )
            _nValSol := MaFisRet(1,"IT_VALSOL" )
            _nValCf := MaFisRet(1,"IT_CF" )        

            MaFisEnd()

            nValor := Round(QRYSC6TES->C6_VALOR,4)  + _nValIpi + _nValSol
            cClassif:=Alltrim(CodSitTri())



            DbSelectArea("SC6")
            DbSetOrder(1) //FILIAL+PEDIDO+ITEM+PRODUTO

            If DbSeek(xFilial("SC6")+QRYSC6TES->C6_NUM+QRYSC6TES->C6_ITEM+QRYSC6TES->C6_PRODUTO)
                Reclock("SC6", .F.)

                SC6->C6_TES:=cTes
                SC6->C6_CLASFIS:=Alltrim(cOrigem)+AllTrim(cClassif)
                SC6->C6_VALIMP:=nValor
                SC6->C6_CF:=_nValCf
                
                //C6_CODLAN

                SC6->(MSUnlock())
            EndIf

            cMensagem+="Cliente/Loja: "+AllTrim(QRYSC6TES->C5_CLIENTE)+"-"+AllTrim(QRYSC6TES->C5_LOJACLI)+" | Produto: "+cCodProdut+" | TES: "+AllTrim(cTes)+" | Classifica็ใo: "+Alltrim(cOrigem)+AllTrim(cClassif)+" | Origem: "+Alltrim(cOrigem)+" | Valor Impostos: "+Alltrim(cValToChar(nValor))+Chr(13)+Chr(10)+Chr(13)+Chr(10)
            cOrigem:=""
            QRYSC6TES->(DBSkip())

        EndDo
        Aviso("Reprocessa Tes dos Pedidos - Simula็ใo Imposto",cMensagem,{"Ok"},3)
    Else
        Aviso("Reprocessa Tes dos Pedidos","Nใo foi encontrado pedidos com os parโmetros selecionados. Por favor, verifique!",{"Ok"})
    EndIf   

Return nValor

Static function fAjusSX1(cPerg)
    *******************************
    Local aArea := GetArea()

    U_XPutSx1(cPerg,"01","Dt. Emissao Inicial"	    ,"","","mv_ch1","D",08,0,1,"G","",""	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a Data inicial para processamento"},{""},{""})
    U_XPutSx1(cPerg,"02","Dt. Emissao Final"		,"","","mv_ch2","D",08,0,1,"G","",""	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a Data final para processamento"},{""},{""})
    U_XPutSx1(cPerg,"03","Pedido Inicial"	        ,"","","mv_ch3","C",06,0,1,"G","","SC5"	    ,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o pedido inicial para processamento"},{""},{""})
    U_XPutSx1(cPerg,"04","Pedido Final"		        ,"","","mv_ch4","C",06,0,1,"G","","SC5"	    ,"","","mv_par04","","","","","","","","","","","","","","","","",{"Informe o pedido final para processamento"},{""},{""})
    U_XPutSx1(cPerg,"05","Dt. Entrega Inicial"	    ,"","","mv_ch5","D",08,0,1,"G","",""	,"","","mv_par05","","","","","","","","","","","","","","","","",{"Informe a Data entrega para processamento"},{""},{""})
    U_XPutSx1(cPerg,"06","Dt. Entrega Final"		,"","","mv_ch6","D",08,0,1,"G","",""	,"","","mv_par06","","","","","","","","","","","","","","","","",{"Informe a Data entrega para processamento"},{""},{""})

    RestArea(aArea)

Return
