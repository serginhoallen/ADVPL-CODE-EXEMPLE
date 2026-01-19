//{IX} ================================================================================
//{IX} 000035 = User Function CADZ02() // LOG DO CALLCENTERT
//{IX} 000042 = User Function CADZ03() // OBS DO CALLCENTERT
//{IX} 000049 = user function CADZ04  //  axCadastro para Administraores do CallCenter
//{IX} 000060 = User Function CADZ05() // PRODUTOS RELACIONADOS
//{IX} 000071 = User Function CADZ06()  // cadastro followup prodto
//{IX} 000078 = User Function CADSZK() // cadastro de concorrentes
//{IX} 000089 = User Function CADZ08() // relacionamentos entre vendedores
//{IX} 000100 = static function acessook
//{IX} 000117 = User Function CADZ07() // Tabela Anvisa
//{IX} 000125 = User Function ChkExec()    // na entrada da rotina após afterlogin
//{IX} 000128 = User Function AfterLogin()  // quando entra na rotina
//{IX} 000141 = User Function MSQUIT()     // quando fecha o protheus ou faz logoff
//{IX} 000147 = USER FUNCTION LFMOSTRA(PVAR)  // mostra saldos de produto por lote
//{IX} 000160 = USER FUNCTION LFIMP  // apresenta impostos
//{IX} 000209 = user function pilha  // mostra pilha de chamada
//{IX} 000226 = user function logccn(pusradm, pusrccn, pcota, pitem, pprod, pHist)  // log de liberações do ccn
//{IX} 000246 = User Function LGCCN // AXCADASTRO DE LOGS DO CALLCENTER
//{IX} 000253 = User Function zIsMVC() // verifica se a função executada atualmente é em MVC
//{IX} 000344 = Static Function fLink(nBotao)
//{IX} 000365 = Static Function fPontoEnt(cID)
//{IX} 000493 = USER FUNCTION PRANV(pprod, pccli, pcloj, PPPK, PUFCLI, ppruni) // RETORNA O PRECO ANVISA
//{IX} 000605 = user function bionconf(pnCota)  //  obtem e marca cotações aprovadas em CCN
//{IX} 000663 = static function bioconf1(pXml)  // trata o xml de retorno bionexo.
//{IX} ================================================================================
//****************************************************
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#Include "TBICONN.CH"
#include "fileio.ch"
#INCLUDE "apwebsrv.CH"
#INCLUDE "XMLXFUN.CH"

// MACHADO 05/05/21

User Function CADZ02() // LOG DO CALLCENTERT
   Private cCadastro := "LOG DO CALLCENTER"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   AxCadastro("Z02",cCadastro,".F.",".F.",,,,,,,,,,)
Return
//****************************************************
User Function CADZ03() // OBS DO CALLCENTERT
   Private cCadastro := "OBSERVAÇÕES DO CALLCENTER"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   AxCadastro("Z03",cCadastro,".F.",".F.",,,,,,,,,,)
Return
//****************************************************
user function CADZ04  //  axCadastro para Administraores do CallCenter
   Private cCadastro := "ADMINISTRADORES DO CALLCENTER"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   if retcodusr()<>"000000" .and. retcodusr()<>"000427"
      msgalert("Acesso somente para Admin do Protheus", "Acesso Negado")
      return .t.
   endif
   AxCadastro("Z04",cCadastro,,,,,,,,,,,,)
return .t.
//****************************************************
User Function CADZ05() // PRODUTOS RELACIONADOS
   Private cCadastro := "PRODUTOS RELACIONADOS"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   if !acessook()
      return .t.
   endif
   dbselectarea("Z05")
   AxCadastro("Z05",cCadastro,,,,,,,,,,,,)
Return
//****************************************************
User Function CADZ06()  // cadastro followup prodto
   Private cCadastro := "Follow UP produto"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   AxCadastro("Z06",cCadastro,".F.",".F.",,,,,,,,,,)
Return
//****************************************************
User Function CADSZK() // cadastro de concorrentes
   Private cCadastro := "Concorrentes"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   if !acessook()
      return .t.
   endif
   dbselectarea("SZK")
   AxCadastro("SZK",cCadastro,,,,,,,,,,,,)
Return
//****************************************************
User Function CADZ08() // relacionamentos entre vendedores
   Private cCadastro := "Relacionamentos entre vendedores"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   if !acessook()
      return .t.
   endif
   dbselectarea("Z08")
   AxCadastro("Z08",cCadastro,,,,,,,,,,,,)
Return
//****************************************************
static function acessook
   local lRet:=.f.
   Private CodUsu :=alltrim(RetCodUsr())
   DBSELECTAREA("Z04")
   dbgotop()
   DO WHILE !EOF()
      if alltrim(z04->z04_codprt)==codusu
         lret:=.t.
         exit
      endif
      dbskip()
   enddo
   if !lRet
      msgalert("Acesso somente para Admin do Calcenter", "Acesso Negado")
   endif
return lRet
//****************************************************
User Function CADZ07() // Tabela Anvisa
   Private cCadastro := "Tabela Anvisa"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   aadd(aRotina,{"Importa","U_TBLANV",0,3})
   AxCadastro("Z07",cCadastro,".F.",".F.",aRotina,,,,,,,,,)
