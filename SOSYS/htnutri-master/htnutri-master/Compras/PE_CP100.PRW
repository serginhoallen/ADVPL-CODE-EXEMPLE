//{HT} ================================================================================
//{HT} 000008 = User Function A100DEL
//{HT} 000137 = User Function MT100AGR()
//{HT} 000385 = User Function MT100TOK()
//{HT} ================================================================================
#Include "RWMAKE.CH"
#INCLUDE "fileio.ch"
User Function A100DEL()
   //=====================================================//
   //NOMEAR: PE_A100DEL.PRW
   //NOMEFU: A100DEL
   //INICIO:
   //APL001: Valida a exclusão do documento de entrada
   //CHM001: No botão OK antes de deletar.
   //DEP001:
   //PAR001: HT_XMLTMP
   //ALT001:
   //=====================================================//
   Local _aArea := SE2->(GetArea())
   Local lRetorno := .T.
   Local cChave := SF1->F1_FILIAL + SF1->F1_FORNECE + SF1->F1_LOJA + SF1->F1_SERIE + SF1->F1_DOC
   Local cUserId  :=USRRETNAME(RETCODUSR())
   Local nRecSF1  := Recno()
   Local lTemComp := .f.
   Local cNFComp  := ""
   Local cPerm    := getmv("MV_USREXC")
   u_ponto("A100DEL")
   if sf1->f1_especie='SPED'
      if  alltrim (cUserId) $cPerm    //se o usuário atual está CONTIDO dentro de MV_USREXC
         alert("Acesso Autorizado : "+ cUserId)
      else
         alert("Acesso Negado : "+cUserId)
         Return .f.
      endif
   EndIf
   SE2->(DbSetOrder(6))   // E2_FILIAL + E2_FORNECE + E2_LOJA + E2_PREFIXO + E2_NUM
   IF SE2->(DbSeek(cChave))
      If !Empty(SE2->E2_DATALIB)
         Alert("Esta nota fiscal não pode ser excluída, pois já possuí título liberado.")
         lRetorno := .F.
      Endif
   Endif
   SE2->(RestArea(_aArea))
   //********************************************
   //***** Verifica se tem NF de Complemento
   //********************************************
   cQuery := "SELECT R_E_C_N_O_ RECSD1 , D1_DOC "
   cQuery += " FROM " + RetSQLName("SD1")
   cQuery += " WHERE D1_FILIAL  = '" + xFilial("SD1") + "'"
   cQuery += "   AND D1_FORMUL  = 'S' "
   cQuery += "   AND D1_TIPO    = 'C' "
   cQuery += "   AND D1_NFORI   = '" + SF1->F1_Doc     + "'"
   cQuery += "   AND D1_SERIORI = '" + SF1->F1_Serie   + "'"
   cQuery += "   AND D_E_L_E_T_ <> '*' "
   cQuery := ChangeQuery(cQuery)
   dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TW4", .F., .T.)
   If !EoF()
      lTemComp := .t.
      cNFComp  := TW4->D1_DOC
   EndIf
   DBSELECTAREA("TW4")
   DbCloseArea()
   DbSelectArea("SF1")
   //********************************************
   //***** Verifica se tem NF de Conhecimento Frete
   //********************************************
   cQuery := "SELECT R_E_C_N_O_ RECSF8 , F8_NFDIFRE "
   cQuery += " FROM " + RetSQLName("SF8")
   cQuery += " WHERE F8_FILIAL  = '" + xFilial("SF8")  + "'"
   cQuery += "   AND F8_FORNECE = '" + SF1->F1_Fornece + "'"
   cQuery += "   AND F8_LOJA    = '" + SF1->F1_Loja    + "'"
   cQuery += "   AND F8_NFORIG  = '" + SF1->F1_Doc     + "'"
   cQuery += "   AND F8_SERORIG = '" + SF1->F1_Serie   + "'"
   cQuery += "   AND F8_TIPO    = 'F'  "
   cQuery += "   AND D_E_L_E_T_ <> '*' "
   cQuery := ChangeQuery(cQuery)
   dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TW4", .F., .T.)
   If !EoF()
      lTemComp := .t.
      cNFComp  := TW4->F8_NFDIFRE
   EndIf
   DBSELECTAREA("TW4")
   DbCloseArea()
   DbSelectArea("SF1")
   If lTemComp
      MsgAlert( " Esta NF nao pode ser Excluida! Possui a NF Complemento Preco/Frete: " + cNfComp )
      lRetorno:=.F.
   EndIf
   //IF lRetorno .and. (SM0->M0_CODFIL > '40' .And. SM0->M0_CODFIL < '50')  .and. SF1->F1_Formul == "S" .And. SF1->F1_Tipo == "N"
   //   // pode excluir, e estou na HTAGRO. entao desfaço as transferencias de fardos antes da exlcusao propriamente dita.
   //   alert("Estornando Transferencias de Fardos ")
   //   U_Hta020( 2 ) //faz o Estorno das transferencias
   //endif
   IF lRetorno .and. SF1->F1_FORMUL<>"S" .AND. !EMPTY(SF1->F1_CHVNFE)
      cDirXML:=getmv("HT_XMLTMP")
      DBSELECTAREA("ZXM")
      DBOrderNickname("ZXM02")
      DBSEEK(SF1->F1_FILIAL+SF1->F1_CHVNFE)
      IF FOUND()
         MEMOWRITE(cDirXml+"H_"+ZXM->ZXM_CHVNFE+".XML",ZXM->ZXM_XML)
         RECLOCK("ZXM",.F.)
         DBDELETE()
         MSUNLOCK()
         ALERT("ARQUIVO XML DEVOVIDO PARA PASTA "+cDirXml)
      ENDIF
   ENDIF
   DbSelectArea("SF1")
   DbSelectArea("SD1")
   DbSetOrder(1)
   DbSeek( xFilial( "SD1" )  + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE )
   // se frete, verifica se tem nota de venda associada
   if !empty(sd1->d1_nforigi)
      dbselectarea("SF2")
      dbsetorder(1)    // FILIA+DOC+SERIE+CLIENTE
      dbseek(sd1->d1_filial+sd1->D1_NFORIGI+SD1->D1_SERINFV+SD1->D1_EMINFTR)
      if found()
         reclock("SF2",.f.)
         sf2->f2_conhfrt:=""
         msunlock()
         alert("A NF de venda transportada foi liberada")
      else
         alert("A NF de venda transportada nao foi localizada")
      endif
      // desbloqueio do ticket de balanca
      // silvio - 10/03/16 - machado
      dbselectarea("ZBB")
      dbsetorder(1)
      dbseek(sf2->f2_filial+str(sf2->f2_ticket,6,0))
      if FOUND()
         reclock("ZBB",.f.)
         zbb->zbb_rf:=""
         msunlock()
      ELSE
         ALERT("TICKET NAO LOCALIZADO PARA DEBLOQUEIO :"+str(sf2->f2_ticket,6,0))
      endif
   endif
   DbSelectArea("SF1")
