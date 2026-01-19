#include 'Protheus.ch'
#include 'RwMake.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'

user function SndToApr( cObs, aEmail, cC7Filial, cC7Num)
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
   //************************************************
   //************************************************
   if type("oDlg") == 'O'
      cObs := cGetObs
      oDlg:End()
   endIf
   //
   dbSelectArea("SC7")
   dbsetOrder(1)
   dbSeek(cC7Filial+cC7Num)
   //
   dbSelectArea("SA2")
   dbsetOrder(1)
   SA2->(msSeek(filsa2 + SC7->C7_FORNECE + SC7->C7_LOJA))
   //
   dbSelectArea("SY1")
   SY1->(DbSetOrder(3)) // Y1_USER
   //
   for xEmail:= 1 to len(aEmail)
      //-------------------------------------------------
      cEmail := aEmail[xEmail,1]
      oProcess := TWFProcess():New( "WfPedApr", cDescri)  
      oProcess:NewTask(cDescri , "\workflow\Compras\wfpedcomAprov.htm" )
      // -- preenche dados de email a ser enviado
      cAssunto:= "Pedido de Compra: " + AllTrim(cC7Num) + " - " + Alltrim(XSM0->M0_FILIAL"))
      oProcess:cSubject := cAssunto
      oHTMLRet:= oProcess:oHTML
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
	  cqrysm0:="SELECT * FROM "+retsqlname("SM0")+" WHERE M0_CODIGO='01' AND M0_FILIAL='"+cC7Filial+"'"
	  tcquery cqrysm0 new alias xsm0
	  dbgotop()
      cNomeEmp:= Alltrim(XSM0->M0_NOMECOM))
      cEndEmp := Alltrim(XSM0->M0_ENDCOB))
      cBairEmp:= Alltrim(XSM0->M0_BAIRCOB))
      cCidEmp := Alltrim(XSM0->M0_CIDCOB))
      cFoneEmp:= Alltrim(XSM0->M0_TEL))
      cCNPJEmp:= Transform(Alltrim(XSM0->M0_CGC)) , "@R 99.999.999/9999-99")
      cCEPEmp := Transform(Alltrim(XSM0->M0_CEPCOB)),"@R 99999-999")
      cEstEmp := Alltrim(XSM0->M0_ESTCOB))
      cFaxEmp := Alltrim(XSM0->M0_FAX))
      cIEEmp  := Alltrim(XSM0->M0_INSC))
      cTelEmp := Alltrim(XSM0->M0_TEL))
	  dbselectarea("XSM0")
	  dbclosearea()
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
	  //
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
      do while !SC7->(EOF()) .AND. SC7->C7_NUM == cC7Num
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
      dbselectarea('SC7')
      DBSetorder(1)
      SC7->(DbSeek(cC7Filial + cC7Num))
      while !SC7->(EOF()) .AND. SC7->C7_NUM == cC7Num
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
      oProcess:oHTML:ValByName( "NUMERO"  , cC7Num)
      dbselectarea('SC7')
      DBSetorder(1)
      dbSeek(cC7Filial + cC7Num)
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
      DBSeek(filac9 +'SC7'+filsc7+(filsc7+cC7Num+'0001'))
      While !EOF() .And. ((filsc7+cC7Num+'0001') = alltrim(AC9->AC9_CODENT))
         Dbselectarea('ACB')
         DBSetorder(1)
         DBSeek(filacb+AC9->AC9_CODOBJ)
         oProcess:AttachFile(cDiretorio+'\'+alltrim(ACB->ACB_OBJETO))
         //pesquisa a tabela ACB e AC9, a chave é o campo AC?_CODOBJ que tem a filial+numerodopedido+"0001"
         Dbselectarea('AC9')
         AC9->(DBSkip())
      end
      oProcess:cSubject  := "Solicitação de aprovação pedido de compra " + cC7Num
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
//******************************************************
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
//****************************************************