Return
//****************************************************
User Function ChkExec()    // na entrada da rotina após afterlogin
Return .t.                 // se .F. nao executa rotina
//****************************************************
User Function AfterLogin()  // quando entra na rotina
   //Local cId      := ParamIXB[1]  // codigo do usuario
   //Local cNome    := ParamIXB[2]  // nome do usuario
   // ***********************************************
   // informa se simfrete será executado em MT410TOK
   // solução antipática e forçada para atender necessidade do cliente. Machado 11/10/19
   public exesmfrt:= .t.
   // para que quando houver desdobramento de lotes em M410PVNF o sim frete só seja executado no fim da operacao
   // eh criado aqui de forma que a variavel seja visivel por qualquer modulo que o usuário acesse o protheus.
   // ***********************************************
   SetKey(K_SH_F7,  { || u_zIsMVC() })     //Shift + F7
Return
//****************************************************
User Function MSQUIT()     // quando fecha o protheus ou faz logoff
   //Local lLogoff:= ParamIxb[1] //variável lógica que identifica se o P.E. está sendo executado pelo Logoff.
   //local hdlponto
   // sem codigo em 26092020 - machado
Return
//****************************************************
USER FUNCTION LFMOSTRA(PVAR)  // mostra saldos de produto por lote
   local cvar       :=varinfo("VARINFO", pvar, 0 ,.f.)
   local oDlg1
   local oSay1
   local oMGet1
   local oBtn1
   oDlg1  := MSDialog():New( 092,232,600,803,"VARINFO",,,.F.,,,,,,.T.,,,.T. )
   oSay1  := TSay():New( 004,004,{||"oSay1"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,072,008)
   oMGet1 := TMultiGet():New( 020,004,{|u| If(PCount()>0,cvar:=u,cvar)},oDlg1,272,204,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
   oBtn1  := TButton():New( 228,116,"OK",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
RETURN .T.
//****************************************************
USER FUNCTION LFIMP  // apresenta impostos
   local filsb1:=xfilial("SB1")
   local cTipo := Posicione("SA1",1,xFilial("SA1") + c5CodCli + c5Loja,"A1_TIPO")
   MaFisIni(c5CodCli,;                      // 01 - Codigo Cliente/Fornecedor
   c5loja,;                                 // 02 - Loja do Cliente/Fornecedor
   "C",;                                    // 03 - C:Cliente , F:Fornecedor
   "N",;                                    // 04 - Tipo da NF
   cTipo,;                                  // 05 - Tipo do Cliente/Fornecedor
   MaFisRelImp("MT100", {"SF2", "SD2"}),;   // 06 - Relacao de Impostos que suportados no arquivo
   ,;                                       // 07 - Tipo de complemento
   ,;                                       // 08 - Permite Incluir Impostos no Rodape .T./.F.
   "SB1",;                                  // 09 - Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
   "MATA461")                               // 10 - Nome da rotina que esta utilizando a funcao
   //Enquanto houver itens
   dbselectarea("SUB5")
   dbgotop()
   do While ! eof()
      //Adiciona o item nos tratamentos de impostos
      dbselectarea("SB1")
      dbsetorder(1)
      DbSeek(filsb1+sub5->ubproduto)
      cTes := MaTesInt(2,c5TpVndn,c5CodCli,c5Loja,"C",SB1->B1_COD)
      MaFisAdd( sub5->ubproduto   ,; // 01 - Codigo do Produto                    ( Obrigatorio )
      cTes           ,; // 02 - Codigo do TES                        ( Opcional )
      sub5->ubquant    ,; // 03 - Quantidade                           ( Obrigatorio )
      sub5->ubvrunit   ,; // 04 - Preco Unitario                       ( Obrigatorio )
      0                 ,; // 05 - Desconto
      ""              ,; // 06 - Numero da NF Original                ( Devolucao/Benef )
      ""                ,; // 07 - Serie da NF Original                 ( Devolucao/Benef )
      0      ,; // 08 - RecNo da NF Original no arq SD1/SD2
      0      ,; // 09 - Valor do Frete do Item               ( Opcional )
      0      ,; // 10 - Valor da Despesa do item             ( Opcional )
      0      ,; // 11 - Valor do Seguro do item              ( Opcional )
      0      ,; // 12 - Valor do Frete Autonomo              ( Opcional )
      sub5->ubvlritem   ,; // 13 - Valor da Mercadoria                  ( Obrigatorio )
      0      ,; // 14 - Valor da Embalagem                   ( Opcional )
      SB1->(RecNo())   ,; // 15 - RecNo do SB1
      0)                         // 16 - RecNo do SF4
      dbselectarea("SUB5")
      dbskip()
   EndDo
   dbselectarea("SUB5")
   dbgotop()
   oDlg1 := MSDialog():New( 092,232,322,970,"Impostos",,,.F.,,,,,,.T.,,,.T. )
   OiMP1 := MaFisRodape(1    ,oDlg1,           ,{004,008,356,100},,.T. )
   oDlg1:Activate(,,,.T.)
   MaFisEnd()
RETURN .T.
//****************************************************
user function pilha  // mostra pilha de chamada
   local cpilha:=""
   local crlf  :=chr(13)+chr(10)
   local npilha:=0
   local cname :=""
   local nlin  :=0
   for npilha:=1 to 50
      cname:=procname(npilha)
      nlin :=procline(npilha)
      if empty(cname)
         exit
      endif
      cpilha:=cpilha+cname+" "+str(nlin,6,0)+crlf
   next
   msgalert(cpilha, "Pilha de chamada")
return .t.
//****************************************************
user function logccn(pusradm, pusrccn, pcota, pitem, pprod, pHist)  // log de liberações do ccn
   local lgarea :=getarea()
   local filz10:=xFilial("Z10")
   LOCAL nomeadm:=posicione("SA3",7,xfilial("SA3")+pusradm, "A3_NREDUZ") // CODUSR
   LOCAL nomeven:=posicione("SA3",1,xfilial("SA3")+pusrccn, "A3_NREDUZ") // COD
   dbselectarea("Z10")
   reclock("Z10",.t.)
   z10->z10_filial:= filz10
   z10->z10_data  := date()
   z10->z10_hora  := time()
   z10->z10_usulog:= nomeven
   z10->z10_usuadm:= nomeadm
   z10->z10_docum := pcota
   z10->z10_item  := pitem
   z10->z10_produt:= pprod
   z10->z10_evento:= phist
   msunlock()
   restarea(lgarea)
return
//****************************************************
User Function LGCCN // AXCADASTRO DE LOGS DO CALLCENTER
   Private cCadastro := "LOG DE LIBERAÇÃO DO CALLCENTER NOVO"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   AxCadastro("Z10",cCadastro,".F.",".F.",,,,,,,,,,)
Return
//****************************************************
User Function zIsMVC() // verifica se a função executada atualmente é em MVC
   //@author Atilio  // https://terminaldeinformacao.com/2018/04/24/saiba-como-identificar-se-uma-funcao-e-em-mvc-como-fazer-seu-ponto-de-entrada/
   //@since 14/04/2018
   //@version 1.0
   //@type function
   //@obs Essa função, apenas pega e verifica se existe um modelo de dados ativo aberto, caso exista, ela mostra uma tela com observações
   //    Inicializar ele em um ponto de entrada, por exemplo, no ChkExec ou AfterLogin:
   //    ...
   //    User Function AfterLogin()
   //        SetKey(K_SH_F7,  { || u_zIsMVC() })     //Shift + F7
   //    Return
   Local lMVC        := .F.
   Local oModelPad   := FWModelActive()
   Local cOperacao   := ""
   Local oBtnL001
   Local oBtnL002
   Local oBtnL003
   Local oBtnL004
   Local oBtnL005
   Local cError      := ""
   Local bError      := ErrorBlock({ |oError| cError := oError:Description})
   Private cPontoEnt := ""
   Private cVarInfo  := ""
   Private oDlgPvt
   Private oFolderPvt
   Private oEditCod
   Private oEditMod
   //Tamanho da janela
   Private    nJanLarg  := 600
   Private    nJanAltu  := 420
   //Fontes
   Private    cFontUti  := "Arial"
   Private    oFontSub  := TFont():New(cFontUti,,-20)
   Private    oFontSubN := TFont():New(cFontUti,,-20,,.T.)
   //Se for diferente de nulo, realmente a tela é em MVC
   If oModelPad != Nil
      lMVC := .T.
      //Definindo a operação
      cOperacao := cValToChar(oModelPad:nOperation)
      If oModelPad:nOperation == 3
         cOperacao += " - Inclusão"
      ElseIf oModelPad:nOperation == 4
         cOperacao += " - Alteração"
      ElseIf oModelPad:nOperation == 5
         cOperacao += " - Exclusão"
      EndIf
      //Pegando o texto do ponto de entrada
      cPontoEnt := fPontoEnt(Alltrim(oModelPad:cID))
      //Inicio a utilização da tentativa
      Begin Sequence
         cVarInfo  := VarInfo("Modelo", ClassDataArr(oModelPad, .T.), , .T., )
      End Sequence
      //Restaurando bloco de erro do sistema
      ErrorBlock(bError)
      //Se houve erro, será mostrado ao usuário
      If Empty(cVarInfo)
         cVarInfo  := "Houve um erro ao gerar o VarInfo!<br>Verifique o tamanho da String, se necessário, aumente o tamanho na MaxStringSize - <b>http://tdn.totvs.com/pages/viewpage.action?pageId=161349793</b><br>"
         cVarInfo  += "Pode ser ainda, que existam muitos componentes recursivos na tela, e a função VarInfo não conseguiu interpretar."
      EndIf
      //Criando a janela
      DEFINE MSDIALOG oDlgPvt TITLE "zIsMVC" FROM 000, 000  TO nJanAltu, nJanLarg COLORS 0, 16777215 PIXEL
      //Labels gerais
      @ 004, 003 SAY "zIsMVC - Consulta de objeto em MVC" SIZE 200, 030 FONT oFontSubN  OF oDlgPvt COLORS RGB(031,073,125) PIXEL
      @ 014, 003 SAY "https://terminaldeinformacao.com"   SIZE 200, 030 FONT oFontSub   OF oDlgPvt COLORS RGB(031,073,125) PIXEL
      //Abas
      @ 027, 003 FOLDER oFolderPvt SIZE (nJanLarg/2)-03, (nJanAltu/2)-030 OF oDlgPvt ITEMS ;
      "Geral",;
      "Ponto de Entrada",;
      "Modelo de Dados" COLORS 0, 14215660 PIXEL
      //Aba Geral
      @ 003, 006 SAY "ID: " + oModelPad:cID                                                     SIZE 200, 030 FONT oFontSub   OF oFolderPvt:aDialogs[1] COLORS RGB(031,073,125) PIXEL
      @ 013, 006 SAY "Descrição: " + oModelPad:cDescription                                     SIZE 200, 030 FONT oFontSub   OF oFolderPvt:aDialogs[1]                         PIXEL
      @ 023, 006 SAY "Operação: " + cOperacao                                                   SIZE 200, 030 FONT oFontSub   OF oFolderPvt:aDialogs[1]                         PIXEL
      @ 043, 006 SAY "Links Interessantes: "                                                    SIZE 200, 030 FONT oFontSub   OF oFolderPvt:aDialogs[1] COLORS RGB(031,073,125) PIXEL
      @ 056, 006 BUTTON oBtnL001  PROMPT "Vídeo Aula - Conceitos de MVC em AdvPL"               SIZE 285, 016 FONT oFontSub   OF oFolderPvt:aDialogs[1] ACTION (fLink(1))       PIXEL
      @ 076, 006 BUTTON oBtnL002  PROMPT "TDN - Lista de Fontes em MVC"                         SIZE 285, 016 FONT oFontSub   OF oFolderPvt:aDialogs[1] ACTION (fLink(2))       PIXEL
      @ 096, 006 BUTTON oBtnL003  PROMPT "TDN - Ponto de Entrada no Padrão MVC"                 SIZE 285, 016 FONT oFontSub   OF oFolderPvt:aDialogs[1] ACTION (fLink(3))       PIXEL
      @ 116, 006 BUTTON oBtnL004  PROMPT "Vídeo Aula - Como criar um ponto de entrada em MVC"   SIZE 285, 016 FONT oFontSub   OF oFolderPvt:aDialogs[1] ACTION (fLink(4))       PIXEL
      @ 136, 006 BUTTON oBtnL005  PROMPT "Vídeo Aula - Como criar ExecAuto em MVC"              SIZE 285, 016 FONT oFontSub   OF oFolderPvt:aDialogs[1] ACTION (fLink(5))       PIXEL
      //Aba Ponto de Entrada
      oEditCod := tSimpleEditor():New(0, 0, oFolderPvt:aDialogs[2], 295, 160)
      oEditCod:Load(cPontoEnt)
      //Aba do Modelo de Dados
      oEditMod := tSimpleEditor():New(0, 0, oFolderPvt:aDialogs[3], 295, 160)
      oEditMod:Load(cVarInfo)
      //Mostrando a janela
      ACTIVATE MSDIALOG oDlgPvt CENTERED
   Else
      MsgAlert("Não há indícios dessa tela ser em MVC (utilize dentro de uma tela de Inclusão/Alteração/Exclusão)!", "Atenção")
   EndIf
Return lMVC
Static Function fLink(nBotao)
   Local cLink := ""
   //Vídeo Aula - Conceitos de MVC em AdvPL
   If nBotao == 1
      cLink := "https://terminaldeinformacao.com/2016/04/24/vd-advpl-017/"
      //Lista de Fontes em MVC
   ElseIf nBotao == 2
      cLink := "http://tdn.totvs.com/display/public/PROT/Fontes+em+MVC"
      //Ponto de Entrada no Padrão MVC
   ElseIf nBotao == 3
      cLink := "http://tdn.totvs.com/pages/releaseview.action?pageId=208345968"
      //Vídeo Aula - Como criar um ponto de entrada em MVC
   ElseIf nBotao == 4
      cLink := "https://terminaldeinformacao.com/2017/01/16/vd-advpl-023/"
      //Vídeo Aula - Como criar ExecAuto em MVC
   ElseIf nBotao == 5
      cLink := "https://terminaldeinformacao.com/2017/01/23/vd-advpl-024/"
   EndIf
   //Abrindo o link
   ShellExecute("Open", cLink, "", "", 1)
Return
Static Function fPontoEnt(cID)
   Local cPonto      := ""
   Local cQuebra     := "<br>"
   Local cTab        := Replicate("&nbsp;", 4)
   Local cAbreComent := '<font color="green">'
   Local cFechComent := '</font>'
   Local cAbreString := '<font color="red">'
   Local cFechString := '</font>'
   //Cria o fonte do ponto de Entrada
   cPonto := '<font face="consolas" size="4">'
   cPonto += cAbreComent + '//Bibliotecas' + cFechComent + cQuebra
   cPonto += '#Include "Protheus.ch" ' + cQuebra
   cPonto += ' ' + cQuebra
   cPonto += cAbreComent
   cPonto += '/*/{Protheus.doc} ' + cID + cQuebra
   cPonto += 'Exemplo de Ponto de Entrada em MVC ' + cQuebra
   cPonto += '<b>@author</b> zIsMVC ' + cQuebra
   cPonto += '<b>@since</b> ' + dToC(Date()) + cQuebra
   cPonto += '<b>@version</b> 1.0 ' + cQuebra
   cPonto += '<b>@type</b> function ' + cQuebra
   cPonto += '<b>@obs</b> Deixar o nome do prw como: ' + cID + '_pe.prw ' + cQuebra
   cPonto += '/*/ ' + cQuebra
   cPonto += cFechComent
   cPonto += ' ' + cQuebra
   cPonto += 'User Function ' + cID + '() ' + cQuebra
   cPonto += cTab + 'Local aParam := PARAMIXB ' + cQuebra
   cPonto += cTab + 'Local xRet := .T. ' + cQuebra
   cPonto += cTab + 'Local oObj := Nil ' + cQuebra
   cPonto += cTab + 'Local cIdPonto := ' + cAbreString + '""' + cFechString + ' ' + cQuebra
   cPonto += cTab + 'Local cIdModel := ' + cAbreString + '""' + cFechString + ' ' + cQuebra
   cPonto += cTab + 'Local nOper := 0 ' + cQuebra
   cPonto += cTab + 'Local cCampo := ' + cAbreString + '""' + cFechString + ' ' + cQuebra
   cPonto += cTab + 'Local cTipo := ' + cAbreString + '""' + cFechString + ' ' + cQuebra
   cPonto += cTab + ' ' + cQuebra
   cPonto += cTab + cAbreComent + '//Se tiver parâmetros' + cFechComent + cQuebra
   cPonto += cTab + 'If aParam != Nil ' + cQuebra
   cPonto += cTab + cTab + 'ConOut("> "+aParam[2]) ' + cQuebra
   cPonto += cTab + cTab + ' ' + cQuebra
   cPonto += cTab + cTab + cAbreComent + '//Pega informações dos parâmetros' + cFechComent + cQuebra
   cPonto += cTab + cTab + 'oObj := aParam[1] ' + cQuebra
   cPonto += cTab + cTab + 'cIdPonto := aParam[2] ' + cQuebra
   cPonto += cTab + cTab + 'cIdModel := aParam[3] ' + cQuebra
   cPonto += cTab + cTab + ' ' + cQuebra
   cPonto += cTab + cTab + cAbreComent + '//Valida a abertura da tela' + cFechComent + cQuebra
   cPonto += cTab + cTab + 'If cIdPonto == ' + cAbreString + '"MODELVLDACTIVE"' + cFechString + ' ' + cQuebra
   cPonto += cTab + cTab + cTab + 'xRet := .T. ' + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//nOper := oObj:nOperation' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + ' ' + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//Se for Exclusão, não permite abrir a tela' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//If nOper == 5' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//' + cTab + 'xRet := .F.' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//EndIf' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + ' ' + cQuebra
   cPonto += cTab + cTab + cAbreComent + '//Pré configurações do Modelo de Dados' + cFechComent + cQuebra
   cPonto += cTab + cTab + 'ElseIf cIdPonto == ' + cAbreString + '"MODELPRE"' + cFechString + ' ' + cQuebra
   cPonto += cTab + cTab + cTab + 'xRet := .T. ' + cQuebra
   cPonto += cTab + cTab + cTab + ' ' + cQuebra
   cPonto += cTab + cTab + cAbreComent + '//Pré configurações do Formulário de Dados' + cFechComent + cQuebra
   cPonto += cTab + cTab + 'ElseIf cIdPonto == ' + cAbreString + '"FORMPRE"' + cFechString + ' ' + cQuebra
   cPonto += cTab + cTab + cTab + 'xRet := .T. ' + cQuebra
   cPonto += cTab + cTab + cTab + ' ' + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//nOper  := oObj:GetModel(cIdPonto):nOperation' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//cTipo  := aParam[4]' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//cCampo := aParam[5]' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + ' ' + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//Se for Alteração' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//If nOper == 4' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//Não permite alteração dos campos' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//' + cTab + 'If cTipo == "CANSETVALUE" .And. Alltrim(cCampo) $ ("CAMPO1;CAMPO2;CAMPO3")' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//' + cTab + cTab + 'xRet := .F.' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//' + cTab + 'EndIf' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//EndIf' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + '' + cQuebra
   cPonto += cTab + cTab + cAbreComent + '//Adição de opções no Ações Relacionadas dentro da tela' + cFechComent + cQuebra
   cPonto += cTab + cTab + 'ElseIf cIdPonto == ' + cAbreString + '"BUTTONBAR"' + cFechString + ' ' + cQuebra
   cPonto += cTab + cTab + cTab + 'xRet := {}' + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//aAdd(xRet, {"* Titulo 1", "", {|| Alert("Botão 1")}, "Tooltip 1"})' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//aAdd(xRet, {"* Titulo 2", "", {|| Alert("Botão 2")}, "Tooltip 2"})' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//aAdd(xRet, {"* Titulo 3", "", {|| Alert("Botão 3")}, "Tooltip 3"})' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cQuebra
   cPonto += cTab + cTab + cAbreComent + '//Pós configurações do Formulário' + cFechComent + cQuebra
   cPonto += cTab + cTab + 'ElseIf cIdPonto == ' + cAbreString + '"FORMPOS"' + cFechString + ' ' + cQuebra
   cPonto += cTab + cTab + cTab + 'xRet := .T. ' + cQuebra
   cPonto += cTab + cTab + cTab + ' ' + cQuebra
   cPonto += cTab + cTab + cAbreComent + '//Validação ao clicar no Botão Confirmar' + cFechComent + cQuebra
   cPonto += cTab + cTab + 'ElseIf cIdPonto == ' + cAbreString + '"MODELPOS"' + cFechString + ' ' + cQuebra
   cPonto += cTab + cTab + cTab + 'xRet := .T. ' + cQuebra
   cPonto += cTab + cTab + cTab + ' ' + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//Se o campo de contato estiver em branco, não permite prosseguir' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//If Empty(M->CAMPO1)' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//' + cTab + 'Aviso("Atenção", "Por favor, informe o Campo!", {"OK"}, 03)' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//' + cTab + 'xRet := .F.' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//EndIf' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + ' ' + cQuebra
   cPonto += cTab + cTab + cAbreComent + '//Pré validações do Commit' + cFechComent + cQuebra
   cPonto += cTab + cTab + 'ElseIf cIdPonto == ' + cAbreString + '"FORMCOMMITTTSPRE"' + cFechString + ' ' + cQuebra
   cPonto += cTab + cTab + cTab + ' ' + cQuebra
   cPonto += cTab + cTab + cAbreComent + '//Pós validações do Commit' + cFechComent + cQuebra
   cPonto += cTab + cTab + 'ElseIf cIdPonto == ' + cAbreString + '"FORMCOMMITTTSPOS"' + cFechString + ' ' + cQuebra
   cPonto += cTab + cTab + cTab + ' ' + cQuebra
   cPonto += cTab + cTab + cAbreComent + '//Commit das operações (antes da gravação)' + cFechComent + cQuebra
   cPonto += cTab + cTab + 'ElseIf cIdPonto == ' + cAbreString + '"MODELCOMMITTTS"' + cFechString + ' ' + cQuebra
   cPonto += cTab + cTab + cTab + ' ' + cQuebra
   cPonto += cTab + cTab + cAbreComent + '//Commit das operações (após a gravação)' + cFechComent + cQuebra
   cPonto += cTab + cTab + 'ElseIf cIdPonto == ' + cAbreString + '"MODELCOMMITNTTS"' + cFechString + ' ' + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//nOper := oObj:nOperation' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + ' ' + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//Se for inclusão, mostra mensagem de sucesso' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//If nOper == 3' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//' + cTab + 'Aviso("Atenção", "Registro incluido com sucesso!", {"OK"}, 03)' + cFechComent + cQuebra
   cPonto += cTab + cTab + cTab + cAbreComent + '//EndIf' + cFechComent + cQuebra
   cPonto += cTab + cTab + 'EndIf ' + cQuebra
   cPonto += cTab + 'EndIf ' + cQuebra
   cPonto += 'Return xRet'
   cPonto += '</font>'
   //Palavras reservadas deixando em negrito
   cPonto := StrTran(cPonto, "ElseIf",        "<b>ElseIf</b>")
   cPonto := StrTran(cPonto, "EndIf",         "<b>EndIf</b>")
   cPonto := StrTran(cPonto, "If",            "<b>If</b>")
   cPonto := StrTran(cPonto, "Return",        "<b>Return</b>")
   cPonto := StrTran(cPonto, ":=",            "<b>:=</b>")
   cPonto := StrTran(cPonto, "!=",            "<b>!=</b>")
   cPonto := StrTran(cPonto, "==",            "<b>==</b>")
   cPonto := StrTran(cPonto, "Local",         "<b>Local</b>")
   cPonto := StrTran(cPonto, "User Function", "<b>User Function</b>")
   cPonto := StrTran(cPonto, "#Include",      "<b>#Include</b>")
Return cPonto
//***********************************************
USER FUNCTION PRANV(pprod, pccli, pcloj, PPPK, PUFCLI, ppruni) // RETORNA O PRECO ANVISA
   // leef - machado - 29/12/20 - chamado 51174
   // qdo informado ppruni retorno .t. ou .f. (logico) e mostra aviso
   // qdo nao informado ppruni retorno o preco anvisa (numerico)
   // valid em Z8_PRCUNIT = U_PRANV(acolsit[oGridIt:oBrowse:nAt][4],m->z7_cliente,m->z7_loja, m->z7_tpclien, m->z7_ufcli,M->Z8_PRCUNIT)
   // valid em C6_PRCVEN  = U_PRANV(acols[oGridIt:oBrowse:nAt][4],m->z7_cliente,m->z7_loja, m->z7_tpclien, m->z7_ufcli,M->Z8_PRCUNIT)
   local nbPrAnv :=999999
   local areaxx  :=getarea()
   local areab1  :=SB1->(getarea())
   local areaa1  :=SA1->(getarea())
   local xret
   default ppruni:=0
   //
   // posiciona no cliente
   IF PPPK=="P"  // PROPECT
      ACLILOJ:=U_PPKTOCLI(PUFCLI)
      PCCLI:=ACLILOJ[1]
      PCLOJ:=ACLILOJ[2]
   ENDIF
   nbpranv   := u_anvisa(pProd,pCCli,pCLoj )
   //
   restarea(areab1)
   restarea(areaa1)
   restarea(areaxx)
   xRet:=nbPrAnv
   if ppruni>0
      if ppruni>nbpranv
         msgALERT('Preço máximo ANVISA :'+transform(nbpranv,"@E 999,999.9999"), "Produto : "+pprod)
         xret:=.f.
      else
         xret:=.t.
      endif
   else
      xret := .t.
   endif
return xRet
//******************************************************************
user function bioconf(pnCota, pVended)  //  obtem e marca cotações aprovadas em CCN
   // Leef - Machado - 17/03/21
   // chamado 53222 - obtem e marca cotações aprovadas em CCN
   //--------------------------------------------------------
   Local   aParamWS := {}
   Local   nStatus  := 0
   Local   nX       := 0
   Local   cXml     := ""
   Local   UltAtu   := "18/03/202115:00:00"
   Local   Partida  := ""
   Local   OldFmt
   Private cDtDe    
   Private cDtAte   
   Private cHRDe    
   Private cHRAte   
   Private cMsg     := ""
   Private oXml     := Nil
   Private oObj     := Nil
   Private filsua   :=""
   Private filsub   :=""
   Private filsz7   :=""
   Private lJob     := Type( 'dDataBase' ) == 'U' // Se estah definido, eh via menu (.F.)
   Private erros    :=0
   If lJob
      RPCSetType(3)
      PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' MODULO 'TMK' TABLES 'SUA,SUB,SZ7'
   endif
   //------------------------------
   OldFmt := Set(_SET_DATEFORMAT, 'dd/mm/yyyy')
   filsua := xfilial("SUA")
   filsub := xfilial("SUB")
   filsz7 := xfilial("SZ7")
   Partida:= dtoc(date())+time()
   cCodCot:= pnCota
   //------------------------------
   conout(replicate("# ",80))
   conout("BIOCONF ["+dtos(date())+time()+"] INICIO DA ATUALIZACAO CCN COM COTACOES APROVADAS BIONEXO/APOIO")
   if lJob
      conout("BIOCONF ["+dtos(date())+time()+"] PROCESSAMENTO POR SCHEDULE")
      //Verifica ultima atualização
      ultatu:=getmv("LF_BIOCONF")             // 18/03/202115:00:00
      cDtDe    := substr(ultatu,01,10)        // 123456789012345678
      cHRDe    := substr(ultatu,11,08)        //           12345678
   else
      conout("BIOCONF ["+dtos(date())+time()+"] EXECUTADO POR USUARIO "+retcodusr()+"-"+UsrRetName(retcodusr())+" Cotacao: "+cCodCot+" Vendedor "+pVended)
      cDtDe    := dtoc(date())
      cHRDe    := "00:00:00"
   endif   
   cDtAte   := dtoc(date())
   cHRAte   := "23:59:59"
   if empty(cDtDe)
      conout("BIOCONF ["+dtos(date())+time()+"] Data de Inicio inválida - Processo interrompido")
      return
   ENDIF
   conout("BIOCONF ["+dtos(date())+time()+"] De : "+cDtDe+cHRDe+" Ate "+cDtAte+cHRAte)
   //------------------------------
   oObj  := WSBionexoBeanService():New()
   dbselectarea("SZ9")
   DbSetOrder(2)
   DBSEEK(XFILIAL("SZ9")+"B")  // MACHADO - LEEF - 13/05/21
   oObj:clogin     := EncodeUTF8(alltrim(SZ9->Z9_USUARIO))
   oObj:cpassword  := EncodeUTF8(alltrim(SZ9->Z9_SENHA))
   oObj:coperation := EncodeUTF8("WJG")
   oObj:cparameters:= EncodeUTF8("LAYOUT=WJ;DT_BEGIN="+ cDtDe +" "+ cHRDe +";DT_END=" + cDtAte + " "+ cHRAte)
   if !lJob
      if cCodCot != Nil
         oObj:cparameters += ";ID=" + cCodCot
      endIf
   endif   
   if oObj:request()
      aParamWS := strTokArr(oObj:creturn:text,";")
      nStatus  := val(aParamWS[1])
      if nStatus< 0
         cMsg     := aParamWS[3]
         conout("BIOCONF ["+dtos(date())+time()+"] ERRO : "+cMsg)
      elseif nStatus== 0
         cMsg := "não existe cotação dentro dos parâmetros informados"
         conout("BIOCONF ["+dtos(date())+time()+"] ERRO : "+cMsg)
      elseif nStatus > 0
         // -- gera arquivo xml e envia para importador xml
         for nX :=3 to len(aParamWS)
            cMsg     += aParamWS[nX]
         next // nX
         cXml     := ENCODEUTF8(cMsg,"cp1252")
         //cXml := ENCODEUTF8(cMsg,"iso8859-1")
         bioconf1(cXml)
         if lJob
            PUTMV( "LF_BIOCONF", Partida )
         else
            if erros>0
               alert("Foram ingoradas "+str(erros,4,0)+" confirmações inválidas.")   
            endif   
         endif   
      endif
   else
      cMsg := "Houve erro na conexão com o servidor Bionexo"
      conout("BIOCONF ["+dtos(date())+time()+"] ERRO : "+cMsg)
   endif
   oObj:Reset()
   conout("BIOCONF ["+dtos(date())+time()+"] FIM DA ATUALIZACAO CCN COM COTACOES APROVADAS PELO BIONEXO")
   conout(replicate("# ",80))
   Set(_SET_DATEFORMAT, OldFmt)
return
//******************************************************************
static function bioconf1(pXml)  // trata o xml de retorno bionexo.
   local oXml
   local aConf     := {}
   Local nCot      := 0
   Local cIDBio    := ""
   Local cIdPrt    := ""
   Local nIte      := 0
   Local aItApv    := {}
   local UABIOCONF := ""
   local nTamSeqBio:= 0
   local cObsCota  := ""
   local cNewObs   := ""
   local cError    := ""
   Local cWarning  := ""
   Local Cont      := 0
   Private oCabConf
   nTamSeqBio:=tamsx3('UB_SEQBIO')[1]
   //
   if valtype(pXml)=="O"
      oXml := pXml
   else
      oXml := XmlParser(pXML, "_", @cError, @cWarning )
      //macArq:="C:\TEMP\xml"+alltrim(str(seconds()))+".xml"
      //memowrite(macarq, pxml)      
   endif   
   //
   aConf := oXml:_Confirmados:_Confirmado
   If (valType(aConf) == "O")
      aConf := {oXml:_Confirmados:_Confirmado}
   EndIf
   cont:=0
   conout("BIOCONF ["+dtos(date())+time()+"] "+str(len(aConf),6,0)+" Confirmacoes Baixadas ")
   For nCot:= 1 to len(aConf)
      cIdBio  :=""
      cIdPrt  :=""
      cNewObs :=""
      oCabConf:= aConf[nCot]:_Cabecalho
      cIdBio  := oCabConf:_ID_PDC:TEXT
      //----------------
      dbselectarea("SZ7")
      dbsetorder(3) // codbion
      dbseek(filsz7+cIdBio)
      if found()
         cIdPrt:=SZ7->Z7_COD  // ID da cotação no protheus
      endif
      if empty(cIdPrt)
         loop
      endif
      dbselectarea('SUA')
      DbOrderNickName('CODBION')  // codbion
      dbSeek(filsua + cIdBio)
      if !found()
         // cotação nao está no CCN
         loop
      endif
      if Type("oCabConf:_Observacao")<>"U"
         cNewObs:= oCabConf:_Observacao:TEXT
      endif
      cObsCota:= alltrim(MSMM(SUA->UA_CODOBS))
      //-----------------
      xxx:=aConf[nCot]:_Itens_Confirmados
      yyy:=type("xxx:_Item_Confirmado")
      if !(yyy$"CAO")
         conout("BIOCONF ["+dtos(date())+time()+"] "+str(nCot,6,0)+" Falta Item_Confirmado")
         erros:=erros+1
         //macArq:="C:\TEMP\xml"+alltrim(str(seconds()))+".xml"
         //memowrite(macarq,aConf[nCot])   
         loop
      endif
      aItApv  := aConf[nCot]:_Itens_Confirmados:_Item_Confirmado
      If (valType(aItApv) == "O")
         aItApv := {aConf[nCot]:_Itens_Confirmados:_Item_Confirmado}
      EndIf
      UABIOCONF:=""
      For nIte:= 1 to len(aItApv)
         cSeqIt := padr(aItApv[nIte]:_Sequencia:TEXT, nTamSeqBio)
         dbselectarea("SUB")
         DbOrderNickName('CODBIO')  // codbio+seqbio
         dbseek(filsub+cIdPrt+cSeqIt)
         if found()
            if empty(SUB->UB_BIOCONF)  // evita tratamento duplo.
               reclock("SUB",.F.)
               SUB->UB_BIOCONF:=dtos(date())+time()
               msunlock()
               if empty(SUB->UB_NUMPV) // se ja tem pedido nao atualiza SUA posteriormente
                  UABIOCONF:=dtos(date())+time()
               ENDIF   
               cont:=cont+1
            endif
         else
            conout("BIOCONF ["+dtos(date())+time()+"] SeqIt "+cSeqIt+" Nao encontrado em "+cIdPrt)
         endif
      next // nIte
      if !empty(UABIOCONF)
         uacodobs:=""
         if !empty(cNewObs)
            cObsCota:=alltrim(cObsCota)+" "+alltrim(cNewObs)
            uacodobs:=MSMM(SUA->UA_CODOBS,35,,cObsCota,1,,,"SUA","UA_CODOBS")
         endif
         dbselectarea("SUA")
         reclock("SUA",.f.)
         sua->ua_BIOCONF:=UABIOCONF
         if !empty(uacodobs)
            sua->ua_codobs:=uacodobs
         endif   
         msunlock()
      endif
   Next // nCot
   conout("BIOCONF ["+dtos(date())+time()+"] "+str(cont,6,0)+" Itens Liberados.")
return
//******************************************************************
USER function qryucota(pcli,ploj,pprd)  // obtem o ultimo valor cotado.
   // chamado em gatilho do Z8_PROD
   local qucarea:=getarea()
   local cQuery :=""
   local ENTER  :=chr(13)+chr(10)
   local cRet   :=""
   local filsub :=xfilial("SUB")
   cQuery:=""
	cQuery+="SELECT TOP 1 UB_PRODUTO, UB_VRUNIT, CASE UB_NUMPV WHEN '' THEN 'NAO' ELSE 'SIM' END AS FATUR, UA_EMISSAO"+ENTER
	cQuery+=" FROM "+RetSqlName("SUB")+" UB"+ENTER
	cQuery+=" INNER JOIN "+RetSqlName("SUA")+" UA ON (UB_FILIAL=UA_FILIAL AND UB_NUM=UA_NUM AND UA.D_E_L_E_T_=' ' AND UA_CLIENTE='"+pCli+"' AND UA_LOJA='"+pLoj+"')"+ENTER
	cQuery+=" WHERE UB_FILIAL='"+filSUB+"' AND UB_PRODUTO='"+pPrd+"' AND UB.D_E_L_E_T_=' '"+ENTER
	cQuery+=" ORDER BY UA_EMISSAO DESC"+ENTER
	cQuery:= ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"XSUB",.T.,.T.)
	dbgotop()
   //CRET:=FILSUB+'/'+PPRD+'/'+PCLI+'/'+pLoj
   if !eof()
      cRet:=dtoc(stod(xsub->ua_emissao))+" "+xsub->fatur+" R$ "+transform(xsub->ub_vrunit,"@E 9999,999.9999")
      // 1234567890123456789012345678901
      // 88/88/8888 SIM R$ 9999,999.9999
   endif
   dbclosearea()
   restarea(qucarea)
return cRet
//************************************
