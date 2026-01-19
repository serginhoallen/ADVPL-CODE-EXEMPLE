#Include 'totvs.ch'

/*/{Protheus.doc} XMLCTE07
(Ponto de entrada Central XML para adicionar mais botões em Ações Relacionadas)
@type function
@author Marcelo Alberto Lauschner
@since 14/06/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function XMLCTE07()

    Local	aUsrBtn	:= ParamIxb[1]
    Local   aNewBtn := {}
    Local   iP

    Aadd(aNewBtn,{"PRETO"	,{|| sfEndDoc(1), Eval(bRefrPerg)  }, "Endereçar NF "})
    Aadd(aNewBtn,{"PRETO"	,{|| sfEndDoc(2), Eval(bRefrPerg)  }, "Endereçar Tudo "})
    Aadd(aNewBtn,{"PRETO"	,{|| sfEndDoc(3), Eval(bRefrPerg)  }, "End.Doc "})

    For iP := 1 To Len(aUsrBtn)
        Aadd(aNewBtn,aUsrBtn[iP])
    Next 


Return aNewBtn


/*/{Protheus.doc} sfEndereca
Função para endereçar automaticamente a nota fiscal
@type function
@version
@author Marcelo Alberto Lauschner
@since 01/08/2020
@param cInCli, character, param_description
@param cInLoja, character, param_description
@param cLocalizPd, character, param_description
@return return_type, return_description
/*/
Static Function sfEndDoc(nInOpc)

    Local   cLocalizPd      := "WMS-SPARK"

    Local	cQry		    := ""
    Local 	aCabSDA    	    := {}
    Local 	aItSDB    	    := {}
    Local 	_aItensSDB  	:= {}
    Local   aAreaOld        := GetArea()
    Private	lMsErroAuto     := .F.

    //mv_par01 - Bloqueia Data Validade Vencida   1 - Sim 2 - Nao  ³
    U_GravaSx1(Padr("MTA265",Len(SX1->X1_GRUPO)),"01",2)
    //mv_par02 - Sugere Localizacoes              1 - Sim 2 - Nao  ³
    U_GravaSx1(Padr("MTA265",Len(SX1->X1_GRUPO)),"02",2)

    If nInOpc == 1

        DbSelectArea("SF1")
        DbSetOrder(8)
        If DbSeek(XFilial("SF1")+CONDORXML->XML_CHAVE)

            //Cabeçalho com a informação do item e NumSeq que sera endereçado.

            cQry := "SELECT DA_PRODUTO,DA_NUMSEQ,DA_DATA,DA_SALDO,DA_NUMSEQ"
            cQry += "  FROM " + RetSqlName("SDA") + " DA "
            cQry += " WHERE D_E_L_E_T_ =' ' "
            cQry += "   AND DA_SALDO > 0 "
            cQry += "   AND DA_FILIAL = '" + xFilial("SDA") + "'"
            cQry += "   AND DA_SERIE = '"+SF1->F1_SERIE+"' "
            cQry += "   AND DA_DOC = '" +SF1->F1_DOC+"' "
            cQry += "   AND DA_LOJA = '" + SF1->F1_LOJA+ "'"
            cQry += "   AND DA_CLIFOR = '" + SF1->F1_FORNECE + "' "

            dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"QSDA",.T.,.F.)

            If !Eof()
                If MsgYesNO("Deseja fazer o endereçamento dos produtos desta nota automaticamente agora?",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))) )
                    DbSelectArea("QSDA")
                    While !Eof()

                        aCabSDA := {;
                            {"DA_PRODUTO" ,QSDA->DA_PRODUTO		,Nil},;
                            {"DA_NUMSEQ"  ,QSDA->DA_NUMSEQ		,Nil}}

                        //Dados do item que será endereçado
                        aItSDB := {;
                            {"DB_ITEM"	  	,"0001"	,Nil},;
                            {"DB_ESTORNO"  	," "	      		,Nil},;
                            {"DB_LOCALIZ"  	,cLocalizPd		   	,Nil},;
                            {"DB_DATA"	   	,STOD(QSDA->DA_DATA),Nil},;
                            {"DB_QUANT"  	,QSDA->DA_SALDO     ,Nil}}

                        Aadd(_aItensSDB,aitSDB)
                        lMsErroAuto := .F.
                        //Executa o endereçamento do item
                        Begin Transaction
                            MATA265( aCabSDA, _aItensSDB, 3)
                        End Transaction

                        _aItensSDB	:= {}

                        If lMsErroAuto
                            DisarmTransaction()
                            MostraErro()
                        Else
                            //MsgAlert("Processamento Ok!" + QSDA->DA_PRODUTO + " - " + QSDA->DA_NUMSEQ)
                        Endif

                        DbSelectArea("QSDA")
                        DbSkip()
                    Enddo
                Endif
                QSDA->(DbCloseArea())
            Endif
        Endif

        If  MsgYesNO("Deseja fazer a verificação da Data de Validade de Lotes agora?",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))) )
            lEnd    := .F.
            Processa({|lEnd| BloqData(.T.)},OemToAnsi("Verificando Data de Validade dos Lotes"),OemToAnsi("Verificando Lotes com data de validade vencida ..."),.F.)
        Endif

    ElseIf nInOpc == 2

        MsgInfo("Não implementada esta funcionalidade ainda! Será aberta a rotina padrão de Endereçamento de Produtos.",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))) )

        Mata265()
    
    ElseIf nInOpc == 3

        DbSelectArea("SF1")
        DbSetOrder(8)
        If DbSeek(XFilial("SF1")+CONDORXML->XML_CHAVE)
            cFilSDA := xFilial("SDA")
            //Cabeçalho com a informação do item e NumSeq que sera endereçado.

            DbSelectArea("SDA")
            DbSetOrder(1)
            Set Filter To DA_FILIAL == cFilSDA .And. DA_SERIE == SF1->F1_SERIE .And. DA_DOC == SF1->F1_DOC .And. DA_LOJA == SF1->F1_LOJA .And. DA_CLIFOR == SF1->F1_FORNECE 
            
            Mata265()

            DbSelectArea("SDA")
            DbSetOrder(1)
        Endif 
    Endif

    RestArea(aAreaOld)

Return

