//{IX} ================================================================================
//{IX} 000049 = User Function MT131WF( nOpcao, oProcess )
//{IX} 000077 = Static Function AtuUrge(aNumCot)
//{IX} 000114 = User Function COTIniciar( _aDados, oProcess )
//{IX} 000295 = Static Function RetCondPg()
//{IX} 000339 = User Function COTTimeOut( oProcess )
//{IX} 000359 = User Function COTRetorno( oProcess )
//{IX} 000457 = User Function COTNotificar(_cFilial, _cCotacao, _cFornece, _cLoja, _Solict, _DtRet, _Cd_Pgto1)  //notifica็ใo do retorno da cota็ใo
//{IX} 000573 = Static Function _TlForn( _cFornece, _cCotacao )  //Gera tela para preenchimento do e-mail do fornecedor
//{IX} 000656 = User function COMPINI()
//{IX} 000659 = User Function COMProc()
//{IX} 000683 = User Function ComMark() //  Marca/Desmarca
//{IX} 000693 = User Function Commkall()  // Marca todos Markbrow
//{IX} 000706 = User Function Comdesmk() // Desmarca todos Markbrow
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
//ฑฑบPrograma  ณMT131WF บ Autor ณ Bruno Silva        บ Data ณ  16/11/15     บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบUnidade  TRS         บ Contato ณ bruno.fernando@totvs.com.br        บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบDescricao ณPE para gerar cota็๕es por e-mail para fornecedores.        บฑฑ
//ฑฑ?                                                                    บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบUso       ณ Especifico para Stadtbus                                   บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑบAnalista  ณ Data    ณManutencao Efetuada                               บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑบDario Jr  ณ09/01/2020ณ Renomeado o PE MT130wf para MT131wf             บฑฑ
//ฑฑบDario Jr  ณ09/01/2020ณ Por motivo de Compatibilidade com Protheus12    บฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
///*/{Protheus.doc} MT131WF
//PE para gerar cota็๕es por e-mail para fornecedores.
//@type function
//@author TOTVS RS - Bruno Silva
//@since 16/11/2015
//@version 1.0
//@param nOpcao, num้rico, (Descri็ใo do parโmetro)
//@param oProcess, objeto, (Descri็ใo do parโmetro)
//@return ${return}, ${return_description}
//@example
//(examples)
//@see (links_or_references)
///*/
User Function MT131WF( nOpcao, oProcess )
   Local aArea := GetArea()
   If ValType(nOpcao) = "A"
      nOpcao := nOpcao[1]
   Endif
   If nOpcao == NIL
      nOpcao := 0
   End
   ConOut("Opcao:")
   ConOut(nOpcao)
   If oProcess == NIL
      oProcess := TWFProcess():New( "COTACAO", "COTACAO DE COMPRAS" )
   End
   Do Case
      Case nOpcao == 0
         U_COTIniciar( PARAMIXB[2], oProcess )
         // Atualiza campo C8_SURGENT
         AtuUrge(PARAMIXB[2])
      Case nOpcao == 1
         U_COTRetorno( oProcess )
         oProcess:Finish()
      Case nOpcao == 2
         U_COTTimeOut( oProcess )
   EndCase
   oProcess:Free()
   RestArea(aArea)
Return
//-- Atualiza campo C8_SURGENT
Static Function AtuUrge(aNumCot)
   Local aArea := GetArea()
   Local cNumCot
   Local nI
   SC8->(dbSetOrder(1))
   SC1->(dbSetOrder(1))
   For nI := 1 to Len(aNumCot)
      cNumCot := aNumCot[nI]
      SC8->(dbSeek(xFilial("SC8") + cNumCot))
      While SC8->(C8_FILIAL + C8_NUM) == xFilial("SC8") + cNumCot
         If SC1->(dbSeek(xFilial("SC1") + SC8->(C8_NUMSC + C8_ITEMSC)))
            RecLock("SC8",.F.)
            SC8->C8_SURGENT := SC1->C1_SURGENT
            MsUnlock()
         EndIf
         SC8->(dbSkip())
      EndDo
   Next
   RestArea(aArea)
