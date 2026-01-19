//{HT} ================================================================================
//{HT} 000009 = User Function HTFATG001()
//{HT} 000056 = User Function HTA051( _cProduto, _nProduza )
//{HT} 000097 = Static Function ValidaProduto(pProduto,lTrigger)
//{HT} 000140 = Static Function BuscaSaldo(pProduto)
//{HT} 000163 = Static Function GeraOP( aVet , pProduto , nQuant )
//{HT} ================================================================================
#Include "Protheus.ch"
User Function HTFATG001()
   //=====================================================//
   //NOMEAR: SC6.PRW
   //NOMEFU: HTFATG001()
   //INICIO: 11/06/09
   //APL001: Gatilho para validar a quantidade a ser produzida no pedido de vendas.
   //CHM001: Gatilho em C6_QTDLIB
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   // DESATIVATO EM 09/10/12 - MACHADO
   Local _aArea  := GetArea()
   Local _nPosProd  := Ascan(aHeader,{ |x|Alltrim(x[2])=="C6_PRODUTO" })
   Local _nPosQtdl  := Ascan(aHeader,{ |x|Alltrim(x[2])=="C6_QTDLIB" })
   Local _nPosLocal  := Ascan(aHeader,{ |x|Alltrim(x[2])=="C6_LOCAL" })
   Local _nQtdLib  := 0
   Local _cProduto  := ""
   Local _cLocal  := ""
   Local _nProduza := 0
   u_ponto("HTFATG001")
   _cProduto  := aCols[n][_nPosProd]
   _cLocal  := aCols[n][_nPosLocal]
   _nQtdLib  := aCols[n][_nPosQtdl]
   DBSelectArea("SB1")
   DBSetOrder(1)
   If Dbseek(xFilial("SB1")+_cProduto,.F.)
      //Verifico se o Produto é Produção Automática!
      If SB1->B1_PRODAUT <> 'S'
         Return(_nQtdLib)
      Else
         //Se for produção automática, checo no SB2 o saldo!
         DBSelectArea('SB2')
         DBSetOrder(1)
         Dbseek(xFilial('SB2')+_cProduto+_cLocal)
         //Se a quantidade for menor, produzo apenas a diferença!
         IF SB2->B2_QATU < _nQtdLib
            _nProduza := _nQtdLib - SB2->B2_QATU
            //Peço para produzir o produto atravez da rotina abaixo!
            U_HTA051( _cProduto, _nProduza )
         EndIf
      Endif
   EndIf
   RestArea(_aArea)
Return(_nQtdLib)
//*******************************************************************
User Function HTA051( _cProduto, _nProduza )
   //=====================================================//
   //NOMEAR: SC6.PRW
   //NOMEFU: HTA051( _CPRODUT
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Private oDlg2,oLbx1, oChk
   Private aVet := {{"","",0,0}}
   Private cProduto:= space(15), nQuant := 0, cDescProd := space(80),lChk := .T.
   Private lTrigger := .F.
   u_ponto("HTA051")
   If _cProduto == nil .OR. _nProduza == nil
      DEFINE MSDIALOG oDlg2 TITLE "Geracao de Ordens de Producao-HTA051" FROM 0,0 TO 600,1020 PIXEL
      @ 025,015 say "Prod. Acabado" size 60,07 of oDlg2 pixel
      @ 025,055 MSGET cProduto F3 "SB1" VALID ValidaProduto(cProduto) SIZE 40,07 PIXEL WHEN .T. of oDlg2
      @ 025,100 MSGET cDescProd size 170,07 PIXEL WHEN .F.of oDlg2
      //@ 025,320 say 'OP Encerrada' size 60,07 of oDlg2 pixel
      @ 025,310 CHECKBOX oChk VAR lChk PROMPT "Gera Apontada" SIZE 65,8 PIXEL of oDlg2
      @ 025,400 say 'Quantidade' size 100,07 of oDlg2 pixel
      @ 025,430 MSGET nQuant PICTURE("@E 999,999.99") valid .T. SIZE 060,007 WHEN .T. OF oDlg2 PIXEL
      @ 280,330 BUTTON "&Gera OP" SIZE 68,13 PIXEL ACTION Processa( { || GeraOP(aVet,cProduto,nQuant) }, "Gerando OPs","Aguarde" )  //"&Exportar para Excel"
      @ 280,415 BUTTON "&Sair" SIZE 68,13 PIXEL ACTION oDlg2:End()
      @ 055,015 LISTBOX oLbx1 FIELDS HEADER "Materia Prima","Descricao do Materia Prima","Percentual","Saldo de Materia Prima" SIZE 480,220 OF oDlg2 PIXEL
      oLbx1:SetArray(aVet)
      oLbx1:bLine:={|| {aVet[oLbx1:nAt,1],aVet[oLbx1:nAt,2],Transform(aVet[oLbx1:nAt,3],"@E 99.99"),Transform(aVet[oLbx1:nAt,4],"@E 999,999,999.99")}}
      activate msDialog oDlg2 center //on init EnchoiceBar(oDlg, { || Alert("Gravando"),oDlg:End() }, { || oDlg:End() })
   Else
      aVet := {}
      lTrigger := .T.
      nQuant  := _nProduza
      ValidaProduto(_cProduto,lTrigger)
      GeraOP( aVet , _cProduto , nQuant )
   EndIf
