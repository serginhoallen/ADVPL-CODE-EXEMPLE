//{HT} ================================================================================
//{HT} 000038 = User Function AviLan()
//{HT} 000124 = static function incAvi()
//{HT} 000165 = static function limAvi()
//{HT} 000186 = static function ImpAvi()
//{HT} 000233 = Static Function RunAvi(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000324 = User Function RecSer()
//{HT} 000404 = static function DelSer()
//{HT} 000426 = static Function LimpaSer()
//{HT} 000447 = static function GravaSer()
//{HT} 000484 = static function ImpSer(codigo)
//{HT} 000537 = Static Function RunSer(Cabec1,Cabec2,Titulo,nLin,codigo)
//{HT} 000590 = User Function RecSal()
//{HT} 000673 = static function DelSal()
//{HT} 000695 = static function GravaSal()
//{HT} 000733 = static Function LimpaSal
//{HT} 000756 = static function ImpSal(codigo)
//{HT} 000809 = Static Function RunSal(Cabec1,Cabec2,Titulo,nLin,codigo)
//{HT} 000869 = User Function RecAvu()
//{HT} 000956 = static function DelAvu()
//{HT} 000978 = static function GravaAvu()
//{HT} 001017 = static function ImpAvu(codigo)
//{HT} 001070 = Static Function RunAvu(Cabec1,Cabec2,Titulo,nLin,codigo)
//{HT} 001132 = static Function LimpaAvu
//{HT} 001156 = User Function RecInd()
//{HT} 001229 = static function DelInd()
//{HT} 001251 = static function GravaInd()
//{HT} 001286 = static function ImpInd(codigo)
//{HT} 001337 = Static Function RunInd(Cabec1,Cabec2,Titulo,nLin,codigo)
//{HT} 001396 = static function LimpaInd()
//{HT} 001415 = static function cabavilan(nlin)
//{HT} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#DEFINE CRLF CHR(13)+CHR(10)
User Function AviLan()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: AVILAN()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local oFont1 := TFont():New("Courier New",,024,,.T.,,,,,.F.,.F.) //Fonte 16
   Local oFont2 := TFont():New("Courier New",,020,,.T.,,,,,.F.,.F.) //Fonte 12
   Local oFont3 := TFont():New("Courier New",,014,,.F.,,,,,.F.,.F.) //Fonte 10
   Local btnAlt, btnDel, btnImp, btnInc
   Local getData,getNumero,getDeb
   Local oGet1,oGet3,oGet4
   Local oGet21,oGet22,oGet23,oGet24,oGet25,oGet26
   Local oSay1,oSay2,oSay3,oSay4,oSay5,oSay6,oSay7,oSay8
   Private dGet1 := Date()
   Private cGet21 := space(44)
   Private cGet22 := space(44)
   Private cGet23 := space(44)
   Private cGet24 := space(44)
   Private cGet25 := space(44)
   Private cGet26 := space(44)
   Private nGet3 := 0
   Private nGet4 := 0
   Private cetDebavi := space(50)
   Private detDataavi := Date()
   Private cetNumeroavi := 0
   Private oBrowseAvi
   Private aBrowseAvi
   Static oDlg
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: ODLG
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   DEFINE MSDIALOG oDlg TITLE "Aviso de Lançamento em Conta Corrente-AVILAN" FROM 000, 000  TO 550, 700 COLORS 0, 16777215 PIXEL
   aBrowseAvi   := {}
   @ 005, 060 SAY oSay1 PROMPT "Aviso de Lançamento em Conta Corrente." SIZE 256, 013 OF oDlg FONT oFont1 COLORS 0, 16777215 PIXEL
   @ 035, 010 SAY oSay2 PROMPT "Número do Aviso....:" SIZE 106, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 055, 010 SAY oSay3 PROMPT "Data da Emissão....:" SIZE 106, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 075, 010 SAY oSay4 PROMPT "Creditado/Debitado.:" SIZE 106, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 055, 110 MSGET getData VAR detDataavi SIZE 060, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 070, 110 MSGET getDeb VAR cetDebavi SIZE 180, 010 OF oDlg FONT oFont3 PICTURE "@!" COLORS 0, 16777215 PIXEL
   @ 100, 010 MSGET oGet1 VAR dGet1 SIZE 050, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 100, 060 MSGET oGet21 VAR cGet21 SIZE 160, 010 OF oDlg FONT oFont3 PICTURE "@!" COLORS 0, 16777215 PIXEL
   @ 110, 060 MSGET oGet22 VAR cGet22 SIZE 160, 010 OF oDlg FONT oFont3 PICTURE "@!" COLORS 0, 16777215 PIXEL
   @ 120, 060 MSGET oGet23 VAR cGet23 SIZE 160, 010 OF oDlg FONT oFont3 PICTURE "@!" COLORS 0, 16777215 PIXEL
   @ 130, 060 MSGET oGet24 VAR cGet24 SIZE 160, 010 OF oDlg FONT oFont3 PICTURE "@!" COLORS 0, 16777215 PIXEL
   @ 140, 060 MSGET oGet25 VAR cGet25 SIZE 160, 010 OF oDlg FONT oFont3 PICTURE "@!" COLORS 0, 16777215 PIXEL
   @ 150, 060 MSGET oGet26 VAR cGet26 SIZE 160, 010 OF oDlg FONT oFont3 PICTURE "@!" COLORS 0, 16777215 PIXEL
   @ 100, 224 MSGET oGet3 VAR nGet3 SIZE 060, 010 OF oDlg PICTURE "@E 9,999,999.99" COLORS 0, 16777215  PIXEL
   @ 100, 286 MSGET oGet4 VAR nGet4 SIZE 060, 010 OF oDlg PICTURE "@E 9,999,999.99" COLORS 0, 16777215 PIXEL
   @ 090, 010 SAY oSay5 PROMPT "Data" SIZE 040, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 090, 110 SAY oSay6 PROMPT "Histórico" SIZE 060, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 090, 250 SAY oSay7 PROMPT "Débito" SIZE 040, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 090, 300 SAY oSay8 PROMPT "Crédito" SIZE 040, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 165, 010 BUTTON btnInc PROMPT "Incluir Item"  SIZE 050, 012 OF oDlg ACTION {||incAvi(),limAvi(),oGet1:setFocus()} PIXEL
   btnInc:bGotFocus :={||btnInc:setColor(CLR_WHITE,CLR_GRAY)}
   btnInc:bLostFocus:={||btnInc:setColor(0,16777215)}
   @ 165, 075 BUTTON btnDel PROMPT "Apagar Item"  SIZE 050, 012 OF oDlg ACTION {||if(oBrowseAvi:nLen>0,{ADel(aBrowseAvi,oBrowseAvi:nAt),asize(aBrowseAvi,oBrowseAvi:nLen-1),oBrowseAvi:Refresh(),oGet1:setFocus()},alert('Tabela vazia!'))} PIXEL
   @ 165, 145 BUTTON btnAlt PROMPT "Imprimir"  SIZE 050, 012 OF oDlg ACTION {||ImpAvi(),asize(aBrowseAvi,0),cetDebavi := space(50),detDataavi := Date(),oBrowseAvi:nLinhas:=1,oBrowseAvi:refresh(),cetNumeroavi :=Getmv("HT_AVILAN")+1,getData:setFocus() }PIXEL
   @ 165, 215 BUTTON btnNov PROMPT "Novo Lançamento" SIZE 050, 012 OF oDlg ACTION {||cetNumeroavi :=Getmv("HT_AVILAN")+1,asize(aBrowseAvi,0),cetDebavi := space(50),detDataavi := Date(),limAvi(),oBrowseAvi:nLinhas:=1,oBrowseAvi:refresh(),getData:setFocus()}
   @ 165, 285 BUTTON btnFec PROMPT "Fechar/Sair"   SIZE 050, 012 OF oDlg ACTION {||oDlg:End() } PIXEL
   btnInc:setColor(0,16777215)
   btnNov:setColor(0,16777215)
   btnFec:setColor(0,16777215)
   btnAlt:setColor(0,16777215)
   btnDel:setColor(0,16777215)
   @ 035, 110 MSGET getNumero VAR cetNumeroavi SIZE 060, 010 OF oDlg READONLY COLORS 0, 16777215 PIXEL
   oBrowseAvi := TCBrowse():New( 180, 010, 330, 90,,{'Data','Historio','Debito','Credito'},{30,150,50,50},oDlg,,,,,{||},,oFont3,,,,,.F.,,.T.,,.F.,,, )
   oBrowseAvi:SetArray(aBrowseAvi)
   oBrowseAvi:bLDblClick:={|| oGet21:setFocus()}
   oBrowseAvi:bLine :={|| if (oBrowseAvi:nLen>0,{aBrowseAvi[oBrowseAvi:nAt,01],aBrowseAvi[oBrowseAvi:nAt,02],transform(aBrowseAvi[oBrowseAvi:nAt,03],"@E 99,999,999.99"),transform(aBrowseAvi[oBrowseAvi:nAt,04],"@E 99,999,999.99")},{"01/01/01"," Historico ",0,0})}
   cetNumeroavi :=Getmv("HT_AVILAN")+1
   ACTIVATE MSDIALOG oDlg
