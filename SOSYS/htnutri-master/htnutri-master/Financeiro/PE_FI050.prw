//{HT} ================================================================================
//{HT} 000010 = User Function FA050Del
//{HT} 000029 = User function FA050ALT
//{HT} 000049 = User Function FA050INC
//{HT} 000086 = User Function F050MCP()
//{HT} 000100 = User Function JaTemFin(pFornece, pNum)
//{HT} ================================================================================
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
User Function FA050Del
   //=====================================================//
   //NOMEAR: PE_FA050.PRW
   //NOMEFU: FA050DEL
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local lRetorno := .T.
   u_ponto("FA050DEL")
   If !Empty(E2_DATALIB)
      Alert("Este título não pode ser excluído pois já foi liberado.")
      lRetorno := .F.
   Endif
Return(lRetorno)
User function FA050ALT
   //=====================================================//
   //NOMEAR: PE_FA050.PRW
   //NOMEFU: FA050ALT
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   local v1:=str(M->E2_VALOR,14,2)
   local v2:=str(SE2->E2_VALOR,14,2)
   u_ponto("FA050ALT")
   IF (!Empty(E2_DATALIB) .AND. (v1<>v2))
      ALERT("NAO PODE ALTERAR VALOR DE TITULO LIBERADO")
      RETURN .F.
   ENDIF
return .T.
User Function FA050INC
   //=====================================================//
   //NOMEAR: PE_FA050.PRW
   //NOMEFU: FA050INC
   //INICIO: 08/12/09
   //APL001: PONTO DE ENTRADA PARA VALIDACAO DO OK NA INCLUSAO/ALTERACAO DO CONTAS A PAGAR
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   local lRet:=.t.
   local iquery
   static htforn
   static htnum
   u_ponto("FA050INC")
   if inclui
      m->E2_DATAINC:=DATE()  // utilizado para relatorio por data de digitação ( 25/09/12 )
      // ver tambem Mt100agr, mt116agr, F050INC, FA290 - machado
   endif
   If SED->ED_CALCIRF=='S' .And. Empty(M->E2_CODRET)
      Aviso(OemToAnsi("Codigo Retencao"),OemToAnsi("A Natureza informada exige Codigo de Retenção !"),{"Ok"},1,OemToAnsi("Codigo de Retenção"))
      lRet    := .F.
   EndIf
   // inclusoes via execauto tem mesmo numero. se a primeira for ok, considera as demais como ok tbm - machado 22/02/17
   if htforn==m->e2_fornece .and. htnum==m->e2_num
      lRet:=.T.
   else
      lRet:=!(u_JaTemFin(M->E2_FORNECE, M->E2_NUM))// jonathan 18/11/15  // tita 02/01/17 impede inclusão de titulo semelhante.
      if lRet // Pode incluir
         htforn:=m->e2_fornece
         htnum :=m->e2_num
      endif
   endif
RETURN lRet

//************************************************************************
User Function F050MCP()
   //=====================================================//
   //NOMEAR: PE_FI050.PRW
   //NOMEFU: F050MCP
   //INICIO: 16/12/14
   //APL001: Este ponto de entrada permite incluir novos campos na opção Alterar da rotina FINA050.
   //Será executado ao exibir a tela após clicar no botão Alterar da rotina FINA050.
   //Desta forma, os campos que forem incluidos por este Ponto de Entrada também poderão ser editados na opçao Alterar.
   //=====================================================//
   Local aTeste := {"E2_VENCTO", "E2_DIRF","E2_CODRET","E2_NATUREZ","E2_ACRESC","E2_DECRESC","E2_CCD","E2_HIST", "E2_VALOR"}
   u_ponto("F050MCP")
