//{HT} ================================================================================
//{HT} 000020 = User Function CCEHt1
//{HT} 000073 = Static Function IniCCe
//{HT} 000105 = Static Function CCeProc
//{HT} 000419 = Static Function ConvDate(cData)
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#DEFINE IMP_SPOOL 2
#DEFINE VBOX       080
#DEFINE VSPACE     008
#DEFINE HSPACE     010
#DEFINE SAYVSPACE  008
#DEFINE SAYHSPACE  008
#DEFINE HMARGEM    030
#DEFINE VMARGEM    030
User Function CCEHt1
   //=====================================================//
   //NOMEAR: CCEHT.PRW
   //NOMEFU: CCEHT1
   //INICIO: 18/01/13
   //APL001: Imprime a carta de correção eletronica
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local aArea     := GetArea()
   Local lExistNfe := .T.
   Private nConsNeg := 0.4 // Constante para concertar o cálculo retornado pelo GetTextWidth para fontes em negrito.
   Private nConsTex := 0.5 // Constante para concertar o cálculo retornado pelo GetTextWidth.
   Private cIdEnt :="000002"
   Private cVal1
   Private cVal2
   Private cFilePrint:="PREVIEW_CCE"
   Private oDanfe   := FWMSPrinter():New("CCE",IMP_PDF,.F.,"c:\SPOOL\",.F.)
   Private PixelX  := odanfe:nLogPixelX()
   Private PixelY  := odanfe:nLogPixelY()
   Private cAlias   :=""
   Private nn
   Private aPerg :={}
   Private cPerg:='CARTACORRE'
   //..             Ordem  Perguntas  Variavel  Tipo Tam Dec  Variavel  GSC   F3   Def01       Def02        Def03          Def04     Def05 Validaçao
   aAdd( aPerg , { "01", "Nº Nota?" , "mv_ch1" , "C",  9 , 0 ,"MV_PAR01","G" ,"", "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "02", "Série..?" , "mv_ch2" , "C",  3 , 0 ,"MV_PAR02","G" ,"", "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "03", "Tipo...?" , "mv_ch3" , "N",  1 , 0 ,"MV_PAR03","C" ,"", "Saida"  ,"Entrada" ,"CT-E" ,""           ," ", " " ,""   ,""   })
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO   With cPerg  , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
         X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
         X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
         X1_Def05   With aPerg[nn,14]
         MsUnlock()
      End
   Next
   if !pergunte(cPerg,.t.,"Impressão de CCe")
      return
   endif
   mv_par01:=padl(alltrim(mv_par01),9,"0")
   IniCCe()
Return(.T.)
Static Function IniCCe
   Local nX          := 0
   Local nI      := 0
   Local oNfe
   Local lImpDir   :=GetNewPar("MV_IMPDIR",.F.)
   Local lBreak    := .F.
   Local nTamDesc := 0
   PRIVATE lAdjustToLegacy := .F.
   PRIVATE lDisableSetup  := .T.
   PRIVATE oFrmCCe := FWMSPrinter():New("CCe.rel", IMP_PDF, lAdjustToLegacy, , lDisableSetup)
   PRIVATE oFont07N   := TFontEx():New(oFrmCCe,"Times New Roman",06,06,.T.,.T.,.F.)// 2
   PRIVATE oFont07    := TFontEx():New(oFrmCCe,"Times New Roman",06,06,.F.,.T.,.F.)// 3
   PRIVATE oFont08    := TFontEx():New(oFrmCCe,"Times New Roman",07,07,.F.,.T.,.F.)// 4
   PRIVATE oFont08N   := TFontEx():New(oFrmCCe,"Times New Roman",06,06,.T.,.T.,.F.)// 5
   PRIVATE oFont09    := TFontEx():New(oFrmCCe,"Times New Roman",08,08,.F.,.T.,.F.)// 7
   PRIVATE oFont09N   := TFontEx():New(oFrmCCe,"Times New Roman",08,08,.T.,.T.,.F.)// 6
   PRIVATE oFont10    := TFontEx():New(oFrmCCe,"Times New Roman",09,09,.F.,.T.,.F.)// 8
   PRIVATE oFont10N   := TFontEx():New(oFrmCCe,"Times New Roman",08,08,.T.,.T.,.F.)// 1
   PRIVATE oFont11    := TFontEx():New(oFrmCCe,"Times New Roman",10,10,.F.,.T.,.F.)// 9
   PRIVATE oFont11N   := TFontEx():New(oFrmCCe,"Times New Roman",10,10,.T.,.T.,.F.)// 11
   PRIVATE oFont12    := TFontEx():New(oFrmCCe,"Times New Roman",11,11,.F.,.T.,.F.)// 10
   PRIVATE OFONT12N   := TFontEx():New(oFrmCCe,"Times New Roman",11,11,.T.,.T.,.F.)// 12
   PRIVATE oFont18N   := TFontEx():New(oFrmCCe,"Times New Roman",17,17,.T.,.T.,.F.)// 12
   oFrmCCe:SetResolution(78) //Tamanho estipulado para a Danfe
   oFrmCCe:SetPortrait()
   oFrmCCe:SetPaperSize(DMPAPER_A4)
   oFrmCCe:SetMargin(60,60,60,60)
   //oFrmCCe:cPathPDF := "c:\directory\" // Caso seja utilizada impressão em IMP_PDF
   RptStatus({|lEnd| CCeProc()},"Imprimindo CCe...")
   oFrmCCe:Preview()//Visualiza antes de imprimir
   FreeObj(oFrmCCe)
   oFrmCCe := Nil
Return(.T.)
Static Function CCeProc
	if SELECT("QF3") > 0
		QF3->(DbCloseArea())
	EndIf
   // POSICIONAMENTO EM F3
   cQuery:="SELECT * FROM SF3010 "
   cQuery+=" WHERE D_E_L_E_T_=' '"
   cQuery+=" AND F3_NFISCAL='"+MV_PAR01+"'"
   cQuery+=" AND F3_SERIE='"+MV_PAR02+"'"
   cQuery+=" AND F3_FILIAL='"+XFILIAL("SF3")+"'"
   cQuery+=" AND F3_CFO"+IF(MV_PAR03==2,"<",">")+"'5000 '"
   IF MV_PAR03==2
      cQuery+=" AND F3_FORMUL='S'"
   endif
   //memowrite("c:\temp\qf3.txt",cquery)
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QF3",.T.,.T.)
   dbgotop()
   // BUSCA DA CARTA DE CORREÇÃO
   	if SELECT("QCC") > 0
		QCC->(DbCloseArea())
	EndIf
   cQuery:="SELECT CONVERT(VARCHAR(8000),CONVERT(BINARY(8000) ,XML_SIG)) As XMLSIGA "
   cQuery+=", DATE_EVEN, TIME_EVEN, PROTOCOLO, SEQEVENTO"
   cQuery+=" From SPED150 WHERE D_E_L_E_T_=' ' AND NFE_CHV='"+QF3->F3_CHVNFE+"' ORDER BY SEQEVENTO"
   //memowrite("c:\temp\qcc.txt",cquery)
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QCC",.T.,.T.)
   dbgotop()
   r:=0
   do while !eof()
      r:=QCC->seqevento
      dbskip()
   enddo
   dbgotop()
   do while !eof()
      if r==QCC->seqevento
         exit
      endif
      dbskip()
   enddo
   if empty(QCC->TIME_EVEN)
      alert("Carta não localizada !")
      return
   endif
   //IDENTIFICA SE TIPO DE DESTINATARIO DO DOCUMENTO
   IF mv_par03==1
      // REF NF SAIDA (filial+doc+serie+cliente+loja)
      usaa1:=(posicione("SF2", 1, QF3->F3_FILIAL+QF3->F3_NFISCAL+QF3->F3_SERIE+QF3->F3_CLIEFOR, "F2_TIPO")$"N")   //nb
   ELSEIF mv_par03==2
      // REF NF ENTRADA (filial+doc+serie+cliente+loja)
      usaa1:=(posicione("SF1", 1, QF3->F3_FILIAL+QF3->F3_NFISCAL+QF3->F3_SERIE+QF3->F3_CLIEFOR, "F1_TIPO")$"BD")
   ELSEIF mv_par03==3
      usaa1:=.t.
   endif
   // POSICIONA NOS CADASTROS
   IF usaa1
      cQuery:="SELECT * FROM SA1010 WHERE D_E_L_E_T_=' ' AND A1_COD='"+QF3->F3_CLIEFOR+"'"
      cQuery := ChangeQuery(cQuery)
      DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QSA",.T.,.T.)
      dbgotop()
      destcod :=QSA->A1_COD
      destnom :=ALLTRIM(QSA->a1_nome)
      destcnpj :=ALLTRIM(QSA->a1_cgc)
      destend :=ALLtRIM(QSA->a1_end)
      destbai :=alltrim(QSA->a1_bairro)
      destcep :=alltrim(QSA->a1_cep)
      destmun :=alltrim(QSA->a1_mun)
      destfon :=alltrim(QSA->a1_ddd)+alltrim(QSA->a1_tel)
      destinsc :=alltrim(QSA->a1_inscr)
      destest :=alltrim(QSA->a1_EST)
   else
      cQuery:="SELECT * FROM SA2010 WHERE D_E_L_E_T_=' ' AND A2_COD='"+QF3->F3_CLIEFOR+"'"
      cQuery := ChangeQuery(cQuery)
      DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QSA",.T.,.T.)
      dbgotop()
      destcod :=QSA->A2_COD
      destnom :=ALLTRIM(QSA->a2_nome)
      destcnpj :=ALLTRIM(QSA->a2_cgc)
      destend :=ALLtRIM(QSA->a2_end)
      destbai :=alltrim(QSA->a2_bairro)
      destcep :=alltrim(QSA->a2_cep)
      destmun :=alltrim(QSA->a2_mun)
      destfon :=alltrim(QSA->a2_ddd)+alltrim(QSA->a2_tel)
      destinsc :=alltrim(QSA->a2_inscr)
      destest :=alltrim(QSA->a2_EST)
   ENDIF
   lPreview := .T.
   If oFrmCCe == Nil
      lPreview := .T.
      oFrmCCe  := FWMSPrinter():New("DANFE", IMP_SPOOL)
      oFrmCCe:SetPortrait()
      oFrmCCe:Setup()
   EndIf
   oFrmCCe:StartPage()
   nHPage := oFrmCCe:nHorzRes()
   nHPage *= (300/PixelX)
   nHPage -= HMARGEM
   nVPage := oFrmCCe:nVertRes()
   nVPage *= (300/PixelY)
   nVPage -= VBOX
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Quadro 1 IDENTIFICACAO DO EMITENTE                                      ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   oFrmCCe:Box(042,000,137,250)
   oFrmCCe:Say(052,098, "Identificação do emitente",oFont12N:oFont)
   memocc :=QCC->xmlSIGA
   cerr  :=""
   cwar  :=""
   oCCe   :=XmlParser(memocc,"_",@cErr, @cWar)
   if mv_par03==3 // cte
      oCarta :=oCCe:_eventoCTe:_infEvento
   else
      oCarta :=oCCe:_envEvento:_evento:_infEvento
   endif
   nLinCalc := 065
   cStrAux  := AllTrim(sm0->m0_nomecom)
   nForTo  := Len(cStrAux)/25
   nForTo  += Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
   For nX := 1 To nForTo
      oFrmCCe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*25)+1),25), oFont12N:oFont )
      nLinCalc+=10
   Next nX
   cStrAux  := AllTrim(sm0->m0_endent)
   nForTo  := Len(cStrAux)/32
   nForTo  += Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
   For nX := 1 To nForTo
      oFrmCCe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*32)+1),32),oFont08N:oFont)
      nLinCalc+=10
   Next nX
   If !empty(sm0->m0_compent)
      cStrAux  := "Complemento: "+AllTrim(sm0->m0_compent)
      nForTo  := Len(cStrAux)/32
      nForTo  += Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
      For nX := 1 To nForTo
         oFrmCCe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*32)+1),32),oFont08N:oFont)
         nLinCalc+=10
      Next nX
      cStrAux  := AllTrim(sm0->m0_bairent)
      If !empty(sm0->m0_cepent)
         cStrAux  += " Cep:"+TransForm(sm0->m0_cepent,"@r 99999-999")
      EndIf
      nForTo  := Len(cStrAux)/32
      nForTo  += Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
      For nX := 1 To nForTo
         oFrmCCe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*32)+1),32),oFont08N:oFont)
         nLinCalc+=10
      Next nX
      oFrmCCe:Say(nLinCalc,098, sm0->m0_cident+"/"+sm0->m0_estent,oFont08N:oFont)
      nLinCalc+=10
      oFrmCCe:Say(nLinCalc,098, "Fone: "+IIf(empty(sm0->m0_tel),"",sm0->m0_tel),oFont08N:oFont)
   Else
      oFrmCCe:Say(nLinCalc,098, sm0->m0_bairent+" Cep:"+TransForm(IIF(empty(sm0->m0_cepent),"",sm0->m0_cepent),"@r 99999-999"),oFont08N:oFont)
      nLinCalc+=10
      oFrmCCe:Say(nLinCalc,098, sm0->m0_cident+"/"+sm0->m0_estent,oFont08N:oFont)
      nLinCalc+=10
      oFrmCCe:Say(nLinCalc,098, "Fone: "+IIf(empty(sm0->m0_tel),"",sm0->m0_tel),oFont08N:oFont)
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Quadro 2                                                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nFolha:=1
   nFolhas:=1
   oFrmCCe:Box(042,248,137,351)
   oFrmCCe:Say(055,275, "DACCE",oFont18N:oFont)
   oFrmCCe:Say(065,258, "DOCUMENTO AUXILIAR DA",oFont07:oFont)
   oFrmCCe:Say(075,258, "CARTA DE CORR ELETRÔNICA",oFont07:oFont)
   oFrmCCe:Say(085,266, "0-ENTRADA",oFont08:oFont)
   oFrmCCe:Say(095,266, "1-SAÍDA"  ,oFont08:oFont)
   oFrmCCe:Box(078,315,095,325)
   oFrmCCe:Say(089,318, IF(MV_PAR03==2,'0','1'),oFont08N:oFont)
   oFrmCCe:Say(110,255,"N. "+qf3->f3_nfiscal,oFont10N:oFont)
   oFrmCCe:Say(120,255,"SÉRIE "+qf3->f3_serie,oFont10N:oFont)
   oFrmCCe:Say(130,255,"FOLHA "+StrZero(nFolha,2)+"/"+StrZero(nFolhas,2),oFont10N:oFont)
   nHPage := oFrmCCe:nHorzRes()
   nHPage *= (300/PixelX)
   nHPage -= HMARGEM
   nVPage := oFrmCCe:nVertRes()
   nVPage *= (300/PixelY)
   nVPage -= VBOX
   If val(cFilAnt)<=40
      cLogo := GetSrvProfString("Startpath","") + "clw_oleo.jpg"
   Else
      clogo := GetSrvProfString("Startpath","") + "reconex.jpg"
   Endif
   oFrmCCe:SayBitmap(042,000,cLogo,075,096)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Codigo de barra                                                         ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   oFrmCCe:Box(042,350,088,603)
   oFrmCCe:Box(075,350,110,603)
   oFrmCCe:Say(095,355,TransForm(SubStr(oCarta:_ID:Text,9),"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999"),oFont12N:oFont)
   oFrmCCe:Box(105,350,137,603)
   oFrmCCe:Say(085,355,"CHAVE DE ACESSO DA CC-E/"+if(mv_par03<3,"NF-E","CT-E"),oFont12N:oFont)
   nFontSize := 28
   oFrmCCe:Code128C(072,352,SubStr(oCarta:_ID:Text,9), nFontSize )
   oFrmCCe:Say(117,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont)
   oFrmCCe:Say(127,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Quadro 4                                                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   oFrmCCe:Box(139,000,162,603)
   oFrmCCe:Box(139,000,162,350)
   oFrmCCe:Say(148,002,"NATUREZA DA OPERAÇÃO",oFont08N:oFont)
   oFrmCCe:Say(148,352,"PROTOCOLO DE AUTORIZAÇÃO DE USO",oFont08N:oFont)
   oFrmCCe:Say(158,354,str(QCC->protocolo,15,0)+' '+dtoc(stod(qcc->date_even))+' '+qcc->time_even,oFont08:oFont)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Quadro 5                                                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   oFrmCCe:Box(164,000,187,603)
   oFrmCCe:Box(164,000,187,200)
   oFrmCCe:Box(164,200,187,400)
   oFrmCCe:Box(164,400,187,603)
   oFrmCCe:Say(172,002,"INSCRIÇÃO ESTADUAL",oFont08N:oFont)
   oFrmCCe:Say(180,002,sm0->m0_insc,oFont08:oFont)
   oFrmCCe:Say(172,205,"INSC.ESTADUAL DO SUBST.TRIB.",oFont08N:oFont)
   oFrmCCe:Say(172,405,"CNPJ",oFont08N:oFont)
   oFrmCCe:Say(180,405,TransForm(sm0->m0_cgc,IIf(Len(alltrim(sm0->m0_cgc))<>14,"@r 999.999.999-99","@r 99.999.999/9999-99")),oFont08:oFont)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Quadro destinatário/remetente                                           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Do Case
      Case len(alltrim(destcnpj))==14
         cAux := TransForm(destcnpj,"@r 99.999.999/9999-99")
      Case len(alltrim(destcnpj))==11
         cAux := TransForm(destcnpj,"@r 999.999.999-99")
         OtherWise
         cAux := Space(14)
   EndCase
   oFrmCCe:Say(195,002,"DESTINATARIO/REMETENTE",oFont08N:oFont)
   oFrmCCe:Box(197,000,217,450)
   oFrmCCe:Say(205,002, "NOME/RAZÃO SOCIAL",oFont08N:oFont)
   oFrmCCe:Say(215,002,destnom,oFont08:oFont)
   oFrmCCe:Box(197,280,217,500)
   oFrmCCe:Say(205,283,"CNPJ/CPF",oFont08N:oFont)
   oFrmCCe:Say(215,283,cAux,oFont08:oFont)
   oFrmCCe:Box(217,000,237,500)
   oFrmCCe:Box(217,000,237,260)
   oFrmCCe:Say(224,002,"ENDEREÇO",oFont08N:oFont)
   oFrmCCe:Say(234,002,destend,oFont08:oFont)
   oFrmCCe:Box(217,230,237,380)
   oFrmCCe:Say(224,232,"BAIRRO/DISTRITO",oFont08N:oFont)
   oFrmCCe:Say(234,232,destbai,oFont08:oFont)
   oFrmCCe:Box(217,380,237,500)
   oFrmCCe:Say(224,382,"CEP",oFont08N:oFont)
   oFrmCCe:Say(234,382,destcep,oFont08:oFont)
   oFrmCCe:Box(236,000,257,500)
   oFrmCCe:Box(236,000,257,180)
   oFrmCCe:Say(245,002,"MUNICIPIO",oFont08N:oFont)
   oFrmCCe:Say(255,002,destmun,oFont08:oFont)
   oFrmCCe:Box(236,150,257,256)
   oFrmCCe:Say(245,152,"FONE/FAX",oFont08N:oFont)
   oFrmCCe:Say(255,152,destfon,oFont08:oFont)
   oFrmCCe:Box(236,255,257,341)
   oFrmCCe:Say(245,257,"UF",oFont08N:oFont)
   oFrmCCe:Say(255,257,destest,oFont08:oFont)
   oFrmCCe:Box(236,340,257,500)
   oFrmCCe:Say(245,342,"INSCRIÇÃO ESTADUAL",oFont08N:oFont)
   oFrmCCe:Say(255,342,destinsc,oFont08:oFont)
   oFrmCCe:Box(197,502,217,603)
   oFrmCCe:Say(205,504,"DATA DE EMISSÃO",oFont08N:oFont)
   oFrmCCe:Say(215,504,ConvDate(oCarta:_dhEvento:TEXT),oFont08:oFont)
   oFrmCCe:Box(217,502,237,603)
   oFrmCCe:Say(224,504,"DATA ENTRADA/SAÍDA",oFont08N:oFont)
   oFrmCCe:Box(236,502,257,603)
   oFrmCCe:Say(243,503,"HORA ENTRADA/SAÍDA",oFont08N:oFont)
   oFrmCCe:Say(253,503,substr(oCarta:_dhEvento:TEXT,12,8),oFont08:oFont)
   oFrmCCe:Say(273,002,"CORREÇÕES EFETUADAS",oFont08N:oFont)
   oFrmCCe:Box(275,000,678,603)
   nlin:=285
   alinha:={}
   if mv_par03<3
      for i:=1 to mlcount(oCarta:_detEvento:_xCorrecao:TEXT,100)
         aadd(alinha,memoline(oCarta:_detEvento:_xCorrecao:TEXT,100,i))
      next
   else
      If ValType(oCarta:_detEvento:_evCCeCTe:_infCorrecao) == "A"
         For _i := 1 to  MIN(2,len(oCarta:_detEvento:_evCCeCTe:_infCorrecao))
            aadd(alinha,"Grupo Alterado..:"+oCarta:_detEvento:_evCCeCTe:_infCorrecao[_i]:_grupoAlterado:TEXT)
            aadd(alinha,"Campo Alterado..:"+oCarta:_detEvento:_evCCeCTe:_infCorrecao[_i]:_campoAlterado:TEXT)
            aadd(alinha,"Valor Alterado..:"+oCarta:_detEvento:_evCCeCTe:_infCorrecao[_i]:_valorAlterado:TEXT)
         Next _i
      else
         aadd(alinha,"Grupo Alterado..:"+oCarta:_detEvento:_evCCeCTe:_infCorrecao:_grupoAlterado:TEXT)
         aadd(alinha,"Campo Alterado..:"+oCarta:_detEvento:_evCCeCTe:_infCorrecao:_campoAlterado:TEXT)
         aadd(alinha,"Valor Alterado..:"+oCarta:_detEvento:_evCCeCTe:_infCorrecao:_valorAlterado:TEXT)
      endif
   endif
   for i:=1 to len(alinha)
      For nI := 1 to Ceiling(Len(alinha[i]) / 200)
         oFrmCCe:Say(nlin,002,SubStr(alinha[i],iif(nI == 1, 1, (nI*123) + 1), 123), oFont12:oFont)
         nlin+=10
      next nI 
      //nlin+=10
   next
   oFrmCCe:Say(719,000,"DADOS ADICIONAIS",oFont08N:oFont)
   oFrmCCe:Box(721,000,865,351)
   oFrmCCe:Say(729,002,"INFORMAÇÕES COMPLEMENTARES",oFont08N:oFont)
   nlin:=739
   alinha:={}
   if mv_Par03<3
      for i:=1 to mlcount(oCarta:_detEvento:_xCondUso:TEXT,90)
         aadd(alinha,memoline(oCarta:_detEvento:_xCondUso:TEXT,90,i))
      next
   else
      for i:=1 to mlcount(oCarta:_detEvento:_evCCeCTe:_xCondUso:TEXT,90)
         aadd(alinha,memoline(oCarta:_detEvento:_evCCeCTe:_xCondUso:TEXT,90,i))
      next
   endif
   for i:=1 to len(alinha)
      oFrmCCe:Say(nlin,002,alinha[i],oFont10:oFont)
      nlin+=10
   next
   oFrmCCe:Box(721,350,865,603)
   oFrmCCe:Say(729,352,"RESERVADO AO FISCO",oFont08N:oFont)
   oFrmCCe:EndPage()
   DBSELECTAREA("QSA")
   DBCLOSEAREA()
   DBSELECTAREA("QF3")
   DBCLOSEAREA()
   DBSELECTAREA("QCC")
   DBCLOSEAREA()
Return(.T.)
Static Function ConvDate(cData)
   Local dData
   cData  := StrTran(cData,"-","")
   dData  := Stod(cData)
Return PadR(StrZero(Day(dData),2)+ "/" + StrZero(Month(dData),2)+ "/" + StrZero(Year(dData),4),15)