Return
static function incAvi()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: INCAVI()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   local nl:=6
   local linha:=""
   local linhas:={}
   local i
   linha:=""
   //trasnforma os gets em um vetor de linhas
   aAdd(linhas,cGet21)
   aAdd(linhas,cGet22)
   aAdd(linhas,cGet23)
   aAdd(linhas,cGet24)
   aAdd(linhas,cGet25)
   aAdd(linhas,cGet26)
   //Encontra a ultima linha
   for nl:=6 to 1 step -1
      if !empty(alltrim(linhas[nl]))
         exit
      endif
   next
   for i:=1 to nl
      linha+=alltrim(linhas[i])+CRLF
   next
   //Adiciona a linha já montada
   AAdd(aBrowseAvi,{DTOC(dGet1),linha,nGet3,nGet4})
   //Se for necessario aumentar o numero de linhas na celula do grid
   if (nl>oBrowseAvi:nLinhas)
      oBrowseAvi:nLinhas:=nl
   endif
   oBrowseAvi:aColSizes:={30,100,50,50}
   oBrowseAvi:Refresh()
return
static function limAvi()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: LIMAVI()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   cGet21 := space(44)
   cGet22 := space(44)
   cGet23 := space(44)
   cGet24 := space(44)
   cGet25 := space(44)
   cGet26 := space(44)
   nGet3 := 0
   nGet4 := 0
   dGet1 := Date()
return
static function ImpAvi()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: IMPAVI()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2       := "de acordo com os parametros informados pelo usuario."
   Local cDesc3       := "Para emitir AVISOS DE LANÇAMENTOS"
   Local cPict        := ""
   Local titulo       := "AVISOS DE LANÇAMENTOS"
   Local Cabec1       := ""
   Local Cabec2       := ""
   Local imprime      := .T.
   Local aOrd := {}
   Private nLin         := 80
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite           := 80
   Private tamanho          := "P"
   Private nomeprog         := "recibos.prw" // Coloque aqui o nome do programa para impressao no cabecalho
   Private nTipo            := 18
   Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey        := 0
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "recibo" // Coloque aqui o nome do arquivo usado para impressao em disco
   Private cString := ""
   wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({||RunAvi(Cabec1,Cabec2,Titulo,nLin)},Titulo)
