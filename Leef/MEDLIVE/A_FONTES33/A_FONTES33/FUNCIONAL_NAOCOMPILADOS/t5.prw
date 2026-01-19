//{IX} ================================================================================
//{IX} 000041 = User Function T5(pTpOp, pNCota, pSitu, pOpera, pPedido, pCodBion) //Tela 5 - Inclusão/Alteração de Cotação                   // FONTE C:\MACHADO
//{IX} 000337 = User function mymt430
//{IX} 000343 = User function fillbrw5(pCota)  // carrega itens da cotação
//{IX} 000445 = static function valscot  //  calcula valores baseado na tabela temporaria.
//{IX} 000480 = static function t5carga(pCota)  // carrega dados da cotação para alteração ou exclusao
//{IX} 000503 = static function pptocli  // troca propesct (SUS) para cliente (SA1)
//{IX} 000539 = static function crgcli(pcliloj, pppc)  // carrega dados do cliente+loja
//{IX} 000666 = static function tblSUB  // cria tabela temporaria para TELA
//{IX} 000716 = Static Function Disp()  //Funcao executada ao Marcar/Desmarcar um registro.
//{IX} 000732 = static function infoprd  // chama tela de informações do produto
//{IX} 000738 = static function fwprd  // chama tela de followup do produto
//{IX} 000744 = static function fwcli  // chama tela de followup do cliente
//{IX} 000754 = static function altitem(pNCot, pItem, pCodIte,cTipOpe)  // chama tela de inc/alt itens da cotacao
//{IX} 000844 = static function c5tdok   /// valida campos obrigatorios
//{IX} 000877 = static function geraped(pobrw)  // chama tela de gravavao de pedido
//{IX} 001081 = static function grvcota()  // validação e gravacao das alteracoes na cotação
//{IX} 001202 = Static Function grvSua () //GRava a SUA quando chama a T11 OU quando da OK na T5
//{IX} 001234 = static function trocavnd
//{IX} 001245 = static function envmail  // chama tela de envio de email
//{IX} 001251 = static function geraPDF()
//{IX} 001257 = static function ExcItem   // exclui item da cotação
//{IX} 001314 = static function slddev(p5CodCli,p5Loja)
//{IX} 001335 = Static Function ExecBotoes(nPar)
//{IX} 001373 = static function valTPVenda()
//{IX} 001385 = Static Function ViewSld(pfil, pPrd, ploc)  // mostra composição do saldo Disponivel
//{IX} 001404 = USER FUNCTION LFIMPT5  // apresenta impostos
//{IX} 001453 = static function leoper  //Carrega novos operadores para aV3nom e aV3dom (vendedor do cliente e vendedores parceiros
//{IX} 001492 = static function VALSUB(pUBNUM)  // valida itens da SUB antes do Pre Pedido.
//{IX} 001602 = user function trodat()
//{IX} 001617 = static function EnvRspF(c5Codigo) // envia resposta para FUNCIONAL
//{IX} 001685 = Static Function CanRspF(c5Codigo)
//{IX} ================================================================================
// {IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
User Function T5(pTpOp, pNCota, pSitu, pOpera, pPedido, pCodBion) //Tela 5 - Inclusão/Alteração de Cotação                   // FONTE C:\MACHADO
   // Leef Tecnologia - Paulo Machado - Janeiro/2018
   // Chamada por T1 é obrigatória pois herda conteudo de variaveis PRIVATE declaradas em T1:
   //    aMes, aSitu, aEsta, aOrig, aOric, aVINom, aVICod, aVENom, aVECod,aV3Nom, aV3Cod, CodUsu, AdmOk, aFilSit
   // -----------------------------------------------
   // Katieli - Novembro/2019
   // Ajustada a alteração do campo Tipo de venda no pedido de venda para solicitar autorizador e
   //    senha, caso o mesmo seja diferente de 01
   //------------------------------------------------
   Local tmpfile
   Local cFunBkp    := FunName()
   local aCores     := {}
   local a5Leg      := {}
   local lZZ5       := .f.
   Local cZZ5Status := ""
   Private a5CoBrw1 := {}
   Private a5HoBrw1 := {}
   Private abGrp    := {}  // resumo por grupo de venda
   //
   Private c5Codigo := Space(5)
   Private d5DtInc  := CtoD(" ")
   Private d5DtVal  := CtoD(" ")
   Private c5Cliente:= Space(14) // Variável dinânica responsável por achar indice do cliente
   Private lPrivado := .T.       // CH 53897
   Private c5CodCli := Space(6)
   Private c5Loja   := space(2)
   Private c5cnpj   := Space(18)
   Private c5RazSoc := Space(50)
   Private c5Classi := Space(1)
   Private c5Risco  := Space(1)
   Private c5Score  := Space(1)
   Private c5Uf     := Space(2)
   Private _pTpOp   := pTpOp
   Private MaxItCli := 0
   //
   Private c5Origem
   Private c5VenInt := Space(30)
   Private c5VenExt := Space(30)
   Private c5Ven3xt := Space(30)  // Leef -48179 080620 10:08
   Private n5ValCur
   Private n5Limite := 0
   Private n5Dispon := 0
   Private c5SitFin := Space(10)
   //
   Private c5Contat := Space(1)
   Private aContatD := {}  // contatos do cliente (descricao)
   Private aContatC := {}  // contatos do cliente (codigo)
   Private c5Situac := Space(25)
   Private c5TpVndn := '01'  // venda
   Private c5TpCli  := "1"
   Private aTpCli   :={"CLIENT","PROSPEC"}
   //
   Private n5ItCtOri:= 0
   Private n5ItResp := 0
   Private n5ItGanh := 0
   Private c5Obs    := space(10)
   //
   Private n5TtCota := 0
   Private n5LucCot := 0
   Private n5PerPed := 0
   Private n5RelPed := 0
   Private n5LucPed := 0
   //
   Private n5oBrw   := 0
   Private c5Oper   :=""
   Private n5Cota   :=""
   Private filSX5   :=xFilial("SX5")
   Private filSUA   :=xFilial("SUA")
   Private filSA1   :=xFilial("SA1")
   Private filSA3   :=xFilial("SA3")
   Private filAC8   :=xFilial("AC8")
   Private filSU5   :=xFilial("SU5")
   Private filSB1   :=xFilial("SB1")
   Private filSC6   :=xFilial("SC6")
   Private filSB2   :=xFilial("SB2")
   Private filZ08   :=xFilial("Z08")
   Private filSUS   :=xFilial("SUS")
   Private cMark    := GetMark()
   Private aGVend   :={}   // grupos de vendas
   Private lAltQtd  :=.f.  // indica que houve alteracao de qtd na geracao do pedido de compra
   //
   Private sub5ordem:=1    // ordem no browse 1=item 2=alfab
   DEFAULT pCodBion :=""
   //
   SetPrvt("o5Font1","o5Font2","o5Font3","o5Dlg1","o5Say1","o5Say2","o5Say3","o5Say4","o5Say5","o5Say6","o5Say7","o5Say8")
   SetPrvt("o5Say10","o5Say11","o5Say12","o5Say13","o5Say14","o5Say15","o5Say16","o5Say17","o5Say18","o5Say19","o5Say20")
   SetPrvt("o5Say22","o5Say23","o5Say24","o5Say25","o5Say26","o5Say27","o5Say28","o5Say29","o5Say30","o5Say31","o5Get1")
   SetPrvt("o5Get3","o5Get4","o5Ge5","o5Get6","o5Btn1","o5Get7","o5Get8","o5Get9","o5Get10","o5CBox1","o5Get11","o5Get12")
   SetPrvt("o5Get13","o5Get14","o5Get15","o5CBox3","o5Get16","o5Get17","o5Brw1","o5Get18","o5Get19","o5Get20","o5MGet1")
   SetPrvt("o5Btn3","o5Btn4","o5LBox1","o5Get21","o5Get22","o5Get23","o5Get24","o5Get25","o5Btn5","o5Btn6","o5Btn7")
   SetPrvt("o5Btn9")
   SetFunName("T5")
   // --------------------------------
   if pNCota<>NIL
      c5Codigo:=pNCota
   EndIf
   If c5Codigo==''
      c5Codigo := GetSXENum("SUA", "UA_NUM")
      ConfirmSx8()
   endif
   // --------------------------------
   DbSelectArea("ZZ5") // verifica se a cotação ja ainda pode ser alterada
   DbSetOrder(2)       // filial+ubnum
   if !empty(pNCota)
      if dbseek(xfilial("ZZ5")+pNCota)
         lZZ5:=.t.        // indica que deve respeitar os valores da ZZ5 e nao pode incluir/excluir itens
         cZZ5Status:=zz5->zz5_status
      endif
   endif
   //
   sub5Ordem:=if(empty(pCodBion),1,2)
   //
   lro:=.t.  // read only no cliente. .f. somente se inclusao.
   c5Oper   := pTpOp
   if pTpOp=="I"
      // inclusao
      lro      := .f.
      d5DtInc  := dDatabase
      d5DtVal  := dDatabase+mlvalcota
      c5VenInt := aVINom[2]  // vem de t1.   (O SEGUNDO ELEMENTO É SEMPRE O VENDEDOR LOGADO)
      c5TpCli  := "1"
   elseif pTpOp=="A" .or. pTpOp=="E"
      // alteracao ou exclusao posiciona fisicamente
      c5Situac:= pSitu
      dbselectarea("SUA")
      dbsetorder(1)
      dbseek(filSUA+c5Codigo)
      c5Cliente:=SUA->UA_CLIENTE+SUA->UA_LOJA
      c5CodCli:= SUA->UA_CLIENTE
      c5Loja  := SUA->UA_LOJA
   endif
   // carrega operadores
   leoper()
   // carrega grupos de vendas
   dbselectarea("SX5")
   dbsetorder(1) // filial+tabela+chave
   dbseek(filSX5+"02")
   do while !eof() .and. sx5->x5_tabela=="02"
      aadd(aGvend,{alltrim(sx5->x5_chave),alltrim(sx5->x5_descri),0})
      dbskip()
   enddo
   //Define as cores dos itens de legenda.
   aAdd(aCores,{"!EMPTY(SUB5->UBNUMPV)"                      ,"BR_PRETO"   }) // FATURADO
   aAdd(aCores,{"!EMPTY(SUB5->UBSTATINT)"                    ,"BR_LARANJA"})  // aguarda aprovacao
   aAdd(aCores,{"(SUB5->UBMPLUCRO<-2.00)"                    ,"BR_VERMELHO"})
   aAdd(aCores,{"EMPTY(SUB5->UBNUMPV) .AND. EMPTY(SUB5->OK)" ,"BR_VERDE"   })
   aAdd(aCores,{"EMPTY(SUB5->UBNUMPV) .AND. !EMPTY(SUB5->OK)" ,"BR_AMARELO" })
   //
   aadd(a5Leg, {"BR_PRETO"                                   ,"Faturado"})
   aadd(a5Leg, {"BR_AMARELO"                                 ,"Marcado"})
   aadd(a5Leg, {"BR_LARANJA"                                 ,"Aguarda Aprovacao"})
   aadd(a5Leg, {"BR_VERMELHO"                                ,"Margem Negativa"})
   aadd(a5Leg, {"BR_VERDE"                                   ,"Margem Positiva"})
   //aadd(a5Leg, {"BR_AMARELO" ,"Com Pedido, Marcado"})
   //
   // temporaria para os lotes
   afds:={}
   Aadd(aFds, {"UBITEM"   ,"C",02,0})
   Aadd(aFds, {"UBPRODUTO","C",15,0})
   Aadd(aFds, {"UBDTVALID","D",08,0})
   Aadd(aFds, {"UBQUANT"  ,"N",14,0})
   Aadd(aFds, {"UBLOTECTL","C",40,0})
   Aadd(aFds, {"UBRESERVA","C",06,0})
   Aadd(aFds, {"UBQTDRESE","N",14,5})
   clTs := CriaTrab( aFds, .T. )
   Use (cLts) Alias SUBL New Exclusive
   DBCREATEINDEX(ClTS ,"UBITEM+UBPRODUTO",{ || UBITEM+UPPRODUTO })
   dbClearind()
   dbSetIndex( CLTS)
   //
   o5Font1:= TFont():New( "MS Sans Serif",0,-11,,.T.,0,,700,.F.,.F.,,,,,, )
   o5Font2:= TFont():New( "MS Sans Serif",0,-24,,.T.,0,,700,.F.,.F.,,,,,, )
   o5Font3:= TFont():New( "MS Sans Serif",0,-16,,.T.,0,,700,.F.,.F.,,,,,, )
   o5Font4:= TFont():New( "Courier New",0,-11,,.F.,0,,400,.F.,.F.,,,,,, )
   //
   o5Dlg1 := MSDialog():New( 090,007,679,1354,"TELA T5 - Inclusão / Alteração de Cotações - 26/10/22",,,.F.,,,,,,.T.,,,.T. )  //092,232,681,1313
   //
   o5Say21:= TSay():New( 064,004,{||"Lista de Itens"}   ,o5Dlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o5Say26:= TSay():New( 220,272,{||"Percentual por Categoria:"},o5Dlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   //----------------------------------------------------
   o5Get1 := TGet():New(      004,004,{|u| If(PCount()>0,c5Codigo:=u,c5Codigo)}  ,o5Dlg1,028,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c5Codigo",,,,,,, "Código",1)
   o5Get2 := TGet():New(      004,036,{|u| If(PCount()>0,d5DtInc:=u,d5DtInc)}    ,o5Dlg1,040,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","d5DtInc",,,,,,, "Data Inc.",1)
   o5Get3 := TGet():New(      004,080,{|u| If(PCount()>0,d5DtVal:=u,d5DtVal)}    ,o5Dlg1,040,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","d5DtVal",,,,,,, "Data Valid.",1)
   o5CBoxT:= TComboBox():New( 004,140,{|u| If(PCount()>0,c5TpCli:=u,c5TpCli)},aTpCli    ,035,010,o5Dlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,{||0>1},,,,,c5TpCli,"Tipo Cli",1)
   if lro
      o5Get4 := TGet():New(   004,183,{|u| If(PCount()>0,c5Cliente:=u,c5Cliente)},o5Dlg1,050,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c5Cliente",,,,,,, "Cód.Cliente",1,,CLR_RED)
   else
      o5Get4 := TGet():New(   004,183,{|u| If(PCount()>0,c5Cliente:=u,c5Cliente)},o5Dlg1,050,008,'',{||CrgCli(c5cliente, o5cboxt:nat==2)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,lro,.F.,"SA1CCN","c5Cliente",,,,,,, "Cód.Cliente",1)
   endif
   o5Get5 := TGet():New(      004,236,{|u| If(PCount()>0,c5cnpj:=u,c5cnpj)}      ,o5Dlg1,052,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c5cnpj",,,,,,, "CNPJ",1,,CLR_RED)
   o5Get6 := TGet():New(      004,293,{|u| If(PCount()>0,c5RazSoc:=u,c5RazSoc)}  ,o5Dlg1,120,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c5RazSoc",,,,,,, "Razão Social",1)
   o5Get15:= TGet():New(      004,424,{|u| If(PCount()>0,c5SitFin:=u,c5SitFin)}  ,o5Dlg1,040,008,'',,CLR_BLACK,CLR_WHITE,o5Font1,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c5SitFin",,,,,,, "Sit.Financeira",1)
   o5Get7 := TGet():New(      004,486,{|u| If(PCount()>0,c5Classi:=u,c5Classi)}  ,o5Dlg1,025,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c5Classi",,,,,,, "Classif.",1)
   o5Get8 := TGet():New(      004,522,{|u| If(PCount()>0,c5Risco:=u,c5Risco)}    ,o5Dlg1,025,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c5Risco",,,,,,, "Risco",1)
   o5Get9 := TGet():New(      004,555,{|u| If(PCount()>0,c5Score:=u,c5Score)}    ,o5Dlg1,025,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c5Score",,,,,,, "Score",1)
   o5Get10:= TGet():New(      004,589,{|u| If(PCount()>0,c5Uf:=u,c5Uf)}          ,o5Dlg1,025,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c5Uf",,,,,,, "Estado",1)
   //----------------------------------------------------
   o5CBox1 := TComboBox():New( 024,004,{|u| If(PCount()>0,c5Origem:=u,c5Origem)},aOrig        ,055,010,o5Dlg1,,              ,,CLR_BLACK,CLR_WHITE ,.T.,,"",,{||!lZZ5},,,,,c5Origem,"Origem",1)
   o5CBVInt:= TComboBox():New( 024,064,{|u| If(PCount()>0,c5VenInt:=u,c5VenInt)},aVInom       ,088,010,o5Dlg1,,{||trocavnd()},,CLR_BLACK,CLR_WHITE ,.T.,,"",,{||!lZZ5},,,,,c5VenInt,"Vendedor Interno",1)
   o5CBVExt:= TComboBox():New( 024,183,{|u| If(PCount()>0,c5VenExt:=u,c5VenExt)},aVEnom       ,088,010,o5Dlg1,,              ,,CLR_BLACK,CLR_WHITE ,.T.,,"",,         ,,,,,c5VenExt,"Vendedor Externo",1)
   o5CBV3xt:= TComboBox():New( 024,293,{|u| If(PCount()>0,c5Ven3xt:=u,c5Ven3xt)},aV3nom       ,088,010,o5Dlg1,,              ,,CLR_BLACK,CLR_WHITE ,.T.,,"",,         ,,,,,c5Ven3xt,"Operador",1)
   o5Btn1  := TButton():New(   024,424,"FollowUp",o5Dlg1,{||fwcli()},037,012,,,,.T.,,"",,,,.F. )
   o5GetVc := TGet():New(      024,486,{|u| If(PCount()>0,n5valCur:=u,n5ValCur)}  ,o5Dlg1,025,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nValCur",,,,,,,"Valid.Curta",1)
   o5Get13 := TGet():New(      024,522,{|u| If(PCount()>0,n5Limite:=u,n5Limite)}  ,o5Dlg1,40,008,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","n5Limite",,,,,,,"Limite",1)
   o5Get14 := TGet():New(      024,573,{|u| If(PCount()>0,n5Dispon:=u,n5Dispon)}  ,o5Dlg1,40,008,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","n5Dispon",,,,,,,"Disponivel",1)
   //----------------------------------------------------
   o5CBox3 := TComboBox():New( 044,004,{|u| If(PCount()>0,c5Contat:=u,c5Contat)},aContatD     ,156,010,o5Dlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,c5Contat,"Contato/Comprador",1)
   o5Get16 := TGet():New(      044,183,{|u| If(PCount()>0,c5Situac:=u,c5Situac)},o5Dlg1,088,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c5Situac",,,,,,,"Situação",1)
   o5CBTpV := TGet():New(      044,293,{|u| If(PCount()>0,c5TpVndn:=u,c5TpVndn)},o5Dlg1,047,010,'99',{||valTPVenda()},CLR_BLACK,CLR_WHITE,o5Font1,,,.T.,"",,/*{||valTPVenda()}*/,.F.,.F.,/*{||valTPVenda()}*/,.F.,.F.,"DJ","c5TpVndn",,,,,,,"Tipo de Venda",1)
   o5Btn16 := TButton():New(   052,409,"Prosp>Cliente",o5Dlg1,{||PPtoCli()}  ,052,012,,,,.T.,,"",,,,.F. )
   o5Grp1  := TGroup():New(    044,486,068,610,"Produto",o5Dlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   o5Btn10 := TButton():New(   052,500,"Info"    ,o5Grp1,{||InfoPrd()},037,012,,,,.T.,,"",,,,.F. )
   o5Btn11 := TButton():New(   052,560,"Followup",o5Grp1,{||FwPrd()}  ,037,012,,,,.T.,,"",,,,.F. )
   //----------------------------------------------------
   //o5Btn12 := TButton():New( 008,618,"Alt.Validade"     ,o5Dlg1,{||AltVld()}   ,052,012,,,,.T.,,"",,,,.F. )
   o5Btn12 := TButton():New( 008,618,"Alt.Validade"     ,o5Dlg1,{||u_trodat()}   ,052,012,,,,.T.,,"",,,,.F. )
   o5Btn5  := TButton():New( 032,618,"Gerar PDF"        ,o5Dlg1,{||geraPDF()}  ,052,012,,,,.T.,,"",,,,.F. )
   o5Btn6  := TButton():New( 048,618,"Enviar Por E-Mail",o5Dlg1,{||envmail()}  ,052,012,,,,.T.,,"",,,,.F. )
   //----------------------------------------------------
   o5Btn13 := TButton():New( 200,004,"Marca Tds"    ,o5Dlg1,{||ExecBotoes(1)}   ,037,012,,,,.T.,,"",,,,.F. )
   o5Btn14 := TButton():New( 200,044,"Desmarc Tds"  ,o5Dlg1,{||ExecBotoes(2)} ,037,012,,,,.T.,,"",,,,.F. )
   o5BtnLg := TButton():New( 200,084,"Legendas"     ,o5Dlg1,{||BrwLegenda("Legenda", "Cotações", a5Leg)}  ,037,012,,,,.T.,,"",,,,.F. )
   o5BtnIm := TButton():New( 200,124,"IMPOSTOS"     ,o5Dlg1,{||u_lfimpT5()}  ,037,012,,,,.T.,,"",,,,.F. )
   o5BtnRes:= TButton():New( 200,164,"Reservas"     ,o5Dlg1,{||u_mymt430()}  ,037,012,,,,.T.,,"",,,,.F. )
   if empty(cZZ5Status) .and. lZZ5
      o5BtnRsp:= TButton():New( 200,204,"Env.Resp."    ,o5Dlg1,{||EnvRspF(c5Codigo)}  ,037,012,,,,.T.,,"",,,,.F. )
   endif
   //----------------------------------------------------
   o5Get18:= TGet():New( 236,156,{|u| If(PCount()>0,n5ItCtOri:=u,n5ItCtOri)},o5Dlg1,030,008,'999',,CLR_BLACK,CLR_WHITE,,,                 ,.T.,"",,,.F.,.F.,,.F.,.F.,"","n5ItCtOri",,,,,,,"Itens cotação do cliente:",2,,CLR_RED)
   o5Get19:= TGet():New( 248,156,{|u| If(PCount()>0,n5ItResp:=u,n5ItResp)}  ,o5Dlg1,030,008,'999',,CLR_BLACK,CLR_WHITE,,,                 ,.T.,"",,,.F.,.F.,,.T.,.F.,"","n5ItResp" ,,,,,,,"Itens respondidos.........:",2)
   o5Get20:= TGet():New( 260,156,{|u| If(PCount()>0,n5ItGanh:=u,n5ItGanh)}  ,o5Dlg1,030,008,'999',,CLR_BLACK,CLR_WHITE,,,                 ,.T.,"",,,.F.,.F.,,.T.,.F.,"","n5ItGanh" ,,,,,,,"Itens ganhos.................:",2)
   //----------------------------------------------------
   o5Get21:= TGet():New( 204,444,{|u| If(PCount()>0,n5TtCota:=u,n5TtCota)}  ,o5Dlg1,060,012,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,o5Font3,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","n5TtCota" ,,,,,,,"Total Cotação............:",2)
   o5Get22:= TGet():New( 220,444,{|u| If(PCount()>0,n5LucCot:=u,n5LucCot)}  ,o5Dlg1,060,012,'@E 999.99',,CLR_BLACK,CLR_WHITE,o5Font3,,    ,.T.,"",,,.F.,.F.,,.T.,.F.,"","n5LucCot" ,,,,,,,"Lucro (%) Cotação....:",2)
   o5Get23:= TGet():New( 236,444,{|u| If(PCount()>0,n5PerPed:=u,n5PerPed)}  ,o5Dlg1,060,012,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,o5Font3,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","n5PerPed" ,,,,,,,"Realizado (%) Pedido:",2)
   o5Get24:= TGet():New( 252,444,{|u| If(PCount()>0,n5RelPed:=u,n5RelPed)}  ,o5Dlg1,060,012,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,o5Font3,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","n5RelPed" ,,,,,,,"Realizado R$ Pedido..:",2)
   o5Get25:= TGet():New( 268,444,{|u| If(PCount()>0,n5LucPed:=u,n5LucPed)}  ,o5Dlg1,060,012,'@E 999.99',,CLR_BLACK,CLR_WHITE,o5Font3,,    ,.T.,"",,,.F.,.F.,,.T.,.F.,"","n5LucPed" ,,,,,,,"Lucro (%) Pedido.......:",2)
   //----------------------------------------------------
   tmpfile:=tblSUB()
   Aadd(a5HoBrw1, {"OK"       ,"","X"           ,"@!"           })     //1
   //Aadd(a5HoBrw1, {"UBNUMPCOM","","Pedido Cli"  ,"@!"            })    //
   Aadd(a5HoBrw1, {"UBITEMPC" ,"","Seq.Cli"     ,"@!"           })     //2
   Aadd(a5HoBrw1, {"UBITEM"   ,"","Item"        ,"@!"           })     //3
   Aadd(a5HoBrw1, {"UBPRODUTO","","Codigo"      ,"@!"           })     //4
   Aadd(a5HoBrw1, {"UBDESCR"  ,"","Descricao"   ,"@!"           })     //5
   Aadd(a5HoBrw1, {"UBCF"     ,"","CFOP"        ,"@!"           })     //6
   Aadd(a5HoBrw1, {"UBUM"     ,"","UM"          ,"@!"           })     //7
   Aadd(a5HoBrw1, {"UBQUANT"  ,"","Qtdade"      ,"@E 99,999,999"})     //8
   Aadd(a5HoBrw1, {"UBVRUNIT" ,"","Pr.Unitario" ,"@E 99,999.9999"})    //9
   Aadd(a5HoBrw1, {"UBST"     ,"","Subst.Trib"  ,"@E 999,999.99" })    //12
   Aadd(a5HoBrw1, {"UBVLRITEM","","Vlr.Total"   ,"@E 9,999,999.99"})   //10
   Aadd(a5HoBrw1, {"UBMPLUCRO","","Lucro(%)"    ,"@E 999.99"     })    //11
   o5Brw1 := MsSelect():New( "SUB5","OK","",a5HoBrw1,.F.,@cMark,{072,004,192,674},,, o5Dlg1,,aCores)
   o5Brw1 :bMark := {|| Disp()}
   o5MGet1:= TMultiGet():New( 220,004,{|u| If(PCount()>0,c5Obs:=u,c5Obs)},o5Dlg1,140,056,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,, "Observações:",1)
   // incluir/alterar/excluir itens
   // numcot, item, codigo
   if lZZ5
      o5SayZZ:= TSay():New( 200,272,{||cZZ5Status},o5Dlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   else
      o5Btn2 := TButton():New( 200,272,"Incluir",o5Dlg1,{||altitem(c5Codigo,"","","I")},037,012,,,,.T.,,"",,,,.F. )
   endif
   o5Btn3 := TButton():New( 200,324,"Alterar/Ver",o5Dlg1,{||altitem(c5Codigo, SUB5->UBITEM, SUB5->UBPRODUTO,"A")},037,012,,,,.T.,,"",,,,.F. )
   if cZZ5Status=="RESPO" .and. lZZ5
      o5Btn4 := TButton():New( 200,376,"Canc.Rsp.",o5Dlg1,{||CanRspF(c5Codigo)   },037,012,,,,.T.,,"",,,,.F. )
   elseif !lZZ5
      o5Btn4 := TButton():New( 200,376,"Excluir",o5Dlg1,{||excItem()   },037,012,,,,.T.,,"",,,,.F. )
   endif
   //
   o5LBox1:= TListBox():New( 228,272,,abGrp,140,056,,o5Dlg1,,CLR_BLACK,CLR_WHITE,.T.,,,o5Font4,"",,,,,,, ) //original 228,200,,,140,056
   o5Btn7 := TButton():New( 204,608,"Gerar Pré-Pedido",o5Dlg1,{||geraped(@o5Brw1)},052,012,,,,.T.,,"",,,,.F. )
   o5Btn8 := TButton():New( 256,608,"OK",o5Dlg1,{||grvcota()},052,012,,,,.T.,,"",,,,.F. )
   //
   if c5Oper=="A" .or. c5Oper=="E"
      // alteracao ou exclusao
      t5carga(c5Codigo)                    // carrega dados da cotação.
      crgcli(c5cliente, sua->ua_prospec)   // carrega dados do cliente
      u_fillbrw5(c5Codigo)                 // CARREGA ITENS DA COTACAO
   endif
   //
   o5Dlg1:Activate(,,,.T.)
   //Fecha a Area e elimina os arquivos de apoio criados em disco.
   if SELECT("SUB5")>0
      dbselectarea("SUB5")
      DbCloseArea()
   endif
   if SELECT("SUBL")>0
      dbselectarea("SUBL")
      DbCloseArea()
   endif
   // apaga temporarios
   Iif(File(tmpfile + GetDBExtension()),FErase(tmpfile  + GetDBExtension()) ,Nil)
   Iif(File(ClTS + GetDBExtension()),FErase(CLTS+GetDBExtension()) ,Nil)
   SetFunName(cFunBkp)
Return c5Codigo
//*********************************************
User function mymt430
   local resarea:=getarea()
   mata430()
   restarea(resarea)
return
//*********************************************
User function fillbrw5(pCota)  // carrega itens da cotação
   LOCAL NI
   local TemBioAb:=.f.   // tem bionexo pendente ?
   n5ItResp := 0
   n5ItGanh := 0
   n5TtCota := 0
   n5LucCot := 0
   n5RelPed := 0
   n5PerPed := 0
   n5LucPed := 0
   for ni:=1 to len(aGVend)
      agVend[ni][3]:=0
   next
   dbselectarea("SC6")
   dbsetorder(1)   // filial+num+item+produto
   dbselectarea("SUB5")
   zap
   dbselectarea("SUB")
   dbsetorder(1) // filial+num+item+produto
   dbseek(filSUB+pCota)
   do while !eof() .and. filSUB+pCota==SUB->UB_FILIAL+SUB->UB_NUM
      dbselectarea("SB1")
      dbsetorder(1) // filial+cod
      dbseek(filSB1+sub->ub_produto)
      dbselectarea("SUB5")
      reclock("SUB5",.t.)
      if !empty(SUB->UB_NUMPV)
         SUB5->OK := ""
      else
         IF !EMPTY(SUB->UB_BIOCONF)
            SUB5->OK := cMark
         ENDIF
      Endif
      SUB5->UBNUM    :=SUB->UB_NUM
      SUB5->UBITEM   :=SUB->UB_ITEM
      SUB5->UBNUMPCOM:=SUB->UB_NUMPCOM
      SUB5->UBITEMPC :=SUB->UB_ITEMPC
      SUB5->UBPRODUTO:=SUB->UB_PRODUTO
      SUB5->UBLOCAL  :=SUB->UB_LOCAL
      SUB5->UBDESCR  :=SB1->B1_DESC
      SUB5->UBCF     :=SUB->UB_CF
      SUB5->UBTES    :=SUB->UB_TES
      //SUB5->UBDTVALID:=SUB->UB_DTVALID
      SUB5->UBUM     :=SUB->UB_UM
      SUB5->UBQUANT  :=SUB->UB_QUANT
      SUB5->UBVRUNIT :=SUB->UB_VRUNIT
      SUB5->UBVLRITEM:=SUB->UB_VLRITEM
      SUB5->UBMPLUCRO:=SUB->UB_MPLUCRO
      SUB5->UBPRESP  :=SUB->UB_PRESP
      SUB5->UBNUMPV  :=SUB->UB_NUMPV
      SUB5->UBITEMPV :=SUB->UB_ITEMPV
      SUB5->UBCODBIO :=SUB->UB_CODBIO
      SUB5->UBPEDINT :=SUB->UB_PEDINT
      SUB5->UBSTATINT:=SUB->UB_STATINT
      SUB5->UBST     :=SUB->UB_ST
      //
      SUB5->UBCODBIO :=SUB->UB_CODBIO
      SUB5->UBSEQBIO :=SUB->UB_SEQBIO
      SUB5->UBBIOCONF:=SUB->UB_BIOCONF
      //
      SUB5->UBLTFIXO :=SUB->UB_LTFIXO
      msunlock()
      if empty(SUB->UB_NUMPV) .and. !empty(SUB->UB_CODBIO) .and. empty(SUB->UB_BIOCONF)
         // tem produtos Bionexo que ainda nao foram aprovados e/ou nao tem pedido.
         TemBioAb:=.t.
      endif
      maxitcli:=max(maxitcli,val(SUB->UB_ITEMPC))
      //
      el:=ascan(agVend,{|x| x[1]==sb1->b1_tipo})
      if el>0
         agVend[el][3]:=agVend[el][3]+SUB->UB_VLRITEM
      endif
      //
      dbselectarea("SUB")
      dbskip()
   enddo
   if !TemBioAb
      // tods itens bio que foram liberado foram faturados, entao volta cotação para status normal
      dbselectarea("SUA")
      dbsetorder(1)
      dbseek(filsua+pCota)
      reclock("SUA",.f.)
      SUA->UA_BIOCONF:=""
      msunlock()
   endif
   dbselectarea("SUB")
   valscot()
   abGrp:={}
   for ni:=1 to len(agVend)
      if agVend[ni][3]<>0
         aadd(abGrp, padr(agVend[ni][2],13)+" R$ "+transform(agVend[ni][3],"@E 9,999,999.99")+" "+transform((agVend[ni][3]/n5ttcota)*100,"@E 999.99%"))
      endif
   next
   o5LBox1:SetArray(abGrp)
   o5LBox1:GoTop()
   dbselectarea("SUB5")
   dbsetorder(sub5ordem)  // SUB5->UBDESCR
   DBGOTOP()
   o5Brw1:oBrowse:Refresh(.t.)
   o5Brw1:oBrowse:GoBottom()
return .t.
//*********************************************
static function valscot  //  calcula valores baseado na tabela temporaria.
   local _nPedItLu :=0
   local _nCotItLu :=0
   n5TtCota := 0
   n5LucCot := 0
   n5ItResp := 0
   n5ItGanh := 0
   n5RelPed := 0
   n5LucPed := 0
   n5PerPed := 0
   dbselectarea("SUB5")
   DBGOTOP()
   do while !eof()
      n5TtCota := n5TtCota+SUB5->UBVLRITEM
      n5ItResp := n5ItResp+1
      _nCotItLu +=(SUB5->UBMPLUCRO /100)*SUB5->UBVLRITEM
      if !EMPTY(SUB5->UBNUMPV)
         n5ItGanh:=n5ItGanh+1
         dbselectarea("SC6")
         dbsetorder(2)  // filial+produto+num
         dbseek(filSC6+SUB5->UBPRODUTO+SUB5->UBNUMPV)
         DO WHILE !EOF() .AND. filSC6==sc6->c6_filial .and. SUB5->UBNUMPV==sc6->c6_num .and. SUB5->UBPRODUTO==sc6->c6_produto
            n5RelPed := n5RelPed+SC6->C6_VALOR
            _nPedItLu +=(SC6->C6_MPLUCRO /100)*SC6->C6_VALOR
            dbskip()
         ENDDO
      ENDIF
      dbselectarea("SUB5")
      dbskip()
   enddo
   n5LucCot:=(_nCotItLu*100)/n5TtCota
   n5LucPed:=(_nPedItLu*100)/n5RelPed
   n5PerPed:=(n5RelPed/n5TtCota)*100
return
//*********************************************
static function t5carga(pCota)  // carrega dados da cotação para alteração ou exclusao
   dbselectarea("SUA")
   dbsetorder(1)  // filial+num
   dbseek(filsua+pCota)
   //
   d5DtInc  := SUA->UA_EMISSAO
   d5DtVal  := SUA->UA_DTLIM
   c5CodCli := SUA->UA_CLIENTE
   c5Loja   := SUA->UA_LOJA
   c5Cliente:= SUA->UA_CLIENTE + SUA->UA_LOJA
   n5ValCur := SUA->UA_MVLCURT
   c5Obs    := IF(c5Oper=="I","",MSMM(SUA->UA_CODOBS))
   n5ItCtOri:= SUA->UA_MNITECL
   //
   c5VenInt    := posicione("SA3",1,filSA3+SUA->UA_VEND ,"A3_NREDUZ")
   o5CBVInt:nAt:=ascan(aViCod,SUA->UA_VEND )
   o5CBVExt:nAt:=ascan(aVeCod,SUA->UA_VEND2)
   o5CBV3xt:nAt:=ascan(aV3Cod,SUA->UA_VOPE)  // Assis Leef 080620 10:00 - Ajustar para o campo que será criado. UA_VOPE
   o5CBox1:nAt :=ASCAN(aOric,SUA->UA_MORIGEM)
   o5CBoxT:nAt :=if(SUA->UA_PROSPEC,2,1)
   //
return
//*********************************************
static function pptocli  // troca propesct (SUS) para cliente (SA1)
   local cnpj:=""
   local pptarea:=getarea()
   if !SUA->UA_prospec
      msgalert("Operação disponivel apenas para cotações Prospect","Operação Inválida !")
      return .t.
   endif
   dbselectarea("SUS")
   dbsetorder(1)  // filial+cod
   dbseek(filsus+sua->ua_cliente+sua->ua_loja)
   if found()
      cnpj:=sus->us_cgc
   else
      alert("Falha na Busca do Codigo Prospect !"+CHR(13)+CHR(10)+filsus+sua->ua_cliente+sua->ua_loja)
      restarea(pptarea)
      return .t.
   endif
   dbselectarea("SA1")
   dbsetorder(3)  // filial+cgc
   dbseek(filsa1+cnpj)
   if found()
      dbselectarea("SUA")
      reclock("SUA",.f.)
      sua->ua_cliente:=sa1->a1_cod
      sua->ua_loja   :=sa1->a1_loja
      SUA->UA_MVLCURT:=sa1->a1_mdiavlt
      sua->ua_prospec:=.f.
      msunlock()
      alert("O T5 Será Fechado para atualizar os dados")
      o5Dlg1:End()
   ELSE
      alert("Não há cliente com o CNPJ "+cnpj+" cadastrado !")
   endif
   restarea(pptarea)
return .t.
//*********************************************
static function crgcli(pcliloj, pppc)  // carrega dados do cliente+loja
   Local lRet   := .T.
   Local VendLog:= ""
   local qrycli := ""
   local crgarea:=getarea()
   DEFAULT PPPC:=.F.   // PROSPECT
   //acha vendedor
   dbSelectArea("SA3")
   dbSetOrder(7)
   dbSeek(xFilial("SA3")+RetCodUsr())
   VendLog := SA3->A3_COD
   IF PPPC  // PROSPECT
      qrycli:="SELECT US_COD AS A1COD, US_LOJA AS A1LOJA, US_CGC AS A1CGC, US_NOME AS A1NOME, '' AS A1CLASVEN, US_EST AS A1EST, '000002' AS A1SATIV1"
      qrycli+=" ,0 AS A1SALDUP"
      qrycli+=" ,0 AS A1LC, 0 AS A1ATR, 0 AS A1MDIAVLT, '"+VENDLOG+"' AS A1VEND, '' AS A1VEND2, US_MSBLQL AS A1MSBLQL"
      qrycli+=" FROM "+RETSQLNAME("SUS")+" US  (NOLOCK) WHERE US_FILIAL='"+filsus+"' AND D_E_L_E_T_=' ' AND "
      If LEN(alltrim(pcliloj))==8 .or. LEN(alltrim(pcliloj))==7
         qrycli+=" US_COD+US_LOJA='"+PCLILOJ+"'"
      ElseIf LEN(alltrim(pcliloj))==14
         qrycli+=" US_CGC='"+PCLILOJ+"'"
      else
         qrycli+=" US_COD='#ERRO#'"
      endif
      lPrivado:=.T.
   ELSE
      qrycli:="SELECT A1_COD AS A1COD, A1_LOJA AS A1LOJA, A1_CGC AS A1CGC, A1_NOME AS A1NOME, A1_CLASVEN AS A1CLASVEN, A1_EST AS A1EST, A1_SATIV1 AS A1SATIV1"
      qrycli+=" ,A1_SALDUP AS A1SALDUP"
      qrycli+=" ,A1_LC AS A1LC, A1_ATR AS A1ATR, A1_MDIAVLT AS A1MDIAVLT, A1_VEND AS A1VEND, A1_VEND2 AS A1VEND2, A1_MSBLQL AS A1MSBLQL"
      qrycli+=" FROM "+RETSQLNAME("SA1")+" A1  (NOLOCK) WHERE D_E_L_E_T_=' ' AND A1_FILIAL='"+FILSA1+"' AND "
      If LEN(alltrim(pcliloj))==8 .or. LEN(alltrim(pcliloj))==7
         qrycli+=" A1_COD+A1_LOJA='"+PCLILOJ+"'"
      ElseIf LEN(alltrim(pcliloj))==14
         qrycli+=" A1_CGC='"+PCLILOJ+"'"
      else
         qrycli+=" A1_COD='#ERRO#'"
      endif
   ENDIF
   TCQUERY QRYCLI NEW ALIAS "XCLI"
   If EOF() .OR. EMPTY(XCLI->A1COD)
      dbselectarea("XCLI")
      DBCLOSEAREA()
      restarea(crgarea)
      alert("Codigo/Cnpj não localizado !")
      Return .F.
   ENDIF
   if XCLI->a1msblql=="1"
      MSGALERT("Cliente/Prospect com Cadastro Bloqueado !","Cadastro Bloqueado "+XCLI->A1COD+"/"+XCLI->A1LOJA)
      dbselectarea("XCLI")
      DBCLOSEAREA()
      restarea(crgarea)
      return .f.
   endif
   dbselectarea("XCLI")
   mlvndtds:= getmv("ML_VNDTDS")
   If (VendLog == XCLI->A1VEND) .OR. VendLog$mlvndtds .or. ascan(aViCod,XCLI->A1VEND)>0  //  1 branco 2 logado
      c5CodCli := XCLI->A1COD
      c5Loja   := XCLI->A1LOJA
      c5Cliente:= padr(XCLI->A1COD + XCLI->A1LOJA,14)
      c5cnpj   := XCLI->A1CGC
      c5RazSoc := XCLI->A1NOME
      c5Classi := XCLI->A1CLASVEN
      c5Risco  := ""
      c5Score  := ""
      c5Uf     := XCLI->A1EST
      n5Limite := XCLI->A1LC       //-slddev(c5CodCli,c5Loja)
      n5Dispon := XCLI->A1LC-XCLI->A1SALDUP
      c5SitFin := IF(XCLI->A1ATR>0,"Pendencia","Regular  ")
      lPrivado := (XCLI->A1SATIV1=='000002')  // CH 53897
      if !(c5CLASSI$"ABC")
         alert("Cliente sem faixa de preço especificada. Usando C")
         C5CLASSI:="C"
      endif
      //-------------------------------
      if XCLI->A1MDIAVLT<0
         reclock("XCLI",.f.)
         XCLI->A1MDIAVLT:=XCLI->A1MDIAVLT*-1
         msunlock()
      endif
      n5ValCur := XCLI->A1MDIAVLT
      If _pTpOp=="I"
         if VendLog$mlvndtds
            c5VenInt := posicione("SA3",7,filSA3+RetCodUsr(),"A3_NREDUZ")
         else
            o5CBVInt:nAt:=ascan(aVICod,XCLI->A1VEND)
         endif
         if ascan(aVECod,XCLI->A1VEND2) = 0
            o5CBVExt:nAt:=ascan(aVECod,"000127")
         else
            o5CBVExt:nAt:=ascan(aVECod,XCLI->A1VEND2)
         endif
         o5CBV3xt:nAt:=ascan(aV3Cod,VendLog)  // machado 23/07/20
      endif
      uavend :=XCLI->A1VEND
      uavend2:=XCLI->A1VEND2
      IF !PPPC
         //-------------------------------
         // carrega contatos do cliente para inclusao e alteração
         dbselectarea("SU5")
         dbsetorder(1)  // filial+codcont
         dbselectarea("AC8")
         dbsetorder(2)  // filial+entida+filent+codent+codcon
         dbseek(filAC8+"SA1"+filAC8+c5CodCli+c5loja)
         aContatD := {}
         aContatC := {}
         do while !eof() .and. filAC8+c5CodCli+c5loja==alltrim(ac8->ac8_filent+ac8->ac8_codent)
            dbselectarea("SU5")
            dbseek(filSU5+ac8->ac8_codcon)
            aadd(aContatD, alltrim(su5->u5_contat)+" "+alltrim(su5->u5_email))
            aadd(aContatC, su5->u5_codcont)
            dbselectarea("AC8")
            dbskip()
         enddo
         o5CBox3:SetItems(aContatD)
         o5CBox3:nAt:=ascan(aContatC, SUA->UA_CODCONT)
         lValidCli := u_FB001VLC(c5CodCli, c5Loja, "C", .T.)        // valida documentos 10/04/19
         IF !lValidCli
            MSGALERT("Cliente tem documentos Vencidos !","ALERTA")
         endif
      EndIf
   Else
      MsgAlert("Cliente Atendido por : "+XCLI->A1VEND+"-"+posicione("SA3",1,filSA3+XCLI->A1VEND,"A3_NREDUZ"),"Atenção!")
   ENDIF
   dbselectarea("XCLI")
   DBCLOSEAREA()
   restarea(crgarea)
return lRet
//*********************************************
static function tblSUB  // cria tabela temporaria para TELA
   Local aFds := {}
   Local cSUB
   // area pode ter ficado aberta desde a ultima utilização, testa e fecha para recriar.
   if SELECT("SUB5")>0
      dbselectarea("SUB5")
      dbclosearea()
   endif
   AADD(aFds, {"OK"       ,"C",02,0})
   Aadd(aFds, {"UBNUMPCOM" ,"C",15,0})
   Aadd(aFds, {"UBITEMPC" ,"C",06,0})
   Aadd(aFds, {"UBITEM"   ,"C",02,0})
   Aadd(aFds, {"UBPRODUTO","C",15,0})
   Aadd(aFds, {"UBLOCAL"  ,"C",02,0})
   Aadd(aFds, {"UBDESCR"  ,"C",90,0})
   Aadd(aFds, {"UBCF"     ,"C",05,0})
   //Aadd(aFds, {"UBDTVALID","D",08,0})
   Aadd(aFds, {"UBUM"     ,"C",02,0})
   Aadd(aFds, {"UBQUANT"  ,"N",14,5})
   Aadd(aFds, {"UBVRUNIT" ,"N",14,5})
   Aadd(aFds, {"UBVLRITEM","N",14,2})
   Aadd(aFds, {"UBMPLUCRO","N",11,4})
   Aadd(aFds, {"UBPRESP"  ,"C",01,0})
   Aadd(aFds, {"UBNUMPV"  ,"C",06,0})
   Aadd(aFds, {"UBTES"    ,"C",03,0})
   Aadd(aFds, {"UBITEMPV" ,"C",02,0})
   Aadd(aFds, {"UBNUM"    ,"C",06,0})
   Aadd(aFds, {"UBPEDINT" ,"C",15,0})
   Aadd(aFds, {"UBSTATINT","C",03,0})
   Aadd(aFds, {"UBST"     ,"N",14,2})
   //
   Aadd(aFds, {"UBCODBIO" ,"C",06,0})
   Aadd(aFds, {"UBSEQBIO" ,"C",04,0})
   Aadd(aFds, {"UBBIOCONF" ,"C",20,0})
   Aadd(aFds, {"UBLTFIXO" ,"C",01,0})
   //
   cSUB := CriaTrab( aFds, .T. )
   cSUB2:= CriaTrab( NIL, .F. )
   cSUB3:= CriaTrab( NIL, .F. )
   Use (cSUB) Alias SUB5 New Exclusive
   DBCREATEINDEX(cSUB  ,"UBITEM" ,{ || UBITEM })
   DBCREATEINDEX(cSUB2 ,"UBDESCR",{ || UBDESCR })
   DBCREATEINDEX(cSUB3 ,"UBPRODUTO",{ || UBPRODUTO })
   dbClearind()
   dbSetIndex( cSUB)
   dbSetIndex( cSUB2)
   dbSetIndex( cSUB3)
   dbsetorder(sub5ordem)
return cSUB
//*********************************************
Static Function Disp()  //Funcao executada ao Marcar/Desmarcar um registro.
   if empty(SUB5->ubnumpv) .and. SUB5->UBQUANT>0
      RecLock("SUB5",.F.)
      If Marked("OK")
         SUB5->OK := cMark
      Else
         SUB5->OK := ""
      Endif
      MSUNLOCK()
      o5Brw1:oBrowse:Refresh()
   else
      MsgInfo("Item já faturado/Qt.Invalida","Atenção")
      SUB5->OK := ""
   endif
Return
//*********************************************
static function infoprd  // chama tela de informações do produto
   local t5area:=getarea()
   u_T9()
   restarea(t5area)
return
//*********************************************
static function fwprd  // chama tela de followup do produto
   local t5area:=getarea()
   u_T10()
   restarea(t5area)
return
//*********************************************
static function fwcli  // chama tela de followup do cliente
   local t5area:=getarea()
   if sua->ua_prospec
      msgalert("Follow Up Disponivel apenas para CLIENTES", "Prospect")
   else
      u_T7()
   endif
   restarea(t5area)
return
//*********************************************
static function altitem(pNCot, pItem, pCodIte,cTipOpe)  // chama tela de inc/alt itens da cotacao
   local t5area:=getarea()
   Local vcota :=pNCot
   Local vitem :=pItem
   Local vcodi :=pCodIte
   Local nRegSUB5 := SUB5->(recno())
   Local aMarkBg := {}//Array que recebe as posições dos checks da SUB5
   local rT11    :={}
   //-------------------
   if o5CBV3xt:nAt==0
      MSGALERT("Selecione um Operador Válido !","Falta Operador")
      return .t.
   endif
   if empty(av3cod[o5CBV3xt:nAt])
      MSGALERT("Selecione um Operador Válido !","Falta Operador")
      return .t.
   endif
   //-------------------
   IF !EMPTY(SUA1->UACODBION) .AND. cTipOpe="I"
      dbselectarea("SZ7")
      dbsetorder(3)  // FILIAL+CODBION
      dbseek(xFilial("SZ7")+SUA1->UACODBION)
      dbselectarea("SUB5")
      IF (MSDATE() < SZ7->Z7_DTVENC .or. (MSDATE()==SZ7->Z7_DTVENC .and. Left(Time(),5)<SZ7->Z7_HRVENC))
         MsgAlert("Apenas cotações Vencidas podem ter inclusões via CCN."+chr(13)+chr(10)+"Vence em : "+dtoc(SZ7->Z7_DTVENC)+" as "+SZ7->Z7_HRVENC+" Horas", "Cotação Ainda Válida !"+SUA1->UACODBION)
         Return .t.
      Endif
   ENDIF
   //-------------------
   dbselectarea("SUB5")
   dbgotop()
   while !(EOF())
      aadd(aMarkBg,{SUB5->UBITEM,SUB5->OK})
      SUB5->(dbskip())
   End
   if cTipOpe="A"
      SUB5->(DbGoto(nRegSUB5))
   endif
   // Bloco correção do check desmarcado ao alterar/adicionar itens. Diognes
   if !empty(c5CodCli)
      if !c5tdok()
         return .t.
      endif
      // Grava alterações na SUA
      CursorWait()   // Assis 18/06/19 - 10:46
      grvSua()
      CursorArrow()
      rt11:=u_T11(vcota, vitem, vcodi, c5CodCli, c5Loja, if(o5cboxt:nat==2,"P","C"), c5Uf)
   else
      msgalert("Informe dados do Cliente.","Atenção")
   endif
   // atualiza tela
   restarea(t5area)
   CursorWait()   // Assis 18/06/19 - 10:46
   u_fillbrw5(c5Codigo)
   //VALSCOT()
   // Bloco correção do check desmarcado ao alterar/adicionar itens. Diognes
   dbselectarea("SUB5")
   dbgotop()
   do while !eof()
      sub5ok:=ascan(aMarkBg, {|x| x[1]==sub5->UBITEM})
      if sub5ok>0
         SUB5->OK := aMarkBg[sub5ok][2]
      endif
      dbskip()
   enddo
   // posiciona na linha incluida/alterada
   dbselectarea("SUB5")
   dbsetorder(2)  // descricao
   if len(rt11)>15
      // a posição 16 contem o codigo
      if rt11[16]==NIL
         dbgobottom()
      else
         dbseek(alltrim(posicione("SB1",1,filsb1+rt11[16],"B1_DESC" )))
      endif
      sub5ubitem:=sub5->ubitem
      if sub5ordem==1
         dbsetorder(1)
         dbseek(sub5ubitem)
      endif
   endif
   o5Brw1:oBrowse:Refresh(.t.)
   //o5Brw1:oBrowse:GoBottom()
   //if cTipOpe="A"
   //   SUB5->(DbGoto(nRegSUB5))
   //endif
   CursorArrow()
return
//*********************************************
static function c5tdok   /// valida campos obrigatorios
   local lRet:=.t.
   IF mlaltcota<>'S'
      msgalert("Alteração não Permitida", "Alteração Negada")
      lret:=.f.
   endif
   IF o5CBox1:nAt < 2
      MSGALERT("Selecione uma Origem Válida !","Falta Origem")
      lret:=.f.
   endif
   if o5CBVInt:nAt < 2
      MSGALERT("Selecione um Vendedor Interno Válido !","Falta Vendedor")
      lret:=.f.
   endif
   if o5CBVExt:nAt < 2
      MSGALERT("Selecione um Vendedor Externo Válido !","Falta Vendedor")
      lret:=.f.
   endif
   if d5DtVal<date()
      MSGALERT("Cotação Vencida não pode ser alterada !","Validade Expirada")
      lret:=.f.
   endif
   dbselectarea("SA1")
   dbsetorder(1)
   dbseeK(xFilial("SA1")+c5CodCli+c5Loja)
   if sa1->a1_msblql=="1"
      MSGALERT("Cadastro do Cliente foi bloqueado!","Cadastro Bloqueado")
      dbselectarea("SUB5")
      lret:=.f.
   endif
   dbselectarea("SUB5")
return lRet
//*********************************************
static function geraped(pobrw)  // chama tela de gravavao de pedido
   local t5area   :=getarea()
   local ntotsel  :=0
   local aItemFat :={}
   local aItemMark:={}
   Local lGerPed  := .F.
   Local lPedSena :=.F.
   local mgmin    :=0  // margem minima do cliente da faixa do cliente (ver tbm arquivos PDV)
   local nposprd  :=0
   local aprdlst  :={}
   Local nL
   local lFok     := .f.
   DbSelectArea("ZZ5") // verifica se a cotação esta liberada
   DbSetOrder(2)       // filial+ubnum
   if dbseek(xfilial("ZZ5")+sua->ua_num)
      if empty(zz5->zz5_status)
         msgalert("Cotação Ainda Nao Respondida para FUNCIONAL !","Nao Respondida!")
      elseif zz5->zz5_status=="LIBER"
         lfok:=.t.
      endif
      if !lfok
         restarea(t5area)
         return .t.
      endif
   endif
   restarea(t5area)
   //------------------------------------
   if !empty(SUA->UA_STATINT)
      msgalert("Cotação tem Itens Pendentes de Aprovacao (Laranja). Aguarde liberação !","Aguarda Liberacao !")
      return .t.
   endif
   if SUA->UA_prospec
      msgalert("Informe um cliente Válido !","Cotação Prospect !")
      return .t.
   endif
   if (alltrim(c5TpVndn))==''
      MSGALERT("Selecione uma Operação Válida !","Falta Operação")
      return .t.
   endif
   if n5ItCtOri<=0
      MSGALERT("Informe o Número de Itens da Cotação Original !","Aviso")
      return .t.
   endif
   //-------------------
   if o5CBV3xt:nAt==0
      MSGALERT("Selecione um Operador Válido !","Falta Operador")
      return .t.
   endif
   if empty(av3cod[o5CBV3xt:nAt])
      MSGALERT("Selecione um Operador Válido !","Falta Operador")
      return .t.
   endif
   if !c5tdok()  // valida campos base da cotação
      return .t.
   endif
   if !valsub(sua->ua_num)  // valida valores e quantidades vindas do bionexo
      return .t.
   endif
   //====================================================
   // atualiza dados da tela na SUA  // 20/08/20
   if SUA->UA_VOPE<>aV3Cod[o5CBV3xt:nAt] .and. o5CBV3xt:nAt>1
      if !MSGNOYES("Alterar para "+aV3Nom[o5CBV3xt:nAt]+" ?","Alteração de Vendedor OPERADOR")
         return .t.
      endif
      DBSELECTAREA("SUA")
      RECLOCK("SUA",.F.)
      SUA->UA_VOPE   :=aV3Cod[o5CBV3xt:nAt]
      MSUNLOCK()
   endif
   //====================================================
   dbselectarea("SUB5")
   dbgotop()
   aprdlst:={}
   do while !eof()
      if SUB5->OK==cMark
         nposprd:=ascan(aprdlst, {|x| x[1]==SUB5->UBPRODUTO})
         if nposprd==0
            aadd(aprdlst , {SUB5->UBPRODUTO, SUB5->UBQUANT, "", "01"})
         else
            aprdlst[nposprd][2] :=aprdlst[nposprd][2]+SUB5->UBQUANT
         endif
         nTotSel := nTotSel+SUB5->UBVLRITEM
         aadd(aItemMark,SUB5->UBITEM)
      EndIf
      dbskip()
   enddo
   dbgotop()
   if ntotsel<=0
      MSGALERT("Nenhum Item Selecionado !","Aviso")
      return .t.
   endif
   lret:=.t.
   dbselectarea("SB2")
   dbsetorder(1)   // filial+cod+local
   for nposprd:=1 to len(aprdlst)
      SB2->( MsSeek( filsb2 + aprdlst[nposprd][1]+aprdlst[nposprd][4] ) )
      nSaldo := SaldoSB2()
      If nSaldo < aprdlst[nposprd][2] .and. empty(aprdlst[nposprd][3])
         lRet := .F.
         // nao tem saldo suficiente
         viewsld(filsb2,aprdlst[nposprd][1],aprdlst[nposprd][4])
         Exit
      Endif
   next
   dbselectarea("SUB5")
   if !lret
      dbgotop()
      return .t.
   endif
   if lPedSena  // 03/07/20 cleiton orienta não fazer a dupla validação.
      msgalert("Existem itens com preços abaixo da faixa do cliente : "+str(mgmin,2,0)+"%","Solicita Autorização")
      if !u_PrcEsp(.t.)
         MSGALERT("Geração do Pedido não Autorizada !","Aviso")
         dbselectarea("SUB5")
         dbgotop()
         return .f.
      endif
   endif
   //==================================
   aItemFat:=u_T5a(@lGerPed)         ///   tela de pre pedido
   //==================================
   // verifica e desfaz reservas pendentes.
   dbselectarea("SUBH")
   dbgotop()
   do while !eof()
      If !empty(SUBH->UBRESERVA)
         if alltrim(SUBH->UBRESERVA)=="TABAUX"
            dbselectarea("SUBL")
            dbseek(subh->ubitem+subh->ubproduto)
            do while !eof() .and. subh->ubitem+subh->ubproduto==subl->ubitem+subl->ubproduto
               DbSelectArea('SC0')
               DbSetOrder(1)
               DbSeek(filSUA+SUBL->UBRESERVA)
               a430Reserv({3,SC0->C0_TIPO,SC0->C0_DOCRES,SC0->C0_SOLICIT,SC0->C0_FILRES},;
               SC0->C0_NUM,;
               SC0->C0_PRODUTO,;
               SC0->C0_LOCAL,;
               SC0->C0_QUANT,;
               { SC0->C0_NUMLOTE,;
               SC0->C0_LOTECTL,;
               SC0->C0_LOCALIZ,;
               SC0->C0_NUMSERI})
               dbselectarea("SUBH")
               RECLOCK("SUBH",.F.)
               SUBH->UBRESERVA:=""
               SUBH->UBDTVALID:=CTOD("")
               MSUNLOCK()
               dbselectarea("SUBL")
               RECLOCK("SUBL",.F.)
               dbdelete()
               MSUNLOCK()
               dbskip()
            enddo
         else
            DbSelectArea('SC0')
            DbSetOrder(1)
            IF DbSeek(filSUA+SUBH->UBRESERVA)
               a430Reserv({3,SC0->C0_TIPO,SC0->C0_DOCRES,SC0->C0_SOLICIT,SC0->C0_FILRES},;
               SC0->C0_NUM,;
               SC0->C0_PRODUTO,;
               SC0->C0_LOCAL,;
               SC0->C0_QUANT,;
               { SC0->C0_NUMLOTE,;
               SC0->C0_LOTECTL,;
               SC0->C0_LOCALIZ,;
               SC0->C0_NUMSERI})
               //
            ENDIF
         endif
      endif
      dbselectarea("SUBH")
      IF !EMPTY(SUBH->UBLOTECTL) .OR. !EMPTY(SUBH->UBRESERVA)
         RECLOCK("SUBH",.F.)
         SUBH->UBLOTECTL:=""
         SUBH->UBRESERVA:=""
         SUBH->UBDTVALID:=CTOD("")
         MSUNLOCK()
      ENDIF
      dbskip()
   enddo
   //
   restarea(t5area)
   u_fillbrw5(c5Codigo)
   ///*
   //Refazer marcação
   //*/
   if !(lGerPed)
      for nL:=1 to len(aItemMark)
         dbselectarea("SUB5")
         dbsetorder(1)
         DbSeek(aItemMark[nL])
         if !eof()
            Reclock("SUB5",.F.)
            SUB5->OK := cMark
            MsUnlock()
         EndIf
      Next nL
      dbsetorder(sub5ordem)
      dbgotop()
   endif
   ///*  --------- */
   pobrw:oBrowse:Refresh(.t.)
return
//*********************************************
static function grvcota()  // validação e gravacao das alteracoes na cotação
   local t5area:=getarea()
   local filsz7:=xfilial("SZ7")
   IF o5CBox1:nAt==0
      MSGALERT("Selecione uma Origem Válida !","Falta Origem")
      return .t.
   endif
   if o5CBVInt:nAt==0
      MSGALERT("Selecione um Vendedor Interno Válido !","Falta Vendedor")
      return .t.
   endif
   if o5CBVExt:nAt==0
      MSGALERT("Selecione um Vendedor Externo Válido !","Falta Vendedor")
      return .t.
   endif
   if o5CBV3xt:nAt==0
      MSGALERT("Selecione um Operador Válido !","Falta Operador")
      return .t.
   endif
   if empty(av3cod[o5CBV3xt:nAt])
      MSGALERT("Selecione um Operador Válido !","Falta Operador")
      return .t.
   endif
   if n5ItCtOri<=0
      MSGALERT("Informe o Numero de Itens da Cotação Original!","Aviso")
      return .t.
   endif
   if empty(c5CodCli)
      MsgAlert("Informe os dados do Cliente","Atenção")
      Return .T.
   EndIf
   IF mlaltcota<>'S'
      msgalert("Alteração não Permitida", "Alteração Negada")
      return .t.
   endif
   if d5DtVal<date()
      MSGALERT("Cotação Vencida não pode ser alterada !","Validade Expirada")
      return .t.
   endif
   if SUA->UA_VOPE<>aV3Cod[o5CBV3xt:nAt] .and. o5CBV3xt:nAt>1
      if !MSGNOYES("Alterar para "+aV3Nom[o5CBV3xt:nAt]+" ?","Alteração de Vendedor OPERADOR")
         return .t.
      endif
   endif
   // Grava alterações na SUA
   grvSua()
   //-----------------------
   dbselectarea("SUB5")
   dbgotop()
   do while !eof()
      dbselectarea("SUB")
      dbsetorder(1) // filial+num+item+produto
      dbseek(filSUB+c5Codigo+SUB5->ubitem)
      if found()
         reclock("SUB",.f.)
      else
         reclock("SUB",.t.)
         SUB->UB_FILIAL:=filSUB
         SUB->UB_ITEM  :=SUB5->UBITEM
         SUB->UB_NUM   :=c5Codigo
      endif
      SUB->UB_NUMPCOM:=SUB5->UBNUMPCOM
      SUB->UB_ITEMPC :=SUB5->UBITEMPC
      SUB->UB_PRODUTO:=SUB5->UBPRODUTO
      SUB->UB_LOCAL  :=POSICIONE("SB1",1,filSB1+SUB5->UBPRODUTO,"B1_LOCPAD")
      SUB->UB_CF     :=SUB5->UBCF
      SUB->UB_TES    :=SUB5->UBTES
      //SUB->UB_DTVALID:=SUB5->UBDTVALID
      SUB->UB_UM     :=SUB5->UBUM
      SUB->UB_QUANT  :=SUB5->UBQUANT
      SUB->UB_VRUNIT :=SUB5->UBVRUNIT
      SUB->UB_VLRITEM:=SUB5->UBVLRITEM
      SUB->UB_MPLUCRO:=SUB5->UBMPLUCRO
      SUB->UB_PRESP  :=SUB5->UBPRESP
      SUB->UB_NUMPV  :=SUB5->UBNUMPV
      SUB->UB_PEDINT :=SUB5->UBPEDINT
      SUB->UB_STATINT:=SUB5->UBSTATINT
      SUB->UB_ST     :=SUB5->UBST
      SUB->UB_LTFIXO :=SUB5->UBLTFIXO
      msunlock()
      dbselectarea("SUB5")
      dbskip()
   enddo
   restarea(t5area)
   //
   if !empty(sua1->uacodbion)
      dbselectarea("SZ7")
      dbsetorder(3)  // filial+codbion
      if dbseek(filsz7+sua1->uacodbion)
         // se bionexo ou apoio.
         z8cod:=sz7->z7_cod
         IF (MSDATE() < SZ7->Z7_DTVENC .or. (MSDATE()==SZ7->Z7_DTVENC .and. Left(Time(),5)<SZ7->Z7_HRVENC))
            IF MsgYesNo("Deseja responder a cotação "+sz7->z7_cod+" ?")
               reclock("SZ7",.f.)
               sz7->z7_STATUS:='3'  // marca como liberado
               msunlock()
               if sz7->z7_origem=="B"
                  Processa({|| U_FB105WS(sz7->z7_cod, .F. ) },"Respondendo cotação BIONEXO.." )
               elseif sz7->z7_origem=="A"
                  Processa({|| U_FA105WS(sz7->z7_cod, .F. ) },"Respondendo cotação APOIO..." )
               endif
            endif
         endif
      endif
      DbSelectArea("ZZ5")
      DbSetOrder(2)       // filial+ubnum
      if dbseek(xfilial("ZZ5")+sua1->uacodbion)
         if empty(zz5->zz5_status)
            // se Funcional
            IF MsgYesNo("Deseja responder a cotação "+sua1->uacodbion+" ?")
               EnvRspF(sua1->uacodbion)
            endif
         ENDIF
      endif
   endif
   //
   restarea(t5area)
   SysRefresh()
   o5Dlg1:End()
return
//*********************************************
Static Function grvSua () //GRava a SUA quando chama a T11 OU quando da OK na T5
   // GRAVA SUA
   dbselectarea("SUA")
   dbsetorder(1)  // filial+num
   dbseek(filsua+c5Codigo)
   if found()
      if mlrvlcota=="S"
         d5DtVal  := dDatabase+mlvalcota
      endif
      reclock("SUA",.f.)
   else
      reclock("SUA",.t.)
      SUA->UA_FILIAL :=filSUA
      SUA->UA_NUM    :=c5Codigo
      SUA->UA_EMISSAO:=d5DtInc
      SUA->UA_VEND   :=aViCod[o5CBVInt:nAt]
      SUA->UA_MVEND  :=posicione("SA3",1,xFilial("SA3")+aViCod[o5CBVInt:nAt],"A3_NOME")
      SUA->UA_CLIENTE:=c5codCli
      SUA->UA_LOJA   :=c5Loja
   endif
   SUA->UA_DTLIM  :=d5DtVal
   SUA->UA_MORIGEM:=aOric[o5CBox1:nAt]
   SUA->UA_MVLCURT:=n5ValCur
   SUA->UA_MTPOPER:=''
   SUA->UA_MNITECL:=n5ItCtOri
   SUA->UA_VEND2  :=aVeCod[o5CBVExt:nAt]
   SUA->UA_VOPE   :=aV3Cod[o5CBV3xt:nAt]
   SUA->UA_CODCONT:=if(o5CBox3:nAt>0,aContatC[o5CBox3:nAt],"")
   MSUNLOCK()
   MSMM(SUA->UA_CODOBS,35,,c5Obs,1,,,"SUA","UA_CODOBS")
Return .T.
//*********************************************
static function trocavnd
   if SUA->UA_VEND<>aViCod[o5CBVInt:nAt] .and. o5CBVInt:nAt>1
      if MSGNOYES("Alterar para "+aViNom[o5CBVInt:nAt]+" ?","Alteração de Vendedor Interno")
         reclock("SUA",.f.)
         SUA->UA_VEND   :=aViCod[o5CBVInt:nAt]
         SUA->UA_MVEND  :=posicione("SA3",1,xFilial("SA3")+aViCod[o5CBVInt:nAt],"A3_NOME")
         msunlock()
      endif
   endif
return .t.
//*********************************************
static function envmail  // chama tela de envio de email
   local t5area:=getarea()
   u_T14()
   restarea(t5area)
return
//*********************************************
static function geraPDF()
   local t5area:=getarea()
   u_T5b('pdf')
   restarea(t5area)
return
//*********************************************
static function ExcItem   // exclui item da cotação
   local z8cod:=""
   local z8seq:=""
   local filsz7:=xfilial("SZ7")
   if empty(SUB5->UBPRODUTO)
      return .t.
   endif
   IF !empty(SUB5->UBNUMPV)
      msgalert("Item faturado - Alteração não Permitida", "Alteração Negada")
      return .t.
   endif
   if d5DtVal<date()
      MSGALERT("Cotação Vencida não pode ser alterada !","Validade Expirada")
      return .t.
   endif
   IF mlaltcota<>'S'
      msgalert("Alteração não Permitida", "Alteração Negada")
      return .t.
   endif
   if MsgNoYes("Confirma Exlusão do Item "+SUB5->UBITEM+"/"+SUB5->UBPRODUTO+" ?", "Excluir Item" )
      if !empty(SUB5->UBNUM)
         dbselectarea("SUB")
         dbsetorder(1) // filial+num+item+produto
         dbseek(filSUB+SUB5->UBNUM+SUB5->UBITEM+SUB5->UBPRODUTO)
         z8seq:=sub->ub_seqbio
         reclock("SUB",.f.)
         dbdelete()
         msunlock()
         IF !EMPTY(SUA1->UACODBION)
            // cotação bionexo - zera o preco em Z8
            dbselectarea("SZ7")
            dbsetorder(3)  // filial+codbion
            dbseek(filsz7+sua1->uacodbion)
            z8cod:=sz7->z7_cod
            dbselectarea("SZ7")
            dbsetorder(1)  // filial+cod+SEQ
            dbseek(filsub+z8cod+z8seq)
            if found()
               reclock("SZ8",.f.)
               sz8->z8_prcunit:=0
               sz8->z8_total  :=0
               sz8->z8_mplucro:=0
               sz8->z8_prcesp :=0
               msunlock()
            endif
         ENDIF
      endif
      dbselectarea("SUB5")
      reclock("SUB5",.f.)
      dbdelete()
      msunlock()
      dbgotop()
      o5Brw1:oBrowse:Refresh(.t.)
   endif
   u_fillbrw5(c5Codigo)
return .t.
//*********************************************
static function slddev(p5CodCli,p5Loja)
   local cquery :=""
   local sldarea:=getarea()
   Local nRet   :=0
   CQUERY:="SELECT SUM(E1_SALDO) AS SALDO FROM "+RetSqlName("SE1")+" E1 (NOLOCK) "
   cquery+=" WHERE E1_FILIAL='"+xFilial("SE1")+"' AND E1_CLIENTE='"+C5CODCLI+"' AND E1_LOJA='"+C5LOJA+"' AND D_E_L_E_T_=' '"
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"XSE1",.T.,.T.)
   dbgotop()
   IF !EOF()
      nret:=XSE1->SALDO
   endif
   dbselectarea("XSE1")
   dbclosearea()
   restarea(sldarea)
return nRet
//*********************************************
// 1 - Seleciona/ 2 - desmarca/ 3 - inverte seleção
// dos itens de cotação
// Leef Tecnologia - Viviane Gussi - 04/04/2019
// -----------------------------------------------
Static Function ExecBotoes(nPar)
   dbSelectArea("SUB5")
   dbGoTop()
   DO CASE
      CASE nPar==1
         While SUB5->(!EOF())
            Reclock("SUB5",.F.)
            if empty(SUB5->ubnumpv) .AND. sub5->ubquant>0
               SUB5->OK := cMark
            else
               SUB5->OK := ""
            endif
            MsUnlock()
            SUB5->(dbSkip())
         EndDo
      CASE nPar==2
         While SUB5->(!EOF())
            Reclock("SUB5",.F.)
            SUB5->OK := ""
            MsUnlock()
            SUB5->(dbSkip())
         EndDo
      CASE nPar==3
         While SUB5->(!EOF())
            Reclock("SUB5",.F.)
            If !Marked("OK") .and.empty(SUB5->ubnumpv) .AND. sub5->ubquant>0
               SUB5->OK := cMark
            Else
               SUB5->OK := ""
            End If
            MsUnlock()
            SUB5->(dbSkip())
         EndDo
   END CASE
   o5Brw1:oBrowse:Refresh()
   o5Brw1:oBrowse:GoBottom()
Return
//*****************************************
static function valTPVenda()
   Local lret := .T.
   if alltrim(c5TpVndn) <> '01'
      lret := u_vSenha1(.t.,'Alteracao Tipo de Venda', , ,'CRM')
      if !lret
         c5TpVndn := '01'
         o5CBTpV:CtrlRefresh()
         o5Dlg1:Refresh()
      EndIf
   endIf
return lret
//*****************************************
Static Function ViewSld(pfil, pPrd, ploc)  // mostra composição do saldo Disponivel
   Private cSldMget1:=""
   SetPrvt("oFont1","oSldDlg1","oSldMget1","oSldBtn1")
   cSldMget1:="Composição do saldo "
   cSldMget1+=CRLF
   cSldMget1+="Saldo B2 : "+str(SaldoSB2()        ,9,0)+CRLF
   cSldMget1+="   B2_QATU    = "+str(SB2->B2_QATU   ,9,0)+CRLF
   cSldMget1+="   B2_QEMP    = "+str(SB2->B2_QEMP   ,9,0)+CRLF
   cSldMget1+="   B2_RESERVA = "+str(SB2->B2_RESERVA,9,0)+CRLF
   cSldMget1+="   B2_QPEDVEN = "+str(SB2->B2_QPEDVEN,9,0)+CRLF
   cSldMget1+="   B2_QACLASS = "+str(SB2->B2_QACLASS,9,0)+CRLF
   cSldMget1+="Em SAIDA : "+str(u_QRYSAIDA(pprd),9,0)
   osldFont1  := TFont():New( "Courier New",0,-11,,.F.,0,,400,.F.,.F.,,,,,, )
   oSldDlg1   := MSDialog():New( 092,232,341,601,"Saldo Insuficiente Para "+pPrd,,,.F.,,,,,,.T.,,,.T. )
   oSldMget1  := TMultiGet():New( 004,004,{|u| If(PCount()>0,cSldMget1:=u,cSldMget1)},oSldDlg1,168,092,oSldFont1,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.T.,,,.F.,,  )
   oSldBtn1   := TButton():New( 100,072,"OK",oSldDlg1,{||oSldDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   oSldDlg1:Activate(,,,.T.)
Return
//*****************************************
USER FUNCTION LFIMPT5  // apresenta impostos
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
      MaFisAdd(sub5->ubproduto,;    // 01 - Codigo do Produto                    ( Obrigatorio )
      cTes       ,;             // 02 - Codigo do TES                        ( Opcional )
      sub5->ubquant ,;          // 03 - Quantidade                           ( Obrigatorio )
      sub5->ubvrunit,;          // 04 - Preco Unitario                       ( Obrigatorio )
      0              ,;         // 05 - Desconto
      ""           ,;           // 06 - Numero da NF Original                ( Devolucao/Benef )
      ""             ,;         // 07 - Serie da NF Original                 ( Devolucao/Benef )
      0,;                       // 08 - RecNo da NF Original no arq SD1/SD2
      0,;                       // 09 - Valor do Frete do Item               ( Opcional )
      0,;                       // 10 - Valor da Despesa do item             ( Opcional )
      0,;                       // 11 - Valor do Seguro do item              ( Opcional )
      0,;                       // 12 - Valor do Frete Autonomo              ( Opcional )
      sub5->ubvlritem,;         // 13 - Valor da Mercadoria                  ( Obrigatorio )
      0,;                       // 14 - Valor da Embalagem                   ( Opcional )
      SB1->(RecNo()),;          // 15 - RecNo do SB1
      0)                        // 16 - RecNo do SF4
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
static function leoper  //Carrega novos operadores para aV3nom e aV3dom (vendedor do cliente e vendedores parceiros
   // carrega os operadores  para a T5 incluido por Assis
   // operadores sao parceiros - machado 28/08/20
   local kk:=0
   local vndlog :=avicod[oCBVLg:nAt]
   Local BasecV :={vndlog}
   local filSA3 :=xfilial("SA3")
   dbselectarea("SA3")
   dbsetorder(2)  // filial+nome
   dbseek(filsa3)
   do while !eof() .and. sa3->a3_filial==filsa3
      if sa3->a3_tipo=='P'
         aadd(BaseCv, sa3->a3_cod)
      endif
      dbskip()
   enddo
   aV3nom :={""}  // nomes de vendedores / OPERADOR - chamado 48179
   aV3Cod :={""}  // espelho com codigos de vendedores / OPERADOR - chamado 48179
   dbselectarea("Z08")
   DBSETORDER(1)
   dbseek(filZ08+VNDLOG)
   do while !eof()
      if z08->z08_CVEND ==vndlog
         AADD(BASECV, Z08->Z08_CVREL)
      endif
      dbselectarea("Z08")
      dbskip()
   enddo
   dbselectarea("SA3")
   DBSETORDER(1)
   for kk:=1 to len(BASECV)
      dbseek(filSA3+BASECV[kk])
      if ascan(aV3Cod, sa3->a3_cod)==0
         aadd(aV3nom, alltrim(sa3->a3_NREDUZ))
         aadd(aV3Cod, sa3->a3_cod)
      endif
   next
return
//****************************************************
static function VALSUB(pUBNUM)  // valida itens da SUB antes do Pre Pedido.
   local lRet     := .t.
   local ubarea   := getarea()
   local filsub   := xfilial("SUB")
   local filsa1   := xfilial("SA1")
   local filsf4   := xfilial("SF4")
   local filsb1   := xfilial("SB1")
   local crlf     := chr(13)+chr(10)
   local adds     := {}
   local faixaok  := .t.
   Local CFORCA_A  := SUPERGETMV( "ML_PRECO_A", .F., "")
   local a1clasven:= posicione("SA1",1,filSA1+c5CodCli+c5Loja,"A1_CLASVEN")
   Private cAvisos :=""
   Private nbTotal :=0
   do while .t.
      lret:=.t.
      dbselectarea("SUB5")
      dbgotop()
      do while !eof()
         if SUB5->OK==cMark
            if empty(sub5->ubcodbio)
               // item normal CCN nao re-valida
               // alert(sub5->ubitem+" OK")
            else
               nBLucro   := sub5->ubMPLUCRO
               nbQuantid := sub5->ubQUANT
               nBPrUniVen:= round(sub5->ubvrunit,4)
               NBPRESP   := if(sub5->ubpresp=="S",nBPrUniVen,0)
               //
               dbselectarea("SB1")
               dbsetorder(1)
               dbseek(filsb1+sub5->ubproduto)
               //                    1       2      3     4  5  6  7  8      9          10     11      12      13       14    15          16      17
               //array de retorno sugerido,minimo,maximo, A ,B ,C ,D ,E , FAIXACLI  , INIFX, anvisa, cforcaa, margem, prcesp, b1_mprcmin, b1_cod, dispon
               //                    n       n      n     n  n  n  n  n   A1_CLASVEN    n     n        C       n         n    n           c       n
               adds     := u_calcvals(.f., .f., sub5->ubproduto, c5CodCli, c5Loja, if(o5cboxt:nat==2,"P","C"), c5Uf)   // calcula total, margem
               cTES     := MaTesInt( 2, "01", c5CodCli, c5Loja, "C", sub5->ubproduto )
               faixaok  :=.t.
               if       (nBLucro>= -2.00 .and. (a1clasven=="A" .or. SB1->B1_TIPO$CFORCA_A))
                  // ok
               elseif   (nBLucro>=  0.00 .and. a1clasven=="B")
                  // ok
               elseif   (nBLucro>=  1.00 .and. a1clasven=="C")
                  // ok
               else
                  faixaok:=.f.
               endif
               dbSetOrder(1)
               dbSelectArea("SF4")
               DBSeek(filSF4+ cTes)
               tesok:=FOUND()
               nBPrMax   :=round(adds[3]   ,4)
               nBPrMin   :=round(adds[2]   ,4)
               nBPresp   :=round(adds[14]  ,4)
               nBPrAnv   :=round(adds[11]  ,4)
               nBPrUniVen:=round(nBPrUniVen,4)
               logt5:=""
               if adds[15]>0 .and. (nBPrUniVen<round(adds[15],4)) .and. (sub5->ubpresp<>"S")
                  logt5:=logt5+'Sugerido Menor que o Minimo :'+transform(adds[15],"@E 999,999.9999")+crlf
               endif
               if (nBPrUniVen>round(adds[11],4))  // .and. (sub5->ubpresp<>"S")
                  // chamado 51174 PROIBIDO>ANVISA
                  logt5:=logt5+'É maior que ANVISA '+transform(adds[11],"@E 999,999.9999")+crlf
               endif
               if !(sub5->ubquant% SB1->B1_QE==0)
                  logt5:=logt5+'Multiplo incorreto '+transform(sub5->ubquant% SB1->B1_QE,"@E 9999.99")+crlf
               endif .and.
               if (sub5->ubquant>adds[17])
                  logt5:=logt5+'Qtd Maior que Disponivel '+transform(adds[17], "99999")+crlf
               endif
               if !tesok
                  logt5:=logt5+'Não tem TES Válida'+crlf
               endif
               if !faixaok  .and. (sub5->ubpresp<>"S")
                  logt5:=logt5+'Lucro:'+transform(nBLucro,"@E 99,999.9999")+" Fora da Faixa "+a1clasven+crlf
               endif
               if !empty(logt5)
                  // chama t11 para corrigir
                  nAcao:=aviso(logt5,'Item: '+sub5->ubitem+"="+sub5->ubproduto, {"Corrigir","Desmarcar"})
                  if nAcao==2
                     dbselectarea("SUB5")
                     reclock("SUB5", .f.)
                     SUB5->OK:=""
                     msunlock()
                  else
                     u_T11(sub5->ubnum, sub5->ubitem, sub5->ubproduto, c5CodCli, c5Loja, if(o5cboxt:nat==2,"P","C"), c5Uf)
                     lret:=.f.
                  endIf
               endif
            endif
         endif
         dbselectarea("SUB5")
         dbskip()
      enddo
      if lret
         // conferiu tudo e a t11 nao precisou ser chamada
         exit
      else
         // condição para interromper o laço de checagem
         if MsgNoYes( "Você pode interromper a validação,"+crlf+"mas não será possivel gerar pedido."+crlf+"Deseja Interromper ?", "Ainda pode haver erros")
            exit
         endif
      endif
   enddo
   dbselectarea("SUB")
   dbsetorder(1)  // filial+num
   dbseek(filsub+pUBNUM)   // se posiciona no primeiro
   restarea(ubarea)
return lRet
//************************************
user function trodat()
   //----Leef - Douglas - Agosto/2022
   //----Alteração Data de Validade
   local retorno:=date()
   if u_Vsenha1(.t.,"Validade De "+DTOC(d5DtVal)+" Para ",date(),@retorno,'CRM')
      d5DtVal:= retorno
      dbselectarea("SUA")
      dbsetorder(1)
      dbseek(filSUA+c5Codigo)
      reclock("SUA",.f.)
      SUA->UA_DTLIM  :=d5DtVal
      msunlock()
   endif
return
//************************************
static function EnvRspF(c5Codigo) // envia resposta para FUNCIONAL
   local aarea     :=getarea()
   local lOk       :=.f.
   local cMens     :="Cotacao ja respondida !"
   local nItem     :=0
   local cfilZZ6   :=xfilial("ZZ6")
   local cZZ6IndCon:=""
   Private cFilZZ5 :=xfilial("ZZ5")
   //
   dbSelectArea('ZZ5')
   DbSetOrder(2)  // filial+ubnum
   if !dbseek(cfilZZ5+c5Codigo )
      restarea(aarea)
      return
   endif
   if     zz5->zz5_status=='RESPO'
      msgalert("Cancele a Resposta se Desejar", cMens)
   elseif zz5->zz5_status=='NOTAE'
      msgalert("Tem NOTA EMITIDA", cMens)
   elseif zz5->zz5_status=='PEDID'
      msgalert("Tem PEDIDO DE VENDA", cMens)
   elseif zz5->zz5_status=='LIBER'
      msgalert("Esta LIBERADA para faturamento",cMens)
   elseif zz5->zz5_status=='CANCE'
      msgalert("Pedido recusado/Cancelado",cMens)
   else
      lok:=.t.
   endif
   if lOk
      if MsgNoYes("Envio de Resposta Para FUNCIONAL ?", "Confirma")
         //---------------------------------------
         // primeiro seta os motivos em zz6
         DbSelectArea("ZZ6")
         dbsetorder(1) // filial+id+ean
         dbseek(cFilZZ6+zz5->zz5_id)
         do while !eof() .and. zz5->zz5_filial==zz6->zz6_filial .and. zz5->zz5_id==zz6->zz6_id
            DbSelectArea("SUB")
            DbOrderNickName('COTCLI')    // UB_FILIAL+UB_COTCLI+UB_PRDCLI = numcto bionexo + codprd bionexo
            dbseek(zz6->zz6_filial+zz6->zz6_id+zz6->zz6_produt)
            if sub->ub_quant==0
               cZZ6IndCon:="201"  // falta no estoque
            elseif sub->ub_quant<sub->ub_qtsol
               cZZ6IndCon:="003"  // produto parcialmente aceito
            else
               cZZ6IndCon:="000"  // produto aceito com sucesso
            endif
            RecLock("ZZ6", .f.)
            zz6->ZZ6_INDCON:=cZZ6IndCon
            MsUnlock()
            dbskip()
         enddo
         //---------------------------------------
         nItem:=u_fcriarsp(c5Codigo)
         //---------------------------------------
         if nItem>0
            msgalert(str(nitem,3,0)+" Itens Respondidos","Resposta Enviada !")
         elseif nItem==0
            alert("Nenhum Item para ser respondido, Verifique Quantidades")
         else
            alert("ERRO de comunicacao ao responder")
         endif
      endif
      u_fillbrw5(c5Codigo)
      o5Brw1:oBrowse:Refresh()
   endif
   restarea(aarea)
return
//************************************
Static Function CanRspF(c5Codigo)
   local canarea  :=getarea()
   local lOk      := .f.
   DBSELECTAREA("ZZ5")
   dbsetorder(2)  // filial+ubnum
   dbseek(xFilial("ZZ5")+c5Codigo)
   if     zz5->zz5_status=='RESPO'
      lOk:=.t.
   elseif zz5->zz5_status=='NOTAE'
      alert("Ja tem NOTA EMITIDA, Exclua a Nota")
   elseif zz5->zz5_status=='PEDID'
      msgalert("Tem PEDIDO DE VENDA", "Exclua o Pedido")
   elseif zz5->zz5_status=='CANCE'
      msgalert("Pedido Recusado/Cancelado", "Operação Negada")
   elseif zz5->zz5_status=='LIBER'
      lOk:=MsgNoYes( "Tem certeza que quer cancelar a resposta ?", "LIBERADA para faturamento" )
   endif
   if lOk
      if MsgNoYes("Cancelamento da Resposta Para FUNCIONAL ?", "Confirma")
         lOk:=u_fCanRsp(c5Codigo)
         if lOk
            alert("Resposta CAncelada")
         else
            alert("Não consegui cancelar a resposta")
         endif
      endif
      u_fillbrw5(c5Codigo)
      o5Brw1:oBrowse:Refresh()
   endif
   restarea(canarea)
Return
//************************************
