//{HT} ================================================================================
//{HT} 000024 = User Function HELA100()
//{HT} 000084 = Static Function fGetVar1()
//{HT} 000106 = Static Function fGetDados1()
//{HT} 000192 = Static Function mstvar100()
//{HT} 000220 = User Function HELA110()
//{HT} 000279 = Static Function fGetDados2()
//{HT} 000355 = User Function HELA120()
//{HT} 000391 = User Function HELA130()
//{HT} 000476 = Static Function fGetDados3()
//{HT} 000561 = User Function HELA140()
//{HT} 000629 = Static Function fGetDados4()
//{HT} 000715 = User Function HELA140LOK()
//{HT} 000739 = User Function HELA140TOK()
//{HT} 000766 = Static Function mstvar140()
//{HT} 000794 = User Function HELR010()
//{HT} 000894 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 001167 = Static Function ImprimeItem()
//{HT} 001469 = Static Function SomaLinha()
//{HT} 001489 = Static Function Sf_CabecPrin(cTitulo,cNomPrg)
//{HT} 001526 = Static Function Sf_CabecSec(cCabec1,cCabec2,nLi)
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
User Function HELA100()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: HELA100() - Briddi
   //INICIO: 04/05/09
   //APL001: Cadastro Titulos e Fatores
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   // Variaveis Locais da Funcao
   Local _aMyBtn   := {}
   Local x
   // Variaveis Private da Funcao
   Private _oDlg    // Dialog Principal
   // Privates das NewGetDados
   Private oGetDados1
   Private cFormula:= Space(250)
   Private _aCols2 := {}
   Private n       := 0
   Private __n     := 0
   Private aHeader := {}               // Array a ser tratado internamente na MsNewGetDados como aHeader
   Private aCols   := {}               // Array a ser tratado internamente na MsNewGetDados como aCols
   Private nOpca   :=1
   Aadd(_aMyBtn,{"S4WB005N",{|| U_HELA110() },OemToAnsi("Tabela de Conversão")})
   //AAdd(_aMyBtn, { "OPEN"   , { || MstVar100() }, "Ver Variáveis" } )
   DbSelectArea("SZ6");DBOrderNickname("SZ601")
   DbSelectArea("SZ8");DBOrderNickname("SZ801")
   DbSelectArea("SZ9");DBOrderNickname("SZ901")
   DbSelectArea("SZ7");DBOrderNickname("SZ701")
   Define MsDialog _oDlg Title "Titulos e Fatores" From U_C(000),U_C(000) To U_C(470),U_C(800) Pixel
   // Chamadas MsGet das Variaveis
   fGetVar1()
   // Chamadas das GetDados do Sistema
   fGetDados1()
   Activate MsDialog _oDlg Centered On Init EnchoiceBar(_oDlg,{|| nOpca := 1,_oDlg:End()},{|| nOpca := 0,_oDlg:End()},,_aMyBtn)
   _aCols2 := oGetDados1:aCols
   AAdd(_aCols2,{"00",CriaVar("Z6_TITULO"),"2",CriaVar("Z6_FATOR"),CriaVar("Z6_FBASE"),cFormula,CriaVar("Z6_TOLERAN"),CriaVar("Z6_MODO"),.F.})
   If nOpca = 1
      DbSelectArea("SZ6");DBOrderNickname("SZ601")
      For x := 1 To Len(_aCols2)
         If SZ6->(DbSeek(xFilial("SZ6")+SB1->B1_COD+_aCols2[x,01]))
            RecLock("SZ6",.F.)
         Else
            RecLock("SZ6",.T.)
            SZ6->Z6_FILIAL := xFilial("SZ6")
            SZ6->Z6_PRODUTO := SB1->B1_COD
            SZ6->Z6_ITEM := _aCols2[x,01]
         EndIf
         SZ6->Z6_TITULO := _aCols2[x,02]
         SZ6->Z6_TABELA := _aCols2[x,03]
         SZ6->Z6_FATOR   := _aCols2[x,04]
         SZ6->Z6_FBASE   := _aCols2[x,05]
         SZ6->Z6_FORMULA := _aCols2[x,06]
         SZ6->Z6_TOLERAN := _aCols2[x,07]
         SZ6->Z6_MODO    := _aCols2[x,08]
         MsUnLock()
      Next
   EndIf
Return(.T.)
Static Function fGetVar1()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: FGETVAR1()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   @ U_C(020), U_C(001) TO U_C(045),U_C(240) PIXEL OF _oDlg //LABEL "Dados Gerais"
   @ U_C(030), U_C(005)  Say "Fórmula: " Of _oDlg Pixel
   @ U_C(030), U_C(035) MsGet oGetB var cFormula Picture '@!@S100' Size 250,05 Of _oDlg Pixel
   @ U_C(160), U_C(005)  Say "Variaveis." Of _oDlg Pixel
   @ U_C(170), U_C(005)  Say "nBase.....: Base para o Calculo." Of _oDlg Pixel
   @ U_C(180), U_C(005)  Say "nIndice..: Indice (%) a ser aplicado." Of _oDlg Pixel
   @ U_C(190), U_C(005)  Say "nQtdeCorr: Peso Corrigido." Of _oDlg Pixel
   @ U_C(200), U_C(005)  Say "nQtdeOrig: Peso de Balanca" Of _oDlg Pixel
   @ U_C(210), U_C(005)  Say "nTotDsc..: Total dos Descontos" Of _oDlg Pixel
   @ U_C(220), U_C(005)  Say "nDsc??...: Peso DescontoX" Of _oDlg Pixel
Return()
Static Function fGetDados1()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: FGETDADOS1()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   // Variaveis deste Form
   Local nX   := 0
   Local x
   // Vetor responsavel pela montagem da aHeader
   Local aCpoGDa       := {"Z6_ITEM","Z6_TITULO","Z6_TABELA","Z6_FATOR","Z6_FBASE","Z6_FORMULA","Z6_TOLERAN","Z6_MODO"}
   // Vetor com os campos que poderao ser alterados
   Local aAlter        := aCpoGDa
   Local nSuperior     := U_C(050)           // Distancia entre a MsNewGetDados e o extremidade superior do objeto que a contem
   Local nEsquerda     := U_C(000)           // Distancia entre a MsNewGetDados e o extremidade esquerda do objeto que a contem
   Local nInferior     := U_C(150)           // Distancia entre a MsNewGetDados e o extremidade inferior do objeto que a contem
   Local nDireita      := U_C(400)           // Distancia entre a MsNewGetDados e o extremidade direita  do objeto que a contem
   // Posicao do elemento do vetor aRotina que a MsNewGetDados usara como referencia
   Local nOpc          := GD_INSERT+GD_DELETE+GD_UPDATE
   Local cLinhaOk      := "AllwaysTrue"    // Funcao executada para validar o contexto da linha atual do aCols
   Local cTudoOk       := "AllwaysTrue"    // Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)
   Local cIniCpos      := "+Z6_ITEM"       // Nome dos campos do tipo caracter que utilizarao incremento automatico.
   // Este parametro deve ser no formato "+<nome do primeiro campo>+<nome do segundo campo>+..."
   Local nFreeze       := 000              // Campos estaticos na GetDados.
   Local nMax          := 010              // Numero maximo de linhas permitidas. Valor padrao 99
   Local cCampoOk      := "AllwaysTrue"    // Funcao executada na validacao do campo
   Local cSuperApagar  := ""               // Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
   Local cApagaOk      := "AllwaysFalse"    // Funcao executada para validar a exclusao de uma linha do aCols
   // Objeto no qual a MsNewGetDados sera criada
   Local oWnd          := _oDlg
   // Carrega aHeader
   DbSelectArea("SX3")
   SX3->(DbSetOrder(2)) // Campo
   For nX := 1 To Len(aCpoGDa)
      If SX3->(DbSeek(aCpoGDa[nX]))
         Aadd(aHeader,{ AllTrim(X3Titulo()) ,;
         SX3->X3_CAMPO  ,;
         SX3->X3_PICTURE  ,;
         SX3->X3_TAMANHO  ,;
         SX3->X3_DECIMAL  ,;
         SX3->X3_VALID  ,;
         SX3->X3_USADO  ,;
         SX3->X3_TIPO  ,;
         SX3->X3_F3    ,;
         SX3->X3_CONTEXT  ,;
         SX3->X3_CBOX  ,;
         SX3->X3_RELACAO })
      EndIf
   Next nX
   // Carregue aqui a Montagem da sua aCol
   aAux := {}
   For nX := 1 To Len(aCpoGDa)
      If DbSeek(aCpoGDa[nX])
         Aadd(aAux,CriaVar(SX3->X3_CAMPO))
      EndIf
   Next nX
   DbSelectArea("SZ6");DBOrderNickname("SZ601")
   If SZ6->(DbSeek(xFilial("SZ6")+SB1->B1_COD))
      Do While !EOF() .And. SZ6->Z6_PRODUTO = SB1->B1_COD
         If  SZ6->Z6_ITEM = "00"
            cFormula := SZ6->Z6_FORMULA
         Else
            AAdd(aCols,{SZ6->Z6_ITEM,SZ6->Z6_TITULO,SZ6->Z6_TABELA,SZ6->Z6_FATOR,SZ6->Z6_FBASE,SZ6->Z6_FORMULA,SZ6->Z6_TOLERAN,SZ6->Z6_MODO,.F.})
         EndIf
         SZ6->(DbSkip())
      EndDo
   Else
      cFormula := CriaVar("Z6_FORMULA")
      For x := 1 To 10
         AAdd(aCols,{StrZero(x,2),CriaVar("Z6_TITULO"),"2",CriaVar("Z6_FATOR"),CriaVar("Z6_FBASE"),CriaVar("Z6_FORMULA"),CriaVar("Z6_TOLERAN"),CriaVar("Z6_MODO"),.F.})
      Next
   EndIf
   n := 1
   //-- Inicializa o item da getdados se a linha estiver em branco.
   //GdFieldPut( "Z6_ITEM"  , "01", 1 ) // Coloca no campo o seu conteudo
   oGetDados1:= MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOpc,cLinhaOk,cTudoOk,cIniCpos,aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oWnd,aHeader,aCols)
Return()
///*
//---------------------------------------------------------------------------------------------------------------------
//---------------------------------------------------------------------------------------------------------------------
//*/
*/
Static Function mstvar100()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: MSTVAR100()
   //INICIO: 00/00/00
   //APL001:
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local oDlg
   Local cMemo
   Local oFont
   DEFINE FONT oFont NAME "Courier New" SIZE 7,14   //6,15
   cMemo := "Variaveis."+chr(13)+char(10)+chr(13)+char(10)
   cMemo += "nBase....: Base para o Calculo."+chr(13)+char(10)
   cMemo += "nIndice..: Indice (%) a ser aplicado."+chr(13)+char(10)
   cMemo += "nQtdeCorr: Peso Corrigido."+chr(13)+char(10)
   cMemo += "nQtdeOrig: Peso de Balanca"+chr(13)+char(10)
   cMemo += "nTotDsc..: Total dos Descontos"+chr(13)+char(10)
   cMemo += "nDsc??...: Peso DescontoX"+chr(13)+char(10)
   DEFINE MSDIALOG oDlg TITLE "Definição das Variáveis" From 3,0 to 340,550 PIXEL
   @ 5,5 GET oMemo  VAR cMemo MEMO SIZE 267,145 WHEN .F. OF oDlg PIXEL
   oMemo:oFont:=oFont
   DEFINE SBUTTON  FROM 153,230 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL
   ACTIVATE MSDIALOG oDlg CENTER