return .t.
Static Function RunAvi(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: RUNAVI()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   local i :=1
   local j :=1
   local c :=1
   local totalcredito:=0.0
   local totaldebito :=0.0
   local linha,plinha
   SM0->(DbSeek(cEmpAnt+cFilAnt))
   cetNumeroavi:=Getmv("HT_AVILAN")+1
   Putmv("HT_AVILAN",cetNumeroavi)
   If nLin > 55
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
      nlin:=cabavilan(nlin)
   endif
   //          1         2         3         4         5         6         7
   //01234567890123456789012345678901234567890123456789012345678901234567890123456789
   @nlin,00 psay  "  Data  |                  Historico                 |  DEBITO    |  CREDITO   "; nlin+=1
   //11/11/11|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9,999,999.99|9,999,999.99
   //                                                      9,999,999.99 9,999,999,99
   @nlin,00 psay replicate("=",79); nlin+=1
   oBrowseAvi:gotop()
   for i:=1 to oBrowseAvi:nlen
      @nlin,00 psay padr(aBrowseAvi[i,01],8," ")
      linha:=aBrowseAvi[i,02]
      plinha:=""
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
         nlin:=cabavilan(nlin)
      Endif
      for j:=1 to len(alltrim(linha))
         If nLin > 55
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 8
            nlin:=cabavilan(nlin)
         Endif
         if substr(linha,j,1)=CHR(13)
            j++
            //verifico se é a ultima linha
            //para imprimir junto o valor
            if j<len(alltrim(linha))
               @nlin,08 psay "|"
               @nlin,09 psay plinha
               @nlin,53 psay "|            |"
            else
               @nlin,08 psay "|"+padr(plinha,44," ")+"|"
               @nlin,54 psay aBrowseAvi[i,03] picture "@E 9,999,999.99|"
               @nlin,67 psay aBrowseAvi[i,04] picture "@E 9,999,999.99"
            endif
            nlin++
            plinha:=""
         else
            if substr(linha,j,1)<>CHR(13) .and. substr(linha,j,1)<>CHR(10)
               plinha:=plinha+substr(linha,j,1)
            endif
         endif
      next
      totaldebito  +=aBrowseAvi[i,03]
      totalcredito +=aBrowseAvi[i,04]
      @nlin,00 psay replicate("-",79); nlin+=1
   next
   If nLin > 55
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif
   @nlin,44 psay  "TOTAIS: "
   @nlin,54 psay totaldebito  picture "@E 9,999,999.99"
   @nlin,67 psay totalcredito picture "@E 9,999,999.99"; nlin+=1
   @nlin,00 psay replicate("=",79); nlin+=2
   @nlin,47 psay DTOC(detDataavi); nlin+=1
   @nlin,45 psay "Atenciosamente "
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return .t.
//**************************************
User Function RecSer()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: RECSER()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local oFont1 := TFont():New("Courier New",,020,,.T.,,,,,.F.,.F.)
   Local oFont2 := TFont():New("Courier New",,018,,.T.,,,,,.F.,.F.)
   Local oButton1,oButton2,oButton3,oButton4,oButton5
   Local oSay2,oSay3,oSay4,oSay5,oSay6,oSay7,oSay8
   Local getZR2Emiss
   Local getZR2Placas
   Local getZR2RDD
   Local getZR2Rec1
   Local getZR2Rec2
   Local getZR2Tipo
   Local getZR2Valor
   Public cetZR2Placas := space(50)
   Public detZR2Emiss  := Date()
   Public cetZR2RDD    := space(50)
   Public cetZR2Rec1   := space(50)
   Public cetZR2Rec2   := space(50)
   Public cetZR2Tipo   := space(1)
   Public netZR2Valor  := 0
   Private oBrwSer
   SM0->(DbSeek(cEmpAnt+cFilAnt))
   cetZR2RDD:=SM0->M0_NOMECOM+space(50-len(SM0->M0_NOMECOM))
   Static oDlg
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: ODLG
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   DEFINE MSDIALOG oDlg TITLE "RECIBO DE SERVIÇOS-RECSER" FROM 000, 000  TO 550, 650 COLORS 0, 16777215 PIXEL
   @ 010, 189 SAY oSay2 PROMPT "Valor :   R$" SIZE 052, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 030, 022 SAY oSay7 PROMPT "Recebi de.........:" SIZE 080, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 050, 020 SAY oSay4 PROMPT "Correspondente a" SIZE 080, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 050, 116 SAY oSay8 PROMPT "[C]arregamento [D]escarregamento" SIZE 142, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 070, 020 SAY oSay3 PROMPT "Placas............:" SIZE 080, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 090, 020 SAY oSay5 PROMPT "Data da Emissão...:" SIZE 080, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 110, 020 SAY oSay6 PROMPT "Recebedor.........:" SIZE 080, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 010, 248 MSGET getZR2Valor VAR netZR2Valor SIZE 059, 010 OF oDlg PICTURE "@E 99,999.99" COLORS 0, 16777215 PIXEL
   @ 030, 100 MSGET getZR2RDD VAR cetZR2RDD SIZE 170, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 050, 100 MSGET getZR2Tipo VAR cetZR2Tipo SIZE 011, 010 OF oDlg PICTURE "!" VALID cetZR2Tipo$"CD" COLORS 0, 16777215 PIXEL
   @ 070, 100 MSGET getZR2Placas VAR cetZR2Placas SIZE 170, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 090, 100 MSGET getZR2Emiss VAR detZR2Emiss SIZE 063, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 110, 100 MSGET getZR2Rec1 VAR cetZR2Rec1 SIZE 170, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 120, 100 MSGET getZR2Rec2 VAR cetZR2Rec2 SIZE 170, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 145, 020 BUTTON oButton1 PROMPT "Gravar e Imprimir" SIZE 080, 015 OF oDlg FONT oFont2 ACTION {|| GravaSer() } PIXEL
   @ 145, 121 BUTTON oButton2 PROMPT "Novo Recibo" SIZE 080, 015 OF oDlg FONT oFont2 ACTION {|| LimpaSer() } PIXEL
   @ 145, 222 BUTTON oButton3 PROMPT "Fechar" SIZE 080, 015 OF oDlg FONT oFont2 ACTION {|| oDlg:End() } PIXEL
   @ 250, 008 BUTTON oButton4 PROMPT "Apagar Recibo" SIZE 080, 015 OF oDlg FONT oFont2;
   ACTION {||if(oBrwSer:oBrowse:nLen>0,DelSer(),alert("Tabela Vazia!"))} PIXEL
   @ 250, 113 BUTTON oButton5 PROMPT "Reimprimir Recibo" SIZE 080, 015 OF oDlg FONT oFont2;
   ACTION {||if(oBrwSer:oBrowse:nLen>0,ImpSer(xFilial("SE1")+ZR2->ZR2_NUM),alert("Tabela Vazia!"))} PIXEL
   dbSelectarea("ZR2")
   DBOrderNickname("ZR201")
   oBrwSer:= MsSelect():New( "ZR2","","",{;
   {"ZR2_FILIAL" ,"","FILIAL",""},;
   {"ZR2_NUM"  ,"","RECIBO",""},;
   {"ZR2_VALOR" ,"","VALOR",""},;
   {"ZR2_EMISS" ,"","DATA",""},;
   {"ZR2_RDD"  ,"","RECEBIDO DE",""},;
   {"ZR2_PLACAS" ,"","PLACAS",""},;
   {"ZR2_TIPO"  ,"","TIPO",""},;
   {"ZR2_REC1"  ,"","RECEBEDOR",""};
   },.F.,,{165,010,245,310},,, oDlg)
   ACTIVATE MSDIALOG oDlg CENTERED
return .T.
static function DelSer()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: DELSER()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   IF (ZR2->ZR2_FILIAL<>xFilial("SE1"))
      alert("TABELA VAZIA!")
      RETURN
   endif
   ZR2->( RecLock('ZR2',.f.))
   ZR2->( dbDelete() )
   ZR2->( MsUnlock() )
   ALERT("Recibo nº "+ZR2->ZR2_NUM+" APAGADO!")
   oBrwSer:oBrowse:ResetLen()
   oBrwSer:oBrowse:Refresh(.t.)
return .t.
static Function LimpaSer()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: LIMPASER()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   cetZR2Placas := space(50)
   detZR2Emiss  := Date()
   cetZR2RDD    := space(50)
   cetZR2Rec1   := space(50)
   cetZR2Rec2   := space(50)
   cetZR2Tipo   := space( 1)
   netZR2Valor  := 0
   SM0->(DbSeek(cEmpAnt+cFilAnt))
   cetZR2RDD:=SM0->M0_NOMECOM+space(50-len(SM0->M0_NOMECOM))
return .t.
static function GravaSer()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: GRAVASER()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   local cetRecibo
   if (empty(netZR2Valor) .or. empty(cetZR2RDD) .or. empty(cetZR2Tipo) .or. empty(cetZR2Placas) .or. empty(detZR2Emiss) .or. empty(cetZR2Rec1))
      alert("Confira. Campos incompletos!")
      return
   endif
   dbSelectarea("ZR2")
   DBOrderNickname("ZR201")
   cetRecibo:=GetSx8Num("ZR2","ZR2_NUM")
   Reclock("ZR2",.T.)
   ZR2->ZR2_FILIAL:=xFilial("SE1")
   ZR2->ZR2_NUM :=cetRecibo
   ZR2->ZR2_VALOR := netZR2Valor
   ZR2->ZR2_RDD   := cetZR2RDD
   ZR2->ZR2_TIPO  := cetZR2Tipo
   ZR2->ZR2_PLACAS:= cetZR2Placas
   ZR2->ZR2_EMISS := detZR2Emiss
   ZR2->ZR2_REC1  := cetZR2Rec1
   ZR2->ZR2_REC2  := cetZR2Rec2
   MsUnlock()
   ConfirmSx8()
   ALERT("Imprimindo Recibo nº "+cetRecibo+"!")
   ImpSer(xFilial("SE1")+cetRecibo)
   LimpaSer()
   oBrwSer:oBrowse:ResetLen()
   oBrwSer:oBrowse:Refresh(.t.)
return .t.
static function ImpSer(codigo)
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: IMPSER(CODIGO)
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2       := "de acordo com os parametros informados pelo usuario."
   Local cDesc3       := "Para emitir RECIBO DE SERVIÇOS"
   Local cPict        := ""
   Local titulo       := "RECIBO DE SERVIÇOS"
   Local nLin         := 80
   Local Cabec1       := ""
   Local Cabec2       := ""
   Local imprime      := .T.
   Local aOrd := {}
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite           := 80
   Private tamanho          := "P"
   Private nomeprog         := "recibos.prw" // Coloque aqui o nome do programa para impressao no cabecalho
   Private nTipo            := 18
   Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey        := 0
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "recibo" // Coloque aqui o nome do arquivo usado para impressao em disco
   Private cString := "ZR2"
   dbSelectArea("ZR2")
   DBOrderNickname("ZR201")
   IF (ZR2->ZR2_FILIAL<>xFilial("SE1"))
      alert("TABELA VAZIA!")
      RETURN
   endif
   wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunSer(Cabec1,Cabec2,Titulo,nLin,codigo) },Titulo)
