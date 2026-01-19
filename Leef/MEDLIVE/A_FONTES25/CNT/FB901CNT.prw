//{IX} ================================================================================
//{IX} 000014 = User Function FB901CNT()
//{IX} 000078 = Static Function MarkCod ()
//{IX} 000198 = Static Function _MudaOrd(oObj)
//{IX} 000228 = Static Function Troca(nIt, aArray)
//{IX} 000247 = Static Function _buscProd(oObj)
//{IX} 000274 = Static Function _Visual(_cProd)
//{IX} 000295 = Static Function _FiltProd(oObj)
//{IX} 000364 = Static Function FBRESETA()
//{IX} ================================================================================
#Include 'Protheus.ch'
#INCLUDE "topconn.ch"

User Function FB901CNT()


   ///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
   //±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
   //±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
   //±±³Programa  ³ FB901CNT ³ Autor ³Claudio Henrique Ferreira   ³ Data ³ 07/07/13   ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Unidade   ³ TRS              ³Contato ³ claudio.henrique@totvs.com.br         ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Descricao ³ Rotina para seleção de produto <<F3>>                 ³±±
   //±±³          ³                                                                   ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Uso       ³ Especifico para cliente TRS                                       ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³          ³                                                                  '³±±
   //±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
   //±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
   //ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

   Local _lRet  := .F.
   Private aRet := {}
   Private _cTipo := ""
   Private _cGrupo := ""
   Private cCodProd := gdFieldGet("CNE_PRODUT",n)
   Private _cTGet1 := Space(60)

   Public _cRetProd := ""
   //CONSULTA SMPRO
   //consulta antiga PRT

   dbselectarea("SB1")
   SB1->(Dbsetorder(1))
   SB1->(DbSeek(xFilial("SB1") + cCodProd))

   _cTipo := SB1->B1_TIPO
   _cGrupo := SB1->B1_GRUPO

   _lRet := MarkCod()

