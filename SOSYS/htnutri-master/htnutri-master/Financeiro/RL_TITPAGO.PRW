//{HT} ================================================================================
//{HT} 000017 = User Function HELFPG
//{HT} 000112 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000905 = static function qrytotfat(pfil, pfor, pnum, ppfx, pv_d, ptit)
//{HT} 000925 = static function qryjacmp(pfil, pfor, pnum, ppfx, ppar)
//{HT} 000940 = static function prtlinha(pfor, pnom, pprf, pnum, ppar, plib, pven, pvlr, pobs)
//{HT} 000967 = static function gera_tmp(pfil, pfor, pnum, ppfx,ploj)
//{HT} 000992 = static function geracon(pfx, pvl)
//{HT} 001009 = static function temret(pfil, pdoc, pser)
//{HT} 001028 = static function agrupaCC(pcc, pval, pstr)
//{HT} 001061 = static function grava(p1,p2,p3,p4,p5,p6,p7,p8,p9,p10,p11)
//{HT} 001086 = User Function IMPAGO
//{HT} 001175 = Static Function RunImpago(Cabec1,Cabec2,Titulo,nLin)
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
//*******************************************************************
User Function HELFPG
   //=====================================================//
   //NOMEAR: RL_TITPAGO.PRW
   //NOMEFU: HELFPG
   //INICIO: 15/04/10
   //APL001: RELATORIO DE CONTAS PAGAS..TRATA A EMISSAO DO BORDERO COMO PAGAMENTO EFETUADO, SEM ESPERAR A CONFIRMACAO DO BANCO.
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Imprime relatório de contas PAGAS, considerando a"
   Local cDesc2         := "emissão do borderô como efetivação da liquidação,"
   Local cDesc3         := "Sem esperar pela confirmação do banco."
   Local cPict          := ""
   Local imprime        := .T.
   Local aOrd         := {}
   Private nLin         := 80
   Private titulo       := "Relatório de Pagamentos - versao: 160218"
   Private Cabec1       := "   Titulos Pagos do Dia : "
   //                                   1         2         3         4         5         6         7         8         9         0         1
   //                         012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
   Private Cabec2       :=   " Codigo    Nome                                Valor          Prf  Numero     Parc  Liberador  Vencto   Forma Pag"
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "HELFPG"
   Private nTipo        := 15
   Private aReturn     := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := PADR("HELFPG",10," ")
   Private cbtxt        := Space(10)
   Private cbcont       := 00
   Private CONTFL       := 01
   Private m_pag        := 01
   Private wnrel        := "HELFPG"
   Private cString     := "SE2"
   Private vMaxLin  := 58
   Private aTmp   :={}
   Private nTmp   :=1
   Private ValdoItem  :=0
   Private lTemRet  :=.f.
   dbSelectArea("SE2")
   dbSetOrder(1)
   aperg:={}  //1        2                  3     4  5  6      7       8           9
   aadd(aperg,{"01","Pago de "        ,"MV_CH1","D",8 ,"G","MV_PAR01",""     ,"",""})
   aadd(aperg,{"02","Pago Ate"        ,"MV_CH2","D",8 ,"G","MV_PAR02",""     ,"",""})
   aadd(aperg,{"03","Mostra Composição" ,"MV_CH3","N",1 ,"C","MV_PAR03","Nao"  ,"Sim",""})
   aadd(aperg,{"04","Emitido de"       ,"MV_CH4","D",8 ,"G","MV_PAR04",""     ,"",""})
   aadd(aperg,{"05","Emitido Ate"      ,"MV_CH5","D",8 ,"G","MV_PAR05",""     ,"",""})
   aadd(aperg,{"06","Agrupa Por"      ,"MV_CH6","N",1 ,"C","MV_PAR06","Tipo Pag","Natureza",""})
   aadd(aperg,{"07","Listar Somente os Cs","MV_CH7","C",15,"G","MV_PAR07",""    ,"",""})
   aadd(aperg,{"08","Fornecedor De"    ,"MV_CH8","C",6 ,"G","MV_PAR08",""    ,"","SA2"})
   aadd(aperg,{"09","Fornecedor Ate"   ,"MV_CH9","C",6 ,"G","MV_PAR09",""    ,"","SA2"})
   aadd(aperg,{"10","................ " ,"MV_CHA","N",1 ,"C","MV_PAR10","Nao"   ,"Sim",""})
   aadd(aperg,{"11","Somente Cancelado" ,"MV_CHB","N",1 ,"C","MV_PAR11","Nao"   ,"Sim",""})
   aadd(aperg,{"12","Detalhar C.C."   ,"MV_CHC","N",1 ,"C","MV_PAR12","Nao"   ,"Sim",""})
   aadd(aperg,{"13","Banco/Conta"   ,"MV_CHD","C",3 ,"G","MV_PAR13",""   ,"","SA6"})
   DBSELECTAREA("SX1")
   dbSetOrder(1)
   for i:=1 to LEN(aPerg)
      DBSEEK(CPERG+aperg[i][1])
      IF !FOUND()
         RECLOCK("SX1",.T.)
         SX1->X1_GRUPO  :=CPERG
         SX1->X1_ORDEM  :=aperg[i][1]
         SX1->X1_PERGUNT:=aperg[i][2]
         SX1->X1_VARIAVL:=aperg[i][3]
         SX1->X1_TIPO   :=aperg[i][4]
         SX1->X1_TAMANHO:=aperg[i][5]
         SX1->X1_GSC    :=aperg[i][6]
         SX1->X1_VAR01  :=aperg[i][7]
         SX1->X1_DEF01  :=aperg[i][8]
         SX1->X1_DEF02  :=aperg[i][9]
         SX1->X1_f3   :=aperg[i][10]
         MSUNLOCK()
      endif
   next
   pergunte(cPerg,.F.)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   Cabec1:=cabec1+dtoc(mv_par01)+" ate "+dtoc(mv_par02)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