return .t.
Static Function RunSer(Cabec1,Cabec2,Titulo,nLin,codigo)
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: RUNSER(CABEC1,
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   dbSelectarea("ZR2")
   DBOrderNickname("ZR201")
   dbseek(codigo)
   if !found()
      alert("Recibo não foi gravado corretamente!")
      return
   endif
   SM0->(DbSeek(cEmpAnt+cFilAnt))
   Reclock("ZR2",.F.)
   // SetRegua(RecCount())
   // Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nlin:=1
   @nlin,00 psay replicate("-",79); nlin+=1
   @nlin,00 psay "Empresa..: " + ALLTRIM(SM0->M0_NOMECOM);   nlin+=1
   @nlin,00 psay "C.N.P.J. : " + AllTrim(SM0->M0_CGC)
   @nlin,40 psay "Insc.est.: " + AllTrim(SM0->M0_INSC);   nlin+=1
   @nlin,00 psay "Endereco.: " + AllTrim(SM0->M0_ENDCOB) + " - Bairro: " + AllTrim(SM0->M0_BAIRCOB)  ;   nlin+=1
   @nlin,00 psay "Fone/Fax.: " + AllTrim(SM0->M0_TEL) + " - CEP: " + AllTrim(SM0->M0_CEPCOB)
   @nlin,40 psay "Cidade...: " + AllTrim(SM0->M0_CIDCOB)+ " - UF: " + AllTrim(SM0->M0_ESTCOB);   nlin+=1
   @nlin,00 psay replicate("-",79); nlin+=1
   @nlin,00 psay padc("RECIBO DE SERVIÇOS",79); nlin+=2
   @nlin,00 psay "R E C I B O    Nro.: "+ZR2->ZR2_NUM; nlin+=2
   @nlin,55 psay "(R$"+alltrim(transform(ZR2->ZR2_VALOR,"@E 999,999,999.99"))+")"; nlin+=2
   @nlin,00 psay "Recebi(emos) de "+padr(alltrim(ZR2->ZR2_RDD),46,"*")
   @nlin,63 psay "a importancia de " ; nlin+=1
   @nlin,00 psay padr(alltrim(EXTENSO(ZR2->ZR2_VALOR)),79,"*"); nlin+=1
   @nlin,00 psay "correspondente a "+if(ZR2->ZR2_TIPO=="C","CARREGAMENTO","DESCARREGAMENTO")+" de caminhão com a(s) seguinte(s) placa(s):"; nlin+=1
   @nlin,00 psay padr(alltrim(ZR2->ZR2_PLACAS),79,"*"); nlin+=2
   @nlin,30 psay ZR2->ZR2_EMISS; nlin+=2
   @nlin,30 psay replicate("_",len(alltrim(ZR2->ZR2_REC1))); nlin+=1
   @nlin,30 psay alltrim(ZR2->ZR2_REC1); nlin+=1
   @nlin,30 psay alltrim(ZR2->ZR2_REC2); nlin+=1
   MsUnlock()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return .t.
//**************************************
User Function RecSal()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: RECSAL()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local oFont1 := TFont():New("Courier New",,020,,.T.,,,,,.F.,.F.)
   Local oFont2 := TFont():New("Courier New",,018,,.T.,,,,,.F.,.F.)
   Local getZR3Data
   Local getZR3RB1
   Local getZR3RB2
   Local getZR3RC1
   Local getZR3RDC
   Local getZR3RDD
   Local getZR3RC2
   Local getZR3RC3
   Local getZR3Valor
   Local oButton1,oButton2,oButton3,oButton4,oButton5
   Local oSay2,oSay3,oSay4,oSay5,oSay6,oSay7
   Public detZR3Data:= Date()
   Public cetZR3RB1 := space(50)
   Public cetZR3RB2 := space(50)
   Public cetZR3RC1 := space(50)
   Public cetZR3RDC := space(50)
   Public cetZR3RDD := space(50)
   Public cetZR3RC2:= space(50)
   Public cetZR3RC3:= space(50)
   Public netZR3Valor:= 0
   Private oBrwSal
   Static oDlg
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: ODLG
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   SM0->(DbSeek(cEmpAnt+cFilAnt))
   cetZR3RDD:=SM0->M0_NOMECOM+space(50-len(SM0->M0_NOMECOM))
   DEFINE MSDIALOG oDlg TITLE "RECIBO DE ADIANTAMENTO DE SALÁRIO-RECSAL" FROM 000, 000  TO 550, 650 COLORS 0, 16777215 PIXEL
   @ 010, 170 SAY oSay2 PROMPT "Valor :   R$"     SIZE 052, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 090, 010 SAY oSay3 PROMPT "Descontar em........:" SIZE 086, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 050, 010 SAY oSay4 PROMPT "Correspondente a ...:" SIZE 086, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 110, 010 SAY oSay5 PROMPT "Data da Emissão.....:" SIZE 086, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 130, 010 SAY oSay6 PROMPT "Recebedor...........:" SIZE 086, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 030, 010 SAY oSay7 PROMPT "Recebi(emos) de.....:" SIZE 086, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 010, 228 MSGET getZR3Valor VAR netZR3Valor SIZE 071, 010 OF oDlg PICTURE "@E 99,999.99" COLORS 0, 16777215 PIXEL
   @ 030, 096 MSGET getZR3RDD VAR cetZR3RDD SIZE 170, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 050, 096 MSGET getZR3RC1 VAR cetZR3RC1 SIZE 170, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 060, 096 MSGET getZR3RC2 VAR cetZR3RC2 SIZE 170, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 070, 096 MSGET getZR3RC3 VAR cetZR3RC3 SIZE 170, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 090, 096 MSGET getZR3RDC VAR cetZR3RDC SIZE 170, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 110, 096 MSGET getZR3Data VAR detZR3Data SIZE 054, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 130, 096 MSGET getZR3RB1 VAR cetZR3RB1 SIZE 170, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 140, 096 MSGET getZR3RB2 VAR cetZR3RB2 SIZE 170, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 166, 008 BUTTON oButton1 PROMPT "Gravar e Imprimir" SIZE 080, 015 OF oDlg FONT oFont2 ACTION {|| GravaSal() } PIXEL
   @ 166, 113 BUTTON oButton2 PROMPT "Novo Recibo" SIZE 080, 015 OF oDlg FONT oFont2 ACTION {|| LimpaSal() } PIXEL
   @ 166, 218 BUTTON oButton3 PROMPT "Fechar" SIZE 080, 015 OF oDlg FONT oFont2 ACTION {|| oDlg:End() } PIXEL
   @ 255, 008 BUTTON oButton4 PROMPT "Apagar Recibo" SIZE 080, 015 OF oDlg FONT oFont2;
   ACTION {||if(oBrwSal:oBrowse:nLen>0,DelSal(),alert("Tabela Vazia!"))} PIXEL
   @ 255, 113 BUTTON oButton5 PROMPT "Reimprimir Recibo" SIZE 080, 015 OF oDlg FONT oFont2;
   ACTION {||if(oBrwSal:oBrowse:nLen>0,ImpSal(xFilial("SE1")+ZR3->ZR3_NUM),alert("Tabela Vazia!"))} PIXEL
   oBrwSal:= MsSelect():New( "ZR3","","",{;
   {"ZR3_FILIAL" ,"","FILIAL",""},;
   {"ZR3_NUM"  ,"","RECIBO",""},;
   {"ZR3_VALOR" ,"","VALOR",""},;
   {"ZR3_DATA"  ,"","DATA",""},;
   {"ZR3_RDD"  ,"","RECEBIDO DE",""},;
   {"ZR3_RC1"  ,"","CORRESPONDENTE",""},;
   {"ZR3_RDC"  ,"","DESCONTAR EM",""},;
   {"ZR3_RB1"  ,"","RECEBEDOR",""};
   },.F.,,{190,010,250,300},,, oDlg)
   ACTIVATE MSDIALOG oDlg CENTERED
return .T.
static function DelSal()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: DELSAL()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   IF (ZR3->ZR3_FILIAL<>xFilial("SE1"))
      alert("TABELA VAZIA!")
      RETURN
   endif
   ZR3->( RecLock( 'ZR3', .f. ) )
   ZR3->( dbDelete() )
   ZR3->( MsUnlock() )
   ALERT("Recibo nº "+ZR3->ZR3_NUM+" APAGADO!")
   oBrwSal:oBrowse:ResetLen()
   oBrwSal:oBrowse:Refresh(.t.)
return .t.
static function GravaSal()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: GRAVASAL()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   local cetRecibo
   if (empty(netZR3Valor) .or. empty(cetZR3RDD) .or. empty(cetZR3RC1) .or. empty(cetZR3RDC) .or. empty(cetZR3RB1) .or. empty(detZR3Data))
      alert("Confira. Campos incompletos!")
      return
   endif
   dbSelectarea("ZR3")
   cetRecibo:=GetSx8Num("ZR3","ZR3_NUM")
   Reclock("ZR3",.T.)
   ZR3->ZR3_FILIAL:=xFilial("SE1")
   ZR3->ZR3_NUM :=cetRecibo
   ZR3->ZR3_VALOR :=netZR3Valor
   ZR3->ZR3_RDD :=cetZR3RDD
   ZR3->ZR3_RC1  :=cetZR3RC1
   ZR3->ZR3_RC2  :=cetZR3RC2
   ZR3->ZR3_RC3  :=cetZR3RC3
   ZR3->ZR3_RDC   :=cetZR3RDC
   ZR3->ZR3_RB1 :=cetZR3RB1
   ZR3->ZR3_RB2 :=cetZR3RB2
   ZR3->ZR3_DATA :=detZR3Data
   MsUnlock()
   ConfirmSx8()
   ALERT("Imprimindo Recibo nº "+cetRecibo+"!")
   ImpSal(xFilial("SE1")+cetRecibo)
   LimpaSal()
   oBrwSal:oBrowse:ResetLen()
   oBrwSal:oBrowse:Refresh(.t.)
return .t.
static Function LimpaSal
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: LIMPASAL
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   detZR3Data:= Date()
   cetZR3RB1 := space(50)
   cetZR3RB2 := space(50)
   cetZR3RC1 := space(50)
   cetZR3RDC := space(50)
   cetZR3RDD := space(50)
   cetZR3RC2:= space(50)
   cetZR3RC3:= space(50)
   netZR3Valor:= 0
   SM0->(DbSeek(cEmpAnt+cFilAnt))
   cetZR3RDD:=SM0->M0_NOMECOM+space(50-len(SM0->M0_NOMECOM))
return .t.
static function ImpSal(codigo)
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: IMPSAL(CODIGO)
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2       := "de acordo com os parametros informados pelo usuario."
   Local cDesc3       := "Para emitir RECIBO DE ADIANTAMENTO DE SALARIO"
   Local cPict        := ""
   Local titulo       := "RECIBO DE ADIANTAMENTO DE SALARIO"
   Local nLin         := 80
   Local Cabec1       := ""
   Local Cabec2       := ""
   Local imprime      := .T.
   Local aOrd := {}
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite           := 80
   Private tamanho          := "P"
   Private nomeprog         := "recibos.prw" // Coloque aqui o nome do programa para impressao no cabecalho
   Private nTipo            := 18
   Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey        := 0
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "recibo" // Coloque aqui o nome do arquivo usado para impressao em disco
   Private cString := "ZR3"
   dbSelectArea("ZR3")
   DBOrderNickname("ZR301")
   IF (ZR3->ZR3_FILIAL<>xFilial("SE1"))
      alert("TABELA VAZIA!")
      RETURN
   endif
   wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunSal(Cabec1,Cabec2,Titulo,nLin,codigo) },Titulo)
