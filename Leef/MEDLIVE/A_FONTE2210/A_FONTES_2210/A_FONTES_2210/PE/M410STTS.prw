//{IX} ================================================================================
//{IX} 000045 = User Function M410STTS(nOpc)
//{IX} 000160 = Static function fTracker()
//{IX} ================================================================================
// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : M410STTS
// Função   : M410STTS
// Data     | 03/07/2015
// Autor    | Everson da Costa Almeida
// Descrição| Executado após todas as alterações no arquivo de pedidos terem sido feitas
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//10/04/2019+ Diógnes Barazzutti / Adicionado a exclusão do vinculo com a SUB quando excluído algum ítem do pedido
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Este ponto de entrada pertence à rotina de pedidos de venda, MATA410().
// Está em todas as rotinas de inclusão, alteração, exclusão, cópia e devolução de compras.
// Executado após todas as alterações no arquivo de pedidos terem sido feitas.
// 3 - Inclusão
// 4 - Alteração
// 5 - Exclusão
// 6 - Cópia
// 7 - Devolução de Compras.
// ---------------------------------------------------------------------------------------------------------------------------------------------------
#Include "Protheus.ch"
#Include "TopConn.ch"

User Function M410STTS(nOpc)
   Local aArea  := GetArea()
	Local aAreaC5  := SC5->(GetArea())
   Local ARecno := {}
   Local filA1  :=xfilial("SA1")
   Local nY:=0
   //**********************************************************
   //Bloco para exclusão da ligação SC6->SUB
   If naovazio(SC5->C5_NUM)
      If IsInCallStack ("A410Deleta")      // em caso de deleção retira todos os registros
         dbselectarea('SUB')
         SUB->(dbsetorder(3))
         SUB->( DBSeek( xFilial( "SUB" ) + SC5->C5_NUM ) )
         While !SUB->( EOF() ) .AND. SUB->( UB_FILIAL + UB_NUMPV ) == xFilial( "SC5" ) + SC5->C5_NUM
            aadd(aRecno,recno())
            SUB->(DBSKIP())
         End
      ElseIf IsInCallStack ("A410Altera")  //Em caso de alteração não considera os registros inexistentes
         dbselectarea('SUB')
         SUB->(dbsetorder(3))
         SUB->( DBSeek( xFilial( "SUB" ) + SC5->C5_NUM ) )
         While !SUB->( EOF() ) .AND. SUB->( UB_FILIAL + UB_NUMPV ) == xFilial( "SC5" ) + SC5->C5_NUM
            dbselectarea('SC6')
            SC6->(dbsetorder(1))
            SC6->(DBSeek( xFilial( "SC6" ) + SUB->UB_NUMPV + SUB->UB_ITEMPV) )
            If SC6->(EOF())
               dbselectarea('SUB')
               aadd(aRecno,recno())
            EndIf
            SUB->(DBSKIP())
         End
      elseif IsInCallStack("A410INCLUI") .or. IsInCallStack("A410COPIA")
         U_LfAtC5()  // função  Localizado no fonte LFACS2SC5.PRW   asd
      EndIf
   EndIf
   //Percorre o For e limpa os registros
   for nY := 1 to len(aRecno)
      dbselectarea('SUB')
      dbgoTo(aRecno[nY])
      if nY==1
         dbselectarea("SUA")
         dbsetorder(1)
         dbseek(sub->ub_filial+sub->ub_num)
         RECLOCK( "SUA", .f. )
         SUA->UA_STATINT:='004'  // retorna para status liberado
         MSUNLOCK()
         dbselectarea('SUB')
      endif
      if SUB->UB_NUMPV<>SC5->C5_NUM
         msgalert("Falha na liberação da SUB C5_num: "+SC5->C5_NUM)
      else
         RecLock("SUB",.F.)
         SUB->UB_NUMPV  := ''
         SUB->UB_ITEMPV := ''
         SUB->UB_STATINT:='004'  // retorna para status liberado
         SUB->(MsUnlock())
      endif
   next nY
   // fim do bloco para exclusão da ligação SC6->SUB
   //**********************************************************
   /*
   BLOCO COMENTADO EM 09/10/23 - MACHADO
   EH REDUNDANTE E PROVOCA ERRO DE CALCULO NAS MARGENS.
   ----------------------------------------------------------
   SC6->( dbSetOrder( 1 ) )
   If !Vazio( SC5->C5_NUM )
      dbselectarea("SA1")
      DbSetOrder(1)
      dbSeek(filA1 + sc5->c5_CLIENTE + SC5->C5_LOJACLI)
      U_FB206FAT( SC5->C5_NUM )
      SC6->( MsSeek( xFilial( "SC6" ) + SC5->C5_NUM ) )
      While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + SC5->C5_NUM
         nLucro := U_FB904TMK( "MTA440C9", "1", 1, SC6->C6_PRODUTO, SC6->C6_PRCVEN, SC6->C6_QTDVEN, SC6->C6_TES, MsDate(), SC5->C5_CLIENTE, SC5->C5_LOJACLI , SC6->C6_LOCAL)
         nSocial:= U_FB904TMK( "MTA440C9", "2", 1, SC6->C6_PRODUTO, SC6->C6_PRCVEN, SC6->C6_QTDVEN, SC6->C6_TES, MsDate(), SC5->C5_CLIENTE, SC5->C5_LOJACLI , SC6->C6_LOCAL)
         nJefe  := U_FB904TMK( "FB906TMK", "4", 1, SC6->C6_PRODUTO, SC6->C6_PRCVEN, SC6->C6_QTDVEN, SC6->C6_TES, msdate(), sc5->C5_CLIENTE, sc5->C5_LOJACLI , sc6->C6_LOCAL, sc6->C6_NUM  ) // machado 26/12/19
         //antes de chamar essa rotina é necessário posicionar no registro da SC6
         U_FB210FAT( nLucro, nSocial, SC6->C6_MPERCS2, nJefe)
         SC6->( dbSkip() )
      End
   EndIf
   */
   DbSelectArea("SC5")
	If Empty(SC5->C5_TPFRETE) .AND. !EOF()
		RecLock('SC5', .F.)
		SC5->C5_TPFRETE:="C"
		SC5->(MsUnlock())
	EndIf
   if INCLUI
      fTracker()
      //fMonitorKeep()
   endif
   U_FB928FAT("",.F.)
	RestArea(aAreaC5)
   RestArea( aArea )