Return
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
//ฑฑบPrograma  ณCOTINICIAR บ Autor ณ Bruno Silva        บ Data ณ  16/11/15  บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบUnidade  TRS         บ Contato ณ bruno.fernando@totvs.com.br        บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบDescricao ณInicio do processo de envio de e-mail                       บฑฑ
//ฑฑ?                                                                    บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบUso       ณ Especifico para Stadtbus                                   บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑบAnalista  ณ Data    ณManutencao Efetuada                               บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑบ          ณ  /  /   ณ                                                  บฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function COTIniciar( _aDados, oProcess )
   Local _aArea    := GetArea()
   Local _aArSc8    := SC8->(GetArea())
   Local aAreaSA2    :=  SA2->(GetArea())
   Local _nLinha    := 0
   Local _xFornece  := ""
   Local cIp         := "http://" + Alltrim(GetMV("MV_SIPEXT")) + ":" //"http://192.168.90.250:"
   Local nPorta    := 8091
   Local cQry := ""
   Local cNomeEmp := Alltrim(SM0->M0_NOMECOM)
   Local cEndEmp :=  Alltrim(SM0->M0_ENDCOB) + " - " +Alltrim(SM0->M0_CIDCOB) +"/"+ Alltrim(SM0->M0_ESTCOB)
   Local cEmp := "emp" + SM0->M0_CODIGO
   Local cCNPJEmp := Transform( Alltrim(SM0->M0_CGC) , "@R 99.999.999/9999-99")
   Local cIEEmp := Alltrim(SM0->M0_INSC)
   Local cTelEmp  := Alltrim(SM0->M0_TEL)
   Local cCondPg
   Local cC8Num
   Local cC8Forn
   Local lCabec
   //Ajusta 'nPorta' conforme ambiente - Dario Jr em 14/01/2022
   nPorta   := IIf(cIp="http://workflow.ddns.com.br:","8091","8099")
   // Logo da empresa a ser preenchida no htm da cota็ใo
   URLLogo := ""
   cWid := ""
   cHei := ""
   DbSelectArea("SA2")
   SA2->(DbSetOrder(1))
   dbSelectArea("SY1")
   SY1->(DbSetOrder(3)) // Y1_USER
   If SubStr(SM0->M0_CODFIL,1,2) == "01" // Stadtbus
      cURLLogo := "http://imagizer.imageshack.us/a/img924/56/eOEavi.png"
      cWid := "200"
      cHei := "60"
   EndIf
   If SubStr(SM0->M0_CODFIL,1,2) == "02" // Conesul
      cURLLogo := "http://imagizer.imageshack.us/a/img923/8764/6gqtrj.png"
      cWid := "200"
      cHei := "48"
   EndIf
   If SubStr(SM0->M0_CODFIL,1,2) == "03" // Sevilha
      cURLLogo := "http://imagizer.imageshack.us/a/img923/4237/k4dDFj.png"
      cWid := "200"
      cHei := "64"
   EndIf
   For _nLinha := 1 to Len( _aDados )
      _xFornece := ""
      cC8Num := _aDados[_nLinha]
      DbSelectArea("SC8")
      SC8->(dbSetOrder(1))
      // Pega todos os fornecedores da cotacao
      cQry := " SELECT DISTINCT(C8_FORNECE) AS C8_FORNECE, C8_LOJA, C8_COND "
      cQry += " FROM " + RetSQLName("SC8")+ " SC8 "
      cQry += " WHERE SC8.D_E_L_E_T_ = '' "
      cQry += " AND C8_FILIAL = '"+ xFilial("SC8") +"' "
      cQry += " AND C8_NUM = '"+ cC8Num +"' "
      cQry += " AND C8_NUMPED = '' "
      cQry += " ORDER BY C8_FORNECE, C8_LOJA "
      TCQUERY cQry NEW ALIAS "TRBF"
      dbSelectArea("TRBF")
      If ! TRBF->(EOF())
         // Tela para informar a condi็ใo de pagamento
         cCondPg := RetCondPg()
      EndIf
      TRBF->(dbGoTop())
      While ! TRBF->(EOF())
         // Busco os itens cada cotacao e manda o e-mail
         cC8Forn := TRBF->C8_FORNECE
         cC8Loja := TRBF->C8_LOJA
         // Chama a tela para a selecao do contato
         aRetTela  := _TlForn( cC8Forn + cC8Loja, cC8Num )
         _cMailCot := ""
         cQry := " SELECT * "
         cQry += " FROM " + RetSQLName("SC8")+ " SC8 "
         cQry += " WHERE SC8.D_E_L_E_T_ = '' "
         cQry += " AND C8_FILIAL = '"+ xFilial("SC8") +"' "
         cQry += " AND C8_NUM = '"+ cC8Num +"' "
         cQry += " AND C8_FORNECE = '"+ cC8Forn +"' "
         cQry += " AND C8_LOJA = '"+ cC8Loja +"' "
         cQry += " ORDER BY C8_ITEM "
         TCQUERY cQry NEW ALIAS "TRBC"
         dbSelectArea("TRBC")
         lCabec := .F.
         While ! TRBC->(EOF())
            // Posiciona no Item da cota็ใo para atualizar os campos
            SC8->(dbSeek(xFilial("SC8")+ TRBC->(C8_NUM + C8_FORNECE + C8_LOJA + C8_ITEM + C8_NUMPRO)))
            // Atualiza nome do fornecedor na SC8 - Adicionado por Nํcolas V.Chinellato 28/04/16 (TRS) -- VERIFICAR CAMPO DO FORNECEDOR
            SA2->(MsSeek( xFilial("SA2") + SC8->(C8_FORNECE + C8_LOJA) ))
            If RecLock("SC8",.F.)
               If aRetTela[1,1] // Se confirmou o envio
                  _cMailCot := aRetTela[1,2]
                  SC8->C8_MAILCOT := _cMailCot
               EndIf
               //If Empty(SC8->C8_COND)
               SC8->C8_COND    := SubStr(cCondPg,1,3)
               //EndIf
               SC8->C8_ZNOMEF := SA2->A2_NOME
               MsUnlock()
            EndIf
            If aRetTela[1,1] // Se confirmou o envio
               If ! lCabec
                  lCabec := .T.
                  // -- Monta cabe็alho do email
                  oProcess := TWFProcess():New( "COTACAO", "COTACAO DE COMPRAS" )
                  oProcess:NewTask( "COTACAO DE COMPRAS", "\workflow\htm\GERACOT.HTM" )
                  oProcess:bReturn := "U_MT131WF(1)"
                  oProcess:bTimeOut := {{"U_MT131WF(2)",30, 0, 5 }}
                  oProcess:cSubject := "Cotacao de Pre็os: " + AllTrim(cC8Num) + " - " + AllTrim(SM0->M0_FILIAL)
                  oHTML := oProcess:oHTML
                  oHtml:ValByName( "cURLLogo"    , cURLLogo )
                  oHtml:ValByName( "cWid"        , cWid )
                  oHtml:ValByName( "cHei"        , cHei )
                  oHtml:ValByName( "cNomeEmp"    , cNomeEmp )
                  oHtml:ValByName( "cEndEmp"     , cEndEmp )
                  oHtml:ValByName( "cCNPJEmp"    , cCNPJEmp )
                  oHtml:ValByName( "cIEEmp"      , cIEEmp )
                  oHtml:ValByName( "cTelEmp"     , cTelEmp )
                  oHtml:ValByName( "xCotacao"    , cC8Num )
                  //oHtml:ValByName( "Solicitante" , Alltrim(UsrFullName(__CUSERID)) )
                  // Preenche Email e telefone do comprador buscando da SY1 - Cadastro de Compradores
                  //MemoWrite("C:\temp\SY1.txt",SubStr(xFilial("SY1"),1,4) + '  ' + __CUSERID)
                  If SY1->(dbSeek("0101  "+ __CUSERID))
                     oHtml:ValByName( "Solicitante" , Alltrim(UsrFullName(__CUSERID))+" | " + Alltrim(SY1->Y1_EMAIL)+" | " + Alltrim(SY1->Y1_TEL) )
                     //oHtml:ValByName( "MailSolic" , Alltrim(SY1->Y1_EMAIL))
                     //oHtml:ValByName( "FoneSolic" , Alltrim(SY1->Y1_TEL  ))
                  Else
                     oHtml:ValByName( "Solicitante" , Alltrim(UsrFullName(__CUSERID)) )
                     //oHtml:ValByName( "MailSolic" , "-" )
                     //oHtml:ValByName( "FoneSolic" , "-" )
                  EndIf
                  oHtml:ValByName( "emissao"     , DTOC(DATE()))
                  oHtml:ValByName( "cd_pgto1"    , cCondPg )
                  oHtml:ValByName( "DtRet"       , DTOC(SC8->C8_VALIDA))
                  oHtml:ValByName( "Forn"        , SC8->C8_FORNECE )
                  oHtml:ValByName( "FornLoja"    , SC8->C8_LOJA)
                  oHtml:ValByName( "NomeFor"     , SA2->A2_NOME)
               EndIf
               // -- Itens do email
               AAdd( (oHtml:ValByName( "t1.fam" )), SubStr(SC8->C8_PRODUTO,5,5) )  // Familia do produto
               AAdd( (oHtml:ValByName( "t1.1" )), SC8->C8_ITEM )
               AAdd( (oHtml:ValByName( "t1.2" )), AllTrim(SC8->C8_PRODUTO) )
               AAdd( (oHtml:ValByName( "t1.pfor" )), AllTrim(SC8->C8_SPRDFOR) )// Cod Prod. fornecedor - C8_SPRDFOR
               AAdd( (oHtml:ValByName( "t1.marfab" )), AllTrim(SC8->C8_SMARCAF ) )
               AAdd( (oHtml:ValByName( "t1.codfab" )), AllTrim(SC8->C8_SCODIGF ) )
               AAdd( (oHtml:ValByName( "t1.3" )), Alltrim(FBUSCACPO("SB1",1,XFILIAL("SB1")+SC8->C8_PRODUTO,"B1_DESC")) )
               AAdd( (oHtml:ValByName( "t1.4" )),  SC8->C8_UM )
               AAdd( (oHtml:ValByName( "t1.5" )), AllTrim(TRANSFORM(SC8->C8_QUANT,"@E 9,999,999.99")) )
               AAdd( (oHtml:ValByName( "t1.preco" )), '' )
               AAdd( (oHtml:ValByName( "t1.prazo" )), '' )
               AAdd( (oHtml:ValByName( "t1.obs")),  '')
            EndIf
            TRBC->(dbSkip())
         EndDo
         TRBC->(dbCloseArea())
         If aRetTela[1,1] // Se confirmou o envio
            // Faz o envio do com o link
            oProcess:cTo := "wf\cotacao"
            cMailID := oProcess:Start()
            //-- ENVIO PARA USUARIO
            cHtml := "\workflow\htm\WFLINK.htm"
            oProcess:NewTask( "Cota็ใo de Compras", cHtml )
            oProcess:cSubject := "Cotacao de Pre็os: " + AllTrim(cC8Num) + " - " + AllTrim(SM0->M0_FILIAL)
            // Logo empresa
            oProcess:ohtml:ValByName( "cURLLogo",cURLLogo )
            oProcess:ohtml:ValByName( "cWid", cWid )
            oProcess:ohtml:ValByName( "cHei", cHei )
            oProcess:ohtml:ValByName( "referente","Cota็ใo de Pre็os." )
            oProcess:ohtml:ValByName( "cNomeEmp", cNomeEmp )
            oProcess:ohtml:ValByName( "cEndEmp" , cEndEmp )
            oProcess:ohtml:ValByName( "cCNPJEmp" , cCNPJEmp )
            oProcess:ohtml:ValByName( "cIEEmp" , cIEEmp )
            oProcess:ohtml:ValByName( "cTelEmp" , cTelEmp )
            oProcess:oHTML:ValByName( "proc_link", cIp + cValToChar( nPorta ) + "/wf/messenger/"+cEmp+"/wf/cotacao/" + cMailID + ".htm" )
            oProcess:cTo := _cMailCot
            oProcess:Start()
         EndIf
         TRBF->(dbSkip())
      EndDo
      TRBF->(dbCloseArea())
   Next
   RestArea(_aArSc8 )
   RestArea(aAreaSA2)
   RestArea(_aArea  )