return .t.
Static Function RunSal(Cabec1,Cabec2,Titulo,nLin,codigo)
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: RUNSAL(CABEC1,
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   dbSelectarea("ZR3")
   DBOrderNickname("ZR301")
   dbseek(codigo)
   if !found()
      alert("Recibo não foi gravado corretamente!")
      return
   endif
   SM0->(DbSeek(cEmpAnt+cFilAnt))
   Reclock("ZR3",.F.)
   // SetRegua(RecCount())
   // Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nlin:=1
   @nlin,00 psay replicate("-",79); nlin+=1
   @nlin,00 psay "Empresa..: " + ALLTRIM(SM0->M0_NOMECOM);   nlin+=1
   @nlin,00 psay "C.N.P.J. : " + AllTrim(SM0->M0_CGC)
   @nlin,40 psay "Insc.est.: " + AllTrim(SM0->M0_INSC);   nlin+=1
   @nlin,00 psay "Endereco.: " + AllTrim(SM0->M0_ENDCOB) + " - Bairro: " + AllTrim(SM0->M0_BAIRCOB)  ;   nlin+=1
   @nlin,00 psay "Fone/Fax.: " + AllTrim(SM0->M0_TEL) + " - CEP: " + AllTrim(SM0->M0_CEPCOB)
   @nlin,40 psay "Cidade...: " + AllTrim(SM0->M0_CIDCOB)+ " - UF: " + AllTrim(SM0->M0_ESTCOB);   nlin+=1
   @nlin,00 psay replicate("-",79); nlin+=2
   @nlin,00 psay padc("RECIBO DE ADIANTAMENTO DE SALARIO",79); nlin+=2
   @nlin,00 psay "R E C I B O    Nro.: "+ZR3->ZR3_NUM; nlin+=2
   @nlin,55 psay "(R$"+alltrim(transform(ZR3->ZR3_VALOR,"@E 999,999,999.99"))+")"; nlin+=2
   @nlin,00 psay " Recebi(emos) de "+padr(alltrim(ZR3->ZR3_RDD),50,"*")
   @nlin,67 psay " o valor de " ; nlin+=1
   @nlin,00 psay padr(alltrim(EXTENSO(ZR3->ZR3_VALOR)),79,"*"); nlin+=1
   @nlin,00 psay "correspondente a:"+ alltrim(ZR3->ZR3_RC1);nlin+=1
   if !empty(alltrim(ZR3->ZR3_RC2))
      @nlin,17 psay alltrim(ZR3->ZR3_RC2); nlin+=1
   endif
   if !empty(alltrim(ZR3->ZR3_RC3))
      @nlin,17 psay alltrim(ZR3->ZR3_RC3); nlin+=1
   endif
   @nlin,00 psay "cujo valor autorizo que seja descontado do meu salario do mes de :"; nlin+=1
   @nlin,01 psay alltrim(ZR3->ZR3_RDC); nlin+=2
   @nlin,30 psay DTOC(ZR3->ZR3_DATA); nlin+=3
   @nlin,30 psay replicate("_",len(alltrim(ZR3->ZR3_RB1))); nlin+=1
   @nlin,30 psay alltrim(ZR3->ZR3_RB1); nlin+=1
   @nlin,30 psay alltrim(ZR3->ZR3_RB2); nlin+=1
   MsUnlock()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return .t.
//**************************************
User Function RecAvu()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: RECAVU()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local oFont1 := TFont():New("Courier New",,020,,.T.,,,,,.F.,.F.)
   Local oFont2 := TFont():New("Courier New",,018,,.T.,,,,,.F.,.F.)
   Local getData
   Local getRB1
   Local getRB2
   Local getRC1
   Local getRDC
   Local getRDD
   Local getRC2
   Local getRC3
   Local getValor
   Local oButton1,oButton2,oButton3,oButton4,oButton5
   Local oSay2,oSay3,oSay4,oSay5,oSay6,oSay7
   Public detData:= Date()
   Public cetRB1 := space(50)
   Public cetRB2 := space(50)
   Public cetRC1 := space(50)
   Public cetRDC := space(50)
   Public cetRDD := space(50)
   Public cetRC2:= space(50)
   Public cetRC3:= space(50)
   Public netValor:= 0
   Private oBrwAvu
   Static oDlg
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: ODLG
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   SM0->(DbSeek(cEmpAnt+cFilAnt))
   cetRDD:=SM0->M0_NOMECOM+space(50-len(SM0->M0_NOMECOM))
   DEFINE MSDIALOG oDlg TITLE  "RECIBO AVULSO-RECAVU" FROM 000, 000  TO 550, 650 COLORS 0, 16777215 PIXEL
   @ 010, 170 SAY oSay2 PROMPT "Valor :   R$" SIZE 052, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 090, 010 SAY oSay3 PROMPT "Documento...........:" SIZE 086, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 050, 010 SAY oSay4 PROMPT "Correspondente a ...:" SIZE 086, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 110, 010 SAY oSay5 PROMPT "Data da Emissão.....:" SIZE 086, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 130, 010 SAY oSay6 PROMPT "Recebedor...........:" SIZE 086, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 030, 010 SAY oSay7 PROMPT "Recebi(emos) de.....:" SIZE 086, 007 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 010, 228 MSGET getValor VAR netValor SIZE 071, 010 OF oDlg PICTURE "@E 999,999.99" COLORS 0, 16777215 PIXEL
   @ 030, 100 MSGET getRDD VAR cetRDD SIZE 160, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 050, 100 MSGET getRC1 VAR cetRC1 SIZE 160, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 060, 100 MSGET getRC2 VAR cetRC2 SIZE 160, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 070, 100 MSGET getRC3 VAR cetRC3 SIZE 160, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 090, 100 MSGET getRDC VAR cetRDC SIZE 160, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 110, 100 MSGET getData VAR detData SIZE 054, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 130, 100 MSGET getRB1 VAR cetRB1 SIZE 160, 010 OF oDlg F3 "SA2RC" VALID len(padr(cetRB2:=sa2->a2_cgc,50))>0 COLORS 0, 16777215 PIXEL
   @ 140, 100 MSGET getRB2 VAR cetRB2 SIZE 160, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 160, 008 BUTTON oButton1 PROMPT "Gravar e Imprimir" SIZE 080, 015 OF oDlg FONT oFont2 ACTION {|| GravaAvu() } PIXEL
   @ 160, 113 BUTTON oButton2 PROMPT "Novo Recibo" SIZE 080, 015 OF oDlg FONT oFont2 ACTION {|| LimpaAvu() } PIXEL
   @ 160, 218 BUTTON oButton3 PROMPT "Fechar" SIZE 080, 015 OF oDlg FONT oFont2 ACTION {|| oDlg:End() } PIXEL
   @ 255, 008 BUTTON oButton4 PROMPT "Apagar Recibo" SIZE 080, 015 OF oDlg FONT oFont2;
   ACTION {||if(oBrwAvu:oBrowse:nLen>0,DelAvu(),alert("Tabela Vazia!"))} PIXEL
   @ 255, 113 BUTTON oButton5 PROMPT "Reimprimir Recibo" SIZE 080, 015 OF oDlg FONT oFont2;
   ACTION {||if(oBrwAvu:oBrowse:nLen>0,ImpAvu(xFilial("SE1")+ZR4->ZR4_NUM),alert("Tabela Vazia!"))} PIXEL
   dbSelectarea("ZR4")
   DBOrderNickname("ZR401")
   oBrwAvu:= MsSelect():New( "ZR4","","",{;
   {"ZR4_FILIAL" ,"","FILIAL",""},;
   {"ZR4_NUM"  ,"","RECIBO",""},;
   {"ZR4_VALOR" ,"","VALOR   ",""},;
   {"ZR4_DATA"  ,"","DATA",""},;
   {"ZR4_RDD"  ,"","RECEBIDO DE",""},;
   {"ZR4_RC1"  ,"","CORRESPONDENTE",""},;
   {"ZR4_RDC"  ,"","DOCUMENTO",""},;
   {"ZR4_RB1"  ,"","RECEBEDOR",""};
   },.F.,,{180,010,250,300},,, oDlg)
   oBrwAvu:oBrowse:Refresh(.t.)
   oBrwAvu:oBrowse:ResetLen()
   ACTIVATE MSDIALOG oDlg CENTERED
return .T.
static function DelAvu()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: DELAVU()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   IF (ZR4->ZR4_FILIAL<>xFilial("SE1"))
      alert("TABELA VAZIA!")
      RETURN
   endif
   ZR4->( RecLock( 'ZR4', .f. ) )
   ZR4->( dbDelete() )
   ZR4->( MsUnlock() )
   ALERT("Recibo nº "+ZR4->ZR4_NUM+" APAGADO!")
   oBrwAvu:oBrowse:Refresh(.t.)
   oBrwAvu:oBrowse:ResetLen()
return .t.
static function GravaAvu()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: GRAVAAVU()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   local cetRecibo
   if (empty(netValor) .or. empty(cetRDD) .or. empty(cetRC1) .or. empty(cetRB1) .or. empty(detData))
      alert("Confira. Campos incompletos!")
      return
   endif
   dbSelectarea("ZR4")
   DBOrderNickname("ZR401")
   cetRecibo:=GetSx8Num("ZR4","ZR4_NUM")
   Reclock("ZR4",.T.)
   ZR4->ZR4_FILIAL:=xFilial("SE1")
   ZR4->ZR4_NUM :=cetRecibo
   ZR4->ZR4_VALOR :=netValor
   ZR4->ZR4_RDD :=cetRDD
   ZR4->ZR4_RC1  :=cetRC1
   ZR4->ZR4_RC2  :=cetRC2
   ZR4->ZR4_RC3  :=cetRC3
   ZR4->ZR4_RDC   :=cetRDC
   ZR4->ZR4_RB1 :=cetRB1
   ZR4->ZR4_RB2 :=cetRB2
   ZR4->ZR4_DATA :=detData
   MsUnlock()
   ConfirmSx8()
   ALERT("Imprimindo Recibo nº "+cetRecibo+"!")
   ImpAvu(xFilial("SE1")+cetRecibo)
   LimpaAvu()
   oBrwAvu:oBrowse:Refresh(.t.)
   oBrwAvu:oBrowse:ResetLen()
return .t.
static function ImpAvu(codigo)
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: IMPAVU(CODIGO)
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2       := "de acordo com os parametros informados pelo usuario."
   Local cDesc3       := "Para emitir RECIBO AVULSO"
   Local cPict        := ""
   Local titulo       := "RECIBO AVULSO"
   Local nLin         := 80
   Local Cabec1       := ""
   Local Cabec2       := ""
   Local imprime      := .T.
   Local aOrd := {}
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite           := 80
   Private tamanho          := "P"
   Private nomeprog         := "recibos.prw" // Coloque aqui o nome do programa para impressao no cabecalho
   Private nTipo            := 18
   Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey        := 0
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "recibo" // Coloque aqui o nome do arquivo usado para impressao em disco
   Private cString := "ZR4"
   dbSelectArea("ZR4")
   DBOrderNickname("ZR401")
   IF (ZR4->ZR4_FILIAL<>xFilial("SE1"))
      alert("TABELA VAZIA!")
      RETURN
   endif
   wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunAvu(Cabec1,Cabec2,Titulo,nLin,codigo) },Titulo)