Return
User Function HELA110()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: HELA110()
   //INICIO: 04/05/09 - Briddi
   //APL001: Tabela Conversao Medido X Desconto (Correcao)
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   // Variaveis Locais da Funcao
   Local _nOpc2 := 0
   Local x
   // Variaveis Private da Funcao
   Private _n   := oGetDados1:nAt
   Private _aHeader := oGetDados1:aHeader
   Private _aCols  := oGetDados1:aCols
   Private _oDlg2    // Dialog Principal
   Private oGetDados2
   If _aCols[_n,03] <> "1"
      Iw_MsgBox("Operação Inválida!","Tabela Conversão","MSINFO")
      Return(.T.)
   EndIf
   DbSelectArea("SZ7");DBOrderNickname("SZ701")
   Define MsDialog _oDlg2 Title "Tabela Conversão" From U_C(223),U_C(184) To U_C(453),U_C(528) Pixel
   // Chamadas das GetDados do Sistema
   fGetDados2()
   Activate MsDialog _oDlg2 Centered On Init EnchoiceBar(_oDlg2,{|| _nOpc2 := 1,_oDlg2:End()},{|| _nOpc2 := 0,_oDlg2:End()},,)
   _aCols2 := oGetDados2:aCols
   If _nOpc2 = 1
      DbSelectArea("SZ7");DBOrderNickname("SZ702")
      For x := 1 To Len(_aCols2)
         If !_aCols2[x,Len(_aCols2[x])]
            If SZ7->(DbSeek(xFilial("SZ7")+SB1->B1_COD+_aCols2[x,01]+Str(_aCols2[x,02],6,2)))
               RecLock("SZ7",.F.)
            Else
               RecLock("SZ7",.T.)
               SZ7->Z7_FILIAL := xFilial("SZ7")
               SZ7->Z7_PRODUTO := SB1->B1_COD
               SZ7->Z7_DSCIT := _aCols2[x,01]
            EndIf
            SZ7->Z7_DAMED := _aCols2[x,02]
            SZ7->Z7_ATEMED := _aCols2[x,03]
            SZ7->Z7_DESCONT := _aCols2[x,04]
            MsUnLock()
         Else
            If SZ7->(DbSeek(xFilial("SZ7")+SB1->B1_COD+_aCols2[x,01]))
               RecLock("SZ7",.F.)
               SZ7->(DbDelete())
               MsUnLock()
            EndIf
         EndIf
      Next
   EndIf
   n  := _n
   aHeader := _aHeader
   aCols := _aCols
Return(.T.)
Static Function fGetDados2()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: FGETDADOS2()
   //INICIO:
   //APL001:
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   // Variaveis deste Form
   Local nX   := 0
   // Vetor responsavel pela montagem da aHeader
   Local aCpoGDa       := {"Z7_DSCIT","Z7_DAMED","Z7_ATEMED","Z7_DESCONT"}
   // Vetor com os campos que poderao ser alterados
   Local aAlter        := aCpoGDa
   Local nSuperior     := U_C(020)           // Distancia entre a MsNewGetDados e o extremidade superior do objeto que a contem
   Local nEsquerda     := U_C(001)           // Distancia entre a MsNewGetDados e o extremidade esquerda do objeto que a contem
   Local nInferior     := U_C(116)           // Distancia entre a MsNewGetDados e o extremidade inferior do objeto que a contem
   Local nDireita      := U_C(174)           // Distancia entre a MsNewGetDados e o extremidade direita  do objeto que a contem
   // Posicao do elemento do vetor aRotina que a MsNewGetDados usara como referencia
   Local nOpc          := GD_INSERT+GD_DELETE+GD_UPDATE
   Local cLinhaOk      := "AllwaysTrue"    // Funcao executada para validar o contexto da linha atual do aCols
   Local cTudoOk       := "AllwaysTrue"    // Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)
   Local cIniCpos      := "Z7_DSCIT"  // Nome dos campos do tipo caracter que utilizarao incremento automatico.
   // Este parametro deve ser no formato "+<nome do primeiro campo>+<nome do segundo campo>+..."
   Local nFreeze       := 000    // Campos estaticos na GetDados.
   Local nMax          := 999    // Numero maximo de linhas permitidas. Valor padrao 99
   Local cCampoOk      := "AllwaysTrue" // Funcao executada na validacao do campo
   Local cSuperApagar  := ""    // Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
   Local cApagaOk      := "AllwaysTrue" // Funcao executada para validar a exclusao de uma linha do aCols
   // Objeto no qual a MsNewGetDados sera criada
   Local oWnd          := _oDlg2
   Private aHeader  := {}               // Array a ser tratado internamente na MsNewGetDados como aHeader
   Private aCols  := {}               // Array a ser tratado internamente na MsNewGetDados como aCols
   // Carrega aHeader
   DbSelectArea("SX3")
   SX3->(DbSetOrder(2)) // Campo
   For nX := 1 To Len(aCpoGDa)
      If SX3->(DbSeek(aCpoGDa[nX]))
         Aadd(aHeader,{ AllTrim(X3Titulo()) ,;
         SX3->X3_CAMPO  ,;
         SX3->X3_PICTURE  ,;
         SX3->X3_TAMANHO  ,;
         SX3->X3_DECIMAL  ,;
         SX3->X3_VALID  ,;
         SX3->X3_USADO  ,;
         SX3->X3_TIPO  ,;
         SX3->X3_F3    ,;
         SX3->X3_CONTEXT  ,;
         SX3->X3_CBOX  ,;
         SX3->X3_RELACAO })
      EndIf
   Next nX
   // Carregue aqui a Montagem da sua aCol
   aAux := {}
   For nX := 1 to Len(aCpoGDa)
      If DbSeek(aCpoGDa[nX])
         Aadd(aAux,CriaVar(SX3->X3_CAMPO))
      Endif
   Next nX
   //Aadd(aAux,.F.)
   //Aadd(aCols,aAux)
   DbSelectArea("SZ7");DBOrderNickname("SZ701")
   If SZ7->(DbSeek(xFilial("SZ7")+SB1->B1_COD+_aCols[_n,01]))
      Do While !EOF() .And. SZ7->Z7_PRODUTO + SZ7->Z7_DSCIT = SB1->B1_COD + _aCols[_n,01]
         AAdd(aCols,{SZ7->Z7_DSCIT,SZ7->Z7_DAMED,SZ7->Z7_ATEMED,SZ7->Z7_DESCONT,.F.})
         SZ7->(DbSkip())
      EndDo
   Else
      AAdd(aCols,{_aCols[_n,01],CriaVar("Z7_DAMED"),CriaVar("Z7_ATEMED"),CriaVar("Z7_DESCONT"),.F.})
   EndIf
   n := 1
   oGetDados2:= MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOpc,cLinhaOk,cTudoOk,cIniCpos,aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oWnd,aHeader,aCols)
Return Nil
User Function HELA120()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: HELA120()
   //INICIO: 05/05/09 - Briddi
   //APL001: Exlusao Cadastro Titulos e Fatores  e Tabela Conversao Medido X Desconto (Correcao) do Produto
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   If Iw_MsgBox( "Exclusão das Tabelas: Títulos e Fatores e "+Chr(13)+Chr(10)+;
      "Conversão Medido X Desconto "    +Chr(13)+Chr(10)+;
      "do Produto: "+SB1->B1_COD     +Chr(13)+Chr(10)+;
      "Confirma ?","Exclusão Títulos e Fatores","YESNO")
      DbSelectArea("SZ6");DBOrderNickname("SZ601")
      If SZ6->(DbSeek(xFilial("SZ6")+SB1->B1_COD))
         Do While !EOF() .And. SZ6->Z6_FILIAL+SZ6->Z6_PRODUTO = xFilial("SZ6")+SB1->B1_COD
            RecLock("SZ6",.F.)
            SZ6->(DbDelete())
            MsUnLock()
            SZ6->(DbSkip())
         EndDo
      EndIf
      DbSelectArea("SZ7");DBOrderNickname("SZ701")
      If SZ7->(DbSeek(xFilial("SZ7")+SB1->B1_COD))
         Do While !EOF() .And. SZ7->Z7_FILIAL+SZ7->Z7_PRODUTO = xFilial("SZ7")+SB1->B1_COD
            RecLock("SZ7",.F.)
            SZ7->(DbDelete())
            MsUnLock()
            SZ7->(DbSkip())
         EndDo
      EndIf
   EndIf
Return{}

/*
   FUNÇÃO: U_TCK130
   DESCRIÇÃO: MONTA A TELA PARA PREENCHIMENTO DO TICKET DE PESAGEM NA AUTORIZAÇÃO DE ENTREGA
   AUTOR: GUSTAVO TRENTINI
   DATA: 20/07/2021
*/
User Function TCK130()
   LOCAL nPosBalanca := aScan( aHeader, {|x| AllTrim(x[2]) == "C7_QTDENT" })
   Local nBalanca    := aCols[n, nPosBalanca]
   Local oTckDlg, oTck, oFont, oBtnCalc
   Local cTck := space(10)

   IF nBalanca > 0
      oFont := TFont():New('Courier new',,-14,.T.)
      oTckDlg = TDialog():New( 0, 0, 200, 200, "Ticket Pesagem" ,,,,, CLR_BLACK,CLR_WHITE ,,, .T. )

      TSay():Create(oTckDlg,{||'Ticket'},10,10,,oFont,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
      oTck := TGet():Create( oTckDlg,{|u|If( PCount()==0,cTck,cTck:=u)},30,10,80,10,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cTck,,,, )

      oBtnCalc := TButton():New( 50, 40, "Calcular", oTckDlg,{||U_CALC130( cTck, oTckDlg )}, 050,017,,,.F.,.T.,.F.,,.F.,,,.F. )
      oBtnCalc:SetColor(CLR_BLACK)

      oTckDlg:Activate( , , , .T. )
   ELSE
      Alert('Preencha a Qtde Entrada, para o cálculo de descontos')
   ENDIF

Return()

/*
   FUNÇÃO: U_CALC130
   DESCRIÇÃO: CALCULA O DESCONTO COM OS ITENS PREENCHIDOS NO TICKET E ATUALIZA PESO CORRIGIDO COM OS DESCONTOS
   AUTOR: GUSTAVO TRENTINI
   DATA: 20/07/2021
*/
User Function CALC130(cTck, oTckDlg)

   LOCAL nPosBalanca := aScan( aHeader, {|x| AllTrim(x[2]) == "C7_QTDENT" })
   LOCAL nPosProd := aScan( aHeader, {|x| AllTrim(x[2]) == "C7_PRODUTO" })
   LOCAL nPosItem  := aScan( aHeader, {|x| AllTrim(x[2]) == "C7_ITEM" })
   LOCAL nPosQtdCor  := aScan( aHeader, {|x| AllTrim(x[2]) == "C7_QTDCOR" })
   LOCAL nBalanca    := aCols[n, nPosBalanca]
   LOCAL cItem     := aCols[n, nPosItem]
   LOCAL cProduto  := aCols[n, nPosProd]
   LOCAL oArea
   LOCAL nTotDesconto := 0

   IF TcCanOpen("SZ90")
      TCDelFile("SZ90")
   ENDIF

   cSql := " SELECT (MAX(R_E_C_N_O_)) AS CONTADOR"
   cSql += " FROM " + RetSqlName("SZ9")

   DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SZ90" , .F., .T. ) 

   IF SZ90->(!Eof())
      nContadorZ9 := SZ90->CONTADOR
      DbSkip()
   ENDIF

   SZ90->(DBCloseArea())

   IF TcCanOpen("AUX09")
      TCDelFile("AUX09")
   ENDIF

   cSql := "   SELECT Z9_FILIAL, Z9_ITEM, Z9_TITULO, Z9_MEDICAO, Z9_INDAPLI"
   cSql += "   FROM " + RetSqlName("SZ9")
   cSql += "   WHERE Z9_TCK = '" + Alltrim(cTck) + "'"

   DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "AUX09" , .F., .T. ) 

   WHILE AUX09->(!Eof())
      oArea := GetArea()

      DbSelectArea("SZ9")
      SZ9->(dbGoto(nContadorZ9 + 1))

      RecLock("SZ9",.T.)
         SZ9->Z9_FILIAL  := AUX09->Z9_FILIAL
         SZ9->Z9_PEDIDO  := Alltrim(cA120Num)
         SZ9->Z9_ITEM    := AUX09->Z9_ITEM
         SZ9->Z9_ITEMPC  := cItem
         SZ9->Z9_TITULO  := AUX09->Z9_TITULO
         SZ9->Z9_MEDICAO := AUX09->Z9_MEDICAO
         SZ9->Z9_INDAPLI := AUX09->Z9_INDAPLI
         SZ9->Z9_DESCONT := Round((( nBalanca * AUX09->Z9_INDAPLI ) / 100), 0)
         nTotDesconto    += Round((( nBalanca * AUX09->Z9_INDAPLI ) / 100), 0)
      MsUnLock()

      SZ9->(DBCloseArea())

      RESTAREA(oArea)

      DbSkip()
   ENDDO

   AUX09->(DBCloseArea())

   oTckDlg:End()

   // Atualiza peso corrigido depois dos descontos
   aCols[n, nPosQtdCor] := nBalanca - nTotDesconto