//*************************************************************************
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: HELFPG.PRW
   //NOMEFU: RUNREPORT(CABE
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nOrdem
   Private vcol   :=03
   Private marca  :=""
   Private mvpar01:=mv_par01
   Private mvpar02:=mv_par02
   Private Juros  :=0
   Private htLin := 80
   do while mvpar02<=mv_par02
      vcol  :=03
      marca :=""
      juros :=0
      //=================================================================================
      // coleta os borderôs "em transito", ou seja, aqueles que foram enviados a banco mas ainda nao estao confirmados.
      // enquanto não forem confirmados, o E2_SALDO mantém o valor que foi enviado em borderô.
      // se estiver zerado, é porque já foi confirmado, e neste caso ele passa a integrar o E5.
      cQuery:="SELECT E2_FILIAL, E2_FATPREF, E2_FATURA, E2_FORNECE, E2_NOMFOR, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_EMISSAO, E2_VENCREA,E2_LOJA, "
      cQuery+=" E2_VALOR, E2_SALDO, E2_NUMBOR, E2_SALDO, E2_DECRESC, E2_ACRESC, E2_USUALIB, E2_CCD, E2_NATUREZ, E2_JUROS"
      cQuery+=" FROM SE2010 E2"
      cQuery+=" INNER JOIN SEA010 EA ON ("
      cQuery+=" E2_FILIAL=EA_FILIAL AND"
      cQuery+=" E2_PREFIXO=EA_PREFIXO AND"
      cQuery+=" E2_NUM=EA_NUM AND"
      cQuery+=" E2_FORNECE=EA_FORNECE AND"
      cQuery+=" E2_NUMBOR=EA_NUMBOR AND"
      cQuery+=" E2_PARCELA=EA_PARCELA AND"
      cQuery+=" E2_TIPO=EA_TIPO)"
      cQuery+=" WHERE E2_FILIAL='"+xFilial("SE2")+"'"
      cQuery+=" AND E2.D_E_L_E_T_=' '"
      IF !EMPTY(MV_PAR09)
         cQuery+=" AND E2_FORNECE>='"+mv_par08+"' AND E2_FORNECE<='"+mv_par09+"'"
      ENDIF
      cQuery+=" AND E2_SALDO>0 AND E2_NUMBOR<>''"
      cQuery+=" AND (E2_NATUREZ<>'20610' AND E2_NATUREZ<>'20607' AND E2_NATUREZ<>'20606')"
      cQuery+=" AND EA.D_E_L_E_T_=' '"
      cQuery+=" AND EA_CART='P'"
      IF !EMPTY(MV_PAR13)
         cQuery+=" AND EA_PORTADO='"+MV_PAR13+"'"
      ENDIF
      cQuery+=" AND EA_DATABOR>='"+dtos(mvpar01)+"'"
      cQuery+=" AND EA_DATABOR<='"+dtos(mvpar02)+"'"
      cQuery+=" AND E2_EMISSAO>='"+dtos(mv_par04)+"'"
      cQuery+=" AND E2_EMISSAO<='"+dtos(mv_par05)+"'"
      if mv_par11==2
         // forca retorno em branco
         cQuery+=" AND E2_FILIAL='XX'"
      endif
      cQuery+=" ORDER BY E2_NOMFOR, E2_NUM"
      cQuery:= ChangeQuery(cQuery)
      //MEMOWRITE('C:\temp\BRD.TXT', CQUERY)
      dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "BRD", .F., .T.)
      //=================================================================================
      // captura PA pago
      cQuery:="SELECT E2_FILIAL, E2_FATPREF, E2_FATURA, E2_FORNECE, E2_NOMFOR, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_EMISSAO, E2_VENCREA, E2_USUALIB, E2_VALOR, E2_LOJA, "
      cQuery+=" E2_JUROS, E2_NATUREZ, E2_DECRESC, E2_ACRESC, E5_VLMOED2, E5_VLJUROS, (E5_BANCO||'/'||E5_CONTA||'/'||E5_NUMCHEQ) AS DOCPAG"
      cQuery+=" FROM SE2010 E2"
      cQuery+=" INNER JOIN SE5010 E5 ON ("
      cQuery+=" E2_FILIAL=E5_MSFIL"
      cQuery+=" AND E2_PREFIXO=E5_PREFIXO"
      cQuery+=" AND E2_NUM=E5_NUMERO"
      cQuery+=" AND E2_PARCELA=E5_PARCELA"
      cQuery+=" AND E2_FORNECE=E5_CLIFOR"
      cQuery+=" AND E2_TIPO=E5_TIPO"
      cQuery+=" ) WHERE E2_FILIAL='"+xFilial("SE2")+"'"
      cQuery+=" AND E2.D_E_L_E_T_=' '"
      cQuery+=" AND E2_NUMBOR=''"   // reimer - PA em bordero deve aparecer somente no grupo BRD (Machado 07/07/17)
      IF !EMPTY(MV_PAR09)
         cQuery+=" AND E2_FORNECE>='"+mv_par08+"' AND E2_FORNECE<='"+mv_par09+"'"
      ENDIF
      cQuery+=" AND (E2_NATUREZ<>'20610' AND E2_NATUREZ<>'20607' AND E2_NATUREZ<>'20606')"
      cQuery+=" AND E5.D_E_L_E_T_=' '"
      cQuery+=" AND E5_DTDIGIT>='"+DTOS(mvpar01)+"'"
      cQuery+=" AND E5_DTDIGIT<='"+DTOS(mvpar02)+"'"
      IF !EMPTY(MV_PAR13)
         cQuery+=" AND E5_BANCO='"+MV_PAR13+"'"
      ENDIF
      cQuery+=" AND E2_EMISSAO>='"+dtos(mv_par04)+"'"
      cQuery+=" AND E2_EMISSAO<='"+dtos(mv_par05)+"'"
      cQuery+=" AND E5_TIPO='PA' AND E5_RECPAG='P'"
      cQuery+=" AND E5_BANCO<>''"
      if mv_par11==2
         // forca retorno em branco
         cQuery+=" AND E2_FILIAL='XX'"
      endif
      cQuery+=" ORDER BY E2_NOMFOR"
      cQuery:= ChangeQuery(cQuery)
      //MEMOWRITE('C:\temp\PAS.TXT', CQUERY)
      dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "PAS", .F., .T.)
      //=================================================================================
      // captura CHEQUES CANCELADOS - 04/07/13
      cQuery:="SELECT E5_FILIAL, E5_BENEF, E5_HISTOR,  E5_VALOR, E5_BANCO, E5_AGENCIA, E5_CONTA, E5_NUMCHEQ, E5_DATA "
      cQuery+=" FROM SE5010"
      cQuery+=" WHERE E5_FILIAL='"+xFilial("SE5")+"'"
      cQuery+=" AND D_E_L_E_T_=' '"
      cQuery+=" AND E5_DATA>='"+DTOS(mvpar01)+"'"
      cQuery+=" AND E5_DATA<='"+DTOS(mvpar02)+"'"
      cQuery+=" AND E5_NATUREZ='NTCHEST'"
      if mv_par11<>2
         // forca retorno em branco
         cQuery+=" AND E5_NATUREZ='xxxx'"
      endif
      IF !EMPTY(MV_PAR13)
         cQuery+=" AND E5_BANCO='"+MV_PAR13+"'"
      ENDIF
      cQuery+=" ORDER BY E5_NUMCHEQ"
      cQuery:= ChangeQuery(cQuery)
      //MEMOWRITE('C:\temp\CNC.TXT', CQUERY)
      dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "CNC", .F., .T.)
      //=================================================================================
      // captura apenas os cheques.
      cQuery:="SELECT E2_FILIAL, E2_FATPREF, E2_FATURA, E2_FORNECE, E2_NOMFOR, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_EMISSAO, E2_VENCREA, E2_USUALIB, E2_VALOR,E2_LOJA,"
      cQuery+=" E2_JUROS, E2_NATUREZ, E2_DECRESC, E2_ACRESC, E2_CCD, E5_VALOR AS E5_VLMOED2, E5_VLJUROS, (E5_BANCO||'/'||E5_CONTA||'/'||E5_NUMCHEQ) AS DOCPAG"
      cQuery+=" FROM SE2010 E2"
      cQuery+=" INNER JOIN SE5010 E5 ON ("
      cQuery+=" E2_FILIAL=E5_MSFIL"
      cQuery+=" AND E2_PREFIXO=E5_PREFIXO"
      cQuery+=" AND E2_NUM=E5_NUMERO"
      cQuery+=" AND E2_PARCELA=E5_PARCELA"
      //cQuery+=" AND E2_FORNECE=E5_CLIFOR"
      cQuery+=" AND E2_FORNECE=E5_FORNECE"   // EM JAN/14 A TOTVS PASSOU A GRAVAR O CLIFOR TAMBEM PARA CH.
      cQuery+=" AND E2_BAIXA=E5_DTDIGIT"
      cQuery+=" AND E2_TIPO=E5_TIPO"
      cQuery+=" ) WHERE E2_FILIAL='"+xFilial("SE2")+"'"
      cQuery+=" AND E2.D_E_L_E_T_=' '"
      IF !EMPTY(MV_PAR09)
         cQuery+=" AND E2_FORNECE>='"+mv_par08+"' AND E2_FORNECE<='"+mv_par09+"'"
      ENDIF
      cQuery+=" AND (E2_NATUREZ<>'20610' AND E2_NATUREZ<>'20607' AND E2_NATUREZ<>'20606')"
      cQuery+=" AND E5.D_E_L_E_T_=' '"
      cQuery+=" AND E5_DTDIGIT>='"+DTOS(mvpar01)+"'"
      cQuery+=" AND E5_DTDIGIT<='"+DTOS(mvpar02)+"'"
      cQuery+=" AND E2_EMISSAO>='"+dtos(mv_par04)+"'"
      cQuery+=" AND E2_EMISSAO<='"+dtos(mv_par05)+"'"
      cQuery+=" AND E5_NUMCHEQ<>''"
      cQuery+=" AND E5_RECPAG='P'"
      cQuery+=" AND E5_TIPODOC IN ('BA','VL','CH') AND E5_TIPO<>'PA'"
      IF !EMPTY(MV_PAR13)
         cQuery+=" AND E5_BANCO='"+MV_PAR13+"'"
      ENDIF
      if mv_par11==2
         // forca retorno em branco
         cQuery+=" AND E2_FILIAL='XX'"
      endif
      cQuery+=" ORDER BY DOCPAG"  // E2_NOMFOR, E2_NUM
      cQuery:= ChangeQuery(cQuery)
      //MEMOWRITE('C:\temp\CHQ.TXT', CQUERY)
      dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "CHQ", .F., .T.)
      //=================================================================================
      // captura os borderôs confirmados
      cQuery:="SELECT E2_FILIAL, E2_FATPREF, E2_FATURA, E2_FORNECE, E2_NOMFOR, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_EMISSAO, E2_VENCREA, E2_USUALIB, E2_VALOR,E2_LOJA,"
      cQuery+=" E2_JUROS, E2_NATUREZ, E2_DECRESC, E2_ACRESC, E2_CCD, E5_VLMOED2, E5_VLJUROS, (E5_BANCO||'/'||E5_DOCUMEN) AS DOCPAG"
      cQuery+=" FROM SE2010 E2"
      cQuery+=" INNER JOIN SE5010 E5 ON ("
      cQuery+=" E2_FILIAL=E5_MSFIL AND"
      cQuery+=" E2_PREFIXO=E5_PREFIXO AND"
      cQuery+=" E2_NUM=E5_NUMERO AND"
      cQuery+=" E2_PARCELA=E5_PARCELA AND"
      cQuery+=" E2_TIPO=E5_TIPO AND"
      cQuery+=" E2_FORNECE=E5_CLIFOR)"
      cQuery+=" WHERE E2_FILIAL='"+xFilial("SE2")+"'"
      cQuery+=" AND E2.D_E_L_E_T_=' '"
      IF !EMPTY(MV_PAR09)
         cQuery+=" AND E2_FORNECE>='"+mv_par08+"' AND E2_FORNECE<='"+mv_par09+"'"
      ENDIF
      cQuery+=" AND (E2_NATUREZ<>'20610' AND E2_NATUREZ<>'20607' AND E2_NATUREZ<>'20606')"
      cQuery+=" AND E5.D_E_L_E_T_=' '"
      cQuery+=" AND E5_DTDIGIT>='"+DTOS(mvpar01)+"'"
      cQuery+=" AND E5_DTDIGIT<='"+DTOS(mvpar02)+"'"
      cQuery+=" AND E2_EMISSAO>='"+dtos(mv_par04)+"'"
      cQuery+=" AND E2_EMISSAO<='"+dtos(mv_par05)+"'"
      cQuery+=" AND E5_DOCUMEN<>''"
      cQuery+=" AND E5_MOTBX='DEB'"
      cQuery+=" AND E5_RECPAG='P'"
      cQuery+=" AND E5_TIPODOC IN ('BA','VL','CH')"
      IF !EMPTY(MV_PAR13)
         cQuery+=" AND E5_BANCO='"+MV_PAR13+"'"
      ENDIF
      if mv_par11==2
         // forca retorno em branco
         cQuery+=" AND E2_FILIAL='XX'"
      endif
      cQuery+=" ORDER BY E2_NOMFOR, E2_NUM"
      cQuery:= ChangeQuery(cQuery)
      //MEMOWRITE('C:\temp\CFM.TXT', CQUERY)
      dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "CFM", .F., .T.)
      //=================================================================================
      // captura debitos em conta
      cQuery:="SELECT E2_FILIAL, E2_FATPREF, E2_FATURA, E2_FORNECE, E2_NOMFOR, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_EMISSAO, E2_VENCREA, E2_USUALIB, E2_VALOR,E2_LOJA,"
      cQuery+=" E2_JUROS, E2_NATUREZ, E2_DECRESC, E2_ACRESC, E2_CCD, E5_VLMOED2, E5_VLJUROS, (E5_BANCO||'/'||E5_CONTA) AS DOCPAG"
      cQuery+=" FROM SE2010 E2"
      cQuery+=" INNER JOIN SE5010 E5 ON ("
      cQuery+=" E2_FILIAL=E5_MSFIL AND"
      cQuery+=" E2_PREFIXO=E5_PREFIXO AND"
      cQuery+=" E2_NUM=E5_NUMERO AND"
      cQuery+=" E2_PARCELA=E5_PARCELA AND"
      cQuery+=" E2_TIPO=E5_TIPO AND"
      cQuery+=" E2_FORNECE=E5_CLIFOR)"
      cQuery+=" WHERE E2_FILIAL='"+xFilial("SE2")+"'"
      cQuery+=" AND E2.D_E_L_E_T_=' '"
      IF !EMPTY(MV_PAR09)
         cQuery+=" AND E2_FORNECE>='"+mv_par08+"' AND E2_FORNECE<='"+mv_par09+"'"
      ENDIF
      cQuery+=" AND (E2_NATUREZ<>'20610' AND E2_NATUREZ<>'20607' AND E2_NATUREZ<>'20606')"
      cQuery+=" AND E5.D_E_L_E_T_=' '"
      cQuery+=" AND E5_DTDIGIT>='"+DTOS(mvpar01)+"'"
      cQuery+=" AND E5_DTDIGIT<='"+DTOS(mvpar02)+"'"
      cQuery+=" AND E2_EMISSAO>='"+dtos(mv_par04)+"'"
      cQuery+=" AND E2_EMISSAO<='"+dtos(mv_par05)+"'"
      cQuery+=" AND E5_DOCUMEN='' AND E5_NUMCHEQ=''"
      cQuery+=" AND E5_MOTBX='DEB'"
      cQuery+=" AND E5_RECPAG='P'"
      cQuery+=" AND E5_TIPODOC IN ('BA','VL','CH')"
      IF !EMPTY(MV_PAR13)
         cQuery+=" AND E5_BANCO='"+MV_PAR13+"'"
      ENDIF
      if mv_par11==2
         // forca retorno em branco
         cQuery+=" AND E2_FILIAL='XX'"
      endif
      cQuery+=" ORDER BY E2_NOMFOR, E2_NUM"
      cQuery:= ChangeQuery(cQuery)
      //MEMOWRITE('C:\temp\DEB.TXT', CQUERY)
      dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "DEB", .F., .T.)
      //***************************************************
      LBRD:=.T.
      LCHQ:=.T.
      LDEB:=.T.
      LCFM:=.T.
      LPAS:=.T.
      LCNC:=.T.
      //***************************************************
      dbselectarea("CNC")  // CHEQUES CANCELADOS
      dbgotop()
      While !EOF()
         If HtLin > vMaxLin
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            HtLin := 9
         Endif
         IF LCNC
            @HtLin,000 PSAY "CHEQUES CANCELADOS NESTA DATA"
            HtLin++
            LCNC:=.F.
         ENDIF
         prtlinha(" " , CNC->E5_BENEF, " " , CNC->E5_NUMCHEQ, CNC->E5_BANCO, " " , CNC->E5_DATA, CNC->E5_VALOR, CNC->E5_HISTOR)
         dbselectarea("CNC")
         dbSkip()
      EndDo
      //***************************************************
      dbselectarea("BRD") // borderos nao confirmados
      SetRegua(RecCount())
      dbGoTop()
      nVlrPago:=0
      While !EOF()
         If HtLin > vMaxLin
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            HtLin := 9
         Endif
         IF LBRD
            @HtLin,000 PSAY "BRD"
            HtLin++
            LBRD:=.F.
         ENDIF     
         // Verifica se já foi compensado - neste caso, o decrescimo já foi aplicado.
         ltemcomp :=qryjacmp(brd->e2_filial,brd->e2_fornece, brd->e2_num, brd->e2_prefixo, brd->e2_parcela)
         vValor   :=brd->e2_saldo-if(ltemcomp,0,brd->e2_decresc-brd->e2_acresc)
         nvlrPago +=vVALOR
         prtlinha(Brd->e2_fornece, Brd->e2_nomfor, Brd->e2_prefixo, Brd->e2_num, Brd->e2_parcela, Brd->e2_usualib, Brd->e2_vencrea, vvalor,"Brd (Tran): "+brd->e2_numbor)
         dbselectarea("BRD")
         dbSkip()
      EndDo
      //***************************************************
      dbselectarea("CHQ")  // cheques
      dbgotop()
      While !EOF()
         If HtLin > vMaxLin
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            HtLin := 9
         Endif
         IF LCHQ
            @HtLin,000 PSAY "CHQ"
            HtLin++
            LCHQ:=.F.
         ENDIF
         vValor  :=CHQ->e5_vlmoed2
         nvlrPago+=vValor
         prtlinha(chq->e2_fornece, chq->e2_nomfor, chq->e2_prefixo, chq->e2_num, chq->e2_parcela, chq->e2_usualib, chq->e2_vencrea, chq->e5_vlmoed2,"Chq: "+chq->docpag)
         dbselectarea("CHQ")
         dbSkip()
      EndDo
      //***************************************************
      dbselectarea("DEB")  // debito em conta
      dbgotop()
      While !EOF()
         If HtLin > vMaxLin
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            HtLin := 9
         Endif
         IF LDEB
            @HtLin,000 PSAY "DEB"
            HtLin++
            LDEB:=.F.
         ENDIF                       
         vValor  :=deb->e5_vlmoed2
         nvlrPago+=vValor
         prtlinha(Deb->e2_fornece, Deb->e2_nomfor, Deb->e2_prefixo, Deb->e2_num, Deb->e2_parcela, Deb->e2_usualib, Deb->e2_vencrea, Deb->e5_vlmoed2,"Deb: "+Deb->docpag)
         dbselectarea("DEB")
         dbSkip()
      EndDo
      //***************************************************
      dbselectarea("CFM")  // borderos confirmados
      dbgotop()
      While !EOF()
         If HtLin > vMaxLin
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            HtLin := 9
         Endif
         IF LCFM
            @HtLin,000 PSAY "CFM"
            HtLin++
            LCFM:=.F.
         ENDIF
         vValor  :=cfm->e5_vlmoed2
         nvlrPago+=vValor
         prtlinha(Cfm->e2_fornece, Cfm->e2_nomfor, Cfm->e2_prefixo, Cfm->e2_num, Cfm->e2_parcela, Cfm->e2_usualib, Cfm->e2_vencrea, cfm->e5_vlmoed2,"Brd (Conf): "+cfm->docpag)
         dbselectarea("CFM")
         dbSkip()
      EndDo
      //***************************************************
      dbselectarea("PAS")  // PAs
      dbgotop()
      While !EOF()
         If HtLin > vMaxLin
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            HtLin := 9
         Endif
         IF LPAS
            @HtLin,000 PSAY "PAs"
            HtLin++
            LPAS:=.F.
         ENDIF
         prtlinha(Pas->e2_fornece, Pas->e2_nomfor, Pas->e2_prefixo, Pas->e2_num, Pas->e2_parcela, Pas->e2_usualib, Pas->e2_vencrea, Pas->e5_vlmoed2,"???: "+PAS->docpag)
         nvlrPago+=PAS->e5_vlmoed2
         dbselectarea("PAS")
         dbSkip()
      EndDo
      //***************************************************
      HtLin+=2         
      @HtLin,023 psay "T O T A L--->>"
      @HtLin,037 psay nvlrpago  picture"@E 999,999,999.99"
      dbselectarea("CNC")
      dbclosearea()
      dbselectarea("BRD")
      dbclosearea()
      dbselectarea("CHQ")
      dbclosearea()
      dbselectarea("CFM")
      dbclosearea()
      dbselectarea("DEB")
      dbclosearea()
      dbselectarea("PAS")
      dbclosearea()
      exit
   enddo
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//**************************************************************************
static function qryjacmp(pfil, pfor, pnum, ppfx, ppar)
   // Verifica se já foi compensado
   cQuery:= "SELECT * FROM SE5010 WHERE D_E_L_E_T_=' '"
   cQuery+= "  AND E5_PREFIXO='"+ppfx+"'"
   cQuery+= "  AND E5_NUMERO ='"+pnum+"'"
   cQuery+= "  AND E5_PARCELA='"+ppar+"'"
   cQuery+= "  AND E5_FORNECE='"+pfor+"'"
   cQuery+= "  AND E5_MOTBX  ='CEC'"
   cQuery := ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'JACMP', .t., .t. )
   lretorno:=!EMPTY(JACMP->E5_NUMERO)
   dbselectarea("JACMP")
   dbCloseArea()