return .t.
Static Function RunAvu(Cabec1,Cabec2,Titulo,nLin,codigo)
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: RUNAVU(CABEC1,
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   dbSelectarea("ZR4")
   DBOrderNickname("ZR401")
   dbseek(codigo)
   if !found()
      alert("Recibo não foi gravado corretamente!")
      return
   endif
   SM0->(DbSeek(cEmpAnt+cFilAnt))
   Reclock("ZR4",.F.)
   // SetRegua(RecCount())
   //   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nlin:=1
   valorex:=alltrim(EXTENSO(ZR4->ZR4_VALOR))
   valorex:=valorex+replicate(" *",(158-len(valorex))/2)
   @nlin,00 psay replicate("-",79); nlin+=1
   @nlin,00 psay "Empresa..: " + ALLTRIM(SM0->M0_NOMECOM);   nlin+=1
   @nlin,00 psay "C.N.P.J. : " + AllTrim(SM0->M0_CGC)
   @nlin,40 psay "Insc.est.: " + AllTrim(SM0->M0_INSC);   nlin+=1
   @nlin,00 psay "Endereco.: " + AllTrim(SM0->M0_ENDCOB) + " - Bairro: " + AllTrim(SM0->M0_BAIRCOB)  ;   nlin+=1
   @nlin,00 psay "Fone/Fax.: " + AllTrim(SM0->M0_TEL) + " - CEP: " + AllTrim(SM0->M0_CEPCOB)
   @nlin,40 psay "Cidade...: " + AllTrim(SM0->M0_CIDCOB)+ " - UF: " + AllTrim(SM0->M0_ESTCOB);   nlin+=1
   @nlin,00 psay replicate("-",79); nlin+=2
   @nlin,00 psay padc("RECIBO AVULSO",79); nlin+=2
   @nlin,00 psay "R E C I B O    Nro.: "+ZR4->ZR4_NUM; nlin+=2
   @nlin,55 psay "(R$"+alltrim(transform(ZR4->ZR4_VALOR,"@E 999,999,999.99"))+")"; nlin+=2
   @nlin,00 psay "Recebi(emos) de "+padr(alltrim(ZR4->ZR4_RDD),50,"*")
   @nlin,67 psay " o valor de " ; nlin+=1
   @nlin,00 psay memoline(valorex,79,1); nlin+=1
   @nlin,00 psay memoline(valorex,79,2); nlin+=1
   @nlin,00 psay "correspondente a "+ alltrim(ZR4->ZR4_RC1);nlin+=1
   if !empty(alltrim(ZR4->ZR4_RC2))
      @nlin,17 psay alltrim(ZR4->ZR4_RC2); nlin+=1
   endif
   if !empty(alltrim(ZR4->ZR4_RC3))
      @nlin,17 psay alltrim(ZR4->ZR4_RC3); nlin+=1
   endif
   @nlin,00 psay "Pelo que passo(amos) o presente recibo dando quitacao." ; nlin+=1
   @nlin,00 psay "Documento : " + alltrim(ZR4->ZR4_RDC); nlin+=2
   @nlin,30 psay DTOC(ZR4->ZR4_DATA); nlin+=3
   @nlin,30 psay replicate("_",len(alltrim(ZR4->ZR4_RB1))); nlin+=1
   @nlin,30 psay alltrim(ZR4->ZR4_RB1); nlin+=1
   @nlin,30 psay alltrim(ZR4->ZR4_RB2); nlin+=1
   MsUnlock()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return .t.
static Function LimpaAvu
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: LIMPAAVU
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   detData:= Date()
   cetRB1 := space(50)
   cetRB2 := space(50)
   cetRC1 := space(50)
   cetRDC := space(50)
   cetRDD := space(50)
   cetRC2:= space(50)
   cetRC3:= space(50)
   netValor:= 0
   SM0->(DbSeek(cEmpAnt+cFilAnt))
   cetRDD:=SM0->M0_NOMECOM+space(50-len(SM0->M0_NOMECOM))
return .t.
//**************************************
User Function RecInd()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: RECIND()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local oButton1,oButton2,oButton3,oButton4,oButton5
   Local oFont1 := TFont():New("Courier New",,022,,.T.,,,,,.F.,.F.)
   Local oFont2 := TFont():New("Courier New",,019,,.T.,,,,,.F.,.F.)
   Local oSay2,oSay3,oSay4,oSay5,oSay6,oSay7,oSay8,oSay9
   public getConhecimento
   public getDataEntrada
   public getDataRecebimento
   public getDataSaida
   public getRecebedor
   public getValorUFIR
   public cFilial := space(2)
   public cetConhecimento := space(9)
   public detDataEntrada := Date()
   public detDataRecebimento := Date()
   public detDataSaida := Date()
   public cetRecebedor := space(50)
   public netValorUFIR := 16.57
   Private oBrwInd
   Static oDlg
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: ODLG
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   DEFINE MSDIALOG oDlg TITLE "RECIBO DE INDENIZAÇÃO DE DESPESAS-RECIND" FROM 000, 000  TO 550, 650 COLORS 0, 16777215 PIXEL
   @ 010, 015 SAY oSay4 PROMPT "Conhecimento Nº.:" SIZE 080, 010 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 030, 015 SAY oSay8 PROMPT "Data de Saída...:" SIZE 080, 010 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 050, 015 SAY oSay6 PROMPT "Data de Chegada.:" SIZE 080, 010 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 070, 015 SAY oSay3 PROMPT "Valor da diária.:" SIZE 080, 010 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 090, 015 SAY oSay5 PROMPT "Recebedor.......:" SIZE 080, 010 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 110, 015 SAY oSay9 PROMPT "Data Recebimento:" SIZE 080, 010 OF oDlg FONT oFont2 COLORS 0, 16777215 PIXEL
   @ 010, 100 MSGET getConhecimento VAR cetConhecimento SIZE 070, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 030, 100 MSGET getDataSaida VAR detDataSaida SIZE 070, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 050, 100 MSGET getDataEntrada VAR detDataEntrada SIZE 070, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 070, 100 MSGET getValorUFIR VAR netValorUFIR SIZE 070, 010 OF oDlg PICTURE "@E 99,999.99" COLORS 0, 16777215 PIXEL
   @ 090, 100 MSGET getRecebedor VAR cetRecebedor SIZE 160, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 110, 100 MSGET getDataRecebimento VAR detDataRecebimento SIZE 070, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 130, 015 BUTTON oButton1 PROMPT "Salvar e Imprimir" SIZE 085, 015 OF oDlg FONT oFont2 ACTION GravaInd() PIXEL
   @ 130, 120 BUTTON oButton2 PROMPT "Novo Recibo" SIZE 085, 015 OF oDlg FONT oFont2 ACTION LimpaInd() PIXEL
   @ 130, 220 BUTTON oButton3 PROMPT "Fechar" SIZE 085, 015 OF oDlg FONT oFont2 ACTION {|| oDlg:End() } PIXEL
   @ 255, 008 BUTTON oButton4 PROMPT "Apagar Recibo" SIZE 080, 015 OF oDlg FONT oFont2;
   ACTION {||if(oBrwInd:oBrowse:nLen>0,DelInd(),alert("Tabela Vazia!"))} PIXEL
   @ 255, 113 BUTTON oButton5 PROMPT "Reimprimir Recibo" SIZE 080, 015 OF oDlg FONT oFont2;
   ACTION {||if(oBrwInd:oBrowse:nLen>0,ImpInd(xFilial("SE1")+ZR1->ZR1_NUM),alert("Tabela Vazia!"))} PIXEL
   oBrwInd:= MsSelect():New( "ZR1","","",{;
   {"ZR1_FILIAL" ,"","FILIAL",""},;
   {"ZR1_NUM"  ,"","RECIBO",""},;
   {"ZR1_VUFI"  ,"","DIARIA",""},;
   {"ZR1_DSAI"  ,"","SAIDA",""},;
   {"ZR1_DCHE"  ,"","CHEGADA",""},;
   {"ZR1_CTRN"  ,"","CONHECIMENTO",""},;
   {"ZR1_EMISS" ,"","EMISSAO",""},;
   {"ZR1_RECEB" ,"","RECEBEDOR",""};
   },.F.,,{150,010,250,310},,,oDlg)
   ACTIVATE MSDIALOG oDlg CENTERED
return .T.
static function DelInd()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: DELIND()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   IF (ZR1->ZR1_FILIAL<>xFilial("SE1"))
      alert("TABELA VAZIA!")
      RETURN
   endif
   ZR1->( RecLock( 'ZR1', .f. ) )
   ZR1->( dbDelete() )
   ZR1->( MsUnlock() )
   ALERT("Recibo nº "+ZR1->ZR1_NUM+" APAGADO!")
   oBrwInd:oBrowse:ResetLen()
   oBrwInd:oBrowse:Refresh(.t.)
return .t.
static function GravaInd()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: GRAVAIND()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   local cetRecibo
   if (empty(cetConhecimento) .or. empty(detDataEntrada) .or. empty(detDataRecebimento) .or. empty(detDataSaida) .or. empty(cetRecebedor) .or. empty(netValorUFIR))
      alert("Confira. Campos incompletos!")
      return
   endif
   dbSelectarea("ZR1")
   cetRecibo:=GetSx8Num("ZR1","ZR1_NUM")
   Reclock("ZR1",.T.)
   ZR1->ZR1_FILIAL:=xFilial("SE1")
   ZR1->ZR1_CTRN:=cetConhecimento
   ZR1->ZR1_DCHE:=detDataEntrada
   ZR1->ZR1_EMISS:=detDataRecebimento
   ZR1->ZR1_DSAI:=detDataSaida
   ZR1->ZR1_RECEB:=cetRecebedor
   ZR1->ZR1_NUM:=cetRecibo
   ZR1->ZR1_VUFI:=netValorUFIR
   MsUnlock()
   ConfirmSx8()
   ALERT("Imprimindo Recibo nº "+cetRecibo+"!")
   ImpInd(xFilial("SE1")+cetRecibo)
   LimpaInd()
   oBrwInd:oBrowse:ResetLen()
   oBrwInd:oBrowse:Refresh(.t.)
return .t.
static function ImpInd(codigo)
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: IMPIND(CODIGO)
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2       := "de acordo com os parametros informados pelo usuario."
   Local cDesc3       := "Para emitir recibo de INDENIZAÇÃO DE DESPESAS"
   Local cPict        := ""
   Local titulo       := "RECIBO DE INDENIZAÇÃO DE DESPESAS"
   Local nLin         := 80
   Local Cabec1       := ""
   Local Cabec2       := ""
   Local imprime      := .T.
   Local aOrd := {}
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite           := 80
   Private tamanho          := "P"
   Private nomeprog         := "recibos.prw" // Coloque aqui o nome do programa para impressao no cabecalho
   Private nTipo            := 18
   Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey        := 0
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "recibo" // Coloque aqui o nome do arquivo usado para impressao em disco
   Private cString := "ZR1"
   IF (ZR1->ZR1_FILIAL<>xFilial("SE1"))
      alert("TABELA VAZIA!")
      RETURN
   endif
   wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunInd(Cabec1,Cabec2,Titulo,nLin,codigo) },Titulo)
