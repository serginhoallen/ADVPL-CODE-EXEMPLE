//{IX} ================================================================================
//{IX} 000037 = User Function FB101EDI(nEmpresa)
//{IX} 000115 = Static Function fImpTdFarma(cPathArq)
//{IX} 000430 = Static Function fImpExpArq(cPathArq)
//{IX} 000704 = Static Function fBuscaCli(cCGC)
//{IX} 000752 = Static Function fBuscaProd(cCodEAN)
//{IX} 000787 = Static Function f BuscaCFOP(cTES,cCodCli,cLojCli)
//{IX} 000819 = Static Function fBuscaTES(aArray)
//{IX} 000844 = Static Function fAltSZH(cPedido)
//{IX} 000853 = Static Function fArqRet()
//{IX} 000878 = Static Function fArqRetTF()
//{IX} 000905 = static function tdFarmaLt(cLinha)
//{IX} ================================================================================
#Include "RWMake.ch"
#Include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
#Include "Fileio.ch"
//-------------------------------------------------------------------
//  PROGRAMA: FB101EDI
//-------------------------------------------------------------------
// DESCRIÇÃO: Realiza importação de    pedido do call center
//-------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato     DATA: 07/12/2015
//-------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br
//-------------------------------------------------------------------
//         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL
//+--------------+--------+------------------------------------------
//  Programador  | Data   | Motivo da Alteracao
//+--------------+--------+------------------------------------------
//Diógnes    |25/04/19| Diversas melhorias nos logs
//+--------------+--------+------------------------------------------
///*
//Observações:
//*/
User Function FB101EDI(nEmpresa)
   Local aArea  := GetArea()
   Local cArq  := ""
   Local cDestino := ""
   Local cPath  := GetSrvProfString ("ROOTPATH","")
   Local aArqDir := ""
   Local _i  := 0
   Private _aAux  := {}
   Private _lMoveArq := .T.
   Private _cTitErro := "Importação de Pedidos do Call Center. "
   Default  nEmpresa   := 2
   PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'pm' PASSWORD '963852' TABLES 'SE1,SA1,SE2,SUA,SUB,SB1,Z09' MODULO 'FAT'
   //conout('Executando 101EDI na filial')
   //conout(xFilial('SB1'))
   If (xFilial('SB1') == '0101')
      ///*
      //Acha arquivo de acordo com a empresa
      //*/
      cPathArq := iif(nEmpresa ==1,"\Integracao\Download\*.PED",iif(nEmpresa==2,"\Integracao\Download\*.TXT",""))
      aArqDir  := DIRECTORY(cPathArq, "")
      If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
         //conout("##Iniciando processao de importação de pedidos fidelize - FB101EDI")
         //PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' MODULO 'FAT'  TABLES 'SUA,SUB'
      EndIf
      // For para todos os arquivos encontrados
      For _i := 1 to Len(aArqDir)
         _aAux := Separa(aArqDir[_i][1],"_",.T.) // separa a String
         aAdd(_aAux, "")         //
         // Verufica se nome do arquivo começa com PED ou PEDIDO
         If subStr(Upper(_aAux[1]),0,3) == "PED"
            //Seleciona origem e destino do arquivo.
            cArq   := "\Integracao\Download\" + aArqDir[_i][1]
            cDestino := "\Integracao\Download\Processados\" + aArqDir[_i][1]
            _lMoveArq := .T.
            //Verifica empresa e chama as funções separadas
            if nEmpresa == 1
               If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
                  //conout("##Iniciando uma importação - FB101EDI" + " -> " + DTOC(Date()) + " " + Time())
                  fImpExpArq(cArq)
                  //conout("##Importação com sucesso - FB101EDI" + " -> " + DTOC(Date()) + " " + Time())
               Else
                  Processa({|| fImpExpArq(cArq) }, "Importando pedido do Call Center")
               EndIf
               // Altera o pedido na tabela SZH para alterado
               fAltSZH(_aAux[2])
            elseif nEmpresa == 2
               If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
                  //conout("##Iniciando uma importação - FB101EDI" + " -> " + DTOC(Date()) + " " + Time())
                  fImpTdFarma(cArq)
                  //conout("##Importação com sucesso - FB101EDI" + " -> " + DTOC(Date()) + " " + Time())
               Else
                  // -- chama rotina de importacao
                  Processa({|| fImpTdFarma(cArq) }, "Importando pedido do Call Center do Tudo Farma")
               EndIf
               cNomeArq := subStr(_aAux[4],1,10)
               // Altera o pedido na tabela SZH para alterado
               fAltSZH(cNomeArq)
            EndIf
            //Move arquivo para a pasta de processados
            //conout(cArq + " -> " + DTOC(Date()) + " " + Time())
            If _CopyFile(cArq, cDestino)
               fRenameEx(cDestino,upper(cDestino))
               FErase("\Integracao\Download\" + aArqDir[_i][1])
            EndIf
            //conout(cDestino)
         EndIf
      Next _i
      RestArea(aArea)
      If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
         //conout("##Processo de importação de pedidos fidelize finalizado - FB101EDI -> " + DTOC(Date()) + " " + Time())
      EndIf
   Else
      //conout('Nao executado filial incorreta')
   EndIf
Return
//-- desenvolvido para importar pedidos da Tudo Farma
//-- Autor: Alisson R. Teles
//-- Data: Dec 26 2016
Static Function fImpTdFarma(cPathArq)
   Local aCliente := {}
   Local aCabec := {}
   Local aItem  := {}
   Local aItens := {}
   Local aLinha := {}
   Local aProd  := {}
   Local aAux  := {}
   Local aCampos := {"UA_NUM", "UA_CLIENTE", "UA_LOJA" }
   Local cCFOP  := ""
   Local cCGC  := ""
   Local cCodEAN := ""
   Local cLinha := ""
   Local cProdOper := ""
   Local cStatus := ""
   Local cLinRet := ""
   Local cInconf := ""
   Local cErros := ""
   Local cPedFide := subStr(_aAux[4],1,10)
   Local cSiglaFid := "TDF"
   Local cDataArq := SubStr(DTOS(MsDate()),1,4) + "-" + SubStr(DTOS(MsDate()),5,2) + "-" + SubStr(DTOS(MsDate()),7,2) + " " + Time()
   Local nCont  := 0
   Local nTotProd := 0
   Local nQtdProd := 0
   LOcal _i :=0
   Local nSldPrd  := 0
   Local xI  := 0
   Local nVlProdT := 0
   Local lValidCli := .T.
   Private lMotivo := .F.
   Private _cMotPed := "101"
   Private _cMotProd := ""
   Private _aRetorno := {}
   Private _aErro  := {}
   Private _lAuto   := .T.
   Private lMsErroAuto := .F.
   Private lMsHelpAuto := .F.
   Private lTk271Auto  := .T.
   Private cNum := ""
   // Se arquivo não encontrado envia log de erro 1
   If !File(cPathArq)
      //alert('Erro')
      //u_EnviaWF(_cTitErro, "Arquivo não encontrado: " + cPathArq)
      Return
   EndIf
   // Abre arquivo
   FT_FUSE(cPathArq)
   ProcRegua(FT_FLASTREC())
   FT_FGOTOP()
   // -- laco que ira conter informacoes de orcamento
   pmCli:=""
   While !FT_FEOF()
      IncProc()
      cLinha := FT_FREADLN()
      aLinha := tdFarmaLt(cLinha) // transforma a linha em um Array
      // Se linha = 1 - Dados do pedido
      If aLinha[1] == "1"
         // Busca cliente e executa validação
         cCGC := substr(aLinha[2],2,14)
         aCliente := fBuscaCli(cCGC)
         //conout("##Importação FB101EDI" + " -> " + DTOC(Date()) + " " + Time())
         //conout(aCliente[1])
         //conout("##Importação FB101EDI" + " -> " + DTOC(Date()) + " " + Time())
         //conout(aCliente[2])
         lValidCli := u_FB001VLC(aCliente[01], aCliente[02], "C", .F.)
         pmcli:=aCliente[01]+aCliente[02]
         If !lValidCli
            // Erro 5
            _cMotPed :=  "502"
            //conout("##Importação FB101EDI: Entrou erro bloqueio doc " + " -> " + DTOC(Date()) + " " + Time())
            aAdd( _aErro, "Cliente apresenta bloqueio por falta de documentos obrigatórios ou vencimento dos mesmos. Cod = " + aCliente[01] + ", Loja = " + aCliente[02])
            lMotivo  := .T.
         EndIf
         cNumPed := aLinha[3]
         // cOperador := TKOPERADOR()
         // If Empty(cOperador)
         // aAdd(_aErro, "Operador não cadastrado.")
         // EndIf
         // -- [para teste, depois tenho que alterar]
         cProdOper := "01"
         cNum := GetSXENum("SUA","UA_NUM")
         aCabec := { {"UA_FILIAL" , xFilial("SUA") , Nil},;
         {"UA_NUM"  , cNum     , Nil},;
         {"UA_CLIENTE", aCliente[01]   , Nil},;
         {"UA_LOJA"  , aCliente[02]   , Nil},;
         {"UA_EMISSAO", dDataBase   , Nil},;
         {"UA_CONDPG" , "005"     , Nil},;
         {"UA_VEND"  , "000007"    , Nil},;
         {"UA_STATUS" , "SUP"     , Nil},;
         {"UA_TMK"  , "1"     , Nil},;
         {"UA_OPERADO", ""      , Nil},;//Alterado
         {"UA_OPER"  , ""      , Nil},;//Alterado
         {"UA_MPEDTD" , cNumPed    , Nil},;
         {"UA_MTUDOF" , 'S'        , Nil},;
         {"UA_MSIGLAF", 'TDF'        , Nil}} // Sigla do Cliente na Fidelize
         // Itens do peddido
      ElseIf aLinha[1] == "2"
         nCont ++
         _cMotProd := "000"
         // Busca cod do prod pelo EAN e realiza validações
         aProd := fBuscaProd(aLinha[03])
         cQtdOrigi := aLinha[4]
         aLinha[4] := val(aLinha[4])
         If !Empty(SB1->B1_EDICONV)
            aLinha[4] := aLinha[4] * SB1->B1_EDICONV
         EndIf
         If !Empty(aProd[1])
            u_FB903FAT(aProd[1], .T.)
         EndIf
         // -- arredondamento de valor unitario para 5 casas decimais
         if VALTYPE(aProd[2]) == "N"
            if aProd[2] == 0
               aProd[2] := 0.01
            endif
         endif
         aProd[2] = round(aProd[2],TamSX3( "UB_VRUNIT" )[2] )
         If SB1->B1_QE <> 0.and. aLinha[4] % SB1->B1_QE <> 0 .And. aLinha[4] <> 0
            aAdd(_aErro, "Validação: Quantidade digitada para o produto " + aProd[1] + " não é multiplo da Quantidade da Embalagem(B1_QE) = " + cValToChar( SB1->B1_QE ))
         EndIf
         dbSelectArea("SB2")
         SB2->(dbSetOrder(1))
         cLocal := SB1->B1_LOCPAD
         If SB2->(DbSeek( xFilial("SB2") + SB1->B1_COD + cLocal ))
            nSldPrd := SaldoSb2(,.T.,) // Passando .T., irá trazer a quantidade Disponível e não Saldo Atual.
         Endif
         ///*If aLinha[4] > nSldPrd
         //aAdd(_aErro, "Produto com falta no estoque. Cod Prod.: " + aProd[1])
         //_cMotProd := "201"
         //lMotivo := .T.
         //EndIf
         //*/
         //-------
         // TES e CFOP
         cTesRet := fBuscaTES( {2, cProdOper , aCliente[1], aCliente[2], "C", aProd[1], "UB_TES"})
         cCFOP  := fBuscaCFOP(cTesRet,aCliente[1],aCliente[2])
         // -- validacao de quantidade
         ///*aItem    := {{"UB_ITEM"  , PadL(cValToChar(nCont), 2, "0"), ".T."},;
         //{"UB_PRODUTO" , aProd[1]  , ".T."},;
         //{"UB_QUANT"  , aLinha[4]  , '.T.'},;
         //{"UB_VRUNIT" , aProd[2]      , '.T.'},; //aProd[2] Valor do PMC
         //{"UB_VLRITEM", aLinha[4] * aProd[2],".T."},;
         //{"UB_TES"  , cTesRet  , ".T."}}*/
         // Aliquota de desc  val(06830)/100 =  68.30
         aLinha[5]        := (val(aLinha[5])/100)
         //produto  := Produto   * Quantidade
         nVlProdT   := (aProd[2] * aLinha[4])
         // 1000 - 100
         // xxx - 68.30
         // nVlProdT-((aLinha[5]*nVlProdT)/100)
         // 1000  -  (68.30*1000)/100  == 317
         //
         aItem  :=  {{"UB_FILIAL" , xFilial("SUB")                   , nil   },;
         {"UB_ITEM"  , PadL(cValToChar(nCont), 2, "0")             , nil  },;
         {"UB_PRODUTO" , aProd[1]                     , nil   },;
         {"UB_VRUNIT" , aProd[2]-((aLinha[5]*aProd[2])/100)            , '.T.' },; //aProd[2]*aLinha[5] //aProd[2] Valor do PMC
         {"UB_QUANT"  , aLinha[4]                     , '.T.' },;
         {"UB_MQTDF"  , aLinha[4]                     , nil   },; // -- campo para quantidade original do atendimento
         {"UB_VLRITEM" , Round(nVlProdT-((aLinha[5]*nVlProdT)/100), TamSX3("UB_VLRITEM")[2]) , nil   },;//VELHO (aLinha[4]*aProd[2])   //novo, com desconto ((aProd[2]*aLinha[4])  *   (100-aLinha[5])/100)
         {"UB_TES"  , cTesRet                     , nil   }}
         //{"UB_CF"   , cCFOP   , nil},;
         //{"UB_OPER"  , cProdOper  , nil} }
         //{"UB_DESC"  , Val(aLinha[4]), Nil},;
         aItem := aClone( FWVetByDic( aItem, "SUB", .F., 1 ) )
         aAdd(aItens, aItem)
      EndIf
      FT_FSKIP()
   EndDo
   // -- fecha arquivo
   FT_FUSE()
   _cTitErro += "Pedido Fidelize: " + cPedFide
   // Caso encontre algum dos erros de 2 a
   If Len(_aErro) > 0
      // alert("Envia email, ver log")
      //u_EnviaWF(_cTitErro, _aErro)
      RollBackSX8()
      For xI := 1 to Len(_aErro)
         cErros += _aErro[xI] + CHR(13) + CHR(10)
      Next xI
      MemoWrite("C:\Temp\ErrosArqOrc.log", cErros)
      // Gera arquivo de retorno com o motivo do erro
      cStatus := "12"
      cInconf := ""
      For _i := 1 to Len(_aErro)
         cInconf += _aErro[_i] + " | "
      Next
      // Gera arquivo de retorno?
      ///*If lMotivo
      //fArqRetTF()
      //EndIf*/
      dbSelectArea("SZH")
      SZH->(dbSetOrder(1))
      RecLock("SZH", .T.)
      SZH->ZH_FILIAL  := xFilial("SZH")
      SZH->ZH_STATUS  := cStatus
      SZH->ZH_DATA    := MsDate()
      SZH->ZH_HORA  := Time()
      SZH->ZH_CGC   := AllTrim(cCGC)
      SZH->ZH_ATENDIM := ""
      SZH->ZH_PROCESS  := "N"
      SZH->ZH_PEDFIDL  := cPedFide
      SZH->ZH_SIGLAIN := cSiglaFid
      SZH->ZH_OBS   := AllTrim(cInconf)
      SZH->(MsUnLock())
   EndIf
   If !lMotivo .And. Len(_aErro) == 0
      lTk271Auto  := .T.
      lMsErroAuto := .F.
      lMsHelpAuto := .F.
      // -- validacoes para exec auto
      aCols := aClone(aItens)
      n := Len(aCols)
      //varinfo("_aErro Diognes", aCabec)
      //varinfo("_aErro Diognes", aItens)
      //if !Empty(aCabec) .and. !empty(aItens)
      //TMKA271(aCabec,aItens,3,"2")
      //EndIf
      //Editado Diógnes Retirado a adição pela rotina TMKA271
      If !Empty(aCabec) .and. !empty(aItens)
         reclock("SUA",.t.)
         SUA->UA_FILIAL  :=xFilial("SUA")
         SUA->UA_NUM     :=cNum
         SUA->UA_EMISSAO :=dDataBase
         SUA->UA_DTLIM :=dDataBase
         SUA->UA_VEND    :="000007"
         SUA->UA_VEND2   :="000001"
         SUA->UA_CLIENTE :=aCabec[3][2]
         SUA->UA_LOJA    :=aCabec[4][2]
         SUA->UA_NATUREZ :=POSICIONE("SA1",1,xFilial('SA1')+aCabec[3][2]+aCabec[4][2],"A1_NATUREZ")
         SUA->UA_CONDPG  :="005"
         SUA->UA_STATUS  :="SUP"
         SUA->UA_TMK     :="1"
         SUA->UA_MPEDTD  :=aCabec[12][2]
         SUA->UA_MTUDOF  :='S'
         SUA->UA_MSIGLAF :='TDF'
         SUA->UA_OPER :="2"
         SUA->UA_MORIGEM :="99"
         SUA->UA_GERAWMS :="1"
         SUA->UA_MOEDA  :=1
         SUA->UA_MVLCURT :=POSICIONE("SA1",1,xFilial('SA1')+aCabec[3][2]+aCabec[4][2],'A1_MDIAVLT')
         MSUNLOCK()
         For nIt := 1 to len(aItens)
            reclock("SUB",.t.)
            SUB->UB_FILIAL :=xFilial("SUB")
            SUB->UB_ITEM   :=aItens[nIt][2][2]
            SUB->UB_NUM    :=cNum
            SUB->UB_PRODUTO:=aItens[nIt][3][2]
            SUB->UB_LOCAL  :=POSICIONE("SB1",1,xFilial("SB1")+aItens[nIt][3][2],"B1_LOCPAD")
            //SUB->UB_CF   :=aItens[nIt][2][2]
            SUB->UB_TES    :=aItens[nIt][7][2]
            SUB->UB_UM     :=POSICIONE("SB1",1,xFilial("SB1")+aItens[nIt][3][2],"B1_UM")
            SUB->UB_QUANT  :=aItens[nIt][4][2]
            SUB->UB_VRUNIT :=aItens[nIt][5][2]
            SUB->UB_VLRITEM:=aItens[nIt][6][2]
            SUB->UB_SERVIC :="019"
            SUB->UB_ENDPAD :="SAIDA"
            //SUB->UB_DTENTRE
            //SUB->UB_MPLUCRO:=aItens[nIt][2][2]
            //SUB->UB_PRESP  :=aItens[nIt][2][2]
            //SUB->UB_NUMPV  :=aItens[nIt][2][2]
            msunlock()
         Next nIt
      EndIf
      lTk271Auto := .F.
      If lMsErroAuto
         //conout("##Importação - FB101EDI: Erro no pedido "+ cPedFide + " -> " + DTOC(Date()) + " " + Time())
         MostraErro()
         MostraErro("\ArqErro\", "ErroIncPedCC-"+cPedFide+".log")
         _aErro := u_LeLogErro( 1, "\ArqErro\ErroIncPedCC-"+ cPedFide+".log", aCampos)
         // alert("Envia email, ver log")
         //varinfo("_aErro Diognes", _aErro)
         //u_EnviaWF(_cTitErro, _aErro)
         _aErro := u_LeLogErro( 3, "\ArqErro\ErroIncPedCC-"+ cPedFide+".log", aCampos)
         //varinfo("_aErro Diognes", _aErro)
         cInconf := ""
         For _i := 1 to Len(_aErro)
            cInconf += _aErro[_i] + " | "
         Next
         //conout("##Importação - FB101EDI: Erro: "+ cInconf + " -> " + DTOC(Date()) + " " + Time())
         cStatus := "12"
         dbSelectArea("SZH")
         SZH->(dbSetOrder(1))
         RecLock("SZH", .T.)
         SZH->ZH_FILIAL  := xFilial("SZH")
         SZH->ZH_STATUS  := cStatus
         SZH->ZH_DATA    := MsDate()
         SZH->ZH_HORA := Time()
         SZH->ZH_CGC  := AllTrim(cCGC)
         SZH->ZH_ATENDIM := ""
         SZH->ZH_PROCESS := "N"
         SZH->ZH_PEDFIDL := cPedFide
         SZH->ZH_SIGLAIN := cSiglaFid
         SZH->ZH_OBS  := AllTrim(cInconf)
         //DIOGNES adicionar o campo MEMO pra melhor visualização
         SZH->(MsUnLock())
         lRet := .F.
      Else
         //alert("Envia email, ver log")
         //conout('correto')
         //u_EnviaWF("Pedido Fidelize: " + cPedFide, ": Orçamento Fidelize gerado: " + cNum, .F.)
         dbSelectArea("SZH")
         SZH->(dbSetOrder(1))
         RecLock("SZH", .T.)
         SZH->ZH_FILIAL  := xFilial("SZH")
         SZH->ZH_STATUS  := "02"
         SZH->ZH_DATA    := MsDate()
         SZH->ZH_HORA := Time()
         SZH->ZH_CGC  := AllTrim(cCGC)
         SZH->ZH_ATENDIM := cNum
         SZH->ZH_PROCESS := "S"
         SZH->ZH_PEDFIDL := cPedFide
         SZH->ZH_SIGLAIN := cSiglaFid
         SZH->(MsUnLock())
         //conout("##Importação Realizada Com Sucesso  -> " + DTOC(Date()) + " " + Time())
         ConfirmSX8()
      EndIf
   EndIf
Return Nil
Static Function fImpExpArq(cPathArq)
   Local aCliente := {}
   Local aCabec := {}
   Local aItem  := {}
   Local aItens := {}
   Local aLinha := {}
   Local aProd  := {}
   Local aAux  := {}
   Local aCampos := {"UA_NUM", "UA_CLIENTE", "UA_LOJA" }
   Local cCFOP  := ""
   Local cCGC  := ""
   Local cCodEAN := ""
   Local cLinha := ""
   Local cProdOper := ""
   Local cStatus := ""
   Local cLinRet := ""
   Local cInconf := ""
   Local cErros := ""
   Local cPedFide := _aAux[2]
   Local cSiglaFid := ""
   Local cDataArq := SubStr(DTOS(MsDate()),1,4) + "-" + SubStr(DTOS(MsDate()),5,2) + "-" + SubStr(DTOS(MsDate()),7,2) + " " + Time()
   Local nCont  := 0
   Local nTotProd := 0
   Local nQtdProd := 0
   Local nSldPrd  := 0
   Local xI  := 0
   Local lValidCli := .T.
   Private lMotivo := .F.
   Private _cMotPed := "101"
   Private _cMotProd := ""
   Private _aRetorno := {}
   Private _aErro  := {}
   Private _lAuto   := .T.
   Private lMsErroAuto := .F.
   Private lMsHelpAuto := .F.
   If !File(cPathArq)
      // alert('correto')
      //u_EnviaWF(_cTitErro, "Arquivo não encontrado: " + cPathArq)
      Return
   EndIf
   FT_FUSE(cPathArq)
   ProcRegua(FT_FLASTREC())
   FT_FGOTOP()
   While !FT_FEOF()
      IncProc()
      cLinha := FT_FREADLN()
      aLinha := Separa(cLinha,";",.T.)
      // Cabeçalho do pedido
      If aLinha[1] == "1"
         // Busca cliente e executa validação
         cCGC := aLinha[2]
         aCliente := fBuscaCli(cCGC)
         //conout("##Importação FB101EDI" + " -> " + DTOC(Date()) + " " + Time())
         //conout(aCliente[1])
         //conout("##Importação FB101EDI" + " -> " + DTOC(Date()) + " " + Time())
         //conout(aCliente[2])
         //Valida cliente (cod cliente , loja        ,Cli ou For  , visual (!execauto)
         lValidCli := u_FB001VLC(aCliente[01], aCliente[02], "C"   , .F.)
         //conout("##Importação FB101EDI" + " -> " + DTOC(Date()) + " " + Time())
         //conout(lValidCli)
         If !lValidCli
            _cMotPed :=  "502"
            //conout("##Importação FB101EDI: Entrou erro bloqueio doc " + " -> " + DTOC(Date()) + " " + Time())
            aAdd( _aErro, "Cliente apresenta bloqueio por falta de documentos obrigatórios ou vencimento dos mesmos. Cod = " + aCliente[01] + ", Loja = " + aCliente[02])
            lMotivo := .T.
         EndIf
         //----
         cNumPed := aLinha[8]
         cOperador := TKOPERADOR()
         If Empty(cOperador)
            aAdd(_aErro, "Operador não cadastrado.")
         EndIf
         // Alterado em 14-07-2016
         // Quando "B" é bonificação == '04'
         If aLinha[10] == "B"
            //cProdOper := "01"
            cProdOper := "04"
         Else
            //cProdOper := "04"
            cProdOper := "01"
         EndIf
         cNum := GetSXENum("SUA","UA_NUM")
         aCabec := { {"UA_FILIAL" , xFilial("SUA"), Nil},;
         {"UA_NUM"  , cNum    , Nil},;
         {"UA_CLIENTE", aCliente[01]  , Nil},;
         {"UA_LOJA"  , aCliente[02]  , Nil},;
         {"UA_EMISSAO", dDataBase  , Nil},;
         {"UA_CONDPG" , "005"   , Nil},;
         {"UA_VEND"  , "000001"   , Nil},;
         {"UA_STATUS" , "SUP"   , Nil},;
         {"UA_TMK"  , "1"    , Nil},;
         {"UA_OPERADO", cOperador  , Nil},;
         {"UA_OPER"  , "2"    , Nil},;
         {"UA_MPEDFID", cPedFide   , Nil},; // Numero Pedido Fidelize
         {"UA_MFIDELI", "S"    , Nil},; // Flag Pedido Fidelize
         {"UA_MSIGLAF", aLinha[12]  , Nil},; // Sigla do Cliente na Fidelize
         {"UA_NUMPCOM", aLinha[07]  , Nil} }
         // Array para o arquivo de retorno
         cLinRet:= "1;;" + cDataArq + ";;;;;;" + aLinha[12]
         cSiglaFid := aLinha[12]
         aAdd(_aRetorno, cLinRet)
         // Itens do peddido
      ElseIf aLinha[1] == "2"
         nCont ++
         _cMotProd := "000"
         // Busca cod do prod pelo EAN e realiza validações
         aProd := fBuscaProd(aLinha[02])
         cQtdOrigi := aLinha[3]
         If !Empty(SB1->B1_EDICONV)
            aLinha[3] := Val(aLinha[3]) * SB1->B1_EDICONV
         EndIf
         If !Empty(aProd[1])
            u_FB903FAT(aProd[1], .T.)
         EndIf
         If aLinha[3] % SB1->B1_QE <> 0 .And. aLinha[3] <> 0
            aAdd(_aErro, "Validação: Quantidade digitada para o produto " + aProd[1] + " não é multiplo de B1_QE = " + cValToChar( SB1->B1_QE ))
         EndIf
         dbSelectArea("SB2")
         SB2->(dbSetOrder(1))
         cLocal := SB1->B1_LOCPAD
         If SB2->(DbSeek( xFilial("SB2") + SB1->B1_COD + cLocal ))
            nSldPrd := SaldoSb2(,.T.,) // Passando .T., irá trazer a quantidade Disponível e não Saldo Atual.
         Endif
         //If aLinha[3] > nSldPrd
         // aAdd(_aErro, "Produto com falta no estoque. Cod Prod.: " + aProd[1])
         // _cMotProd := "201"
         // lMotivo := .T.
         //EndIf
         //-------
         // TES e CFOP
         cTesRet := fBuscaTES( {2, cProdOper , aCliente[1], aCliente[2], "C", aProd[1], "UB_TES"})
         cCFOP  := fBuscaCFOP(cTesRet,aCliente[1],aCliente[2])
         If Empty(SB1->B1_EDICONV)
            aProd[2]:= Val(aLinha[5])
         Else
            aProd[2]:= Val(aLinha[5]) / SB1->B1_EDICONV
         EndIf
         aItem  := { {"UB_FILIAL" , xFilial("SUB"), Nil},;
         {"UB_ITEM"  , PadL(cValToChar(nCont), 2, "0"), Nil},;
         {"UB_PRODUTO" , aProd[1]  , Nil},;
         {"UB_QUANT"  , aLinha[3]  , ".T."},;
         {"UB_VRUNIT" , Round( aProd[2], TamSX3( "UB_VRUNIT" )[2] ), ".T."},; //aProd[2] Valor do PMC
         {"UB_VLRITEM"   , Round( aLinha[3] * aProd[2] ,TamSX3( "UB_VLRITEM" )[2]),nil },;
         {"UB_TES"  , cTesRet  , Nil}}
         //{"UB_OPER"  , cProdOper  , Nil},;
         //{"UB_CF"  , cCFOP   , Nil} }
         //{"UB_DESC"  , Val(aLinha[4]), Nil},;
         aItem := aClone( FWVetByDic( aItem, "SUB", .F., 1 ) )
         aAdd(aItens, aItem)
         // Arquivo de retorno
         cLinRet:= "2;" + aLinha[02] + ";" + STRTRAN( AllTrim( Transform( cQtdOrigi, "@E 99999999.99" ) ), ",", "." ) + ";;;;" + _cMotProd + ";;;"
         aAdd(_aRetorno, cLinRet)
      Else
         nTotProd := Val(aLinha[2])
      EndIf
      FT_FSKIP()
   EndDo
   FT_FUSE()
   If Len(aItens) <> nTotProd
      _cMotPed :=  "703"
      lMotivo := .T.
      aAdd(_aErro, "Inconsistências nos dados do arquivo importado")
   EndIf
   cLinRet:= "9;;"
   aAdd(_aRetorno, cLinRet)
   cLinRet := ""
   // Ajusta Array do arquivo de retorno
   aAux := Separa(_aRetorno[1],";",.T.)
   For i := 1 to Len(aAux)
      If i == 6
         cLinRet += _cMotPed + ";"
      Else
         cLinRet += aAux[i] + ";"
      EndIf
   Next i
   cLinRet := SubStr(cLinRet, 1, Len(cLinRet) - 1 )
   _aRetorno[1] := cLinRet
   //------
   _cTitErro += "Pedido Fidelize: " + cPedFide
   If Len(_aErro) > 0
      // alert("Envia email, ver log")
      //varinfo("_aErro Diognes", _aErro)
      //u_EnviaWF(_cTitErro, _aErro)
      RollBackSX8()
      For xI := 1 to Len(_aErro)
         cErros += _aErro[xI] + CHR(13) + CHR(10)
      Next xI
      MemoWrite("C:\Temp\ErrosArqOrc.log", cErros)
      // Gera arquivo de retorno com o motivo do erro
      cStatus := "12"
      cInconf := ""
      For _i := 1 to Len(_aErro)
         cInconf += _aErro[_i] + " | "
      Next
      // Gera arquivo de retorno?
      If lMotivo
         fArqRet()
      EndIf
      dbSelectArea("SZH")
      SZH->(dbSetOrder(1))
      RecLock("SZH", .T.)
      SZH->ZH_FILIAL  := xFilial("SZH")
      SZH->ZH_STATUS  := cStatus
      SZH->ZH_DATA    := MsDate()
      SZH->ZH_HORA := Time()
      SZH->ZH_CGC  := AllTrim(cCGC)
      SZH->ZH_ATENDIM := ""
      SZH->ZH_PROCESS := "N"
      SZH->ZH_PEDFIDL := cPedFide
      SZH->ZH_SIGLAIN := cSiglaFid
      SZH->ZH_OBS  := AllTrim(cInconf)
      SZH->(MsUnLock())
   EndIf
   If !lMotivo .And. Len(_aErro) == 0
      lTk271Auto  := .T.
      lMsErroAuto := .F.
      lMsHelpAuto := .F.
      //N := Len(aItens)
      //SetModulo( "SIGATMK", "TMK" )
      //MSExecAuto( { |w,x,y,z| TMKA271(w,x,y,z) }, aCabec, aItens, 3 ,"2") // "2" Televendas
      TMKA271(aCabec,aItens,3,"2")
      lTk271Auto := .F.
      If lMsErroAuto
         //conout("##Importação - FB101EDI: Erro no pedido "+ cPedFide + " -> " + DTOC(Date()) + " " + Time())
         MOSTRAERRO()
         MostraErro("\ArqErro\", "ErroIncPedCC-"+cPedFide+".log")
         _aErro := u_LeLogErro( 1, "\ArqErro\ErroIncPedCC-"+ cPedFide+".log", aCampos)
         // alert("Envia email, ver log")
         //varinfo("_aErro Diognes", _aErro)
         //u_EnviaWF(_cTitErro, _aErro)
         //u_EnviaWF(_cTitErro, _aErro)
         _aErro := u_LeLogErro( 3, "\ArqErro\ErroIncPedCC-"+ cPedFide+".log", aCampos)
         cInconf := ""
         For _i := 1 to Len(_aErro)
            cInconf += _aErro[_i] + " | "
         Next
         //conout("##Importação - FB101EDI: Erro: "+ cInconf + " -> " + DTOC(Date()) + " " + Time())
         cStatus := "12"
         dbSelectArea("SZH")
         SZH->(dbSetOrder(1))
         RecLock("SZH", .T.)
         SZH->ZH_FILIAL  := xFilial("SZH")
         SZH->ZH_STATUS  := cStatus
         SZH->ZH_DATA    := MsDate()
         SZH->ZH_HORA := Time()
         SZH->ZH_CGC  := AllTrim(cCGC)
         SZH->ZH_ATENDIM := ""
         SZH->ZH_PROCESS := "N"
         SZH->ZH_PEDFIDL := cPedFide
         SZH->ZH_SIGLAIN := cSiglaFid
         SZH->ZH_OBS  := AllTrim(cInconf)
         SZH->(MsUnLock())
         lRet := .F.
      Else
         // alert('concluido')
         //u_EnviaWF("Pedido Fidelize: " + cPedFide, ": Orçamento Fidelize gerado: " + cNum, .F.)
         dbSelectArea("SZH")
         SZH->(dbSetOrder(1))
         RecLock("SZH", .T.)
         SZH->ZH_FILIAL  := xFilial("SZH")
         SZH->ZH_STATUS  := "02"
         SZH->ZH_DATA    := MsDate()
         SZH->ZH_HORA := Time()
         SZH->ZH_CGC  := AllTrim(cCGC)
         SZH->ZH_ATENDIM := cNum
         SZH->ZH_PROCESS := "S"
         SZH->ZH_SIGLAIN := cSiglaFid
         SZH->ZH_PEDFIDL := cPedFide
         SZH->(MsUnLock())
         //conout("##Importação Realizada Com Sucesso  -> " + DTOC(Date()) + " " + Time())
         ConfirmSX8()
      EndIf
   EndIf
Return
Static Function fBuscaCli(cCGC)
   Local aRet := {}
   Local cCamposEr := ''
   dbSelectArea("SA1")
   SA1->(dbSetOrder(3))// Ordena pelo CNPJ
   If SA1->(DbSeek(xFilial("SA1") + cCGC))
      aRet := {SA1->A1_COD, SA1->A1_LOJA}
      cCamposEr:=cCamposEr+IF(Empty(SA1->A1_PESSOA )  , "A1_PESSOA, " , "")
      cCamposEr:=cCamposEr+IF (Empty(SA1->A1_NOME   ) , "A1_NOME, "   , "")
      cCamposEr:=cCamposEr+IF (Empty(SA1->A1_END  )   , "A1_END, "    , "")
      cCamposEr:=cCamposEr+IF (Empty(SA1->A1_TIPO  )  , "A1_TIPO, "   , "")
      cCamposEr:=cCamposEr+IF (Empty(SA1->A1_COD_MUN ), "A1_COD_MUN, ", "")
      cCamposEr:=cCamposEr+IF (Empty(SA1->A1_MUN  )   , "A1_MUN, "    , "")
      cCamposEr:=cCamposEr+IF (Empty(SA1->A1_EST  )   , "A1_EST, "    , "")
      cCamposEr:=cCamposEr+IF (Empty(SA1->A1_BAIRRO ) , "A1_BAIRRO, " , "")
      cCamposEr:=cCamposEr+IF (Empty(SA1->A1_CEP  )   , "A1_CEP, "    , "")
      cCamposEr:=cCamposEr+IF (Empty(SA1->A1_PAIS  )  , "A1_PAIS, "   , "")
      cCamposEr:=cCamposEr+IF (Empty(SA1->A1_EMAIL )  , "A1_EMAIL, "  , "")
      cCamposEr:=cCamposEr+IF (Empty(SA1->A1_CODPAIS ), "A1_CODPAIS, ", "")
      cCamposEr:=cCamposEr+IF (Empty(SA1->A1_CGC  )   , "A1_CGC, "    , "")
      If cCamposEr != ''
         // Erro 2
         aAdd( _aErro, "Cliente possui os seguinte(s) campo(s)"+ cCamposEr +" não preenchidos")
         _cMotPed :=  "502"
         lMotivo := .T.
      EndIf
      //Erro 3
      If SA1->A1_MSBLQL == "1"
         aAdd( _aErro, "Cliente - " + SA1->A1_NOME + " bloqueado. Cod: " + SA1->A1_COD)
         _cMotPed :=  "503"
         lMotivo := .T.
      EndIf
   Else
      // Erro 4
      aRet := {"", ""}
      _cMotPed :=  "301"
      lMotivo := .T.
      aAdd( _aErro, "Não existe cliente cadastrado com o seguinte CNPJ/CPF: " + cCGC)
   EndIf
Return aRet
// ---------------------------------------------+
// Função: fBuscaProd       |
// ---------------------------------------------+
// Retorna: Array com as informações do produto |
// Posição:          |
// 01: Código do Produto       |
// 02: Preço da tabela PMC      |
// ---------------------------------------------+
Static Function fBuscaProd(cCodEAN)
   // Leef - Machado - 05/07/19
   // alterado para trabalhar com tabela Z09 e nao mais com SZA
   // alterado para trabalhar com campo VALPF e não mais com VALOR
   // --------------------------------------------------------------
   Local aRet := {}                              
   LOCAL CALIQ:="0"
   local naliq:=0
   //          
   dbSelectArea("SB1")
   dbSetOrder(5)  // FILIAL+CODBAR
   DbSeek(xFilial("SB1") + cCodEAN)
   //
   dbselectarea("F2Q")
   dbsetorder(1)
   dbseek(xfilial("F2Q")+SB1->B1_COD) 
   //
   DBSELECTAREA("SA1")
   DBSETORDER(1)
   DBSEEK(XFILIAL("SA1")+pmcli)
   //    
   if !empty(f2q->f2q_motise)
      naliq:=0
   elseif sa1->a1_est$"SP/MG"
      if f2q->f2q_tipanv=='1'
         naliq:=12
      else    
         naliq:=18 
      endif   
   elseif sa1->a1_est$"AC,AL,DF,ES,GO,MT,MS,PA,RR,SC,RS"
      naliq:=17
   elseif sa1->a1_est$"RO"
      naliq:=17.5      
   elseif sa1->a1_est$"RJ,AM,AP,BA,CE,MA,MG,PB,PE,PI,PR,RN,SE,SP,TO"
      naliq:=18        
   elseif sa1->a1_est$"RJ"
      naliq:=20
   endif   
   caliq:=str(naliq,6,2)
   dbSelectArea("SB1")
   dbSetOrder(5)  // FILIAL+CODBAR
   DbSeek(xFilial("SB1") + cCodEAN)
   if found()
      aAdd(aRet, SB1->B1_COD)
      dbSelectArea("Z09")
      dbSetOrder(1)
      filz09:=xFilial("Z09")
      DbSeek( filz09 + PADR(cCodEAN,15)+"N"+CALIQ)
      if found()
         If Empty(SB1->B1_EDICONV)
            aAdd(aRet, Z09->Z09_VALPF)
         Else
            aAdd(aRet, Z09->Z09_VALPF / SB1->B1_EDICONV )
         EndIf
      Else
         aAdd(aRet, 0.5)
         aAdd( _aErro, "Produto não encontrado na tabela do PMC, código EAN: " + cCodEAN)
         _cMotProd := "001"
         //lMotivo := .T.
      EndIf
      If SB1->B1_ATIVO == "N"
         // Erro 6
         aAdd( _aErro, "Produto descontinuado ou bloqueado. Cod EAN: " + cCodEAN )
         _cMotProd := "202"
         lMotivo := .T.
      EndIf
   Else
      aAdd(aRet, "") // 1- Código
      aAdd(aRet, 0.1) // 2- Valor
      _cMotProd := "001"
      //lMotivo := .T.
      aAdd( _aErro, "Não existe produto cadastrado com o seguinte código EAN: " + cCodEAN)
   EndIf
Return aRet
Static Function fBuscaCFOP(cTES,cCodCli,cLojCli)
   Local lRet
   Local aDadosCfo := {}
   dbSelectArea("SF4")
   SF4->(dbSetOrder(1))
   If SF4->(DbSeek(xFilial("SF4") + cTes))
      SA1->(DbSetOrder(1))
      If SA1->(DbSeek(xFilial("SA1") + cCodCli + cLojCli))
         AAdd(aDadosCfo,{"OPERNF","S"})
         AAdd(aDadosCfo,{"TPCLIFOR",SA1->A1_TIPO    })
         AAdd(aDadosCfo,{"UFDEST"  ,SA1->A1_EST     })
         AAdd(aDadosCfo,{"INSCR"   ,SA1->A1_INSCR   })
         AAdd(aDadosCfo,{"CONTR"   ,SA1->A1_CONTRIB })
         lRet := MaFisCfo( ,SF4->F4_CF,aDadosCfo )
      Else
         aAdd( _aErro, "Não existe CLIENTE cadastrado para o seguinte código: " + cCodCli)
         lMotivo := .T.
      EndIf
   ElseIf alltrim(cTes) = ""
      aAdd( _aErro, "Não foi possível encontrar uma TES para esse cadastro: ")
      lMotivo := .T.
   Else
      aAdd( _aErro, "Não existe TES cadastrada com o seguinte código: " + cTES)
      lMotivo := .T.
   EndIf
   ///* If SF4->(DbSeek(xFilial("SF4") + cTes))
   //lRet := SF4->F4_CF
   //Else
   //aAdd( _aErro, "Não existe TES cadastrada com o seguinte código: " + cTES)
   //EndIf
   //*/
Return lRet
Static Function fBuscaTES(aArray)
   Local cRet := ""
   aHeader := {}
   nUsado  := 0
   dbSelectArea('SX3')
   SX3->(dbSetOrder(1))
   SX3->(dbSeek('SUB'))
   While !EOF() .And. X3_ARQUIVO == "SUB"
      If X3Uso(SX3->X3_USADO) .And. cNivel >= X3_NIVEL
         nUsado++
         AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO , X3_PICTURE    ,;
         X3_TAMANHO   , X3_DECIMAL , AllTrim(X3_VALID),;
         X3_USADO      , X3_TIPO  , X3_ARQUIVO   } )
      EndIf
      SX3->(dbSkip())
   EndDo
   //{2      , cProdOper , aCliente[1], aCliente[2], "C"      , aProd[1] , "UB_TES"}
   cRet := MaTesInt( aArray[1], aArray[2] , aArray[3]  , aArray[4]  , aArray[5], aArray[6], aArray[7])
   If Empty(cRet)
      aAdd( _aErro, "Problema com a TES inteligente, verificar cadastro com as seguintes informações:")
      aAdd( _aErro, "Cliente: "  + aArray[3] + "-" + aArray[4] )
      aAdd( _aErro, "Operação: " + aArray[2] )
      aAdd( _aErro, "Produto: "  + aArray[6] )
   EndIf
Return cRet
Static Function fAltSZH(cPedido)
   dbSelectArea("SZH")
   SZH->(dbSetOrder(2))
   If SZH->(DbSeek(xFilial("SZH") + "01" + cPedido))
      RecLock("SZH", .F.)
      SZH->ZH_PROCESS := "S"
      SZH->(MsUnLock())
   EndIf
Return
Static Function fArqRet()
   Local cArq   := "\Integracao\Upload\RETORNO_" + _aAux[2] + "_" + AllTrim(SM0->M0_CGC) + "_" + _aAux[4]
   Local cEnter := CHR(13) + CHR(10)
   Local oArqRet := ""
   oArqRet := FCreate(cArq, 0, , .T. )
   For i:= 1 to Len(_aRetorno)
      If i <> Len(_aRetorno)
         _aRetorno[i] :=  _aRetorno[i] + cEnter
      EndIF
      FWrite(oArqRet, _aRetorno[i])
   Next i
   FClose(oArqRet)
Return
///*/{Protheus.doc} fArqRetTF
//(long_description)
//@type function
//@author alisson.totvs
//@since 9 Feb 2017
//@version 1.0
//@param aParam, array, (Descrição do parâmetro)
//@return ${return}, ${return_description}
//@example
//(examples)
//@see (links_or_references)
///*/
Static Function fArqRetTF()
   Local aTRB     := GetArea()
   Local cPath    := "\Integracao\Upload\"
   Local cNameArq := ""
   Local oArqRet  := ""
   Local cEnter   := CHR(13) + CHR(10)
   Local cLinha   := ""
   _sData := dtos(date())
   _cData := SubStr(_sData,7,2) + SubStr(_sData,5,2) + SubStr(_sData,1,4)
   _sTime := time()
   _cTime := SubStr(_sTime,1,2) + SubStr(_sTime,4,2) + SubStr(_sTime,7,2)
   // -- define nome do arquivo
   cNameArq += _cData + _cTime+".TXT"
   oArqRet := FCreate(cArq, 0, , .T. )
   for _nX := 1 to len(_aRetorno)
      cLinha := ""
      for _nY := 1 to len(_aRetorno[_nX])
         cLinha += _aRetorno[_nX,_nY]
      next
      FWrite(oArqRet,cLinha + cEnter)
   next _nX
   FClose(oArqRet)
   RestArea(aTRB)
Return nil
// -- rotina desenvolvida para converter linhas dos arquivos de pedido da tudo farma para arrays
// -- autor: alisson rodrigues teles
// -- data"  dec 22 2016
static function tdFarmaLt(cLinha)
   Local aRetorno := {}
   Local cAux    := subStr(cLinha,1,1)
   aAdd(aRetorno,cAux)
   do case
      case cAux == '0' // Cabeçalho
         aAdd(aRetorno,subStr(cLinha,02,15))//
         aAdd(aRetorno,subStr(cLinha,17,15))//
         aAdd(aRetorno,subStr(cLinha,32,08))//
         aAdd(aRetorno,subStr(cLinha,40,08))//
      case cAux == '1'
         aAdd(aRetorno,subStr(cLinha,02,15))//CNPJ
         aAdd(aRetorno,subStr(cLinha,17,12))//Num Ped
         aAdd(aRetorno,subStr(cLinha,29,08))//
         aAdd(aRetorno,subStr(cLinha,37,01))//
         aAdd(aRetorno,subStr(cLinha,38,01))//
         aAdd(aRetorno,subStr(cLinha,39,05))//
         aAdd(aRetorno,subStr(cLinha,44,15))//
         aAdd(aRetorno,subStr(cLinha,59,09))//
      case cAux == '2'
         aAdd(aRetorno,subStr(cLinha,02,12))//2
         aAdd(aRetorno,subStr(cLinha,14,13))//3 Cod EAN
         aAdd(aRetorno,subStr(cLinha,27,05))//4 Quantidade
         aAdd(aRetorno,subStr(cLinha,32,05))//5 DESCONTO
         aAdd(aRetorno,subStr(cLinha,37,03))//6
         aAdd(aRetorno,subStr(cLinha,40,01))//7
         aAdd(aRetorno,subStr(cLinha,41,01))//8
         aAdd(aRetorno,subStr(cLinha,42,08))//9
         aAdd(aRetorno,subStr(cLinha,50,10))//10
      case cAux == '3'
         aAdd(aRetorno,subStr(cLinha,02,12))//
         aAdd(aRetorno,subStr(cLinha,14,05))//
         aAdd(aRetorno,subStr(cLinha,19,10))//
      case cAux == '4'
         aAdd(aRetorno,subStr(cLinha,02,05))//
         aAdd(aRetorno,subStr(cLinha,07,30))//
         aAdd(aRetorno,subStr(cLinha,37,03))//
         aAdd(aRetorno,subStr(cLinha,40,05))//
         aAdd(aRetorno,subStr(cLinha,45,03))//
         aAdd(aRetorno,subStr(cLinha,48,03))//
         aAdd(aRetorno,subStr(cLinha,51,03))//
         aAdd(aRetorno,subStr(cLinha,54,03))//
         aAdd(aRetorno,subStr(cLinha,57,03))//
         aAdd(aRetorno,subStr(cLinha,60,03))//
         aAdd(aRetorno,subStr(cLinha,63,05))//
         aAdd(aRetorno,subStr(cLinha,68,05))//
         aAdd(aRetorno,subStr(cLinha,73,05))//
         aAdd(aRetorno,subStr(cLinha,78,05))//
         aAdd(aRetorno,subStr(cLinha,83,05))//
         aAdd(aRetorno,subStr(cLinha,88,05))//
   endcase
return aRetorno
