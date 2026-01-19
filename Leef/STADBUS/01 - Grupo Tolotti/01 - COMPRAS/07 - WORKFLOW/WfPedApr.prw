//{IX} ================================================================================
//{IX} 000030 = User Function WfPedApr() // Controla o envio do e-mail por WF/envio de usuário
//{IX} 000054 = user function SndToApr( cObs, cNumped, cFil, cNivel)  //lApaga, lPulou, lEmAdmin )  // Envio do email para o aprovador
//{IX} 000596 = Static Function tipoFrete(cTipFrete)  //  Define o tipo de frete
//{IX} 000610 = static function quebraTXT(aAux, cQuebra, nMaxCol)  // quebra TXT em array
//{IX} 000635 = User Function SaveProc(idMail, cNumPed)
//{IX} 000646 = Static Function ShowDest  //Mostra aprovadores destinatarios
//{IX} 000742 = static function callmsdoc  // posiciona no primeiro registro de sc7 antes de chamar o conhecimento.
//{IX} 000748 = static function atulbox1(chave)  // atualiza listbox com arquivos anexados para aprovação
//{IX} 000770 = static function SlvMemo(pmm, chvmmo) //  salva OBS para aprovação
//{IX} 000779 = User Function WfSolRp2( oProcess ) // Processo de retorno
//{IX} 000956 = static function ausente(akfil, akmat)  // verifica se funcionario ausente
//{IX} 000978 = Static Function LinkOS(cOrdem)
//{IX} 001073 = user function LfConOut(pId, pstr)
//{IX} ================================================================================
#include 'Protheus.ch'
#include 'RwMake.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'
//CR_STATUS='01' - Bloqueado (aguardando outros níveis)
//CR_STATUS='02' - Aguardando Liberação do usuário
//CR_STATUS='03' - Documento Liberado pelo usuário          PRODUCAO DE 05/06/20 15:30 HS  + LINKOS
//CR_STATUS='04' - Documento Bloqueado pelo usuário
//CR_STATUS='05' - Documento Liberado por outro usuário
//CR_STATUS='06' - Documento Rejeitado pelo usuário
//CR_STATUS='07' - Documento Rejeitado ou Bloqueado por outro usuário
//*************************************************************************//
//REVISAO MACHADO - 28/04/2020 17:16
User Function WfPedApr() // Controla o envio do e-mail por WF/envio de usuário
   Local aTRB       := GetArea()
   Local cFornece   := ''
   Private cEmail   := ''
   Private nTipo    := 1
   Private _cFil    := ''
   Private _cNumPed := ''
   Private lJob     := Type( 'dDataBase' ) == 'U'
   Private oProcess := NIL
   if lJob //Se WorkFlow
      RPCSetType(3)
      PREPARE ENVIRONMENT EMPRESA '01' FILIAL '010001' MODULO 'COM' TABLES 'SC7'
      //falta preparar a função para chamada por schedule
   Else // Se chamado por menu
      cFornece := SC7->(C7_FORNECE + C7_LOJA)
      _cFil  := SC7->C7_FILIAL
      _cNumPed := SC7->C7_NUM
      bProcess := { || ShowDest() }
      oProcess := MsNewProcess():New( bProcess , 'Envio email para aprovacao Pedido '+_cNumPed, 'Executando, aguarde...' , .F. )
      oProcess:Activate()
   EndIF
   RestArea(aTRB)