Return()
User Function HELA130()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: HELA130()
   //INICIO: 06/05/09 - Briddi
   //APL001: Digitacao das Tolerancias por Item do Contrato Parceria
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   // Variaveis Locais da Funcao
   Local _aMyBtn := {}
   Local _nOpca := 0
   Local x
   // Variaveis Private da Funcao
   Private _oDlg    // Dialog Principal
   // Privates das NewGetDados
   Private oGetDados1
   Private cFormula := Space(250)
   Private _aHeader2 := aHeader
   Private _aCols2  := aCols
   Private _n2   := n
   Private n   := 0
   Private aHeader  := {}               // Array a ser tratado internamente na MsNewGetDados como aHeader
   Private aCols  := {}               // Array a ser tratado internamente na MsNewGetDados como aCols
   Private nPosQuant := aScan( _aHeader2, {|x| AllTrim(x[2]) == "C7_QUANT" })
   Private nPosQtdEnt := aScan( _aHeader2, {|x| AllTrim(x[2]) == "C7_QTDENT" })
   Private nPosQtdCor := aScan( _aHeader2, {|x| AllTrim(x[2]) == "C7_QTDCOR" })
   Private nPosQtdNf := aScan( _aHeader2, {|x| AllTrim(x[2]) == "C7_QTDNF" })
   Private nPosTotal := aScan( _aHeader2, {|x| AllTrim(x[2]) == "C7_TOTAL" })
   Private nPosPreco := aScan( _aHeader2, {|x| AllTrim(x[2]) == "C7_PRECO" })
   Private nPosContrat := aScan( _aHeader2, {|x| AllTrim(x[2]) == "C7_CONTRAT" })
   Private nPosItContr := aScan( _aHeader2, {|x| AllTrim(x[2]) == "C7_ITCONTR" })
   Private nPosProduto := aScan( _aHeader2, {|x| AllTrim(x[2]) == "C7_PRODUTO" })
   Private nPosItem := aScan( _aHeader2, {|x| AllTrim(x[2]) == "C7_ITEM" })
   Private cProduto := _aCols2[_n2,nPosProduto]
   Private cProduto := _aCols2[_n2,nPosProduto]
   Private cContrato := _aCols2[_n2,nPosContrat]
   Private cItemCt  := _aCols2[_n2,nPosItContr]
   Private cItemPc  := _aCols2[_n2,nPosItem]
   Private cCodFor  := cA120Forn
   Private cLojFor  := cA120Loj
   Private cTicket  := ""
   // Aadd(_aMyBtn,{"S4WB005N",{|| U_HELP010() },OemToAnsi("Calcula")})
   Aadd(_aMyBtn,{"S4WB005N",{|| CALC130() },OemToAnsi("Calcula")})
   If Empty(_aCols2[_n2,nPosProduto])
      Return()
   EndIf
   DbSelectArea("SZ6") ; DBOrderNickname("SZ601")
   If !SZ6->(DbSeek(xFilial("SZ6")+_aCols2[_n2,nPosProduto]))
      Iw_MsgBox("Produto não possui títulos para Correção !","Incosistência","MSINFO")
      Return()
   EndIf
   DbSelectArea("SZ9");DBOrderNickname("SZ901")
   Define MsDialog _oDlg Title "Medições p/ Correções" From U_C(000),U_C(000) To U_C(200),U_C(400) Pixel
   // Chamadas MsGet das Variaveis
   // fGetVar1()
   // Chamadas das GetDados do Sistema
   fGetDados3()
   Activate MsDialog _oDlg Centered On Init EnchoiceBar(_oDlg,{|| _nOpca := 1,_oDlg:End()},{|| _nOpca := 0,_oDlg:End()},,_aMyBtn)
   aCols := oGetDados1:aCols
   If _nOpca = 1
      U_HELP010()
      DbSelectArea("SZ9");DBOrderNickname("SZ901")
      For x := 1 To Len(aCols)
         ALVO:=xFilial("SZ9")+cA120Num+_acols2[_n2,nPosItem]+acols[x,01]
         If SZ9->(DbSeek(ALVO))
            RecLock("SZ9",.F.)
         Else
            RecLock("SZ9",.T.)
            SZ9->Z9_FILIAL := xFilial("SZ9")
            SZ9->Z9_PEDIDO := cA120Num
            SZ9->Z9_ITEMPC := _acols2[_n2,nPosItem]
            SZ9->Z9_ITEM   := acols[x,01]
         EndIf
         SZ9->Z9_TITULO  := acols[x,02]
         SZ9->Z9_MEDICAO := acols[x,03]
         SZ9->Z9_INDAPLI := acols[x,04]
         SZ9->Z9_DESCONT := acols[x,05]
         MsUnLock()
      Next
   EndIf
   aCols := _aCols2
   aHeader := _aHeader2
   n  := _n2
Return(.T.)
Static Function fGetDados3()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: FGETDADOS3()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   // Variaveis deste Form
   Local nX   := 0
   // Vetor responsavel pela montagem da aHeader
   Local aCpoGDa       := {"Z9_ITEM","Z9_TITULO","Z9_MEDICAO","Z9_INDAPLI","Z9_DESCONT"}
   // Vetor com os campos que poderao ser alterados
   Local aAlter        := aCpoGDa
   Local nSuperior     := U_C(015)           // Distancia entre a MsNewGetDados e o extremidade superior do objeto que a contem
   Local nEsquerda     := U_C(000)           // Distancia entre a MsNewGetDados e o extremidade esquerda do objeto que a contem
   Local nInferior     := U_C(100)           // Distancia entre a MsNewGetDados e o extremidade inferior do objeto que a contem
   Local nDireita      := U_C(200)           // Distancia entre a MsNewGetDados e o extremidade direita  do objeto que a contem
   // Posicao do elemento do vetor aRotina que a MsNewGetDados usara como referencia
   Local nOpc          := GD_INSERT+GD_DELETE+GD_UPDATE
   Local cLinhaOk      := "AllwaysTrue"    // Funcao executada para validar o contexto da linha atual do aCols
   Local cTudoOk       := "AllwaysTrue"    // Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)
   Local cIniCpos      := ""       // Nome dos campos do tipo caracter que utilizarao incremento automatico.
   // Este parametro deve ser no formato "+<nome do primeiro campo>+<nome do segundo campo>+..."
   Local nFreeze       := 000              // Campos estaticos na GetDados.
   Local nMax          := 010              // Numero maximo de linhas permitidas. Valor padrao 99
   Local cCampoOk      := "AllwaysTrue"    // Funcao executada na validacao do campo
   Local cSuperApagar  := ""               // Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
   Local cApagaOk      := "AllwaysFalse"    // Funcao executada para validar a exclusao de uma linha do aCols
   // Objeto no qual a MsNewGetDados sera criada
   Local oWnd          := _oDlg
   // Carrega aHeader
   DbSelectArea("SX3")
   SX3->(DbSetOrder(2)) // Campo
   For nX := 1 To Len(aCpoGDa)
      If SX3->(DbSeek(aCpoGDa[nX]))
         Aadd(aHeader,{ AllTrim(X3Titulo()) ,;
         SX3->X3_CAMPO  ,;
         SX3->X3_PICTURE  ,;
         SX3->X3_TAMANHO  ,;
         SX3->X3_DECIMAL  ,;
         SX3->X3_VALID  ,;
         SX3->X3_USADO  ,;
         SX3->X3_TIPO  ,;
         SX3->X3_F3    ,;
         SX3->X3_CONTEXT  ,;
         SX3->X3_CBOX  ,;
         SX3->X3_RELACAO })
      EndIf
   Next nX
   // Carregue aqui a Montagem da sua aCol
   aAux := {}
   For nX := 1 To Len(aCpoGDa)
      If DbSeek(aCpoGDa[nX])
         Aadd(aAux,CriaVar(SX3->X3_CAMPO))
      EndIf
   Next nX
   DbSelectArea("SZ9");DBOrderNickname("SZ901")
   nMax := 0
   If SZ9->(DbSeek(xFilial("SZ9")+cA120Num+_acols2[_n2,nPosItem]))
      Do While !EOF() .And.  SZ9->Z9_FILIAL + SZ9->Z9_PEDIDO + SZ9->Z9_ITEMPC = ;
         xFilial("SZ9") + cA120Num       + _acols2[_n2,nPosItem]
         nMax++
         AAdd(aCols,{SZ9->Z9_ITEM,SZ9->Z9_TITULO,SZ9->Z9_MEDICAO,SZ9->Z9_INDAPLI,SZ9->Z9_DESCONT,.F.})
         SZ9->(DbSkip())
      EndDo
   Else
      DbSelectArea("SZ6") ; DBOrderNickname("SZ601")
      If SZ6->(DbSeek(xFilial("SZ6")+_aCols2[_n2,nPosProduto]))
         Do While !Eof() .And. SZ6->Z6_PRODUTO = _aCols2[_n2,nPosProduto]
            If SZ6->Z6_ITEM <> "00" .And. !Empty(SZ6->Z6_TITULO)
               nMax++
               AAdd(aCols,{SZ6->Z6_ITEM,SZ6->Z6_TITULO,0,0,0,.F.})
            EndIf
            SZ6->(DbSkip())
         EndDo
      EndIf
   EndIf
   n := 1
   oGetDados1:= MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOpc,cLinhaOk,cTudoOk,cIniCpos,aAlter,;
   nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oWnd,aHeader,aCols)