Return _lRet

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ MarkCod  ³Autor ³Claudio Henrique Ferreira³ Data ³ 07/07/13³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Abre tela com as Estruturas para seleção                   ³±±
//±±³          ³ retornadas pelo filtro                                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³ Retorna um array                                           ³±±
//±±³          ³                                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
//±±³Utilizacao³ TRS - CAXIAS DO SUL                                   ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³               ³                                            ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function MarkCod ()

   local cAlias  := Alias()
   Local nX   := 0
   Local cVar    := 1
   Local nOpca   := 0

   Local aAux    := {}
   Local cCad    := "Seleção de Produtos"
   Local lCont   := .T.
   Local cQuery  := ""
   Local lRunDblClick := .T.

   Local nOpc := 0
   Local _ctime := ""
   Local cAliasQry := GetNextAlias()


   Private _bConfirma := { || nOpc := 2, _cRetProd :=  aProd[oQual:nAt, 1] , oDlg:End() }
   Private aProd   := {}

   Private oQual
   Private oDlg
   Private oTButton1
   Private oTGet1
   Private oOk     := LoadBitmap(GetResources(), "LBOK")
   Private oNo     := LoadBitmap(GetResources(), "LBNO")
   Private _cProduto := cCodProd
   Private _cOrd  := "SB1.B1_COD"
   Private _nPosOrd := 1

   cQuery := " SELECT B1_COD, B1_DESC, B1_GRUPO "
   cQuery += " FROM " + RetSqlTab("SB1")
   cQuery += " WHERE " + RetSqlCond("SB1")
   cQuery += " AND B1_GRUPO = '" + _cGrupo + "'"
   cQuery += " AND B1_TIPO = '" + _cTipo + "'"
   cQuery += " ORDER BY " + _cOrd

   cQuery := ChangeQuery(cQuery)

   TcQuery cQuery new alias _SEL

   _SEL->(DbGoTop())

   Do While !_SEL->(EOF())

      AADD( aProd, {_SEL->B1_COD, _SEL->B1_DESC , alltrim(_SEL->B1_GRUPO) } )
      _SEL->(dbSkip())

   EndDo

   _SEL->(dbCloseArea())


   DEFINE MSDIALOG oDlg TITLE cCad From 5,0 To 35,88 OF oMainWnd

   @2.5, 0.3 TO 15.7, 38.0 LABEL cCad OF oDlg

   @3.0,.7 LISTBOX oQual VAR cVar Fields HEADER OemToAnsi("Código"), OemToAnsi("Descrição"), OemToAnsi("Grupo") SIZE 295,175 //ON DBLCLICK _bConfirma

   oQual:SetArray(aProd)
   oQual:bLine := { || {  aProd[oQual:nAt, 1], aProd[oQual:nAt, 2], aProd[oQual:nAt, 3] } }

   oQual:blDblClick := _bConfirma

   IF !Empty(_cProduto)

      nJ := aScan(aProd,{|x| Alltrim(_cProduto) $ x[_nPosOrd]  })

      IF nJ > 0
         oQual:nAt := Iif(nJ > Len(aProd), 1, nJ)
         oQual:Refresh()
      endif
   Endif

   aItems:= {'Código','Descrição'}
   cCombo := aItems[1]
   oCombo := TComboBox():New(005,005,{|u|if(PCount()>0,cCombo:=u,cCombo)},aItems,115,20,oDlg,,{|| _MudaOrd(@oQual) },,,,.T.,,,,,,,,,'cCombo')

   // Campo com a chave de busca
   oTGet1 := TGet():New(020,005,{|u|if(Pcount()>0,_cTGet1:=u,_cTGet1)},oDlg,115,009,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"_cTGet1",,,, )

   // Botão de Pesquisa
   oTButton1 := TButton():New( 020, 130, "Buscar" ,oDlg, {|| _buscProd(@oQual)},40,12,,,.F.,.T.,.F.,,.F.,,,.F. )
   oTButton2 := TButton():New( 020, 180, "Filtrar" ,oDlg,{|| _FiltProd(@oQual)},40,12,,,.F.,.T.,.F.,,.F.,,,.F. )

   oButton3 := TButton():New( 40.5,308,'OK'  ,oDlg, _bConfirma  ,35,11,,,,.T. )
   oButton4 := TButton():New( 55.5,308,'Cancelar' ,oDlg,{ || nOpc := 0,oDlg:End() },35,11,,,,.T. )
   oButton5 := TButton():New( 70.5,308,'Resetar' ,oDlg,{ || nTpRota := 0,FBRESETA() },35,11,,,,.T. )

   oButton6 := TButton():New( 85.5,308,'Visualizar',oDlg,{ || nTpRota := 0,_Visual(aProd[oQual:nAt, 1]) },35,11,,,,.T. )

   oTGet1:SetFocus()

   ACTIVATE MSDIALOG oDlg

   DbSelectArea("SB1")
   SET FILTER TO

   DbSelectArea(cAlias)

   If nOpc == 2
      Return .T.
   EndIf

Return .F.

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ _MudaOrd   ³ Autor ³ Felipe S. Raota            ³ Data ³ 18/04/13 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Muda ordem da lista.                                              ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB103TMK                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _MudaOrd(oObj)

   Do Case
      Case cCombo == "Código"
         _cOrd := "SB1.B1_COD"
         _nPosOrd := 1
      Case cCombo == "Descrição"
         _cOrd := "SB1.B1_DESC"
         _nPosOrd := 2

   EndCase

   FBRESETA()

   oObj:Refresh()

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³ TROCA    ³³ Claudio Henrique Ferreira³ Data ³ 07/07/13    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Funcao de troca                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ MARKCOD                                                    ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function Troca(nIt, aArray)

   aArray[nIt, 1]:= !aArray[nIt, 1]