return lretorno
//**************************************************************************
static function prtlinha(pfor, pnom, pprf, pnum, ppar, plib, pven, pvlr, pobs)
   // imprime a linha de dados
   local rstring:=""
   //           1         2         3         4         5         6         7         8         9         0         1         2         3
   // 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
   //  Codigo    Nome                                Valor          Prf  Numero     Parc  Liberador  Vencto   Forma Pag"
   //  123456    123456789012345678901234567890123   99,999,999.99  123  123456789  12    12345678   88/88/88 12345678901234567890123456
   if empty(pfor)
      @HtLin,001 psay alltrim(pnom)
   else
      pnom:=posicione("SA2",1,"  "+pfor,"A2_NOME")
      @HtLin,001 psay pfor
      @HtLin,011 psay left(pnom,34)
   endif
   @HtLin,047 psay pvlr  picture"@E 99,999,999.99"
   @HtLin,062 psay left(pprf,3)
   @HtLin,067 psay left(pnum,9)
   @HtLin,078 psay ppar
   @HtLin,084 psay left(plib,8)
   rstring:="["+left(pnum,9)+"/"+ppar+" ] "+left(pfor+" "+pnom,30)+"   "+transform(pvlr,"@E 99,999,999.99")
   if !empty(pven)
      @HtLin,095 psay stod(pven)
   endif
   @HtLin,104 psay left(pobs,26)
   HtLin++