Return
//----------------------------------------------------------------------------------------------------------------//
Static Function ValidaProduto(pProduto,lTrigger)
   //=====================================================//
   //NOMEAR: SC6.PRW
   //NOMEFU: VALIDAPRODUTO(
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   u_ponto("VALIDAPRODUTO")
   cDescProd := LEFT(Posicione("SB1",1,xFilial("SB1")+pProduto,"B1_ESPECIF"),30)
   cQuery := ""
   cQuery += " SELECT G1_COMP, G1_QUANT, G1_COD "
   cQuery += " FROM " + RetSqlName( 'SG1' ) + " SG1 "
   cQuery += " WHERE G1_FILIAL = '" + xFilial("SG1") + "' "
   cQuery += " AND G1_COD = '" + alltrim(cProduto) + "'"
   cQuery += " AND SG1.D_E_L_E_T_ <> '*'"
   cQuery += " AND SG1.G1_INI <= '"+DTOS(dDataBase)+"'"
   cQuery += " AND SG1.G1_FIM >= '"+DTOS(dDataBase)+"'"
   dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TMP",.F.,.T.)
   aVet := {}
   dbSelectArea("TMP")
   TMP->(dbGoTop())
   While TMP->(!EOF())
      aadd(aVet,{ TMP->G1_COMP,;
      LEFT(Posicione("SB1",1,xFilial("SB1")+TMP->G1_COMP,"B1_ESPECIF"),30),;
      TMP->G1_QUANT,;
      BuscaSaldo(TMP->G1_COMP)})
      TMP->(dbskip())
   Enddo
   If len(aVet) == 0
      Private aVet := {{"","",0,0}}
   Endif
   TMP->(DbCloseArea())
   If !lTrigger
      oLbx1:SetArray(aVet)
      oLbx1:bLine:={|| {aVet[oLbx1:nAt,1],aVet[oLbx1:nAt,2],Transform(aVet[oLbx1:nAt,3],"@E 99.99"),Transform(aVet[oLbx1:nAt,4],"@E 999,999,999.99")}}
      oLbx1:Refresh()
   EndIf
Return
//----------------------------------------------------------------------------------------------------------------//
Static Function BuscaSaldo(pProduto)
   //=====================================================//
   //NOMEAR: SC6.PRW
   //NOMEFU: BUSCASALDO(PPR
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nSaldo := 0
   u_ponto("BUSCASALDO")
   DbSelectArea("SB2")
   DbSetOrder(1)
   If SB2->(DbSeek(xFilial("SB2")+pProduto))
      Do while SB2->(!Eof()) .and. SB2->B2_FILIAL == xFilial("SB2") .and. SB2->B2_COD == pProduto
         nSaldo += SB2->B2_QATU
         SB2->(dbskip())
      Enddo
   Endif