Return(lRetorno)
User Function MT100AGR()
   //=====================================================//
   //NOMEAR: PE_MT100AGR.PRW
   //NOMEFU: MT100AGR()
   //INICIO: 03/07/09
   //APL001: Compensação automática.
   //CHM001: Após a gravação do documetno de entrada, fora da operação.
   //DEP001: HT100COMP(); CMPNFE(); HTA040(); HTA020A(); HTA020(); HTA008()
   //PAR001:
   //ALT001: 28122011: machado : atualização do D1_CLWTR em função do C7_CLWTR
   //=====================================================//
   Local incarea  :=getarea()
   Local __Filial   := SF1->F1_FILIAL
   Local __Doc      := SF1->F1_DOC
   Local __Serie    := SF1->F1_SERIE
   Local __Fornec   := SF1->F1_Fornece
   Local __Loja     := SF1->F1_Loja
   Local __Emissao  := SF1->F1_Emissao
   Local __Formul   := SF1->F1_Formul
   Local __nAe      := sd1->d1_pedido
   Local __XMLCNPJ  := ""
   Local __XMLSerie := PADL(ALLTRIM(__Serie),3,"0")
   Local __XMLDoc   := PADL(ALLTRIM(__Doc),9,"0")
   Local vtotf1  		:=0
   Local vtote2  		:=0
   Private cNumContra:=""
   Private d1tof3		:=""  // string que será gravada no f3_observ  (elton-machado 09/03/18)
   u_ponto("MT100AGR")
   IF SF1->F1_TIPO=="B"
      __XMLCNPJ := PADL(ALLTRIM(posicione("SA1",1,xFilial("SA1")+sf1->f1_fornece,"A1_CGC")),14,"0")
   ELSE
      __XMLCNPJ := PADL(ALLTRIM(posicione("SA2",1,xFilial("SA2")+sf1->f1_fornece,"A2_CGC")),14,"0")
   ENDIF
   if !empty(sd1->d1_pedido)
      dbselectarea("SC7")
      dbsetorder(1)  // filial+num+item
      dbseek(xFilial("SC7")+sd1->d1_pedido+"0001")
      cNumContra:=Sc7->c7_numsc
   endif
   If empty(alltrim(sf1->f1_doc))   // machado 20/08/09
      Return
   endif
   IF Inclui
      //if sf1->f1_formul<>"S" .and. (SF1->F1_ESPECIE="NF- E" .or. SF1->F1_ESPECIE="SPED " .or. SF1->F1_ESPECIE="CTE  ")
      //   cDirXml:=getmv("HT_XMLTMP")
      //   if !file(cDirXml+"HT"+__XMLcnpj+"_"+__XMLSerie+"_"+__XMLDoc+"_*.xml")
      //      alert("O XML Desta nota ainda não foi recebido !")  checagem de xml desativada em 27/01/16 cfe orientação Gilberto
      //      alert("Peça o XML ao fornecedor !")
      //   ELSE
      //      alert("XML OK !")
      //   endif
      //endif
      //======================================================================
      // popula o campo F1_hora pra utilizar na NFe 3.10 - machado 26/03/15
      reclock("SF1",.f.)
      SF1->F1_HORA:=TIME()
      msunlock()
      //======================================================================
      wponteiro:=se2->e2_filial+se2->e2_prefixo+se2->e2_num+se2->e2_parcela+se2->e2_tipo+se2->e2_fornece
      dbselectarea("SE2")
      DBSETORDER(1) //FILIAL+PREFIXO+NUM+PARCELA+...
      DBSEEK(SF1->F1_FILIAL+SF1->F1_SERIE+SF1->F1_DOC)
      DO WHILE !EOF() .AND. SF1->F1_FILIAL+SF1->F1_SERIE+SF1->F1_DOC==SE2->E2_FILIAL+SE2->E2_PREFIXO+SE2->E2_NUM
         IF SE2->E2_EMISSAO==SF1->F1_EMISSAO// o fornecedor pode ser diferente (INPS,SEST,T0001,...) entao uso a emissao como identificador.
            RECLOCK("SE2",.F.)
            SE2->E2_DATAINC:=DATE()  // utilizado para relatorio por data de digitação ( 25/09/12 )
            // ver tambem Mt100agr, mt116agr, F050INC, FA290 - machado
            SE2->E2_OP     :=U_PMSONUM(SE2->E2_NUM)   // utilizado pela rotina jatemfin() para bloquear inclusao de titulos em duplicidade. 06/01/17
            MSUNLOCK()
         ENDIF
         DBSKIP()
      ENDDO
      // transporta observação fiscal do d1 para f3 (se houver)
      DBSELECTAREA("SD1")
      DBSETORDER(1)
      DBSEEK(SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE)
      do while !eof() .and. SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE==SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE
      	D1TOF3:=D1TOF3+" "+ALLTRIM(SD1->D1_OBSF3)
      	d1tof3:=alltrim(d1tof3)
      	dbskip()
      enddo	                    
      if !empty(d1tof3)
      	dbselectarea("SF3")
      	dbsetorder(4) // FILIAL+CLIEFOR+LOJA+NFISCAL+SERIE              
      	DBSEEK(SF1->F1_FILIAL+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_DOC+SF1->F1_SERIE)
      	if found()
      		d1tof3:=alltrim(alltrim(sf3->f3_observ)+" "+d1tof3)
      		reclock("SF3",.f.)
      		sf3->f3_observ:=d1tof3
      		msunlock()
      	endif
      endif
      //======================================================================
      // MARCA NOTA DE VENDA TRANSPORTADA COMO JÁ ASSOCIADA A FRETE.
      DBSELECTAREA("SD1")
      DBSETORDER(1)
      DBSEEK(SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE)
      if !empty(sd1->d1_nforigi)
         dbselectarea("SF2")
         dbsetorder(1)    // FILIA+DOC+SERIE+CLIENTE
         dbseek(sd1->d1_filial+sd1->D1_NFORIGI+SD1->D1_SERINFV+SD1->D1_EMINFTR)
         reclock("SF2",.f.)
         sf2->f2_conhfrt:="S"
         msunlock()
         // bloqueio do ticket de balanca para que não seja usado para outro pagametno de frete.
         // silvio - 10/03/16 - machado
         if !empty(sf2->f2_ticket)
	         dbselectarea("ZBB")
	         dbsetorder(1)
	         dbseek(sf2->f2_filial+str(sf2->f2_ticket,6,0))
	         if FOUND()
	            reclock("ZBB",.f.)
	            zbb->zbb_rf:=sd1->d1_doc
	            msunlock()
	         ELSE
	            ALERT("TICKET NAO LOCALIZADO PARA BLOQUEIO : "+str(sf2->f2_ticket,6,0))
	         endif
	      else
	      	alert("A Nota Referenciada não tem ticket de balanca associado !")
	      endif	
   	endif
      DBSELECTAREA("SF1")
      //======================================================================
      IF SF1->F1_SERIE=="RF "
         vtotf1:=SF1->F1_IRRF+SF1->F1_VALIRF +SF1->F1_VALSEST+SF1->F1_INSS
         vtote2:=0
         dbselectarea("SE2")
         DBSETORDER(1) //FILIAL+PREFIXO+NUM+PARCELA+...
         DBSEEK(SF1->F1_FILIAL+SF1->F1_SERIE+SF1->F1_DOC)
         DO WHILE !EOF() .AND. SF1->F1_FILIAL+SF1->F1_SERIE+SF1->F1_DOC==SE2->E2_FILIAL+SE2->E2_PREFIXO+SE2->E2_NUM
            IF SE2->E2_FORNECE==SF1->F1_FORNECE
               vtote2:=SE2->E2_IRRF+SE2->E2_IRRF+SE2->E2_SEST+SE2->E2_INSS
               IF (vtotf1<>vtote2)
                  dbselectarea("SF1")
                  reclock("SF1",.f.)
                  IF (SF1->F1_IRRF<>SE2->E2_IRRF .OR. SF1->F1_VALIRF<>SE2->E2_IRRF .OR. SF1->F1_INSS<>SE2->E2_INSS)
                     alert("diferenca entre F1 e E2")
                     SF1->F1_IRRF  :=SE2->E2_IRRF
                     SF1->F1_VALIRF :=SE2->E2_IRRF
                     SF1->F1_INSS  :=SE2->E2_INSS
                  ENDIF
                  SF1->F1_VALSEST:=SE2->E2_SEST
                  msunlock()
                  dbselectarea("SE2")
               endif
            ENDIF
            DBSKIP()
         ENDDO
         // reposiciono
         dbselectarea("SE2")
         DBSETORDER(1) //FILIAL+PREFIXO+NUM+PARCELA+...
         DBSEEK(wponteiro)
      else
         // posiciona nos itens
         dbselectarea("SD1")
         dbsetorder(1)  // filial+doc+serie+fornece
         dbseek(xFilial("SD1")+__Doc+__Serie+__Fornec)
         cNumPed:=sd1->d1_pedido
         if !empty(cNumPed)
            if sd1->d1_filial=='01'
               // tatamento especifico para CLW
               // atribui o c7_clwtr para d1_clwtr
               lClwTr:='2'
               do while !eof() .and. sd1->d1_filial+sd1->d1_pedido=='01'+cNumPed
                  dbselectarea("SC7")
                  dbsetorder(1)  // filial+num+item
                  dbseek('01'+cNumPed+sd1->d1_itempc)
                  dbselectarea("SD1")
                  reclock('SD1',.f.)
                  sd1->d1_clwtr:=sc7->c7_clwtr
                  msunlock()
                  if lClwTr=='2'
                     lClwTr:=sc7->c7_clwtr
                  endif
                  dbskip()
               enddo
               // atualiza o SE2
               dbselectarea("SE2")
               DBSETORDER(1)
               DBSEEK(SF1->F1_FILIAL+SF1->F1_SERIE+SF1->F1_DOC)
               do while !eof() .and. SF1->F1_FILIAL+SF1->F1_SERIE+SF1->F1_DOC==SE2->E2_FILIAL+SE2->E2_PREFIXO+SE2->E2_NUM
                  reclock("SE2",.f.)
                  se2->e2_clwtr:=lClwTr
                  MSUNLOCK()
                  DBSKIP()
               ENDDO
               DBSEEK(SF1->F1_FILIAL+SF1->F1_SERIE+SF1->F1_DOC)
               // reposiciona no primeiro item da nota
               dbselectarea("SD1")
               dbseek(xFilial("SD1")+__Doc+__Serie+__Fornec)
            endif
            // posiciona nos pedidos
            dbselectarea("SC7")
            dbsetorder(1)  // filial+num+item
            dbseek(xFilial("SC7")+cNumPed+"0001")
            cNumContra:=Sc7->c7_numsc
         ENDIF
      ENDIF
   endif
   // ============================================================================
   // REPOSICIONO PRA GARANTIR ANTES DE CHAMAR AS OUTRAS FUNCOES. MACHADO 14/12/09
   DbSelectArea("SF1")
   DbSetOrder(1)
   DbSeek( xFilial( "SF1" )  + __Doc + __Serie + __Fornec  + __Loja )
   DbSelectArea("SD1")
   DbSetOrder(1)
   DbSeek( xFilial( "SD1" )  + __Doc + __Serie + __Fornec  + __Loja )
   DbSelectArea("SE2")
   DbSetOrder(6)   //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
   DbSeek( xFilial( "SE2" )  +__Fornec  + __Loja + __Serie + __Doc )
   
   // verifica e popula campos de Origem e destino do serviço para CTE - elton/machado 07/03/18
   if sf1->f1_especie=="CTE  " .and. (empty(sf1->f1_mudestr) .or. empty(sf1->f1_muoritr))
	   ponteiro:=sf1->f1_filial+sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece
	   reclock("SF1",.f.)
	   if empty(sf1->f1_tpfrete)
	      sf1->f1_tpfrete:='F'
	   endif
	   if empty(sf1->f1_tpcte)
	   	sf1->f1_tpcte:='N'
	   endif
	   if empty(sf1->f1_modal)
	      sf1->f1_modal:='01'
	   endif
	   msunlock()   	   
	 	dbselectarea("SA1")
		dbsetorder(1)      
	   dbselectarea("SF8")
	   dbsetorder(1)  // filial+nfdifre+sedifre+fornece
		dbselectarea("SA2")
		dbsetorder(1)
	   dbselectarea("SD1")
   	dbseek(ponteiro)
	   if !empty(sd1->d1_nforigi)
		   // cte sobre venda
		   vnf:=sd1->d1_nforigi
	   	vse:=sd1->d1_serinfv
		   dbselectarea("SF2")
		   dbseek(sf1->f1_filial+vnf+vse)
	   	vcl:=sf2->f2_cliente
	   	dbselectarea("SA1")
	   	dbseek("  "+vcl)
	   	dbselectarea("SF1")
	   	reclock("SF1",.f.)
	   	sf1->f1_mudestr:=sa1->a1_cod_mun
	   	sf1->f1_ufdestr:=sa1->a1_est
	   	sf1->f1_muoritr:='03509'
	   	sf1->f1_uforitr:='RS'
	   	msunlock()
	   else	
		   // cte sobre compra    
		   dbselectarea("SF8")
	   	dbseek(sd1->d1_filial+sd1->d1_doc+sd1->d1_serie)
	   	dbselectarea("SA2")
	   	dbseek("  "+sf8->f8_fornece)
	   	dbselectarea("SF1")
	   	dbseek(ponteiro)
	   	reclock("SF1",.f.)
   		sf1->f1_mudestr:='03509'
	   	sf1->f1_ufdestr:='RS'
	   	sf1->f1_muoritr:=sa2->a2_cod_mun
	   	sf1->f1_uforitr:=sa2->a2_est
	   	msunlock()
	   endif                 
	   alert("Origem e Destino do Transporte Ajustados !(MT100AGR)")
	   dbselectarea("SF1")
   endif
   U_HT100COMP()  // COMPENSAÇÃO AUTOMATICA COM FINANCEIRO
   // 09/10/2009 - Na exclusão do documento de Entrada que seja formulário próprio, permitir que numero da nota seja reaproveitado
   If ( ( !Inclui ) .And. ( !Altera ) .AND. ( __Formul == "S" ) )
      IF __Serie=="RF " .OR. __Serie=="A  "
         // só libera os tickets de balanca
         cQuery := "UPDATE ZBB010"
         cQuery += " SET ZBB_RF = ' ', "
         cQuery += "     ZBB_EHVIAG=' ', "
         cQuery += "     ZBB_FRPTON=0 "
         cQuery += " WHERE ZBB_FILIAL = '" + xFilial('ZBB') + "'"
         cQuery += "   AND ZBB_RF='" + __Doc+ "'"
         TcSqlExec(cQuery)
         alert("Tickets de balanca liberados !")
         alert("Não é possivel reaproveitar o numero !")
      elseIf MsgYesno( "Deseja Reaproveitar o Número da NF " + AllTrim( __Doc ) + " Série " + AllTrim( __Serie ) + " ?", 'Reaproveitar número' ) .and. empty(sf1->f1_chvnfe)
         // permite reaproveitamento
         DbSelectArea( "SD9" )
         DbSetOrder( 2 )
         If DbSeek( __Filial + __Serie + __Doc )
            If Reclock("SD9",.F.)
               SD9->D9_DTUSO   := CtoD( "" )
               SD9->D9_HORA    := Space( 6 )
               SD9->D9_USUARIO := Space( 25 )
               SD9->D9_SDOC    := ''
               SD9->D9_DOCEXCL := ''
               SD9->( MsUnlock () )
            Endif
            // limpa SX5 - obrigatorio apartir de fevereiro/2017 - machado
            DBSELECTAREA("SX5")
            DBSETORDER(1)  // FILIAL+TABELA+CHAVE
            DBSEEK(xFilial("SF2")+"01"+SD9->D9_SERIE)
            RECLOCK("SX5",.F.)
            SX5->X5_DESCRI :=PADL(val(__Doc),9,"0")
            SX5->X5_DESCSPA:=PADL(val(__Doc),9,"0")
            SX5->X5_DESCENG:=PADL(val(__Doc),9,"0")
            MSUNLOCK()
            //
            dbselectarea("SF3")
            DBSETORDER(5) // FILIAL+SERIE+NFISCAL+CLIEFOR
            DBSEEK( __Filial + __Serie + __Doc + __Fornec)
            IF FOUND()
               RECLOCK("SF3",.F.)
               dbdelete()
               msunlock()
               dbselectarea("SFT")
               dbsetorder(1) // filial+tipomov+serie+nfiscal+cliefor
               dbseek(__Filial+'E'+__Serie+__Doc+__Fornec)
               do while !eof() .and. ((__Filial+'E'+__Serie+__Doc+__Fornec)==(sft->ft_filial+'E'+sft->ft_serie+sft->ft_nfiscal+sft->ft_cliefor))
                  reclock("SFT")
                  delete
                  msunlock()
                  dbskip()
               enddo
               alert("Livro fiscal OK")
            else
               alert("Não limpei o Livro fiscal !")
            endif
         else
            alert("Não foi possivel reaproveitar o numero !")
         Endif
      EndIf
   endif
