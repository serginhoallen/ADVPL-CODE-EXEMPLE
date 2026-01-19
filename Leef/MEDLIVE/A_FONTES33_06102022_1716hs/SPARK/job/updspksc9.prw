#include "protheus.ch"
#include "topconn.ch"
#include 'parmtype.ch'
#include "tbiconn.ch"

/*/{Protheus.doc} UpdSPKSC9
Faz a liberação dos pedidos de acordo com a coleta do SPARK
@type function
@version 
@author Carlos Galimberti
@since 29/08/2020
@param lAuto, logical, Se prepara ambiente para rodar em JOB
@return return_type, Nulo
/*/
User function UpdSPKSC9(lAuto, cInPedido, cInOrdSep, cInRefatur)
    Local cC9Seq := "01"
    Local cBlCred:= ""
    Local cBlEst := ""
    Local aSC6Area :=  SC6->( GetArea())
    Local aSC9Area :=  SC9->( GetArea())
    Local aSB8Area :=  SB8->( GetArea())
    Local aSBFArea :=  SBF->( GetArea())
    Local cSPK_Pedido:= ""
    Local cSPK_Filial:= ""
    Local cSPK_Item:= ""
    Local cSPK_Seq:= ""
    Local cSPK_Ordem:= ""
    Local cSPK_OrdemComp:= ""
	Local cMensagem:=' '
    Private basekeep:=""

	//conout("######################################################################")
	//conout("######################## UpdSPKSC9 ###################################")
	//conout("Pedido: " + cInPedido )
	//conout("######################################################################")
    If Upper(alltrim(GetEnvServer())) $ GETMV("MV_SPKENV")
       basekeep := "KEEP_MEDLIVE.dbo."
    else
       basekeep := "KEEP_MEDLIVE_TESTES.dbo."
    endif 

    Default lAuto :=  .T.
    Default cInOrdSep := ""
    Default cInRefatur := .F.

    if lAuto
        RPCSetType(3)
        Prepare Environment Empresa "01" Filial "0101" Modulo "FAT" FUNNAME "INTSPK"
    endif

    IF Select("PEDSPK") <> 0
        PEDSPK->( DBCloseArea())
    Endif

    /*
    Abre a tabela de integração dos pedidos de venda coletados SPARK
    */
    cQry := "SELECT filial, id, pedido, item, sequencia, produto, convert(varchar,validade,112) [validade], lote,  substring(ordem, 5, 6) as ordem, ordem as ordem_completa, qtd_coletada "
    cQry += "FROM " + basekeep + "integracao_spark_retornos "
    cQry += "WHERE "
    if !lAuto
        cQry += "  pedido = '" + cInPedido + "' AND "
    endif
    cQry += "  ret_protheus is null "
    cQry += "  AND deleted_at IS NULL "
    If !Empty(cInOrdSep)
        cQry += " AND ordem = '" + cInOrdSep + "'"
    EndIf
    cQry += " order by pedido, item, ordem "
    dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"PEDSPK",.T.,.T.)
    TCSetField("PEDSPK","validade","D",8,0)
	//conout("SQL :")
	//conout("--------------------------------------------------------------------")
	//conout(cQry)
	//conout("--------------------------------------------------------------------")
    DBGotop()

    //Deleta SC9s para posterior reinsercao
    If (PEDSPK->(!Eof()))
        cSPK_Filial     :=  Left(PEDSPK->filial,4)
        cSPK_Pedido     :=  Left(PEDSPK->pedido,6)
        cSPK_Ordem      :=  Left(PEDSPK->ordem, 6)
        cSPK_OrdemComp  := PEDSPK->ordem_completa

		//conout("Filial:" + cSPK_Filial)
		//conout("Pedido: " + cSPK_Pedido )
		//conout("Ordem: " + cSPK_Ordem )
		//conout("OrdemComp :" + cSPK_OrdemComp)

        DBSelectArea("SC9")
        DBSetOrder(13)
        DBSeek(xFilial("SC9") + Left(PEDSPK->pedido,6))
		//conout("While")
        While SC9->(!EoF()) .And. AllTrim(SC9->C9_FILIAL) + AllTrim(SC9->C9_PEDIDO) == AllTrim(cSPK_Filial) + AllTrim(cSPK_Pedido)
			//conout("--------------------------------------------------------------------------")
			//conout("C9_NFISCAL:" + SC9->C9_NFISCAL)
			//conout("C9_BLCRED:" + SC9->C9_BLCRED)
			//conout("C9_CHVSPK:" + SC9->C9_BLEST)
			//conout("C9_CHVSPK:" + SC9->C9_CHVSPK)
			//conout("C9_CHVSPK:" + SC9->C9_ORDSEP)
			//conout("C9_PRODUTO:" + SC9->C9_PRODUTO)
			//conout("C9_LOCAL:" + SC9->C9_LOCAL)
			//conout("C9_LOTECTL:" + SC9->C9_LOTECTL)
			//conout("C9_QTDLIB:" + CValToChar(SC9->C9_QTDLIB))

            If (!cInRefatur .And. Empty(SC9->C9_CHVSPK) .And. AllTrim(SC9->C9_ORDSEP) == AllTrim(cSPK_Ordem))
				//conout("If  Inicio")
                AtuB8Emp(SC9->C9_PRODUTO,SC9->C9_LOCAL,SC9->C9_LOTECTL,SC9->C9_QTDLIB,"-") // Atualiza saldo SBF + SB8
                Reclock("SC9",.F.)
				//conout("SC9->(DBDelete())")
                SC9->(DBDelete())
                SC9->(DBUnlock())
				//conout("If Fim")
            ElseIf (cInRefatur .And. Empty(SC9->C9_NFISCAL) .And. Empty(SC9->C9_BLCRED) .And. Empty(SC9->C9_BLEST))
				//conout("ElseIf  Inicio")
				//conout("Atualiza saldo SBF + SB8")
                AtuB8Emp(SC9->C9_PRODUTO,SC9->C9_LOCAL,SC9->C9_LOTECTL,SC9->C9_QTDLIB,"-") // Atualiza saldo SBF + SB8
				//conout("SC9->(DBDelete())")
                Reclock("SC9",.F.)
                SC9->(DBDelete())
                SC9->(DBUnlock())
				//conout("ElseIf  Fim")
			EndIf
			//conout("--------------------------------------------------------------------------")
			//conout(" ")
            SC9->(DBSkip())
        EndDo
		//conout("EndDo")
    EndIf

	//conout("While PEDSPK->(!EoF())")
    While PEDSPK->(!EoF())
		//conout("--------------------------------------------------------------------------")
        cSPK_Filial     := Left(PEDSPK->filial,4)
        cSPK_Pedido     := Left(PEDSPK->pedido,6)
        cSPK_Produto    := Left(PEDSPK->produto,15)
        cSPK_Item       := Left(PEDSPK->item,4 )
        cSPK_Lote       := Left(PEDSPK->lote,40)
        cSPK_Ordem      := Left(PEDSPK->ordem, 6)
        cSPK_Seq        := Left(PEDSPK->sequencia, 2)
        cSPK_OrdemComp  := PEDSPK->ordem_completa
        nSPK_Qtde       :=  PEDSPK->qtd_coletada
        nSPK_Qtde2      := 0
        cSPK_Validade   := PEDSPK->validade //validade do lote
        nSPK_id         :=  PEDSPK->id
		//PAulo Soares 14/04/2022 Problemas com espaços
		cSPK_Produto:=PADR( Alltrim(cSPK_Produto), TamSX3( "C9_PRODUTO" )[1], " " )
		cSPK_Item:=PADR( Alltrim(cSPK_Item), TamSX3( "C9_ITEM" )[1], " " )

		//conout("--------------------------------------------------------------------------")
		//conout("cSPK_Pedido:" + cSPK_Pedido + "#")
		//conout("cSPK_Item" + cSPK_Item+ "#")
		//conout("cSPK_Lote:" + cSPK_Lote+ "#")
		//conout("cSPK_Ordem:" + cSPK_Ordem+ "#")
		//conout("C9_PRODUTO:" + cSPK_Produto+ "#")
		//conout("cSPK_Seq:" + cSPK_Seq)
		//conout("nSPK_Qtde:" + CValToChar(nSPK_Qtde))
        //Busca Quantidade2
        DBSelectArea("SB1")
        SB1->(DBSetOrder(1))
        SB1->(DBSeek(xFilial("SB1") + cSPK_Produto))
        If (SB1->(Found()) .And. SB1->B1_CONV > 0) 
            nSPK_Qtde2 := IIF(SB1->B1_TIPCONV == "D", nSPK_Qtde / SB1->B1_CONV, nSPK_Qtde * SB1->B1_CONV)
        Else
            nSPK_Qtde2 := 0
        EndIf
        //

        DBSelectArea("SC6")
        DBSetorder(1)
