//{IX} ================================================================================
//{IX} 000017 = User Function FB106FAT()  // 21/12/21
//{IX} 000032 = User Function FA106FAT()
//{IX} 000050 = User Function fManutec(nRotina, cIntegracao)
//{IX} 000252 = Static Function fCadCPS(nFunc, cIntegracao)
//{IX} 000330 = User Function fValdGet(nOpc, cIntegracao)
//{IX} 000370 = User Function fValdChav()
//{IX} 000393 = User Function fValBran()
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
//*******************************************
//±±³Programa  ³ FB106FAT ³ Autor ³ Maurício C.Dani             ³ Data ³ 20/05/15  ³±±
//±±³Unidade   ³ TRS              ³Contato ³  mauricio.dani@totvs.com.br           ³±±
//±±³Descricao ³ Tela de Manutenção de registros Bionexo.                          ³±±
//±±³          ³ Classe/Sub-CLasse/Cliente/Loja                                    ³±±
User Function FB106FAT()  // 21/12/21
   // bionexo
   Local aHeadMbrowse := {}
   Private aRotina    := {}
   Private aHeader    := {}
   Private aCols      := {}
   aSize := MSADVSIZE()
   AAdd( aRotina, { "Pesquisar" ,"AxPesqui"  , 0, 1 } )
   AAdd( aRotina, { "Visualizar","U_fManutec(2, 'B')", 0, 2 } )
   AAdd( aRotina, { "Incluir"   ,"U_fManutec(3, 'B')", 0, 3 } )
   AAdd( aRotina, { "Alterar"  ,"U_fManutec(4, 'B')", 0, 4 } )
   AAdd( aRotina, { "Exclusão"  ,"U_fManutec(5, 'B')", 0, 5 } )
   mBrowse(0,0,aSize[6],aSize[5],"SZ6", aHeadMbrowse , , , , , , , , , ,.F.,.T.,,"Z6_ORIGEM = 'B'",,,)
Return
//*******************************************
User Function FA106FAT()
   // apoio
   Local aHeadMbrowse := {}
   Private aRotina    := {}
   Private aHeader    := {}
   Private aCols      := {}
   aSize := MSADVSIZE()
   AAdd( aRotina, { "Pesquisar" ,"AxPesqui"  , 0, 1 } )
   AAdd( aRotina, { "Visualizar","U_fManutec(2, 'A')", 0, 2 } )
   AAdd( aRotina, { "Incluir"   ,"U_fManutec(3, 'A')", 0, 3 } )
   AAdd( aRotina, { "Alterar"  ,"U_fManutec(4, 'A')", 0, 4 } )
   AAdd( aRotina, { "Exclusão"  ,"U_fManutec(5, 'A')", 0, 5 } )
   mBrowse(0,0,aSize[6],aSize[5],"SZ6", aHeadMbrowse , , , , , , , , , ,.F.,.T.,,"Z6_ORIGEM = 'A'",,,)
Return



User Function FS106FAT()  // Assis em 27/04/2023
   // Síntese 
   Local aHeadMbrowse := {}
   Private aRotina    := {}
   Private aHeader    := {}
   Private aCols      := {}
   PRIVATE cCadastro := "Classe/subclasse X Prod"  //assi incluido 11/05/23 -1604
   aSize := MSADVSIZE()
   AAdd( aRotina, { "Pesquisar" ,"AxPesqui"  , 0, 1 } )
   AAdd( aRotina, { "Visualizar","U_fManutec(2, 'S')", 0, 2 } )
   AAdd( aRotina, { "Incluir"   ,"U_fManutec(3, 'S')", 0, 3 } )
   AAdd( aRotina, { "Alterar"  ,"U_fManutec(4, 'S')", 0, 4 } )
   AAdd( aRotina, { "Exclusão"  ,"U_fManutec(5, 'S')", 0, 5 } )
   mBrowse(0,0,aSize[6],aSize[5],"SZ6", aHeadMbrowse , , , , , , , , , ,.F.,.T.,,"Z6_ORIGEM = 'S'",,,)
