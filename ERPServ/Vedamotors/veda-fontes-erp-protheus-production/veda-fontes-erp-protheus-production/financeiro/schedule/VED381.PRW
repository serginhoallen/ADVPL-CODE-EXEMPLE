#include "rwmake.ch"
#include "Totvs.ch"
#include "Protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED381    บAutor  ณWillian Wamser Rosa    บ Data ณ  11/01/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte para reprocessar campo C6_VALIMP da tabela SC6        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED381()
***********************
    Local cPerg:="VED381"
    fAjusSX1(cPerg)

    //Alert(FunName())

    If(FunName()!='MATA410')

        If Pergunte(cPerg,.T.)
            MsgRun("Aguarde, recalculando pedidos conforme..",,{|| U_VED381PR(mv_par01,mv_par02,mv_par03,mv_par04,mv_par05,mv_par06)})
            Aviso("Processamento","Processamento realizado com sucesso!",{"Ok"})
        Endif
    Else
        DbSelectArea("SC5")
        //SC5->C5_EMISSAO,SC5->C5_ENTREG,SC5->C5_NUM
        MsgRun("Aguarde, salvando os impostos dos itens do pedido "+SC5->C5_NUM+"..",,{||U_VED381PR(SC5->C5_EMISSAO,SC5->C5_EMISSAO,SC5->C5_NUM,SC5->C5_NUM,SC5->C5_ENTREG,SC5->C5_ENTREG)})
    EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED381    บAutor  ณWillian Wamser Rosa    บ Data ณ  11/01/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para reprocessar campo C6_VALIMP da tabela SC6.       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED381PR(dDataIni,dDataFin,cPedIni,cPedFin,dDtEntIni,dDtEntFin)
    Local nValor:=0
    Local cQuery:=''
    Local cTes:=""
    Local cClassif:=""
    //Local cMensagem:=""
    Local cQryDel:=""
    Local nStatusDel:=0
    Local i:=1
    Local nTxCofins:=SuperGetMV("MV_TXCOFIN",.F.,"/C/D/")/100
    Local nTxPis:=SuperGetMV("MV_TXPIS",.F.,"/C/D/")/100

    Private aHeader := {}
    Private aCols :={}
    Private nUsado := 0
    Private N:=1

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
    cQuery+="   SC6.C6_FILIAL, "
    cQuery+="   SA1.A1_EST, "
    cQuery+="   SA1.A1_SUFRAMA, "
    cQuery+="   SB1.B1_PCOFINS, "
    cQuery+="   SB1.B1_PPIS "
    cQuery+=" FROM  "
    cQuery+="   "+retSqlName("SC6")+" SC6 "

    cQuery+="       INNER JOIN "+retSqlName("SC5")+"  SC5 ON  "
    cQuery+="           SC5.C5_NUM = SC6.C6_NUM AND SC5.C5_FILIAL = '"+xFilial("SC5")+"' "

    cQuery+="       INNER JOIN "+retSqlName("SA1")+" SA1 ON "
    cQuery+="           SA1.A1_COD = SC5.C5_CLIENTE AND SA1.A1_LOJA=SC5.C5_LOJACLI AND SA1.A1_FILIAL = '"+xFilial("SA1")+"' "//AND SA1.A1_CTAREC IN ('3101300001','3101300005','3101300004') "

    cQuery+="       INNER JOIN "+retSqlName("SB1")+"  SB1 ON "
    cQuery+="           SB1.B1_COD = SC6.C6_PRODUTO AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' "

    cQuery+=" WHERE "
    /*cQuery+="   SC6.C6_NOTA = '' "
    cQuery+="   AND "*/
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
    //cQuery+="   SC6.C6_OPER IN ('01','04','08') " //VENDA DE MERCADORIA
    cQuery+="   SC6.C6_OPER IN ('01') " //VENDA DE MERCADORIA
    cQuery+="   AND "
    cQuery+="   SC5.C5_TIPO='N' " // PEDIDOS NORMAIS
    cQuery+="   AND "
    cQuery+="   SC6.C6_FILIAL = '"+xFilial("SC6")+"' "
    cQuery+="   AND "
    cQuery+="   SC6.C6_BLQ<>'R' " //PEDIDOS QUE NรO SรO RESIDUOS
    cQuery+="   AND "
    cQuery+="   SC6.C6_CF IN ('5101', '6101', '6107', '6109', '5910', '6910') "
    /*cQuery+="   AND "
    cQuery+="   SC6.C6_NOTA=' ' "*/
    cQuery+=" ORDER BY SC6.C6_NUM,SC6.C6_PRODUTO "

    If Select("QRYSC6TES") > 0
        dbSelectARea("QRYSC6TES")
        dbCloseArea()
    Endif

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSC6TES"

    While (QRYSC6TES->(!Eof()))
     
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
        //22	cCliFat	    Cliente do Faturamentosialmente s๓ ้ diferente de dDataBase nas notas de entrada (MATA103 e MATA910)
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

        MaFisIni(QRYSC6TES->C5_CLIENTE/*1*/, QRYSC6TES->C5_LOJACLI/*2*/, _tipo/*3*/, QRYSC6TES->C5_TIPO/*4*/, QRYSC6TES->C5_TIPOCLI/*5*/,MaFisRelImp("",{"SC5","SC6"})/*6*/,/*7*/,/*8*/,"SB1"/*9*/,"VED381"/*10*/)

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

        _nValIpi := MaFisRet(i,"IT_VALIPI" )
        _nValCof := MaFisRet(i,"IT_VALCF2" )
        _nValPis := MaFisRet(i,"IT_VALPS2" )
        _nValIcm := MaFisRet(i,"IT_VALICM" )
        _nValSol := MaFisRet(i,"IT_VALSOL" )

        /*_nValCofOr := MaFisRet(i,"IT_DESCZFCOF" )
        _nValPisOr := MaFisRet(i,"IT_DESCZFPIS" )
        _nValIcmOr :=  MaFisRet(i,"IT_DESCZF" )*/

        If(QRYSC6TES->A1_SUFRAMA=='' .or. Empty(QRYSC6TES->A1_SUFRAMA))
                                  
            _nValCof := MaFisRet(i,"IT_VALCF2" )
            _nValPis := MaFisRet(i,"IT_VALPS2" )
            _nValIcmDs:=0
            _nValCofDs:=0
            _nValPisDs:=0

        Else
            //REGRA PARA ICMS DESONERADO (TESTAR)
            //IIf(Alltrim(aNfItem[nItem][IT_LIVRO][LF_MOTICMS]) $ "6|7|9", (aNfItem[nItem][IT_DESCZF] - (aNfItem[nItem][IT_DESCZFPIS] + aNfItem[nItem][IT_DESCZFCOF])), 0)

            If(QRYSC6TES->B1_PCOFINS>0)
                nTxCofins:=QRYSC6TES->B1_PCOFINS/100
            Else
                nTxCofins:=SuperGetMV("MV_TXCOFIN",.F.,"/C/D/")/100
            EndIf

            If(QRYSC6TES->B1_PPIS>0)
                nTxPis:=QRYSC6TES->B1_PPIS/100
            Else
                nTxPis:=SuperGetMV("MV_TXPIS",.F.,"/C/D/")/100
            EndIf

            _nValCofDs := MaFisRet(i,"IT_TOTAL")*nTxCofins //MaFisRet(i,"IT_DESCZFCOF" ) //-(_nValPisOr+_nValIcmOr)
            _nValPisDs := MaFisRet(i,"IT_TOTAL")*nTxPis//MaFisRet(i,"IT_DESCZFPIS" ) //-(_nValCofOr+_nValIcmOr)
            
            /*_nValCofDs := MaFisRet(i,"IT_VALCF2" ) //-(_nValPisOr+_nValIcmOr)
            _nValPisDs := MaFisRet(i,"IT_VALPS2" ) //-(_nValCofOr+_nValIcmOr)*/
            
            _nValIcmDs:= MaFisRet(i,"IT_DESCZF" )-(MaFisRet(i,"IT_DESCZFPIS" )+MaFisRet(i,"IT_DESCZFCOF" ))

            _nValIcm := (MaFisRet(i,"IT_BASEICM" )-((MaFisRet(i,"IT_BASEICM" )*(nTxCofins+nTxPis))))*(MaFisRet(i,"IT_ALIQICM" )/100)
            
            /*Alert(MaFisRet(i,"IT_BASEICM" ))  //aplicar diferen็a de 9,25 = 7,6 + 1,65
            Alert(MaFisRet(i,"IT_ALIQICM" ))
            Alert(MaFisRet(i,"IT_PREDIC"))*/
            //Alert(_nValIcm)*/
            //Alert(MaFisRet(i,"IT_BASEDES"))
            
        EndIf
        
        MaFisEnd()

        nValor := Round(QRYSC6TES->C6_VALOR,4)  + _nValIpi + _nValSol
        cClassif:=Alltrim(CodSitTri())

        DbSelectArea("Z31")
        DbSetOrder(1) //FILIAL+PEDIDO+ITEM+PRODUTO

        If !DbSeek(xFilial("Z31")+QRYSC6TES->C6_NUM+QRYSC6TES->C6_ITEM+QRYSC6TES->C6_PRODUTO)
            
            Reclock("Z31", .T.)
                Z31->Z31_FILIAL:=xFilial("Z31")
                Z31->Z31_NUM:=QRYSC6TES->C6_NUM
                Z31->Z31_ITEM:=QRYSC6TES->C6_ITEM
                Z31->Z31_PRODUT:=QRYSC6TES->C6_PRODUTO
                Z31->Z31_PIS:=_nValPis
                Z31->Z31_COFINS:=_nValCof
                Z31->Z31_IPI:=_nValIpi
                Z31->Z31_ICMS:=_nValIcm
                Z31->Z31_SOLIDA:=_nValSol
                Z31->Z31_ICMDES:=_nValIcmDs
                Z31->Z31_COFDES:=_nValCofDs
                Z31->Z31_PISDES:=_nValPisDs
            
            Z31->(MSUnlock())
        Else

            //fazer processo dele็ใo

            cQryDel+=" UPDATE "
            cQryDel+="  "+retSqlName("Z31")+" "
            cQryDel+=" SET "
            cQryDel+="  D_E_L_E_T_='*', "
            cQryDel+="  R_E_C_D_E_L_=R_E_C_N_O_ "
            cQryDel+=" WHERE "
            cQryDel+="  Z31_NUM='"+QRYSC6TES->C6_NUM+"' "
            cQryDel+="  AND "
            cQryDel+="  Z31_ITEM='"+QRYSC6TES->C6_ITEM+"' "
            cQryDel+="  AND "
            cQryDel+="  Z31_PRODUT='"+QRYSC6TES->C6_PRODUTO+"' "
            cQryDel+="  AND "
            cQryDel+="  D_E_L_E_T_<>'*' "
            cQryDel+="  AND "
            cQryDel+="  Z31_FILIAL='"+xFilial("Z31")+"' "
		
		    nStatusDel := TCSqlExec(cQryDel)
   
            If (nStatusDel < 0)
                conout("TCSQLError() " + TCSQLError())
            Else
                Reclock("Z31", .T.)
                    Z31->Z31_FILIAL:=xFilial("Z31")
                    Z31->Z31_NUM:=QRYSC6TES->C6_NUM
                    Z31->Z31_ITEM:=QRYSC6TES->C6_ITEM
                    Z31->Z31_PRODUT:=QRYSC6TES->C6_PRODUTO
                    Z31->Z31_PIS:=_nValPis
                    Z31->Z31_COFINS:=_nValCof
                    Z31->Z31_IPI:=_nValIpi
                    Z31->Z31_ICMS:=_nValIcm
                    Z31->Z31_SOLIDA:=_nValSol
                    Z31->Z31_ICMDES:=_nValIcmDs
                    Z31->Z31_COFDES:=_nValCofDs
                    Z31->Z31_PISDES:=_nValPisDs
                
                Z31->(MSUnlock())
            Endif
        EndIf

       // cMensagem+="Cliente/Loja: "+AllTrim(QRYSC6TES->C5_CLIENTE)+"-"+AllTrim(QRYSC6TES->C5_LOJACLI)+" | Produto: "+cCodProdut+" | TES: "+AllTrim(cTes)+" | PIS: "+CVALTOCHAR(_nValPis)+" | COFINS: "+CVALTOCHAR(_nValCof)+" | ICMS: "+CVALTOCHAR(_nValIcm)+/*" | ICMS DES: "+CVALTOCHAR(_nValIcmDes)+*/" | IPI: "+CVALTOCHAR(_nValIpi)+" | ST: "+CVALTOCHAR(_nValSol)+" | Valor Impostos: "+Alltrim(cValToChar(nValor))+Chr(13)+Chr(10)+Chr(13)+Chr(10)

        //i+=1
        QRYSC6TES->(DBSkip())

        _nValCof:=0
        _nValPis:=0
        _nValIcm:=0
        _nValSol:=0
        _nValIpi:=0
        cQryDel:=""
        nTxPis:=0
        nTxCofins:=0

    EndDo

   // Aviso("Simula็ใo Imposto",cMensagem,{"Ok"},3)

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