Return
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao fTracker()                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static function fTracker()
   Local aDados := {}
   if GetMV("FB_ATTRACK") == "S"
      //Se for inclusao
      SC6->( dbSetOrder( 1 ) )
      SC6->( MsSeek( xFilial( "SC6" ) + SC5->C5_NUM ) )
      While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + SC5->C5_NUM
         aadd(aDados,{SC5->C5_NUM, SC6->C6_ITEM, SC6->C6_PRODUTO,  SC5->C5_CONTRA,  SC5->C5_MDCONTRA, "", "","", SC6->C6_QTDVEN, "Inclusao de Pedido", CUSERNAME, dDatabase, time() })
         SC6->(Dbskip())
      enddo
      if Len(aDados) > 0 .AND. ExistBlock( "FB212FAT" )
         u_FB212FAT(aDados)
      endif
   endif
Return
//*************************************************************************
// Função que inclui o pedido no monitor do Keep ao final da inclusao
Static Function fMonitorKeep()
   Local cSql := ""
   Local nValor := 0
   Local nQtdItens := 0
   If !Empty(SC5->C5_NUM) .AND. INCLUI
      DBSelectArea("SA1")
      DbSetOrder(1)
      DbSeek(xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI)

      DBSelectArea('SC6')
      SC6->(dbsetorder(1))
      SC6->(DBSeek(xFilial( "SC6" ) + SC5->C5_NUM))
      While !SC6->( EOF() ) .AND. SC6->(C6_FILIAL + C6_NUM) == xFilial( "SC6" ) + SC5->C5_NUM
         nQtdItens++
         nValor += SC6->C6_VALOR
         SC6->(Dbskip())
      EndDo

      cSql :="INSERT INTO KEEP_MEDLIVE.dbo.pedidos_monitor(filial, pedido, recno_sa1, cod_status, status, total_itens, valor)"
      cSql += " VALUES ('"+SC5->C5_FILIAL+"', '"+SC5->C5_NUM+"', "+cValToChar(SA1->(RECNO()))+", 0, 'Incluído', "+cValToChar(nQtdItens)+", "+cValToChar(nValor)+")"
      TCSQLExec(cSql)
   EndIf
Return



/*/{Protheus.doc} sfLibWms
Libera o flag de semáforo do pedido 
@type function
@version 
@author Marcelo Alberto Lauschner
@since 18/08/2020
@return return_type, return_description
/*/
Static Function sfLibWms()

   // Variável Array
   Local	aAreaOld	:= GetArea()

   // Variável Lógica
   Local	lIntSpark	:= GetNewPar("MVSPARKINT",.T.) 			//	Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS
   Local	cFilExeWms	:= GetNewPar("MVSPARKFIL","01001001")  			//  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS
   Local lOkReturn	:=	.T.


   // Verifica no parâmetro MVSPARKINT se a empresa está integrada ao WMS Spark ou não.
   If !lIntSpark
      RestArea(aAreaOld)
      Return lOkReturn
   Endif
   // Verifica no parâmetro MVSPARKFI se a
   If !(cFilAnt $ cFilExeWms)
      //Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKINT' desativado. Não haverá integração com Webservices do WMS Spark",{"Ok"})
      RestArea(aAreaOld)
      Return lOkReturn
   Endif
    // Libera o acesso ao pedido
   sfChekLock(.F.,"AGWMSA08_"+SC5->C5_NUM)
Return lOkReturn



/*/{Protheus.doc} sfChekLock
(long_description)
@type function
@author Marcelo Alberto Lauschner
@since 13/03/2017
@version 1.0
@return logico
@example
(examples)
@see (links_or_references)
/*/
Static Function sfChekLock(lLock,cKeyLock)

   Local	nTentativas	:= 0

   If lLock
      While !LockByName(cKeyLock,.F.,.F.,.T.)
         MsAguarde({|| Sleep(1000) }, "Semaforo de processamento... tentativa "+ALLTRIM(STR(nTentativas)), "Aguarde, rotina em uso por outro usuário.")
         nTentativas++

         If nTentativas > 10
            If MsgYesNo("Não foi possível acesso exclusivo para rotina de envio de pedidos. Deseja tentar novamente ?")

               // Se for o Administrador força a liberação do bloqueio
               // If RetCodUsr() $ "000540#"+GetNewPar("MVSPARK8LB","000000")
               If RetCodUsr() $ "000540#"+GetNewPar("MVSPARKIFD","000000")
                  UnLockByName(cKeyLock,.F.,.F.,.T.)
                  Return .T.
               Endif

               nTentativas := 0
               Loop
            Else
               Return(.F.)
            EndIf
         EndIf
      EndDo

   Else
      UnLockByName(cKeyLock,.F.,.F.,.T.)
   Endif

Return .T.