Return
// ###### SINTESE  ########

//*******************************************
//
//- Função para manutenção de registros da tela de Classe/SubClasse
//
User Function fManutec(nRotina, cIntegracao)
   Local cTitulo    := "Cadastro"
   Local aCpo     := {}
   Local aRodpe     := {}
   Local aCoordGet    := { 150, 004, 016, 074 }
   Local aButt     := {}
   Local nUsado       := 0
   Local aYesAlt      := {}
   Default cIntegracao := "B"
   Private _cCodClase   := Space(6)
   Private _cCodSubClass   := Space(6)
   dbSelectArea("SZ6")
   dbSetOrder(1)
   SX3->(dbSetOrder(1))
   SX3->(dbSeek("SZ6"))
   If nRotina == 2  // visualizar
      aYesAlt   := {}
      aHeader   := {}
      aCpo   := {}
      _cCodClase   := SZ6->Z6_CLASSE
      _cCodSubClass   := SZ6->Z6_SUBCLAS
      SZ4->(dBSetOrder(1))
      SZ5->(dBSetOrder(1))
      SA1->(dBSetOrder(3))
      SZ4->(MsSeek(xFilial("SZ4") + _cCodClase + cIntegracao))
      SZ5->(MsSeek(xFilial("SZ5") +_cCodSubClass + cIntegracao))
      _cDescClasse := SZ4->Z4_DESC
      _cDescSClasse := SZ5->Z5_DESC
      AADD( aCpo, { "_cCodClase"   , { 020, 004 }, "Código da Classe:"    , "@!", , , .F. } )
      AADD( aCpo, { "_cDescClasse" , { 020, 110 }, "Descrição: ", "@!", , , .F. } )
      AADD( aCpo, { "_cCodSubClass", { 035, 004 }, "Código SubClasse:", "@!", , , .F. } )
      AADD( aCpo, { "_cDescSClasse", { 035, 110 }, "Descrição: ", "@!", , , .F. } )
      //==============================================================//
      //³ Montando aHeader
      //==============================================================//
      While SX3->(!Eof()) .And. (SX3->X3_ARQUIVO == "SZ6")
         If  AllTrim(SX3->X3_CAMPO)=="Z6_PRODCLI" .OR. AllTrim(SX3->X3_CAMPO)=="Z6_DESCPRO" .OR. AllTrim(SX3->X3_CAMPO)=="Z6_CGC"
            If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
               nUsado := nUsado + 1
               cNome := AllTrim(SX3->X3_CAMPO)
               AADD(aHeader,{ TRIM(SX3->X3_TITULO), AllTrim(SX3->X3_CAMPO), SX3->X3_PICTURE,;
               SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VLDUSER, SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT } )
            Endif
         Endif
         SX3->(dbSkip())
      End
      dbselectarea("SZ6")
      dbsetorder(1)  // filial+classe+subclas+cgc
      If dbSeek(xFilial("SZ6") + _cCodClase +_cCodSubClass)
         While SZ6->Z6_FILIAL+SZ6->Z6_CLASSE+SZ6->Z6_SUBCLAS == xFilial("SZ6")+_cCodClase+_cCodSubClass
            AADD(aCols,{SZ6->Z6_PRODCLI,SZ6->Z6_DESCPRO,Z6_CGC, .F.})
            SZ6->(dbSkip())
         EndDO
      Else
         AADD(aCols,{Space(30),Space(50),Space(14), .F.})
      EndIf
      lRetMod2 := Modelo2(cTitulo,aCpo,aRodpe,aCoordGet,9,,,aYesAlt, , , , ,    , .T./*Maximizado*/ , aButt)//Modelo2(cTitulo,aCpo,aRodpe,aCoordGet,,cLinhaOk,cTudoOk)
      If lRetMod2
         aCols   := {}
         aHeader := {}
         Return
      Else
         aCols   := {}
         aHeader := {}
      EndIf
   EndIf
   If nRotina == 3  // inclusão
      aYesAlt := {"Z6_PRODCLI","Z6_DESCPRO","Z6_CGC"}
      aHeader := {}
      _cCodClase   := Space(6)
      _cCodSubClass   := Space(6)
      _cDescClasse := Space(50)
      _cDescSClasse := Space(50)
      AADD( aCpo, { "_cCodClase"   , { 020, 004 }, "Código da Classe:"    , "@!","U_fValdGet(1, '"+cIntegracao+"')" ,"SZ4" , .T. } )
      AADD( aCpo, { "_cDescClasse" , { 020, 110 }, "Descrição: ", "@!", , , .F. } )
      AADD( aCpo, { "_cCodSubClass", { 035, 004 }, "Código SubClasse:", "@!","U_fValdGet(2, '"+cIntegracao+"')" ,"SZ5" , .T. } )
      AADD( aCpo, { "_cDescSClasse", { 035, 110 }, "Descrição: ", "@!", , , .F. } )
      While SX3->(!Eof()) .And. (SX3->X3_ARQUIVO == "SZ6")
         If AllTrim(SX3->X3_CAMPO)=="Z6_PRODCLI" .OR. AllTrim(SX3->X3_CAMPO)=="Z6_DESCPRO" .OR. AllTrim(SX3->X3_CAMPO)=="Z6_CGC"
            If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
               nUsado := nUsado + 1
               cNome := AllTrim(SX3->X3_CAMPO)
               AADD(aHeader,{ TRIM(SX3->X3_TITULO), AllTrim(SX3->X3_CAMPO), SX3->X3_PICTURE,;
               SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VLDUSER, SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT } )
            Endif
         Endif
         SX3->(dbSkip())
      End
      aCols := {}
      AADD(aCols,{Space(30),Space(50),Space(14), .F.})
      lRetMod2 := Modelo2(cTitulo,aCpo,aRodpe,aCoordGet,3,"U_fValdChav()","U_fValBran()",aYesAlt, , , , ,    , .T./*Maximizado*/ , aButt)//Modelo2(cTitulo,aCpo,aRodpe,aCoordGet,,cLinhaOk,cTudoOk)
      If lRetMod2
         MsgRun("Processando...", "Atualizando os dados...",{ || fCadCPS(3, cIntegracao)} )
      Else
         aCols  := {}
         aHeader := {}
      EndIf
   EndIf
   If nRotina == 4  //alteração
      aYesAlt   := {"Z6_PRODCLI","Z6_DESCPRO","Z6_CGC"}
      aHeader   := {}
      aCpo   := {}
      _cCodClase   := SZ6->Z6_CLASSE
      _cCodSubClass   := SZ6->Z6_SUBCLAS
      SZ4->(dBSetOrder(1))
      SZ5->(dBSetOrder(1))
      SA1->(dbSetOrder(3))
      SZ4->(MsSeek(xFilial("SZ4") + _cCodClase + cIntegracao))
      SZ5->(MsSeek(xFilial("SZ5")+_cCodSubClass + cIntegracao))
      _cDescClasse := SZ4->Z4_DESC
      _cDescSClasse := SZ5->Z5_DESC
      AADD( aCpo, { "_cCodClase"   , { 020, 004 }, "Código da Classe:"    , "@!","" ,"SZ4" , .F. } )
      AADD( aCpo, { "_cDescClasse" , { 020, 110 }, "Descrição: ", "@!", , , .F. } )
      AADD( aCpo, { "_cCodSubClass", { 035, 004 }, "Código SubClasse:", "@!","" ,"SZ5" , .F. } )
      AADD( aCpo, { "_cDescSClasse", { 035, 110 }, "Descrição: ", "@!", , , .F. } )
      //==============================================================//
      //³ Montando aHeader
      //==============================================================//
      While SX3->(!Eof()) .And. (SX3->X3_ARQUIVO == "SZ6")
         If  AllTrim(SX3->X3_CAMPO)=="Z6_PRODCLI" .OR. AllTrim(SX3->X3_CAMPO)=="Z6_DESCPRO" .OR. AllTrim(SX3->X3_CAMPO)=="Z6_CGC"
            If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
               nUsado := nUsado + 1
               cNome := AllTrim(SX3->X3_CAMPO)
               AADD(aHeader,{ TRIM(SX3->X3_TITULO), AllTrim(SX3->X3_CAMPO), SX3->X3_PICTURE,;
               SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VLDUSER, SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT } )
            Endif
         Endif
         SX3->(dbSkip())
      End
      dbselectarea("SZ6")
      dbsetorder(1)  // filial+classe+subclas+cgc
      If dbSeek(xFilial("SZ6") + _cCodClase + _cCodSubClass)
         While SZ6->Z6_FILIAL+SZ6->Z6_CLASSE+SZ6->Z6_SUBCLAS == xFilial("SZ6")+_cCodClase+_cCodSubClass
            AADD(aCols,{SZ6->Z6_PRODCLI,SZ6->Z6_DESCPRO,SZ6->Z6_CGC, .F.})
            SZ6->(dbSkip())
         EndDO
      Else
         AADD(aCols,{Space(30),Space(50),Space(14), .F.})
      EndIf
      lRetMod2 := Modelo2(cTitulo,aCpo,aRodpe,aCoordGet,3,"U_fValdChav()","U_fValBran()",aYesAlt, , , , ,    , .T./*Maximizado*/ , aButt)//Modelo2(cTitulo,aCpo,aRodpe,aCoordGet,,cLinhaOk,cTudoOk)
      If lRetMod2
         MsgRun("Processando...", "Atualizando os dados...",{ || fCadCPS(4, cIntegracao)} )
      Else
         aCols   := {}
         aHeader := {}
         //AADD(aCols,{Space(6),Space(50),Space(6),Space(50),Space(6),Space(2),Space(50),Space(30),Space(100), .F.})
      EndIf
   EndIF
   If nRotina == 5  //exclusão
      aYesAlt   := {}
      aHeader   := {}
      aCpo   := {}
      _cCodClase   := SZ6->Z6_CLASSE
      _cCodSubClass   := SZ6->Z6_SUBCLAS
      SZ4->(dBSetOrder(1))
      SZ5->(dBSetOrder(1))
      SA1->(dbSetOrder(3))
      SZ4->(MsSeek(xFilial("SZ4")+_cCodClase+cIntegracao))
      SZ5->(MsSeek(xFilial("SZ5")+_cCodSubClass+cIntegracao))
      _cDescClasse := SZ4->Z4_DESC
      _cDescSClasse := SZ5->Z5_DESC
      AADD( aCpo, { "_cCodClase"   , { 020, 004 }, "Código da Classe:"    , "@!","" ,"SZ4" , .F. } )
      AADD( aCpo, { "_cDescClasse" , { 020, 110 }, "Descrição: ", "@!", , , .F. } )
      AADD( aCpo, { "_cCodSubClass", { 035, 004 }, "Código SubClasse:", "@!","" ,"SZ5" , .F. } )
      AADD( aCpo, { "_cDescSClasse", { 035, 110 }, "Descrição: ", "@!", , , .F. } )
      //==============================================================//
      //³ Montando aHeader
      //==============================================================//
      While SX3->(!Eof()) .And. (SX3->X3_ARQUIVO == "SZ6")
         If  AllTrim(SX3->X3_CAMPO)=="Z6_PRODCLI" .OR. AllTrim(SX3->X3_CAMPO)=="Z6_DESCPRO" .OR. AllTrim(SX3->X3_CAMPO)=="Z6_CGC"
            If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
               nUsado := nUsado + 1
               cNome := AllTrim(SX3->X3_CAMPO)
               AADD(aHeader,{ TRIM(SX3->X3_TITULO), AllTrim(SX3->X3_CAMPO), SX3->X3_PICTURE,;
               SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VLDUSER, SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT } )
            Endif
         Endif
         SX3->(dbSkip())
      End
      dbselectarea("SZ6")
      dbsetorder(1)  // filial+classe+subclas+cgc
      If dbSeek(xFilial("SZ6")+_cCodClase+_cCodSubClass)
         While SZ6->Z6_FILIAL+SZ6->Z6_CLASSE+SZ6->Z6_SUBCLAS == xFilial("SZ6")+_cCodClase+_cCodSubClass
            AADD(aCols,{SZ6->Z6_PRODCLI,SZ6->Z6_DESCPRO,SZ6->Z6_CGC, .F.})
            SZ6->(dbSkip())
         EndDO
      Else
         AADD(aCols,{Space(30),Space(50),Space(14), .F.})
      EndIf
      lRetMod2 := Modelo2(cTitulo,aCpo,aRodpe,aCoordGet,6,"U_fValdChav()","U_fValBran()",aYesAlt, , , , ,    , .T./*Maximizado*/ , aButt)//Modelo2(cTitulo,aCpo,aRodpe,aCoordGet,,cLinhaOk,cTudoOk)
      If lRetMod2
         MsgRun("Processando...", "Atualizando os dados...",{ || fCadCPS(5, cIntegracao)} )
      Else
         aCols   := {}
         aHeader := {}
         //AADD(aCols,{Space(6),Space(50),Space(6),Space(50),Space(6),Space(2),Space(50),Space(30),Space(100), .F.})
      EndIf
   EndIf
