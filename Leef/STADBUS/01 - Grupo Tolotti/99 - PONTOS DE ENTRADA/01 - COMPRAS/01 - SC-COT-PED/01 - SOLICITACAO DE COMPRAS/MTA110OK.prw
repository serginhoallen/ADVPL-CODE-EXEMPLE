//{IX} ================================================================================31/08/20
//{IX} 000019 = User Function MTA110OK()
//{IX} 000142 = Static Function BuscaPrds(cCodFam)
//{IX} ================================================================================
#include 'totvs.ch'
///*/{Protheus.doc} MTA110OK
//PE executado apos adicionar solicitacao de compra, para validacao.
//Rotina para adicionar ao aCols todos os produtos da familia do produto selecionado
//No processo posterior de cotacao, o fornecedor fara a cotacao de todos os itens da familia
//@author TOTVS RS - Bruno Silva
//@since 17/02/2016
//@version 1.0
//@return lRet, Resultado da validação
//@see http://tdn.totvs.com/pages/releaseview.action?pageId=6085567
///*/
//EM QUE PONTO : Após a montagem da dialog da Solicitação de compras. É acionado quando o usuario clica nos botões OK (Ctrl O)
//ou CANCELAR (Ctrl X) na inclusão de uma SC, deve ser utilizado para validar se a SC deve ser incluída  'retorno .T.' ou
//não 'retorno .F.' , após a confirmação do sistema.
User Function MTA110OK()
   Local ATRB      := GetArea()
   Local lRet      := .T.
   Local aFamOk    := {}
   Local aCodsFam  := {}
   Local _aNewCols := {}
   Local nFam
   Local cItAtu    := "0000"
   Local cFamilia  := ""
   Local ni
   Local nPosIt    := aScan(aHeader,{|x| AllTrim(x[2]) == "C1_ITEM"})
   Local nPosPrd   := aScan(aHeader,{|x| AllTrim(x[2]) == "C1_PRODUTO"})
   Local nPosDesc  := aScan(aHeader,{|x| AllTrim(x[2]) == "C1_DESCRI"})
   Local nPosObs   := aScan(aHeader,{|x| AllTrim(x[2]) == "C1_OBS"})
   Local nPosConta := aScan(aHeader,{|x| AllTrim(x[2]) == "C1_CONTA"})
   Local nPosCC    := aScan(aHeader,{|x| AllTrim(x[2]) == "C1_CC"})
   //-----------------------
   Local nPoslc   := aScan(aHeader,{|x| AllTrim(x[2]) == "C1_LOCAL"})
   Local cCodEmp  := FWCodEmp()
   Local alistacc :={}
   Local alistaGa :={}
   Local alistaLC :={}
   local cquery   :=""
   local alccustos:=""
   local ngrapvatu:=0
   local ngrapvant:=0
   local nx
   Local cEnter   := CHR(13) + CHR(10)
   // ---------------------------------------------------------------
   // Objetivo..: Validar centro de custos iguais na solicitação (Chamado 48568)
   // Data......: 17/08/2020
   If cCodEmp=='02'  // somente conesul
      // carrega as listas de cc por grupo
      cQuery := "SELECT AL_COD, AL_CCUSTOS, AL_ARMAZ From " + RetSqlname("SAL")
      cQuery += "WHERE AL_FILIAL = '" + xFilial("SAL") + "' "
      cQuery += "   AND D_E_L_E_T_ = ' ' "
      cQuery := ChangeQuery(cQuery)
      dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "XSAL", .F., .T. )
      DBGOTOP()
      DO WHILE !EOF()
         IF !empty(xsal->AL_CCUSTOS)
            alccustos:=alltrim(xsal->AL_CCUSTOS)
            alarmaz  :=alltrim(xsal->AL_ARMAZ)
            if ascan(alistacc, alccustos)==0
               aadd(alistacc, alccustos)
               aadd(alistalc, alarmaz)
               aadd(alistaga, xsal->al_cod)
            endif
         EndIf
         DBSKIP()
      ENDDO
      dbclosearea()
      For nX := 1 To Len(aCols)
         If (!aCols[nx][Len(aCols[nX])] .And. !Empty(aCols[nX][nPosPrd]))
            If Empty(aCols[nX][nPosCC]) .and. Empty(aCols[nX][nPosLC])
               MsgAlert("Nenhum CC Ou Armazém está associado a um Grupo de Aprovação valido. Por favor Corrija.", "ITEM "+acols[nx][NPOSIT])
               ngrapvant:=0
               lRet:=.f.
               exit
            else
               ngrapvatu:=0
               if     !empty(aCols[nX][nPosCC])
                  ngrapvatu:=ascan(alistacc, {|x| left(aCols[nX][nPosCC],4)$x}) // cc na lista de cc 
               elseif !Empty(aCols[nX][nPosLC])
                  ngrapvatu:=ascan(alistalc, {|x|      aCols[nX][nPosLC]$x}) // local na lista de armazem
               endif   
               If ngrapvant==0
                  ngrapvant:=ngrapvatu
               Else
                  If ngrapvatu==0
                     MsgALERT("Informe Centro de Custo ou Armazem Válido !."+center+;
                     "Corrija o item "+acols[nx][NPOSIT],"CORRIJA/INFORME O CENTRO DE CUSTO/ARMAZEM")
                     lRet := .F.
                     Exit
                  EndIf
               EndIf
            EndIf
         EndIf
      Next nX
      dbselectarea("SC1")
      If ngrapvant==0 .or. !lRet
         Alert("Nenhum CC ou Armazem está associado a um Grupo de Aprovação valido. Por favor Corrija.")
         lret:=.f.
         RestArea(ATRB)
         return .f.
      endif
   EndIf
   // ---------------------------------------------------------------
   // Rotina para adicionar ao aCols todos os produtos da familia do produto selecionado
   // No processo posterior de cotacao, o fornecedor fara a cotacao de todos os itens da familia
   dbSelectArea("SB1")
   SB1->(dbSetOrder(1))
   For nI := 1 to Len(aCols)
      // Posiciona no produto .and. Ignora linhas deletadas
      If SB1->(dbSeek(xFilial("SB1") + aCols[nI,nPosPrd] )) .and. ! aCols[nI,Len(aHeader)+1]
         cFamilia := SB1->B1_ZCODFAM
         If aScan(aFamOk, SB1->B1_ZCODFAM) == 0
            aAdd(aFamOk, SB1->B1_ZCODFAM)
            aCodsFam := BuscaPrds(SB1->B1_ZCODFAM) // Array com todos os códigos dos produtos da Familia
            For nFam := 1 to Len(aCodsFam)
               aAdd(_aNewCols, aClone(aCols[nI]))
               //Atualizo os campos Item, Cód Produto e Descrição Produto
               cItAtu := SOMA1(cItAtu)
               _aNewCols[Len(_aNewCols), nPosIt]   := cItAtu // Item
               _aNewCols[Len(_aNewCols), nPosPrd]  := aCodsFam[nFam,1]// Cod Produto
               _aNewCols[Len(_aNewCols), nPosDesc] := aCodsFam[nFam,2]// Desc. Produto
               _aNewCols[Len(_aNewCols), nPosObs]  := aCols[nI,nPosObs]  // Obs
               _aNewCols[Len(_aNewCols), nPosCC]   := aCols[nI,nPosCC]   // Centro de custo
               _aNewCols[Len(_aNewCols), nPosConta]:= aCols[nI,nPosConta]// Conta contabil
            Next nFam
         EndIf
      EndIf
   Next nI
   If Len(_aNewCols) > 0
      aCols := aClone(_aNewCols)
   Else
      MsgAlert("U_MTA110OK.prw. Nenhum produto válido encontrado na Solicitação de Compra.","Inclusão SC")
      lRet := .F.
   EndIf
   RestArea(ATRB)
Return lRet
Static Function BuscaPrds(cCodFam)
   Local aPrds := {}
   Local cQry
   cQry := " SELECT B1_COD, B1_DESC, B1_GRUPO "
   cQry += " FROM "+ RetSQLName("SB1") + " SB1 "
   cQry += " WHERE SB1.D_E_L_E_T_ = '' "
   cQry += " AND B1_FILIAL = '"+ xFilial("SB1") +"' "
   cQry += " AND B1_MSBLQL <> '1' " // Não considera produtos bloqueados
   cQry += " AND B1_ZCODFAM = '"+ cCodFam + "' "
   cQry += " ORDER BY B1_ZCODFAM, B1_COD "
   //MemoWrite("C:\temp\BuscaPrds_"+cCodFam+".txt",cQry )
   aPrds := U_Qry2Array(cQry)
Return aPrds