Return
Static Function RetCondPg()
   Local cQry
   Local aItems := {}
   cQry := " SELECT E4_CODIGO, E4_DESCRI "
   cQry += " FROM " + RetSQLName("SE4") + " SE4 "
   cQry += " WHERE SE4.D_E_L_E_T_ = '' "
   cQry += " AND E4_FILIAL = '" + xFilial("SE4") + "'"
   cQry += " AND E4_WFCOTCP = 'T'"
   cQry += " ORDER BY E4_CODIGO "
   TCQUERY cQry NEW ALIAS "TRBC"
   dbSelectArea("TRBC")
   While ! TRBC->(EOF())
      aAdd(aItems, Alltrim(TRBC->E4_CODIGO) + " - " + Alltrim( TRBC->E4_DESCRI))
      TRBC->(dbSkip())
   EndDo
   TRBC->(dbCloseArea())
   // Monta tela
   DEFINE MSDIALOG _oDlg TITLE "Condi็ใo de pagamneto" STYLE DS_MODALFRAME FROM 000,000 TO 180,550 PIXEL
   nLin := 11
   @ nLin,010 Say "Informe a condi็ใo de pagamento para a cota็ใo " + Alltrim(SC8->C8_NUM) + "." Size 280,008 PIXEL OF _oDlg
   nLin += 20
   cCombo1:= aItems[1]
   oCombo1 := TComboBox():New(nLin,010,{|u|if(PCount()>0,cCombo1:=u,cCombo1)},aItems,120,20,_oDlg,,{|| },,,,.T.,,,,,,,,,'cCombo1')
   nLin += 22
   @ nlin,200 Button "Confirmar" Size 047,014 PIXEL OF _oDlg Action ( lOk := .T. , _oDlg:End() )
   ACTIVATE MSDIALOG _oDlg CENTERED
