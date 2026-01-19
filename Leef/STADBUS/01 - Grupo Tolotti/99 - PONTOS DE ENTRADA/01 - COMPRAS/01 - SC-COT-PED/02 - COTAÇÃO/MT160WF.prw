//{IX} ================================================================================
//{IX} 000040 = User Function MT160WF()
//{IX} 000067 = Static Function RetSC8Del( cNumCot )//cC8Num, cC8Item )  (23/08/18) 1357
//{IX} 000102 = User Function AtuCot(cNumCot)
//{IX} 000133 = User Function AtuSC1(aItSCDel)
//{IX} ================================================================================
#include 'totvs.ch'
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ?MT160WF ?      Autor ?Bruno Silva            ?Data ?08/02/16  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ?TRS              ³Contato ?bruno.fernando@totvs.com.br           ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ?P.E. ?executado após aprovacao da cotacao de compra.             ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?Especifico para cliente Stadtbus.                                 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ? Data  ?Manutencao Efetuada                                      ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±?         ? /  /  ?                                                         ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
///*/{Protheus.doc} MT160WF
//P.E. ?executado após aprovacao da cotacao de compra.
//Faz os tratamentos de exclusão das cotação e solicitações de compra que não foram atendidas.
//@type function
//@author TOTVS RS - Bruno Silva
//@since 08/02/2016
//@version 1.0
//@return ${return}, ${return_description}
//@example
//(examples)
//@see (links_or_references)
///*/
// EM QUE PONTO : Ap¨®s a grava??o dos pedidos de compras pela analise da cota??o e antes dos eventos de contabiliza??o,
// utilizado para os processos de workFlow posiciona a tabela SC8 e passa como parametro o numero da cota??o.
User Function MT160WF()
   Local ATRB := GetArea()
   Local cNumCot  := PARAMIXB[1]
   Local aItSCDel := {}
   Local nI
   Local lAtuSC1
   Local lAtuCot
   Local lDel
   Local lContinua := .T.
   Local cQry
   Local cCtrF    := CHR(13) + CHR(10)
   Local cRESTCOM := GetMV("MV_RESTCOM")
   // Seto o parametro MV_RESTCOM para N para nao validar a alteracao da SC.
   // Isso e necessario pois o usuario que aprova a cotacao não tem permissao para alterar as SCs
   PutMV("MV_RESTCOM", "N")
   aItSCDel := RetSC8Del( cNumCot )//SC8->C8_NUM, SC8->C8_ITEM )
   If lContinua
      // ExecAuto para Atualizar cotação, ou seja, excluir os itens que não foram marcados
      lAtuCot :=  U_AtuCot(cNumCot)
      // ExecAuto para Atualizar Solicitação de compra, ou seja, excluir os itens que não foram marcados.
      lAtuSC1 := U_AtuSC1(aItSCDel)
   EndIf
   // Volta o parametro para o valor padrao MV_RESTCOM
   PutMV("MV_RESTCOM", cRESTCOM)
   RestArea(ATRB)
   
   UpdObsPC(cNumCot)
Return .T.
// --
Static Function RetSC8Del( cNumCot )//cC8Num, cC8Item )
   Local aArea    := GetArea()
   Local cFamilia := ""
   Local aFamilia := {}
   Local aRet := {} //
   Local aSCRet := {}
   Local cCtrF    := CHR(13) + CHR(10)
   Local nI
   cQry := " SELECT C1_NUM, C1_ITEM, B1_ZCODFAM, C1_PRODUTO, C1_COTACAO, C1_PEDIDO " + cCtrF
   cQry += " FROM "+ RetSQLName("SC1") +" SC1, "+ RetSQLName("SB1") +" SB1 " + cCtrF
   cQry += " WHERE SC1.D_E_L_E_T_ = '' " + cCtrF
   cQry += " AND SB1.D_E_L_E_T_ = '' " + cCtrF
   cQry += " AND C1_FILIAL = '"+ xFilial("SC1") +"' " + cCtrF
   cQry += " AND C1_COTACAO = '"+ cNumCot +"' " + cCtrF
   cQry += " AND B1_COD = C1_PRODUTO " + cCtrF
   cQry += " AND B1_ZCODFAM IN ( SELECT B1_ZCODFAM " + cCtrF
   cQry += "        FROM "+ RetSQLName("SC8") +" SC8, "+ RetSQLName("SB1") +" SB12 " + cCtrF
   cQry += "        WHERE SC8.D_E_L_E_T_ = '' AND SB12.D_E_L_E_T_ = '' " + cCtrF
   cQry += "        AND C8_PRODUTO = B1_COD " + cCtrF
   cQry += "         AND C8_NUMPED + C8_ITEMPED <> '' " + cCtrF
   cQry += "        AND C8_NUM = C1_COTACAO " + cCtrF
   cQry += "        AND C8_FILIAL = '"+ xFilial("SC8") +"' " + cCtrF
   cQry += "      ) " + cCtrF
   cQry += " AND C1_PEDIDO = '' " + cCtrF
   MemoWrite("C:\temp\MT160WF-Cot-"+ cNumCot +".txt", cQry)
   aRet := U_Qry2Array(cQry)
   If Len(aRet) > 0
      For nI := 1 To Len(aRet)
         aAdd(aSCRet, aRet[nI,1] + aRet[nI,2] )
      Next
   EndIf
   //U_SHOWARRAY(aSCRet)
   RestArea(aArea)