Return nil
//***********************************************
user function SndToApr( cObs, cNumped, cFil, cNivel)  //lApaga, lPulou, lEmAdmin )  // Envio do email para o aprovador
   //cObs,         := Observação (legado)
   //cNumped,      := Numero pedido
   //cFil,         := Filial
   //lApaga,       := Controla se o arquivo do processo anterior deve ser apagado(quando aprovado por sistema).
   //lPulou,       := Controla quando algum usuário foi PULADO na fila de aprovação por algum motivo (ex: ferias)
   //lEmAdmin      := Controla quando algum usuário foi PULADO e o e-mail deve ir para o administrador setado no parâmetro:
   Local cProdForn := ""
   Local cMsgXML   := "" // Mensagem no topo do e-mail
   Local cEmail    := "" // Mensagem no topo do e-mail
   Local cNomeEmp
   Local cEndEmp
   Local cBairEmp
   Local cCidEmp
   Local cFoneEmp
   Local cCNPJEmp
   Local cCEPEmp
   Local cEstEmp
   Local cFaxEmp
   Local cIEEmp
   Local cTelEmp
   // -- variaveis para pedido de compra
   Local nValFrete := 0
   Local nValPed := 0
   Local nValDesp := 0
   Local nValSegu := 0
   Local nValDesc := 0
   Local nValIPI := 0
   Local nValICMS := 0
   Local cTipFret := ""
   Local cCondPag := ""
   Local cURLLogo := ""// Endereço do logo da empresa carregado no html
   Local cWid  := ""// Largura do logo carregado no html
   Local cHei  := ""// Altura do logo carregado no html
   Local cTransp := ""
   Local aEmail := {}
   // -- variaveis para processo
   Local cDescri := "Gera email para aprovação do Pedido de Compra"
   Local cAssunto
   Local oProcess := Nil
   Local oHTMLRet := Nil
   Local cLINKINT := Alltrim(GetMV("WF_LINKINT")) //Link interno workflow
   Local cLINKEXT := Alltrim(GetMV("WF_LINKEXT")) //workflow link acesso externo
   Local cDiretorio:= MsDocPath()                 //   "\DIRDOC\C01\SHARED" em 09/04/20
   Local cQry
   Local aRetornar := {}
   Local aRet
   Local aOrdem := {}        //Array que guarda ordens de serviço
   Local nI
   Local memoNlinha
   Local nOrd
   Local xEmail
   local leeflog:="<html><font face='Courier New'><font size='2'><br>"
   Local cObsPulou:=''       //Observação do e-mail pulado
   Local cLinkOS
   Private filsc7 :=xfilial("SC7")
   Private filac9 :=xfilial("AC9")
   Private filacb :=xfilial("ACB")
   Private filSCR :=xfilial("SCR")
   Private filSA2 :=xfilial("SA2")
   Private filST4 :=xfilial("ST4")
   Private filSB1 :=xfilial("SB1")
   Private filSA4 :=xfilial("SA4")
   Private filSTJ :=xfilial("STJ")
   Private filSE4 :=xfilial("SE4")
   Private filSC1 :=xfilial("SC1")
   Private filSAK :=xfilial("SAK")
   Private nTipo  := 1
   Private oProcessOS := Nil
   Default cObs   := ''
   Default cNumped:= ''
   Default cFil   := ''
   Default lApaga := .F. //Variavel que define se vai apagar o htm do processo atual
   Default lPulou := .F. //Variavel que define se o e-mail anterior foi pulado
   Default cNivel  :=""
   //************************************************
   //************************************************
   pId:="APV"+cNumPed
   u_lfconout(Pid, "Entra em SndToApr com PD:"+cNumped+" FL:"+cFil+" NV:"+cNivel)
   if type("oDlg") == 'O'
      cObs := cGetObs
      oDlg:End()
   endIf
   if cNumped <> ''
      dbSelectArea("SC7")
      dbsetOrder(1)
      SC7->(msSeek( cFil + cNumped ))
   endIf
   // este trecho destina-se a verificar pulo e marcar o proximo a receber o email.
   DBSELECTAREA("SCR")
   dbsetorder(1)  // filial+tipo+num+nivel
   alvo:=cfil+"PC"+padr(cNumped,len(scr->cr_num))
   dbseek( alvo+cNivel)  // estou no registro atual
   IF FOUND()
      if !empty(scr->cr_datalib)
         dbskip()  // avanço 1
      endif
      if eof() .or. alltrim(cNumPed)<>alltrim(scr->cr_num)
         u_lfconout(Pid, "erro no posicionamento do ponteiro em SCR")
      endif
   ELSE
      u_lfconout(Pid, "nao achou :"+alvo+cNivel)
   ENDIF
   AVISATI :=""
   CRUSER  :=""
   do while !eof() .and. alvo==scr->cr_filial+scr->cr_tipo+scr->cr_num
      if empty(scr->cr_datalib)
         if alltrim(scr->cr_sjustif)=="APROVADOR SUBSTITUTO"
            CRUSER:=SCR->CR_USER
            u_lfconout(pId,"aprovador substituto:"+cruser)
         ENDIF
         dbselectarea('SAK')
         DbSetOrder(2)  //FILIAL+USER
         DbSeek(FILSAK+SCR->CR_USER) //Busca qual a filial e matricula deste usuário.
         if !found()
            u_lfconout(pId, "erro no posicionamento em SAK:"+FILSAK+SCR->CR_USER)
         endif
         CAUSPER:=""
         if sak->ak_ignsra=="S"
            // ignora SR8, considera que o aprovador esteja sempre presente
         else
            // consulta se aprovador afastado
            CAUSPER:=ausente(SAK->AK_FILMAT,SAK->AK_MAT)
         endif
         if Empty(CAUSPER)
            dbSelectArea('SCR')
            RecLock('SCR',.F.)
            SCR->CR_STATUS  := "02" // Gravação com status 2 proximo aprovador
            MsUnLock()
            idaprov:=SAK->AK_FILMAT+SAK->AK_USER
            u_lfconout(pId, "aprovador presente:"+idaprov)
            EXIT
         else
            // faço uma copia para o caso de precisar passar pra outro
            CRfilial :=scr->cr_filial
            CRnum    :=scr->cr_num
            crtipo   :=scr->cr_tipo
            cruser   :=""
            craprov  :=""
            crnivel  :=scr->cr_nivel
            crstatus :="02"
            crtotal  :=scr->cr_total
            cremissao:=scr->cr_emissao
            crmoeda  :=scr->cr_moeda
            crtxmoeda:=scr->cr_txmoeda
            crssolici:=scr->cr_ssolici
            crobs    :=scr->cr_obs
            crgrupo  :=scr->cr_grupo
            // pega o nome do ausente
            dbselectarea("SRA")
            dbsetorder(1)
            dbseek(SAK->AK_FILMAT + SAK->AK_MAT,.F.)
            // substitui pelo aprovador "coringa" chamado 48082
            CRUSER:=alltrim(SUPERgetmv("LF_APVMST",.f.,""))
            u_lfconout(pId, "aprovador substituido por:"+CRUSER)
            // marco atual como ausente
            dbselectarea("SCR")
            reclock("scr",.f.)
            scr->cr_sjustif:="Ausente de "+causper+" Subst por "+cruser
            scr->cr_STATUS :='05'
            msunlock()
            reclock("SCR",.f.)   // apaga para nao ser usado.
            dbdelete()
            msunlock()
            //
            if empty(CRUSER) .or. empty(craprov:=posicione("SAK",2,filsak+cruser,"AK_COD"))
               // não tem substituto valido, não tem o que fazer
               AVISATI:=avisati+"Filial:"+SCR->CR_FILIAL+" Pedido:"+ALLTRIM(SCR->CR_NUM)+" Aprovador :"+alltrim(SRA->RA_NOME)+"<br>"
               AVISATI:=avisati+"*****   SEM SUBSTITUTO VALIDO !   ********    <br>"
            else
               reclock("SCR",.t.)   // cria novo registro substituindo o aprovador ausente
               scr->cr_filial :=crfilial
               scr->cr_num    :=crnum
               scr->cr_tipo   :=crtipo
               scr->cr_user   :=cruser
               scr->cr_aprov  :=craprov
               scr->cr_nivel  :=crnivel
               scr->cr_status :="02"
               scr->cr_total  :=crtotal
               scr->cr_emissao:=cremissao
               scr->cr_moeda  :=crmoeda
               scr->cr_txmoeda:=crtxmoeda
               scr->cr_ssolici:=crssolici
               scr->cr_obs    :=crobs
               scr->cr_grupo  :=crgrupo
               scr->cr_sjustif:="APROVADOR SUBSTITUTO"
               msunlock()
               EXIT
            endif
         endif
      endif
      DBSELECTAREA("SCR")
      dbskip()
   enddo
   //
   If !empty(avisati)
      // houve pulos, aviso TI
      leeflog:=leeflog+avisati
      if EMPTY(CRUSER)
         leeflog+="<br><br><br>PROCESSO FICOU PARADO - ULTIMO APROVADOR AUSENTE E SEM SUBSTITUTO - PEDIDO BLOQUEADO<br>"
         u_lfconout(pId, "PROCESSO FICOU PARADO - ULTIMO APROVADOR AUSENTE E SEM SUBSTITUTO - PEDIDO BLOQUEADO")
      endif
      leeflog+="</font></html>"
      u_leefMail(leeflog)
      u_lfconout(pId, "email enviado para TI")
   endif
   //************************************************
   //************************************************
   // Qry na SRC que busca os níveis e os usuários responsáveis pela liberação.
   cQry := "SELECT top 1 CR_USERLIB, CR_NIVEL "
   cQry += " FROM "+ RETSQLNAME("SCR") +" SCR "
   cQry += " WHERE SCR.D_E_L_E_T_ = '' "
   cQry += " AND CR_FILIAL = '"+ sc7->c7_filial +"' "
   cQry += " AND CR_NUM = '"+ sc7->c7_num +"' "
   cQry += " AND CR_STATUS = '02' "
   cQry += " ORDER BY CR_NIVEL ASC "
   aSCR := U_Qry2Array(cQry)
   If Len(aSCR) > 0
      For nI := 1 To Len(aSCR)
         cUserLib := aSCR[nI,1]
         cNivelSCR := aSCR[nI,2]
         // Qry que busca na SAK os emails e nomes dos usuários responsáveis pela liberação
         if empty(cruser)
            cQry := "SELECT AK_USER, AK_SEMAIL, AK_NOME "
            cQry += " FROM "+RETSQLNAME("SAK")+" SAK, "+RETSQLNAME("SAL")+" SAL "
            cQry += " WHERE SAK.D_E_L_E_T_ = '' "
            cQry += " AND SAL.D_E_L_E_T_ = '' "
            cQry += " AND AK_FILIAL = '"+ sc7->c7_filial +"' "
            cQry += " AND AK_FILIAL = AL_FILIAL "
            cQry += " AND AL_COD = '"+ sc7->c7_aprov +"' "
            cQry += " AND AL_APROV = AK_COD "
            cQry += " AND AL_NIVEL = '"+ cNivelSCR +"' "
            cQry += " AND AK_SEMAIL = 'S' "
            cQry += " AND AL_MSBLQL <> '1' "
         else
            // se tem substitudo, só interessa ele.
            // pq filial e nivel nao serão os mesmos
            cQry := "SELECT AK_USER, AK_SEMAIL, AK_NOME "
            cQry += " FROM "+RETSQLNAME("SAK")+" SAK"
            cQry += " WHERE SAK.D_E_L_E_T_ = '' "
            cQry += " AND AK_USER = '"+ CRUSER +"' "
         endif
         aRet := U_Qry2Array(cQry)
         If Len(aRet) > 0
            If aRet[1,2] == 'S'
               aadd(aRetornar,{Lower(Alltrim(UsrRetMail(aRet[1,1]))), cNivelSCR, aRet[1,1], aRet[1,3] })
            EndIf   //{email, nivel, usrcod, nome}
         EndIf
      Next
   EndIf
   aEmail := aRetornar // : {{email, nivel, usrcod, nome}}
   if len(aEmail)==0
      u_lfconout(pId, replicate("=",80))
      u_lfconout(pId, "nenhum destinatario selecionado")
      u_lfconout(pId, cQry)
      u_lfconout(pId, replicate("=",80))
   endif
   for xEmail:= 1 to len(aEmail)
      //-------------------------------------------------
      cEmail := aEmail[xEmail,1]
      u_lfconout(pId, "Inicia processo para:"+cEmail)
      oProcess := TWFProcess():New( "WfPedApr", cDescri)  // Old
      oProcess:NewTask(cDescri , "\workflow\Compras\wfpedcomAprov.htm" )
      // -- preenche dados de email a ser enviado
   cAssunto:= "Pedido de Compra: " + AllTrim(cNumPed) + " - " + Alltrim(Posicione("SM0",1,"01"+cFil,"M0_FILIAL"))
      oProcess:cSubject := cAssunto
      oHTMLRet:= oProcess:oHTML
      dbSelectArea("SA2")
      dbsetOrder(1)
      dbSelectArea("SC7")
      dbsetOrder(1)
      dbSelectArea("SY1")
      SY1->(DbSetOrder(3)) // Y1_USER
      SC7->(dbGoTop())
      SC7->(msSeek(cFil + cNumPed ))
      SA2->(msSeek(filsa2 + SC7->C7_FORNECE + SC7->C7_LOJA))
      // Preenche informações para buscar logo conforme a empresa
      If SubStr(SM0->M0_CODFIL,1,2) == "01" // Stadtbus
         cURLLogo := "http://imagizer.imageshack.us/a/img924/56/eOEavi.png"
         cWid := "201"
         cHei := "60"
         cMsgXML := "Enviar XML da NF-e para o e-mail: notas@stadtbus.com.br"
      EndIf
      If SubStr(SM0->M0_CODFIL,1,2) == "02" // Conesul
         cURLLogo := "http://imagizer.imageshack.us/a/img923/8764/6gqtrj.png"
         cWid := "200"
         cHei := "48"
         cMsgXML := "Enviar XML da NF-e para o e-mail: notas@conesulrs.com.br"
      EndIf
      If SubStr(SM0->M0_CODFIL,1,2) == "03" // Sevilha
         cURLLogo := "http://imagizer.imageshack.us/a/img923/4237/k4dDFj.png"
         cWid := "200"
         cHei := "64"
         cMsgXML := "Enviar XML da NF-e para o e-mail: notas@stadtbus.com.br"
      EndIf
      cNomeEmp:= Alltrim(Posicione("SM0",1,"01"+cFil,"M0_NOMECOM"))
      cEndEmp := Alltrim(Posicione("SM0",1,"01"+cFil,"M0_ENDCOB"))
      cBairEmp:= Alltrim(Posicione("SM0",1,"01"+cFil,"M0_BAIRCOB"))
      cCidEmp := Alltrim(Posicione("SM0",1,"01"+cFil,"M0_CIDCOB"))
      cFoneEmp:= Alltrim(Posicione("SM0",1,"01"+cFil,"M0_TEL"))
      cCNPJEmp:= Transform(Alltrim(Posicione("SM0",1,"01"+cFil,"M0_CGC")) , "@R 99.999.999/9999-99")
      cCEPEmp := Transform(Alltrim(Posicione("SM0",1,"01"+cFil,"M0_CEPCOB")),"@R 99999-999")
      cEstEmp := Alltrim(Posicione("SM0",1,"01"+cFil,"M0_ESTCOB"))
      cFaxEmp := Alltrim(Posicione("SM0",1,"01"+cFil,"M0_FAX"))
      cIEEmp  := Alltrim(Posicione("SM0",1,"01"+cFil,"M0_INSC"))
      cTelEmp := Alltrim(Posicione("SM0",1,"01"+cFil,"M0_TEL"))
      oHTMLRet:ValByName( "cURLLogo" , cURLLogo )
      oHTMLRet:ValByName( "cWid" , cWid )
      oHTMLRet:ValByName( "cHei" , cHei )
      oHTMLRet:ValByName( "cMsgXML"  , cMsgXML )
      oHTMLRet:ValByName( "PC_APROV" ,aEmail[xEmail,4])
      oHTMLRet:ValByName( "PC_CODAPR" ,aEmail[xEmail,3])
      oHTMLRet:ValByName( "PC_NIVEL" ,aEmail[xEmail,2])
      //preenche dados da empresa
      oHTMLRet:ValByName( "PC_EMP" ,cNomeEmp)
      oHTMLRet:ValByName( "PC_END" ,cEndEmp  )
      oHTMLRet:ValByName( "PC_BAI" ,cBairEmp )
      oHTMLRet:ValByName( "PC_CID" ,cCidEmp )
      oHTMLRet:ValByName( "PC_FONE"  ,if(!empty(cFoneEmp),Alltrim(cFoneEmp),""))
      oHTMLRet:ValByName( "PC_CNPJ"  ,cCNPJEmp )
      oHTMLRet:ValByName( "PC_CEP" ,cCEPEmp )
      oHTMLRet:ValByName( "PC_UF"  ,cEstEmp )
      oHTMLRet:ValByName( "PC_FAX" ,if(!empty(cFaxEmp),Alltrim(cFaxEmp),""))
      oHTMLRet:ValByName( "PC_IE"  ,cIEEmp)
      If SY1->(dbSeek("0101  " + SC7->C7_USER))
         oHTMLRet:ValByName( "PC_COMPRA"  , Alltrim(UsrFullName(SC7->C7_USER)+" | " + Alltrim(SY1->Y1_EMAIL)+" | " + Alltrim(SY1->Y1_TEL) ))
      Else
         oHTMLRet:ValByName( "PC_COMPRA"  , Alltrim(UsrFullName(SC7->C7_USER)))
      EndIf
      //preenche dados de fornecedor
      oHTMLRet:ValByName( "PC_FORN" ,SA2->A2_NOME )
      oHTMLRet:ValByName( "PC_CODF" ,SA2->A2_COD  )
      oHTMLRet:ValByName( "PC_LOJAF"  ,SA2->A2_LOJA )
      oHTMLRet:ValByName( "PC_ENDF" ,SA2->A2_END  )
      oHTMLRet:ValByName( "PC_BAIF" ,SA2->A2_BAIRRO )
      oHTMLRet:ValByName( "PC_CIDF" ,SA2->A2_MUN )
      oHTMLRet:ValByName( "PC_FONEF"  ,if(!empty(SA2->A2_TEL),Alltrim(SA2->A2_DDD+SA2->A2_TEL),""))
      oHTMLRet:ValByName( "PC_CNPJF"  ,transform(SA2->A2_CGC,"@R 99.999.999/9999-99"))
      oHTMLRet:ValByName( "PC_CEPF" ,transform(SA2->A2_CEP,"@R 99999-999"))
      oHTMLRet:ValByName( "PC_UFF"  ,SA2->A2_EST )
      oHTMLRet:ValByName( "PC_FAXF" ,if (!empty(SA2->A2_FAX),Alltrim(SA2->A2_DDD+SA2->A2_FAX),""))
      oHTMLRet:ValByName( "PC_IEF"  ,SA2->A2_INSCR)
      oHTMLRet:ValByName( "PC_FILIAL"  ,SC7->C7_FILIAL )
      oHTMLRet:ValByName( "PC_NUM"  ,SC7->C7_NUM )
      oHTMLRet:ValByName( "PCEMIS"  ,dtoc(SC7->C7_EMISSAO))
      oHTMLRet:ValByName( "PC_FLAG" ,0)
      nValPed := nValFrete := nValDesp := nValSegu := nValDesc := nValIPI := nValICMS := cTipFret := cCondPag := 0
      cObs:=cObsPulou
      cObs+=if(empty(sc7->c7_codobs), "", MSMM (sc7->c7_codobs,,,,3,,,"SC7","C7_CODOBS"))
      //grade de produtos
      do while !SC7->(EOF()) .AND. SC7->C7_NUM == cNumPed
         AAdd(  (oHTMLRet:ValByName( "PC.check" )) , '*')
         AAdd(  (oHTMLRet:ValByName( "PC.IT" )) , SC7->C7_ITEM  )
         AAdd(  (oHTMLRet:ValByName( "PC.COD" )) , SC7->C7_PRODUTO )
         AAdd(  (oHTMLRet:ValByName( "PC.CODFOR")) , Alltrim(SC7->C7_SPRDFOR))
         AAdd(  (oHTMLRet:ValByName( "PC.DESC" )) , Alltrim(fBuscaCpo("SB1",1,filsb1 + SC7->C7_PRODUTO , "B1_DESC")) + cProdForn )
         If nTipo == 2 .AND. !Vazio(SC7->C7_SEGUM)
            AAdd( (oHTMLRet:ValByName( "PC.QTD" )) , transform(SC7->C7_QTSEGUM,"@e 99,999.99") )
            AAdd( (oHTMLRet:ValByName( "PC.UN" )) , fBuscaCpo("SB1",1,filsb1 + SC7->C7_PRODUTO , "B1_SEGUM")  )
            AAdd( (oHTMLRet:ValByName( "PC.VLUNI" )) , transform(SC7->C7_TOTAL/SC7->C7_QTSEGUM,"@e 9999,999.99")  )
            AAdd( (oHTMLRet:ValByName( "PC.VLTOT" )) , transform(SC7->C7_TOTAL,"@e 9999,999.99")  )
         Else
            AAdd( (oHTMLRet:ValByName( "PC.QTD" )) , transform(SC7->C7_QUANT,"@e 99,999.99") )
            AAdd( (oHTMLRet:ValByName( "PC.UN" )) , fBuscaCpo("SB1",1, filsb1 + SC7->C7_PRODUTO , "B1_UM")  )
            AAdd( (oHTMLRet:ValByName( "PC.VLUNI" )) , transform(SC7->C7_PRECO,"@e 9999,999.99")  )
            AAdd( (oHTMLRet:ValByName( "PC.VLTOT" )) , transform(SC7->C7_TOTAL,"@e 9999,999.99")  )
         EndIf
         AAdd(  (oHTMLRet:ValByName( "PC.IPI"  )) , SC7->C7_IPI  )
         AAdd(  (oHTMLRet:ValByName( "PC.DTENT" )), dtoc(SC7->C7_DATPRF))
         AAdd(  (oHTMLRet:ValByName( "PC.OBS"  )) , alltrim(SC7->C7_OBS))
         AAdd(  (oHTMLRet:ValByName( "PC.ORDEM")) , alltrim(SC7->C7_ORDEM))
         nValPed  += SC7->C7_TOTAL
         nValFrete += SC7->C7_VALFRE
         nValDesp += SC7->C7_DESPESA
         nValSegu += SC7->C7_SEGURO
         nValDesc += SC7->C7_VLDESC
         nValIPI  += SC7->C7_VALIPI
         nValICMS += SC7->C7_VALICM
         cTipFret := SC7->C7_TPFRETE
         cCondPag := SC7->C7_COND
         If ! Empty(SC7->C7_STRANSP)
            cTransp := Alltrim(SC7->C7_STRANSP) +" "+ Alltrim(fBuscaCpo("SA4",1, filsa4 + SC7->C7_STRANSP , "A4_NOME"))
         Else
            cTransp := " - "
         EndIf
         If ! Empty(SC7->C7_SENTREG)
            cEntrega := Alltrim(SC7->C7_SENTREG)
         Else
            cEntrega := " - "
         EndIf
         //guarda as ordens de serviço do numeros da SC7010
         If !Empty(SC7->C7_ORDEM)
            If ASCAN(aOrdem,SC7->C7_ORDEM) = 0
               aadd(aOrdem,SC7->C7_ORDEM)
            EndIf
         EndIf
         SC7->(dbSkip())
      Enddo
      oHTMLRet:ValByName( "PC_VLPRO" , transform(nValPed  ,"@e 9999,999.99"))
      oHTMLRet:ValByName( "PC_VLFR" , transform(nValFrete,"@e 9999,999.99"))
      oHTMLRet:ValByName( "PC_DESP" , transform(nValDesp ,"@e 9999,999.99"))
      oHTMLRet:ValByName( "PC_SEG" , transform(nValSegu ,"@e 9999,999.99"))
      oHTMLRet:ValByName( "PC_TOTNF" , transform(nValPed + nValFrete + nValDesp + nValSegu - nValDesc,"@e 9999,999.99"))
      oHTMLRet:ValByName( "PC_ICMS" , transform(nValICMS ,"@e 9999,999.99"))
      oHTMLRet:ValByName( "PC_IPI" , transform(nValIPI  ,"@e 9999,999.99"))
      oHTMLRet:ValByName( "PC_TPFR" , tipoFrete(cTipFret))
      oHTMLRet:ValByName( "PC_CONPA" , fBuscaCpo("SE4",1, filse4 + cCondPag , "E4_DESCRI") )
      oHTMLRet:ValByName( "OBS_EMAIL" , cObs )
      // Transportadora
      oHTMLRet:ValByName( "PC_TRANSP" , cTransp )
      // Endereço de entrega informada na analise da cotação
      oHTMLRet:ValByName( "PC_ENTREGA" , cEntrega )
      cFile:= dtos(date()) + strtran(time(),":","")+".htm"
      //Dados da ordem de serviço.
      If Len(aOrdem) == 0
         oProcess:oHtml:ValByName("ti_obs2", ' ')
         //Itens adicionados no HTMl//alterar
      Else
         cMsgHtml:="<script language='JavaScript'> function OSpopUp(URL) {"
         cMsgHtml+="window.open(URL,'','width=795,height=590,top=100,left=500,scrollbars=no,status=no,toolbar=no,location=no,menubar=no,resizable=no,fullscreen=no')}</script>"
         cMsgHtml+='<br><table bgcolor="#999999" border="0" cellpadding="2" cellspacing="0" height="103" width="917"><tbody><tr><td width="989">     '
         cMsgHtml+='<p style="margin-bottom: 0cm; text-decoration: none;"><font color="#ffffff">                        '
         cMsgHtml+='<font face="Arial, Helvetica, sans-serif"><font style="font-size: 9pt;" size="2">Ordem de Serviço: </font>              '
         cMsgHtml+='</font></font></p><table id='+"'itens'"+'bgcolor="#ffffff" border="0" cellpadding="1" cellspacing="0" width="1046"><tbody><tr>        '
         cMsgHtml+='<td class="style177" align="center"  height="30" width="6%"  ><div class="style21" align="center"  ><div align="center" >OS   </div></div></td>'
         cMsgHtml+='<td class="style177" align="center"  height="30" width="6%"  ><div class="style21" align="center"  ><div align="center" >Detalhe OS </div></div></td>'
         cMsgHtml+='<td class="style177" align="center"  height="30" width="6%"  ><div class="style21" align="center"  ><div align="center" >Detalhe OS </div></div></td>'
         cMsgHtml+='<td class="style178" align="center"  height="30" width="7%"  ><div class="style21" align="center"  ><div align="center" >Cod Bem </div></div></td>'
         cMsgHtml+='<td class="style178" align="center"  height="30" width="20%" ><div class="style21" align="center"  ><div align="center" >Nome Serviço </div></div></td>'
         cMsgHtml+='<td class="style178" align="center"  height="30" width="7%"  ><div class="style21" align="center"  ><div align="center" >Data OS </div></div></td>'
         cMsgHtml+='<td class="style178" align="center"  height="30" width="60%" ><div class="style21" align="center"  ><div align="center" >Observações  </div></div></td>'
         cMsgHtml+='</tr>                                               '
         oProcessOS := TWFProcess():New( "WfPedOS", cDescri)
         for nOrd := 1 to len(aOrdem)
            // Completando os itens //alterar
            // Baseado na Filial e número da OS, vai na tabela STJ, (TJ_FILIAL + TJ_ORDEM),
            // pega o código do Serviço (TJ_SERVICO), vai na tabela ST4 e obter o nome do serviço (T4_NOME)
            dbSelectArea("STJ")
            dbsetOrder(1)
            STJ->(DbSeek(filstj + aOrdem[nOrd] ))
            cDescServ:= posicione('ST4',1, filst4+STJ->TJ_SERVICO,'T4_NOME' )
            cCampoMemo := ''
            for memoNlinha = 1 to MLCount(STJ->TJ_OBSERVA)
               cCampoMemo+=MemoLine(STJ->TJ_OBSERVA,,memoNlinha) + ' '
            next memoNlinha
            cLinkOS := LinkOS(STJ->TJ_ORDEM)
            cMsgHtml+='<tr>'
            cMsgHtml+='<td class="style167" align="center" ><div class="style21" align="center" >'+Alltrim(STJ->TJ_ORDEM)  +'</div></td> '
            cMsgHtml+='<td class="style167" align="center" ><div class="style21" align="center" >'
            cMsgHtml+=If(Empty(cLinkOS),'-','<a href="javascript:OSpopUp(' + CHR(39) + 'http://'+cLINKINT+'/messenger/emp01/Compras/envio/'+cLinkOS+'.htm' + CHR(39) + ');">Interno</a>') + '</div></td>'
            cMsgHtml+='<td class="style167" align="center" ><div class="style21" align="center" >'
            cMsgHtml+=If(Empty(cLinkOS),'-','<a href="javascript:OSpopUp(' + CHR(39) + 'http://'+cLINKEXT+'/messenger/emp01/Compras/envio/'+cLinkOS+'.htm' + CHR(39) + ');">Externo</a>')+'</div></td>'
            cMsgHtml+='<td class="style162" align="center" ><div class="style21" align="center" >'+Alltrim(STJ->TJ_CODBEM) +'</div></td> '
            cMsgHtml+='<td class="style162" align="center" ><div class="style21" align="center" >'+alltrim(cDescServ)  +'</div></td>  '
            cMsgHtml+='<td class="style162" align="center"><div class="style21"  align="center" >'+dToC(STJ->TJ_DTORIGI) +'</div></td>  '
            cMsgHtml+='<td class="style162" align="center" ><div class="style21" align="left" >'+cCampoMemo +'</div></td '
            cMsgHtml+='</tr>'
         Next nOrd
         cMsgHtml+='</tbody></table></td></tr></tbody></table>                                 '
         oProcess:oHtml:ValByName("ti_obs2" , cMsgHtml)
         oProcessOS:Finish()
         //Itens adicionados no HTMl//alterar
      EndIf
      // -- envia email
      oProcess:cTo := 'compras\envio'  //Coloque aqui o destinatario do Email.
      oProcess:bReturn := "U_WfSolRp2()"
      idMail := oProcess:Start()
      //
      //
      //============================================================================
      //Bloco que verifica se há um processo antigo
      //Exclui o HTM do processo antigo, cria HTM de
      //e grava o novo processo no novo campo C7_PROC
      If lApaga
         dbselectarea('SC7')
         DBSetorder(1)
         SC7->(DbSeek(cFil + cNumPed))
         u_lfconout(pId, "entrou no lApaga buscando:"+cFil + cNumPed)
         while !SC7->(EOF()) .AND. SC7->C7_NUM == cNumPed
            cProcesso := alltrim(SC7->C7_PROC)
            If !(Empty(cProcesso))
               U_encProc(cProcesso, cNumPed)
               skip
            EndIf
            SC7->(dbSkip())
         End
      EndIf
      dbselectarea('SC7')
      DBSetorder(1)
      SC7->(DbSeek(cFil + cNumPed))
      while !SC7->(EOF()) .AND. SC7->C7_NUM == cNumPed
         If RecLock("SC7",.f.)
            SC7->C7_PROC := iDMail
            MsUnLock()
         EndIf
         SC7->(dbSkip())
      End
      //Fim do novo bloco de controle
      oProcess:NewTask ( "WF 2 Envia PEDIDO COMPRA", "\workflow\Compras\WFSOLEnvia.htm" ) // APROVAÇÃO DE PEDIDO DE COMPRAS
      oProcess:oHTML:ValByName( "proc_link" , "http://"+cLINKINT+"/messenger/emp01/Compras/envio/" + idMail + ".htm") //Producao
      oProcess:oHTML:ValByName( "proc_linkext", "http://"+cLINKEXT+"/messenger/emp01/Compras/envio/" + idMail + ".htm") //Producao
      oProcess:oHTML:ValByName( "NUMERO"  , cNumPed)
      dbselectarea('SC7')
      DBSetorder(1)
      SC7->(dbGoTop())
      SC7->(msSeek(cFil + cNumPed))
      dbselectarea('SC1')
      DBSetorder(1)
      If SC1->(dbSeek(FILSC1 + SC7->C7_NUMSC))
         oProcess:oHTML:ValByName( "SOLICITANTE",  Alltrim(UsrFullName(SC1->C1_SOLICIT)+" | " + lower(Alltrim(UsrRetMail(SC1->C1_USER))))  )
      Else
         oProcess:oHTML:ValByName( "SOLICITANTE",  Alltrim(UsrFullName(SC7->C7_USER   ))+' | '+ Lower(Alltrim(UsrRetMail(SC7->C7_USER))))
      EndIf
      SC1->(dbCloseArea())
      oProcess:oHTML:ValByName("OBS"  ,cObs  )
      oProcess:oHTML:ValByName("FORN"  ,SA2->A2_NOME  )
      oProcess:oHTML:ValByName("CODF"  ,SA2->A2_COD  )
      oProcess:oHTML:ValByName("LOJAF" ,SA2->A2_LOJA  )
      oProcess:oHTML:ValByName("COD_APROV",aEmail[xEmail,3] )
      oProcess:oHTML:ValByName("APROVADOR",aEmail[xEmail,4] )
      //Abre a AC9 e envia os anexos
      Dbselectarea('AC9')
      DBSetorder(2)
      DBSeek(filac9 +'SC7'+filsc7+(filsc7+cNumPed+'0001'))
      While !EOF() .And. ((filsc7+cNumPed+'0001') = alltrim(AC9->AC9_CODENT))
         Dbselectarea('ACB')
         DBSetorder(1)
         DBSeek(filacb+AC9->AC9_CODOBJ)
         oProcess:AttachFile(cDiretorio+'\'+alltrim(ACB->ACB_OBJETO))
         //pesquisa a tabela ACB e AC9, a chave é o campo AC?_CODOBJ que tem a filial+numerodopedido+"0001"
         Dbselectarea('AC9')
         AC9->(DBSkip())
      end
      oProcess:cSubject  := "Solicitação de aprovação pedido de compra " + cNumPed
      oProcess:cFromName  := "WF"
      oProcess:cTo := cEmail
      oProcess:Start()
      u_lfconout(pId, "Enviou email para:"+cEmail+" via oProcess")
      u_lfconout(pId, replicate("-",80))
   next
return
//****************************************************
Static Function tipoFrete(cTipFrete)  //  Define o tipo de frete
   //Autor------:Katieli Oliveira
   //Data-------:2019
   if cTipFrete == "C"
      Return "CIF"
   elseif cTipFrete == "F"
      Return "FOB"
   elseif cTipFrete == "T"
      Return "Por Conta Terceiros"
   elseif cTipFrete == "S"
      Return "Sem Frete"
   endIf
Return "Nenhum"
//****************************************************
static function quebraTXT(aAux, cQuebra, nMaxCol)  // quebra TXT em array
   //Autor------:Katieli Oliveira
   //Data-------:2019
   Local aTexto := {}
   Local cTxtAux := ''
   Local nAtu
   default aAux  := {}
   default nMaxCol := 80
   default cQuebra := ';'
   For nAtu:=1 To Len(aAux)
      if len(cTxtAux+aAux[nAtu]+';') <= nMaxCol
         cTxtAux += aAux[nAtu]+';'
         if nAtu < Len(aAux)
            cTxtPrx := cTxtAux+aAux[nAtu+1]+';'
            if len(cTxtPrx) > nMaxCol
               aAdd(aTexto,cTxtAux)
               cTxtAux := ''
            Endif
         Else
            aAdd(aTexto,cTxtAux)
         Endif
      EndIf
   Next
return aTexto
//******************************************************
User Function SaveProc(idMail, cNumPed)
   Local aArrrea := GetArea()
   dbselectarea("SCR")
   DBSETORDER(4)  //CR_FILIAL+CR_TIPO+CR_NUM+CR_STATUS+CR_NIVEL
   DBSeek(xFilial("SCR")+"PC"+cNumPed+'02')
   RecLock("SCR",.f.)
   SCR->CR_PROCESS:= idMail
   MsUnLock()
   RestArea(aArrrea)
Return
//******************************************************
Static Function ShowDest  //Mostra aprovadores destinatarios
   //Autor------:Katieli de Oliveira
   //Data-------:2019
   // ----------------------------------------
   // revisão 31/03/20 - machado
   // ajuste de interface e botões para bco de conhecimento e gravação das observações
   Local aEmailOrg := {}
   Local cEmailApro  := ''
   local cQry:=""
   Local _ch := CHR(13) + CHR(10)
   Local nI  :=0
   Local chvmmo:=NIL
   Private oDlg
   Private oxSay1
   Private oGetObs
   Private oxBtnConf1
   Private cGetObs := ''
   DBSelectarea("SCR")
   DBSetorder(2)
   DBSeek(xFilial("SCR")+"PC"+_cNumPed)
   If FOUND()
      if !empty(sc7->c7_codobs)
         chvmmo:=sc7->c7_codobs
         cGetObs:=MSMM (chvmmo,,,,3,,,"SC7","C7_CODOBS")  //LE UM MEMO
      endif
      cEmailApro := ""
      cQry := " SELECT CR_USERLIB, CR_NIVEL " + _ch
      cQry += " FROM "+ RETSQLNAME("SCR") +" SCR " + _ch
      cQry += " WHERE SCR.D_E_L_E_T_ = '' "  + _ch
      cQry += " AND CR_FILIAL = '"+ sc7->c7_filial +"' "  + _ch
      cQry += " AND CR_NUM = '"+ sc7->c7_num +"' "  + _ch
      cQry += " AND CR_STATUS IN ('01','02') "  + _ch
      cQry += " ORDER BY CR_NIVEL ASC "  + _ch
      aSCR := U_Qry2Array(cQry)
      If Len(aSCR) > 0
         For nI := 1 To Len(aSCR)
            cUserLib := aSCR[nI,1]
            cNivelSCR := aSCR[nI,2]
            // Qry que busca na SAK os emails e nomes dos usuários responsáveis pela liberação
            cQry := " SELECT AK_USER, AK_NOME"  + _ch
            cQry += " FROM "+RETSQLNAME("SAK")+" SAK, "+RETSQLNAME("SAL")+" SAL "  + _ch
            cQry += " WHERE SAK.D_E_L_E_T_ = '' "  + _ch
            cQry += " AND SAL.D_E_L_E_T_ = '' "  + _ch
            cQry += " AND AK_FILIAL = '"+ sc7->c7_filial +"' "  + _ch
            cQry += " AND AK_FILIAL = AL_FILIAL " + _ch
            cQry += " AND AL_COD = '"+ sc7->c7_aprov +"' " + _ch
            cQry += " AND AL_APROV = AK_COD " + _ch
            cQry += " AND AL_NIVEL = '"+ cNivelSCR +"' " + _ch
            cQry += " AND AK_SEMAIL = 'S' " + _ch
            cQry += " AND AL_MSBLQL <> '1' " + _ch
            aRet  := U_Qry2Array(cQry)
            If Len(aRet) > 0
               cEmailApro += Lower(Alltrim(UsrRetMail(aRet[1,1])))+';'
            EndIf
         Next
      else
         //msgalert("Não Há Aprovação Pendente para este Pedido",sc7->c7_num)
      endif
      aEmail := strTokArr(cEmailApro, ';')
      aEmailOrg := quebraTXT( aEmail, ';', 80 )
      SetPrvt("oxDlg1","oxSay1","oxSay2","oxSay3","oxSay4","oxSay5","oxSay6","oxMget1","oxBtn1","oxBtn2","oxBtn3","oxPanel1")
      SetPrvt("oxSay8")
      oxSay1txt:="Pedido : "+sc7->c7_num
      oxSay2txt:="Fornecedor : "+sc7->c7_fornece+"/"+sc7->c7_loja+"-"+posicione("SA2",1,Xfilial("SA2")+sc7->c7_fornece+sc7->c7_loja,"A2_NOME")
      oxDlg1  := MSDialog():New( 092,232,535,978,"Complementos Para Aprovação 20/04/20"+sc7->c7_num,,,.F.,,,,,,.T.,,,.T. )
      oxPanel1:= TPanel():New( 004,004,"",oxDlg1,,.F.,.F.,,,216,040,.T.,.F. )
      oxGrp1  := TGroup():New( 004,228,188,360,"Anexos",oxDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
      oxLbox1 := TListBox():New( 012,232,,,124,172,,oxGrp1,,CLR_BLACK,CLR_WHITE,.T.,,,,"",,,,,,, )
      oxSay1  := TSay():New( 008,012,{||oxSay1txt},oxPanel1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,208,008)
      oxSay2  := TSay():New( 024,012,{||oxSay2txt},oxPanel1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,208,008)
      oxSay3  := TSay():New( 048,008,{||"Os emails abaixo receberao a mensagem de aprovacao do pedido de acordo o nivel,"},oxDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,208,008)
      oxSay4  := TSay():New( 056,008,{||"caso necessario insira abaixo alguma observacao adicional para a mensagem."},oxDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,208,008)
      oxSay5  := TSay():New( 072,008,{||""},oxDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,208,008)
      oxSay6  := TSay():New( 080,008,{||""},oxDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,208,008)
      oxSay7  := TSay():New( 088,008,{||""},oxDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,208,008)
      oxSay8  := TSay():New( 104,008,{||"Observação:"},oxDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
      oxMget1 := TMultiGet():New( 112,008,{|u| If(PCount()>0,cGetObs:=u,cGetObs)},oxDlg1,212,076,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
      oxBtn1  := TButton():New( 196,008,"Conhecimento",oxDlg1,{||CALLMSDOC()},037,012,,,,.T.,,"",,,,.F. )
      oxBtn2  := TButton():New( 196,156,"Anexar"  ,oxDlg1,{||u_IncAnx(SC7->C7_FILIAL,_cNumPed),AtuLbox1(sc7->c7_filial+sc7->c7_num+"0001") },037,012,,,,.T.,,"",,,,.F. )
      oxBtn3  := TButton():New( 196,276,"Enviar"  ,oxDlg1,{||SlvMemo(cGetObs, chvmmo), Processa({|| u_SndToApr(oGetObs,_cNumPed, SC7->C7_FILIAL), oxDlg1:End() },;
      "Aguarde!", "Enviando email para o aprovador",.F.)},037,012,,,,.T.,,"",,,,.F. )
      AtuLbox1(sc7->c7_filial+sc7->c7_num+"0001")  /// atualiza o listbox
      if len(aEmailOrg) >= 1
         oxSay5:SetText(aEmailOrg[1])
      endIf
      if len(aEmailOrg) >= 2
         oxSay6:SetText(aEmailOrg[2])
      endIf
      if len(aEmailOrg) >= 3
         oxSay7:SetText(aEmailOrg[3])
      endIf
      oxDlg1:Activate(,,,.T.)
   else
      //msgalert("Este Pedido Não Tem Registro na SCR",sc7->c7_num)
   Endif
Return
static function callmsdoc  // posiciona no primeiro registro de sc7 antes de chamar o conhecimento.
   dbselectarea("SC7")
   dbsetorder(1)
   dbseek(sc7->c7_filial+sc7->c7_num)
   MsDocument("SC7", sc7->(Recno()),2)
return
static function atulbox1(chave)  // atualiza listbox com arquivos anexados para aprovação
   local items:={}
   local lbxarea:=getarea()
   local qry
   qry:="SELECT AC9_CODOBJ, ACB_OBJETO "+CRLF
   qry+=" FROM "+RETSQLNAME("AC9")+" AC9 "+CRLF
   qry+=" INNER JOIN "+RETSQLNAME("ACB")+" ACB ON (AC9_FILIAL=ACB_FILIAL AND AC9_CODOBJ=ACB_CODOBJ AND ACB.D_E_L_E_T_=' ')"+CRLF
   qry+=" WHERE AC9_FILENT='"+SC7->C7_FILIAL+"' AND AC9_ENTIDA='SC7'"+CRLF
   qry+=" AND AC9_CODENT='"+chave+"'AND AC9.D_E_L_E_T_=' '"+CRLF
   //MEMOWRITE("C:\TEMP\CHAVE.TXT", QRY)
   TCQUERY Qry NEW ALIAS 'XAC9'
   dbgotop()
   do while !eof()
      aadd(items, alltrim(xac9->acb_objeto))
      dbskip()
   enddo
   dbselectarea("XAC9")
   dbclosearea()
   oxLbox1:SetArray(ITEMS)
   //oxLbox1:Refresh
   restarea(lbxarea)
return .t.
static function SlvMemo(pmm, chvmmo) //  salva OBS para aprovação
   local qry
   chvmmo:=MSMM(chvmmo,,,pmm,1,,,"SC7","C7_CODOBS")  //GRAVA/ALTERA UM MEMO
   // atualiza SC7
   qry:="UPDATE "+RETSQLNAME("SC7")+" SET C7_CODOBS='"+chvmmo+"' WHERE C7_FILIAL='"+SC7->C7_FILIAL+"'"
   qry+=" AND C7_NUM='"+SC7->C7_NUM+"'"
   TCSQLExec (Qry)
return .t.
//**************************************************
User Function WfSolRp2( oProcess ) // Processo de retorno
   Local cNum := ""
   Local cNivel  := ""
   Local cCodApr  := ""
   Local cMaxNivel := '0'
   Local cObs := "Observação: "
   Local lLast := .T.
   lOCAL cAliasTmp    := GetNextAlias()
   Local nCont
   Private cEmail     := ""
   Private cMailForne := ""
   //Recebe variáveis do email
   oProcess:oHTML:RetByName("PC_EMP")
   cNum   := alltrim(oProcess:oHTML:RetByName("PC_NUM"))
   cNivel := alltrim(oProcess:oHTML:RetByName("PC_NIVEL"))
   cFilPed:= alltrim(oProcess:oHTML:RetByName("PC_FILIAL"))
   cCodApr:= alltrim(oProcess:oHTML:RetByName("PC_CODAPR"))
   varvar :=oProcess:oHTML:RetByName("PC_FLAG")
   if valtype(varvar)=="C" // machado 06/03/20
      nFLAG:= val(varvar)
   else
      nFlag:=varvar
   endif
   if nflag==0
      //foi rejeitado  machado 26/04/20
      //bloqueia o pedido e avisa o solicitante
      For nCont := 1 To Len(oProcess:oHTML:RetByName("PC.IT"))
         dbselectarea("SC7")
         DBSETORDER(1)
         if DBSeek(XFILIAL("SC7")+cNum+oProcess:oHTML:RetByName("PC.IT")[nCont])  // Posiciona o Pedido
            RecLock("SC7",.f.)
            SC7->C7_ConaPro := "R"
            MsUnLock()
         EndIf
      Next
      //Finaliza processo - nao tem mais aprovador
      DBSelectarea("SCR")   // Posiciona a Liberacao
      DBSetorder(2)
      If DBSeek(XFILIAL("SCR")+"PC"+cNum)
         while !EOF() .and. ALLTRIM(SCR->CR_Num) == cNum
            cEmail += Lower(Alltrim(UsrRetMail(SCR->CR_USER)))+';'
            IF SCR->CR_STATUS $ '01,02'
               RecLock("SCR",.f.)
               SCR->CR_DataLib := dDataBase
               scr->cr_sjustif := alltrim(scr->cr_sjustif)+" [REJ WF "+dtoc(date())+" "+time()+"]"
               SCR->CR_UserLib := SAK->AK_USER
               if cNivel==SCR->CR_NIVEL
                  SCR->CR_STATUS  := "06"
               ELSE
                  SCR->CR_STATUS  := "07"
               ENDIF
               MsUnLock()
            EndIf
            DBSkip()
         enddo
      endif
      ///**** Aviso o Solicitante ****/
      dbSelectArea('SC7')
      dbSetOrder(1)
      dbSeek(XFILIAL("SC7")+cNum)
      u_avisasol(XFILIAL("SC7"),cNum, cemail)
      //
   else
      // foi aprovado
      cObs     := alltrim(oProcess:oHTML:RetByName("OBS_EMAIL"))
      //nTotAprov:= Len(oProcess:oHTML:RetByName("PC.check"))  MACHADO 230620
      //aCheck   := oProcess:oHTML:RetByName("PC.check")  MACHADO 230620
      cstatus  := 01
      cSQL := " SELECT MAX(CR_NIVEL) NIVEL "
      cSQL += " FROM "+RETSQLNAME("SCR")
      cSQL += " WHERE CR_FILIAL = '"+XFILIAL("SCR")+"' "
      cSQL += " AND RTRIM(CR_NUM) = '"+cNum+"' "
      cSQL += " AND CR_DATALIB=''"   // liberados não interessam
      cSQL += " AND D_E_L_E_T_='' "
      cSQL := ChangeQuery(cSQL)
      dbUseArea(.T., "TOPCONN", TcGenQry(,,cSQL), cAliasTmp,.F.,.T.)
      cMaxNivel := IF(EMPTY((cAliasTmp)->NIVEL),cnivel,(cAliasTmp)->NIVEL)
      dbselectarea(cAliasTmp)
      dbCloseArea()
      if cNivel <>  cMaxNivel
         lLast := .F.
      endif
      If lLast // Caso seja o retorno da ULTIMA aprovação !!!!!!!!!!!!!!!!!!!!!
         For nCont := 1 To Len(oProcess:oHTML:RetByName("PC.IT"))
            dbselectarea("SC7")
            DBSETORDER(1)
            if DBSeek(XFILIAL("SC7")+cNum+oProcess:oHTML:RetByName("PC.IT")[nCont])  // Posiciona o Pedido
               RecLock("SC7",.f.)
               SC7->C7_ConaPro:= "L"
               sc7->c7_saprova:=.t. // machado 09032020
               sc7->c7_lgaprov:="WF1 "+dtos(date())+" "+time()
               MsUnLock()
            EndIf
         Next
         //Finaliza processo - nao tem mais aprovador
         DBSelectarea("SCR")   // Posiciona a Liberacao
         DBSetorder(2)
         //
         If DBSeek(XFILIAL("SCR")+"PC"+cNum)
            while !EOF() .and. ALLTRIM(SCR->CR_Num) == cNum
               cEmail += Lower(Alltrim(UsrRetMail(SCR->CR_USER)))+';'
               IF SCR->CR_STATUS $ '01,02'
                  RecLock("SCR",.f.)
                  SCR->CR_DataLib:= dDataBase
                  scr->cr_sjustif := alltrim(scr->cr_sjustif)+" [APV WF "+dtoc(date())+" "+time()+"]"
                  SCR->CR_UserLib := SAK->AK_USER
                  SCR->CR_STATUS  := "03"
                  MsUnLock()
               EndIf
               DBSkip()
            enddo
         endif
         ///**** Aviso o Solicitante ****/
         dbSelectArea('SC7')
         dbSetOrder(1)
         dbSeek(XFILIAL("SC7")+cNum)
         //
         u_avisasol(XFILIAL("SC7"),cNum, cemail)
         //
         u_FB901COM(.F. ,SC7->C7_FILIAL,SC7->C7_FORNECE, SC7->C7_LOJA,SC7->C7_NUM,.F.) // ENVIA PEDIDO PARA FORNECEDOR
         //
      Else // nao é a ultima aprovação.
         DBSelectarea("SCR") // Posiciona a Liberacao
         DBSetorder(2)
         If DBSeek(XFILIAL("SCR")+"PC"+cNum)      // PadR(cNum,50,' ')+cCodApr)
            do while !eof() .and. alltrim(cnum)==alltrim(scr->cr_num)
               if alltrim(ccodapr)==alltrim(scr->cr_user)
                  RecLock("SCR",.f.)
                  SCR->CR_DataLib := dDataBase
                  scr->cr_sjustif := alltrim(scr->cr_sjustif)+" [APV WF "+dtoc(date())+" "+time()+"]"
                  SCR->CR_UserLib := SAK->AK_USER
                  SCR->CR_STATUS  := "03"
                  MsUnLock()
               endif
               dbskip()
            enddo
         endif
         //----------------------------------------------------
         // VERIFICA SE FICOU ALGO PENDENTE - 19/01/21- ch 52173
         cSQL := " SELECT MAX(CR_NIVEL) NIVEL "
         cSQL += " FROM "+RETSQLNAME("SCR")
         cSQL += " WHERE CR_FILIAL = '"+XFILIAL("SCR")+"' "
         cSQL += " AND RTRIM(CR_NUM) = '"+cNum+"' "
         cSQL += " AND CR_DATALIB=''"   // liberados não interessam
         cSQL += " AND D_E_L_E_T_='' "
         cSQL := ChangeQuery(cSQL)
         dbUseArea(.T., "TOPCONN", TcGenQry(,,cSQL), cAliasTmp,.F.,.T.)
         cMaxNivel := (cAliasTmp)->NIVEL
         dbselectarea(cAliasTmp)
         dbCloseArea()
         IF EMPTY(CMAXNIVEL)
            // NADA MAIS PARA LIBERAR, FINALIZA
            For nCont := 1 To Len(oProcess:oHTML:RetByName("PC.IT"))
               dbselectarea("SC7")
               DBSETORDER(1)
               if DBSeek(XFILIAL("SC7")+cNum+oProcess:oHTML:RetByName("PC.IT")[nCont])  // Posiciona o Pedido
                  RecLock("SC7",.f.)
                  SC7->C7_ConaPro:= "L"
                  sc7->c7_saprova:=.t.
                  sc7->c7_lgaprov:="WF2 "+dtos(date())+" "+time()
                  MsUnLock()
               EndIf
            Next
            dbSelectArea('SC7')
            dbSetOrder(1)
            dbSeek(XFILIAL("SC7")+cNum)
            u_avisasol(XFILIAL("SC7"),cNum, cemail)
            u_FB901COM(.F. ,SC7->C7_FILIAL,SC7->C7_FORNECE, SC7->C7_LOJA,SC7->C7_NUM,.F.)
         ELSE
            // envia pro proximo
            u_SndToApr(cObs, cNum, XFilial('SC7'), cnivel)
         ENDIF
         //---------------------------------------------------------------
      Endif  // if llast
   endif // if nflag
Return
//**********************************************************
static function ausente(akfil, akmat)  // verifica se funcionario ausente
   local cret   :=""
   local ausarea:=getarea()
   local qry    :=""
   if empty(akfil)
      cret:=""
   else
      qry:= "SELECT R8_FILIAL,R8_MAT, R8_DATAINI, R8_DATAFIM"
      qry+= " FROM "+RETSQLNAME("SR8")+" R8"
      qry+= " WHERE R8_FILIAL='"+akfil+"' AND R8_MAT='"+AKMAT+"'"
      qry+= " AND ( '"+dtos(dDatabase)+"' BETWEEN R8_DATAINI AND R8_DATAFIM OR R8_DATAFIM='')"
      qry+= " AND R8.D_E_L_E_T_=' '"
      TCQUERY Qry NEW ALIAS 'XSR8'
      dbgotop()
      if !empty(XSR8->R8_MAT)
         cRet:=DTOC(STOD(XSR8->R8_DATAINI))+" ATE "+DTOC(STOD(XSR8->R8_DATAFIM))
      endif
      dbclosearea()
      restarea(ausarea)
   endif
return cRet
//**********************************************************
Static Function LinkOS(cOrdem)
   //Autor------:Leef Tecnologia | Patrique Santos
   //Data-------:28/04/2020
   Local aAlias   := GetArea()
   Local cQuery   := ''
   Local _CRLF    := CHR(13) + CHR(10)
   Local cAliasC  := ''
   Local cAliasI  := ''
   Local oHTMLOS  := Nil
   local filsa2:=xfilial("SA2")
   local filctt:=xfilial("CTT")
   local filstj:=xfilial("STJ")
   LOCAL SQLST9:=RetSqlName("ST9")
   LOCAL SQLTQR:=RetSqlName("TQR")
   LOCAL SQLST4:=RetSqlName("ST4")
   LOCAL SQLSTF:=RetSqlName("STF")
   LOCAL SQLCTT:=RetSqlName("CTT")
   LOCAL SQLSA2:=RetSqlName("SA2")
   LOCAL SQLSB1:=RetSqlName("SB1")
   LOCAL SQLSD1:=RetSqlName("SD1")
   LOCAL SQLSTJ:=RetSqlName("STJ")
   LOCAL SQLSTL:=RetSqlName("STL")
   // # Query Cabeçalho
   cQuery := "SELECT TJ_CODBEM, TQR_DESMOD, T9_PLACA, T4_NOME, TJ_SEQRELA, TF_NOMEMAN, TJ_CCUSTO, CTT01.CTT_DESC01 DCTT1, CTT02.CTT_DESC01 DCTT2 " + _CRLF
   cQuery += "FROM " + SQLSTJ+ " STJ " + _CRLF
   cQuery += "    INNER JOIN " + SQLST9 + " ST9   ON T9_CODBEM = TJ_CODBEM AND TJ_FILIAL = T9_FILIAL AND ST9.D_E_L_E_T_=' '" + _CRLF
   cQuery += "    INNER JOIN " + SQLTQR + " TQR   ON TQR_TIPMOD = T9_TIPMOD  AND TQR.D_E_L_E_T_=' '" + _CRLF
   cQuery += "    INNER JOIN " + SQLST4 + " ST4   ON T4_SERVICO = TJ_SERVICO  AND ST4.D_E_L_E_T_=' '" + _CRLF
   cQuery += "    LEFT JOIN  " + SQLSTF + " STF   ON TF_FILIAL = TJ_FILIAL AND TF_CODBEM = TJ_CODBEM AND TF_SERVICO = TJ_SERVICO  AND STF.D_E_L_E_T_=' '" + _CRLF
   cQuery += "    LEFT JOIN "  + SQLCTT + " CTT01 ON CTT01.CTT_FILIAL = '"+filctt+"' AND CTT01.CTT_CUSTO = SUBSTRING(TJ_CCUSTO,1,4)  AND CTT01.D_E_L_E_T_=' '" + _CRLF
   cQuery += "    INNER JOIN " + SQLCTT + " CTT02 ON CTT02.CTT_FILIAL = '"+filctt+"' AND CTT02.CTT_CUSTO = TJ_CCUSTO  AND CTT02.D_E_L_E_T_=' '" + _CRLF
   cQuery += "    LEFT JOIN  " + SQLSA2 + " SA2   ON A2_FILIAL = '"+filsa2+"'  AND SA2.D_E_L_E_T_=' '" + _CRLF
   cQuery += "WHERE TJ_FILIAL = '" + filstj + "' " + _CRLF
   cQuery += "    AND TJ_ORDEM = '" + cOrdem + "' " + _CRLF
   cQuery += "    AND STJ.D_E_L_E_T_ =  '' " + _CRLF
   //memowrite("c:\temp\cabec.txt", cquery)
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), (cAliasC := GetNextAlias()), .F., .T. )
   If (cAliasC)->(EOF())
      (cAliasC)->(DBCloseArea()); RestArea(aAlias); Return ""
   EndIf
   // # ------------------------------------
   // # Query Itens
   cQuery := "SELECT TJ_ORDEM, TL_SEQRELA, TL_TIPOREG, TL_CODIGO, B1_DESC, TL_QUANTID, TL_CUSTO, D1_DOC, D1_SERIE, TL_FORNEC,TL_LOJA, A2_NOME " + _CRLF
   cQuery += "FROM " + SQLSTJ + " STJ " + _CRLF
   cQuery += "    LEFT JOIN " + SQLSTL + " STL ON TL_FILIAL = TJ_FILIAL AND TL_ORDEM = TJ_ORDEM  AND TL_SEQRELA > 0 AND STL.D_E_L_E_T_ = '' " + _CRLF
   cQuery += "    LEFT JOIN " + SQLST9 + " ST9 ON T9_CODBEM = TJ_CODBEM AND TJ_FILIAL = T9_FILIAL AND ST9.D_E_L_E_T_ = ''" + _CRLF
   cQuery += "    LEFT JOIN " + SQLTQR + " TQR ON TQR_TIPMOD = T9_TIPMOD AND TQR.D_E_L_E_T_ = ''" + _CRLF
   cQuery += "    LEFT JOIN " + SQLST4 + " ST4 ON T4_SERVICO = TJ_SERVICO AND ST4.D_E_L_E_T_ = ''" + _CRLF
   cQuery += "    LEFT JOIN " + SQLSTF + " STF ON TF_FILIAL = TJ_FILIAL AND TF_CODBEM = TJ_CODBEM AND TF_SERVICO = TJ_SERVICO AND STF.D_E_L_E_T_ = ''" + _CRLF
   cQuery += "    LEFT JOIN " + SQLCTT + " CTT01 ON CTT01.CTT_FILIAL = '"+filctt+"' AND CTT01.CTT_CUSTO = SUBSTRING(TJ_CCUSTO,1,4) AND CTT01.D_E_L_E_T_ = ''" + _CRLF
   cQuery += "    LEFT JOIN " + SQLCTT + " CTT02 ON CTT02.CTT_FILIAL = '"+filctt+"' AND CTT02.CTT_CUSTO = TJ_CCUSTO AND CTT02.D_E_L_E_T_ = ''" + _CRLF
   cQuery += "    LEFT JOIN " + SQLSA2 + " SA2 ON A2_FILIAL = '"+filsa2+"' AND A2_COD = TL_FORNEC AND A2_LOJA = TL_LOJA AND SA2.D_E_L_E_T_ = ''" + _CRLF
   cQuery += "    LEFT JOIN " + SQLSB1 + " SB1 ON B1_COD = TL_CODIGO AND SB1.D_E_L_E_T_ = ''" + _CRLF
   cQuery += "    LEFT JOIN " + SQLSD1 + " SD1 ON D1_FILIAL = TL_FILIAL AND D1_NUMSEQ = TL_NUMSEQ AND SD1.D_E_L_E_T_ = ''" + _CRLF
   cQuery += "WHERE TJ_FILIAL = '" + filstj + "' " + _CRLF
   cQuery += "    AND TJ_ORDEM = '" + cOrdem + "' " + _CRLF
   cQuery += "    AND STJ.D_E_L_E_T_ = '' " + _CRLF
   cQuery += "ORDER BY TL_SEQRELA " + _CRLF
   //memowrite("c:\temp\itens.txt", cquery)
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), (cAliasI := GetNextAlias()), .F., .T. )
   If (cAliasI)->(EOF())
      (cAliasI)->(DBCloseArea()); (cAliasC)->(DBCloseArea()); RestArea(aAlias); Return ""
   EndIf
   // # ------------------------------------
   oProcessOS:NewTask( "Detalhamento da Ordem de Serviço", "\WORKFLOW\Compras\WFOSDetalhe.htm" )
   oProcessOS:cSubject := "Detalhamento da Ordem de Serviço " + cOrdem
   oHTMLOS := oProcessOS:oHTML
   oHTMLOS:ValByName("OS", cOrdem)
   oHTMLOS:ValByName("BEM", (cAliasC)->TJ_CODBEM)
   oHTMLOS:ValByName("MODELO", (cAliasC)->TQR_DESMOD)
   oHTMLOS:ValByName("PLACA", (cAliasC)->T9_PLACA)
   oHTMLOS:ValByName("SERVICO", (cAliasC)->T4_NOME)
   oHTMLOS:ValByName("SEQSERV", (cAliasC)->TJ_SEQRELA)
   oHTMLOS:ValByName("NOMEMANUT", (cAliasC)->TF_NOMEMAN)
   oHTMLOS:ValByName("CENTROCUSTO", (cAliasC)->TJ_CCUSTO)
   oHTMLOS:ValByName("MUNICIPIO", (cAliasC)->DCTT1)
   oHTMLOS:ValByName("CCUSTO", (cAliasC)->DCTT2)
   While !(cAliasI)->(EOF())
      AAdd((oHTMLOS:ValByName("T2.SEQ")), (cAliasI)->TL_SEQRELA)
      AAdd((oHTMLOS:ValByName("T2.TIPO")), (cAliasI)->TL_TIPOREG)
      AAdd((oHTMLOS:ValByName("T2.CODIGO")), (cAliasI)->TL_CODIGO)
      AAdd((oHTMLOS:ValByName("T2.DESC")), (cAliasI)->B1_DESC)
      AAdd((oHTMLOS:ValByName("T2.QUANT")), (cAliasI)->TL_QUANTID)
      AAdd((oHTMLOS:ValByName("T2.CUSTO")), (cAliasI)->TL_CUSTO)
      AAdd((oHTMLOS:ValByName("T2.NOTA")), (cAliasI)->D1_DOC)
      AAdd((oHTMLOS:ValByName("T2.SERIE")), (cAliasI)->D1_SERIE)
      AAdd((oHTMLOS:ValByName("T2.FORNE")), (cAliasI)->tl_fornec+"/"+(cAliasI)->tl_loja+" "+(cAliasI)->A2_NOME)
      (cAliasI)->(DbSkip())
   EndDo
   (cAliasC)->(DBCloseArea())
   (cAliasI)->(DBCloseArea())
   RestArea(aAlias)
   oProcessOS:cTo := 'compras\envio' // Não salva arquivo. Precisei usar uma copia no oProcessOS:Start
Return oProcessOS:Start('web\messenger\emp01\compras\envio') // Não esta salvando o arquivo através do oProcessOS:cTo
//*********************************************
user function LfConOut(pId, pstr)
   local procant:=procname(2)
   local ehwork :=isblind()
   local filscr :=xfilial("SCR")
   local texto  :=pId+" "+if(ehwork,"WF [","APP[")+procant+"]"+filscr+"{"
   texto:=texto+pStr+"}"
   conout(texto)
return
//*********************************************