Return
///*
//- Função auxiliar fManutec
//*/
Static Function fCadCPS(nFunc, cIntegracao)
   Local ni
   Local i
   Default cIntegracao := 'B'
   If nFunc == 3
      For i := 1 to Len(aCols)
         If aCols[i,4] <> .T.
            Reclock("SZ6",.T.)
            SZ6->Z6_FILIAL := xFilial("SZ6")
            SZ6->Z6_CLASSE  := _cCodClase
            SZ6->Z6_SUBCLAS := _cCodSubClass
            SZ6->Z6_PRODCLI := aCols[i,1]
            SZ6->Z6_DESCPRO := aCols[i,2]
            SZ6->Z6_CGC     := aCols[i,3]
            SZ6->Z6_ORIGEM  := cIntegracao
            MsUnlock()
         EndIf
      Next
   EndIf
   If nFunc == 4
      aRecno := {}
      nReg := 0
      SZ6->(dbSetOrder(1))
      SZ6->(MsSeek(xFilial("SZ6")+_cCodClase+_cCodSubClass))
      While !SZ6->(EoF()) .AND. SZ6->Z6_FILIAL+SZ6->Z6_CLASSE+SZ6->Z6_SUBCLAS == xFilial("SZ6")+_cCodClase+_cCodSubClass
         AADD(aRecno,SZ6->(Recno()))
         nReg++
         SZ6->(dbSkip())
      End
      For nI := 1 to Len(aCols)
         If nI > Len(aRecno)
            If !aCols[nI,Len(aHeader)+1]
               Reclock("SZ6",.T.)
            EndIF
         Else
            SZ6->(dbGoTo(aRecno[nI]))
            Reclock("SZ6",.F.)
         EndIf
         If !aCols[nI,Len(aHeader)+1]
            SZ6->Z6_FILIAL := xFilial("SZ6")
            SZ6->Z6_CLASSE  := _cCodClase
            SZ6->Z6_SUBCLAS := _cCodSubClass
            SZ6->Z6_CGC     := aCols[nI,3]
            SZ6->Z6_PRODCLI := aCols[nI,1]
            SZ6->Z6_DESCPRO := aCols[nI,2]
            SZ6->Z6_TIPOCLI := SZ6->Z6_TIPOCLI
            SZ6->Z6_ORIGEM  := cIntegracao
            IF     cIntegracao=='B'
               SZ6->Z6_PRTINT:='BIO'
               SZ6->Z6_LABINT:='BIO'
            ELSEIF cIntegracao=='A'
               SZ6->Z6_PRTINT:='APO'
               SZ6->Z6_LABINT:='APO'
            ELSEIF cIntegracao=='S'
               SZ6->Z6_PRTINT:='SNT'
               SZ6->Z6_LABINT:='SNT'
            ENDIF
            MsUnlock()
         Else
            If nI <= Len(aRecno)
               SZ6->(dbDelete())
               MsUnlock()
            EndIf
         EndIf
      Next
      aCols   := {}
      aHeader := {}
   EndIf
   If nFunc == 5
      SZ6->(dbSetOrder(1))
      SZ6->(MsSeek(xFilial("SZ6")+_cCodClase+_cCodSubClass))
      If MsgYesNo("Quer mesmo deletar os registros da Classe: "+ _cCodClase + ' , SubClasse: '+ _cCodSubClass + ' ?',"Delete")
         While !SZ6->(EoF()) .AND. SZ6->Z6_FILIAL+SZ6->Z6_CLASSE+SZ6->Z6_SUBCLAS == xFilial("SZ6")+_cCodClase+_cCodSubClass
            Reclock("SZ6",.F.)
            SZ6->(dbDelete())
            MsUnlock()
            SZ6->(dbSkip())
         End
      Else
         Return
      EndIf
      aCols   := {}
      aHeader := {}
   EndIf