Return(aArray)

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ _buscProd ³ Autor³      Claudio Henrique Ferreira³ Data ³ 07/07/13³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Busca o produto informado no campo chave                          ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ |FB101EST                                                         ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function _buscProd(oObj)

   Local nJ := 1
   Local nLen := Len(Alltrim(_cTGet1))

   nJ := aScan(aProd,{|x| Left(x[_nPosOrd],nLen) == Alltrim(_cTGet1)  })

   IF nJ > 0
      oObj:nAt := Iif(nJ > Len(aProd), 1, nJ)
      oObj:Refresh()
   endif

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ _Visual    ³ Autor ³ Felipe S. Raota            ³ Data ³ 18/04/13 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Busca o cliente informado no campo chave                          ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB104FAT                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _Visual(_cProd)

   If SB1->(MsSeek( xFilial("SB1") + _cProd ))
      AxVisual("SB1",SB1->(RecNo()),2)
   Endif

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ _FiltProd ³ Autor ³ Claudio Henrique Ferreira³ Data ³ 07/07/13³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Busca o produto informado no campo chave                          ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ |FB103PCP                                                         ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function _FiltProd(oObj)
   Local aAux := {}
   Local nJ := 0
   Local cCap1 := ""
   Local cCap2 := ""
   Local cCap3 := ""
   Local cCap4 := ""
   Local nCont := 0
   Local nAux  := 0
   Local nAux2 := Len(AllTrim(_cTGet1))

   For nAux = 1 To Len(AllTrim(_cTGet1))
      If SubStr(AllTrim(_cTGet1),nAux,1) == "%"
         If cCap1 == ""
            cCap1 := SubStr(AllTrim(_cTGet1), 1, nAux - 1)
            nAux2 := nAux

         Else
            If cCap2 == ""
               cCap2 := SubStr(AllTrim(_cTGet1), nAux2 + 1, ((nAux - nAux2) - 1))
               nAux2 := nAux
            Endif

         Endif

      Endif

      If nAux == Len(AllTrim(_cTGet1))
         cCap4 := SubStr(AllTrim(_cTGet1), nAux2 + 1)
      EndIf
   Next

   If Empty(cCap4) .and. Empty(cCap1) .and. Empty(cCap2) .and. Empty(cCap3)
      cCap1 := _cTGet1
   Endif

   For nJ := 1 To Len(aProd)
      If Alltrim(cCap1) $ Alltrim(aProd[nJ,_nPosOrd]) .AND.;
         Iif(!Empty(cCap2),(Alltrim(cCap2) $ Alltrim(aProd[nJ,_nPosOrd])),.T.) .AND.;
         Iif(!Empty(cCap3),(Alltrim(cCap3) $ Alltrim(aProd[nJ,_nPosOrd])),.T.) .AND.;
         Iif(!Empty(cCap4),(Alltrim(cCap4) $ Alltrim(aProd[nJ,_nPosOrd])),.T.)

         AADD( aAux, { aProd[nJ,1], aProd[nJ,2], aProd[nJ,3] } )
      EndIf
   Next

   aProd := aClone(aAux)
   oObj:SetArray(aProd)
   oObj:bLine := bLine := { || {  aProd[oQual:nAt, 1], aProd[oQual:nAt, 2], aProd[oQual:nAt, 3] } }

   oObj:nAt := 1
   oObj:Refresh()

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ FBRESETA() ³ Autor ³ ³Claudio Henrique Ferreira³ Data ³ 07/07/13³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Busca o produto informado no campo chave                          ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ |FB103PCP                                                         ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function FBRESETA()

   Local cQuery := ""

   aProd := {}
   cQuery := " SELECT B1_COD, B1_DESC, B1_GRUPO "
   cQuery += " FROM " + RetSqlTab("SB1")
   cQuery += " WHERE " + RetSqlCond("SB1")
   cQuery += " AND B1_GRUPO = '" + _cGrupo + "'"
   cQuery += " AND B1_TIPO = '" + _cTipo + "'"
   cQuery += " ORDER BY " + _cOrd

   TcQuery cQuery new alias _SEL

   _SEL->(DbGoTop())
   Do While !_SEL->(EOF())
      AADD( aProd, {_SEL->B1_COD, _SEL->B1_DESC , alltrim(_SEL->B1_GRUPO)  } )
      _SEL->(DbSkip())
   End

   _SEL->(DbCloseArea())

   oQual:SetArray(aProd)
   oQual:bLine := { || {  aProd[oQual:nAt, 1], aProd[oQual:nAt, 2], aProd[oQual:nAt, 3] } }

Return