Return cCombo1
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
//ฑฑบPrograma  ณCOTTIMEOUT บ Autor ณ Bruno Silva        บ Data ณ  16/11/15  บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบUnidade  TRS         บ Contato ณ bruno.fernando@totvs.com.br        บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบDescricao ณQuando acontece time out encerra o processo                 บฑฑ
//ฑฑ?                                                                    บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบUso       ณ Especifico para Stadtbus                                   บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑบAnalista  ณ Data    ณManutencao Efetuada                               บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑบ          ณ  /  /   ณ                                                  บฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function COTTimeOut( oProcess )
   oProcess:Finish()  //Finalizo o Processo
Return
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
//ฑฑบPrograma  ณCOTRETORNO บ Autor ณ Bruno Silva        บ Data ณ  16/11/15  บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบUnidade  TRS         บ Contato ณ bruno.fernando@totvs.com.br        บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบDescricao ณProcesso de retorno da cota็ใo                              บฑฑ
//ฑฑ?                                                                    บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบUso       ณ Especifico para Stadtbus                                   บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑบAnalista  ณ Data    ณManutencao Efetuada                               บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑบ          ณ  /  /   ณ                                                  บฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function COTRetorno( oProcess )
   Local _cCotacao := oProcess:oHtml:RetByName('xCotacao')
   Local _cFornece := oProcess:oHtml:RetByName('Forn')
   Local _cLoja  := oProcess:oHtml:RetByName('FornLoja')
   //Local _cCondicao := oProcess:oHtml:RetByName('Cd_pgto')
   Local _cFilial := oProcess:oHtml:RetByName('WFFILIAL')
   Local _aItens  := oProcess:oHtml:RetByName('T1.1')
   Local _aPrdFor    := oProcess:oHtml:RetByName('T1.pfor')
   Local _aMarFor    := oProcess:oHtml:RetByName('t1.marfab')
   Local _aCodFor    := oProcess:oHtml:RetByName('t1.codfab')
   Local _aPrecos    := oProcess:oHtml:RetByName('T1.preco')
   Local _aEntrega := oProcess:oHtml:RetByName('T1.prazo')
   Local _aObserv    := oProcess:oHtml:RetByName('T1.obs')
   Local _Solict := oProcess:oHtml:RetByName('Solicitante') //!Solicitante!
   Local _DtRet := oProcess:oHtml:RetByName('DtRet') //!DtRet!
   Local _Cd_Pgto1 := oProcess:oHtml:RetByName('cd_pgto1') //!cd_pgto1!
   Local _aArea     := GetArea()
   Local _aArSc8     := SC8 -> ( GetArea() )
   Local _nLinha     := 1
   Local  _dData       := ddatabase
   Local  _nValPrc     := 0
   Local  nPrzDias     := 0
   Local lZerado := .F.
   ConOut('-------Executando Retorno de Cota็ใo de Compra "'+_cFilial+" - "+_cCotacao+'" do Fornecedor "'+_cFornece+"/"+_cLoja+'"...')
   For _nLinha := 1 to Len( _aItens )
      DbSelectArea("SC8")
      DbSetOrder(1)
      SC8->(DbSeek(xFilial("SC8")+_cCotacao+_cFornece+_cLoja+_aItens[_nLinha],.T.))
      Do While !Eof() .And. SC8->C8_NUM == _cCotacao .And. SC8->C8_FORNECE == _cFornece ;
         .And. SC8->C8_LOJA == _cLoja .And. SC8->C8_ITEM == _aItens[_nLinha]
         RecLock("SC8",.F.)
         SC8->C8_MOEDA   := 1
         //SC8->C8_COND    := SubStr(_Cd_Pgto1,1,3)
         _cData := ""
         //Tratamento para formato de data: Chrome retorna: 'yyyy-mm-dd', IE: 'dd/mm/yyyy'
         If SubStr(_aEntrega[_nLinha],5,1) == "-" // Chrome
            _cData := _aEntrega[_nLinha]
            _cData := SubStr(_cData,9,2) + "/" + SubStr(_cData,6,2) + "/" + SubStr(_cData,1,4)
         Else // IE
            _cData := _aEntrega[_nLinha]
         EndIf
         _dData          := ctod(_cData)
         //Conout("------Data: " + _cData) //chrome retorno: yyyy-mm-dd, ie: 26/09/2015
         Conout("------C8-PRAZO: " + _aEntrega[_nLinha])
         // Alterado 24/09/2015 - O retorno  do campo prazo sera em dias
         nPrzDias := Val(_aEntrega[_nLinha]) //Val(StrTran(AllTrim(_aEntrega[_nLinha]), ',', '.'))
         SC8->C8_PRAZO   := nPrzDias  //  _dData - ddatabase
         _nValPrc        := Val(StrTran(AllTrim(_aPrecos[_nLinha]), ',', '.')) // Substitui ',' por '.' para conversao correta com VAL()
         // Verifica se a cota็ใo foi respondida zerada, caso sim, preenche com 0,01
         // apenas para que a legenda da cotacao fique como respondida
         lZerado := .F.
         If _nValPrc == 0
            _nValPrc := 0.01
            lZerado := .T.
         EndIf
         SC8->C8_DATPRF  := _dData
         SC8->C8_SOBSWF  := _aObserv[_nLinha]// + IIF( lZerado ," (COTACAO ZERADA)", "")
         SC8->C8_OBS     := Alltrim(SC8->C8_OBS) + IIF( lZerado ," (COTACAO ZERADA)", "")
         SC8->C8_PRECO   := _nValPrc
         SC8->C8_TOTAL   := _nValPrc * SC8->C8_QUANT
         //
         sc8->c8_origem  := IF(IsInCallStack("MT131WF"),"MT131WF","MT130WF") // MACHADO LEEF 09/03/20
         //
         If Len(_aPrdFor) >= _nLinha
            SC8->C8_SPRDFOR := _aPrdFor[_nLinha]
         EndIf
         If Len(_aMarFor) >= _nLinha
            SC8->C8_SMARCAF  := _aMarFor[_nLinha]
         EndIf
         If Len(_aCodFor) >= _nLinha
            SC8->C8_SCODIGF  := _aCodFor[_nLinha]
         EndIf
         MsUnlock("SC8")
         SC8->(DbSkip())
      EndDo
   Next
   ConOut('Atualizada Cota็ใo de Compra "'+_cCotacao+'" do Fornecedor "'+_cFornece+"/"+_cLoja+'".')
   U_COTNotificar(_cFilial, _cCotacao, _cFornece, _cLoja, _Solict, _DtRet, _Cd_Pgto1)
   RestArea( _aArSc8 )
   RestArea( _aArea )