Return
///*
//- Funcao auxiliar fManutec
//*/
User Function fValdGet(nOpc, cIntegracao)
   Local lRet := .T.
   Default cIntegracao = 'B'
   SZ6->(dBSetOrder(1))
   If Inclui
      If nOpc == 1
         SZ4->(dBSetOrder(1))
         If Vazio(_cCodClase) .OR. SZ4->(MsSeek(xFilial("SZ4")+_cCodClase+cIntegracao))
            lRet := .T.
            If !Vazio(_cCodClase)
               _cDescClasse := SZ4->Z4_DESC
            EndIf
         Else
            MsgInfo("SubClasse não cadastrada!")
            lRet := .F.
         EndIf
      EndIf
      If nOpc == 2
         SZ5->(dBSetOrder(1))
         If Vazio(_cCodSubClass) .OR. SZ5->(MsSeek(xFilial("SZ5")+_cCodSubClass+cIntegracao))
            lRet := .T.
            If !Vazio(_cCodSubClass)
               _cDescSClasse := SZ5->Z5_DESC
            EndIf
         Else
            MsgInfo("SubClasse não cadastrada!")
            lRet := .F.
         EndIf
      EndIf
      dbselectarea("SZ6")
      dbsetorder(1)  // filial+classe+subclas+cgc
      If lRet .AND. SZ6->(MsSeek(xFilial("SZ6")+_cCodClase +_cCodSubClass))
         lRet := .F.
         MsgInfo('O registro desse/a Classe, SubClasse, Cliente e Loja já existe! Altere o registro existente ou edite-o para adicionar informações.')
      EndIf
   EndIf
Return lRet
///*
//- Funcao auxiliar fManutec
//*/
User Function fValdChav()
   Local lRet   := .T.
   Local cProd     := ""
   Local lTeste    := .F.
   Local i
   cProd       := GdFieldGet("Z6_PRODCLI")
   If lRet .AND. aCols[n,4] <> .T.
      For i := 1 to Len(aCols)
         If i <> n
            If aCols[i,4] == .F. .AND. aCols[i,1] == cProd
               lTeste := .T.
            EndIf
         EndIf
      Next
   EndIf
   If lTeste
      //MsgAlert("Esse registro já está no grid.")
      lRet := .F.
   EndIf
Return lRet
///*
//- Funcao auxiliar fManutec
//*/
User Function fValBran()
   Local lRet := .T.
   If Empty(aCols[Len(aCols),1])
      lRet := .F.
      MsgStop("Retire a linha em branco para confirmar!")
   EndIf
Return lRet