Return aSCRet
// --
User Function AtuCot(cNumCot)
   Local aArea    := GetArea()
   Local aCabec := {}
   Local aItens := {}
   Local nX
   Local lDeleta                   
   Local alvo
   PRIVATE lMsErroAuto := .F.
   dbSelectArea("SC8")
   dbSetOrder(1)
   alvo:=xFilial("SC8") + cNumCot
   dbSeek(alvo)
   While ! EOF() .And. SC8->C8_FILIAL + SC8->C8_NUM == alvo
      // Verifico que se o item da cotação nao gerou pedido
      if empty(sc8->c8_numped)
         reclock("SC8",.F.)
         dbdelete()
         msunlock()
      endif   
      //lDeleta := Empty(SC8->(C8_NUMPED + C8_ITEMPED))//aScan(aItSCDel, SC8->(C8_NUMSC + C8_ITEMSC)) > 0
      //If lDeleta
      //   aCabec := {}
      //   aItens := {}
      //   aadd(aCabec,{"C8_NUM"        ,SC8->C8_NUM})
      //   aadd(aCabec,{"C8_FORNECE"    ,SC8->C8_FORNECE})
      //   aadd(aCabec,{"C8_LOJA"       ,SC8->C8_LOJA}) 
      //   MSExecAuto({|v,x,y,z,w,k| MATA150(v,x,y,z,w,k)},aCabec,aItens,5,,,SC8->C8_ITEM)
      //   If lMsErroAuto
      //      mostraerro()
      //   EndIf
      //EndIf
      dbSkip()
   EndDo
   RestArea(aArea)
Return
// Funcao que recebe array com os itens que devem ser excluidos da solicitacao de compras
// Formato C1_NUM + C1_ITEM
User Function AtuSC1(aItSCDel)
   Local aArea    := GetArea()
   Local aCabec := {}
   Local aItens := {}
   Local aLinha := {}
   Local nX     := 0
   Local nY     := 0        
   Local c1fil  := xFilial("SC1")
   Local cRESTCOM := GetMV("MV_RESTCOM")
   Private lMsHelpAuto := .T.
   Private lMsErroAuto := .F.  
   dbSelectArea("SC1")
   dbSetOrder(1)
   For nY := 1 To Len(aItSCDel)
      cNumSC1 := c1fil+SubStr(aItSCDel[nY],1,6)
      dbSelectArea("SC1")
      dbSetOrder(1)
      dbSeek( cNumSC1 )
      do while !eof() .and. SC1->C1_FILIAL + sc1->C1_NUM == cNumSC1
         //if aScan(aItSCDel, SC1->C1_NUM + SC1->C1_ITEM) > 0
         //   reclock("SC1",.f.)
         //   dbdelete()
         //   msunlock()
         //endif   
         // -----------------
         
         aCabec := {}
         aItens := {}
         aadd(aCabec,{"C1_NUM"    , SC1->C1_NUM     })
         aadd(aCabec,{"C1_SOLICIT", SC1->C1_SOLICIT })
         aadd(aCabec,{"C1_EMISSAO", SC1->C1_EMISSAO })
         aadd(aCabec,{"C1_CODCOMP", SC1->C1_CODCOMP })
         While ! SC1->(EOF()) .And. SC1->(C1_FILIAL + C1_NUM) == xFilial("SC1") + cNumSC1
            lDeleta := aScan(aItSCDel, SC1->(C1_NUM + C1_ITEM)) > 0
            If lDeleta
               aadd(aItens,{{"C1_ITEM"    , SC1->C1_ITEM ,Nil},;
               {"AUTDELETA"  , IIf(lDeleta,"S" ,"N"),Nil},;
               {"C1_PRODUTO" , SC1->C1_PRODUTO  ,Nil},;
               {"C1_QUANT"   , SC1->C1_QUANT   ,Nil}})
            EndIf
            SC1->(dbSkip())
         EndDo
         If Len(aItens) > 0
            MSExecAuto({|x,y,z| mata110(x,y,z)},aCabec,aItens, 4)
            If !lMsErroAuto
               //ALERT("SC1 alterado com sucesso! ")
            Else
               MOSTRAERRO()
            EndIf
         EndIf
         
         dbskip()
      enddo
   Next
   RestArea(aArea)
Return         

Static Function UpdObsPC(cNum)
aAreaSC8 := SC8->( GetArea())
aAreaSC7 := SC7->( GetArea())

DBSelectArea("SC8")
DBSetOrder(1)
DBSeek( xFilial("SC8")+ cNum)
While !eof() .and. C8_NUM == cNum
   if !empty(C8_NUMPED) .and. !empty(C8_ITEMPED)
   		DBSelectArea("SC7")
   		DBSetOrder(1)
   		IF DBSeek( xFilial("SC7")+ SC8->C8_NUMPED+SC8->C8_ITEMPED)
   		   Reclock("SC7",.F.)
   		   SC7->C7_OBS     := SC8->C8_OBS
   		   SC7->C7_SJUSTIF := SC8->C8_SJUSTIF
   		   MsUnlock()
   		Endif
   endif
   DBSelectArea("SC8")
   DBSkip()
Enddo
RestArea(aAreaSC8)
RestArea(aAreaSC7)
Return