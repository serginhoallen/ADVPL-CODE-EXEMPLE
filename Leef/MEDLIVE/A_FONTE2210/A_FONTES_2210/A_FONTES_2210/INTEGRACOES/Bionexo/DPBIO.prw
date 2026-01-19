//{IX} ================================================================================
//{IX} 000020 = User Function DPBIO()
//{IX} 000077 = user function DPCarCli()
//{IX} 000097 = user function DPCarInt()
//{IX} 000112 = user function CProdCli(cProduto)
//{IX} 000153 = user function CProdInt(cProduto)
//{IX} 000190 = user function PCLIgravar("QSZ8")
//{IX} 000217 = user function PINTgravar("XSB1")
//{IX} 000234 = user function DPGravar()
//{IX} 000350 = user function DPSair()
//{IX} 000358 = user Function DPMarcar()    // marca/desmarca itens
//{IX} 000378 = Static Function Disp()
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
///*RICARDO LEAO || CHAMADO 66084 || 13/09/2023
//Tela de DE/PARA Bionexo*/
User Function DPBIO()
   ///*ÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
   //±± Declaração de cVariable dos componentes                                 ±±
   //Ù±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
   Private aPCLI  := {}
   Private aPINT  := {}
   Private aPINT1 := {}
   Private aPCLT  := {}
   Private cGetDescCli  := Space(80)
   Private cGetDescInt  := Space(80)
   Private lCBSelTodo   := .F.
   Private cMark        := Getmark()
   Private cQry         := ""
   Private cQryInt      := ""
   Private lRetMTodos   := .f. as logical
   Private oTableCli
   Private oTableInt
   Private cFilSZ4:=xFilial("SZ4")
   Private cFilSZ5:=xFilial("SZ5")
   Private cFilSZ6:=xFilial("SZ6")
   Private cFilSZ7:=xFilial("SZ7")
   Private cFilSZ8:=xFilial("SZ8")
   Private cFilSB1:=xFilial("SB1")
   Private nRecPcli:= 0
   ///*ÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
   //±± Declaração de Variaveis Private dos Objetos                             ±±
   //Ù±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
   SetPrvt("oDlg","oGrp1","oGetDescCli","oBtnConsCli","oGrp2","oBrwCli","oCBSelTodos","oGrp3","oGetDescrInt")
   SetPrvt("oGrp4","oBrwInt","oPanel1","oBtnOK","oBtnCancelar")
   u_DPCarCli()
   u_DPCarInt()
   Aadd( aPCLI, {"OK"        ,"","Marca"             ,"@!" })
   Aadd( aPCLI, {"Z8_PRODBIO","","Codigo"            ,"@!" })
   Aadd( aPCLI, {"Z8DESCBIO" ,"","Descricao"         ,"@!" })
   Aadd( aPCLI, {"Z8_MARCA"  ,"","Marca Preferencial","@!" })
   Aadd( aPCLI, {"Z7_HOSPNOM","","Cliente"           ,"@!" })
   Aadd( aPCLI, {"Z7_CLIENTE","","CodClie"           ,"@!" })
   Aadd( aPCLI, {"Z7_LOJA"   ,"","LojClie"           ,"@!" })
   Aadd( aPCLI, {"A1_CGC"    ,"","CNPJ"              ,"@!" })
   //---------------------
   Aadd( aPINT1, {"B1_COD"    ,"","Codigo"            ,"@!" })
   Aadd( aPINT1, {"B1_DESC"   ,"","Descricao"         ,"@!" })
   Aadd( aPINT1, {"Z4_DESC"   ,"","Classe"            ,"@!" })
   Aadd( aPINT1, {"Z5_DESC"   ,"","Sub Classe"        ,"@!" })
   ///*ÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
   //±± Definicao do Dialog e todos os seus componentes.                        ±±
   //Ù±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
   oDlg       := MSDialog():New( 080,123,691,1298,"De / Para de Produtos BIONEXO - v.05102023",,,.F.,,,,,,.T.,,,.T. )
   oGrp1      := TGroup():New( 000,004,024,580,"Descrição do produto no Cliente",oDlg,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oGetDescCl := TGet():New( 008,008,{|u| If(PCount()>0,cGetDescCli:=u,cGetDescCli)},oGrp1,492,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGetDescCli",,)
   oBtnConsCl := TButton():New( 008,524,"Consultar",oGrp1,{||u_CProdCli(cGetDescCli)},044,012,,,,.T.,,"",,,,.F. )
   oGrp2      := TGroup():New( 028,004,128,580,"Produtos Clientes",oDlg,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oBrwCli    := MsSelect():New("PCLI","OK","",aPCLI,.F.,@cMark,{036,008,112,572},,, oGrp2 )
   oBrwCli:bMark := {|| Disp()}
   oBrwCli:oBrowse:lhasMark    := .T.
   oBrwCli:oBrowse:lCanAllmark := .T.
   oBrwCli:oBrowse:bAllMark := {||u_DPMarcar()}
   oGrp3      := TGroup():New( 132,004,156,580,"Descrição produto Interno",oDlg,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oGetDescrI := TGet():New( 140,008,{|u| If(PCount()>0,cGetDescInt:=u,cGetDescInt)},oGrp3,492,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGetDescInt",,)
   oBtnConsIn := TButton():New( 140,524,"Consultar",oGrp3,{||u_CProdInt(cGetDescInt)},044,012,,,,.T.,,"",,,,.F. )
   oGrp4      := TGroup():New( 159,004,260,580,"Produtos Internos",oDlg,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oBrwInt    := MsSelect():New( "PINT","","", aPINT1,.F.,,{167,008,243,572},,, oGrp4 )
   oPanel1    := TPanel():New( 264,004,"",oDlg,,.F.,.F.,,,576,028,.T.,.F. )
   oBtnOK     := TButton():New( 009,232,"Gravar",oPanel1,{||u_DPGravar()},056,012,,,,.T.,,"",,,,.F. )
   oBtnCancel := TButton():New( 009,305,"ESC - Sair",oPanel1,{||u_DPSair()},051,012,,,,.T.,,"",,,,.F. )
   oDlg:Activate(,,,.T.)
   if select("PCLI")
      PCLI->(DBCLOSEAREA())
      oTableCli:Delete()
   endif
   if select("PINT")
      PINT->(DBCLOSEAREA())
      oTableInt:Delete()
   endif
Return
//////////////////////////////////////////////////////////////////////////////////////
user function DPCarCli()
   Local aFieldsCli := {}
   oTableCli := FWTemporaryTable():New( "PCLI" )
   Aadd(aFieldsCli,{"OK"        ,"C" ,2  ,0 })
   Aadd(aFieldsCli,{"Z8_PRODBIO","C" ,TamSX3("Z8_PRODBIO")[1],0 })
   Aadd(aFieldsCli,{"Z8DESCBIO" ,"C" ,100                    ,0 })
   Aadd(aFieldsCli,{"Z8_MARCA"  ,"C" ,40                     ,0 })
   Aadd(aFieldsCli,{"Z7_HOSPNOM","C" ,TamSX3("Z7_HOSPNOM")[1],0 })
   Aadd(aFieldsCli,{"Z8_FILIAL" ,"C" ,TamSX3("Z8_FILIAL")[1] ,0 })
   Aadd(aFieldsCli,{"Z8_COD"    ,"C" ,TamSX3("Z8_COD")[1]    ,0 })
   Aadd(aFieldsCli,{"Z7_CLIENTE","C" ,TamSX3("Z7_CLIENTE")[1],0 })
   Aadd(aFieldsCli,{"Z7_LOJA"   ,"C" ,TamSX3("Z7_LOJA")[1]   ,0 })
   Aadd(aFieldsCli,{"Z7_UFCLI"  ,"C" ,TamSX3("Z7_UFCLI")[1]  ,0 })
   Aadd(aFieldsCli,{"A1_CGC"    ,"C" ,TamSX3("A1_CGC")[1]    ,0 })
   Aadd(aFieldsCli,{"Z8_SEQ"    ,"C" ,TamSX3("Z8_SEQ")[1]    ,0 })
   oTableCli:SetFields( aFieldsCli )
   oTableCli:AddIndex("indice1", {"Z8_PRODBIO"} )
   oTableCli:Create()
Return
//////////////////////////////////////////////////////////////////////////////////////
user function DPCarInt()
   Local aFieldsInt := {}
   oTableInt := FWTemporaryTable():New( "PINT" )
   Aadd(aFieldsInt,{"B1_COD"    ,"C" ,TamSX3("B1_COD")[1] ,0 })
   Aadd(aFieldsInt,{"B1_DESC"   ,"C" ,TamSX3("B1_DESC")[1] ,0 })
   Aadd(aFieldsInt,{"Z4_DESC"   ,"C" ,TamSX3("Z4_DESC")[1] ,0 })
   Aadd(aFieldsInt,{"Z5_DESC"   ,"C" ,TamSX3("Z5_DESC")[1] ,0 })
   Aadd(aFieldsInt,{"B1_UM"     ,"C" ,TamSX3("B1_UM")[1] ,0 })
   Aadd(aFieldsInt,{"B1_MCLASSE","C" ,TamSX3("B1_MCLASSE")[1] ,0 })
   Aadd(aFieldsInt,{"B1_MSUBCLA","C" ,TamSX3("B1_MSUBCLA")[1] ,0 })
   oTableInt:SetFields( aFieldsInt )
   oTableInt:AddIndex("indice1", {"B1_COD"} )
   oTableInt:Create()
Return
/////////////////////////////////////////////////////////////////////////
user function CProdCli(cProduto)
   Local cQryBase := ""
   CURSORWAIT()
   IF LEN(ALLTRIM(CProduto)) > 1
      if select("PCLI")
         PCLI->(DBCLOSEAREA())
         oTableCli:Delete()
         u_DPCarCli()
      endif
      cQryBase :="SELECT Z8.Z8_PRODBIO, CONVERT(VARCHAR(8000),CONVERT(BINARY(2000) ,Z8.Z8_DESCBIO)) AS Z8DESCBIO,Z8.Z8_MARCA, Z8.Z8_FILIAL, Z8.Z8_COD, Z8.Z8_SEQ "
      cQryBase +=" ,Z7.Z7_CLIENTE, Z7.Z7_LOJA ,Z7.Z7_HOSPNOM, Z7.Z7_UFCLI"
      cQryBase +=" ,A1_COD, A1_CGC"
      cQryBase +=" FROM "+RetSQLName("SZ8")+" Z8"
      cQryBase +=" INNER JOIN "+RetSQLName("SZ7")+" Z7 ON (Z8_FILIAL=Z7_FILIAL AND Z8_COD=Z7_COD AND Z7.D_E_L_E_T_ <>'*' AND Z7_TIMBRE >= '"+DTOS(DATE()-365)+"')"
      cQryBase +=" INNER JOIN "+RetSQLName("SA1")+" A1 ON (Z7_CLIENTE=A1_COD AND Z7_LOJA=A1_LOJA AND A1.D_E_L_E_T_ <>'*')"
      cQryBase +=" WHERE Z8.Z8_PROD=' ' AND Z8.Z8_FILIAL='"+cFilSZ8+"'  AND Z8.D_E_L_E_T_ <> '*'"
      //-----------------------------
      // busca na descricao
      cQry := cQryBase + " AND CONVERT(VARCHAR(8000),CONVERT(BINARY(2000) ,Z8.Z8_DESCBIO )) LIKE '%"+upper(ALLTRIM(cProduto))+"%'"
      cQry += " ORDER BY Z8.Z8_PRODBIO, A1.A1_CGC"
      dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQry),"QSZ8",.F.,.T.)
      count to nRecCli
      if nRecCli > 0
         u_PCLIgravar()
      else
         DBSELECTAREA("QSZ8")
         DBCLOSEAREA()
         // busca no codigo do cliente
         cQry := cQryBase + " AND Z8.Z8_PRODBIO LIKE '%"+upper(ALLTRIM(cProduto))+"%'"
         cQry += " ORDER BY Z8.Z8_PRODBIO, A1.A1_CGC"
         dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQry),"QSZ8",.F.,.T.)
         count to nRecCli
         u_PCLIgravar()
      endif
      DBSELECTAREA("QSZ8")
      DBCLOSEAREA()
      oBrwCli:oBrowse:GoTop()
      oBrwCli:oBrowse:Refresh()
      IF nRecCli==0
         alert("Nenhum Item Encontrado Com Estas Caracteristicas")
      endif
   ENDIF
   CURSORARROW()
Return
//*********************************************
user function CProdInt(cProduto)
   Local cQryBase := ""
   CURSORWAIT(  )
   IF LEN(ALLTRIM(CProduto)) > 1
      if select("PINT")
         PINT->(DBCLOSEARE())
         oTableInt:Delete()
         u_DPCarInt()
      endif
      cQryBase := "SELECT B1.B1_COD, B1.B1_DESC, B1.B1_MCLASSE, B1.B1_MSUBCLA, Z4.Z4_DESC, "
      cQryBase += " Z5.Z5_DESC, B1.B1_UM"
      cQryBase += " FROM "+RetSQLName("SB1")+" B1"
      cQryBase += " INNER JOIN "+RetSQLName("SZ4")+" Z4 ON Z4.Z4_CODIGO = B1.B1_MCLASSE"
      cQryBase += "   AND Z4.Z4_FILIAL = '"+cFilSZ4+"' AND Z4.D_E_L_E_T_ <> '*'"
      cQryBase += " INNER JOIN "+RetSQLName("SZ5")+" Z5 ON Z5.Z5_CODIGO = B1.B1_MSUBCLA"
      cQryBase += "   AND Z5.Z5_FILIAL = '"+cFilSZ5+"' AND Z5.D_E_L_E_T_ <> '*'"
      cQryBase += " WHERE B1.B1_FILIAL='"+cFilSB1+"'"
      cQryBase += "  AND B1.D_E_L_E_T_ <> '*'"
      cQryInt := cQryBase +"  AND B1.B1_DESC LIKE '%"+upper(ALLTRIM(cProduto))+"%'"
      dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQryInt),"XSB1",.F.,.T.)
      count to nRecCli
      if nRecCli > 0
         u_PINTgravar()
      else
         DBSELECTAREA("XSB1")
         DBCLOSEAREA()
         cQryInt := cQryBase +" AND B1.B1_COD LIKE '%"+upper(ALLTRIM(cProduto))+"%'"
         dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQryInt),"XSB1",.F.,.T.)
         u_PINTgravar()
      endif
      DBSELECTAREA("XSB1")
      DBCLOSEAREA()
      oBrwInt:oBrowse:GoTop()
      oBrwInt:oBrowse:Refresh()
   ENDIF
   CURSORARROW(  )