Return
//***********************************************************************
User Function MT100TOK()
   //=====================================================//
   //NOMEAR: PE_MT1~3.PRW
   //NOMEFU: MT100TOK()
   //INICIO: 06/12/09
   //APL001: Validacao realizada quando clicar no botao OK, na Inclusao do documento de entrada
   //CHM001:
   //DEP001: JATEMFIN();
   //PAR001:
   //ALT001: 31/05/11 PROGRA:MACHADO MOTIVO: validar financeiro e estoque das TES
   //=====================================================//
   Local aAreaAtu := GetArea()
   Local aAreaSD1 := SD1->(GetArea())
   Local aAreaSF1 := SF1->(GetArea())
   Local aAreaSB1 := SB1->(GetArea())
   local cUserId  :=USRRETNAME(RETCODUSR())
   Local lRet     := .T.
   Local htpilha  :={}
   Local htgerafin:=.f.
   Local cPerm    := getmv("MV_USRINC")
   Local htnum    := 0
   Local e        := 0
   U_PONTO("MT100TOK")
   cnatureza  :=mafisret(,"NF_NATUREZA")
   nColPedido :=Ascan(aHeader,{ |x|Alltrim(x[2])=='D1_PEDIDO'})
   nColCFOP  :=Ascan(aHeader,{ |x|Alltrim(x[2])=='D1_CF'})
   nPosNCM   :=Ascan(aHeader,{ |x|Alltrim(x[2])=='D1_NCM' })
   nTpCC   :=Ascan(aHeader,{ |x|Alltrim(x[2])=='D1_TPCC' })
   if nColCFOP == 0
      return .T.// Saída do fonte pois é nota de saída
   endif 
   ehRetorno :=(substr(aCols[1][nColCFOP],2,3)=="916")
   If Inclui .And. AllTrim(FunName()) == "MATA920"  // lançamento fiscal.
      return .t.
   endif
   for htnum:=1 to 15
      aadd(htpilha,procname(htnum))
   next
   if ascan(htpilha, "A103PROCDV")>0
      alert("Rotina de RETORNO-Não Valida")
      return .t.
   endif
   if alltrim(m->CESPECIE)$"CTR/RF" .OR. cFilAnt>"60"
      // fazendas e documentos de transporte nao critica  MACHADO 12/11/13
   elseif ehRetorno
      // retornos não tem validacao automatica de frete
      // pedido por elton - 26/11/13
   elseif alltrim(m->CESPECIE)=="CTE"
      if empty(aNfeDanfe[18])  // tipo de CTE obrigado a partir de 30/08/13 - machado/gilberto
         //ALERT("Informe o tipo de CTE !")       MACHADO 10/10/13
         //return .f.
         aNfeDanfe[18]:="N"
      endif
   else
      if empty(aNfeDanfe[14]) .and. empty(aCols[1][nColPedido])  // tipo de frete quando não tiver pedido
         ALERT("Informe o tipo de FRETE !")       //MACHADO 24/02/14 - gilberto
         return .f.
      endif
   endif
   IF EMPTY(CNATUREZA)
      ALERT("A natureza não foi informada !")
   ELSE
      if m->CESPECIE<>"RF " .and. SED->ED_CALCSES=='S'
         alert("Apenas notas RF tem SEST !")
         return .f.
      endif
      if SED->ED_CALCSES=='S' .OR. SED->ED_CALCINS=='S'
         IF EMPTY(SA2->A2_CODINSS) .AND. SA2->A2_TIPO=='F'
            alert("FORNECEDOR SEM CODIGO DE INSS!")
            return .f.
         ENDIF
      endif
   ENDIF
   IF MAFISRET(,"NF_TOTAL")>=100000         //
      alert("Valor Acima de R$ 100.000,00")
      alert("-AVISE O DEPARTAMENTO FISCAL-")
      alert("DEVE SER FEITO MANIFESTO DO DESTINATARIO")
   ENDIF
   lBoaData:=.t.
   if funname()$"MATA103" // so valida doc de entrada pelo modulo de compras.
      if m->DDEMISSAO<(dDataBase-30)
         lBoaData:=.f.
      ENDIF
   ENDIF
   // validação dos itens
   vColTes  :=Ascan(aHeader,{ |x|Alltrim(x[2])=='D1_TES' })  //Luciano 24/05/2011
   nPosCod  :=Ascan(aHeader,{ |x|Alltrim(x[2])=='D1_COD' })
   vColNcm  :=Ascan(aHeader,{ |x|Alltrim(x[2])=='D1_NCM' })  // D1_NCM
   vColICM :=Ascan(aHeader,{ |x|Alltrim(x[2])=='D1_PICM' })
   vColCST :=Ascan(aHeader,{ |x|Alltrim(x[2])=='D1_CLASFIS' })
   vTes   :=aCols[1][vColTes]
   dbselectarea("SF4")
   DBSETORDER(1)
   dbseek(xFilial("SF4")+vtes)
   vEhFiscal:=(sf4->f4_lficm<>"N")
   vEhDuplic:=sf4->f4_duplic
   vMvEstoq :=sf4->f4_estoque
   for e:=1 to len(aCols)
      vpicm  :=aCols[e][vColICM]
      vclasfis :=aCols[e][vColCST]
      if vpicm==4
         if left(vclasfis,1)$"1,2"
            // ok, produto importado
         else
            alert("CST De produto importado deve começar com 1 ou 2")
            //return .f.
         endif
      endif
      vTes:=aCols[e][vColTes]
      if !empty(vTes)
         dbselectarea("SF4")
         DBSETORDER(1)
         dbseek(xFilial("SF4")+vtes)
         // quanto ao carater fiscal
         if (sf4->f4_lficm=="N" .and. vehfiscal) .or. (sf4->f4_lficm<>"N" .and. !vehfiscal)
            alert("TES Fiscais e Não Fiscais Misturadas !")
            lret:=.f.
            RestArea(aAreaAtu)
            RestArea(aAreaSD1)
            RestArea(aAreaSF1)
            RestArea(aAreaSB1)
            return lret
         endif
         // quanto ao financeiro
         if sf4->F4_duplic=="S"
            htgerafin:=.t.
         endif
         if ((vEhDuplic<>"diferente") .and. (vEhDuplic<>sf4->f4_duplic))
            vEhDuplic:="diferente"
         endif
         // quanto ao Estoque
         if ((vMvEstoq<>"diferente") .and. (vMvEstoq<>sf4->f4_estoque))
            vMvEstoq:="diferente"
         endif
         // quanto ao NCM
         //IF left(aCols[E][nPosCod],1)<>"S"  // SERVICO NÃO TEM NCM
         if sf4->f4_lficm<>"N"  // TES FISCAL OBRIGA NCM - martiele 11/08/17 - machado
            htncm:=aCols[e][vColNcm]
            dbselectarea("SB1")
            dbsetorder(1)
            dbseek(xFilial("SB1")+aCols[e][nPosCod])
            if empty(sb1->b1_posipi)
               if empty(htncm)
                  alert("Informe o NCM do Item "+aCols[e][nPosCod]+" "+aCols[e][nPosCod+1])
                  return .f.
               else
                  reclock("SB1",.f.)
                  sb1->b1_posipi:=htncm
                  msunlock()
               endif
            endif
         ENDIF
      endif
   next
   if htgerafin
      if U_JaTemFin(CA100FOR, CNFISCAL)==.T.
         // impede titulos duplicados tita 02/01/17
         return .f.
      endif
   endif
   if (vEhDuplic=="diferente")
      alert("TES com e Sem Finaceiro Misturadas")
   endif
   if (vMvEstoq=="diferente")
      alert("TES Com e Sem Estoques Misturadas")
   endif
   IF !lBoaData
      if !vehfiscal
         lret:=.t.
      else
         Aviso(OemToAnsi("Data de Emissao"),OemToAnsi("A Data de Emissao Nao deveria ser Maior que 30 dias !!"),{"Ok"},1,OemToAnsi("Data de Emissao"))
         if  alltrim (cUserId) $cPerm    //se o usuário atual está CONTIDO dentro de MV_USRINC
            alert("Acesso Autorizado : "+ cUserId)                         ç
            lret:=.t.
         else
            alert("Acesso Negado : "+cUserId)
            lret:=.f.
         endif
      endif
   EndIf
   //------------------------
   RestArea(aAreaAtu)
   RestArea(aAreaSD1)
   RestArea(aAreaSF1)
   RestArea(aAreaSB1)
Return(lRet)
//=======================================================================