Return
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
//ฑฑบPrograma  ณCOTNOTIFICAR บ Autor ณ Bruno Silva        บ Data ณ  16/11/15บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบUnidade  TRS         บ Contato ณ bruno.fernando@totvs.com.br        บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบDescricao ณProcesso de notifica็ใo do retorno da cota็ใo               บฑฑ
//ฑฑ?                                                                    บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบUso       ณ Especifico para Stadtbus                                   บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑบAnalista  ณ Data    ณManutencao Efetuada                               บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑบ          ณ  /  /   ณ                                                  บฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function COTNotificar(_cFilial, _cCotacao, _cFornece, _cLoja, _Solict, _DtRet, _Cd_Pgto1)  //notifica็ใo do retorno da cota็ใo
   Local oProcess
   Local _aArea := GetArea()
   Local _bIniProc := .f.
   Local cNomeEmp
   Local cEndEmp
   Local cCNPJEmp
   Local cIEEmp
   Local cTelEmp
   Local cMailCot := ""
   Conout("Inicio processo de notifica็ใo da cotacao :"+ _cCotacao )
   cNomeEmp := Alltrim(Posicione("SM0",1,"01"+_cFilial,"M0_NOMECOM"))
   cEndEmp  := Alltrim(Posicione("SM0",1,"01"+_cFilial,"M0_ENDCOB")) + " - " + Alltrim(Posicione("SM0",1,"01"+_cFilial,"M0_CIDCOB")) +"/"+ Alltrim(Posicione("SM0",1,"01"+_cFilial,"M0_ESTCOB"))
   cCNPJEmp := Transform(Alltrim(Posicione("SM0",1,"01"+_cFilial,"M0_CGC")) , "@R 99.999.999/9999-99")
   cIEEmp   := Alltrim(Posicione("SM0",1,"01"+_cFilial,"M0_INSC"))
   cTelEmp  := Alltrim(Posicione("SM0",1,"01"+_cFilial,"M0_TEL"))
   // Logo da empresa a ser preenchida no htm da cota็ใo
   URLLogo := "http://imagizer.imageshack.us/a/img924/56/eOEavi.png"
   cWid := "201"
   cHei := "60"
   //"http://imagizer.imageshack.us/a/img924/56/eOEavi.png"   ST
   //"http://imagizer.imageshack.us/a/img923/8764/6gqtrj.png" COnesul
   //"http://imagizer.imageshack.us/a/img923/4237/k4dDFj.png" SEV
   //If SubStr(SM0->M0_CODFIL,1,2) == "01" // Stadtbus
   If SubStr(_cFilial,1,2) == "01" // Stadtbus
      cURLLogo := "http://imagizer.imageshack.us/a/img924/56/eOEavi.png"
      cWid := "201"
      cHei := "60"
   EndIf
   If SubStr(_cFilial,1,2) == "02" // Conesul
      cURLLogo := "http://imagizer.imageshack.us/a/img923/8764/6gqtrj.png"
      cWid := "200"
      cHei := "48"
   EndIf
   If SubStr(_cFilial,1,2) == "03" // Sevilha
      cURLLogo := "http://imagizer.imageshack.us/a/img923/4237/k4dDFj.png"
      cWid := "200"
      cHei := "64"
   EndIf
   dbSelectArea("SC8")
   SC8->(dbSetOrder(1))
   SC8->(dbSeek(_cFilial+_cCotacao+_cFornece+_cLoja, .T.))
   Do While !SC8->(Eof()) .And. SC8->C8_NUM == _cCotacao .And. SC8->C8_FORNECE == _cFornece .And. SC8->C8_LOJA == _cLoja
      If !_bIniProc
         _bIniProc := .t.
         cMailCot := Alltrim(SC8->C8_MAILCOT)
         oProcess := TWFProcess():New( "COTNOT", "NOTIFICACAO DE COTACAO" )
         oProcess:NewTask( "COTACAO DE COMPRAS", "\workflow\Htm\COTNOT.HTM" )
         //oProcess:NewTask( "COTACAO DE COMPRAS", "\workflow\Htm\COTNOT.HTM" )
         oProcess:cSubject := "Notificacao de Entrega de Cotacao de Compras "+_cCotacao+" - " + Alltrim(Posicione("SM0",1,"01"+_cFilial,"M0_FILIAL"))//Alltrim(SM0->M0_FILIAL)
         oHTML :=oProcess:oHTML
         oHtml:ValByName( "cURLLogo" , cURLLogo )
         oHtml:ValByName( "cWid"     , cWid )
         oHtml:ValByName( "cHei"     , cHei )
         oHtml:ValByName( "cNomeEmp", cNomeEmp )
         oHtml:ValByName( "cEndEmp" , cEndEmp )
         oHtml:ValByName( "xCotacao"  , _cCotacao )
         oHtml:ValByName( "emissao"   , DTOC(DATE()) )
         oHtml:ValByName( "cNomeEmp", cNomeEmp )
         oHtml:ValByName( "cEndEmp" , cEndEmp )
         oProcess:ohtml:ValByName( "cCNPJEmp" , cCNPJEmp )
         oProcess:ohtml:ValByName( "cIEEmp" , cIEEmp )
         oProcess:ohtml:ValByName( "cTelEmp" , cTelEmp )
         //DADOS DO FORNECEDOR
         dbSelectArea("SA2")
         SA2->(dbSetOrder(1))
         SA2->(dbSeek( xFilial("SA2")+_cFornece+_cLoja ))
         If Found()
            oHtml:ValByName( "Forn",  _cFornece )
            oHtml:ValByName( "FornLoja", _cLoja)
            oHtml:ValByName( "Nome",   SA2->A2_NOME)
         Endif
         oHtml:ValByName( "Solicitante",  _Solict)
         oHtml:ValByName( "cd_pgto1",  _Cd_Pgto1)
         oHtml:ValByName( "DtRet",   _DtRet)
         Conout( "Enviando Notifica็ใo de Cota็ใo de Compras: " + _cCotacao + "... " )
      Endif
      AAdd( (oHtml:ValByName( "t1.1" )),  SC8->C8_ITEM )
      AAdd( (oHtml:ValByName( "t1.2" )),  AllTrim(SC8->C8_PRODUTO) )
      AAdd( (oHtml:ValByName( "t1.pfor" )), AllTrim(SC8->C8_SPRDFOR) )
      AAdd( (oHtml:ValByName( "t1.marfab" )), AllTrim(SC8->C8_SMARCAF) )
      AAdd( (oHtml:ValByName( "t1.codfab" )), AllTrim(SC8->C8_SCODIGF) )
      AAdd( (oHtml:ValByName( "t1.3" )),  Alltrim(FBUSCACPO("SB1",1,XFILIAL("SB1")+SC8->C8_PRODUTO,"B1_DESC")) )
      AAdd( (oHtml:ValByName( "t1.4" )),   SC8->C8_UM )
      AAdd( (oHtml:ValByName( "t1.5" )),  AllTrim(TRANSFORM(SC8->C8_QUANT,"@E 999,999.9999")) )
      AAdd( (oHtml:ValByName( "t1.preco" )), AllTrim(TRANSFORM(SC8->C8_PRECO,"@E 999,999.9999")) )
      AAdd( (oHtml:ValByName( "t1.prazo" )), cValToChar(SC8->C8_PRAZO)+" Dias" )
      AAdd( (oHtml:ValByName( "t1.obs")),  AllTrim(SC8->C8_SOBSWF))
      SC8->(dbSkip())
   EndDo
   If _bIniProc
      oProcess:cTo := Alltrim(GETMV("ML_COMMAIL")) +';' + Alltrim(cMailCot)
      oProcess:Start()
      OProcess:Free()
      oProcess:Finish()
      Conout( "Fim: Notifica็ใo de Cota็ใo de Compras: " + _cCotacao + ". Enviado retorno para: "+ Alltrim(GETMV("ML_COMMAIL")) +';' + Alltrim(cMailCot) )
   Endif
   RestArea( _aArea )