Return(nSaldo)
//----------------------------------------------------------------------------------------------------------------//
Static Function GeraOP( aVet , pProduto , nQuant )
   //=====================================================//
   //NOMEAR: SC6.PRW
   //NOMEFU: GERAOP( AVET ,
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   LOCAL lGera := .T.
   LOCAL _cOrdem := ""
   u_ponto("GERAOP")
   // Consistindo estrutura do aVet
   For _i := 1 to len(aVet)
      If aVet[_i,3] <= 0
         Alert("Produto "+aVet[_i,1]+" está sem quantidade")
         lGera := .F.
         Exit
      Endif
   Next _i
   If lGera
      If nQuant <= 0
         Alert("Favor informar a quantidade do produto")
         lGera := .F.
      Endif
   Endif
   If lGera .and. MsgYesno( "Deseja Gerar Ordens de Produção ?")
      ProcRegua( len(aVet) )
      // For _i := 1 to len(aVet)
      aMata650 := {}
      //-- Pesquisa codigo do produto
      dbSelectArea('SB1')
      dbSetOrder(1)
      If dbSeek( xFilial('SB1')+pProduto,.F. )
         dDtPrIni := dDataBase
         dDtPrFim := dDataBase
         cTpOP    := 'F'
         cItemOp  := '01'
         cSeqOp   := '001'
         cNumeroOp:= GetNumSC2()
         IncProc( cNumeroOp )
         //   nQuant2UM:= ConvUm(aVet[_i,1],(nQuant*aVet[_i,3]),If( ValType( nQuant2um ) == 'N', 0, 2))
         cLocal   := SB1->B1_LOCPAD
         cRevisao := SB1->B1_REVATU
         cRoteiro := SB1->B1_OPERPAD
         //-- Valida numro da Ordem de Producao
         DbSelectArea('SC2')
         DbSetOrder(1)
         While SC2->( MSSeek( xFilial('SC2') + cNumeroOP+cItemOP+cSeqOP ) )
            cNumeroOP:=GetNumSC2()
         End
         //-- Monta array para utilizacao da Rotina Automatica
         aMata650  :=   {{'C2_NUM'      ,cNumeroOp,NIL},;
         {'C2_ITEM'     ,cItemOp   ,NIL},;
         {'C2_SEQUEN'   ,cSeqOP   ,NIL},;
         {'C2_PRODUTO'  ,pProduto  ,NIL},;
         {'C2_LOCAL'    ,cLocal   ,NIL},;
         {'C2_QUANT'    ,nQuant   ,NIL},;
         {'C2_UM'       ,SB1->B1_UM   ,NIL},;
         {'C2_DATPRI'   ,dDtPrIni  ,NIL},;
         {'C2_DATPRF'   ,dDtPrFim  ,NIL},;
         {'C2_REVI'     ,cRevisao  ,NIL},;
         {'C2_TPOP'     ,cTpOP   ,NIL},;
         {'AUTEXPLODE'  ,'S'    ,NIL}}
         lMsErroAuto := .F.
         //-- Chamada da rotina automatica
         msExecAuto({|x,Y|Mata650(x,Y)},aMata650,3)
         //-- Verifica se houve algum erro
         If lMsErroAuto
            Mostraerro()
         Else
            If len(_cOrdem) == 0
               _cOrdem +=  alltrim(cNumeroOp)
            Else
               _cOrdem +=  ", "+alltrim(cNumeroOp)
            Endif
         EndIf
      EndIf
      If lChk
         _cOP :=  SPACE(13)
         // antes de fazer a baixa, revisar os empenhos para ver se tem saldo em estoque dos itens.
         //rotina para verificar empenhos e ajustá-los.
         dbSelectArea('SD4')
         dbSetOrder(2) //Filial + OP
         If dbSeek(xFilial('SD4')+cNumeroOp,.f.)
            cChave := SubStr(SD4->D4_OP,1,6)
            _cOP = SD4->D4_OP
            While !EOF() .and. SubStr(SD4->D4_OP,1,6) == cChave
               dbSelectArea('SB2')
               dbSetOrder(1) //Filial + cod + Local
               If dbSeek(xFilial('SB2')+SD4->D4_COD+SD4->D4_LOCAL,.F.)
                  If SB2->B2_QATU < SD4->D4_QUANT
                     dbSelectArea('SD4')
                     RecLock('SD4',.f.)
                     dbDelete()
                     MsUnlock()
                  EndIf
               EndIf
               dbSelectArea('SD4')
               dbSkip()
            Enddo
         EndIf
         //Depois de lançar a OP, fazer os empenhos, vou fazer baixa da OP
         lMsErroAuto := .F.
         aRotAuto := {{"D3_TM"  ,  '010'           , Nil},;
         {"D3_OP"     ,  _cOP       , Nil},;
         {"D3_COD"    ,  Alltrim(pProduto) , Nil},;
         {"D3_UM"     ,  SB1->B1_UM      , Nil},;
         {"D3_QUANT"  ,  nQuant     , Nil},;
         {"D3_PARCTOT",  'T'             , Nil},;
         {"D3_LOCAL"  ,  SB1->B1_LOCPAD  , Nil},;
         {"D3_CF"     ,  'PR0'           , Nil},;
         {"D3_EMISSAO",  dDataBase       , Nil}} //,;
         lMsErroAuto:=.f.
         lMsHelpAuto:=.t.
         MSExecAuto({|x,y| Mata250(x,y)}, aRotAuto, 3)
         If lMsErroAuto
            mostraerro()
         Endif
      Endif
      // Next _i
      Alert("Foram geradas as seguintes ordens de produção: "+_cOrdem)
   Endif
Return
