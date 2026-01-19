//{HT} ================================================================================
//{HT} 000021 = User Function TM070GRV()
//{HT} 000104 = USER FUNCTION TM200FIM
//{HT} 000119 = user function infcte(pFilDoc, pDocto, pSerie)
//{HT} 000237 = static function locprw
//{HT} 000242 = static function cargada4
//{HT} 000252 = static function cargada3(pl)
//{HT} 000279 = static function cargNF1
//{HT} 000315 = static function grvcte(pLote)
//{HT} 000547 = Static Function PrepCanc(pViagem)
//{HT} 000594 = Static Function buscacte(pCte)
//{HT} 000710 = User Function TM070ECP()
//{HT} 000727 = User Function TMODOSAID()
//{HT} 000758 = User Function TM070BUT()
//{HT} 000775 = STATIC FUNCTION TOT070()
//{HT} 000807 = user function TMA050CPO
//{HT} ================================================================================
#INCLUDE "protheus.ch"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#DEFINE  ENTER CHR(13)+CHR(10)
User Function TM070GRV()
   //=====================================================// •
   //NOMEAR: PE_TM0~2.PRW
   //NOMEFU: TM070GRV()
   //INICIO: 24/07/08
   //APL001: Grava Titulo a Pagar,Integracao com o Financairo
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   // Data Emissao -DG_EMISSAO
   // Vencimento -DG_EMISSAO
   // Valor -DG_CUSTO1
   // Prefixo -TMS
   // Numero do documento -DG_DOC
   // Natureza = 21101
   //
   // Regra para buscar fornecedor + loja ( pega-se o conteúdo dos campos DG_FILORI + DG_VIAGEM ( índice 1 ) ,
   // Posiciona-se na tabela DUP ( índice 1 ) , pega o campo DUP_CODMOT ,
   // Vai na tabela DA4 ( índice 1 ) , e lá pega-se os campos DA4_FORNEC + DA4_LOJA. )
   //
   u_ponto("TM070GRV")
   DbSelectarea("SDG")
   if Inclui
      aLetras := {"1","2","3","4","5","6","7","8","9","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","Y","X","Z"}
      nCont := 0
      cDoc  := SDG->DG_DOC
      DbSelectarea("SDG")
      DbSetOrder(1)
      DbSeek( xFilial("SDG") + cDoc  )
      do While !eof() .And. cDoc == SDG->DG_DOC
         If SDG->DG_SITUAC== '1'   /// se o campo for caracter tem q colocar '1'
            nCont += 1
            DbSelectarea("DUP")
            DbSetOrder(1)
            DbSeek( xFilial("DUP") + SDG->DG_FILORI + SDG->DG_VIAGEM  )
            DbSelectarea("DA4")
            DbSetOrder(1)
            DbSeek( xFilial("DA4") + DUP->DUP_CODMOT )
            cFornece := DA4->DA4_FORNEC
            cLoja    := DA4->DA4_LOJA
            cNomeFor := Posicione("SA2",1, xFilial("SA2") + cFornece + cLoja  , "A2_NREDUZ" )
            // evita chave duplicada - machado 16/08/12
            dbselectarea("SE2")
            dbsetorder(1)  // FILIAL+PREFIXO+NUM+PARCELA+TIPO+FORNECEDOR
            DBSEEK(xFilial("SE2")+"TMS"+SDG->DG_DOC+aLetras[nCont]+" NF "+cFornece)
            if found()
               loop
            endif
            aGrvSe2 :={ { "E2_FILIAL"  , xFilial("SE2")  , Nil },;
            { "E2_PREFIXO" , "TMS"           , Nil },;
            { "E2_NUM"  , SDG->DG_DOC     , Nil },;
            { "E2_PARCELA" , aLetras[nCont]  , Nil },;
            { "E2_TIPO"  , "NF "       , Nil },;
            { "E2_NATUREZ" , "21101"        , Nil },;
            { "E2_FORNECE" , cFornece        , Nil },;
            { "E2_LOJA"    , cLoja       , Nil },;
            { "E2_NOMFOR" , cNomeFor        , Nil },;
            { "E2_EMISSAO" , SDG->DG_EMISSAO , Nil },;
            { "E2_VENCTO" , SDG->DG_EMISSAO , Nil },;
            { "E2_VALOR"   , SDG->DG_CUSTO1  , Nil },;
            { "E2_HIST"    , "TMS"           , Nil } }
            lMsErroAuto := .f.
            //Grava no Contas a Pagar
            msExecAuto({|x,y|FINA050(x,y)},aGrvSe2,3)
            If lMsErroAuto
               MostraErro()
               lVolta      := .t.
               lMsErroAuto := .f.
            EndIf
         EndIf
         DbSelectArea("SDG")
         DbSkip()
      EndDo
   else
      If SDG->DG_SITUAC== '1'
         alert("SOLICITE A EXCLUSÃO DO FINANCEIRO !")
      endif
   endif
Return
//======================================================================
USER FUNCTION TM200FIM
   Local cFilDoc  := PARAMIXB[1]
   Local cDocto   := PARAMIXB[2]
   Local cSerie   := PARAMIXB[3]
   LOCAL TM200AREA:= GETAREA()
   u_ponto("TM200FIM")
   IF cSerie=='0  '
      if sf2->f2_tipo<>'C'  // 09/08/16 para complemento de CTe não pode ter personalização-machado/hermes
         u_infcte(cFilDoc,cDocto,cSerie)  // viagem do ct-e
      endif
   endif
   RESTAREA(TM200AREA)