Return
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
//ฑฑบPrograma  ณ_TLFORN บ Autor ณ Bruno Silva        บ Data ณ  16/11/15     บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบUnidade  TRS         บ Contato ณ bruno.fernando@totvs.com.br        บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบDescricao ณGera tela para preenchimento do e-mail do fornecedor        บฑฑ
//ฑฑ?                                                                    บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบUso       ณ Especifico para Stadtbus                                   บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑบAnalista  ณ Data    ณManutencao Efetuada                               บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑบ          ณ  /  /   ณ                                                  บฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function _TlForn( _cFornece, _cCotacao )  //Gera tela para preenchimento do e-mail do fornecedor
   Local aCampos := {}
   Local aCpos := {}
   Local lEmpty := .F.
   Local cTitulo := "Envio de e-mail - Cota็ใo de compras"
   Local aTam
   Private aEmails := {}
   Private _cMark  := GetMark()
   Private cCadastro  := "Cota็ใo de Compras Nro: " + _cCotacao + " | Fornecedor: " + _cFornece +" "+ Alltrim(Posicione("SA2",1,xFilial("SA2") + _cFornece,"A2_NOME" ))
   Private aRotina  := aRotina   := { { "Enviar E-mail",   "U_COMPINI", 0, 4},;
   { "Desm. Todos",   "U_COMdesmk()", 0, 4},;         //desmarca todos os registros marcados do TRB
   { "Marcar Todos",   "U_COMmkall()", 0, 1}}    //marcar todos os registros do TRB
   //Monta Markbrow com os contatos da tabela AC8
   // Arquivo de trabalho
   AADD(aCampos,{"OK", "C", 02, 0}) // CAMPO DE SELEวรO
   aTam := TamSX3 ("U5_CONTAT")
   AADD(aCampos,{"NOME", aTam[3],aTam[1],aTam[2]})
   aTam := TamSX3 ("U5_EMAIL")
   AADD(aCampos,{"EMAIL",  aTam[3],aTam[1],aTam[2]})
   cNomeArq   := CriaTrab(aCampos)
   cIndOrdPag := CriaTrab(Nil,.F.)
   If Select("CTRB") <> 0
      DbSelectArea("CTRB")
      CTRB->(DbCloseArea())
   EndIf
   dbUseArea( .T., __cRDDNTTS, cNomeArq,"CTRB", .t., .F. )
   IndRegua("CTRB",cNomeArq,"NOME+EMAIL",,,OemToAnsi("Selecionando Registros...")) // อndice
   // Campos
   dbSelectArea("SX3")
   _nOrdem := IndexOrd()
   SX3->(dbSetOrder(2))
   AADD(aCpos,{"OK",""," "})
   SX3->(DbSeek("U5_CONTAT"))
   AADD(aCpos,{"NOME","",X3Titulo(),SX3->X3_PICTURE})
   SX3->(DbSeek("U5_EMAIL"))
   AADD(aCpos,{"EMAIL","",X3Titulo(),SX3->X3_PICTURE})
   dbSelectArea("SA2")
   SA2->(dbSetOrder(1))
   dbSelectArea("AC8")
   AC8->(dbSetOrder(2))
   If SA2->(dbSeek(xFilial("SA2")+ _cFornece ))
      If AC8->(dbSeek(xFilial("AC8") + "SA2" + xFilial("SA2") + _cFornece ))
         //MemoWrite("C:\temp\AC8Seek.txt",xFilial("AC8") + "SA2" + xFilial("SA2") + Alltrim(_cFornece) +"=="+ AC8->(AC8_FILIAL + AC8_ENTIDA + AC8_FILENT + Alltrim(AC8_CODENT)))
         While !AC8->(Eof()) .and. xFilial("AC8") + "SA2" + xFilial("SA2") + Alltrim(_cFornece) == AC8->(AC8_FILIAL + AC8_ENTIDA + AC8_FILENT + Alltrim(AC8_CODENT))
            cNomeCon := Alltrim(Posicione("SU5",1,xFilial("SU5") + AC8->AC8_CODCON, "U5_CONTAT"))
            cMailCon := Alltrim(Posicione("SU5",1,xFilial("SU5") + AC8->AC8_CODCON, "U5_EMAIL"))
            lEmpty := .T.
            RecLock("CTRB",.T.)
            Replace CTRB->OK     With "" // _cMark //""
            Replace CTRB->NOME   With cNomeCon
            Replace CTRB->EMAIL  With cMailCon
            MsUnLock()
            AC8->(dbSkip())
         EndDo
      EndIf
   EndIf
   // Gera tela
   If lEmpty
      MarkBrow("CTRB","OK",,aCpos,, _cMark,"",,,,"U_COMMark()",,,,/*aCores*/,,,,.F.)
   Else
      MsgAlert("Nใo hแ contatos cadastrados para o fornecedor " + Alltrim(_cFornece) + ", verifique o seu cadastro.",cTitulo  )
   EndIf
   ///*
   //DEFINE MSDIALOG _oDlg TITLE "Cota็ใo Nฐ: " + _cCotacao FROM 258,420 TO 440,893 PIXEL
   //@ 008,010 Say "Fornecedor: "              Size 053,008 PIXEL OF _oDlg
   //@ 008,065 Say _cNome FONT _oFont12N COLOR CLR_HRED PIXEL OF _oDlg
   //@ 020,010 Say "E-mail do Fornecedor:"           Size 053,008 PIXEL OF _oDlg
   //@ 020,065 MsGet oEdit1 Var cEdit1         Size 150,009 PIXEL OF _oDlg
   //@ 032,010 Say "Enviar C๓pia para:"              Size 053,008 PIXEL OF _oDlg
   //@ 032,065 MsGet oEdit2 Var cEdit2       Size 150,009 PIXEL OF _oDlg
   ////@ 045,010 Say "Mensagem Para Cabe็alho: "       Size 053,008 PIXEL OF _oDlg
   ////@ 045,065 GET oMemo1 Var cMemo MEMO             Size 150,029 PIXEL OF _oDlg
   //@ 076,131 Button "Enviar"                       Size 037,012 PIXEL OF _oDlg Action ( aadd( _aDados, { .t., cEdit1, cEdit2, cMemo } ) , _oDlg:End() )
   //@ 076,178 Button "Cancelar"                     Size 037,012 PIXEL OF _oDlg Action ( aadd( _aDados, { .f., "", "", "" } ) , _oDlg:End() )
   //ACTIVATE MSDIALOG _oDlg CENTERED
   //*/
   If Len(aEmails) = 0
      aadd( aEmails, { .f., "", ""} )
   Endif
   If lEmpty
      CloseBrowse()
   EndIf