Return aTeste
//************************************************************************
User Function JaTemFin(pFornece, pNum)
   //=====================================================//
   //NOMEAR: PE_FI050.PRW
   //NOMEFU: JATEMFIN
   //INICIO: 24/12/15
   //APL001: avisa titulo duplicidade no financeiro   se TRUE impede inclusao
   //CHM001: FA050INC e MT100TOK , GPEM670 e msExecAuto({|x,y|FINA050(x,y)},aGrvSe2,3)
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   local incarea:=getarea()
   LOCAL PILHA
   local retjatemfin:=.f.
   Local cUserId  :=USRRETNAME(RETCODUSR())
   Private cUserLib := SuperGetMV("MV_ULJTF",.T.,"Machado/Athila/Homero/Alexandro/Vilmar/Gilsiana/Paulo")
   Private cFornece := Space(7)
   Private cNomForn := Space(40)
   SetPrvt("oTitSem","oGrp1","oSay1","oSay2","oBtn1","oGrp2")
   SetPrvt("oBrw1")
   if pFornece$'T00008/S00002/F00661/P01530/P00500' .OR. empty(pNum)
      // clw, hto, walter ou notas de retorno e entradas com emissao propria
      return .F.
   endif
   If pFornece$'S00214'
      // DETRAN-RS
      return .F.
   endif
   if alltrim(cUserId)$"Machado"
      // não exibe janela de semelhantes para inclusao feita por Machado 20/01/17
      return .f.
   endif
   FOR PILHA=0 TO 15
      IF ALLTRIM(PROCNAME(PILHA))=='U_GERARF'
         RETURN .F.
      ENDIF
   NEXT
   dlimite:=dtos(date()-365)
   iquery:="SELECT E2_FILIAL, E2_NUM, E2_PREFIXO, CAST(E2_EMISSAO AS DATETIME) AS E2EMISSAO, E2_PARCELA, E2_FORNECE, E2_VALOR, A2_NOME"
   iquery+=" FROM SE2010 E2"
   iquery+=" INNER JOIN SA2010 A2 ON (E2_FORNECE=A2_COD AND A2.D_E_L_E_T_=' ')"
   iquery+=" WHERE E2_FILIAL='"+xFilial("SE2")+"' AND E2_FORNECE='"+pFornece+"'"
   iquery+=" AND CAST(E2_OP AS INTEGER)="+U_PMSONUM(pNum)
   iquery+=" AND E2.D_E_L_E_T_=' '"
   iquery+=" AND E2_EMISSAO>='"+dlimite+"'"
   iQuery := ChangeQuery(iQuery)
   dbUseArea(.T.,"TOPCONN",TcGenQry(,,iQuery),"INCE2",.T.,.T.)
   dbgotop()
   IF !EMPTY(INCE2->E2_NUM)
      cFornece:=INCE2->E2_FORNECE
      cNomForn:=INCE2->A2_NOME
      retjatemfin:=.t.
      oTitSem := MSDialog():New( 090,230,597,667,"Titulos Semelhantes do Fornecedor",,,.F.,,,,,,.T.,,,.T. )
      oGrp1 := TGroup():New( 002,004,042,212,"Fornecedor",oTitSem,CLR_BLACK,CLR_WHITE,.T.,.F. )
      oSay1 := TSay():New( 014,016,{||cFornece} ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oSay2 := TSay():New( 026,016,{||cNomForn},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,150,008)
      oGrp2 := TGroup():New( 044,004,244,212,"Titulos",oTitSem,CLR_BLACK,CLR_WHITE,.T.,.F. )
      oBtn1 := TButton():New( 016,140,"SAI",oGrp2,{||oTitSem:End()},037,012,,,,.T.,,"",,,,.F. )
      oBrw1 := MsSelect():New( "INCE2","","",{{"E2_PREFIXO","","PRX",""},{"E2_NUM","","NUMERO",""},{"E2_PARCELA","","PARC",""},{"E2EMISSAO","","EMISSAO",""},{"E2_VALOR","","VALOR","@E 99,999,999.99"}},.F.,,{052,008,240,210},,, oGrp2 )
      oTitSem:Activate(,,,.T.)
   ENDIF
   DBSELECTAREA("INCE2")
   dbclosearea()
   if retjatemfin
      ALERT('Titulos com numeração semelhante só podem ser criados com senha ' + cUserLib + ' !')
      if alltrim(cUserId)$ cUserLib
         // vilmar não sabe que pode incluir. precisa de acesso para gerar titulos GPE, mas não tem acesso direto ao financeiro.
         alert("Acesso Autorizado Para : "+ cUserId)
         retjatemfin:=.f.
      else
         alert("Acesso Negado Para : "+cUserId)
      endif
   EndIf
   restarea(incarea)
return RETJATEMFIN
