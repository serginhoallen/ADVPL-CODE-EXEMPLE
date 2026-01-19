#include 'totvs.ch'

/*/{Protheus.doc} XMLCTE24
// Ponto de entrada para adicionar botões na tela da Central XML
// Este ponto de entrada deve ser usado em conjunto com o XMLCTE07 ( Adiciona botões no vetor aButton que vai para a rotina Outras Ações )
@author Marcelo Alberto Lauschner
@since 03/08/2019
@version 1.0
@return Nil
@type User Function
/*/
User function XMLCTE24()

    Local	cInObj		:= ParamIxb[1]
    Local	oInObj		:= ParamIxb[2]
    Local	aAreaOld	:= GetArea()

    // Grupo Documento Entrada
    If cInObj == 'DOC'
      
        Private oBtnEndr1 := TMenuItem():New(oInObj, "Endereçar Aut.NFe"		 , , , ,{|| (sfEndDoc(1),Eval(bRefrPerg)) }, , , , , , , , , .T. )
        oInObj:add(oBtnEndr1)
        Private oBtnEndr2 := TMenuItem():New(oInObj, "Endereçar ( Rot.Padrão )"		 , , , ,{|| (sfEndDoc(2),Eval(bRefrPerg)) }, , , , , , , , , .T. )
        oInObj:add(oBtnEndr2)

        Private oBtnEndr3 := TMenuItem():New(oInObj, "End.Filtro NFe"		 , , , ,{|| (sfEndDoc(3),Eval(bRefrPerg)) }, , , , , , , , , .T. )
        oInObj:add(oBtnEndr3)

        // Grupo Relatórios
    ElseIf cInObj == 'REL'
        //Private oBtnCust1 := TMenuItem():New(oInObj, "Rel.Bradesco"		 , , , ,{|| (U_BFFR011(),Eval(bRefrPerg)) }, , , , , , , , , .T. )
        //oInObj:add(oBtnCust1)
        If lSuperUsr .Or. lComprUsr
            //	Private oBtnCust2 := TMenuItem():New(oInObj, "Rel.Notas Geral"		 , , , ,{|| (U_MLXMLR02(),Eval(bRefrPerg)) }, , , , , , , , , .T. )
            //		oInObj:add(oBtnCust2)
        Endif
        // Grupo Consultas
    ElseIf cInObj == 'CON'

    Endif

    RestArea(aAreaOld)

Return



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

    Local cLocalizPd      := "WMS-SPARK"

    Local cQry		    := ""
    Local aCabSDA    	    := {}
    Local aItSDB    	    := {}
    Local _aItensSDB  	:= {}
    Local aAreaOld        := GetArea()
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

            cQry := "SELECT DA_PRODUTO,DA_NUMSEQ,DA_DATA,DA_SALDO,DA_NUMSEQ,DA_LOCAL"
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

                        DbSelectArea("NNR")
                        DbSetOrder(1)//NNR_FILIAL, NNR_CODIGO
                        If DbSeek(xFilial("NNR")+QSDA->DA_LOCAL) 
                            If !Empty(NNR->NNR_ENDPAD)
                                cLocalizPd  := NNR->NNR_ENDPAD
                            Else
                                cLocalizPd      := "WMS-SPARK"
                            Endif 
                        Else 
                            cLocalizPd      := "WMS-SPARK"
                        Endif 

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