Return()
User Function HELA140()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: HELA140()
   //INICIO: 06/05/09 - Briddi
   //APL001: Digitacao das Tolerancias por Item do Contrato Parceria
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   // Variaveis Locais da Funcao
   Local _aMyBtn := {}
   Local _nOpca,x := 0
   // Variaveis Private da Funcao
   Private _oDlg    // Dialog Principal
   // Privates das NewGetDados
   Private oGetDados1
   Private cFormula := Space(250)
   Private _aHeader2 := aHeader
   Private _aCols2  := aCols
   Private _n2   := n
   Private n   := 0
   Private aHeader  := {}               // Array a ser tratado internamente na MsNewGetDados como aHeader
   Private aCols  := {}               // Array a ser tratado internamente na MsNewGetDados como aCols
   Private nPosProduto := AScan ( _aHeader2, { |x| AllTrim( x[2] ) == "C3_PRODUTO" } )
   Private nPosItem    := AScan ( _aHeader2, { |x| AllTrim( x[2] ) == "C3_ITEM" } )
   If Empty(_aCols2[_n2,nPosProduto])
      Return()
   EndIf
   DbSelectArea("SZ6") ; DBOrderNickname("SZ601")
   If !SZ6->(DbSeek(xFilial("SZ6")+_aCols2[_n2,nPosProduto]))
      Iw_MsgBox("Produto não possui títulos para Correção !","Incosistência","MSINFO")
      Return()
   EndIf
   DbSelectArea("SZ8");DBOrderNickname("SZ801")
   Define MsDialog _oDlg Title "Índices Correções" From U_C(000),U_C(000) To U_C(200),U_C(400) Pixel
   // Chamadas MsGet das Variaveis
   // fGetVar1()
   // Chamadas das GetDados do Sistema
   fGetDados4()
   Activate MsDialog _oDlg Centered On Init EnchoiceBar(_oDlg,{|| _nOpca := 1,_oDlg:End()},{|| _nOpca := 0,_oDlg:End()},,_aMyBtn)
   aCols := oGetDados1:aCols
   If _nOpca = 1
      DbSelectArea("SZ8");DBOrderNickname("SZ801")
      For x := 1 To Len(aCols)
         If SZ8->(DbSeek(xFilial("SZ8")+cA125Num+_acols2[_n2,nPosItem]+acols[x,01]))
            RecLock("SZ8",.F.)
         Else
            RecLock("SZ8",.T.)
            SZ8->Z8_FILIAL := xFilial("SZ8")
            SZ8->Z8_CONTRAT := cA125Num
            SZ8->Z8_ITEMCT := _acols2[_n2,nPosItem]
            SZ8->Z8_ITEM := acols[x,01]
         EndIf
         SZ8->Z8_TITULO := acols[x,02]
         SZ8->Z8_TOLERAN := acols[x,03]
         //  SZ8->Z8_INDICE := acols[x,04]
         //  SZ8->Z8_MODO := acols[x,05]
         SZ8->Z8_MODO := acols[x,04]
         MsUnLock()
      Next
   EndIf
   aCols := _aCols2
   aHeader := _aHeader2
   n  := _n2
Return(.T.)
Static Function fGetDados4()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: FGETDADOS4()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   // Variaveis deste Form
   Local nX   := 0
   //Local aCpoGDa       := {"Z8_ITEM","Z8_TITULO","Z8_TOLERAN","Z8_INDICE","Z8_MODO"}
   Local aCpoGDa       := {"Z8_ITEM","Z8_TITULO","Z8_TOLERAN","Z8_MODO"}
   // Vetor com os campos que poderao ser alterados
   Local aAlter        := aCpoGDa
   Local nSuperior     := U_C(015)           // Distancia entre a MsNewGetDados e o extremidade superior do objeto que a contem
   Local nEsquerda     := U_C(000)           // Distancia entre a MsNewGetDados e o extremidade esquerda do objeto que a contem
   Local nInferior     := U_C(100)           // Distancia entre a MsNewGetDados e o extremidade inferior do objeto que a contem
   Local nDireita      := U_C(200)           // Distancia entre a MsNewGetDados e o extremidade direita  do objeto que a contem
   // Posicao do elemento do vetor aRotina que a MsNewGetDados usara como referencia
   Local nOpc          := GD_INSERT+GD_DELETE+GD_UPDATE
   Local cLinhaOk      := "u_HELA140LOK" //"AllwaysTrue"    // Funcao executada para validar o contexto da linha atual do aCols
   Local cTudoOk       := "u_HELA140TOK" //"AllwaysTrue"    // Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)
   Local cIniCpos      := ""       // Nome dos campos do tipo caracter que utilizarao incremento automatico.
   // Este parametro deve ser no formato "+<nome do primeiro campo>+<nome do segundo campo>+..."
   Local nFreeze       := 000              // Campos estaticos na GetDados.
   Local nMax          := 010              // Numero maximo de linhas permitidas. Valor padrao 99
   Local cCampoOk      := "AllwaysTrue"    // Funcao executada na validacao do campo
   Local cSuperApagar  := ""               // Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
   Local cApagaOk      := "AllwaysFalse"    // Funcao executada para validar a exclusao de uma linha do aCols
   // Objeto no qual a MsNewGetDados sera criada
   Local oWnd          := _oDlg
   // Carrega aHeader
   DbSelectArea("SX3")
   SX3->(DbSetOrder(2)) // Campo
   For nX := 1 To Len(aCpoGDa)
      If SX3->(DbSeek(aCpoGDa[nX]))
         Aadd(aHeader,{ AllTrim(X3Titulo()) ,;
         SX3->X3_CAMPO  ,;
         SX3->X3_PICTURE  ,;
         SX3->X3_TAMANHO  ,;
         SX3->X3_DECIMAL  ,;
         SX3->X3_VALID  ,;
         SX3->X3_USADO  ,;
         SX3->X3_TIPO  ,;
         SX3->X3_F3    ,;
         SX3->X3_CONTEXT  ,;
         SX3->X3_CBOX  ,;
         SX3->X3_RELACAO })
      EndIf
   Next nX
   // Carregue aqui a Montagem da sua aCol
   aAux := {}
   For nX := 1 To Len(aCpoGDa)
      If DbSeek(aCpoGDa[nX])
         Aadd(aAux,CriaVar(SX3->X3_CAMPO))
      EndIf
   Next nX
   DbSelectArea("SZ8");DBOrderNickname("SZ801")
   nMax := 0
   If SZ8->(DbSeek(xFilial("SZ8")+cA125Num+_acols2[_n2,nPosItem]))
      Do While !EOF() .And.  SZ8->Z8_FILIAL + SZ8->Z8_CONTRAT + SZ8->Z8_ITEMCT = ;
         xFilial("SZ8") + cA125Num        + _acols2[_n2,nPosItem]
         nMax++
         //  AAdd(aCols,{SZ8->Z8_ITEM,SZ8->Z8_TITULO,SZ8->Z8_TOLERAN,SZ8->Z8_INDICE,SZ8->Z8_MODO,.F.})
         AAdd(aCols,{SZ8->Z8_ITEM,SZ8->Z8_TITULO,SZ8->Z8_TOLERAN,SZ8->Z8_MODO,.F.})
         SZ8->(DbSkip())
      EndDo
   Else
      DbSelectArea("SZ6") ; DBOrderNickname("SZ601")
      If SZ6->(DbSeek(xFilial("SZ6")+_aCols2[_n2,nPosProduto]))
         Do While !Eof() .And. SZ6->Z6_PRODUTO = _aCols2[_n2,nPosProduto]
            nMax++
            If SZ6->Z6_ITEM <> "00" .And. !Empty(SZ6->Z6_TITULO)
               AAdd(aCols,{SZ6->Z6_ITEM,SZ6->Z6_TITULO,SZ6->Z6_TOLERAN,SZ6->Z6_MODO,.F.})
               //    AAdd(aCols,{SZ6->Z6_ITEM,SZ6->Z6_TITULO,0,"",.F.})
            EndIf
            SZ6->(DbSkip())
         EndDo
      EndIf
   EndIf
   n := 1
   oGetDados1:= MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOpc,cLinhaOk,cTudoOk,cIniCpos,aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oWnd,aHeader,aCols)
Return()
User Function HELA140LOK()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: HELA140LOK()
   //INICIO: 08/06/09 - Bridi
   //APL001: Valida Campo Z8_MODO
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local lRet := .T.
   If acols[n,04] = "4"
      DbSelectArea("SZ7") ; DBOrderNickname("SZ701")
      If !SZ7->(DbSeek(xFilial("SZ7")+_aCols2[_n2,nPosProduto]+acols[n,01]))
         Iw_MsgBox( "Produto não possui Tabela Conversão!"+Chr(13)+Chr(10)+;
         "Cadastre a Tabela de Conversão em AlteraçãodeProdutos.",;
         "Incosistência",;
         "MSINFO")
         lRet := .F.
      EndIf
   EndIf
Return(lRet)
User Function HELA140TOK()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: HELA140TOK()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local lRet := .T.
   Local x := 0
   For x := 1 To len(aCols)
      alert(acols[x,04])
      If acols[x,04] = "4"
         DbSelectArea("SZ7") ; DBOrderNickname("SZ701")
         If !SZ7->(DbSeek(xFilial("SZ7")+_aCols2[_n2,nPosProduto]+acols[x,01]))
            Iw_MsgBox( "Produto " + _aCols2[_n2,nPosProduto] + "não possui Tabela Conversão!"+Chr(13)+Chr(10)+;
            "Cadastre a Tabela de Conversão em AlteraçãodeProdutos.",;
            "Incosistência",;
            "MSINFO")
            lRet := .F.
         EndIf
      EndIf
   Next
Return(lRet)
Static Function mstvar140()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: MSTVAR140()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local oDlg
   Local cMemo
   Local oFont
   DEFINE FONT oFont NAME "Courier New" SIZE 7,14   //6,15
   cMemo := "Variaveis Disponibilizadas para Uso nos Campos Formula:                                      "+chr(13)+char(10)+chr(13)+char(10)
   cMemo += "- nBase....: Valor da Base para o desconto. É atualizada antes da execucao da Formula do Desconto em cada Item de Desconto."+chr(13)+char(10)
   cMemo += "- nIndice..: Indice a ser aplicado no Desconto. Pelas Regras do Produto e/ou Contrato. É atualizada antes da execucao da Formula do Desconto em cada Item de Desconto. "+chr(13)+char(10)
   cMemo += "- nQtdeCorr: Valor do Peso do Produto Corrigido. É atualizada apos a execucao da Formula do Desconto em cada Item de Desconto.     "+chr(13)+char(10)
   cMemo += "- nQtdeOrig: Valor do Peso do Produto Original. Informado no Item da Autorizacao de Entrega.   "+chr(13)+char(10)
   cMemo += "- nTotDsc..: Valor Total dos Descontos. É atualizada apos a execucao da Formula do Desconto em cada Item de Desconto.     "+chr(13)+char(10)
   cMemo += "- nDsc??...: Valor do Desconto do Item. (?? posicao do Item que se faz referencia (de 01 a 10)). É atualizada apos a execucao da Formula do Item de Desconto representado no ??.   "+chr(13)+char(10)
   DEFINE MSDIALOG oDlg TITLE "Definição das Variáveis" From 3,0 to 340,550 PIXEL
   @ 5,5 GET oMemo  VAR cMemo MEMO SIZE 267,145 WHEN .F. OF oDlg PIXEL
   oMemo:oFont:=oFont
   DEFINE SBUTTON  FROM 153,230 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL
   ACTIVATE MSDIALOG oDlg CENTER