// If DBSeek(xfilial("SC6") + cSPK_Pedido + cSPK_Item + cSPK_Produto) .And. SC6->C6_QTDVEN - SC6->C6_QTDENT > 0
// A regra acima permite faturar itens sem sair na nota, corrigido o problema removendo a validação SC6->C6_QTDVEN - SC6->C6_QTDENT > 0 Paulo Soares 17/03/2022
		SC6->(DbGoTop())
		If SC6->(msSeek(xfilial("SC6") + cSPK_Pedido + cSPK_Item + cSPK_Produto))
			//conout("C6_QTDENT:" + CValToChar(SC6->C6_QTDENT))
			//conout("C6_QTDVEN:" + CValToChar(SC6->C6_QTDVEN))
            RecLock("SC9",.T.)
            SC9->C9_FILIAL  := xFilial("SC9")
            SC9->C9_PEDIDO  := SC6->C6_NUM
            SC9->C9_ITEM    := SC6->C6_ITEM
            SC9->C9_SEQUEN  := cSPK_Seq
            SC9->C9_PRODUTO := SC6->C6_PRODUTO
            SC9->C9_CLIENTE := SC6->C6_CLI
            SC9->C9_LOJA    := SC6->C6_LOJA
            SC9->C9_PRCVEN  := SC6->C6_PRCVEN
            SC9->C9_DATALIB := dDataBase
            SC9->C9_CHVSPK  := cSPK_OrdemComp
            SC9->C9_ORDSEP  := cSPK_Ordem
            SC9->C9_LOTECTL := cSPK_Lote
            SC9->C9_QTDLIB  := nSPK_Qtde
            SC9->C9_QTDLIB2 := nSPK_Qtde2
            SC9->C9_DTVALID := cSPK_Validade //Posicione("SB8",3, xFilial("SB8")+ SC6->C6_PRODUTO+SC6->C6_LOCAL+RetCampo("B8_LOTECTL",CSPK_Lote),"B8_DTVALID")
            SC9->C9_BLCRED  := cBlCred
            SC9->C9_BLEST   := cBlEst
            SC9->C9_AGREG  := &(SuperGetMv("MV_AGREG"))
            SC9->C9_GRUPO  := &(SuperGetMv("MV_GRUPFAT"))
            SC9->C9_LOCAL  := SC6->C6_LOCAL
            SC9->C9_SERVIC := SC6->C6_SERVIC
            SC9->C9_PROJPMS:= SC6->C6_PROJPMS
            SC9->C9_TASKPMS:= SC6->C6_TASKPMS
            SC9->C9_LICITA := SC6->C6_LICITA
            SC9->C9_TPCARGA:= SC5->C5_TPCARGA
            SC9->C9_ENDPAD := SC6->C6_ENDPAD
            SC9->(DBUnlock())
            AtuB8Emp(SC9->C9_PRODUTO,SC9->C9_LOCAL,cSPK_Lote,SC9->C9_QTDLIB,"+")
			// atualiza flag data e hora e registra como integrado.
			nStatus := TcSQLExec("UPDATE "+ basekeep +"integracao_spark_retornos SET ret_protheus =  getdate() where id = "+str(nspk_id))
			If (nStatus < 0)
				//conout("TCSQLError() " + TCSQLError())
			Endif
        Else
            DBSelectArea("ZA4")
            RecLock("ZA4", .T.)
			ZA4->ZA4_FILIAL := xFilial('ZA4')
			ZA4->ZA4_PEDIDO := cSPK_Pedido
			ZA4->ZA4_ITPED  := cSPK_Item
			ZA4->ZA4_PRODUT := cSPK_Produto
			ZA4->ZA4_CONTRA := ""
			ZA4->ZA4_MEDICA := ""
			ZA4->ZA4_ROMANE := ""
			ZA4->ZA4_NOTA 	:= ''
			ZA4->ZA4_SERIE  := ''
			ZA4->ZA4_QUANTI := nSPK_Qtde
			ZA4->ZA4_ETAPA  := "Item não encontrado no pedido"
			ZA4->ZA4_USUARI := "Keep"
			ZA4->ZA4_DATA 	:= date()
			ZA4->ZA4_HORA 	:= time()
			ZA4->ZA4_AMBIEN:= basekeep
			ZA4->(DBUnlock())
            cMensagem:="O Pedido:#" + cSPK_Pedido + "# não faturou o Produto:#" + cSPK_Produto + "# Item:#" + cSPK_Item + "#, não sai na nota fiscal favor verificar "

			 U_FBEMail('ti@medlive.com.br', ' '  ,' ', 'Item não Faturado na NF', NIL, cMensagem, .F.)
        Endif
        PEDSPK->(DBSkip())
    EndDo
	//conout("EndDo")
    DBCloseArea()

    RestArea( aSC6Area )
    RestArea( aSC9Area )
    RestArea( aSB8Area )
    RestArea( aSBFArea )