RETURN
//**************************************************************************************
user function infcte(pFilDoc, pDocto, pSerie)
   //=====================================================//
   //NOMEAR: PE_TR070.PRW
   //NOMEFU: INFCTE()
   //INICIO: 01/05/12
   //APL001: Grava viagem e atribui placa e motorista ao CT-e
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001: HALYSON 03/07/12
   //=====================================================//
   Private cCodMot   := Space(6)
   Private cCpfMot   := Space(14)
   Private cLote     := Space(6)
   Private cNomMot   := Space(40)
   Private cNumero   := pDocto
   Private cPlaca1   := Space(8)
   Private cPlaca2   := Space(8)
   Private cPlaca3   := Space(8)
   Private cRena1    := Space(10)
   Private cRena2    := Space(10)
   Private cRena3    := Space(10)
   Private cSerie    := pSerie
   Private cUf1      := Space(2)
   Private cUf2      := Space(2)
   Private cUf3      := Space(2)
   Private cNF1      := Space(8)
   Private cSerie1   := Space(3)
   Private cXML1     := Space(44)
   Private cNF2      := Space(8)
   Private cSerie2   := Space(3)
   Private cXML2     := Space(44)
   Private cNF3      := Space(8)
   Private cSerie3   := Space(3)
   Private cXML3     := Space(44)
   Private cPrazo    := DATE()
   Private cLimpVi   := Space(10)
   Private cLimpLot  := Space(10)
   Private lote      := Space(6)
   Private horaemi   := Space(12)
   Private dataemi   := Space(12)
   Private cFilDoc := pFilDoc
   Private aNotas    :={}
   Private cNomUsr   := UsrRetName(RetCodUsr())
   if pDocto==NIL    // assume valores default
      cNumero :=space(9)
      cFilDoc :="01"
      cSerie :="0  "
   endif
   SetPrvt("oDlg1","oSay1","oSay2","oSay3","oSay4","oSay5","oSay6","oSay7","oSay8","oSay9","oSay10","oSay11","oSay12","oSay13")
   SetPrvt("oSay14","oSay15","oSay16","oSay17","oSay18","oSay19","oSay20")
   SetPrvt("oGet1","oGet2","oGet3","oGet4","oGet5","oGet6","oGet7","oGet8","oGet9","oGet10","oGet11","oGet12","oGet13","oGet14")
   SetPrvt("oGet15","oGet16","oGet17","oGet18","oGet19","oGet20","oGet21","oGet22","oGet23","oGet24","oGet25","oGet26","oGet27")
   SetPrvt("oBtn2","oBtn3","oBtn4","oGrp1","oGrp2","oGrp3")
   oDlg1      := MSDialog():New( 139,440,490,1150,"Complemento de CT-e",,,.F.,,,,,,.T.,,,.T. )  //MONTA A TELA
   oGrp1      := TGroup():New( 012,178,113,353,"Notas Fiscais",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oGrp2      := TGroup():New( 130,178,165,353,"Prepara Cancelamento",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oGrp3      := TGroup():New( 040,004,142,170,"Veiculo / Motorista",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   //oSay1      := TSay():New( 008,008,{||"Lote"}   ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2      := TSay():New( 012,008,{||"Numero"}   ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay3      := TSay():New( 012,116,{||"Serie"}    ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay4      := TSay():New( 104,008,{||"Motorista"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
   oSay5      := TSay():New( 128,008,{||"CPF"}      ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,024,008)
   oSay6      := TSay():New( 048,008,{||"Placas"}   ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay7      := TSay():New( 048,072,{||"Renavam"}  ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay8      := TSay():New( 048,140,{||"UF"}       ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,020,008)
   oSay9      := TSay():New( 024,180,{||"1 - NF"}   ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay10     := TSay():New( 024,298,{||"Serie"}    ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay11     := TSay():New( 037,182,{||"Chave"}    ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay12     := TSay():New( 055,180,{||"2 - NF"}   ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay13     := TSay():New( 055,298,{||"Serie"}    ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay14     := TSay():New( 068,182,{||"Chave"}    ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay15     := TSay():New( 086,180,{||"3 - NF"}   ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay16     := TSay():New( 086,298,{||"Serie"}    ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay17     := TSay():New( 099,182,{||"Chave"}    ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay18     := TSay():New( 118,184,{||"Prazo de Entrega"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,050,008)
   oSay19     := TSay():New( 139,184,{||"Viagem"}   ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,050,008)
   oSay20     := TSay():New( 151,184,{||"Lote"}     ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,050,008)
   oGet2      := TGet():New( 012,038,{|u| If(PCount()>0,cNumero:=u,cNumero)}  ,oDlg1,060,008,'@!',{||if(empty(pDocto),buscacte(cNumero),NIL)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"" ,"cNumero",,)
   oGet3      := TGet():New( 012,140,{|u| If(PCount()>0,cSerie:=u,cSerie)}    ,oDlg1,020,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cSerie",,)
   oGet7      := TGet():New( 060,008,{|u| If(PCount()>0,cPlaca1:=u,cPlaca1)}  ,oDlg1,048,008,'@!',{||cargada3(1)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"DA3","cPlaca1",,)
   oGet8      := TGet():New( 060,072,{|u| If(PCount()>0,cRena1:=u,cRena1)}    ,oDlg1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cRena1",,)
   oGet9      := TGet():New( 060,140,{|u| If(PCount()>0,cUf1:=u,cUf1)}        ,oDlg1,020,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cUf1",,)
   oGet10     := TGet():New( 072,008,{|u| If(PCount()>0,cPlaca2:=u,cPlaca2)}  ,oDlg1,048,008,'@!',{||cargada3(2)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"DA3","cPlaca2",,)
   oGet11     := TGet():New( 072,072,{|u| If(PCount()>0,cRena2:=u,cRena2)}    ,oDlg1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cRena2",,)
   oGet12     := TGet():New( 072,140,{|u| If(PCount()>0,cUf2:=u,cUf2)}        ,oDlg1,020,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cUf2",,)
   oGet13     := TGet():New( 084,008,{|u| If(PCount()>0,cPlaca3:=u,cPlaca3)}  ,oDlg1,048,008,'@!',{||cargada3(3)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"DA3","cPlaca3",,)
   oGet14     := TGet():New( 084,072,{|u| If(PCount()>0,cRena3:=u,cRena3)}    ,oDlg1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cRena3",,)
   oGet15     := TGet():New( 084,140,{|u| If(PCount()>0,cUf3:=u,cUf3)}        ,oDlg1,020,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cUf3",,)
   oGet4      := TGet():New( 104,040,{|u| If(PCount()>0,cCodMot:=u,cCodMot)}  ,oDlg1,036,008,'@!',{||cargada4()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"DA4","cCodMot",,)
   oGet5      := TGet():New( 116,040,{|u| If(PCount()>0,cNomMot:=u,cNomMot)}  ,oDlg1,120,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cNomMot",,)
   oGet6      := TGet():New( 128,040,{|u| If(PCount()>0,cCpfMot:=u,cCpfMot)}  ,oDlg1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cCpfMot",,)
   oGet16     := TGet():New( 024,200,{|u| If(PCount()>0,cNF1:=u,cNF1)}        ,oDlg1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cNF1",,)
   oGet17     := TGet():New( 024,314,{|u| If(PCount()>0,cSerie1:=u,cSerie1)}  ,oDlg1,020,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cSerie1",,)
   oGet18     := TGet():New( 037,200,{|u| If(PCount()>0,cXML1:=u,cXML1)}      ,oDlg1,145,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"" ,"cXML1",,)
   oGet19     := TGet():New( 055,200,{|u| If(PCount()>0,cNF2:=u,cNF2)}        ,oDlg1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cNF2",,)
   oGet20     := TGet():New( 055,314,{|u| If(PCount()>0,cSerie2:=u,cSerie2)}  ,oDlg1,020,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cSerie2",,)
   oGet21     := TGet():New( 068,200,{|u| If(PCount()>0,cXML2:=u,cXML2)}      ,oDlg1,145,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"" ,"cXML2",,)
   oGet22     := TGet():New( 086,200,{|u| If(PCount()>0,cNF3:=u,cNF3)}        ,oDlg1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cNF3",,)
   oGet23     := TGet():New( 086,314,{|u| If(PCount()>0,cSerie3:=u,cSerie3)}  ,oDlg1,020,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cSerie3",,)
   oGet24     := TGet():New( 099,200,{|u| If(PCount()>0,cXML3:=u,cXML3)}      ,oDlg1,145,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"" ,"cXML3",,)
   oGet25     := TGet():New( 118,228,{|u| If(PCount()>0,cPrazo:=u,cPrazo)}    ,oDlg1,050,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"" ,"cPrazo",,)
   oGet26     := TGet():New( 139,205,{|u| If(PCount()>0,cLimpVi:=u,cLimpVi)}  ,oDlg1,050,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cLimpVi",,)
   oGet27     := TGet():New( 151,205,{|u| If(PCount()>0,cLimpLot:=u,cLimpLot)},oDlg1,050,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cLimpLot",,)
   oBtn1      := TButton():New( 148,008,"Grava"  ,oDlg1,{||GrvCte(lote)},037,012,,,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 148,064,"Preview",oDlg1,{||locprw()}    ,037,012,,,,.T.,,"",,,,.F. )
   oBtn3      := TButton():New( 148,120,"Sai"    ,oDlg1,{||oDlg1:End()} ,037,012,,,,.T.,,"",,,,.F. )
   if empty(pDocto)
      oBtn4      := TButton():New( 148,270,"Prepara Cancelamento"  ,oDlg1,{||PrepCanc(cLimpVi)} ,060,012,,,,.T.,,"",,,,.F. )
   endif
   if pDocto<>NIL
      cargnf1()
   endif
   oDlg1:Activate(,,,.T.)
return
//********************************************************
static function locprw
   u_PrwCte()
   oDlg1:End()
return
//********************************************************
static function cargada4
   IF DA4->DA4_BLQMOT='1'
      CCODMOT:=SPACE(6)
      ALERT("MOTORISTA BLOQUEADO !")
      RETURN
   ENDIF
   cNomMot:=da4->da4_nome
   cCpfMot:=Da4->da4_cgc
return .t.
//*******************************************************
static function cargada3(pl)
   if pl==1
      if cPlaca1<>da3->da3_cod
         alert('Placa inválida !')
         return .f.
      endif
      cRena1 :=da3->da3_renava
      cUf1   :=da3->da3_estpla
   endif
   if pl==2 .and. !empty(cPlaca2)
      if cPlaca2<>da3->da3_cod
         alert('Placa inválida !')
         return .f.
      endif
      cRena2 :=da3->da3_renava
      cUf2   :=da3->da3_estpla
   endif
   if pl==3 .and. !empty(cPlaca3)
      if cPlaca3<>da3->da3_cod
         alert('Placa inválida !')
         return .f.
      endif
      cRena3 :=da3->da3_renava
      cUf3   :=da3->da3_estpla
   endif
return .t.
//********************************************************
static function cargNF1
   //busca viagem,lote,prazo de entrega,hora e data de emissão
   DBSELECTAREA("DT6")
   DBSETORDER(1)
   DBSEEK(xFilial("DT6")+xFilial("DT6")+cNumero+cSerie)
   viagem :=DT6->DT6_NUMVGA
   lote  :=DT6->DT6_LOTNFC
   cLimpVi :=viagem
   cLimpLot :=lote
   cQuery:="SELECT * FROM DTC010 WHERE D_E_L_E_T_=' ' AND DTC_LOTNFC='"+lote+"'"
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW2",.T.,.T.)
   dbgotop()
   DBSELECTAREA("TW2")
   DO WHILE !EOF()
      aadd(aNotas,{tw2->dtc_filial, TW2->DTC_NUMNFC,TW2->DTC_SERNFC,tw2->dtc_clirem, tw2->dtc_lojrem, TW2->DTC_NFEID})
      DBSKIP()
   ENDDO
   cNF1  :=aNotas[1,2]
   cSerie1 :=aNotas[1,3]
   cXML1  :=aNotas[1,6]
   if len(aNotas)>1
      cNF2  :=aNotas[2,2]
      cSerie2 :=aNotas[2,3]
      cXML2  :=aNotas[2,6]
   endif
   if len(aNotas)>2
      cNF3  :=aNotas[3,2]
      cSerie3 :=aNotas[3,3]
      cXML3  :=aNotas[3,6]
   endif
   DBSELECTAREA("TW2")
   DBCLOSEAREA()
   DBSELECTAREA("DT6")
return .t.
//**************************************************************************
static function grvcte(pLote)
   Local i := 0
   //=====================================================//
   //NOMEAR:
   //NOMEFU: GRVCTE()
   //INICIO:
   //APL001: GRAVA DADOS COMPLEMENTARES DO CTE
   //ATUA01: HALYSON 03/07/12
   //=====================================================//
   //valida se o cte já foi enviado para a receita
   cQuery:="SELECT STATUS AS SPED_STATUS, AMBIENTE FROM SPED050 WHERE NFE_ID='0  "+cNumero+"'"
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
   dbgotop()
   DBSELECTAREA("TW1")
   IF (TW1->SPED_STATUS=6) .AND. TW1->AMBIENTE=1
      ALERT("CTE JÁ FOI ENVIADO PARA RECEITA, NÃO PODE SER ALTERADO!")
      DBSELECTAREA("TW1")
      DBCLOSEAREA()
      Return
   endif
   DBSELECTAREA("TW1")
   DBCLOSEAREA()
   if empty(cPlaca1) .or. empty(cCodMot)
      alert("Informe pelo menos uma placa e o motorista")
      return .t.
   ENDIF
   cXML1:=alltrim(cXml1)
   cXML2:=alltrim(cXml2)
   cXML3:=alltrim(cXml3)
   if (!empty(cXml1) .and. len(cXml1)<>44) .or. (!empty(cXml2) .and. len(cXml2)<>44) .or. (!empty(cXml3) .and. len(cXml3)<>44)
      alert("Tamanho das chaves das notas inadequado")
      cXml1:=space(44)
      cXml2:=space(44)
      cXml3:=space(44)
      return .t.
   ENDIF
   // popsiciona do DT6 e Grava prazo de entrega
   dbselectarea("DT6")
   dbsetorder(1)  //  filial+fildoc+doc+serie
   dbseek(xfilial("DT6")+cFilDoc+cNumero+cSerie)
   IF !FOUND()
      ALERT("NAO LOCALIZOU DT6")
      RETURN
   ENDIF
   //GRAVA PRAZO DE ENTREGA
   IF EMPTY(cPrazo) .or. (cPrazo<DT6->DT6_DATEMI)
      Alert("O Prazo de entrega deve ser preenchido !")
      RETURN
   ELSE
      reclock("DT6",.F.)
      DT6->DT6_PRZENT:=cPrazo
      msunlock()
   ENDIF
   //if empty(dt6->dt6_docseg)
	//   reclock("DT6",.F.)
	//   dt6->dt6_docseg:='999999999'  AQUI NAO PRECISA MAIS 24/11/17 15:05
	//   msunlock()
	//endif   
   
   cLote  :=dt6->dt6_lotnfc
   cViagem :=dt6->dt6_numvga
   // VERIFICA SE JÁ GRAVOU VIAGEM (HIPOTESE DE CORREÇÃO DE DADOS)
   jatem  :=!empty(cViagem)
   //GRAVA CHAVE DA NOTAS
   DBSELECTAREA("DTC")
   DBSETORDER(2)
   for i:=1 to len(aNotas)
      DBSEEK(xFilial("DTC")+aNotas[i][2]+anotas[i][3]+anotas[i][4])
      if found()
         reclock("DTC",.F.)
         DTC->DTC_NFEID:=if(i==1,cXML1,if(i==2,cXml2,cXml3))
         msunlock()
      ENDIF
   next
   dbselectarea("DA3")
   dbsetorder(1)
   dbseek(xFilial("DA3")+cPlaca1)
   NOSSOVEI:=FOUND()
   dbselectarea("DTQ")



	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  FABIANO PEREIRA - 24/04/2018                       ³
	//³  AJUSTE PARA IDENTIFICAR SE UTILIZA ROTA ESPECIFICA ³
	//³  EX.: TRANSPORTE PARA SANTA CATARINA                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lProcessa 	:=	.T.
	aSA1Dados 	:= GetAdvFVal('SA1', {'A1_NOME', 'A1_EST'}, xFilial('SA1') + DT6->DT6_CLIDES + DT6->DT6_LOJDES, 1, {'', ''})
	cNomeDest 	:= aSA1Dados[01]
	cEstDest		:=	aSA1Dados[02]
					
	
	IIF(!ExisteSX6('MA_ROTAESP'), CriarSX6('MA_ROTAESP', 'C','Rota(s) Especifica(s) - PE_TR070.PRW',  "{{'SC','000006'}}"), )
	aRotaEsp :=	&(GetMv('MA_ROTAESP'))
	nPosRota	:= Ascan(aRotaEsp, {|X| AllTrim(X[01]) == AllTrim(cEstDest) })
	

	If cEstDest != AllTrim(GetMv('MV_ESTADO')) .And. nPosRota > 0
	                             
		cRotaEsp	:=	aRotaEsp[nPosRota][02]
		cNomeRota:=	Posicione('DA8', 1, xFilial('DA8') + cRotaEsp, 'DA8_DESC')

		cNomeEst	:=	Posicione('SX5', 1, xFilial('SX5') +'12'+ cEstDest, 'X5_DESCRI')
		
		If MsgYesNo('DESTINATARIO: '+AllTrim(DT6->DT6_CLIDES)+' \ '+AllTrim(DT6->DT6_LOJDES)+' - '+AllTrim(cNomeDest)+ENTER+;
						'ESTADO: '+cEstDest+' - '+AllTrim(cNomeEst)+ENTER+ENTER+;
						'DESEJA UTILIZAR ROTA ESPECIFICA: '+cRotaEsp+' - '+AllTrim(cNomeRota)+' ???')

			cRota := cRotaEsp
		Else
			cRota	 := '000001'
		EndIf

   Else
	   cRota	 := '000001'
	EndIf




   IF EMPTY(CVIAGEM)
      // cria viagem em dtq
      cViagem:=GetSX8Num("DTQ","DTQ_VIAGEM")
      reclock("DTQ",.t.)
      dtq->dtq_filori:='01'
      dtq->dtq_viagem:=cViagem
      dtq->dtq_tipvia:='1'
      dtq->dtq_rota  :=	cRota	//'000001'
      dtq->dtq_datger:=date()
      dtq->dtq_horger:=STRTRAN(time(),':','')
      dtq->dtq_sertms:='2'   // servico 1=coleta 2=transporte 3=entrega
      dtq->dtq_tiptra:='1'       // tipo de transportwe 1=rodoviario
      dtq->dtq_filatu:='01'
      dtq->dtq_fildes:='01'
      IF NOSSOVEI
         dtq->dtq_status:='1'   // 1=aberto, 2=trnasito 3=encerrada, 4=chegada, 5=fechada, 9=cancelada
      ELSE
         dtq->dtq_status:='4'   // 1=aberto, 2=trnasito 3=encerrada, 4=chegada, 5=fechada, 9=cancelada
      ENDIF
      dtq->dtq_ctr :=cNumero
      msunlock()
      ConfirmSx8()
      // obtem numero do lote e já aproveita pra gravar a viagem
      dbselectarea("DT6")
      dbsetorder(1)  //  filial+fildoc+doc+serie
      dbseek(xfilial("DT6")+cFilDoc+cNumero+cSerie)
      cLote:=dt6->dt6_lotnfc
      reclock("DT6",.f.)
      dt6->dt6_numvga:=cViagem
      msunlock()
      // informa viagem no lote
      dbselectarea("DTP")
      dbsetorder(1)  // filial+lotnfc
      dbseek(xfilial("DTP")+cLote)
      reclock("DTP",.f.)
      dtp->dtp_viagem:=cViagem
      msunlock()
      // posiciona nos documetnos transportados
      dbselectarea("DTC")
      dbsetorder(1)    // filial+filori+lotnfc+.....
      dbseek(xfilial("DTC")+'01'+cLote)
      // cria movimento da viagem
      dbselectarea("DUD")
      dbsetorder(1) // filial+fildoc+doc+serie
      dbseek(xFilial("DUD")+cFilDOc+dt6->dt6_doc+dt6->dt6_serie)
      if found()
         reclock("DUD",.f.)
      else
         reclock("DUD",.t.)
      endif
      dud->dud_filori:='01'
      dud->dud_fildoc:=cFilDoc
      dud->dud_doc   :=dt6->dt6_doc
      dud->dud_serie :=dt6->dt6_serie
      IF NOSSOVEI
         dud->dud_viagem:=cViagem    // impede o estorno do calculo, MAS SE NAO COLOCAR, NAO AMARRA A VIAGEM AO DOCUMENTO
      ENDIF
      dud->dud_sertms:=dtq->dtq_sertms
      dud->dud_tiptra:=dtq->dtq_tiptra
      dud->dud_cdrdes:=DTC->DTC_CDRDES // '110100' codigo da regiao de destino
      dud->dud_fildca:='01'
      dud->dud_sequen:='001'
      dud->dud_gerrom:='1'             // geracao de romaneio 1=sim 2=nao
      dud->dud_servic:=DTC->DTC_SERVIC // '021' codigo no servicos x tarefas
      dud->dud_cdrcal:=DTC->DTC_CDRCAL // '110100' codigo da regiao de calculo
      dud->dud_status:='3'             // 1=aberto 2=transito 3=carregado 4=encerrado 9=cancelado
      dud->dud_strota:='3'
      dud->dud_endere:='0'         // enderecamento 0=nao 1=aberto 2=encerrado
      dud->dud_doctrf:='2'             // doc transferido 1=sim 2=nao
      dud->dud_filatu:='01'
      dud->dud_cepent:='96180000'  // cep de entrega do documento
      msunlock()
   ELSE
      ALERT("A Viagem já existe, os dados serão atualizados!")
      jatem:=.t.
   ENDIF
   // posiciona fornecedores
   dbselectarea("SA2")
   dbsetorder(1)
   dbseek(xFilial("SA2")+"T00008") // -> cadastro da CLW
   // associa veiculos a viagem
   dbselectarea("DTR")
   DBSETORDER(1)  // FILIAL+FILORI+VIAGEM
   DBSEEK("  "+"01"+cViagem)
   reclock("DTR",!FOUND())
   dtr->dtr_filori:='01'
   dtr->dtr_viagem:=cViagem
   dtr->dtr_item :='01'
   dtr->dtr_codvei:=cPlaca1
   dtr->dtr_codrb1:=cPlaca2
   dtr->dtr_codrb2:=cPlaca3
   dtr->dtr_qtdeix:=3   // nao é usado no xml
   dtr->dtr_creadi:='T00008' // credor do adiantamento (sempre nós)
   dtr->dtr_lojcre:='01'
   dtr->dtr_NomCre:=sa2->a2_nome
   dtr->dtr_frecal:='2'  //  frete calculado ? 1=sim 2=nao
   dtr->dtr_rebtrf:='2'  // reboque transferido 1=sim 2 =nao
   dtr->dtr_codfor:='T00008'
   dtr->dtr_lojfor:='01'
   dtr->dtr_calrb1:='2'  //  frete calculado ? 1=sim 2=nao
   dtr->dtr_calrb2:='2'  //  frete calculado ? 1=sim 2=nao
   dtr->dtr_qteixv:=3
   // associa motoristas
   dbselectarea("DUP")
   DBSETORDER(1)  // FILIAL+FILORI+VIAGEM
   DBSEEK(xFilial("DUP")+"01"+cViagem)
   reclock("DUP",!FOUND())
   dup->dup_filori:='01'
   dup->dup_viagem:=cViagem
   dup->dup_itedtr:='01'
   dup->dup_codvei:=cPlaca1
   dup->dup_codmot:=cCodMot
   msunlock()
   if NOSSOVEI .and. !jatem
      // prepara os apontamentos - só para veiculos da casa
      pFilori:='01'
      cHora:=u_pmsonum(time())
      dbselectarea("DTW")
      reclock("DTW",.t.)
      dtw->dtw_filori:=pFilori
      dtw->dtw_viagem:=cViagem
      dtw->dtw_sequen:="000001"
      dtw->dtw_tipope:="1"
      dtw->dtw_datpre:=dDatabase
      dtw->dtw_horpre:=cHora
      dtw->dtw_servic:="021"
      dtw->dtw_tarefa:="021"
      dtw->dtw_ativid:="049"
      dtw->dtw_sertms:="2"
      dtw->dtw_tiptra:="1"
      dtw->dtw_filati:="01"
      dtw->dtw_status:="1"
      dtw->dtw_filatu:="01"
      dtw->dtw_catope:="1"
      msunlock()
      reclock("DTW",.t.)
      dtw->dtw_filori:=pFilori
      dtw->dtw_viagem:=cViagem
      dtw->dtw_sequen:="000002"
      dtw->dtw_tipope:="1"
      dtw->dtw_datpre:=dDatabase
      dtw->dtw_horpre:=cHora
      dtw->dtw_servic:="021"
      dtw->dtw_tarefa:="021"
      dtw->dtw_ativid:="050"
      dtw->dtw_sertms:="2"
      dtw->dtw_tiptra:="1"
      dtw->dtw_filati:="01"
      dtw->dtw_status:="1"
      dtw->dtw_filatu:="01"
      dtw->dtw_catope:="1"
      msunlock()
   endif
   

   
   
   DBSELECTAREA("DT6")
   DBSETORDER(1)
   DBSEEK(xFilial("DT6")+xFilial("DT6")+cNumero+cSerie)
   alert("DADOS GRAVADOS!")
return
//*****************************************************************
Static Function PrepCanc(pViagem)
   //=====================================================//
   //NOMEAR:
   //NOMEFU: PREPCANC()
   //INICIO: 28/06/12  Halyson
   //APL001: LIMPA A VIAGEM NO DUD PARA PODER SER CANCELADO O CTE
   //=====================================================//

   Local cListUsers := GetMV("MV_LUSERS") // Usuarios na data 29/06/2022 -> "Matheus/Machado/Elton/Claudio/Paulo/Gilsiana/Martiele/Administrador/Silvio/Junior/bruna1"

   horaemi:= stuff(horaemi,3,0,":")
   horaAtu:= TIME()
   dataAtu:= DATE()
   if alltrim(cNomUsr)$cListUsers
      alert("Acesso Autorizado : "+ cNomUsr)
   else
      alert(cNomUsr)
      alert("Quem Pode Cancelar : " + cListUsers)
      Return .f.
   endif
   //valida se o cte já tem acerto - halyson 13/07/2012
   cQuery:="SELECT DTQ_ACERTO FROM DTQ010 WHERE DTQ_VIAGEM='"+cLimpVi+"' AND D_E_L_E_T_=' '"
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
   dbgotop()
   DBSELECTAREA("TW1")
   IF !empty(TW1->DTQ_ACERTO)
      ALERT("CTE JÁ TEM ACERTO, FAVOR VERIFICAR!")
      DBSELECTAREA("TW1")
      DBCLOSEAREA()
      Return
   endif
   DBSELECTAREA("TW1")
   DBCLOSEAREA()
   //VALIDA SE JÁ PASSOU 168H APÓS EMISSÃO
   IF ((dtos(dataAtu)+horaAtu)>(dtos(dataemi+7)+horaemi+":00") )
      ALERT("CTE tem mais de 7 dias")
   ELSE
      DBSELECTAREA("DUD")
      DBSETORDER(1)
      DBSEEK(xFilial("DUD")+"01"+cNumero+cSerie+"01"+pViagem)
      IF FOUND()
         reclock("DUD",.F.)
         DUD->DUD_VIAGEM:=" "
         msUnlock()
      ENDIF
//      DBSELECTAREA("DT6")
//      DBSETORDER(1)
//      DBSEEK(xFilial("DT6")+"01"+cNumero+cSerie)
//      IF FOUND()          AQUI 24/11/17 NAO PRECISA MAIS
//         reclock("DT6",.F.)
//         DT6->DT6_DOCSEG:=""
//         msUnlock()
//      ENDIF
      Alert("CTE liberado para cancelamento!")
   ENDIF
RETURN
//********************************************************
Static Function buscacte(pCte)
   //=====================================================//
   //NOMEAR:
   //NOMEFU: BUSCACTE()
   //INICIO: 28/06/12  Halyson
   //APL001: Busca dados do cte e polula campos
   //=====================================================//
   IF EMPTY(pCte)
      ALERT("Digite o numero do CTE!")
      return
   endif
   //limpa os campos
   aNotas     := {}
   cCodMot    := Space(6)
   cCpfMot    := Space(14)
   cLote      := Space(6)
   cNomMot    := Space(40)
   cPlaca1    := Space(8)
   cPlaca2    := Space(8)
   cPlaca3    := Space(8)
   cRena1     := Space(10)
   cRena2     := Space(10)
   cRena3     := Space(10)
   cSerie     := "0  "
   cUf1       := Space(2)
   cUf2       := Space(2)
   cUf3       := Space(2)
   cNF1       := Space(8)
   cSerie1    := Space(3)
   cXML1      := Space(44)
   cNF2       := Space(8)
   cSerie2    := Space(3)
   cXML2      := Space(44)
   cNF3       := Space(8)
   cSerie3    := Space(3)
   cXML3      := Space(44)
   cPrazo     := DATE()
   cLimpVi    := Space(10)
   cLimpLot   := Space(10)
   lote       := Space(6)
   horaemi    := Space(12)
   dataemi    := Space(12)
   pcte:=padl(alltrim(pcte),9,"0")
   cNumero:=pcte
   //busca viagem,lote,prazo de entrega,hora e data de emissão
   DBSELECTAREA("DT6")
   DBSETORDER(1)
   DBSEEK(xFilial("DT6")+xFilial("DT6")+pCte+cSerie)
   if !found()
      alert("CTE inválido !")
      return .t.
   endif
   viagem :=DT6->DT6_NUMVGA
   lote  :=DT6->DT6_LOTNFC
   cLimpVi :=viagem
   cLimpLot :=lote
   cPrazo :=DT6->DT6_PRZENT
   horaemi :=DT6->DT6_HOREMI
   dataemi :=DT6->DT6_DATEMI
   //busca o código do motorista
   DBSELECTAREA("DUP")
   DBSETORDER(1)
   DBSEEK("  01"+viagem)
   cCodMot:=DUP->DUP_CODMOT
   //busca nome e cpf do motorista
   DBSELECTAREA("DA4")
   DBSETORDER(1)
   DBSEEK(xFilial("DA4")+cCodMot)
   cNomMot:=DA4->DA4_NOME
   cCpfMot:=DA4->DA4_CGC
   //busca as placas do veiculo ref o cte
   DBSELECTAREA("DTR")
   DBSETORDER(1)
   DBSEEK("  "+xFilial("DA4")+viagem)
   cPlaca1:=DTR->DTR_CODVEI
   cPlaca2:=DTR->DTR_CODRB1
   cPlaca3:=DTR->DTR_CODRB2
   //buca dados do veiculo
   DBSELECTAREA("DA3")
   DBSETORDER(1)
   DBSEEK(xFilial("DA3")+cPlaca1)
   cRena1:=DA3->DA3_RENAVA
   cUf1:=DA3->DA3_ESTPLA
   DBSEEK(xFilial("DA3")+cPlaca2)
   cRena2:=DA3->DA3_RENAVA
   cUf2:=DA3->DA3_ESTPLA
   DBSEEK(xFilial("DA3")+cPlaca3)
   cRena3:=DA3->DA3_RENAVA
   cUf3:=DA3->DA3_ESTPLA
   //busca as notas inclusas no cte e as chaves
   cQuery:="SELECT * FROM DTC010 WHERE D_E_L_E_T_=' ' AND DTC_LOTNFC='"+lote+"'"
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW2",.T.,.T.)
   dbgotop()
   DBSELECTAREA("TW2")
   DO WHILE !EOF()
      aadd(aNotas,{tw2->dtc_filial, TW2->DTC_NUMNFC,TW2->DTC_SERNFC,tw2->dtc_clirem, tw2->dtc_lojrem, TW2->DTC_NFEID})
      DBSKIP()
   ENDDO
   cNF1  :=aNotas[1,2]
   cSerie1 :=aNotas[1,3]
   cXML1  :=aNotas[1,6]
   if len(aNotas)>1
      cNF2  :=aNotas[2,2]
      cSerie2 :=aNotas[2,3]
      cXML2  :=aNotas[2,6]
   endif
   if len(aNotas)>2
      cNF3  :=aNotas[3,2]
      cSerie3 :=aNotas[3,3]
      cXML3  :=aNotas[3,6]
   endif
   DBSELECTAREA("TW2")
   DBCLOSEAREA()
return
//********************************************************
User Function TM070ECP()
   //=====================================================//
   //NOMEAR: PE_TR070
   //NOMEFU: TM070ECP()
   //INICIO: 00/00/00
   //APL001: O ponto de entrada TM070ECP é utilizado para omitir campos na Enchoice da rotina "Movimento de custo de transporte"
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nOpcao := PARAMIXB[1]
   Local aRet := {"DG_QTDLTRS","DG_SITUAC"}
   u_ponto('TM070ECP')
   //Aadd( aRet , 'NOUSER' )
Return( aRet )
User Function TMODOSAID()
   //=====================================================//
   //NOMEAR: PE_TR070
   //NOMEFU: TMODOSAID
   //INICIO: 14/02/13
   //APL001: mostra o ultimo km apontado para a placa (DUV_ODOENT)
   //CHM001: ao sair do campo Km ENTRADA em Viagens\Operações\Apontamento
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local lRet:=.T.
   local vplaca
   local mdsai:=getarea()
   u_ponto('TMODOSAID')
   DBSELECTAREA("DUP")
   dbsetorder(1)  //DUP_FILIAL+DUP_FILORI+DUP_VIAGEM+DUP_ITEDTR+DUP_CODMOT
   dbseek(xfilial("DUP")+"01"+dtw->dtw_viagem)
   vplaca:=dup->dup_codvei
   cQuery:="SELECT TOP 1 * FROM DUV010 WHERE D_E_L_E_T_=' ' AND DUV_CODVEI='"+vplaca+"' ORDER BY DUV_VIAGEM DESC"
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW2",.T.,.T.)
   dbgotop()
   DBSELECTAREA("TW2")
   ultkm:=TW2->DUV_ODOENT
   DBSELECTAREA("TW2")
   DBCLOSEAREA()
   restarea(mdsai)
   MsgAlert('ULT KM.: '+str(ultkm,9,0))
Return lRet
User Function TM070BUT()
   //=====================================================//
   //NOMEAR: PE_TR070
   //NOMEFU: TM070BUT
   //INICIO: 08/01/14
   //APL001: Adiciona um botão na EnchoiceBar DA TMSA070
   //CHM001:
   //DEP001: TOT070()
   //PAR001:
   //ALT001:
   //=====================================================//
   Local aBotoesPe:={}
   Local nOpcx :=PARAMIXB[1]
   u_ponto('TM070BUT')
   Aadd(aBotoesPE,{'TOTAIS',{|| TOT070() },'TOTAIS'})
Return aBotoesPe
//*******************************************************************
User function TM070MNU    
   //=====================================================//
   //NOMEAR: PE_TR070
   //NOMEFU: TM070BUT
   //INICIO: 10/01/18
   //APL001: Adiciona item no menu do browse da TMSA070
   //CHM001:
   //DEP001: OUTVAL()
   //PAR001:
   //ALT001:
   //=====================================================//
	u_ponto('TM070MNU')
   aadd(aRotina,{'Gera Out.Val.','U_OUTVAL' , 0 , 3,0,NIL})    // 10/01/18 ver ..\\Gatilhos\SDG.PRW\OUTVAL()
Return   
//*******************************************************************
STATIC FUNCTION TOT070()
   //=====================================================//
   //NOMEAR: PE_TR070
   //NOMEFU: TOT070
   //INICIO: 08/01/14
   //APL001: botão na EnchoiceBar DA TMSA070
   //CHM001: TM070BUT
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   LOCAL v070area:=getarea()
   LOCAL cQuery  :=""
   cQuery:="SELECT SUM(DG_TOTAL) AS VALOR  FROM SDG010 WHERE DG_FILIAL='"+SDG->DG_FILIAL+"' AND DG_DOC='"+SDG->DG_DOC+"' AND D_E_L_E_T_=' '"
   cQuery:= ChangeQuery( cQuery )
   dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TW1', .t., .t. )
   dbGoTop()
   ALERT("TOTAL = "+TRANSFORM(TW1->VALOR,"@e 999,999.99"))
   dbclosearea()
   restarea(v070area)
RETURN .T.
//******************************************************************//
//=====================================================//
//NOMEAR: pr_diversos.prw
//NOMEFU: TMA050CPO
//INICIO: 15/07/2016
//APL001: Permite incluir campo no GetDados
//CHM001: na inclusao de Documento de Cliente (TMS TMSA050)
//DEP001: para avisar se database diferente de data - pedido por Hermes
//PAR001:
//ALT001:
//=====================================================//
user function TMA050CPO
   Local aCampos  :={}
   u_ponto("TMA050CPO")
   // aAdd(aCampos,'DTC_RECEBE') // exemplo de inclusao de campo
   if dDataBase<>Date()
      alert("ATENÇÃO DATABASE DIFERENTE DA DATA ATUAL !!!")
      alert("ATENÇÃO DATABASE DIFERENTE DA DATA ATUAL !!!")
   endif
Return aCampos
//******************************************************************//