return rstring
//**************************************************************************
//**************************************************************************
User Function IMPAGO
   //=====================================================//
   //NOMEAR: RL_TITPAGO.PRW
   //NOMEFU: IMPAGO
   //INICIO: 29/03/15
   //APL001: RELATORIO DE CONTAS IMPAGAS
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Imprime relatório de contas IMPAGAS"
   Local cDesc2         := ""
   Local cDesc3         := ""
   Local cPict          := ""
   Local imprime        := .T.
   Local aOrd         := {}
   Private nLin         := 80
   Private titulo       := "Relatório de Titulos Impagos"
   Private Cabec1       := "   Titulos Vencidos do Dia : "
   // ate 04/06/13
   //                                   1         2         3         4         5         6         7         8         9         0         1
   //                         012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
   //Private Cabec2       := "   Codigo    Nome                    Prf    Numero       Parc     Liberador   Vencto      Valor            Forma Pag"
   // apos 04/06/13
   //                                   1         2         3         4         5         6         7         8         9         0         1
   //                         012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
   Private Cabec2       :=   "   Codigo    Nome                    Saldo          Prf    Numero       Parc     Liberador   Vencto        Obervacao"
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "IMPAGO"
   Private nTipo        := 15
   Private aReturn     := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := PADR("IMPAGO",10," ")
   Private cbtxt        := Space(10)
   Private cbcont       := 00
   Private CONTFL       := 01
   Private m_pag        := 01
   Private wnrel        := "IMPAGO"
   Private cString     := "SE2"
   Private vMaxLin  := 58
   Private aTmp   :={}
   Private nTmp   :=1
   Private ValdoItem  :=0
   Private lTemRet  :=.f.
   dbSelectArea("SE2")
   dbSetOrder(1)
   aperg:={}  //1        2                  3     4  5  6      7       8           9
   aadd(aperg,{"01","Impago de "        ,"MV_CH1","D",8 ,"G","MV_PAR01",""     ,"",""})
   aadd(aperg,{"02","Impago Ate"        ,"MV_CH2","D",8 ,"G","MV_PAR02",""     ,"",""})
   DBSELECTAREA("SX1")
   dbSetOrder(1)
   for i:=1 to LEN(aPerg)
      DBSEEK(CPERG+aperg[i][1])
      IF !FOUND()
         RECLOCK("SX1",.T.)
         SX1->X1_GRUPO  :=CPERG
         SX1->X1_ORDEM  :=aperg[i][1]
         SX1->X1_PERGUNT:=aperg[i][2]
         SX1->X1_VARIAVL:=aperg[i][3]
         SX1->X1_TIPO   :=aperg[i][4]
         SX1->X1_TAMANHO:=aperg[i][5]
         SX1->X1_GSC    :=aperg[i][6]
         SX1->X1_VAR01  :=aperg[i][7]
         SX1->X1_DEF01  :=aperg[i][8]
         SX1->X1_DEF02  :=aperg[i][9]
         SX1->X1_f3   :=aperg[i][10]
         MSUNLOCK()
      endif
   next
   pergunte(cPerg,.F.)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   Cabec1:=cabec1+dtoc(mv_par01)+" ate "+dtoc(mv_par02)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunImpago(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
//*************************************************************************
Static Function RunImpago(Cabec1,Cabec2,Titulo,nLin)
   local nOrdem:=1
   Private Normal:=.t.
   cQuery:="SELECT E2_SALDO, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_USUALIB, E2_VENCREA, E2_TIPO, E2_FORNECE, A2_NOME"
   cQuery+=" FROM SE2010 E2, SA2010 A2"
   cQuery+=" WHERE E2.D_E_L_E_T_=' ' AND E2_VENCREA>='"+DTOS(MV_PAR01)+"' AND E2_VENCREA<='"+DTOS(MV_PAR02)+"' AND E2_FILIAL='"+xfilial("SE2")+"'"
   cQuery+=" AND E2_SALDO>0 AND E2_NUMBOR=''"
   cQuery+=" AND E2_FORNECE=A2_COD"
   cQuery+=" ORDER BY E2_VENCREA, A2_NOME"
   cQuery:= ChangeQuery(cQuery)
   dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "IMP", .F., .T.)
   dbgotop()
   vNotas:=0
   vPas :=0
   vDevs :=0
   While !EOF()
      If nLin > vMaxLin
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
      Endif
      prtlinha(Nlin, IMP->E2_FORNECE, IMP->A2_NOME, IMP->E2_PREFIXO, IMP->E2_NUM, IMP->E2_PARCELA, IMP->E2_USUALIB, IMP->E2_VENCREA, IMP->E2_SALDO, IMP->E2_TIPO)
      if imp->e2_tipo=='PA '
         vPas:=vPas+imp->e2_saldo
      elseif imp->e2_tipo=='NDF'
         vDevs:=vDevs+imp->e2_saldo
      else
         vNotas:=vNotas+imp->e2_saldo
      endif
      nlin:=nlin+1
      dbskip()
   enddo
   prtlinha(Nlin, "", "PAs Não Compensado", "", "", "", "", "", vPas, "")
   nlin:=nlin+1
   prtlinha(Nlin, "", "Dev. Não Compensadas", "", "", "", "", "", vDevs, "")
   nlin:=nlin+1
   prtlinha(Nlin, "", "Outros Compromissos", "", "", "", "", "", vNotas, "")
   dbselectarea("IMP")
   dbclosearea()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
return .t.
//**************************************************************************