Return
//*********************************************
user function PCLIgravar
   Local cProdBio := ""
   Local cCGC     := ""
   QSZ8->(dbGotop())
   nRecPcli:=0
   While QSZ8->(!Eof())
      IF (cProdBio <> QSZ8->Z8_PRODBIO).OR.(cCGC <> QSZ8->A1_CGC)
         // verifica se tem amarracao pois pode retornar itens sem Z8_PROD por falta de estoque
         // no momento da cotação.
         dbSelectArea("SZ6")
         dbsetorder(2) // filial+cgc+prodcli+origem
         dbseek(cFilSZ6+qsz8->a1_cgc+QSZ8->z8_prodbio+"B")
         if !found()
            cProdBio         := QSZ8->Z8_PRODBIO
            cCGC             := QSZ8->A1_CGC
            DbSelectArea("PCLI")
            RecLock("PCLI",.T.)
            PCLI->Z8_PRODBIO := QSZ8->Z8_PRODBIO
            PCLI->Z8DESCBIO  := QSZ8->Z8DESCBIO
            PCLI->Z8_MARCA   := QSZ8->Z8_MARCA
            PCLI->Z7_HOSPNOM := QSZ8->Z7_HOSPNOM
            PCLI->Z8_FILIAL  := QSZ8->Z8_FILIAL
            PCLI->Z8_COD     := QSZ8->Z8_COD
            PCLI->Z7_CLIENTE := QSZ8->Z7_CLIENTE
            PCLI->Z7_LOJA    := QSZ8->Z7_LOJA
            PCLI->Z7_UFCLI   := QSZ8->Z7_UFCLI
            PCLI->A1_CGC     := QSZ8->A1_CGC
            PCLI->Z8_SEQ     := QSZ8->Z8_SEQ
            MsunLock()
            nRecPcli:=nRecPcli+1
         endif   
      ENDIF
      QSZ8->(DbSkip())
   Enddo