return .t.
Static Function RunInd(Cabec1,Cabec2,Titulo,nLin,codigo)
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: RUNIND(CABEC1,
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   dbSelectarea("ZR1")
   DBOrderNickname("ZR101")
   dbseek(codigo)
   if !found()
      alert("Recibo não foi gravado corretamente!")
      return
   endif
   SM0->(DbSeek(cEmpAnt+cFilAnt))
   Reclock("ZR1",.F.)
   // SetRegua(RecCount())
   //   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   vdia:=(ZR1->ZR1_DCHE-ZR1->ZR1_DSAI)+1
   vDIARIA:=ZR1->ZR1_VUFI*vdia
   cDIARIA:=alltrim(EXTENSO(vDIARIA))
   nlin:=1
   @nlin,00 psay replicate("-",79); nlin+=1
   @nlin,00 psay "Empresa..: " + ALLTRIM(SM0->M0_NOMECOM);   nlin+=1
   @nlin,00 psay "C.N.P.J. : " + AllTrim(SM0->M0_CGC)
   @nlin,40 psay "Insc.est.: " + AllTrim(SM0->M0_INSC);   nlin+=1
   @nlin,00 psay "Endereco.: " + AllTrim(SM0->M0_ENDCOB) + " - Bairro: " + AllTrim(SM0->M0_BAIRCOB)  ;   nlin+=1
   @nlin,00 psay "Fone/Fax.: " + AllTrim(SM0->M0_TEL) + " - CEP: " + AllTrim(SM0->M0_CEPCOB)
   @nlin,40 psay "Cidade...: " + AllTrim(SM0->M0_CIDCOB)+ " - UF: " + AllTrim(SM0->M0_ESTCOB);   nlin+=1
   @nlin,00 psay replicate("-",79); nlin+=1
   @nlin,00 psay padc("RECIBO DE INDENIZACAO DE DESPESAS",79) ; nlin+=2
   @nlin,07 psay "R E C I B O    Nro.: "+ZR1->ZR1_NUM ; nlin+=2
   @nlin,55 psay "(R$" + alltrim(transform(vDIARIA,"@E 999,999,999.99"))+")";nlin+=2
   @nlin,00 psay "Recebi de "+ALLTRIM(SM0->M0_NOMECOM )+ ", inscrita no CNPJ "+AllTrim(SM0->M0_CGC)+" a importancia de" ; nlin+=1
   @nlin,00 psay +cDIARIA+replicate("*",79-len(cDIARIA)) ; nlin+=1
   @nlin,00 psay "referente a indenização de gastos de alimentação em viagem de acordo com a Lei " ; nlin+=1
   @nlin,00 psay "nº 9.249/1995, arts. 13 , IV e 30; Portaria MF nº 312/1995********************"  ; nlin+=3
   @nlin,00 psay "Comprovante de Viagem:"  ; nlin+=1
   @nlin,29 psay "Conhecimento No.: "+ZR1->ZR1_CTRN ; nlin+=1
   @nlin,29 psay "Data da Saida...: "+dtoc(ZR1->ZR1_DSAI) ; nlin+=1
   @nlin,29 psay "Data da Chegada.: "+dtoc(ZR1->ZR1_DCHE)+"  TOTAL: "+alltrim(transform(vdia,"999"))+ " dia(s)"   ; nlin+=1
   @nlin,29 psay "Valor da Diária.: "+alltrim(transform(ZR1->ZR1_VUFI,"@E 999,999,999.99")) ; nlin+=1
   @nlin,29 psay "Total..........R$ "+ alltrim(transform(vDIARIA,"@E 999,999,999.99")) ; nlin+=1
   @nlin,29 psay "Data do recebimento: "+ dtoc(ZR1->ZR1_EMISS) ; nlin+=3
   @nlin,30 psay replicate("_",len(alltrim(ZR1->ZR1_RECEB))) ; nlin+=1
   @nlin,30 psay alltrim(ZR1->ZR1_RECEB) ; nlin+=1
   MsUnlock()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return .t.
static function LimpaInd()
   //=====================================================//
   //NOMEAR: RECIBOS.PRW
   //NOMEFU: LIMPAIND()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   cFilial := xFilial("SE1")
   cetConhecimento := space(9)
   detDataEntrada := Date()
   detDataRecebimento := Date()
   detDataSaida := Date()
   cetRecebedor := space(50)
   netValorUFIR := 16.57
return .t.
static function cabavilan(nlin)
   @nlin,00 psay replicate("-",79); nlin+=1
   @nlin,00 psay "Empresa..: " + ALLTRIM(SM0->M0_NOMECOM);   nlin+=1
   @nlin,00 psay "C.N.P.J. : " + AllTrim(SM0->M0_CGC)
   @nlin,40 psay "Insc.est.: " + AllTrim(SM0->M0_INSC);   nlin+=1
   @nlin,00 psay "Endereco.: " + AllTrim(SM0->M0_ENDCOB) + " - Bairro: " + AllTrim(SM0->M0_BAIRCOB)  ;   nlin+=1
   @nlin,00 psay "Fone/Fax.: " + AllTrim(SM0->M0_TEL) + " - CEP: " + AllTrim(SM0->M0_CEPCOB)
   @nlin,40 psay "Cidade...: " + AllTrim(SM0->M0_CIDCOB)+ " - UF: " + AllTrim(SM0->M0_ESTCOB);   nlin+=1
   @nlin,00 psay replicate("-",79); nlin+=3
   @nlin,00 psay "A V I S O   Nro.: "+ str(cetNumeroavi); nlin+=2
   @nlin,00 psay padc("AVISO DE LANÇAMENTO EM CONTA CORRENTE",79); nlin+=2
   @nlin,00 psay "     PARA: " + cetDebavi; nlin+=1
   @nlin,00 psay replicate("=",79); nlin+=1
return nlin
