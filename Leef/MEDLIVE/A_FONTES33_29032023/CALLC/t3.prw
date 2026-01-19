//{IX} ================================================================================
//{IX} 000015 = User Function T3  // Tela 3 - Configurações
//{IX} 000087 = Static Function MT3HoBrw1()
//{IX} 000110 = Static Function MT3CoBrw1()
//{IX} 000119 = static function fillt3   // popula grid log alterações
//{IX} 000133 = static function grava  // grava parametros
//{IX} 000161 = user function logcc(pcp, pus, prc, ptb, pvn, pvo)  // registra log de alterações
//{IX} 000178 = static function findhtml  // abre dialogo para localizar arquivo html
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOTVS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
User Function T3  // Tela 3 - Configurações
   // Leef Tecnologia - Paulo Machado - Dezembro/2018
   // -----------------------------------------------
   Local n3opc     := GD_INSERT+GD_DELETE+GD_UPDATE
   Private a3HoBrw1:= {}
   Private a3CoBrw1:= {}
   Private n3oBrw1 := 0
   Private cAltCota
   Private cVndXVnd
   Private nValCota := 0
   Private cRvlCota
   Private cAltVCta
   Private cHtmlHlp
   Private filz02:=xFilial("Z02")
   // *****************
   Private mlvalcota:=getmv("ML_VALCOTA") // 0-999 Prazo de Validade da Cotação em dias (T3)
   Private mlaltvcta:=getmv("ML_ALTVCTA") // S/N Permitir alterar configurações de Validade Curta? (T3)
   Private mlaltcota:=getmv("ML_ALTCOTA") // S/N Permitir alterar cotação? (sem pedido gerado) (T3)
   Private mlrvlcota:=getmv("ML_RVLCOTA") // S/N Recalcular data de validade ao alterar cotação (T3)
   Private mlvndxvnd:=getmv("ML_VNDXVND") // S/N Permitir que um vendedor altere Cotações/Pedido de outro? (T3)
   Private mlhtmlhlp:=getmv("ML_HTMLHLP") // "texto" HTML de Ajuda (T3)
   Private mladmcctr:=u_1admins() // getmv("ML_ADMCCTR") // codigos de usuários administradores do callcenter separados por ; (T3)
   Private mlsimfret:=getmv("ML_SIMFRET") // se usa SIMFRETE ou escolhe transportadora manualmente
   Private mlpreco_a:=getmv("ML_PRECO_A") // lista de tipos de produtos que utilizarão faixa de peço "A"
   Private mlunifede:=getmv("LF_UFRAUTO")  // Recebe a Unidade Federativa -Sérgio Chamado 64694
   Private CodUsu :=RetCodUsr()
   Private AdmOk  :=(CodUsu $ mladmcctr)  // acesso administrativo
   // *****************
   SetPrvt("o3Dlg1","o3Fld1","o3Brw1","o3Say1","o3Say2","o3Say3","o3Say4","o3Say5","o3Say6","o3Get1","o3CBox1","o3CBox2")
   SetPrvt("o3CBox4","o3Get2","o3Btn1","o3Btn2","o3Btn3","o3Btn4", "o3Btn4")
   // *****************
   nValCota := mlvalcota
   chtmlhlp := mlhtmlhlp
   cpreco_a := mlpreco_a
   cUniFede := mlunifede // Atribui a variavel mlunifede 
   cAltVCta := if(mlaltvcta=="S","Sim","Nao")
   cAltCota := if(mlaltcota=="S","Sim","Nao")
   cRvlCota := if(mlrvlcota=="S","Sim","Nao")
   cVndXVnd := if(mlVNDXVND=="S","Sim","Nao")
   cSimFret := if(mlsimfret=="S","Sim","Nao")
   
   //
   o3Dlg1  := MSDialog():New( 092,232,458,927,"TELA T3 - Configurações - 02/02/23",,,.F.,,,,,,.T.,,,.T. )
   o3Btn3  := TButton():New( 160,196,"Aplicar",o3Dlg1,{||Grava()},037,012,,,,.T.,,"",,,,.F. )
   o3Btn4  := TButton():New( 160,264,"Fechar" ,o3Dlg1,{||o3Dlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   //
   o3Fld1  := TFolder():New( 004,004,{"Parametros","Historico"},{},o3Dlg1,,,,.T.,.F.,332,152,)
   //
   o3Say1  := TSay():New( 016,016,{||"Prazo de Validade da Cotação em dias:"}                    ,o3Fld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,145,008)
   o3Say2  := TSay():New( 028,016,{||"Permitir alterar configuração de Validade Curta?"}         ,o3Fld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,145,008)
   o3Say3  := TSay():New( 040,016,{||"Permitir alterar ITENS ? (Sem Pedido Gerado)"}             ,o3Fld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,145,008)
   o3Say4  := TSay():New( 052,016,{||"Forçar faixa 'A' para as mercadorias:"}                    ,o3Fld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,145,008)
   o3Say5  := TSay():New( 064,016,{||"Permitir que um vendedor altere Cotações/Pedido de outro?"},o3Fld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,145,008)
   o3Say6  := TSay():New( 076,016,{||"Usa SIMFRETE ?"                                           },o3Fld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,145,008)
   o3Say7  := TSay():New( 088,016,{||"Qual a UF utilizada?"                                     },o3Fld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,145,008) //Box da UF utilizada
   o3Say8  := TSay():New( 108,008,{||"HTML de Ajuda"}                                            ,o3Fld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
   //
   o3Get1  := TGet():New(      016,164,{|u| If(PCount()>0,nValCota:=u,nValCota)},o3Fld1:aDialogs[1],030,008,'999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nValCota",,)
   o3CBox2 := TComboBox():New( 028,164,{|u| If(PCount()>0,cAltVCta:=u,cAltVCta)},{"Sim","Nao"},030,010,o3Fld1:aDialogs[1],,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,cAltVCta )
   o3CBox3 := TComboBox():New( 040,164,{|u| If(PCount()>0,cAltCota:=u,cAltCota)},{"Sim","Nao"},030,010,o3Fld1:aDialogs[1],,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,cAltCota )
   o3Get4  := TGet():New(      052,164,{|u| If(PCount()>0,cPreco_a:=u,cPreco_a)},o3Fld1:aDialogs[1],150,008,''   ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cPreco_a",,)
   o3CBox5 := TComboBox():New( 064,164,{|u| If(PCount()>0,cVndXVnd:=u,cVndXVnd)},{"Sim","Nao"},030,010,o3Fld1:aDialogs[1],,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,cVndXVnd )
   o3CBox6 := TComboBox():New( 076,164,{|u| If(PCount()>0,cSimFret:=u,cSimFret)},{"Sim","Nao"},030,010,o3Fld1:aDialogs[1],,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,cSimFret )
   o3Get7  := TGet():New(      088,164,{|u| If(PCount()>0,cUniFede:=u,cUniFede)},o3Fld1:aDialogs[1],150,008,''   ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cUniFede",,) // faz o Get do parametro atribuido ao cUniFede
   o3Get8  := TGet():New(      116,008,{|u| If(PCount()>0,cHtmlHlp:=u,cHtmlHlp)},o3Fld1:aDialogs[1],224,008,''   ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cHtmlHlp",,)
   //
   o3Btn1  := TButton():New( 116,233,"..."    ,o3Fld1:aDialogs[1],{||FindHtml()},012,012,,,,.T.,,"",,,,.F. )
   o3Btn2  := TButton():New( 116,248,"Upload" ,o3Fld1:aDialogs[1],{||msgalert("Aguarda Definicao","Falta")},037,012,,,,.T.,,"",,,,.F. )
   o3Btn3  := TButton():New( 116,288,"Remover",o3Fld1:aDialogs[1],{||msgalert("Aguarda Definicao","Falta")},037,012,,,,.T.,,"",,,,.F. )
   //
   MT3HoBrw1()
   MT3CoBrw1()
   o3Brw1 := MsNewGetDados():New(008,008,135,325,n3Opc,'AllwaysTrue()','AllwaysTrue()','',{},0,99,'AllwaysTrue()','','AllwaysTrue()',o3Fld1:aDialogs[2],a3HoBrw1,a3CoBrw1 )
   fillt3()
   o3Dlg1:Activate(,,,.T.)
Return
//***********************************************
Static Function MT3HoBrw1()
   local campos:={"Z02_DATA","Z02_HORA","Z02_CODUSU","Z02_CAMPO","Z02_VLOLD","Z02_VLNEW"}
   DbSelectArea("SX3")
   DbSetOrder(1)
   DbSeek("Z02")
   While !Eof() .and. SX3->X3_ARQUIVO == "Z02"
      If ASCAN(CAMPOS, ALLTRIM(SX3->X3_CAMPO))>0
         n3oBrw1++
         Aadd(a3HoBrw1,{Trim(X3Titulo()),;
         SX3->X3_CAMPO,;
         SX3->X3_PICTURE,;
         SX3->X3_TAMANHO,;
         SX3->X3_DECIMAL,;
         "",;
         "",;
         SX3->X3_TIPO,;
         "",;
         "" } )
      EndIf
      DbSkip()
   End
Return
//***********************************************
Static Function MT3CoBrw1()
   Local nI
   Aadd(a3CoBrw1,Array(n3oBrw1+1))
   For nI := 1 To n3oBrw1
      a3CoBrw1[1][nI] := CriaVar(a3HoBrw1[nI][2])
   Next
   a3CoBrw1[1][n3oBrw1+1] := .F.
Return
//***********************************************
static function fillt3   // popula grid log alterações
   local chave :=filZ02+"SX6"
   Local aDados:={}
   dbselectarea("Z02")
   dbsetorder(2)  // filial+tabela+data+hora
   dbseek(chave)
   do while !eof() .and. chave==z02->z02_filial+z02->z02_tabela
      aadd(aDados, {z02->z02_data,z02->z02_hora, z02->z02_codusu, z02->z02_campo, z02->z02_vlold, z02->z02_vlnew, .f.})
      dbskip()
   enddo
   o3brw1:SetArray(aDados,.T.)
   o3brw1:oBrowse:Refresh()
return
//***********************************************
static function grava  // grava parametros
   if Admok
      if MsgNoYes ( "Gravar Parametros ?", "Configuração Callcenter")
         putmv("ML_VALCOTA", nVAlCota)
         putmv("ML_ALTVCTA", if(caltvcta=="Sim","S","N"))
         putmv("ML_ALTCOTA", if(caltcota=="Sim","S","N"))
         putmv("ML_RVLCOTA", if(crvlcota=="Sim","S","N"))
         putmv("ML_SIMFRET", if(cSimFret=="Sim","S","N"))
         putmv("ML_HTMLHLP", chtmlhlp)
         putmv("ML_VNDXVND", if(cvndxvnd=="Sim","S","N"))
         putmv("ML_PRECO_A", cPreco_a)  // CHAMADO 45390
         putmv("LF_UFRAUTO", cUniFede)  // Put do parametro na SX6 
         u_logcc('ML_VALCOTA', CodUsu, 0, "SX6", alltrim(str(nvalcota)), alltrim(str(mlvalcota)))
         u_logcc('ML_ALTVCTA', CodUsu, 0, "SX6", left(caltvcta,1),mlaltvcta)
         u_logcc('ML_ALTCOTA', CodUsu, 0, "SX6", left(caltcota,1),mlaltcota)
         u_logcc('ML_RVLCOTA', CodUsu, 0, "SX6", left(crvlcota,1),mlrvlcota)
         u_logcc('ML_VNDXVND', CodUsu, 0, "SX6", left(cvndxvnd,1),mlvndxvnd)
         u_logcc('ML_HTMLHLP', CodUsu, 0, "SX6", chtmlhlp        ,mlhtmlhlp)
         u_logcc('ML_PRECO_A', CodUsu, 0, "SX6", cPreco_a        ,mlPreco_a)
         u_logcc('ML_SIMFRET', CodUsu, 0, "SX6", left(cSimFret,1),mlSimFret)
         u_logcc('LF_UFRAUTO', CodUsu, 0, "SX6", cUniFede        ,mlunifede) // log do parametro
         msgalert("Parametros Gravados !","Aviso")
         msgalert("Usuários devem sair e entrar de novo no Protheus para atualizar os Parametros no CCN", "IMPORTANTE")
         o3Dlg1:End()
      endif
   else
      msgalert("Alteração não é Permitida !","Acesso Negado")
   endif
return
//***********************************************
user function logcc(pcp, pus, prc, ptb, pvn, pvo)  // registra log de alterações
   local lgt3area:=getarea()
   dbselectarea("Z02")
   reclock("Z02",.t.)
   z02->z02_filial:=xFilial("Z02")
   z02->z02_data  :=dDatabase
   z02->z02_hora  :=time()
   z02->z02_campo :=pcp
   z02->z02_codusu:=pus
   z02->z02_recno :=prc
   z02->z02_tabela:=ptb
   z02->z02_vlnew :=pvn
   z02->z02_vlold :=pvo
   msunlock()
   restarea(lgt3area)
return
//***********************************************
static function findhtml  // abre dialogo para localizar arquivo html
   //cHtmlHlp:= cGetFile( '*.html' , 'Arquivos HTML', 1, '\DATA', .F., 512,.T., .T. )
return .t.
//***********************************************
