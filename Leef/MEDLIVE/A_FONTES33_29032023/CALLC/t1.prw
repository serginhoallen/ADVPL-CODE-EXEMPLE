//{IX} ================================================================================
//{IX} 000035 = User Function T1  // Tela 1 - Gerenciador de Cotações e Pedidos                        // FONTE C:\MACHADO
//{IX} 000359 = static function fb108fat
//{IX} 000365 = static function fa108fat
//{IX} 000371 = static function btntds  // alterna botoes acionados e aplica filtro
//{IX} 000379 = static function btn7  // alterna botoes acionados e aplica filtro
//{IX} 000387 = static function btn30  // alterna botoes acionados e aplica filtro
//{IX} 000395 = static function limpa  // limpa filtros dinamicos
//{IX} 000426 = static function filtra  // aplica filtros dinamicos e carrega cotações
//{IX} 000471 = static function tblSUA1  // cria tabela temporaria
//{IX} 000514 = static function brw1fill(_xOpc)  // popula o browse
//{IX} 000790 = static function fillmdes(pCodVen)  // carrega meu desempenho para vendedor interno logado/selecionado
//{IX} 000892 = static function fillsdes  // carrega desempenho do setor comercial
//{IX} 000990 = static function chamaT3  // chama tela de configurações
//{IX} 001003 = user function CrgX5(pArrDsc, pArrCod, pChv)  // carrega elementos de SX5
//{IX} 001015 = static function btnT5(pOp)  // chama tela de cotações
//{IX} 001086 = static function exccot   /// exclui a cotação
//{IX} 001133 = static function temtemp(pVRel)
//{IX} 001147 = USER function 1admins  // retorna lista de administradores do callcenter
//{IX} 001157 = static Function t5trk       // tracker de pedido (tabela ZA4)
//{IX} 001201 = User Function CtlRes(x_CodUsu,x_AdmOk, cRVendedor  )
//{IX} 001229 = static function TTRBQ  // cria tabela temporaria
//{IX} 001254 = static function CRESfil(x_AdmOk,cRVendedor)  // popula o browse
//{IX} 001318 = user function ponto
//{IX} 001321 = static function pfizer(uacodigo)  // sincroniza tabela pfizer
//{IX} 001538 = static function BuscaBio // atualiza status de confirmadas bionexo.
//{IX} 001610 = static function abbott(uacodigo)
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'TOPCONN.CH'
#DEFINE CRLF CHR(13)+CHR(10)
User Function T1  // Tela 1 - Gerenciador de Cotações e Pedidos                        // FONTE C:\MACHADO
   // Leef Tecnologia - Paulo Machado - Dezembro/2018
   // -----------------------------------------------
   Local a1Cores    :={}
   Local c1
   Local FilTmp
   Local cRVendedor := space(20)
   Local a1Leg      := {}
   Private a1HoBrw1 := {}
   Private lPode0   := .F.   // se pode mostrar itens com saldo zerado.
   Private cfCli    := Space(30)
   Private cLocaliz := Space(30)
   Private cfCod    := Space(8)
   Private cFCot    := Space(6)
   Private cfCTR    := Space(10)
   Private cfNf     := Space(9)
   Private cfPed    := Space(6)
   Private cLucro1  := Space(6)
   Private cMeta1   := Space(14)
   Private cMeta2   := Space(14)
   Private cRealiz1 := Space(6)
   Private cRealiz2 := Space(6)
   Private cTFat1   := Space(14)
   Private cTFat2   := Space(14)
   Private cfbion   := space(10)
   Private dfDtEn   := CtoD(" ")
   Private dfENF    := CtoD(" ")
   Private dfICot   := CtoD(" ")
   Private dfIPed   := CtoD(" ")
   Private dfVCot   := CtoD(" ")
   Private dfVPed   := CtoD(" ")
   Private filSUA   :=xFilial("SUA")
   Private filSUB   :=xFilial("SUB")
   Private filSD2   :=xFilial("SD2")
   Private filSA1   :=xFilial("SA1")
   Private filSA3   :=xFilial("SA3")
   Private filSC5   :=xFilial("SC5")
   Private filSC6   :=xFilial("SC6")
   Private filSC9   :=xFilial("SC9")
   Private cfOrig   :=""
   Private cfSit    :=""
   Private cfUf     :=""
   Private cfVext   :=""
   Private cfVInt   :=""
   Private cfVOpe   :=""
   Private no1Brw1  :=0
   Private cPerAno  :=str(year(date()))
   Private cPerMes  :=padl(month(date()),2,"0")
   Private cVendeds :=""
   Private nBtn     :=0    // 0 todos/ 7 a vencer 7 dias/ 30 vencidos 30 dias
   Private ListaVnd  :=""
   // *****************
   Private mlvalcota:=getmv("ML_VALCOTA") // 0-999 Prazo de Validade da Cotação em dias (T3)
   Private mlaltvcta:=getmv("ML_ALTVCTA") // S/N Permitir alterar configurações de Validade Curta? (T3)
   Private mlaltcota:=getmv("ML_ALTCOTA") // S/N Permitir alterar cotação? (sem pedido gerado) (T3)
   Private mlrvlcota:=getmv("ML_RVLCOTA") // S/N Recalcular data de validade ao alterar cotação (T3)
   Private mlvndxvnd:=getmv("ML_VNDXVND") // S/N Permitir que um vendedor altere Cotações/Pedido de outro? (T3)
   Private mlsimfret:=getmv("ML_SIMFRET") // S/N Usa SIMFRETE ou informa transp. manualmente (T3)
   Private mlhtmlhlp:=getmv("ML_HTMLHLP") // "texto" HTML de Ajuda (T3)
   Private mlpreco_a:=getmv("ML_PRECO_A") // tipos de mercadorias que utilizarão faixa de preco "A"
   Private mladmcctr:=u_1admins() // getmv("ML_ADMCCTR") // codigos de usuários administradores do callcenter separados por ; (T3)
   // *****************
   Private uaWhere:= "UA_NUM=''"  // BROWSE INICIAL VAZIO, AGUARDA VENDEDOR E PERIODO PARA POPULAR.
   Private uaFiltr:= ""           // filtro dinamico
   Private aMes :={"01","02","03","04","05","06","07","08","09","10","11","12"}
   Private aAno :={}
   Private aSitu:={"","Cotacao","Pedido","Financeiro",;
   "Separacao"  ,"Expedicao",;
   "Em Transito","Entregue",;
   "Cancelado"}
   Private aFilSit:={"","UA_STATUS='SUP' AND UA_NUMSC5=''", "UA_STATUS='SUP' AND UA_NUMSC5<>''", "C9_BLCRED IN ('01','04','05')",;
   "C9_BLCRED NOT IN ('01','04','05') AND C9_BLEST NOT IN ('02','03') AND C9_BLWMS<>''","UA_STATUS='LIB'",;
   "UA_STATUS='NF'", "????",;
   "UA_STATUS='CAN'"}
   Private aEsta  :={"","AC","AL","AP","AM","BA","CE","DF","ES","GO","MA","MT","MS","MG","PA","PB","PR","PE","PI","RJ","RN","RS","RO","RR","SC","SP","SE","TO","EX"}
   Private aOrig  :={""}
   Private aOriC  :={""}
   Private aVInom :={""}  // nomes de vendedores internos
   Private aVICod :={""}  // espelho com codigos de vendedores internos
   Private aVEnom :={""}  // nomes de vendedores Externos
   Private aVECod :={""}  // espelho com codigos de vendedores externos
   Private aV3nom :={""}  // nomes de vendedores / OPERADOR - chamado 48179
   Private aV3Cod :={""}  // espelho com codigos de vendedores / OPERADOR - chamado 48179
   Private CodUsu :=RetCodUsr()
   Private AdmOk  :=(CodUsu $ mladmcctr)  // acesso administrativo
   Private basekeep:=""
   If Upper(alltrim(GetEnvServer())) $ GETMV("MV_SPKENV")
      basekeep := "KEEP_MEDLIVE.dbo."
   else
      basekeep := "KEEP_MEDLIVE_TESTES.dbo."
   endif
   // obtem vendedores começando pelo atual
   dbselectarea("SA3")
   DBSETORDER(7) // a3_filial+a3_codusr
   dbseek(filSA3+CodUsu)
   if !found()
      alert("Acesso apenas para Vendedores !","Atenção")
      return .t.
   endif
   cRVendedor := sa3->a3_NREDUZ
   aadd(aVInom, alltrim(sa3->a3_NREDUZ))
   aadd(aVICod, sa3->a3_cod)
   aadd(aVEnom, alltrim(sa3->a3_NREDUZ))
   aadd(aVECod, sa3->a3_cod)
   // carrega internos
   dbsetorder(2) // filial+nome
   if admok .or. mlvndxvnd=="S"
      dbgotop()
      do while !eof()
         if sa3->a3_msblql<>'1' .and. ascan(aVICod, sa3->a3_cod)==0
            aadd(aVInom, alltrim(sa3->a3_NREDUZ))
            aadd(aVICod, sa3->a3_cod)
         endif
         dbskip()
      enddo
      aadd(aVInom, "zTodos")
      aadd(aVICod, "000000")
   endif
   // carrega os externos
   dbgotop()
   do while !eof()
      if sa3->a3_msblql<>'1' .and. sa3->a3_tipo='E'.and. ascan(aVECod, sa3->a3_cod)==0
         // incluido por Assis - 050620 - 17:08  --->  (.and. sa3->a3_tipo='E')
         aadd(aVEnom, alltrim(sa3->a3_NREDUZ))
         aadd(aVECod, sa3->a3_cod)
      endif
      dbskip()
   enddo
   // VERIFICA SE TEM VENDEDORES TEMPORARIO ATIVO NO PERIODO
   dbselectarea("SA3")
   DBSETORDER(7) // a3_filial+a3_codusr
   dbseek(filSA3+CodUsu)
   avndtmp:=temtemp(sa3->a3_cod)
   for c1:=1 to len(avndtmp)
      dbselectarea("SA3")
      DBSETORDER(1) // a3_filial+a3_codigo
      dbseek(filSA3+avndtmp[c1])
      if sa3->a3_msblql<>'1' .and. ascan(aVICod, sa3->a3_cod)==0
         aadd(aVInom, alltrim(sa3->a3_NREDUZ))
         aadd(aVICod, sa3->a3_cod)
      endif
   next
   //
   listavnd:=""  // lista sera usada na query retornar cotacoes de vendedores associados.
   for c1:=2 to len(aViCod)  // o primeiro elemento eh branco
      if empty(listavnd)
         listavnd:="'"+aVicod[c1]+"'"
      else
         listavnd:=listavnd+",'"+aVicod[c1]+"'"
      endif
   next
   // ---------------------------------------------------------------------
   // ATENÇÃO
   // originalmente era um vendedor por cotação (projeto)
   // depois era para ter um temporario (foi criado no cadastro do cliente)
   // depois era pra ter duplas, mas a cotação ficava pro principal (foi criado cadastro de duplas)
   // depois era pra ter o vendedor coringa, que pode atender qualquer cliente (foi criado parametro ML_VNDTDS)
   // depois era pra todos vend associados verem uns aos outros e poderem se atribuir cotação.
   // ---------------------------------------------------------------------
   // carrega anos (ultimos 5)
   for c1:=1 to 5
      aadd(aAno, str((year(date())-(5-c1)),4,0))
   next
   // *****************
   u_CrgX5(aOrig, aOric,"1Z")  // carrega as origens de cotação
   //******   LEGENDA  ******** 17/06/19 - 10:10
   aAdd(a1Leg,{"BR_LARANJA" , "Pendente Pfizer"})
   aAdd(a1Leg,{"BR_AZUL"    , "Cotação Vencida"})
   aAdd(a1Leg,{"BR_VIOLETA" , "Confirmado Bio/Apoio"})
   aAdd(a1Leg,{"BR_VERMELHO", "Cotação Aberta"})
   aAdd(a1Leg,{"BR_AMARELO" , "Pedido"})
   aAdd(a1Leg,{"BR_VERDE"   , "Pedido Faturado"})
   //
   aAdd(a1Cores,{"(UADOC=space(9)    .AND. UANUMSC5<>space(6))"                        ,"BR_AMARELO" })//Pedido
   aAdd(a1Cores,{" UADOC<>space(9)"                                                    ,"BR_VERDE" })  //Pedido Faturado
   aAdd(a1Cores,{" UASTATINT<>space(3)"                                                ,"BR_LARANJA" })//Pendente Pfizer
   aAdd(a1Cores,{" !EMPTY(UABIOCONF) .AND. UANUMSC5=space(6)"                          ,"BR_VIOLETA" })//Confirmado Bionexo
   aAdd(a1Cores,{"(UADOC=space(9)    .AND. UANUMSC5=space(6) .AND. UADTLIM<dDatabase)" ,"BR_AZUL"})    //Cotação Vencida
   aAdd(a1Cores,{"(UADOC=space(9)    .AND. UANUMSC5=space(6) .AND. UADTLIM>=dDatabase)","BR_VERMELHO"})//Cotação Aberta
   // *****************
   SetPrvt("o1Fon1" ,"o1Dlg1" ,"o1Grp1" ,"o1Grp2" ,"o1Grp3" ,"o1Font2","o1Brw1" )
   SetPrvt("o1Say1" ,"o1Say2" ,"o1Say3" ,"o1Say4" ,"o1Say5" ,"o1Say6" ,"o1Say8" ,"o1Say9" ,"o1Say10","o1Say11","o1Say12","o1Say13","o1Say14","o1Say15","o1Say16","o1Say17","o1Say18")
   SetPrvt("o1Say20","o1Say21","o1Say22","o1Say23","o1Say24","o1Say25","o1Say26")
   SetPrvt("o1CBox1","o1CBox3","oCB_UF" ,"oCBOri" ,"oCBVint","oCBVExt","oCBVOpe")
   SetPrvt("o1Get1" ,"o1Get2" ,"o1Get3" ,"o1Get4" ,"o1Get5" ,"o1Get6" ,"o1Get7" ,"o1Get8" ,"o1Get9" )
   SetPrvt("o1Get11","o1Get12","o1Get13","o1Get14","o1Get15","o1Get16","o1Get18","o1Get19","o1Get20")
   SetPrvt("o1Btn1" ,"o1Btn2" ,"o1Btn7" ,"o1Btn8" ,"o1Btn9" ,"o1Btn10","o1Btn3" ,"o1Btn4" ,"o1Btn5" ,"o1Btn6")
   //
   o1Font1 := TFont():New( "MS Sans Serif",0,-11,,.T.,0,,700,.F.,.F.,,,,,, )
   o1Font2 := TFont():New( "MS Sans Serif",0,-11,,.F.,0,,700,.F.,.F.,,,,,, )
   //
   o1Dlg1  := MSDialog():New( 090,007,679,1354,"TELA T1 - Gerenciador de Cotações e Pedidos - 02/02/23",,,.f.,,CLR_CYAN,CLR_CYAN,,,.T.,,o1Font2,.T. )
   //T5 OLD   MSDialog():New( 092,235,680,1345
   //T1       MSDialog():New( 090,007,679,1354
   // filtro padrao
   o1Grp1  := TGroup():New( 002,002,034,164,"Referência",o1Dlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   o1Say1  := TSay():New( 010,007,{||"Periodo"}                                 ,o1Grp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o1Say2  := TSay():New( 010,086,{||"Vendedor"}                                ,o1Grp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o1CBox1m:= TComboBox():New( 018,006,{|u| If(PCount()>0,cPerMes:=u,cPerMes)}  ,aMes   ,036,010,o1Grp1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,"cPerMes" )
   o1CBox1a:= TComboBox():New( 018,046,{|u| If(PCount()>0,cPerAno:=u,cPerAno)}  ,aAno   ,036,010,o1Grp1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,"cPerAno" )
   oCBVLg  := TComboBox():New( 018,086,{|u| If(PCount()>0,cVendeds:=u,cVendeds)},aVInom ,072,010,o1Grp1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,"cVendeds" )
   //
   o1Grp2  := TGroup():New( 002,172,034,368,"Meu Desempenho",o1Dlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   o1Say3  := TSay():New( 010,176,{||"Meta"}                         ,o1Grp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o1Say4  := TSay():New( 010,236,{||"Total Faturado"}               ,o1Grp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
   o1Say5  := TSay():New( 010,300,{||"Realizado (%)"}                ,o1Grp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o1Say6  := TSay():New( 010,340,{||"Lucro (%)"}                    ,o1Grp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,024,008)
   o1Get1  := TGet():New( 018,176,{|u| If(PCount()>0,cMeta1:=u,cMeta1)}    ,o1Grp2,057,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cMeta1",,)
   o1Get2  := TGet():New( 018,236,{|u| If(PCount()>0,cTFat1:=u,cTFat1)}    ,o1Grp2,057,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cTFat1",,)
   o1Get3  := TGet():New( 018,300,{|u| If(PCount()>0,cRealiz1:=u,cRealiz1)},o1Grp2,032,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cRealiz1",,)
   o1Get4  := TGet():New( 018,340,{|u| If(PCount()>0,cLucro1:=u,cLucro1)}  ,o1Grp2,024,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cLucro1",,)
   //
   o1Grp3  := TGroup():New( 002,376,034,544,"Desempenho do Setor Comercial",o1Dlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   o1Say7  := TSay():New( 010,504,{||"Realizado (%)"}                ,o1Grp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o1Say8  := TSay():New( 010,444,{||"Total Faturado"}               ,o1Grp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
   o1Say9  := TSay():New( 010,380,{||"Meta"}                         ,o1Grp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o1Get5  := TGet():New( 018,504,{|u| If(PCount()>0,cRealiz2:=u,cRealiz2)},o1Grp3,032,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cRealiz2",,)
   o1Get6  := TGet():New( 018,380,{|u| If(PCount()>0,cMeta2:=u,cMeta2)}    ,o1Grp3,057,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cMeta2",,)
   o1Get7  := TGet():New( 018,444,{|u| If(PCount()>0,cTFat2:=u,cTFat2)}    ,o1Grp3,057,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cTFat2",,)
   //
   o1Say30 := TSay():New( 036,444,{||"Multibusca"}                ,o1Dlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o1Get8  := TGet():New( 036,480,{|u| If(PCount()>0,cLocaliz:=u,cLocaliz)},o1Dlg1,50,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cLocaliz",,)
   // filtros dinamicos
   o1Say10 := TSay():New( 052,004,{||"Cotacao"} ,o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o1Get9  := TGet():New( 060,004,{|u| If(PCount()>0,cFCot:=u,cFCot)}       ,o1Dlg1,040,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cFCot",,)
   o1Say11 := TSay():New( 072,005,{||"Pedido"}  ,o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o1Get10 := TGet():New( 080,004,{|u| If(PCount()>0,cfPed:=u,cfPed)}       ,o1Dlg1,040,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cfPed",,)
   o1Say12 := TSay():New( 052,053,{||"NF"}      ,o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o1Get11 := TGet():New( 060,052,{|u| If(PCount()>0,cfNf:=u,cfNf)}         ,o1Dlg1,040,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cfNf",,)
   o1Say13 := TSay():New( 072,053,{||"CTRC"}    ,o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o1Get12 := TGet():New( 080,052,{|u| If(PCount()>0,cfCTR:=u,cfCTR)}       ,o1Dlg1,040,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cfCTR",,)
   o1Say14 := TSay():New( 052,112,{||"Situacao"},o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o1CBox3 := TComboBox():New( 060,112,{|u| If(PCount()>0,cfSit:=u,cfSit)}  ,aSitu,040,010,o1Dlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,"cfSit" )
   o1Say18 := TSay():New( 072,112,{||"Origem"}  ,o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   oCBOri  := TComboBox():New( 080,112,{|u| If(PCount()>0,cfOrig:=u,cfOrig)},aOrig,040,010,o1Dlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,"cfOrig" )
   o1Say15 := TSay():New( 052,161,{||"Código"}  ,o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o1Get13 := TGet():New( 060,160,{|u| If(PCount()>0,cfCod:=u,cfCod)}       ,o1Dlg1,040,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cfCod",,)
   o1Say17 := TSay():New( 072,161,{||"UF"}      ,o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   oCB_UF  := TComboBox():New( 080,160,{|u| If(PCount()>0,cfUf:=u,cfUf)}    ,aEsta,040,010,o1Dlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,"cfUf" )
   o1Say16 := TSay():New( 052,209,{||"Cliente"} ,o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o1Get14 := TGet():New( 060,208,{|u| If(PCount()>0,cfCli:=u,cfCli)}       ,o1Dlg1,092,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cfCli",,)
   if admok .or. mlvndxvnd=="S"
      o1Say19:= TSay():New( 072,208,{||"Vend Int"},o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      // 52
      oCBVint:= TComboBox():New( 080,209,{|u| If(PCount()>0,cfVInt:=u,cfVInt)},aVInom,047,010,o1Dlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,"cfVInt" )
      //60
   endif
   o1Say20 := TSay():New( 052,305,{||"Vend Ext"},o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oCBVExt := TComboBox():New( 060,305,{|u| If(PCount()>0,cfVext:=u,cfVext)},aVEnom,047,010,o1Dlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,"cfVext" )
   o1Say27:= TSay():New( 072,305,{||"Operador"},o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oCBVOpe:= TComboBox():New( 080,305,{|u| If(PCount()>0,cfVOpe:=u,cfVOpe)},aVInom,047,010,o1Dlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,"cfVOpe" )
   o1Say21 := TSay():New( 052,361,{||"Inc.Cota"},o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o1Get15 := TGet():New( 060,361,{|u| If(PCount()>0,dfICot:=u,dfICot)}     ,o1Dlg1,042,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dfICot",,)
   o1Say24 := TSay():New( 072,361,{||"Val.Pedi"},o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o1Get18 := TGet():New( 080,361,{|u| If(PCount()>0,dfVPed:=u,dfVPed)}     ,o1Dlg1,042,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dfVPed",,)
   o1Say22 := TSay():New( 052,413,{||"Val.Cota"},o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o1Get16 := TGet():New( 060,413,{|u| If(PCount()>0,dfVCot:=u,dfVCot)}     ,o1Dlg1,042,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dfVCot",,)
   o1Say25 := TSay():New( 072,413,{||"Emi.Nf"}  ,o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o1Get19 := TGet():New( 080,413,{|u| If(PCount()>0,dfENF:=u,dfENF)}       ,o1Dlg1,042,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dfENF",,)
   o1Say23 := TSay():New( 052,461,{||"Inc.Pedi"},o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o1Get17 := TGet():New( 060,461,{|u| If(PCount()>0,dfIPed:=u,dfIPed)}     ,o1Dlg1,042,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dfIPed",,)
   o1Say26 := TSay():New( 072,461,{||"Dt.Entr"} ,o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,009)
   o1Get20 := TGet():New( 080,461,{|u| If(PCount()>0,dfDtEn:=u,dfDtEn)}     ,o1Dlg1,042,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dfDtEn",,)
   o1Say40 := TSay():New( 052,512,{||"Bionexo"},o1Dlg1,,o1Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o1Get40 := TGet():New( 060,512,{|u| If(PCount()>0,cfbion:=u,cfbion)}     ,o1Dlg1,042,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cfbion",,)
   //
   o1Btn1  := TButton():New( 036,010,"Incluir"        ,o1Dlg1,{||btnT5("I")},037,012,,,,.T.,,"",,,,.F. )
   o1Btn2  := TButton():New( 036,060,"Excluir"        ,o1Dlg1,{||EXCCOT()},037,012,,,,.T.,,"",,,,.F. )
   o1Btn6  := TButton():New( 036,110,"Alterar/Ver"    ,o1Dlg1,{||btnT5("A")},050,012,,,,.T.,,"",,,,.F. )
   //
   o1Btn3  := TButton():New( 036,172,">Todos<"        ,o1Dlg1,{||btntds()} ,060,012,,,,.T.,,"",,,,.F. )
   o1Btn4  := TButton():New( 036,242,"A Vencer (7 D)" ,o1Dlg1,{||btn7()  } ,060,012,,,,.T.,,"",,,,.F. )
   o1Btn5  := TButton():New( 036,312,"Vencidos (30 D)",o1Dlg1,{||btn30() } ,060,012,,,,.T.,,"",,,,.F. )
   o1Btn7  := TButton():New( 060,563,"Filtrar"        ,o1Dlg1,{||Filtra()} ,029,012,,,,.T.,,"",,,,.F. )
   o1Btn8  := TButton():New( 076,563,"Limpar"         ,o1Dlg1,{||Limpa() } ,029,012,,,,.T.,,"",,,,.F. )
   o1Btn9  := TButton():New( 280,010,"Configuracoes"  ,o1Dlg1,{||chamaT3()},060,012,,,,.T.,,"",,,,.F. )
   o1Btn10 := TButton():New( 280,110,"Ajuda"          ,o1Dlg1,             ,060,012,,,,.T.,,"",,,,.F. )
   o1Btn11 := TButton():New( 280,340,"Tracker"        ,o1Dlg1,{||t5trk()}  ,037,012,,,,.T.,,"",,,,.F. )
   //o1Btn12 := TButton():New( 280,460,"Reservas"       ,o1Dlg1,{||u_CtlRes(CodUsu,AdmOk,cRVendedor)}  ,037,012,,,,.T.,,"",,,,.F. )
   o1Btn12 := TButton():New( 280,460,"Reservas"       ,o1Dlg1,{||u_mymt430()}  ,037,012,,,,.T.,,"",,,,.F. )
   o1Btn13 := TButton():New( 280,500,"Legendas"       ,o1Dlg1,{||BrwLegenda("Legenda", "Cotações", a1Leg)}  ,037,012,,,,.T.,,"",,,,.F. )
   o1Btn14 := TButton():New( 016,600,"COTACOES BIONEXO" ,o1Dlg1,{||FB108FAT()} ,060,012,,,,.T.,,"",,,,.F. )
   o1Btn15 := TButton():New( 036,600,"CONFIRMADA ?"   ,o1Dlg1,{||Processa({|| BuscaBio() },"Atualizando Confirmadas..." )} ,060,012,,,,.T.,,"",,,,.F. )
   o1Btn14 := TButton():New( 056,600,"COTACOES APOIO" ,o1Dlg1,{||FA108FAT()} ,060,012,,,,.T.,,"",,,,.F. )
   /////// ***********************  /////
   filtmp:=tblsua1()
   Aadd(a1HoBrw1, {"UANUM"    ,"","Cotação"     ,"@!"           })
   Aadd(a1HoBrw1, {"UACODBION","","Bionexo"     ,"@!"           })
   Aadd(a1HoBrw1, {"UANUMSC5" ,"","Pedido"      ,"@!"           })
   Aadd(a1HoBrw1, {"UADOC"    ,"","NF"          ,"@!"           })
   Aadd(a1HoBrw1, {"TOTA"     ,"","Total"       ,"@E 999,999.99"})
   Aadd(a1HoBrw1, {"LUCR"     ,"","Lucro(%)"    ,"@E 99999.99%" })
   Aadd(a1HoBrw1, {"SITU"     ,"","Situacao"    ,"@!"           })
   Aadd(a1HoBrw1, {"CLIC"     ,"","Cód Cli"     ,"@!"           })
   Aadd(a1HoBrw1, {"CLIN"     ,"","Nome Cliente","@!"           })
   Aadd(a1HoBrw1, {"A1EST"    ,"","UF"          ,"@!"           })
   Aadd(a1HoBrw1, {"ORIG"     ,"","Origem"      ,"@!"           })
   Aadd(a1HoBrw1, {"UAVEND"   ,"","Vend.Interno","@!"           })
   Aadd(a1HoBrw1, {"UAVEND2"  ,"","Vend.Externo","@!"           })
   Aadd(a1HoBrw1, {"UAVOPE"   ,"","Operador"    ,"@!"           })
   Aadd(a1HoBrw1, {"UAEMISSAO","","Inc.Cotac"   ,""             })
   Aadd(a1HoBrw1, {"UADTLIM"  ,"","Val.Cotac"   ,""             })
   Aadd(a1HoBrw1, {"C5EMISSAO","","Inc.Pedid"   ,""             })
   Aadd(a1HoBrw1, {"C5MDTLIM" ,"","Val.Pedid"   ,""             })
   Aadd(a1HoBrw1, {"UAEMISNF" ,"","EmissaoNF"   ,""             })
   Aadd(a1HoBrw1, {"C6ENTREG" ,"","Dt.Entreg"   ,""             })
   Aadd(a1HoBrw1, {"FRET"     ,"","Frete (R$)"  ,"@E 999,999.99"})
   Aadd(a1HoBrw1, {"CTRC"     ,"","CTRC"        ,"@!"           })
   if admok
      Aadd(a1HoBrw1, {"CONT"     ,"","Contrib(%)"  ,"@E 999.99%"})
   endif
   o1Brw1  := MsSelect():New( "SUA1","","",a1HoBrw1,.F.,,{096,004,270,674},,, o1Dlg1,,a1Cores)
   //---------------------------
   // 28/07/20 - CARREGA AUTOMATICAMENTE O VENDEDOR LOGADO
   oCBVLg:nAt:=2
   btntds()
   //---------------------------
   o1Dlg1:Activate(,,,.T.)
   //Fecha a Area e elimina os arquivos de apoio criados em disco.
   dbselectarea("SUA1")
   DbCloseArea()
   Iif(File(filtmp + GetDBExtension()),FErase(filtmp  + GetDBExtension()) ,Nil)
Return
//*********************************************
static function fb108fat
   local f108area:=getarea()
   u_fb108fat()
   restarea(f108area)
return
//*********************************************
static function fa108fat
   local f108area:=getarea()
   u_fa108fat()
   restarea(f108area)
return
//*********************************************
static function btntds  // alterna botoes acionados e aplica filtro
   o1Btn3:cCaption:=">Todos<"
   o1Btn4:cCaption:="A Vencer (7 D)"
   o1Btn5:cCaption:="Vencidos (30 D)"
   nBtn:=0
   brw1fill("L")
return
//*********************************************
static function btn7  // alterna botoes acionados e aplica filtro
   o1Btn3:cCaption:="Todos"
   o1Btn4:cCaption:=">A Vencer (7 D)<"
   o1Btn5:cCaption:="Vencidos (30 D)"
   nBtn:=7
   brw1fill("L")
return
//*********************************************
static function btn30  // alterna botoes acionados e aplica filtro
   o1Btn3:cCaption:="Todos"
   o1Btn4:cCaption:="A Vencer (7 D)"
   o1Btn5:cCaption:=">Vencidos (30 D)<"
   nBtn:=30
   brw1fill("L")
return
//*********************************************
static function limpa  // limpa filtros dinamicos
   cfCli   := Space(30)
   cLocaliz:= Space(30)
   cfCod   := Space(8)
   cFCot   := Space(6)
   cfCTR   := Space(10)
   cfNf    := Space(9)
   cfPed   := Space(6)
   cLucro1 := Space(6)
   cMeta1  := Space(14)
   cMeta2  := Space(14)
   cRealiz1:= Space(6)
   cRealiz2:= Space(6)
   cTFat1  := Space(14)
   cfBion  := Space(10)
   cTFat2  := Space(14)
   dfDtEn  := CtoD(" ")
   dfENF   := CtoD(" ")
   dfICot  := CtoD(" ")
   dfIPed  := CtoD(" ")
   dfVCot  := CtoD(" ")
   dfVPed  := CtoD(" ")
   cfOrig  :=""
   cfSit   :=""
   cfUf    :=""
   cfVext  :=""
   cfVInt  :=""
   cfVOpe  :=""
   filtra()
return .t.
//*********************************************
static function filtra  // aplica filtros dinamicos e carrega cotações
   uaFiltr:=""                     //   12345
   if !empty(cFCot) ; uaFiltr:=uaFiltr+" AND UA_NUM='"      +cFCot         +"'"+CRLF
   endif
   if !empty(cFPed) ; uaFiltr:=uaFiltr+" AND UB_NUMPV='"   +cFPed         +"'"+CRLF
   endif
   //
   //if !empty(ccfCTR); uaFiltr:=uaFiltr+" AND UA_DOC='"   +cFNf +"'" ; endif  deriva do SIMFRETE precisa definicao
   //
   if o1CBox3:nAt>1  ; uaFiltr:=uaFiltr+" AND ("+afilsit[o1CBox3:nAt]          +")"+CRLF
   endif
   if !empty(cfCod) ; uaFiltr:=uaFiltr+" AND UA_CLIENTE='"  +cfCod             +"'"+CRLF
   endif
   if !empty(cfCli) ; uaFiltr:=uaFiltr+" AND A1_NOME LIKE '%"+alltrim(cfCli)   +"%' OR US_NOME LIKE '%"+alltrim(cfCli)   +"%'"+CRLF
   endif
   if !empty(cfBion); uaFiltr:=uaFiltr+" AND UA_CODBION='"+alltrim(cfBion)    +"'"+CRLF
   endif
   if oCB_UF:nAt>1  ; uaFiltr:=uaFiltr+" AND A1_EST='"      +aEsta[oCB_UF:nAt] +"'"+CRLF
   endif
   if oCBOri:nAt>1  ; uaFiltr:=uaFiltr+" AND UA_MORIGEM="   +aOriC[oCBOri:nAt] +"'"+CRLF
   endif
   if oCBVExt:nAt>1 ; uaFiltr:=uaFiltr+" AND UA_VEND2='"    +aVECod[oCBVExt:nAt]+"'"+CRLF
   endif
   if oCBVOpe:nAt>1 ; uaFiltr:=uaFiltr+" AND C5_OPERA='"    +aV3Cod[oCBVOpe:nAt]+"'"+CRLF
   endif
   if !empty(dficot); uaFiltr:=uaFiltr+" AND UA_EMISSAO='"  +DTOS(DFICOT)      +"'"+CRLF
   endif
   if !empty(dfvcot); uaFiltr:=uaFiltr+" AND UA_DTLIM='"    +DTOS(DFVCOT)      +"'"+CRLF
   endif
   if !empty(dfiped); uaFiltr:=uaFiltr+" AND C5_EMISSAO='"  +DTOS(DFIPED)      +"'"+CRLF
   endif
   if !empty(dfvped); uaFiltr:=uaFiltr+" AND C5_MDTLIM='"   +DTOS(DFVPED)      +"'"+CRLF
   endif
   if !empty(dfenf) ; uaFiltr:=uaFiltr+" AND UA_EMISNF='"   +DTOS(DFENF)       +"'"+CRLF
   endif
   if !empty(dfdten); uaFiltr:=uaFiltr+" AND C6_ENTREG='"   +DTOS(DFDTEN)      +"'"+CRLF
   endif
   if !empty(uaFiltr)
      // retira o primeiro AND
      uaFiltr:=substr(uaFiltr,6,len(uaFiltr))
   endif
   // processa({||brw1fill()}, "Cotações", "Processando aguarde...", .f.)
   brw1fill("L")
return
//*********************************************
static function tblSUA1  // cria tabela temporaria
   Local aFds := {}
   Local cSUA
   // area pode ter ficado aberta desde a ultima utilização, testa e fecha para recriar.
   if SELECT("SUA1")>0
      dbselectarea("SUA1")
      dbclosearea()
   endif
   Aadd( aFds , {"UANUM"    ,"C",06,0})   // Num. Cotação
   Aadd( aFds , {"UACODBION","C",10,0})   // Num. Cotação BIONEXO
   Aadd( aFds , {"UANUMSC5" ,"C",06,0})   // Num. do Pedido
   Aadd( aFds , {"UADOC"    ,"C",09,0})   // Num. da Nota Fiscal
   Aadd( aFds , {"CTRC"     ,"C",10,0})
   Aadd( aFds , {"SITU"     ,"C",12,0})
   Aadd( aFds , {"CLIC"     ,"C",09,0})
   Aadd( aFds , {"CLIN"     ,"C",30,0})
   Aadd( aFds , {"A1EST"    ,"C",02,0})
   Aadd( aFds , {"ORIG"     ,"C",10,0})
   Aadd( aFds , {"UAVEND"   ,"C",10,0})
   Aadd( aFds , {"UAVEND2"  ,"C",10,0})
   Aadd( aFds , {"UAVOPE"   ,"C",10,0})
   Aadd( aFds , {"UAEMISSAO","D",08,0})
   Aadd( aFds , {"UADTLIM"  ,"D",08,0})
   Aadd( aFds , {"C5EMISSAO","D",08,0})
   Aadd( aFds , {"C5MDTLIM" ,"D",08,0})
   Aadd( aFds , {"UAEMISNF" ,"D",08,0})
   Aadd( aFds , {"C6ENTREG" ,"D",08,0})
   Aadd( aFds , {"FRET"     ,"N",10,2})
   Aadd( aFds , {"TOTA"     ,"N",10,2})
   Aadd( aFds , {"LUCR"     ,"N",08,2})
   Aadd( aFds , {"UASTATINT","C",03,0})
   Aadd( aFds , {"UABIOCONF" ,"C",20,0})
   IF ADMOK
      Aadd( aFds , {"CONT"     ,"N",06,2})
   ENDIF
   cSUA := CriaTrab( aFds, .T. )
   Use (cSUA) Alias SUA1 New Exclusive
   DBCREATEINDEX(cSUA ,"UANUM+UANUMSC5+UADOC",{ || UANUM+UANUMSC5+UADOC })
   dbClearind()
   dbSetIndex( cSUA)
   DBGoTop()
return cSUA
//*********************************************
static function brw1fill(_xOpc)  // popula o browse
   local cQuery
   local tdat
   local tcar
   local tvar
   local el
   Local cChave //Variável para controle do While da Sc6
   Local ntotLucro := 0
   Local nTotPed   := 0
   Local filSd2    :=xFilial("SD2")
   Local filSa4    :=xFilial("SA4")
   Local filSus    :=xFilial("SUS")
   Local filSa3    :=xFilial("SA3")
   fillmdes(aVICod[oCBVLg:nAt])  // carrega meu desempenho para vendedor interno logado/selecionado
   fillsdes()  // carrega desempenho do setor comercial
   // filtro padrão
   uaWhere:="UA_EMISSAO>='"+aAno[o1CBox1a:nAt]+aMes[o1CBox1m:nAt]+"01' AND UA_EMISSAO<='"+aAno[o1CBox1a:nAt]+aMes[o1CBox1m:nAt]+"31'"
   if admOk .or. mlvndxvnd=="S"
      if oCBVint:nAt>1 // se selecionou um vendedor no filtro dinamico obedece ele.
         uaWhere:=uaWhere+" AND UA_VEND='"     +aVICod[oCBVint:nAt] +"'"+CRLF   // vendedor do filtro dinamico
         cfVInt:=aVICod[oCBVLg:nAt]
         msgalert("Mostrando Vendedor : " +aVICod[oCBVint:nAt],"Aviso")
      else
         if aVICod[oCBVLg:nAt]=='000000'   // todos
            cfVInt :=""
         else
            uaWhere:=uaWhere+" AND UA_VEND='"+aVICod[oCBVLg:nAt] +"'"+CRLF    // vendedor logado
            cfVInt :=""
         endif
      endif
   else
      // só pode ver a si mesmo. Não obedece filtro dinamico.
      // em 10/04/19 thiago pediu que vendedores associados possam ver uns aos outros e atribuir-se cotações.
      if oCBVLg:nAt==1   // branco
         uaWhere:=uaWhere+" AND UA_VEND IN ("+listavnd+")"+CRLF           // todos associados
      else
         uaWhere:=uaWhere+" AND UA_VEND='"+aVICod[oCBVLg:nAt]+"'"+CRLF    // vendedor especifico
      endif
      cfVInt:=aVICod[oCBVLg:nAt]
   endif
   if nBtn==7
      vbeckeruaWhere:=uaWhere+" AND UA_DTLIM='"+DTOS(dDatabase+7)+"'"+CRLF
   elseif nBtn==30
      uaWhere:=uaWhere+" AND (UA_DTLIM>='"+DTOS(dDatabase-30)+"' AND UA_DTLIM<='"+dtos(dDatabase)+"')"+CRLF
   endif
   //
   // mostrar todos os que alguma coluna atenda a busca (Adriano por Skype-14/01/19)
   CursorWait()   // Assis 18/06/19 - 10:46
   cfFind:=""
   if !empty(cLocaliz)
      // campo multibusca
      tvar:=alltrim(cLocaliz)
      tcar:=tvar
      begin sequence
         tdat:=dtos(ctod(tvar))
         recover
         tdat:=""
      end sequence
      if !empty(tcar)
         cffind:="(UA_NUM LIKE '%"+TCAR+"%' OR UA_NUMSC5 LIKE '%"+TCAR+"%' OR UA_DOC LIKE '%"+TCAR+"%' OR A1_NOME LIKE '%"+TCAR+"%')"+CRLF
      endif
      if !empty(tdat)
         if !empty(cffind)
            cffind:=cffind+" OR "+CRLF
         endif
         cffind:="(UA_EMISSAO='"+TDAT+"' OR UA_DTLIM='"+TDAT+"' OR C5_EMISSAO='"+TDAT+"' OR C5_MDTLIM='"+TDAT+"'" +;
         " OR UA_EMISNF='"+TDAT+"' OR C6_ENTREG='"+TDAT+"')"+CRLF
      ENDIF
      cLocaliz:=space(30)
   endif
   //
   cQuery:="SELECT UA_NUM, UB_NUMPV, '-SIMFRETE-' AS CTRC"+CRLF
   cQuery+=" ,UA_CLIENTE, UA_LOJA, UA_PROSPEC, UA_EMISNF, UA_CODBION "+CRLF
   cQuery+=" ,C6_ENTREG AS C6ENTREG, C6_MPLUCRO , C6_VALOR "+CRLF
   cQuery+=" ,'  ' AS C9BLCRED, '  ' AS C9BLEST, '  ' AS C9BLWMS"+CRLF
   cQuery+=" ,ORIG = CASE "+CRLF
   for el:=1 to len(aOrig) // monta conversao da origem de codigo para string.
      cQuery+="    WHEN UA_MORIGEM='"+aOric[el]+"' THEN '"+aOrig[el]+"'"+CRLF
   next
   cQuery+="    ELSE 'Indef'"+CRLF
   cQuery+=" END"+CRLF
   cQuery+=" ,UA_VEND, A3I.A3_NREDUZ AS VINT, UA_VEND2, A3E.A3_NREDUZ AS VEXT "+CRLF
   cQuery+=" ,UA_EMISSAO, UA_DTLIM, UA_STATUS, UA_STATINT, UA_BIOCONF"+CRLF
   cQuery+=" ,CLIE=CASE WHEN UA_PROSPEC='T' THEN US_NOME ELSE A1_NOME END, EST=CASE WHEN UA_PROSPEC='T' THEN US_EST ELSE A1_EST END"+CRLF
   // machado 28/07/20 passa a pegar o operador do pedido e nao o atual da cotação
   cQuery+=" ,VOPEC = CASE WHEN UB_NUMPV ='' THEN UA_VOPE ELSE C5_OPERA END" +CRLF
   cQuery+=" ,VOPED = CASE WHEN UB_NUMPV ='' THEN A3C.A3_NREDUZ ELSE A3P.A3_NREDUZ END" +CRLF
   //-----------------------------------------
   cQuery+=" ,C5_EMISSAO, C5_MDTLIM "+CRLF
   cQuery+=" ,0 AS FRET, 0 AS TOTA, 0 AS LUCR, 0 AS CONT"+CRLF
   cQuery+=" FROM "+RETSQLNAME("SUA")+" UA (NOLOCK) "+CRLF
   CQUERY+=" INNER JOIN "+RETSQLNAME("SUB")+" UB  (NOLOCK) ON (UA_FILIAL=UB_FILIAL AND UA_NUM=UB_NUM AND UB.D_E_L_E_T_=' ')"+CRLF
   cQuery+=" LEFT  JOIN "+RETSQLNAME("SA1")+" A1  (NOLOCK) ON (UA_CLIENTE=A1_COD AND UA_LOJA=A1_LOJA AND A1.D_E_L_E_T_=' ' AND A1_FILIAL='"+filsa1+"')"+CRLF
   cQuery+=" LEFT  JOIN "+RETSQLNAME("SUS")+" US  (NOLOCK) ON (UA_CLIENTE=US_COD AND UA_LOJA=US_LOJA AND US.D_E_L_E_T_=' ' AND US_FILIAL='"+filsus+"')"+CRLF
   cQuery+=" LEFT  JOIN "+RETSQLNAME("SA3")+" A3I (NOLOCK) ON (UA_VEND=A3I.A3_COD AND A3I.D_E_L_E_T_=' ' AND A3I.A3_FILIAL='"+filsa3+"')"+CRLF
   cQuery+=" LEFT  JOIN "+RETSQLNAME("SA3")+" A3E (NOLOCK) ON (UA_VEND2=A3E.A3_COD AND A3E.D_E_L_E_T_=' ' AND A3E.A3_FILIAL='"+filsa3+"')"+CRLF
   cQuery+=" LEFT  JOIN "+RETSQLNAME("SC5")+" C5  (NOLOCK) ON (UB_NUMPV=C5_NUM AND UA_FILIAL=C5_FILIAL AND C5.D_E_L_E_T_=' ')"+CRLF
   cQuery+=" LEFT  JOIN "+RETSQLNAME("SC6")+" C6  (NOLOCK) ON (UB_NUMPV=C6_NUM AND UA_FILIAL=C6_FILIAL AND C6.D_E_L_E_T_=' ')"+CRLF
   //
   cQuery+=" LEFT  JOIN "+RETSQLNAME("SC9")+" C9  (NOLOCK) ON (C6_FILIAL=C9_FILIAL AND C6_NUM=C9_PEDIDO AND C6_ITEM=C9_ITEM AND C9.D_E_L_E_T_=' ')"+CRLF
   //
   cQuery+=" LEFT  JOIN "+RETSQLNAME("SA3")+" A3P (NOLOCK) ON (C5_OPERA=A3P.A3_COD AND A3P.D_E_L_E_T_=' ' AND A3P.A3_FILIAL='"+filsa3+"')"+CRLF  // OPERADOR DO PEDIDO
   cQuery+=" LEFT  JOIN "+RETSQLNAME("SA3")+" A3C (NOLOCK) ON (UA_VOPE =A3C.A3_COD AND A3C.D_E_L_E_T_=' ' AND A3C.A3_FILIAL='"+filsa3+"')"+CRLF  // OPERADOR DA COTAÇÃO
   //
   cQuery+=" LEFT  JOIN "+RETSQLNAME("ZZ5")+" ZZ5 (NOLOCK) ON (UA_FILIAL=ZZ5_FILIAL AND UA_CODBION=ZZ5_ID AND ZZ5.D_E_L_E_T_<>'*')"+CRLF  // Status funcional
   //
   cQuery+=" WHERE UA.D_E_L_E_T_=' ' AND ("+uaWhere+")"+CRLF
   cQuery+=" AND UA_FILIAL='"+filsua+"'"
   if !empty(uaFiltr)
      cQuery+=" AND ("+uaFiltr+")"+CRLF
   endif
   if !empty(cffind)
      cQuery+=" AND ("+cfFind+")"+CRLF
   endif
   cQuery+=" GROUP BY UA_NUM,UA_CLIENTE,UA_LOJA,UA_VEND,UA_VEND2,UA_EMISSAO,UA_DTLIM,UA_STATUS,UA_EMISNF,UA_MORIGEM,UA_VOPE, UA_PROSPEC, UA_CODBION, UA_STATINT, UA_BIOCONF"+CRLF
   cQuery+=" ,UB_NUMPV"+CRLF
   cQuery+=" ,US_NOME, US_EST"+CRLF
   cQuery+=" ,C5_OPERA,C5_EMISSAO,C5_MDTLIM"+CRLF
   cQuery+=" ,C6_ENTREG,C6_MPLUCRO,C6_VALOR,C6_LOTECTL, C6_ITEM"+CRLF  // machado 28/08/20
   cQuery+=" ,A3I.A3_NREDUZ"+CRLF
   cQuery+=" ,A3E.A3_NREDUZ"+CRLF
   cQuery+=" ,A3P.A3_NREDUZ"+CRLF
   cQuery+=" ,A3C.A3_NREDUZ"+CRLF
   cQuery+=" ,A1_NOME, A1_EST"+CRLF
   cQuery+=" ORDER BY UA_NUM, UB_NUMPV DESC"
   //
   //MEMOWRITE("C:\TEMP\T1SQL.TXT", cQuery)
   //
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"UATMP",.T.,.T.)
   dbgotop()
   if eof()
      msgalert("Sem dados para exibir !","Aviso")
   endif
   incproc("Selecionando Cotações...")
   dbselectarea("SC6")
   dbsetorder(1)  // filial+num
   dbselectarea("SC9")
   dbsetorder(2)  // filial+cliente+loja+pedido+item
   dbselectarea("SD2")
   dbsetorder(8)  // filial+pedido+itempv
   dbselectarea("SUA1")
   zap
   dbselectarea("UATMP")
   dbgotop()
   While !Eof()
      VT5NOTA:=""
      //----------------------------
      // 42590 - koliveira - Leef (31072019): adicionada a transportadora na tela
      //----------------------------
      VT5TRANSP:=""
      VT5DSCTRP:=""
      IF cChave <> UATMP->UA_NUM+UATMP->UB_NUMPV
         cChave := UATMP->UA_NUM+UATMP->UB_NUMPV
         UASITU:=""
         if empty(UATMP->UB_NUMPV )
            UASITU:='Cotacao'
            if !empty(cFNf)
               VT5NOTA:='*'   // marca para não ser carregado no browse.
            endif
         else
            dbselectarea("SD2")
            dbseek(filSD2+UATMP->UB_NUMPV)
            if eof()
               if !empty(cFNf)
                  VT5NOTA:='*'   // marca para não ser carregado no browse.
               endif
            else
               if empty(cFNf)
                  vt5nota:=sd2->d2_doc   // sem filtro
               ELSE
                  IF SD2->D2_DOC==cFNf
                     vt5nota:=sd2->d2_doc  // com filtro
                  ELSE
                     VT5NOTA:='*'   // marca para não ser carregado no browse.
                  ENDIF
               endif
            endif
            if VT5NOTA=""
               dbselectarea("SC6")
               dbseek(filSC6+UATMP->UB_NUMPV )
               dbselectarea("SC9")
               dbseek(filSC9+sc6->c6_cli+sc6->c6_loja+sc6->c6_num+sc6->c6_item)
               IF !eof()
                  IF SC9->C9_BLCRED$'01,04,05'
                     UASITU:='Financeiro'
                  ELSEIF !(SC9->C9_BLCRED$'01,04,05') .AND. !(SC9->C9_BLEST$'02,03') .AND. SC9->C9_BLWMS<>''
                     UASITU:='Separacao'
                  ELSE
                     UASITU:='Indef'
                  ENDIF
               else
                  UASITU:='Pedido'
               ENDIF
            elseif VT5NOTA="*"
               // nada
            else
               UASITU:='Faturado'
               VT5TRANSP:=posicione('sf2',1,sd2->D2_FILIAL+sd2->D2_DOC+sd2->D2_SERIE+sd2->D2_CLIENTE+sd2->D2_LOJA,'f2_transp')
               dbSelectArea('SA4')
               dbseek(filSa4+VT5TRANSP)
               VT5DSCTRP:= iif(alltrim(SA4->A4_NREDUZ)=='',SA4->A4_NOME,SA4->A4_NREDUZ)
               //ALERT(VT5DSCTRP)
            endif
         ENDIF
         //         ELSEIF UATMP->UA_STATUS='SUP' .AND. UATMP->UB_NUMPV <>''
         //            UASITU:='Pedido'
         //         ELSEIF UATMP->UA_STATUS='LIB'
         //            UASITU:='Expedicao'
         //         ELSEIF UATMP->UA_STATUS='NF'
         //            UASITU:='Em Transito'
         //         ELSEIF UATMP->UA_STATUS='CAN'
         //            UASITU:='Cancelado'
         //         ENDIF
         if VT5NOTA<>'*'
            dbselectarea("SUA1")
            reclock("SUA1",.t.)
            SUA1->UANUM    :=UATMP->UA_NUM
            SUA1->UACODBION:=UATMP->UA_CODBION
            SUA1->UASTATINT:=UATMP->UA_STATINT
            SUA1->UANUMSC5 :=UATMP->UB_NUMPV
            SUA1->UADOC    :=VT5NOTA
            SUA1->CTRC     :=VT5DSCTRP//UATMP->CTRC
            SUA1->SITU     :=UASITU
            SUA1->CLIC     :=UATMP->UA_CLIENTE+"/"+UATMP->UA_LOJA
            SUA1->CLIN     :=UATMP->CLIE
            SUA1->A1EST    :=UATMP->EST
            SUA1->ORIG     :=UATMP->ORIG
            SUA1->UAVEND   :=UATMP->VINT
            SUA1->UAVEND2  :=UATMP->VEXT
            SUA1->UAVOPE   :=UATMP->VOPED
            SUA1->UAEMISSAO:=STOD(UATMP->UA_EMISSAO)
            SUA1->UADTLIM  :=STOD(UATMP->UA_DTLIM)
            SUA1->C5EMISSAO:=STOD(UATMP->C5_EMISSAO)
            SUA1->C5MDTLIM :=STOD(UATMP->C5_MDTLIM)
            SUA1->UAEMISNF :=STOD(UATMP->UA_EMISNF)
            SUA1->C6ENTREG :=STOD(UATMP->C6ENTREG)
            SUA1->TOTA     :=UATMP->C6_VALOR         // Acumulador do total geral
            nTotPed        :=UATMP->C6_VALOR
            ntotLucro      :=(UATMP->C6_MPLUCRO /100)*UATMP->C6_VALOR // Acumulador do valor do lucro+=Lucro da linha *100/ valor da linha
            LL:=(ntotLucro*100)/nTotPed
            SUA1->LUCR     := LL  // Acumulador do %     do lucro+=Total de todas as linhas*100/total geral
            IF ADMOK
               SUA1->CONT  :=UATMP->CONT
            ENDIF
            SUA1->UABIOCONF :=UATMP->UA_BIOCONF
            msunlock()
         endif
      Else
         dbselectarea("SUA1")
         IF cChave <> UATMP->UA_NUM+UATMP->UB_NUMPV
            dbseek(UATMP->UA_NUM+UATMP->UB_NUMPV )
         endif
         if !eof()
            reclock("SUA1",.F.)
            SUA1->TOTA +=UATMP->C6_VALOR         // Acumulador do total geral
            nTotPed    +=UATMP->C6_VALOR
            ntotLucro  += (UATMP->C6_MPLUCRO /100)*UATMP->C6_VALOR // Acumulador do valor do lucro+=Lucro da linha *100/ valor da linha
            LL:=(ntotLucro*100)/nTotPed
            SUA1->LUCR := LL       // Acumulador do %     do lucro+=Total de todas as linhas*100/total geral
            msunlock()
         endif
      EndIf
      dbselectarea("UATMP")
      dbSkip()
   Enddo
   dbselectarea("UATMP")
   dbclosearea()
   //Atualizo as informações no grid
   dbselectarea("SUA1")
   dbgotop()
   o1Brw1:oBrowse:Refresh(.t.)
   if _xOpc<>"A"
      o1Brw1:oBrowse:GoBottom()
   endif
   CursorArrow()   // Assis 18/06/19 - 10:46
return .t.
//*********************************************
static function fillmdes(pCodVen)  // carrega meu desempenho para vendedor interno logado/selecionado
   local fquery
   local nTFat1  :=0
   local nmeta1  :=1
   local nlucro1 :=0
   //
   // fQuery:="SELECT SUM(F2_VALMERC) AS F2MERC FROM "+retsqlname("SF2")+" F2 WHERE F2_FILIAL='"+XFILIAL("SF2")+"'"
   // fQuery+=" AND F2_VEND1='"+pCodVen+"' AND F2_EMISSAO>='"+aAno[o1CBox1a:nAt]+aMes[o1CBox1m:nAt]+"01' AND F2_EMISSAO<='"+aAno[o1CBox1a:nAt]+aMes[o1CBox1m:nAt]+"31'"
   // fQuery+=" AND F2.D_E_L_E_T_=' '"
   // fQuery:= ChangeQuery(fQuery)
   // DbUseArea(.T.,"TOPCONN",TcGenQry(,,fQuery),"FTVND",.T.,.T.)
   // dbgotop()
   // nTFat1:=FTVND->F2MERC
   // dbselectarea("FTVND")
   // DBCLOSEAREA()
   //
   nMeta1:=posicione("SA3",1,xFilial("SA3")+pCodVen,"A3_MMETA")
   if nMeta1<=0
      nMeta1:=1  // evita divisao por zero
   endif
   //ATENÇÂO ! ALTERADO DIA 11/04 após pedido do THIAGO  -> Anteriormente considerava o valor dos PEDIDOS
   //Após alteração considera valor das NOTAS
   // Não deletar
   //fQuery:="SELECT SUM((C6_MPLUCRO/100)*C6_VALOR)  AS MPLUCRO ,SUM(C6_VALOR)  AS TOTC6 "
   //fQuery+=" FROM "+retsqlname("SC6")+" C6 "
   //fQuery+=" INNER JOIN "+retsqlname("SC5")+" C5 ON (C6_FILIAL=C5_FILIAL AND C6_NUM=C5_NUM AND C5.D_E_L_E_T_=' ')"
   //fQuery+=" WHERE C6_FILIAL='"+XFILIAL("SC6")+"' AND C6.D_E_L_E_T_=' '"
   //fQuery+="  AND C5_VEND1='"+pCodVen+"' AND C5_EMISSAO>='"+aAno[o1CBox1a:nAt]+aMes[o1CBox1m:nAt]+"01' AND C5_EMISSAO<='"+aAno[o1CBox1a:nAt]+aMes[o1CBox1m:nAt]+"31'"
   //Bloco alterado para atender pedido do thiago
   fQuery := "SELECT SUM((C6_MPLUCRO/100)*D2_TOTAL)  AS MPLUCRO ,"
   fquery += " SUM(D2_TOTAL)  AS TOTC6 "
   fQuery += " FROM "+retsqlname("SD2")+" SD2  (NOLOCK) "
   //join SF2
   fQuery += "  INNER JOIN " + RetSQLName( "SF2" ) + " SF2  (NOLOCK) " + CRLF
   fQuery += "   ON SF2.F2_FILIAL = '" + xFilial( "SF2" ) + "' " + CRLF
   fQuery += "   AND SD2.D2_SERIE = SF2.F2_SERIE " + CRLF
   fQuery += "   AND SD2.D2_DOC = SF2.F2_DOC " + CRLF
   //Join SC6
   fQuery += "  INNER JOIN " + RetSQLName( "SC6" ) + " C6  (NOLOCK) " + CRLF
   fQuery += "   ON C6.C6_FILIAL = '" + xFilial( "SC6" ) + "' " + CRLF
   fQuery += "   AND SD2.D2_PEDIDO = C6.C6_NUM " + CRLF
   fQuery += "   AND SD2.D2_ITEMPV = C6.C6_ITEM " + CRLF
   //Join SC5
   fQuery += "  INNER JOIN "+retsqlname("SC5")+" C5  (NOLOCK) "
   fquery += "   ON C6_FILIAL=C5_FILIAL "
   fquery += "   AND SD2.D2_PEDIDO=C5_NUM "
   fquery += "   AND C5.D_E_L_E_T_=' '"
   //Join SF4
   fQuery += "  INNER JOIN " + RetSQLName( "SF4" ) + " SF4  (NOLOCK) " + CRLF
   fQuery += "   ON SF4.F4_FILIAL = '" + xFilial( "SF4" ) + "' " + CRLF
   fQuery += "   AND SD2.D2_TES = SF4.F4_CODIGO " + CRLF
   fQuery += "   AND SF4.F4_DUPLIC = 'S' " + CRLF
   //join SA3
   fQuery += "  INNER JOIN " + RetSQLName( "SA3" ) + " SA3  (NOLOCK) " + CRLF
   fQuery += "   ON SA3.A3_FILIAL = '" + xFilial( "SA3" ) + "' " + CRLF
   fQuery += "   AND SF2.F2_VEND1 = SA3.A3_COD " + CRLF
   fQuery += "  INNER JOIN " + RetSQLName( "SB1" ) + " SB1  (NOLOCK) " + CRLF
   fQuery += "   ON SB1.B1_FILIAL = '" + xFilial( "SB1" ) + "' " + CRLF
   fQuery += "   AND SD2.D2_COD = SB1.B1_COD " + CRLF
   fQuery += "  INNER JOIN " + RetSQLName( "SBM" ) + " SBM  (NOLOCK) " + CRLF
   fQuery += "   ON SBM.BM_FILIAL = '" + xFilial( "SBM" ) + "' " + CRLF
   fQuery += "   AND SBM.BM_GRUPO = SB1.B1_GRUPO " + CRLF
   fQuery += "  INNER JOIN " + RetSQLName( "SA1" ) + " SA1  (NOLOCK) " + CRLF
   fQuery += "   ON SA1.A1_FILIAL = '" + xFilial( "SA3" ) + "' " + CRLF
   fQuery += "   AND SF2.F2_CLIENTE = SA1.A1_COD " + CRLF
   fQuery += "   AND SF2.F2_LOJA = SA1.A1_LOJA " + CRLF
   fQuery += "  LEFT JOIN " + RetSQLName( "SA2" ) + " SA2  (NOLOCK) " + CRLF
   fQuery += "   ON SA2.A2_FILIAL = '" + xFilial( "SA2" ) + "' " + CRLF
   fQuery += "   AND SB1.B1_MCODF = SA2.A2_COD " + CRLF
   fQuery += "   AND SB1.B1_LOJFAB = SA2.A2_LOJA " + CRLF
   //Where
   fQuery += " WHERE "
   fQuery += "  C6.C6_FILIAL = '"+XFILIAL("SC6")+"' " + CRLF
   fQuery += "  AND C6.C6_PROMO   = '' " + CRLF //adicionado por Everson da Costa Almeida
   fQuery += "  AND D2_EMISSAO  >= '"+aAno[o1CBox1a:nAt]+aMes[o1CBox1m:nAt]+"01' " + CRLF
   fQuery += "  AND D2_EMISSAO  <= '"+aAno[o1CBox1a:nAt]+aMes[o1CBox1m:nAt]+"31' " + CRLF
   fQuery += "  AND SA3.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND C5.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND SBM.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND SA3.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND SB1.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND SA1.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND SA2.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND SF4.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND SF2.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND  C6.D_E_L_E_T_ = '' " + CRLF
   fQuery += " AND F2_VEND1   = '"+pCodVen+"'" + CRLF
   //Fim do bloco alterado
   fQuery:= ChangeQuery(fQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,fQuery),"FTVND",.T.,.T.)
   dbgotop()
   nlucro1:=FTVND->MPLUCRO
   nTFat1 :=FTVND->TOTC6
   dbselectarea("FTVND")
   DBCLOSEAREA()
   //                           12345678901234
   cMeta1  :=transform(nMeta1,"@E 999,999,999.99")
   cTFat1  :=transform(nTFat1,"@E 999,999,999.99")
   cRealiz1:=transform((nTFat1/nMeta1)*100,"@E 999,99 %")
   cLucro1 :=transform((nlucro1/nTFat1)*100,"@E 999.99 %")
return
//*********************************************
static function fillsdes  // carrega desempenho do setor comercial
   local fquery
   local ntfat2  :=0
   local nmeta2  :=1
   Local mData:=aAno[o1CBox1a:nAt]+aMes[o1CBox1m:nAt]+"01"
   //
   //ATENÇÂO ! ALTERADO DIA 11/04 após pedido do THIAGO  -> Anteriormente considerava o valor dos PEDIDOS
   //Após alteração considera valor das NOTAS
   // Não deletar
   // fQuery:="SELECT SUM(C6_VALOR)  AS TOTC6 "
   // fQuery+=" FROM "+retsqlname("SC6")+" C6 "
   // fQuery+="  INNER JOIN "+retsqlname("SC5")+" C5 "
   // fQuery+="   ON (C6_FILIAL=C5_FILIAL "
   // fQuery+="   AND C6_NUM=C5_NUM "
   // fQuery+="   AND C5.D_E_L_E_T_=' ')"
   // fQuery+="  WHERE C6_FILIAL='"+XFILIAL("SC6")+"' "
   // fQuery+="   AND C6.D_E_L_E_T_=' '"
   // fQuery+="   AND C5_EMISSAO>='"+aAno[o1CBox1a:nAt]+aMes[o1CBox1m:nAt]+"01' "
   // fQuery+="   AND C5_EMISSAO<='"+aAno[o1CBox1a:nAt]+aMes[o1CBox1m:nAt]+"31'"
   //Bloco alterado para atender pedido do thiago
   fQuery := "SELECT SUM((C6_MPLUCRO/100)*D2_TOTAL)  AS MPLUCRO ,"
   fquery += " SUM(D2_TOTAL)  AS TOTC6 "
   fQuery += " FROM "+retsqlname("SD2")+" SD2  (NOLOCK) "
   //join SF2
   fQuery += "  INNER JOIN " + RetSQLName( "SF2" ) + " SF2  (NOLOCK) " + CRLF
   fQuery += "   ON SF2.F2_FILIAL = '" + xFilial( "SF2" ) + "' " + CRLF
   fQuery += "   AND SD2.D2_SERIE = SF2.F2_SERIE " + CRLF
   fQuery += "   AND SD2.D2_DOC = SF2.F2_DOC " + CRLF
   //Join SC6
   fQuery += "  INNER JOIN " + RetSQLName( "SC6" ) + " C6  (NOLOCK) " + CRLF
   fQuery += "   ON C6.C6_FILIAL = '" + xFilial( "SC6" ) + "' " + CRLF
   fQuery += "   AND SD2.D2_PEDIDO = C6.C6_NUM " + CRLF
   fQuery += "   AND SD2.D2_ITEMPV = C6.C6_ITEM " + CRLF
   //Join SC5
   fQuery += "  INNER JOIN "+retsqlname("SC5")+" C5  (NOLOCK) "
   fquery += "   ON C6_FILIAL=C5_FILIAL "
   fquery += "   AND SD2.D2_PEDIDO=C5_NUM "
   fquery += "   AND C5.D_E_L_E_T_=' '"
   //Join SF4
   fQuery += "  INNER JOIN " + RetSQLName( "SF4" ) + " SF4  (NOLOCK) " + CRLF
   fQuery += "   ON SF4.F4_FILIAL = '" + xFilial( "SF4" ) + "' " + CRLF
   fQuery += "   AND SD2.D2_TES = SF4.F4_CODIGO " + CRLF
   fQuery += "   AND SF4.F4_DUPLIC = 'S' " + CRLF
   //join SA3
   fQuery += "  INNER JOIN " + RetSQLName( "SA3" ) + " SA3  (NOLOCK) " + CRLF
   fQuery += "   ON SA3.A3_FILIAL = '" + xFilial( "SA3" ) + "' " + CRLF
   fQuery += "   AND SF2.F2_VEND1 = SA3.A3_COD " + CRLF
   fQuery += "  INNER JOIN " + RetSQLName( "SB1" ) + " SB1  (NOLOCK) " + CRLF
   fQuery += "   ON SB1.B1_FILIAL = '" + xFilial( "SB1" ) + "' " + CRLF
   fQuery += "   AND SD2.D2_COD = SB1.B1_COD " + CRLF
   fQuery += "  INNER JOIN " + RetSQLName( "SBM" ) + " SBM  (NOLOCK) " + CRLF
   fQuery += "   ON SBM.BM_FILIAL = '" + xFilial( "SBM" ) + "' " + CRLF
   fQuery += "   AND SBM.BM_GRUPO = SB1.B1_GRUPO " + CRLF
   fQuery += "  INNER JOIN " + RetSQLName( "SA1" ) + " SA1  (NOLOCK) " + CRLF
   fQuery += "   ON SA1.A1_FILIAL = '" + xFilial( "SA3" ) + "' " + CRLF
   fQuery += "   AND SF2.F2_CLIENTE = SA1.A1_COD " + CRLF
   fQuery += "   AND SF2.F2_LOJA = SA1.A1_LOJA " + CRLF
   fQuery += "  LEFT JOIN " + RetSQLName( "SA2" ) + " SA2  (NOLOCK) " + CRLF
   fQuery += "   ON SA2.A2_FILIAL = '" + xFilial( "SA2" ) + "' " + CRLF
   fQuery += "   AND SB1.B1_MCODF = SA2.A2_COD " + CRLF
   fQuery += "   AND SB1.B1_LOJFAB = SA2.A2_LOJA " + CRLF
   //Where
   fQuery += " WHERE "
   fQuery += "    C6.C6_FILIAL = '"+XFILIAL("SC6")+"' " + CRLF
   fQuery += "AND C6.C6_PROMO   = '' " + CRLF //adicionado por Everson da Costa Almeida
   fQuery += "AND D2_EMISSAO  >= '"+aAno[o1CBox1a:nAt]+aMes[o1CBox1m:nAt]+"01' " + CRLF
   fQuery += "AND D2_EMISSAO  <= '"+aAno[o1CBox1a:nAt]+aMes[o1CBox1m:nAt]+"31' " + CRLF
   fQuery += "  AND SA3.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND  C5.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND SBM.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND SA3.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND SB1.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND SA1.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND SA2.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND SF4.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND SF2.D_E_L_E_T_ = '' " + CRLF
   fQuery += "  AND  C6.D_E_L_E_T_ = '' " + CRLF
   //Fim do bloco alterado
   //memowrite("c:\temp\f2merc.txt", fquery)
   fQuery:= ChangeQuery(fQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,fQuery),"FTVND",.T.,.T.)
   dbgotop()
   nTFat2:=FTVND->TOTC6
   dbselectarea("FTVND")
   DBCLOSEAREA()
   //
   dbselectarea("SCT")
   DBORDERNICKNAME("METAS") // filial+data+vend
   dbseek(xFilial("SCT")+mData+"   ")  // metas de setor nao tem vendedor
   if found()
      nMeta2:=sct->CT_VALOR
   endif
   //                           12345678901234
   cMeta2  :=transform(nMeta2,"@E 999,999,999.99")
   cTFat2  :=transform(nTFat2,"@E 999,999,999.99")
   cRealiz2:=transform((nTFat2/nMeta2)*100,"@E 999,99 %")
return
//*********************************************
static function chamaT3  // chama tela de configurações
   local t1area:=getarea()
   u_T3()
   restarea(t1area)
   mlvalcota:=getmv("ML_VALCOTA")
   mlaltvcta:=getmv("ML_ALTVCTA")
   mlaltcota:=getmv("ML_ALTCOTA")
   mlrvlcota:=getmv("ML_RVLCOTA")
   mlvndxvnd:=getmv("ML_VNDXVND")
   mlhtmlhlp:=getmv("ML_HTMLHLP")
   mladmcctr:=getmv("ML_ADMCCTR")
return .t.
//*********************************************
user function CrgX5(pArrDsc, pArrCod, pChv)  // carrega elementos de SX5
   local filSX5:=xFilial("SX5")
   dbselectarea("SX5")
   dbsetorder(1) // filial+tabela+chave
   dbseek(filSX5+pchv+"01")
   do while !eof() .and. sx5->x5_tabela==pchv
      aadd(pArrDsc,alltrim(sx5->x5_descri))
      aadd(pArrCod,alltrim(sx5->x5_chave ))
      dbskip()
   enddo
return
//*********************************************
static function btnT5(pOp)  // chama tela de cotações
   local t1area   :=getarea()
   Local xop      :=pOp
   Local xRegAt   := SUA1->(REcno())
   local uacodigo :=""
   local uastatint:=""
   local lbiopend :=.f.
   if pOp=="I"
      dbselectarea("SUA1")
      dbgobottom()
      dbskip()  // provoca eof()
      uacodigo:=u_T5(xOp, "", "Cotacao")  // operacao, numero cotacao, sitação da cotação
   elseif SELECT("SUA1")>0
      if empty(SUA1->UANUM)
         msgalert("Selecione uma Cotacao.","Atenção")
      else
         uacodigo:=u_T5(xOp, SUA1->UANUM, SUA1->SITU, SUA1->UAVOPE, SUA1->UANUMSC5, SUA1->UACODBION)
      endif
   else
      msgalert("Selecione ou Inclua uma Cotacao.","Atenção")
   endif
   if !empty(uacodigo)
      // VERIFICA PFIZER
      dbselectarea("SUA")
      dbsetorder(1)  // filial+num
      dbseek(filsua+uacodigo)
      IF FOUND()
         uastatint:=pfizer(uacodigo)
         If (Empty(uastatint))
            uastatint := abbott(uacodigo)
         EndIf
         //-------------
         // GRAVA SUA
         dbselectarea("SUA")
         dbsetorder(1)  // filial+num
         dbseek(filsua+uacodigo)
         if found()
            reclock("SUA",.f.)
            SUA->UA_STATINT:=uastatint
            MSUNLOCK()
         endif
      ENDIF
      // VERIFICA CONFIRMADOS BIONEXO  // machado 03/04/21
      dbselectarea("SUB")
      dbsetorder(1)
      dbseek(filsub+uacodigo)
      lbiopend:=.f.
      do while !eof() .and. uacodigo=sub->ub_num
         if !empty(sub->UB_BIOCONF)  .and. empty(sub->UB_NUMPV)
            lbiopend:=.t.
         endif
         dbskip()
      enddo
      if !lbiopend
         dbselectarea("SUA")
         dbsetorder(1)  // filial+num
         dbseek(filsua+uacodigo)
         if found()
            reclock("SUA",.f.)
            SUA->UA_BIOCONF:=""
            MSUNLOCK()
         endif
      endif
   endif
   restarea(t1area)
   brw1fill("A")
   if pOp="A"
      SUA1->(DbGoTo(xRegAt))
   endif
return
//*********************************************
static function exccot   /// exclui a cotação
   LOCAL EXCOK:=.T.
   if !empty(sua1->uacodbion)
      msgalert("Cotação BIONEXO !", "Exclusao Nao Permitida")
      return
   endif
   dbselectarea("SUB")
   dbsetorder(1)  // filial+num+item+produto
   dbseek(filSUB+SUA1->UANUM)
   do while !eof() .and. (filSUB+SUA1->UANUM)==SUB->UB_FILIAL+SUB->UB_NUM
      if !empty(SUB->UB_NUMPV)
         excok:=.f.
         exit
      endif
      dbskip()
   ENDDO
   if excok
      IF MsgNoYes("Confirma Exclusão da Cotação: "+SUA1->UANUM+" ?", "Confirma EXCLUSAO" )
         dbselectarea("SUB")
         dbsetorder(1)  // filial+num+item+produto
         dbseek(filSUB+SUA1->UANUM)
         do while !eof() .and. (filSUB+SUA1->UANUM)==SUB->UB_FILIAL+SUB->UB_NUM
            reclock("SUB",.f.)
            dbdelete()
            msunlock()
            dbskip()
         enddo
         dbselectarea("SUA")
         dbsetorder(1)  // filial+num
         dbseek(filSUB+SUA1->UANUM)
         reclock("SUA",.f.)
         dbdelete()
         msunlock()
         dbselectarea("SUA1")
         reclock("SUA1",.f.)
         dbdelete()
         msunlock()
         msgalert("Cotação Excluida !", "Aviso")
      endif
   ELSE
      msgalert("Cotação já tem Itens atendidos !", "Exclusao Nao Permitida")
   ENDIF
   dbselectarea("SUA1")
   dbgotop()
   o1Brw1:oBrowse:Refresh(.t.)
return
//*********************************************
static function temtemp(pVRel)
   Local ListaV:={}
   Local FilZ08:=xFilial("Z08")
   dbselectarea("Z08")
   dbsetorder(2)  // filial + vendrel+vend1
   dbseek(filZ08+pVRel)
   do while !eof() .and. filz08+pVRel==z08->z08_filial+z08->z08_cvrel
      if ascan(listav, z08->z08_cvend)==0
         aadd(listav,  z08->z08_cvend)
      endif
      dbskip()
   enddo
return ListaV
//*********************************************
USER function 1admins  // retorna lista de administradores do callcenter
   local lista:=""
   dbselectarea("Z04")
   dbgotop()
   do while !eof()
      lista:=lista+";"+z04->z04_codprt
      dbskip()
   enddo
return lista
//*********************************************
static Function t5trk       // tracker de pedido (tabela ZA4)
   Local nOpc  := GD_INSERT+GD_DELETE+GD_UPDATE
   LOCAL AKAREA:=GETAREA()
   Local ni    :=0
   local filza4:=xfilial("ZA4")
   Private akCoBrw1 := {}
   Private akHoBrw1 := {}
   Private nkoBrw1  := 0
   SetPrvt("okDlg1","okBrw1","okBtn1")
   if empty(sua1->uanumsc5)
      return
   endif
   okDlg1 := MSDialog():New( 148,271,448,1394,"Tracker",,,.F.,,,,,,.T.,,,.T. )
   akcampos:={"ZA4_PEDIDO","ZA4_ITPED","ZA4_PRODUT","ZA4_DATA","ZA4_HORA","ZA4_ETAPA","ZA4_USUARI","ZA4_CONTRA","ZA4_MEDICA","ZA4_ROMANE","ZA4_NOTA","ZA4_SERIE"}
   DbSelectArea("SX3")
   DbSetOrder(2)
   FOR NI:=1 TO LEN(AKCAMPOS)
      DbSeek(AKCAMPOS[NI])
      nkoBrw1++
      Aadd(akHoBrw1,{Trim(X3Titulo()),;
      SX3->X3_CAMPO,;
      SX3->X3_PICTURE,;
      SX3->X3_TAMANHO,;
      SX3->X3_DECIMAL,;
      "",;
      "",;
      SX3->X3_TIPO,;
      "",;
      "" } )
   NEXT
   dbselectarea("ZA4")
   dbsetorder(1)  // FILIAL+PEDIDO
   DBSEEK(filZA4+sua1->uanumsc5)
   do while !eof() .and. (filZA4+sua1->uanumsc5==za4->za4_filial+za4->za4_pedido)
      aadd(akCoBrw1,{ZA4->ZA4_PEDIDO,ZA4->ZA4_ITPED,ZA4->ZA4_PRODUT,ZA4->ZA4_DATA,ZA4->ZA4_HORA,ZA4->ZA4_ETAPA,ZA4->ZA4_USUARI,ZA4->ZA4_CONTRA,ZA4->ZA4_MEDICA,ZA4->ZA4_ROMANE,ZA4->ZA4_NOTA,ZA4->ZA4_SERIE,.F.})
      dbselectarea("ZA4")
      dbskip()
   enddo
   okBrw1:= MsNewGetDados():New(004,004,124,552,nOpc,'AllwaysTrue()','AllwaysTrue()','',{},0,99,'AllwaysTrue()','','AllwaysTrue()',okDlg1,akHoBrw1,akCoBrw1 )
   okBtn1:= TButton():New( 128,244,"OK",okDlg1,{||okDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   okDlg1:Activate(,,,.T.)
   RESTAREA(AKAREA)
Return
//*********************************************
User Function CtlRes(x_CodUsu,x_AdmOk, cRVendedor  )
   Local aCposBrw := {}
   Local FilTmp
   LOCAL AKAREA:=GETAREA()
   filtmp:=TTRBQ()
   CRESfil(x_AdmOk,cRVendedor)
   cCadastro := "Visualização Controle de Reservas"
   SetPrvt("oJan01" ,"o1Font2","o1Brw1CR" )
   o1Font2 := TFont():New( "MS Sans Serif",0,-11,,.F.,0,,700,.F.,.F.,,,,,, )
   oJan01  := MSDialog():New( 050,100,650,1345,"Visualização Controle de Reservas ",,,.f.,,CLR_CYAN,CLR_CYAN,,,.T.,,o1Font2,.T. )
   Aadd(aCposBrw, {"NUMERO"     ,"","Num.Reserva"      ,X3Picture("C0_NUM")    })
   Aadd(aCposBrw, {"DOCUMENTO"  ,"","Doc.Reserva"   ,X3Picture("C0_DOCRES") })
   Aadd(aCposBrw, {"TIPO"       ,"","Tipo Reserv."  ,"@!" })
   aAdd(aCposBrw, {"SOLICITA"   ,"","Solicitante"   ,X3Picture("C0_SOLICIT")})
   Aadd(aCposBrw, {"PRODUTO"    ,"","Produto"     ,X3Picture("C0_PRODUTO")})
   Aadd(aCposBrw, {"DESCRICAO"  ,"","Descrição"     ,X3Picture("B1_DESC")   })
   Aadd(aCposBrw, {"SALDO"     ,"","Saldo"         ,"@E 999,999" })
   Aadd(aCposBrw, {"QUANT"      ,"","Qtd.Origi." ,"@E 999,999"})
   Aadd(aCposBrw, {"LOTE"      ,"","Lote"       ,X3Picture("C0_LOTECTL")})
   Aadd(aCposBrw, {"VALIDADE"   ,"","Validade"  ,X3Picture("C0_VALIDA") })
   Aadd(aCposBrw, {"OBS"    ,"","Observação" ,X3Picture("C0_OBS")    })
   oBBtn3      := TButton():New( 280,10,"Fechar" ,oJan01,{||oJan01:End()},037,012,,,,.T.,,"",,,,.F. )
   o1Brw1CR  := MsSelect():New( "TRBRES","","",aCposBrw,.F.,,{005,004,270,620},,, oJan01,,/*aCores2*/)
   o1Brw1CR:oBrowse:Refresh(.t.)
   oJan01:Activate(,,,.T.,,,{||CRESfil(x_AdmOk,cRVendedor)})
   Iif(File(filtmp + GetDBExtension()),FErase(filtmp  + GetDBExtension()) ,Nil)
   RESTAREA(AKAREA)
Return Nil
static function TTRBQ  // cria tabela temporaria
   Local aFds := {}
   Local cSUA
   if SELECT("TRBRES")>0
      dbselectarea("TRBRES")
      dbclosearea()
   endif
   aAdd(aFds,      { "NUMERO"        ,     TamSx3("C0_NUM")    [3]   ,     TamSx3("C0_NUM")[1]      , TamSx3("C0_NUM")[2]})
   aAdd(aFds,      { "DOCUMENTO"     ,     TamSx3("C0_DOCRES") [3]   ,  TamSx3("C0_DOCRES")[1]      , TamSx3("C0_DOCRES")[2]})
   aAdd(aFds,      { "SOLICITA"      ,     TamSx3("C0_SOLICIT")[3]   , TamSx3("C0_SOLICIT")[1]      , TamSx3("C0_SOLICIT")[2]})
   aAdd(aFds,      { "TIPO   "       ,     "C"  ,   12       , 0})
   aAdd(aFds,      { "PRODUTO"       ,     TamSx3("C0_PRODUTO")[3]   , TamSx3("C0_PRODUTO")[1]      , TamSx3("C0_PRODUTO")[2]})
   aAdd(aFds,      { "DESCRICAO"     ,     TamSx3("B1_DESC")   [3]   ,    TamSx3("B1_DESC")[1]      , TamSx3("B1_DESC")[2]})
   aAdd(aFds,      { "SALDO"         ,     TamSx3("C0_QTDPED") [3]   , TamSx3("C0_QTDPED")[1]       , TamSx3("C0_QTDPED")[2]})
   aAdd(aFds,      { "QUANT"         ,     TamSx3("C0_QUANT")  [3]   , TamSx3("C0_QUANT")[1]        , TamSx3("C0_QUANT")[2]})
   aAdd(aFds,      { "LOTE"          ,     TamSx3("C0_LOTECTL")[3]   , TamSx3("C0_LOTECTL")[1]      , TamSx3("C0_LOTECTL")[2]})
   aAdd(aFds,      { "VALIDADE"      ,     TamSx3("C0_VALIDA") [3]   , TamSx3("C0_VALIDA")[1]       , TamSx3("C0_VALIDA")[2]})
   aAdd(aFds,      { "OBS"           ,     TamSx3("C0_OBS")    [3]   , TamSx3("C0_OBS")[1]          , TamSx3("C0_OBS")[2]})
   cSUA := CriaTrab( aFds, .T. )
   Use (cSUA) Alias TRBRES New Exclusive
   DBCREATEINDEX(cSUA ,"NUMERO+PRODUTO+SOLICITA",{ || NUMERO+PRODUTO+SOLICITA })
   dbClearind()
   dbSetIndex( cSUA)
   DBGoTop()
return cSUA
static function CRESfil(x_AdmOk,cRVendedor)  // popula o browse
   local fQuery2
   CursorWait()
   fQuery2 := " SELECT SC0.C0_NUM AS NUMERO, SC0.C0_DOCRES AS DOCUMENTO, SC0.C0_SOLICIT  AS SOLICITA,"+;
   " CASE SC0.C0_TIPO  "+;
   "WHEN 'VD' THEN 'VENDEDOR' "+;
   "WHEN 'CL' THEN 'CLIENTE' "+;
   "WHEN 'PD' THEN 'PEDIDO' "+;
   "WHEN 'LB' THEN 'LIBERACAO' "+;
   "WHEN 'NF' THEN 'NOTA FISCAL' "+;
   "WHEN 'LJ' THEN 'SIGALOJA' "+;
   "END AS TIPO, "+;
   "SC0.C0_PRODUTO AS PRODUTO, SB1.B1_DESC AS DESCRICAO, SC0.C0_QTDORIG AS QUANT, SC0.C0_QUANT AS SALDO, " + ;
   "SC0.C0_LOTECTL AS LOTE, SC0.C0_VALIDA AS VALIDADE,SC0.C0_OBS AS OBS" + CRLF
   fQuery2 += " FROM "+retsqlname("SC0")+" SC0  (NOLOCK) " + CRLF
   fQuery2 += " INNER JOIN " + RetSQLName( "SB1" ) + " SB1 (NOLOCK)  ON " + CRLF
   fQuery2 += " SC0.C0_PRODUTO = SB1.B1_COD AND SC0.C0_FILIAL=SB1.B1_FILIAL " + CRLF
   //Where
   fQuery2 += " WHERE (SC0.C0_QUANT>0.00) "+ CRLF  // Reserva em Aberto.
   if !(x_AdmOk)
      fQuery2 += " AND UPPER(SC0.C0_SOLICIT) = '" + left(upper(cRVendedor),20)+ "'" +  CRLF
   endif
   fQuery2 += " AND SC0.C0_FILIAL='"+filSc0+"'"+ CRLF
   fQuery2 += " AND SC0.D_E_L_E_T_ = '' " + CRLF
   fQuery2 += " AND SB1.D_E_L_E_T_ = '' " + CRLF
   //MEMOWRITE("C:\TEMP\CRESSQL1.TXT", fQuery2)
   fQuery2:= ChangeQuery(fQuery2)
   //MEMOWRITE("C:\TEMP\CRESSQL2.TXT", fQuery2)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,fQuery2),"FQRY2",.T.,.T.)
   dbgotop()
   if eof()
      msgalert("Sem dados para exibir !","Aviso")
   endif
   incproc("Selecionando Cotações...")
   dbselectarea("TRBRES")
   zap
   dbselectarea("FQRY2")
   dbgotop()
   While !Eof()
      IF FQRY2->SALDO>0
         dbselectarea("TRBRES")
         reclock("TRBRES",.t.)
         TRBRES->NUMERO    :=FQRY2->NUMERO
         TRBRES->TIPO      :=FQRY2->TIPO
         TRBRES->DOCUMENTO :=FQRY2->DOCUMENTO
         TRBRES->PRODUTO   :=FQRY2->PRODUTO
         TRBRES->DESCRICAO :=FQRY2->DESCRICAO
         TRBRES->SALDO     :=FQRY2->SALDO
         TRBRES->QUANT     :=FQRY2->QUANT
         TRBRES->LOTE      :=FQRY2->LOTE
         TRBRES->VALIDADE  :=stod(FQRY2->VALIDADE)
         TRBRES->OBS       :=FQRY2->OBS
         TRBRES->SOLICITA  :=FQRY2->SOLICITA
         msunlock()
      EndIf
      dbselectarea("FQRY2")
      dbSkip()
   Enddo
   dbselectarea("FQRY2")
   dbclosearea()
   dbselectarea("TRBRES")
   dbgotop()
   CursorArrow()
return .t.
user function ponto
return .t.
//********************************************
static function pfizer(uacodigo)  // sincroniza tabela pfizer
   local qrypfz     :=""
   local crlf       :=chr(13)+chr(10)
   local npfzid     :=0
   local cpfzid     :=""
   local lista_ub   :=""
   local aUbProduto :={}
   local refazer    :=.f.
   local apos       :=0
   local agoraiso   :=""
   local uastatint  :=""
   local a1cgc, sm0cgc
   local filsb1     :=xfilial("SB1")
   local filsa1     :=xfilial("SA1")
   local filsus     :=xfilial("SUS")
   local filsub     :=xfilial("SUB")
   LOCAL lTESTE     :=.F. // (RETCODUSR()=='000427')   // pm
   // alert("rotina pfizer desabilitada no P27")
   //return ""
   //
   IF !EMPTY(SUA->UA_PEDINT) .Or. SUA->UA_VEND != '000163'  // 05/01/21
      // ja tem pedido Pfizer - processo pfizer encerrado, não deve haver tratamento
      return ""
   ENDIF
   // procura uacodigo
   qrypfz:="SELECT PFZ.id FROM "+basekeep+"interplayers_pedidos PFZ"+crlf
   qrypfz+=" WHERE PFZ.cotacao_erp='"+uacodigo+"'" +crlf
   qrypfz+=" AND (PFZ.deleted_at='' OR PFZ.deleted_at IS NULL) AND PFZ.alterado IS NULL"+crlf
   if lteste
      alert("Usuario Pm - Modo Teste Ativado")
      memowrite("c:\temp\pfz001.txt", qrypfz)
   endif
   TCQUERY qrypfz NEW ALIAS 'XPFZ'
   dbgotop()
   if !eof()
      npfzid:=xpfz->id
      cpfzid:=alltrim(str(npfzid))
      if lteste
         ALERT("ja existe pfizer : "+cpfzid)
      endif
   endif
   dbclosearea()
   // verifica se todos ub estao iguais na pfizer
   dbselectarea("SUB")
   dbsetorder(1)
   dbseek(filsub+uacodigo)
   do while !eof() .and. sub->ub_num=uacodigo
      if !empty(sub->ub_statint)
         dbselectarea("SB1")
         dbsetorder(1)
         dbseek(filsb1+sub->ub_produto)
         lista_ub:=lista_ub+"'"+alltrim(sb1->b1_codgtin)+"',"
         aadd(aubproduto, {sub->ub_produto, sb1->b1_codgtin, sub->ub_quant, sub->ub_vrunit})
         uastatint:="PFZ"
      endif
      dbselectarea("SUB")
      dbskip()
   enddo
   if lista_ub=="" .and. npfzid==0
      // não tem itens pfizer na cotação ATUAL
      // nem existem itens anteriores
      // nada pra fazer
      if lteste
         alert("nada pra fazer")
      endif
      return uastatint
   endif
   //--------------------
   if len(aubproduto)>0
      // ajusta a lista_ub pra usar nas queryes
      lista_ub:="("+left(lista_ub, len(lista_ub)-1)+")"
   endif
   if npfzid>0 .and. empty(lista_ub)
      // foram removidos todos itens pfizer da cotação
      refazer:=.t.
   endif
   if npfzid>0 .and. !empty(lista_ub) .and. !refazer
      // verifica se tem algum item na pfz que nao exista mais na sub
      qrypfz:="SELECT PFZ.ean FROM "+basekeep+"interplayers_pedidos_itens PFZ"+crlf
      qrypfz+=" WHERE PFZ.idpedido="+cpfzid+crlf
      qrypfz+=" AND (PFZ.deleted_at='' OR PFZ.deleted_at IS NULL)"+crlf
      qrypfz+=" AND PFZ.ean NOT IN "+lista_ub+crlf
      if lteste
         memowrite("c:\temp\pfz002.txt", qrypfz)
      endif
      TCQUERY qrypfz NEW ALIAS 'XPFZ'
      dbgotop()
      if !eof()
         alert("itens a mais em pfizer")
         refazer:=.t. // tem algum item a mais que sub
      endif
      dbclosearea()
   endif
   if npfzid>0 .and. !refazer .and. !empty(lista_ub)
      // verifica se tem algum item na sub que AINDA nao exista mais na pfz
      qrypfz:="SELECT PFZ.ean FROM "+basekeep+"interplayers_pedidos_itens PFZ"+crlf
      qrypfz+=" WHERE PFZ.idpedido="+cpfzid+crlf
      qrypfz+=" AND (PFZ.deleted_at='' OR PFZ.deleted_at IS NULL)"+crlf
      qrypfz+=" AND PFZ.ean IN "+lista_ub+crlf
      if lteste
         memowrite("c:\temp\pfz003.txt", qrypfz)
      endif
      TCQUERY qrypfz NEW ALIAS 'XPFZ'
      npfz:=0   // o count nem sempre funciona
      dbgotop()
      do while !eof()
         npfz:=npfz+1
         dbskip()
      enddo
      dbclosearea()
      if npfz<len(aubproduto)
         if lteste
            alert("itens a mais em sub : "+str(len(aubproduto))+" pfz : "+str(npfz) )
         endif
         refazer:=.t. // tem algum item a menos que sub
      endif
   endif
   if npfzid>0 .and. !refazer
      // a quantidade de itens e os codigos são iguais, verifica valores e quantidades
      qrypfz:="SELECT PFZ.ean, PFZ.quantidade, PFZ.preco FROM "+basekeep+"interplayers_pedidos_itens PFZ"+crlf
      qrypfz+=" WHERE PFZ.idpedido="+cpfzid+crlf
      qrypfz+=" AND (PFZ.deleted_at='' OR PFZ.deleted_at IS NULL)"+crlf
      if lteste
         memowrite("c:\temp\pfz004.txt", qrypfz)
      endif
      TCQUERY qrypfz NEW ALIAS 'XPFZ'
      dbgotop()
      do while !eof()
         apos:=ascan(aubproduto, {|x| x[2]==LEFT(xpfz->ean,15)})
         if (INT(aubproduto[apos][3])<>INT(xpfz->quantidade)) .or. (round(aubproduto[apos][4],3)<>round(xpfz->preco,3))
            if lteste
               alert("Qtd ou preco diferente em "+aubproduto[apos][1])
            endif
            refazer:=.t.
         endif
         dbselectarea("XPFZ")
         dbskip()
      enddo
      dbclosearea()
   endif
   //-------------------------
   if npfzid>0 .and. !refazer
      // ta tudo igual
      if lteste
         alert("tudo igual")
      endif
      return uastatint
   endif
   //-------------------------
   agoraiso:=FWTimeStamp(3)  // Formato UTC aaaa-mm-ddThh:mm:ss
   agoraiso:=strtran(agoraiso, "T"," ")  // aaaa-mm-dd hh:mm:ss
   if refazer
      qrypfz:="UPDATE "+basekeep+"interplayers_pedidos "+crlf
      qrypfz+=" SET alterado='"+agoraiso+"'"+crlf
      qrypfz+=" WHERE id="+cpfzid+crlf
      qrypfz+=" AND (deleted_at='' OR deleted_at IS NULL) AND alterado IS NULL"+crlf
      if lteste
         memowrite("c:\temp\pfz006.txt", qrypfz)
      endif
      TCSQLExec(qrypfz)
   endif
   // se chegou aqui, ou refez (apagou tudo) ou npfzid==0
   // inicia inclusao
   IF SUA->UA_PROSPECT
      a1cgc:=posicione("SUS",1,filsus+sua->ua_cliente+sua->ua_loja,"US_CGC")
   ELSE
      a1cgc:=posicione("SA1",1,filsa1+sua->ua_cliente+sua->ua_loja,"A1_CGC")
   ENDIF
   a1cgc := alltrim(a1cgc)
   sm0cgc:= alltrim(sm0->m0_cgc)
   qrypfz:="INSERT INTO "+basekeep+"interplayers_pedidos "+crlf
   qrypfz+=" (fornecedor, cnpj_cliente, cnpj_distribuidor, data,"+crlf
   qrypfz+=" data_programada, cotacao_erp, "+crlf
   qrypfz+=" created_at, updated_at)"+crlf
   qrypfz+=" VALUES"+crlf
   qrypfz+=" ('pfizer', '"+A1CGC+"', '"+SM0CGC+"', '"+agoraiso+"',"+crlf
   qrypfz+=" '"+agoraiso+"', '"+sua->ua_num+"',"+crlf
   qrypfz+=" '"+agoraiso+"', '"+agoraiso+"')"+crlf
   if lteste
      memowrite("c:\temp\pfz007.txt", qrypfz)
   endif
   TCSQLExec(qrypfz)
   // obtem id procura ua_num  and deleted_at vazio
   qrypfz:="SELECT MAX(PFZ.id) as id FROM "+basekeep+"interplayers_pedidos PFZ"+crlf
   qrypfz+=" WHERE PFZ.cotacao_erp='"+sua->ua_num+"'"+crlf
   qrypfz+=" AND (PFZ.deleted_at='' OR PFZ.deleted_at IS NULL) AND PFZ.alterado IS NULL"+crlf
   if lteste
      memowrite("c:\temp\pfz008.txt", qrypfz)
   endif
   TCQUERY qrypfz NEW ALIAS 'XPFZ'
   dbgotop()
   if eof()
      alert("Falha na inclusao da tabela Pfizer !")
      dbclosearea()
      return uastatint
   endif
   npfzid:=xpfz->id
   cpfzid:=alltrim(str(npfzid))
   dbclosearea()
   // inlui itens com novo id
   qrypfz:="INSERT INTO "+basekeep+"interplayers_pedidos_itens "+crlf
   qrypfz+=" (idpedido, ean, quantidade, preco, created_at, updated_at, recno_sb1, recno_sub)"+crlf
   qrypfz+=" SELECT "+cpfzid+", B1.B1_CODGTIN, UB.UB_QUANT, UB.UB_VLRITEM, '"+agoraiso+"','"+agoraiso+"', B1.R_E_C_N_O_, UB.R_E_C_N_O_"+crlf
   qrypfz+=" FROM PROTHEUS11_PRODUCAO.dbo.SUB010 UB"+crlf
   qrypfz+=" INNER JOIN PROTHEUS11_PRODUCAO.dbo.SB1010 B1 ON (UB_FILIAL=B1_FILIAL AND UB_PRODUTO=B1_COD AND B1.D_E_L_E_T_=' ')"+crlf
   qrypfz+=" WHERE UB.UB_NUM='"+uacodigo+"'"+crlf
   qrypfz+=" AND UB_STATINT='PFZ'"+crlf
   qrypfz+=" AND UB.D_E_L_E_T_=' '"+crlf
   if lteste
      memowrite("c:\temp\pfz009.txt", qrypfz)
   endif
   TCSQLExec(qrypfz)
   if lteste
      alert("Incluido novo pfizer : "+cpfzid)
   endif
return uastatint
//********************************************
static function BuscaBio // atualiza status de confirmadas bionexo.
   // obtem confirmacoes do bionexo.
   local ubbioconf:= ""
   Local aParamBox:= {}
   Local aRet     := {}
   Local lTodas
   local posicao  :=SUA1->UANUM
   aAdd(aParamBox,{3,"Abrangencia :",1,{"Somente "+sua1->uacodbion,"Todas da Tela"},100,"",.F.})
   If ParamBox(aParamBox,"Atualizar Confirmados",@aRet)
      lTotdas:=(aRet[1]==2)
   else
      return
   Endif
   dbselectarea("SUA1")
   if lTodas
      dbgotop()
      ProcRegua(RecCount()*2)
      do while !eof()
         IncProc()
         if !empty(SUA1->UACODBION)
            IF left(SUA1->ORIG,1)=='B'
               u_bioconf(SUA1->UACODBION, cVendeds)
            ELSEIF left(SUA1->ORIG,1)=='A'
               u_apoiocf(SUA1->UACODBION, cVendeds)
            ENDIF
         endif
         dbselectarea("SUA1")
         dbskip()
      enddo
   else
      ProcRegua(2)
      IncProc()
      if !empty(SUA1->UACODBION)
         IF left(SUA1->ORIG,1)=='B'
            u_bioconf(SUA1->UACODBION, cVendeds)
         ELSEIF left(SUA1->ORIG,1)=='A'
            u_apoiocf(SUA1->UACODBION, cVendeds)
         ENDIF
      endif
   endif
   //--------------------------------------
   // atualiza UA_BIOCONF em funcao de itens ja atendidos
   dbselectarea("SUA1")
   dbgotop()
   do while !eof()
      IncProc()
      dbselectarea("SUB")
      dbsetorder(1)  // filial+num
      dbseek(filsub+sua1->UANUM)
      ubbioconf:=""
      do while !eof() .and. sua1->uanum=sub->ub_num
         if !empty(sub->UB_CODBIO) .and. empty(sub->UB_NUMPV) .and. !empty(sub->UB_BIOCONF)
            ubbioconf:=sub->UB_BIOCONF
         endif
         dbskip()
      enddo
      dbselectarea("SUA")
      dbsetorder(1)  // filial+num
      dbseek(filsua+sua1->UANUM)
      RecLock("SUA",.f.)
      sua->ua_BIOCONF:=ubbioconf
      msunlock()
      dbselectarea("SUA1")
      dbskip()
   enddo
   //--------------------------------------
   brw1fill("A")
   dbselectarea("SUA1")
   DBSEEK(posicao)
   o1Brw1:oBrowse:Refresh(.t.)
return
//********************************************
static function abbott(uacodigo)
   //  esta função assim como os demais tratamentos do abbott NÃO FORAM DESENVOLVIDOS POR PAULO MACHADO - LEEF.
   Local cQuery     := ""
   Local cDatabaseP := ""
   Local nId        := 0
   Local lteste     := .T.
   Local nStatus    := 0
   Local cUaStatint := ""
   Local cCGC := ""
   //
   //alert("rotina abbott desabilitada no P27")
   //return ""
   If !EMPTY(SUA->UA_PEDINT) .Or. SUA->UA_VEND != '000167'
      Return ""
   EndIf
   cDatabaseP := "PROTHEUS11_PRODUCAO.dbo."
   //Procura pedido na tabela de integração
   cQuery := "SELECT id FROM " + basekeep + "fidelize_pedidos_aut WHERE cotacao_erp = '"+uacodigo+"' AND deleted_at IS NULL"
   If lteste
      alert("Usuario Pm - Modo Teste Ativado")
      memowrite("c:\temp\fidel001.txt", cQuery)
   EndIf
   TCQUERY cQuery NEW ALIAS 'XFIDEL'
   DBGoTop()
   If !Eof()
      nId := XFIDEL->id
      cUaStatint := "ABB"
      If lteste
         ALERT("ja existe abbot : "+ cValToChar(nId))
      EndIf
   EndIf
   XFIDEL->(DbCloseArea())
   If SUA->UA_PROSPECT
      cCGC:=posicione("SUS",1,filsus+sua->ua_cliente+sua->ua_loja,"US_CGC")
   Else
      cCGC:=posicione("SA1",1,filsa1+sua->ua_cliente+sua->ua_loja,"A1_CGC")
   EndIf
   If nId == 0
      cQuery := "INSERT INTO "+ basekeep+"fidelize_pedidos_aut (filial_erp, client_identification, wholesaler, client_code, status, cotacao_erp, created_at, updated_at) "
      cQuery += "VALUES('"+xFilial('SUA')+"','"+cCGC+"', '07752236000123', '"+uacodigo+"', 'New', '"+uacodigo+"', GETDATE(), GETDATE())"
      nStatus := TcSQLExec(cQuery)
      If (nStatus < 0)
         Alert("TCSQLError() " + TCSQLError())
      Endif
      //Busca novo Id
      cQuery := "SELECT MAX(id) AS ID FROM "+ basekeep +"fidelize_pedidos_aut"
      TCQUERY cQuery NEW ALIAS 'XMAX'
      nId = XMAX->ID
      XMAX->(DbCloseArea())
      //
      //Insere Itens
      cQuery := "INSERT INTO "+ basekeep +"fidelize_pedidos_itens_aut (grouped_order_id, ean, ordered_quantity, unit_net_price, total_value, created_at, updated_at, response_quantity) "
      cQuery += " SELECT "+cValToChar(nId)+", B1.B1_CODGTIN, UB.UB_QUANT, UB.UB_VRUNIT, UB.UB_VLRITEM, GETDATE(), GETDATE(),  UB.UB_QUANT"  // corrigido por machado 28/10/21
      cQuery += " FROM "+cDatabaseP+"SUB010 UB"
      cQuery += " JOIN "+cDatabaseP+"SB1010 B1 ON (UB_FILIAL=B1_FILIAL AND UB_PRODUTO=B1_COD AND B1.D_E_L_E_T_=' ')"
      cQuery += " WHERE UB.UB_NUM='"+uacodigo+"' AND UB.D_E_L_E_T_=' '"
      nStatus := TcSQLExec(cQuery)
      If (nStatus < 0)
         Alert("TCSQLError() " + TCSQLError())
      Endif
      cUaStatint := "ABB"
      alert("INCLUIU ABBOT")
   EndIf
Return cUaStatint