Return
//*********************************************
user function PINTgravar
   XSB1->(dbGotop())
   While XSB1->(!Eof())
      DbSelectArea("PINT")
      RecLock("PINT",.T.)
      PINT->B1_COD    := XSB1->B1_COD
      PINT->B1_DESC   := XSB1->B1_DESC
      PINT->Z4_DESC   := XSB1->Z4_DESC
      PINT->Z5_DESC   := XSB1->Z5_DESC
      PINT->B1_UM     := XSB1->B1_UM
      PINT->B1_MCLASSE:= XSB1->B1_MCLASSE
      PINT->B1_MSUBCLA:= XSB1->B1_MSUBCLA
      MsunLock()
      XSB1->(DbSkip())
   Enddo
Return
//*********************************************
user function DPGravar()
   Processa({|| dpgravar1() },"Aguarde! Aplicando Associação...")
return   
//*********************************************
static function DPGravar1()
   local nRecAtu:=0
   u_lfconout(padc("DE/PARA BIONEXO",80,"*"))
   u_lfconout(cGetDescCli)
   PCLI->(DbGotop())
   ProcRegua(nRecPCli)
   while !(PCLI->(eof()))
      nRecAtu:=nRecAtu+1
      incproc(str(nRecAtu,3,0)+" de "+str(nRecPcli,3,0))
      if PCLI->OK == cMark
         dbSelectArea("SZ6")
         dbsetorder(2) // filial+cgc+prodcli+origem
         dbseek(cFilSZ6+PCLI->A1_CGC+PCLI->Z8_PRODBIO+"B")
         IF !FOUND()
            RECLOCK("SZ6",.T.)
            SZ6->Z6_FILIAL  := cFilSZ6
            SZ6->Z6_CLASSE  := PINT->B1_MCLASSE
            SZ6->Z6_SUBCLASS:= PINT->B1_MSUBCLA
            SZ6->Z6_PRODCLI := PCLI->Z8_PRODBIO
            SZ6->Z6_DESCPRO := PINT->B1_DESC
            SZ6->Z6_TIMBRE  := DTOS(DATE())+TIME()
            SZ6->Z6_CGC     := PCLI->A1_CGC
            SZ6->Z6_TIPOCLI := PCLI->A1_CGC
            SZ6->Z6_ORIGEM  := 'B'
            SZ6->Z6_LABINT  := 'BIO'
            SZ6->Z6_PRTINT  := 'BIO'
            MSUNLOCK()
         ENDIF   
         //------------------------------------------
         u_lfconout("Z6 CGC "+PCLI->A1_CGC+" PRODCLI "+PCLI->Z8_PRODBIO+" CLASSE "+PINT->B1_MCLASSE+" SUBCLA "+ PINT->B1_MSUBCLA )
         //------------------------------------------
         DBSELECTAREA("SZ8")
         DBSETORDER(5)  // filial+prodbio
         IF DBSEEK(cFilSZ8+PCLI->Z8_PRODBIO)
            while (!eof()) .and. (SZ8->Z8_FILIAL == cFilSZ8) .and. (SZ8->Z8_PRODBIO == PCLI->Z8_PRODBIO)
               IF EMPTY(SZ8->Z8_PROD)
                  DBSELECTAREA( "SZ7" )
                  dbsetorder(2)  // FILIAL+COD  verifica se é o clietne correto
                  dbseek(sz8->z8_filial+sz8->Z8_COD)
                  if sz7->Z7_CLIENTE==pcli->Z7_CLIENTE .and. sz7->Z7_LOJA==pcli->Z7_LOJA
                     DBSELECTAREA("SZ8")
                     RECLOCK("SZ8",.F.)
                     SZ8->Z8_PROD := PINT->B1_COD
                     SZ8->Z8_DESC := "inclusao no DE/PARA"  // PINT->B1_DESC
                     SZ8->Z8_UM   := PINT->B1_UM
                     SZ8->Z8_ROBO := "NAO"  // tira da fila do robo pq o produto pode nao ser este usado pra marcar o registro e tbm pq nao tem precificacao.
                     MSUNLOCK()
                     u_lfconout("     COTACAO "+SZ8->Z8_COD+" ITEM "+SZ8->Z8_SEQ)
                  endif   
               endif
               DBSELECTAREA("SZ8")
               DBSKIP()
            ENDDO
         Endif
      Endif
      DBSELECTAREA("PCLI")
      DBSKIP()
   EndDo
   FWAlertSuccess("Processamento Concluido", "De / Para")
Return
//*********************************************
user function DPSair()
   DBSELECTAREA("PINT")
   dbCloseArea()
   DBSELECTAREA("PCLI")
   dbCloseArea()
   oDlg:End()
return
//*********************************************
user Function DPMarcar()    // marca/desmarca itens
   Local cLocMark := ""
   dbSelectArea("PCLI")
   dbGoTop()
   clocMark := PCLI->OK
   While !EOF()
      Reclock("PCLI",.F.)
      if ALLTRIM(clocMark) = ""
         PCLI->OK := cMark
      else
         PCLI->OK := ""
      ENDIF
      MsUnlock()
      dbSelectArea("PCLI")
      dbSkip()
   EndDo
   oBrwCli:oBrowse:GoTop()
   oBrwCli:oBrowse:Refresh()
Return lRetMTodos
//*********************************************
Static Function Disp()
   RecLock("PCLI",.F.)
   If Marked("OK")
      PCLI->OK := cMark
   Else
      PCLI->OK := ""
   Endif
   MSUNLOCK()
   oBrwCli:oBrowse:Refresh()
Return
//*********************************************