Return
User Function HELR010()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: HELR010()
   //INICIO: 28/05/09
   //APL001: relatorio extrato contrato
   //CHM001: menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1  := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2  := "de acordo com os parametros informados pelo usuario."
   Local cDesc3  := "Extrato Fornecedores"
   Local cPict  := ""
   Local titulo  := "Extrato Fornecedores"
   Local Cabec1  := ""
   Local Cabec2  := ""
   Local imprime  := .T.
   Local aOrd  := {}
   Local nn := 0 
   Private nLin  := 80
   Private lEnd  := .F.
   Private lAbortPrint := .F.
   Private CbTxt  := ""
   Private limite  := 220
   Private tamanho  := "G"
   Private nomeprog := "HELR010"
   Private nTipo  := 15
   Private aReturn  := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey := 0
   Private cbtxt  := Space(10)
   Private cbcont  := 00
   Private CONTFL  := 01
   Private m_pag  := 01
   Private wnrel  := "HELR010"
   Private cString  := ""
   Private aPerg :={}
   Private aDados  := {}
   Private aNotas  := {}
   Private cEol  := Chr(13) + Chr(10)
   Private cPerg     := "HELR010   "
   //               1          2                     3       4   5    6      7       8   9    0   1 2
   //..   Grupo    Ordem  Perguntas          Variavel Tipo Tam Dec  Variavel  GSC  F3
   aAdd( aPerg , { "01", "Contrato De"      , "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G","" ,"","",0})
   aAdd( aPerg , { "02", "Contrato Ate"         , "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G","" ,"","",0})
   aAdd( aPerg , { "03", "Fornecedor De"      , "mv_ch3", "C",  6 , 0 ,"MV_PAR03","G","SA2","","",0})
   aAdd( aPerg , { "04", "Loja De"            , "mv_ch4", "C",  2 , 0 ,"MV_PAR04","G","" ,"","",0})
   aAdd( aPerg , { "05", "Fornecedor Ate"     , "mv_ch5", "C",  6 , 0 ,"MV_PAR05","G","SA2","","",0})
   aAdd( aPerg , { "06", "Loja Ate"           , "mv_ch6", "C",  2 , 0 ,"MV_PAR06","G","" ,"","",0})
   aAdd( aPerg , { "07", "Produto De"         , "mv_ch7", "C", 15 , 0 ,"MV_PAR07","G","SB1","","",0})
   aAdd( aPerg , { "08", "Produto Ate"        , "mv_ch8", "C", 15 , 0 ,"MV_PAR08","G","SB1","","",0})
   aAdd( aPerg , { "09", "Emissao De"         , "mv_ch9", "D",  8 , 0 ,"MV_PAR09","G","" ,"","",0})
   aAdd( aPerg , { "10", "Emissao Ate"        , "mv_chA", "D",  8 , 0 ,"MV_PAR10","G","" ,"","",0})
   aAdd( aPerg , { "11", "Peso O ou Vlr Unit?" , "mv_chB", "C",  1 , 0 ,"MV_PAR11","C","" ,"Peso O.","Valor U.",1})
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO   With cPerg  ,  X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_F3   WITH APERG[nn,09],;
         X1_DEF01   WITH APERG[nn,10], X1_DEF02   WITH APERG[nn,11],  X1_PRESEL  WITH APERG[nn,12]
         MsUnlock()
      End
   Next
   If !Pergunte(cPerg,.T.)
      Return
   Endif
   //-----------
   dbselectarea("SC3")
   dbsetorder(1)
   dbseek(xfilial("SC3")+mv_par01)
   if found()
      nquje:=0
      do while !eof() .and. mv_par01==sc3->c3_num
         nquje:=nquje+sc3->c3_quje
         dbskip()
      enddo
      if nquje<=0
         alert("O Contrato ainda não teve movimento DE NOTAS !")
      endif
   
   endif
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   Processa({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: RUNREPORT(CABE
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local vFornece:=""
   Local cFiltro2 := ' '
   aDados := {}
   aNotas := {}
   aTitulos:= {}
   nQtdCon := 0
   
   nContFin:=0
   dbselectarea("SC3")
   dbsetorder(1)
   IF Empty(mv_par01)
      mv_par01 := Alltrim(mv_par02)
   ENDIF
   dbseek(xFilial("SC3")+mv_par01)
   vFornece:=sc3->c3_fornece
   // Obtem saldos de PA
   cFiltro := Filtra()
   cQuery:="SELECT E2_CONTRA,E2_PREFIXO, E2_NUM, E2_PARCELA, E2_FORNECE, E2_VALOR, E2_SALDO, E2_VALLIQ, E2_EMISSAO, E2_VENCREA, E2_TIPO"
   cQuery+=" FROM SE2010 E2"
   cQuery+=" WHERE E2.D_E_L_E_T_=' '"
   cQuery+=" AND E2_FILIAL='"+xFilial("SE2")+"'"
   cQuery+=" AND E2_TIPO='PA'"
   //cQuery+=" AND E2_BAIXA<>''"ç
   //cQuery+=" AND E2_SALDO>0"
   cQuery +=" and E2_EMISSAO  >='"+dtos(MV_PAR09)+"'"
   cQuery +=" and E2_EMISSAO  <='"+dtos(MV_PAR10)+"'"
   cQuery+=" AND E2_CONTRA>='"+mv_par01+"'"
   cQuery+=" AND E2_CONTRA<='"+mv_par02+"'"
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"MACPAS",.T.,.T.)
   DBSELECTAREA("MACPAS")
   DBGOTOP()
   Do While !MACPAS->(EOF())
   	if ! MACPAS->E2_CONTRA $ cFiltro
   		MACPAS->(dbSkip())
   		loop
   	endif
      AAdd(aTitulos,{ MACPAS->E2_NUM,;   //-- 01
      MACPAS->E2_PARCELA,; //-- 02
      MACPAS->E2_TIPO,;    //-- 03
      STOD(MACPAS->E2_EMISSAO),; //-- 04
      STOD(MACPAS->E2_VENCREA),; //-- 05
      MACPAS->E2_VALOR,;   //-- 06
      CTOD(''),;  //-- 07
      'PA',;   //-- 08
      0,;   //-- 09
      '',; //-- 10
      '',; //-- 11
      'ADIANTAMENTO',;  //-- 12
      '',;   //-- 13
      '',; //-- 14
      '',;   //-- 15
      '',;  //-- 16
      MACPAS->E2_SALDO,;    //-- 17
      MACPAS->E2_VALLIQ;   //-- 18
      })
      nContFin++                                                                                                      
      MACPAS->(DbSkip())
   EndDo
   DBSELECTAREA("MACPAS")
   DBCLOSEAREA()
   if len(cFiltro) > 4
   		cFiltro2 := "'"+strtran(Substr(alltrim(cFiltro),2) ,'#' ,"','")+"'"
   endif 
   if empty (cFiltro2)
   		alert('Contratos não encontrados ')
   		return 
   endif 

   IF TcCanOpen("TRB01")
      TCDelFile("TRB01")
   Endif
   
   // verifica se existem NFs de devolucao para deduzir do contrato - machado 30/09/09
   cQuery:="SELECT D2.D2_EMISSAO, D2.D2_PEDIDO, D2.D2_DOC, D2.D2_QUANT, D2.D2_TOTAL, D2.D2_SERIE, D2.D2_CLIENTE, D2.D2_LOJA"
   cQuery+=" FROM SD2010 D2"
   cQuery+=" WHERE D2.D_E_L_E_T_<>'*'"
   cQuery+=" AND D2.D2_FILIAL='"+xFilial("SD2")+"'"
   cQuery+=" AND (D2.D2_TIPO='D' OR D2.D2_TIPO='B')"    // DEVOLUCAO
   cQuery+=" AND D2.D2_CLIENTE >='"+mv_par03+"' AND  D2.D2_CLIENTE <= '"+mv_par05+"'"
   cQuery+=" AND D2.D2_NFORI IN"
   cQuery+="  (SELECT D1.D1_DOC FROM SD1010 D1"
   cQuery+="  INNER JOIN SC7010 C7 ON (D1.D1_PEDIDO+D1.D1_ITEMPC=C7.C7_NUM+C7.C7_ITEM)"
   cQuery+="  WHERE D1.D_E_L_E_T_<>'*'"
   cQuery+="  AND C7.C7_NUMSC IN ("+cFiltro2+")"
   //cQuery+="  AND C7.C7_NUMSC<='"+mv_par02+"'"
   cQuery+="  AND D1.D1_FILIAL='"+xFilial("SD1")+"')"
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"MAC01",.T.,.T.)
   cQuery:="SELECT "
   CQUERY+=" D1_FORNECE, D1_SERIE, D1_DOC, D1_ITEM, D1_EMISSAO, D1_TOTAL, D1_VALFRE, D1_CF"
   CQUERY+=" ,C7_NUM, C7_ITEM, C7_PRODUTO, C7_DESCRI, C7_QUANT, C7_QTDORIG, C7_QTDNF, C7_QTDENT, C7_QTDCOR, C7_PRECO"
   CQUERY+=" ,C3_NUM, C3_ITEM, C3_EMISSAO,  C3_QUANT"
   CQUERY+=" ,F1_VALBRUT"
   CQUERY+=" ,A2_COD, A2_LOJA, A2_NOME, A2_MUN"
   CQUERY+=" FROM SD1010 SD1"
   CQUERY+=" INNER JOIN SC7010 SC7 ON D1_PEDIDO=C7_NUM"
   CQUERY+=" INNER JOIN SC3010 SC3 ON C7_NUMSC=C3_NUM"
   CQUERY+=" INNER JOIN SF1010 F1  ON (D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE=F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE)"
   CQUERY+=" INNER JOIN SA2010 SA2 ON D1_FORNECE=A2_COD"
   CQUERY+=" WHERE D1_FILIAL='"+xfilial("SD1")+"'"
   CQUERY+=" AND C3_FILIAL='" +xfilial("SC3")+"'"
   CQUERY+=" AND C7_FILIAL='" +xfilial("SC7")+"'"
   CQUERY+=" AND C7_TIPO='2'"
   CQUERY+=" AND (C3_NUM >='" +mv_par01+"' AND C3_NUM<='"    +mv_par02+"')"
   CQUERY+=" AND (C3_FORNECE>='"+mv_par03+"' AND C3_FORNECE<='"+mv_par05+"')"
   CQUERY+=" AND (C3_LOJA >='" +mv_par04+"' AND C3_LOJA<='"     +mv_par06+"')"
   CQUERY+=" AND (C3_PRODUTO>='"+mv_par07+"' AND C3_PRODUTO<='"  +mv_par08+"')"
   CQUERY+=" AND (C3_EMISSAO>='"+dtos(mv_par09)+"' AND C3_EMISSAO<='"+dtos(mv_par10)+"')"
      CQUERY+=" AND (D1_EMISSAO >='"+dtos(mv_par09)+"' AND D1_EMISSAO <='"+dtos(mv_par10)+"')"
   CQUERY+=" AND SD1.D_E_L_E_T_=''"
   CQUERY+=" AND SC7.D_E_L_E_T_=''"
   CQUERY+=" AND SC3.D_E_L_E_T_=''"
   CQUERY+=" AND F1.D_E_L_E_T_ =''"
   CQUERY+=" AND SA2.D_E_L_E_T_=''"
   if ! empty (mv_par01)
	   // 02/06/2016 trecho a seguir foi implementado PARA ATENDER CONTRATO 1325 QUE TEVE FRETE DESMEMBRADO NA NOTA NO MEIO DA TRANSAÇÃO.
	   // CQUERY+=" ORDER BY A2_COD, A2_LOJA, C3_EMISSAO, C3_NUM, C3_ITEM, C3_PRODUTO, D1_EMISSAO, D1_SERIE, D1_DOC, D1_ITEM"
	   CQUERY+="    UNION"
	   CQUERY+=" SELECT  D1_FORNECE, D1_SERIE, D1_DOC, D1_ITEM, D1_EMISSAO, D1_TOTAL, D1_VALFRE, D1_CF "
	   CQUERY+="  ,'' AS C7_NUM, '' AS C7_ITEM, '' AS C7_PRODUTO, '' AS C7_DESCRI, 0 AS C7_QUANT, 0 AS C7_QTDORIG, 0 AS C7_QTDNF, 0 AS C7_QTDENT, 0 AS C7_QTDCOR, 0 AS C7_PRECO "
	   CQUERY+="  ,'' AS C3_NUM, '' AS C3_ITEM, '' AS C3_EMISSAO, 0 AS C3_QUANT "
	   CQUERY+="  ,F1_VALBRUT"
	   CQUERY+="  ,A2_COD, A2_LOJA, A2_NOME, A2_MUN "
	   CQUERY+="  FROM SD1010 SD1 "
	   CQUERY+="  INNER JOIN SF1010 F1  ON (D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE=F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE) "
	   CQUERY+="  INNER JOIN SA2010 SA2 ON D1_FORNECE=A2_COD "
	   CQUERY+="  WHERE D1_FILIAL='01' "
	   CQUERY+="  AND SD1.D_E_L_E_T_='' "
	   CQUERY+="  AND F1.D_E_L_E_T_ ='' "
	   CQUERY+="  AND SA2.D_E_L_E_T_='' "
	   CQUERY+="  AND D1_TICKET="+alltrim(str(val(mv_par01),6,0))
	   CQUERY+="  ORDER BY A2_COD, A2_LOJA, C3_EMISSAO, C3_NUM, C3_ITEM, C7_PRODUTO, D1_EMISSAO, D1_SERIE, D1_DOC, D1_ITEM"
	   CQUERY+="  ,D1_FORNECE, D1_TOTAL, D1_VALFRE "
	   CQUERY+="  ,C7_NUM, C7_ITEM, C7_DESCRI, C7_QUANT, C7_QTDORIG, C7_QTDNF, C7_QTDENT, C7_QTDCOR, C7_PRECO "
	   CQUERY+="  ,C3_QUANT "
	   CQUERY+="  ,F1_VALBRUT "
	   CQUERY+="  ,A2_NOME, A2_MUN "
   endif 
   //memowrite("c:\temp\helr010.txt", cquery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB01",.T.,.T.)
   TcSetField("TRB01","C3_EMISSAO" ,"D",08,00)
   TcSetField("TRB01","D1_EMISSAO" ,"D",08,00)
   DbSelectArea("TRB01")
   Count To nRecTrb01
   if nRecTrb01==0
      alert("Parametros inválidos !")
      dbclosearea()
      DbSelectArea("MAC01")
      dbclosearea()
      Return .t.
   endif
   ProcRegua(nRecTrb01)
   DbGoTop()
   If !TRB01->(EOF())
      AAdd(aDados,{ TRB01->A2_COD,;
      TRB01->A2_LOJA,;
      TRB01->A2_NOME,;
      TRB01->A2_MUN,;
      TRB01->C3_NUM,;
      TRB01->C3_ITEM,;
      TRB01->C3_EMISSAO,;
      TRB01->C7_PRODUTO,;
      TRB01->C7_DESCRI,;
      TRB01->D1_TOTAL })
      nQtdCon := TRB01->C3_QUANT
      Do While !TRB01->(EOF())
         cMsg:=transform(TRB01->f1_valbrut,"@E 9,999,999.99")
         If TRB01->C3_NUM <> aDados[01,05] .Or.;
            TRB01->C3_ITEM <> aDados[01,06]
            //ImprimeItem()
            //aDados  := {}
            //aNotas  := {}
            //nQtdCon := 0
            AAdd(aDados,{ TRB01->A2_COD,;
            TRB01->A2_LOJA,;
            TRB01->A2_NOME,;
            TRB01->A2_MUN,;
            TRB01->C3_NUM,;
            TRB01->C3_ITEM,;
            TRB01->C3_EMISSAO,;
            TRB01->C7_PRODUTO,;
            TRB01->C7_DESCRI,;
            TRB01->D1_TOTAL})
         EndIf
         aDescontos  := {}
         if !empty(TRB01->C7_NUM)
            cQuery := "SELECT Z9_ITEM,Z9_TITULO, Z9_MEDICAO, Z9_DESCONT " + cEol
            cQuery += "FROM " + RetSqlName("SZ9") + " SZ9 " + cEol
            cQuery += "WHERE Z9_FILIAL  = '" + xFilial("SD1") + "' " + cEol
            cQuery += "AND Z9_PEDIDO  = '" + TRB01->C7_NUM  + "' " + cEol
            cQuery += "AND Z9_ITEMPC  = '" + TRB01->C7_ITEM + "' " + cEol
            cQuery += "AND SZ9.D_E_L_E_T_ = '' " + cEol
            cQuery += "GROUP BY Z9_ITEM,Z9_TITULO, Z9_MEDICAO, Z9_DESCONT " + cEol
            //MemoWrite("HELR010B.SQL",cQuery) //- Retirar apos Homologacao
            DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB02",.T.,.T.)
            Do While !TRB02->(EOF())
               AAdd(aDescontos,{TRB02->Z9_TITULO,TRB02->Z9_MEDICAO,TRB02->Z9_DESCONT})
               TRB02->(DbSkip()) // Avanca o ponteiro na Area Selecionada
            EndDo
            DBSELECTAREA("TRB02")
            DbCloseArea()
         endif
         cQuery := "SELECT E2_NUM, E2_PARCELA, E2_TIPO, E2_EMISSAO, E2_VENCREA, E2_BAIXA, E2_VALOR, E5_VALOR, E2_SALDO, E2_VALLIQ," + cEol
         cQuery += "  ISNULL((E5_VALOR - E5_VLDESCO + E5_VLJUROS + E5_VLMULTA + E5_VLCORRE),0) AS TB_BXREAL, "
         cQuery += "  ISNULL(E5_MOTBX,'') AS TB_MOTBX, "
         cQuery += "  ISNULL(E5_VALOR,0) AS TB_VLRBX, "
         cQuery += "  ISNULL(E5_DATA,'') AS TB_DATABX, "
         cQuery += "  ISNULL(E5_DOCUMEN,'') AS TB_DOCUMEN, "
         cQuery += "  ISNULL(E5_TIPODOC,'') AS TB_TIPODOC, "
         cQuery += "  ISNULL(E5_HISTOR,'') AS TB_HISTOR, "
         cQuery += "  ISNULL(E5_BANCO,'') AS TB_BANCO, "
         cQuery += "  ISNULL(E5_AGENCIA,'') AS TB_AGENCIA, "
         cQuery += "  ISNULL(E5_CONTA,'') AS TB_CONTA, "
         cQuery += "  ISNULL(E5_NUMCHEQ,'') AS TB_NUMCHEQ "
         cQuery += " FROM " + RetSqlName("SE2") + " SE2 " + cEol
         cQuery += " LEFT JOIN " + RetSqlName("SE5") + " SE5 " + cEol
         cQuery += " ON  E5_FILIAL  = '" + xFilial("SE5")    + "' " + cEol
         cQuery += " AND E5_PREFIXO  = E2_PREFIXO " + cEol
         cQuery += " AND E5_NUMERO  = E2_NUM " + cEol
         cQuery += " AND E5_TIPO   = E2_TIPO " + cEol
         cQuery += " AND E5_CLIFOR  = E2_FORNECE " + cEol
         cQuery += " AND E5_LOJA   = E2_LOJA " + cEol
         cQuery += " AND E5_MOTBX  IN ('CMP','NOR','DEB','FAT') "+ cEol
         cQuery += " AND E5_TIPODOC  IN ('CP','BA','DC','JR','MT','VL','PA') "+ cEol
         cQuery += " AND SE5.D_E_L_E_T_ = '' " + cEol
         cQuery += " WHERE E2_FILIAL  = '" + xFilial("SE2")  + "' " + cEol
         cQuery += " AND E2_NUM   = '" + TRB01->D1_DOC   + "' " + cEol
         cQuery += " AND E2_PREFIXO  = '" + TRB01->D1_SERIE + "' " + cEol
         cQuery += " AND E2_FORNECE  = '" + TRB01->A2_COD   + "' " + cEol
         cQuery += " AND E2_LOJA   = '" + TRB01->A2_LOJA  + "' " + cEol
         cQuery += " AND SE2.D_E_L_E_T_ = '' " + cEol
         DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB02",.T.,.T.)
         TcSetField("TRB02","E2_EMISSAO" ,"D",08,00)
         TcSetField("TRB02","E2_VENCREA" ,"D",08,00)
         TcSetField("TRB02","TB_DATABX"  ,"D",08,00)
         Do While !TRB02->(EOF())
            AAdd(aTitulos,{ TRB02->E2_NUM,;   //-- 01
            TRB02->E2_PARCELA,; //-- 02
            TRB02->E2_TIPO,;    //-- 03
            TRB02->E2_EMISSAO,; //-- 04
            TRB02->E2_VENCREA,; //-- 05
            TRB02->E2_VALOR,;   //-- 06
            TRB02->TB_DATABX,;  //-- 07
            TRB02->TB_MOTBX,;   //-- 08
            TRB02->TB_VLRBX,;   //-- 09
            TRB02->TB_DOCUMEN,; //-- 10
            TRB02->TB_TIPODOC,; //-- 11
            TRB02->TB_HISTOR,;  //-- 12
            TRB02->TB_BANCO,;   //-- 13
            TRB02->TB_AGENCIA,; //-- 14
            TRB02->TB_CONTA,;   //-- 15
            TRB02->TB_NUMCHEQ,;  //-- 16
            TRB02->E2_SALDO,;    //-- 17
            TRB02->E2_VALLIQ;   //-- 18
            })
            nContFin++
            TRB02->(DbSkip())
         EndDo
         DBSELECTAREA("TRB02")
         DbCloseArea()
         If nContFin = 0
            cMsg := "S/Financeiro "
         EndIf
         AAdd(aNotas,{ TRB01->D1_SERIE,;  //-- 01
         TRB01->D1_DOC,;   //-- 02
         TRB01->D1_ITEM,;  //-- 03
         TRB01->D1_EMISSAO,;  //-- 04
         TRB01->C7_NUM,;   //-- 05
         TRB01->C7_QUANT,;  //-- 06
         TRB01->C7_QTDORIG,;  //-- 07
         TRB01->C7_QTDNF,;  //-- 08
         TRB01->C7_QTDENT,;  //-- 09
         IF(mv_par11==1,TRB01->C7_QTDCOR,TRB01->C7_PRECO),;  //-- 10
         aDescontos,;   //-- 11
         cMsg ,;              //-- 12
         TRB01->D1_TOTAL+trb01->d1_valfre,;       //-- 13
         TRB01->D1_CF})  //--14
         TRB01->(DbSkip())
      EndDo
   EndIf
   ImprimeItem()
   DBSELECTAREA("TRB01")
   DbCloseArea()
   DBSELECTAREA("MAC01")
   DbCloseArea()
   If aReturn[5]==1
      DbCommitAll()
      OurSpool(wnrel)
   Endif
   Ms_Flush()
Return()
//-----------------------------------------------------
Static Function ImprimeItem()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: IMPRIMEITEM()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nX, nI := 0
   Private nLin := 80
   Private cTitulo  := "Extrato Fornecedores"
   //                               1         2         3         4         5         6         7          8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
   //                     01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
   //                     99/99/99  999999  999999999   999.999   999.999   999.999     9,999,999.99   99,99 99.999| 99,99 99.999| 99,99 99.999| 99,99 99.999| 99,99 99.999| 99,99 99.999| 99,99 99.999| 99,99 99.999| 99,99 99.999| 99,99 99.999
   Private cCabNotas1 := "Emissao   Pedido  Nota        Peso      Peso      "+if(mv_par11==1,"Peso "    ,"Valor")
   Private cCabNotas2 := "                  Fiscal      Entrada   Origem    "+if(mv_par11==1,"Corrigido","Unitario ")
   cCabNotas1 := cCabNotas1+"       Vlr          |"
   cCabNotas2 := cCabNotas2+"   Nota F.      |     %     Kg|     %     Kg|     %     Kg|     %     Kg|     %     Kg|     %     Kg|     %     Kg|     %     Kg|     %     Kg|     %     Kg"
   Private cCabTitulos1:= "Contrato Documento Tipo   Emissão  Vencimento   Pagamento  Tp Baixa           Valor"
   Private cCabTitulos2:= ""
   For nX := 1 To Max(10,Len(aNotas[1,11]))
      If nX <= Len(aNotas[1,11]) .AND. Len(aNotas[1,11])>0
         cCabNotas1 += PadC(alltrim(aNotas[1,11][nX,01]),13,"-")+"|"
      Else
         cCabNotas1 += Space(13)+"|"
      EndIf
   Next
   aTotDesc:= {} //Totalizador de Descontos
   nTotEnt := 0 // Totalizador de Peso Entrada
   nTotOri := 0   // Totalizador de Peso de Origem
   nTotCor := 0 // Totalizador do Peso Corrigido
   nTotNEnt:= 0 // Valor total notas de entrada
   // SE HOUVERAM DEVOLUCOES, INCLUI NO ARRAY
   DBSelectArea("MAC01")
   DbGotop()
   VVALDEV:=0
   ntotdev:=0
   do while !MAC01->(EOF())
   	  
      AAdd(aNotas,{ ""               ,; //-- 01
      MAC01->D2_DOC    ,; //-- 02
      ""                ,; //-- 03
      stod(MAC01->D2_EMISSAO) ,; //-- 04
      MAC01->D2_PEDIDO   ,; //-- 05
      MAC01->D2_QUANT*-1  ,; //-- 06
      MAC01->D2_QUANT*-1  ,; //-- 07
      MAC01->D2_QUANT*-1  ,; //-- 08 origem
      0                   ,; //-- 09 entrada
      0                    ,; //-- 10 corrigido
      {}              ,; //-- 11
      "Devolucao"     ,; //-- 12
      MAC01->D2_TOTAL*-1, '' })  //-- 13, 14
      //verifica a situacao dos NDFs
      cQuery := "SELECT E2_NUM, E2_PARCELA, E2_TIPO, E2_EMISSAO, E2_VENCREA, E2_BAIXA, E2_VALOR, E2_SALDO, E2_VALLIQ," + cEol
      cQuery += "  ISNULL((E5_VALOR - E5_VLDESCO + E5_VLJUROS + E5_VLMULTA + E5_VLCORRE),0) AS TB_BXREAL, "
      cQuery += "  ISNULL(E5_MOTBX,'') AS TB_MOTBX, "
      cQuery += "  ISNULL(E5_VALOR,0) AS TB_VLRBX, "
      cQuery += "  ISNULL(E5_DATA,'') AS TB_DATABX, "
      cQuery += "  ISNULL(E5_DOCUMEN,'') AS TB_DOCUMEN, "
      cQuery += "  ISNULL(E5_TIPODOC,'') AS TB_TIPODOC, "
      cQuery += "  ISNULL(E5_HISTOR,'') AS TB_HISTOR, "
      cQuery += "  ISNULL(E5_BANCO,'') AS TB_BANCO, "
      cQuery += "  ISNULL(E5_AGENCIA,'') AS TB_AGENCIA, "
      cQuery += "  ISNULL(E5_CONTA,'') AS TB_CONTA, "
      cQuery += "  ISNULL(E5_NUMCHEQ,'') AS TB_NUMCHEQ "
      cQuery += " FROM " + RetSqlName("SE2") + " SE2 " + cEol
      cQuery += " LEFT JOIN " + RetSqlName("SE5") + " SE5 " + cEol
      cQuery += " ON  E5_FILIAL  = '" + xFilial("SE5")    + "' " + cEol
      cQuery += " AND E5_PREFIXO  = E2_PREFIXO " + cEol
      cQuery += " AND E5_NUMERO  = E2_NUM " + cEol
      cQuery += " AND E5_TIPO   = E2_TIPO " + cEol
      cQuery += " AND E5_CLIFOR  = E2_FORNECE " + cEol
      cQuery += " AND E5_LOJA   = E2_LOJA " + cEol
      cQuery += " AND SE5.D_E_L_E_T_ = '' " + cEol
      cQuery += " WHERE E2_FILIAL  = '" + xFilial("SE2")  + "' " + cEol
      cQuery += " AND E2_NUM   = '" + mac01->D2_DOC   + "' " + cEol
      cQuery += " AND E2_PREFIXO  = '" + mac01->d2_SERIE + "' " + cEol
      cQuery += " AND E2_FORNECE  = '" + mac01->D2_CLIENTE + "' " + cEol
      cQuery += " AND E2_LOJA   = '" + mac01->D2_LOJA  + "' " + cEol
      cQuery += " AND SE2.D_E_L_E_T_ = '' " + cEol
      DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB02",.T.,.T.)
      TcSetField("TRB02","E2_EMISSAO" ,"D",08,00)
      TcSetField("TRB02","E2_VENCREA" ,"D",08,00)
      TcSetField("TRB02","TB_DATABX"  ,"D",08,00)
      nContFin:=0
      Do While !TRB02->(EOF())
         AAdd(aTitulos,{ TRB02->E2_NUM ,;  //-- 01
         TRB02->E2_PARCELA  ,;  //-- 02
         TRB02->E2_TIPO   ,;  //-- 03
         TRB02->E2_EMISSAO  ,;  //-- 04
         TRB02->E2_VENCREA  ,;  //-- 05
         TRB02->E2_VALOR*-1 ,;  //-- 06
         TRB02->TB_DATABX  ,;  //-- 07
         TRB02->TB_MOTBX  ,;  //-- 08
         TRB02->TB_VLRBX  ,;  //-- 09
         TRB02->TB_DOCUMEN  ,;  //-- 10
         TRB02->TB_TIPODOC  ,;  //-- 11
         TRB02->TB_HISTOR  ,;  //-- 12
         TRB02->TB_BANCO  ,;  //-- 13
         TRB02->TB_AGENCIA  ,;  //-- 14
         TRB02->TB_CONTA  ,;  //-- 15
         TRB02->TB_NUMCHEQ,;   //-- 16
         TRB02->E2_SALDO,;    //-- 17
         TRB02->E2_VALLIQ;   //-- 18
         })
         nContFin++
         TRB02->(DbSkip()) // Avanca o ponteiro na Area Selecionada
      EndDo
      DBSELECTAREA("TRB02")
      DbCloseArea()
      VVALDEV+=MAC01->D2_TOTAL
      ntotdev+=mac01->D2_QUANT
      MAC01->(DbSkip())
   enddo
   For nI := 1 To Len(aNotas)
      If nLin > 58
         nLin := Sf_CabecPrin(cTitulo,NomeProg) + 1
         nLin := Sf_CabecSec(cCabNotas1,cCabNotas2,nLin) + 1
      EndIf
      @ nLin  , 000 PSay DTOC(aNotas[nI,04])
      @ nLin  , 010 PSay aNotas[nI,05]
      @ nLin  , 018 PSay padl(alltrim(aNotas[nI,02]),9)
      @ nLin  , 030 PSay TransForm(aNotas[nI,09],"@E 999,999")
      @ nLin  , 040 PSay TransForm(aNotas[nI,08],"@E 999,999")
      if mv_par11==1
         @ nLin  , 050 PSay TransForm(aNotas[nI,10],"@E 999,999")
      else
         @ nLin  , 050 PSay TransForm(aNotas[nI,10],"R$ 9999.99")
      endif
      @ nLin  , 062 PSay aNotas[nI,12]+" |"
      notamae:=.f.
      IF ANOTAS[NI,09]+ANOTAS[NI,10]==0 .AND. SUBSTR(ANOTAS[NI,14],2,3)=='926' // peso de entrada + corrigido = 0 E CFOP X926
         dbselectarea("SF4")
         dbsetorder(1)
         notamae:=.t.
      endif
      if !notamae
         nTotCor += aNotas[nI,10]
         nTotEnt += aNotas[nI,09]
         nTotOri += aNotas[nI,08]
         nTotNEnt+= aNotas[nI,13]
      endif
      nCol := 77
      For nX := 1 To Len(aNotas[nI,11])
         @ nLin , nCol PSay TransForm(aNotas[nI,11][nX,02],"@E 99.99")
         nCol += 6
         @ nLin , nCol PSay TransForm(aNotas[nI,11][nX,03],"@E 99,999")+"|"
         nCol += 8
         _nN := ascan(aTotDesc,{|x| x[1] == aNotas[nI,11][nX,01]})
         If _nN > 0
            aTotDesc[_nN,02] += aNotas[nI,11][nX,03]
         Else
            aadd(aTotDesc,{aNotas[nI,11][nX,01],aNotas[nI,11][nX,03]})
         Endif
      Next
      nlin++
   Next
   nLin := Sf_CabecSec(cCabTitulos1,cCabTitulos2,nLin) + 1
   nVlrPag:=0   // duplicatas pagas PA
   nvlrBai:=0   // dups pagas
   nVlrAbe:=0   // duplicatas em aberto
   nvlradi:=0  // adiantamento aplicavel
   For nI := 1 To Len(aTitulos)
      If nI == 1 .or. nlin==14
         @ nLin  , 009 PSay Repl("-",140)
         SomaLinha()
         @ nLin  , 022 PSay "**** D E M O N S T R A T I V O    F I N A N C E I R O ****"
         SomaLinha()
         @ nLin  , 009 PSay "Documento"
         @ nLin  , 021 PSay "Tipo"
         @ nLin  , 027 PSay "Emissao"
         @ nLin  , 041 PSay "Vencimento"
         @ nLin  , 055 PSay "Pagamento"
         @ nLin  , 069 PSay "Valor NF"
         @ nLin  , 083 PSay "Valor Baixa"
         @ nLin  , 100 PSay "Tipo Baixa"
         SomaLinha()
         @ nLin  , 009 PSay Repl("-",140)
         SomaLinha()
      Endif
      @ nLin  , 009 PSay aTitulos[nI,01]
      @ nLin  , 021 PSay aTitulos[nI,03]
      @ nLin  , 027 PSay DTOC(aTitulos[nI,04])
      @ nLin  , 041 PSay DTOC(aTitulos[nI,05])
      @ nLin  , 055 PSay DTOC(aTitulos[nI,07])
      @ nLin  , 069 PSay TransForm(aTitulos[nI,06],"@E 999,999,999.99")
      @ nLin  , 083 PSay TransForm(aTitulos[nI,09],"@E 999,999,999.99")
      If  aTitulos[nI,08] = 'CMP'
         // COMPENSAÇÕES APLICADAS
         @ nLin  , 100 Psay aTitulos[nI,08]+"  "+AllTrim(aTitulos[nI,10]) + " - " + AllTrim(aTitulos[nI,12])
         nvlrbai+=aTitulos[nI,09]
         IF substr(aTitulos[nI,10],15,3)<>'NDF' .and. aTitulos[nI,03]<>'NDF'
            nvlradi-=aTitulos[nI,09]
         endif
         nVlrAbe+=aTitulos[nI,17]
      elseif aTitulos[nI,08] = 'PA'
         // pas adiantados
         nvlrpag+=aTitulos[nI,06]
         nvlradi+=aTitulos[nI,06]
      Else
         // notas
         @ nLin  , 100 Psay aTitulos[nI,08]+"  "+AllTrim(aTitulos[nI,13]) + "-"   +;
         AllTrim(aTitulos[nI,14]) + "-"   +;
         AllTrim(aTitulos[nI,15]) + "-"   +;
         AllTrim(aTitulos[nI,16]) + " - " +;
         AllTrim(aTitulos[nI,12])
         if !empty(aTitulos[nI,07])
            nVlrbai+=aTitulos[nI,09]
         endif
         if empty(aTitulos[nI,07])
            nVlrAbe+=aTitulos[nI,06]
         endif
      EndIf
      SomaLinha()
   Next
   if nlin>44   // forca o salto pra nao quebrar o resumo
      nlin:=57
      SOmalinha()
   endif
   @ nLin  , 001 PSay Repl("_",150)
   SomaLinha()
   @ nLin  , 005 PSay "Quantidade Contratada.........: "+TransForm(nQtdCon,"@E 999,999,999")
   @ nLin  , 091 PSay "Total Peso Liquido Corrigido..: "+TransForm(nTotCor,"@E 999,999,999")
   SomaLinha()
   @ nLin  , 005 PSay "Total Peso de Origem..........: "+TransForm(nTotOri,"@E 999,999,999")
   @ nLin  , 091 PSay "Total Peso Liquido Devolvido..: "+TransForm(nTotDev,"@E 999,999,999")
   SomaLinha()
   @ nLin  , 005 PSay "Total Peso de Entrada.........: "+TransForm(nTotEnt,"@E 999,999,999")
   //@ nLin  , 091 PSay "Total Saldo...................: "+TransForm(nTotCor-nTotDev,"@E 999,999,999")
   @ nLin  , 091 PSay "Total Saldo...................: "+TransForm(nTotCor-nTotDev,"@E 999,999,999")
   SomaLinha()
   If len(aTotDesc) >= 1
      @ nLin  , 005 PSay "Descontos de "+aTotDesc[01,1]+"..: "+TransForm(aTotDesc[01,2],"@E 999,999,999")
   Else
      @ nLin  , 005 PSay "Descontos de .................: "+TransForm(0,"@E 999,999,999")
   Endif
   @ nLin  , 091 PSay "Valor Total Funrural..........: "+TransForm(0,"@E 9,999,999.99")
   SomaLinha()
   If len(aTotDesc) >= 2
      @ nLin  , 005 PSay "Descontos de "+aTotDesc[02,1]+"..: "+TransForm(aTotDesc[02,2],"@E 999,999,999")
   Else
      @ nLin  , 005 PSay "Descontos de .................: "+TransForm(0,"@E 999,999,999")
   Endif
   @ nLin  , 091 PSay "(+)Valor Total Notas Entrada..: "+TransForm(nTotNEnt,"@E 999,999,999.99")
   SomaLinha()
   If len(aTotDesc) >= 3
      @ nLin  , 005 PSay "Descontos de "+aTotDesc[03,1]+"..: "+TransForm(aTotDesc[03,2],"@E 999,999,999")
   Else
      @ nLin  , 005 PSay "Descontos de .................: "+TransForm(0,"@E 999,999,999")
   Endif
   @ nLin  , 091 PSay "(-)Valor Devolvido............: "+TransForm(VVALDEV,"@E 999,999,999.99")
   SomaLinha()
   If len(aTotDesc) >= 4
      @ nLin  , 005 PSay "Descontos de "+aTotDesc[04,1]+"..: "+TransForm(aTotDesc[04,2],"@E 999,999,999")
   Else
      @ nLin  , 005 PSay "Descontos de .................: "+TransForm(0,"@E 999,999,999")
   Endif
   @ nLin  , 091 PSay "(-)Valor Total Pago/Adiantado.: "+TransForm(nVlrPag,"@E 999,999,999.99")
   SomaLinha()
   If len(aTotDesc) >= 5
      @ nLin  , 005 PSay "Descontos de "+aTotDesc[05,1]+"..: "+TransForm(aTotDesc[05,2],"@E 999,999,999")
   Else
      @ nLin  , 005 PSay "Descontos de .................: "+TransForm(0,"@E 999,999,999")
   Endif
   @ nLin  , 091 PSay "Valor Total Baixado...........: "+TransForm(nVlrBai,"@E 999,999,999.99")
   SomaLinha()
   If len(aTotDesc) >= 6
      @ nLin  , 005 PSay "Descontos de "+aTotDesc[06,1]+"..: "+TransForm(aTotDesc[06,2],"@E 999,999,999")
   Else
      @ nLin  , 005 PSay "Descontos de .................: "+TransForm(0,"@E 999,999,999")
   Endif
   @ nLin  , 091 PSay "(=)Valor Total em Aberto......: "+TransForm(nVlrAbe,"@E 999,999,999.99")
   SomaLinha()
   If len(aTotDesc) >= 7
      @ nLin  , 005 PSay "Descontos de "+aTotDesc[07,1]+"..: "+TransForm(aTotDesc[07,2],"@E 999,999,999")
   Else
      @ nLin  , 005 PSay "Descontos de .................: "+TransForm(0,"@E 999,999,999")
   Endif
   @ nLin  , 091 PSay "Valor Adiantamento Aplicavel..: "+TransForm(nVlrAdi,"@E 999,999,999.99")
   SomaLinha()
   If len(aTotDesc) >= 8
      @ nLin  , 005 PSay "Descontos de "+aTotDesc[08,1]+"..: "+TransForm(aTotDesc[08,2],"@E 999,999,999")
   Else
      @ nLin  , 005 PSay "Descontos de .................: "+TransForm(0,"@E 999,999,999")
   Endif
   //@ nLin  , 091 PSay "Royalts Retidos...............: "+TransForm(0,"@E 999,999,999.99")
   SomaLinha()
   If len(aTotDesc) >= 9
      @ nLin  , 005 PSay "Descontos de "+aTotDesc[09,1]+"..: "+TransForm(aTotDesc[09,2],"@E 999,999,999")
   Else
      @ nLin  , 005 PSay "Descontos de .................: "+TransForm(0,"@E 999,999,999")
   Endif
   SomaLinha()
   If len(aTotDesc) >= 10
      if aTotDesc[10,2]>0
         @ nLin  , 005 PSay "Descontos de "+aTotDesc[10,1]+"..: "+TransForm(aTotDesc[10,2],"@E 999,999,999")
         SomaLinha()
      endif
   Endif
   @ nLin  , 001 PSay Repl("_",150)
Return
//********************************************************
Static Function SomaLinha()
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: SOMALINHA()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   ///*Soma linha e verifica quebra de página*/
   nLin++
   If nLin > 58
      nLin := Sf_CabecPrin(cTitulo,NomeProg) + 1
      nLin := Sf_CabecSec(cCabNotas1,cCabNotas2,nLin) + 1
      nLin++
   EndIf
Return
//-----------------------------------------------------
Static Function Sf_CabecPrin(cTitulo,cNomPrg)
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: SF_CABECPRIN(C
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nLi := 000
   @ nLi++,000 PSAY __PrtFatLine()
   @ nLi  ,000 PSAY __PrtLogo()
   @ nLi  ,000 PSAY __PrtCenter(cTitulo)      //-- Titulo do Relatorio
   @ nLi++,000 PSAY __PrtRight("Pagina: " + Str(m_pag,5,0)) //-- Pagina no Relatorio
   @ nLi  ,000 PSAY __PrtLeft("SIGA/" + cNomPrg )    //-- Nome do Relatorio
   @ nLi++,000 PSAY __PrtRight("Emissão: " + DTOC(dDataBase)) //-- Data Emissao Relatorio
   @ nLi++,000 PSAY __PrtFatLine()
   
   
   DBSelectArea("SC3")
   DBSetOrder(1)
   DBSeek(xFilial("SC3")+mv_par01,.f.)
   DBSelectArea("SA2")
   DBSetOrder(1)
   DBSeek(xFilial("SA2")+SC3->C3_FORNECE,.f.)
   DBSelectArea("SB1")
   DBSetOrder(1)
   DBSeek(xFilial("SB1")+SC3->C3_PRODUTO,.f.)
   if alltrim(mv_par03) == alltrim(MV_PAR05)
   		@ nLi  ,000 PSAY __PrtLeft("Fonecedor.:   (" + SA2->A2_COD+")   "+SA2->A2_NOME +;
   		Space(20) + "Origem:  " + SA2->A2_MUN+ "/" + SA2->A2_EST)
   Else
   		@ nLi  ,000 PSAY __PrtLeft("Fonecedor de.:" + alltrim(MV_PAR03) +" Até.:"+alltrim(MV_PAR05) + ;
   			Space(20) + "Origem:Multiplos fornecedores ")
   endif 
   
   if alltrim(MV_PAR01) == ALLTRIM(MV_PAR02)
   		@ nLi++,000 PSAY __PrtRight("Emissão Contrato.: " +DTOC(SC3->C3_EMISSAO) )
   		@ nLi++,000 PSAY __PrtLeft("Contrato ...: "+SC3->C3_NUM + Space(10) +;
   "Ítem: " + SC3->C3_PRODUTO+" = " + LEFT(SB1->B1_ESPECIF,30))
   ELSE
   		@ nLi++,000 PSAY __PrtRight("Emissão Contrato.: Multiplos contratos" ) 
   		@ nLi++,000 PSAY __PrtLeft("Contrato De.: "+ alltrim(MV_PAR01)+" Contrato até .: "+alltrim(mv_par02) )
   ENDIF
   
   @ nLi++,000 PSAY __PrtLeft("Observação .: "+SC3->C3_OBS )
   m_pag++
Return(nLi)
//--------------------------------------------------------------
Static Function Sf_CabecSec(cCabec1,cCabec2,nLi)
   //=====================================================//
   //NOMEAR: TITFAT.PRW
   //NOMEFU: SF_CABECSEC(CC
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   If Len(Trim(cCabec1)) > 0
      @ nLi++,000  PSAY __PrtThinLine()
      @ nLi++,000  PSAY cCabec1
      If Len(Trim(cCabec2)) > 0
         @ nLi++,000  PSAY cCabec2
      EndIf
      @ nLi++,000  PSAY __PrtThinLine()
   EndIf
Return(nLi)
//----------------------------------------------------

static function filtra()
	Local cRet :=' '

   IF TcCanOpen("TRB01")
      TCDelFile("TRB01")
   Endif

   cQuery:="SELECT "
   CQUERY+=" D1_FORNECE, D1_SERIE, D1_DOC, D1_ITEM, D1_EMISSAO, D1_TOTAL, D1_VALFRE, D1_CF"
   CQUERY+=" ,C7_NUM, C7_ITEM, C7_PRODUTO, C7_DESCRI, C7_QUANT, C7_QTDORIG, C7_QTDNF, C7_QTDENT, C7_QTDCOR, C7_PRECO"
   CQUERY+=" ,C3_NUM, C3_ITEM, C3_EMISSAO,  C3_QUANT"
   CQUERY+=" ,F1_VALBRUT"
   CQUERY+=" ,A2_COD, A2_LOJA, A2_NOME, A2_MUN"
   CQUERY+=" FROM SD1010 SD1"
   CQUERY+=" INNER JOIN SC7010 SC7 ON D1_PEDIDO=C7_NUM"
   CQUERY+=" INNER JOIN SC3010 SC3 ON C7_NUMSC=C3_NUM"
   CQUERY+=" INNER JOIN SF1010 F1  ON (D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE=F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE)"
   CQUERY+=" INNER JOIN SA2010 SA2 ON D1_FORNECE=A2_COD"
   CQUERY+=" WHERE D1_FILIAL='"+xfilial("SD1")+"'"
   CQUERY+=" AND C3_FILIAL='" +xfilial("SC3")+"'"
   CQUERY+=" AND C7_FILIAL='" +xfilial("SC7")+"'"
   CQUERY+=" AND C7_TIPO='2'"
   CQUERY+=" AND (C3_NUM >='" +mv_par01+"' AND C3_NUM<='"    +mv_par02+"')"
   CQUERY+=" AND (C3_FORNECE>='"+mv_par03+"' AND C3_FORNECE<='"+mv_par05+"')"
   CQUERY+=" AND (C3_LOJA >='" +mv_par04+"' AND C3_LOJA<='"     +mv_par06+"')"
   CQUERY+=" AND (C3_PRODUTO>='"+mv_par07+"' AND C3_PRODUTO<='"  +mv_par08+"')"
   CQUERY+=" AND (C3_EMISSAO>='"+dtos(mv_par09)+"' AND C3_EMISSAO<='"+dtos(mv_par10)+"')"
   CQUERY+=" AND SD1.D_E_L_E_T_=''"
   CQUERY+=" AND SC7.D_E_L_E_T_=''"
   CQUERY+=" AND SC3.D_E_L_E_T_=''"
   CQUERY+=" AND F1.D_E_L_E_T_ =''"
   CQUERY+=" AND SA2.D_E_L_E_T_=''"
  DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB01",.T.,.T.)
   TcSetField("TRB01","C3_EMISSAO" ,"D",08,00)
   TcSetField("TRB01","D1_EMISSAO" ,"D",08,00)
   DbSelectArea("TRB01")
   Count To nRecTrb01
   dbgotop()
   if nRecTrb01==0
      alert("Parametros inválidos !")
      dbclosearea()
      IIF( Select('TRB01')  !=0, TRB01->(DbCLoseArea()  ), )
      Return .t.
   endif
   IF  !TRB01->(eof())
      while !TRB01->(eof())
            cRet+="#"+TRB01->C3_NUM
            TRB01->(dbSkip())
      enddo
      TRB01->(dbclosearea())
   ENDIF
return cRet