Return

/*/{Protheus.doc} RetCampo
Função para ajustar o tamanho exato contido nos dicionarios de dados (SX3)

@param cCampo: nome do campo no dicionário de dados.
@param cConteudo: conteudo do campo para ser formatado.
@return Retorno o conteúdo esperado.

@author Carlos Galimberti
@since 25/08/2019
@version P12.1.17
/*/
Static Function RetCampo(cCampo,cConteudo)
    Local nTam := TamSX3(cCampo)[1]
Return cConteudo + space( nTam - len(cConteudo))

/*/{Protheus.doc} AtuB8Emp
Função para atualizar o saldo do campo B8_EMPENHO

@param cProduto: Código do Produto
@param cLocal: Armezem do Produto
@param cLoteCTL: Numero do Lote do Produto.
@param nQtd: Quantidade para movimentação.
@param cOper: Informa se a operação é soma ou substracao.
@return lógico.

@author Carlos Galimberti
@since 09/10/2019
@version P12.1.17
/*/

Static Function AtuB8Emp(cProduto,cLocal,cLotectl,nQtd,cOper)
    Local lRet := .f.
    Local aArea := GetArea()

    DBSelectArea("SB8")
    DBSetOrder(3)
    IF DBSeek( xFilial("SB8")+ cProduto + cLocal + cLoteCTL)
        Reclock("SB8",.F.)
        IF cOper == "-"
            SB8->B8_EMPENHO := iif(SB8->B8_EMPENHO <= 0, 0,SB8->B8_EMPENHO - nQtd)
        ELSE
            SB8->B8_EMPENHO := iif(SB8->B8_EMPENHO < 0, 0,SB8->B8_EMPENHO + nQtd)
        ENDIF
        MsUnlock()
    Endif


    DbSelectArea("SBF")
    DbSetOrder(2)//BF_FILIAL+BF_PRODUTO+BF_LOCAL+BF_LOTECTL+BF_NUMLOTE+BF_PRIOR+BF_LOCALIZ+BF_NUMSERI
    If DbSeek(xFilial("SBF")+cProduto + cLocal + cLoteCTL + Padr(" ",Len(SB8->B8_NUMLOTE)) +"ZZZ"+"WMS-SPARK      ")
        Reclock("SBF",.F.)
        IF cOper == "-"
            SBF->BF_EMPENHO := iif(SBF->BF_EMPENHO <= 0, 0,SBF->BF_EMPENHO - nQtd)
        ELSE
            SBF->BF_EMPENHO := iif(SBF->BF_EMPENHO < 0, 0,SBF->BF_EMPENHO + nQtd)
        ENDIF
        MsUnlock()
    Endif
    RestArea(aArea)
return lRet