Return aEmails
User function COMPINI()
   MsAguarde( { || u_COMProc()})
return
User Function COMProc()
   Local cEmails := ""
   dbSelectArea("CTRB")
   CTRB->(DbGotop())
   While CTRB->(!Eof())
      If !Empty(CTRB->OK)
         cEmails += Alltrim(CTRB->EMAIL) + ";"
      EndIf
      CTRB->(dbSkip())
   Enddo
   If ! Empty(cEmails)
      aAdd( aEmails, { .T., cEmails, ""} )
      // Limpa os arquivos de trabalho
      CTRB->(dbGoTop())
      While CTRB->(!EoF())
         RecLock("CTRB", .F.)
         CTRB->(DbDelete())
         MsUnlock()
         CTRB->(dbSkip())
      Enddo
   EndIf
   CloseBrowse()
Return

User Function ComMark() //  Marca/Desmarca
   Local oMark := GetMarkBrow()
   Local nPos := oMark:oBrowse:At()
   U_Comdesmk()
   oMark:oBrowse:Goto(nPos,.T.)
   RecLock( "CTRB", .F. )
   Replace CTRB->OK With _cMark
   MsUnLock()
Return

User Function Commkall()  // Marca todos Markbrow
   DbSelectArea("CTRB")
   CTRB->(dbGotop())
   While CTRB->(!Eof())
      IF RecLock( "CTRB", .F. )
         CTRB->OK := _cMark
         MsUnLock()
      EndIf
      CTRB->(dbSkip())
   Enddo
   MarkBRefresh()      // for็a o posicionamento do browse no primeiro registro
Return

User Function Comdesmk() // Desmarca todos Markbrow
   Local oMark := GetMarkBrow()
   dbSelectArea("CTRB")
   CTRB->(DbGotop())
   While CTRB->(!Eof())
      IF RecLock( "CTRB", .F. )
         CTRB->OK := Space(2)
         MsUnLock()
      EndIf
      CTRB->(dbSkip())
   Enddo
   MarkBRefresh( ) // for็a o posicionamento do browse no primeiro registro
   oMark:oBrowse:Gotop()
Return
