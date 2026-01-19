//{IX} ================================================================================
//{IX} 000048 = User Function MT130WF( nOpcao, oProcess )
//{IX} 000078 = Static Function AtuUrge(aNumCot)
//{IX} 000311 = Static Function RetCondPg()
//{IX} 000604 = Static Function _TlForn( _cFornece, _cCotacao )
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"                       //  fonte de MT130WF.PRW;02/05/2018;18:57:23 mantido para compatibilidade com workflow
#INCLUDE "TOPCONN.CH"                        //  machado - leef - 09/03/2020
//
//As seguintes fun็๕es dese fonte foram mantidas apenas no fonte MT131WF.PRW
//Duplicated function U_COMDESMK (found in MT131WF.PRW)  [Projeto: STADT]
//Duplicated function U_COMMARK (found in MT131WF.PRW) 
//Duplicated function U_COMMKALL (found in MT131WF.PRW) 
//Duplicated function U_COMPINI (found in MT131WF.PRW) 
//Duplicated function U_COMPROC (found in MT131WF.PRW) 
//Duplicated function U_COTINICIAR (found in MT131WF.PRW) 
//Duplicated function U_COTNOTIFICAR (found in MT131WF.PRW) 
//Duplicated function U_COTRETORNO (found in MT131WF.PRW) 
//Duplicated function U_COTTIMEOUT (found in MT131WF.PRW) 
//
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
//ฑฑบPrograma  ณMT130WF บ Autor ณ Bruno Silva        บ Data ณ  16/11/15     บฑฑ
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
//ฑฑบ          ณ  /  /   ณ                                                  บฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
///*/{Protheus.doc} MT130WF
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
User Function MT130WF( nOpcao, oProcess )
   Local aArea := GetArea()
   Local aSend := {}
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
         //U_COTIniciar( aSend, oProcess )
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
   Local cNumCot
   SC8->(dbSetOrder(1))
   SC1->(dbSetOrder(1))
   For nI := 1 to Len(aNumCot)
      cNumCot := aNumCot[nI]
      //ALert(cNumCot)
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
Static Function RetCondPg()
   Local cCondPg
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
   While ! TRBC->(EOF()) //For i := 1 To Len(aCondPg)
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
//Static Function _TlForn( _cNome, _cCotacao, cEdit1, cEdit2, cMemo )
Static Function _TlForn( _cFornece, _cCotacao )
   Local cMailCom
   Local cNomeCom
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
   //U_showarray(aEmails)
Return aEmails