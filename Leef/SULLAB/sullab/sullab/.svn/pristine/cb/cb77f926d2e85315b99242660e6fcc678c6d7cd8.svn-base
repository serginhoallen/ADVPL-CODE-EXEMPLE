//Bibliotecas
#Include "Protheus.ch"
#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#INCLUDE "tbiconn.ch"
#INCLUDE "COLORS.CH"
#INCLUDE "FONT.CH"  

//Constantes
#Define STR_PULA    Chr(13)+Chr(10)

User Function UPLD_PV
Local cFile 		:= Space(10)
Private Caminho 	:= "C:\TEMP\"
Do While .T.
	cCodBar := Space(100)
	cLctLF := "N"
	DEFINE MSDIALOG _oPT00005 FROM  50, 050 TO 400,500 TITLE OemToAnsi('UPLOAD PEDIDO VENDA - EXCEL SULLAB ') PIXEL	// "Movimenta‡„o Banc ria"
	@ 003,005 Say OemToAnsi("Arquivo Pedido CSV ") Size 040,030
	@ 003,060 Get cCodBar  Picture "@!S80" Valid (AchaFile(@cCodBar),If(!Empty(cCodBar),_oPT00005:End(),.t.))  Size 150,030
	@ 035,060 Button OemToAnsi("Arquivo") Size 036,016 Action (GetArq(@cCodBar),_oPT00005:End())
	@ 035,110 Button OemToAnsi("Ok")  Size 036,016 Action (_oPT00005:End())
	@ 035,160 Button OemToAnsi("Sair")   Size 036,016 Action Fecha()
	Activate Dialog _oPT00005 CENTERED
	cFile := cCodBar
	If !File(cFile) .and. !Empty(cFile)
		MsgAlert("Arquivo Não Encontrado no Local de Origem Indicado!")
		Return
	Endif
	Private nHdl    := fOpen(cFile,0)
    U_GetCSV(cFile)
    exit
enddo
return

 User Function GetCSV(pArquivo)
 // USO :
 // aDados := {}
 // aKabe  := {}
 // U_GetCSV(@aDados, "c:\teste.txt", @aKabe) // Caso tenha cabecalho no arquivo.
 Local nPos
 Local x
 Local cLinha
 Local cCampos
 Local cVend,cClie := ""
 Local i    := 1
 Local aDados  := {}
 Local nCols:= 0
 Local lVAI := .t.
 Local nOpcao := 0
 Local aCampos := {}
 
 Private _cCOND := ""
 Private _cNATURA  := ""

 Private _OBSINT   := ""
 Private _OBSPED   := ""
 Private _MENNOTA  := ""
 

 Private _cTpPv   := "V"
 Private _cTransp := ""
 Private cTES    :="501"
 Private cCf := "5102"
 Private cCfop := "5102"
 Private cTIN := "01"
 Private cEst := ""
 Private _TotalPedido := 0
 Private oFont:= TFont():New("TIMES",9,15,.T.,.F.,5,.T.,5,.T.,.F.)
 Private oObjeto
 
 Private CSV1	 := GetNextAlias() //Alias Tabela Temporária
 Private CSV2	 := GetNextAlias() //Alias Tabela Temporária
 
 cEstLoc := GetMV("MV_ESTADO")
 pMatriz := {}
 if ( !File(pArquivo) )
     return
 endif
 //// CRIANDO ARQ TEMPORARIO
aFields   := {}
AADD(aFields,{"CS1_CLIE" ,"C",06,0})
AADD(aFields,{"CS1_VEND" ,"C",06,0})

//cArq:=Criatrab(aFields,.T.)
//DBUSEAREA(.t.,,cArq,"CSV1")

//-------------------
//Criação do objeto
//-------------------
If (Select(CSV1) > 0)
    oTCSV1:Delete()
EndIf
oTCSV1 := FWTemporaryTable():New( CSV1, aFields )
oTCSV1:AddIndex("01", { "CS1_CLIE" } )	
oTCSV1:Create()


aFields   := {}
AADD(aFields,{"C6_PRODUTO"	,"C",15,0})
AADD(aFields,{"C6_DESCRI"   ,"C",30,0})
AADD(aFields,{"C6_QTDVEN"   ,"N",6 ,0})
AADD(aFields,{"C6_PRCVEN"  	,"N",14,2})
AADD(aFields,{"C6_PRUNIT"  	,"N",14,2})
AADD(aFields,{"C6_VALOR"  	,"N",14,2})
AADD(aFields,{"C6_TES"    	,"C",03,0})
AADD(aFields,{"C6_LOCAL"  	,"C",02,0})
AADD(aFields,{"C6_CF" 		,"C",4 ,0})
AADD(aFields,{"C6_TABCLI"  	,"N",14,2})
AADD(aFields,{"C6_TABCAD"  	,"N",14,2})
AADD(aFields,{"C6_QTDEST"   ,"N",6 ,0})
AADD(aFields,{"C6_QTDDIS"   ,"N",6 ,0})
AADD(aFields,{"C6_QTDCLA"   ,"N",6 ,0})
//cArq1:=Criatrab(aFields,.T.)
//DBUSEAREA(.t.,,cArq1,"CSV2",.F.)

//-------------------
//Criação do objeto
//-------------------
If (Select(CSV2) > 0)
    oTCSV2:Delete()
EndIf
oTCSV2 := FWTemporaryTable():New( CSV2, aFields )
oTCSV2:AddIndex("01", { "C6_PRODUTO" } )	
oTCSV2:Create()

 // Abrindo o arquivo
 FT_FUse(pArquivo)
 ProcRegua(FT_FLASTREC())
 FT_FGoTop()
 // Capturando as linhas do arquivo
 do while ( !FT_FEof() )
    IncProc("Lendo arquivo texto...")
    cLinha := FT_FREADLN()
    aCampos := Separa(cLinha,";",.T.)
    // Manutenção dos Campos 
    if i= 3
       cVend:= aCampos[10]
    endif
    if i= 5
       _OBSPED+= NoAcento(OemToAnsi(alltrim(aCampos[9]))) + chr(13) + chr(10)
    endif
    if i= 6
       cClie:= aCampos[3]
    endif
    if i= 44 .or. i= 45
       _OBSPED+= NoAcento(OemToAnsi(alltrim(aCampos[1]))) + chr(13) + chr(10)
    endif
    If len(alltrim(aCampos[2]))>0
     if i=14 .or. I=16 .or. I=18 .or. I=20 .or. I=22 .or. I=24 .or. I=26 .or. I=28 .or. I=30  .or. I=32 .or. I=34 .or. I=36 .or. I=38 .or. I=40 
       AADD(aDados,aCampos)
       // POSICOES - EXCEL PEDIDO SULLAB
       // 1 - QUANT
       // 2 - CODIGO
       // 10 - P.UNIT

       ** fazer posiciona do cliente **
       _cLoja:= POSICIONE("SA1",1,xFilial("SA1")+cClie,"A1_LOJA")
       cEst := SA1->A1_EST
       XUNIT := left(alltrim(aCampos[10]),len(alltrim(aCampos[10]))-3)
       XCENT := RIGHT(alltrim(aCampos[10]),2)
       XUNIT := STRTRAN(XUNIT, ".", "")
       XUNIT := val(XUNIT + "." + XCENT)
       cTes := MaTesInt(2,cTIN,cClie,SA1->A1_LOJA,"C",aCampos[2])
       cCf := Posicione("SF4",1,xFilial("SF4")+cTes,"F4_CF")
       cCfop := IIF(cEstLoc <> cEst,IIF(cEst=='EX','7'+SubStr(cCf,2,3),'6'+SubStr(cCf,2,3)),'5'+SubStr(cCf,2,3))
       cDescri := Posicione("SB1",1,xFilial("SB1")+aCampos[2],"B1_DESC")
       cPrecoCad := SB1->B1_PRV1
       cPrecoTab := 0
       _TotalPedido+= (val(aCampos[1]) * XUNIT)
       ***************** ROTINA VERIFICACAO DE PRECOS **************************
       if len(alltrim(SA1->A1_TABELA)) > 0
          DbSelectArea("DA1") 
          DbSetOrder(1) 
          DbSeek( xFilial("DA1") + alltrim(SA1->A1_TABELA) + alltrim(aCampos[2]) ) // DA1_CODTAB DA1_CODPRO 
          If ! eof() 
             cPrecoTab:=DA1->DA1_PRCVEN
          Endif                                        
        endif
       *************************************************************************
       ***************** ROTINA QTD DISPONIVEL *********************************
       _QTDB2   := 0
       _QTD     := 0
       _ACLA     := 0
       _Produto := alltrim(aCampos[2])
	   DbSelectArea("SB2")      
  	   DbSetOrder(1)            
	   DbGoTop()
       If DbSeek(xFilial("SB2")  + _Produto)
          While !EOF() .and. ( alltrim(SB2->B2_COD) =_Produto )
             _QTDB2 += (SB2->B2_QATU - (SB2->B2_RESERVA + SB2->B2_QEMP + SB2->B2_QEMPSA))
             _QTD += SB2->B2_QATU
             _ACLA += SB2->B2_NAOCLAS
             dbSkip()
		  enddo
	   endif 
       *************************************************************************
       (CSV2)->(DBAppend()) //RecLock("CSV2",.T.)
       (CSV2)->C6_QTDVEN  := val(aCampos[1])
       (CSV2)->C6_PRODUTO := aCampos[2]
       (CSV2)->C6_PRCVEN  :=  XUNIT
       (CSV2)->C6_PRUNIT  :=  XUNIT
       (CSV2)->C6_VALOR   := (val(aCampos[1]) * XUNIT)
       (CSV2)->C6_TES     := cTes
       (CSV2)->C6_LOCAL   := "EX"
       (CSV2)->C6_CF      := cCfop
       (CSV2)->C6_DESCRI  := cDescri
       (CSV2)->C6_TABCLI  := cPrecoTab
	   (CSV2)->C6_TABCAD  := cPrecoCad
	   (CSV2)->C6_QTDEST  := _QTD
	   (CSV2)->C6_QTDDIS  := _QTDB2
	   (CSV2)->C6_QTDCLA  := _ACLA
       (CSV2)->(DBCommit()) //CSV2->(msUnlock())
     endif
    endif
    i++
    FT_FSkip()
 enddo
 DbSelectArea("SA1")      
 DbSetOrder(1) 
 DbSeek( xFilial("SA1") + alltrim(cClie) ) 
 If eof() 
    lVAI:=.f.       
    MsgStop(" Cliente NAO Existe - Verifique! "+STR_PULA+"Cod.Cli. no CSV/Pedido Excel :"+alltrim(cClie)) 
 ELSE
 aCampos := {}
 cMensTT:="Total do Pedido : R$ " + alltrim(Transform(_TotalPedido,"@E 999,999.99"))
 cEst := SA1->A1_EST
 _cCOND   := SA1->A1_COND
 _cNATURA := SA1->A1_NATUREZ
 _cTransp := SA1->A1_TRANSP
 _OBSCLI  := NoAcento(OemToAnsi(SA1->A1_OBSCLI))
 _OBSINT  := ""
 _MENNOTA := Space(200)
 _cTpPv   := "V"
 aCampos:={}
 AADD(aCampos,{ "C6_PRODUTO", "Codigo"} )
 AADD(aCampos,{ "C6_DESCRI" , "Produto"} )
 AADD(aCampos,{ "C6_QTDVEN" , "Qtd."} )
 AADD(aCampos,{ "C6_PRCVEN"	, "Unitario"} )
//  AADD(aCampos,{ "C6_VALOR" 	, "Total" } )
 AADD(aCampos,{ "C6_TABCLI" , "R$ Tab.Cli" } )
 AADD(aCampos,{ "C6_TABCAD" , "R$ Tab.Venda" } )
 AADD(aCampos,{ "C6_TES" 	, "TES" } )
 AADD(aCampos,{ "C6_QTDEST" , "Qt.Est"})
 AADD(aCampos,{ "C6_QTDDIS" , "Qt.Disp"})
 AADD(aCampos,{ "C6_QTDCLA" , "Qt.aClas"})

// AADD(aCampos,{ "C6_LOCAL" 	, "ARM" } )
// AADD(aCampos,{ "C6_CF" 	, "CFOP" } )

 dbSelectArea(CSV2)
 (CSV2)->(dbGoTop())
 
 DEFINE MSDIALOG oNDlg TITLE 'Cabeçalho Importação do Pedido Excel '  FROM 000, 000  TO 800, 800 COLORS 0, 16777215 PIXEL
 DEFINE FONT oBold2  NAME "Arial" SIZE 0, -20 BOLD
 
 @ 010,010 SAY "Cliente : " + cClie + " " + SA1->A1_NOME OF oNDlg PIXEL SIZE 180,009
 @ 020,010 SAY 'Cond.Pagto :' OF oNDlg PIXEL SIZE 070,009
 @ 020,070 MSGET _cCOND PICTURE PesqPict('SC5','C5_CONDPAG') valid len(alltrim(_cCOND))>0 .and. ExistCPO("SE4",_cCOND) F3 CpoRetF3('C5_CONDPAG','SE4') OF oNDlg PIXEL SIZE 80,009 HASBUTTON
 @ 030,010 SAY 'Natureza   :' OF oNDlg PIXEL SIZE 070,009
 @ 030,070 MSGET _cNATURA PICTURE PesqPict('SC5','C5_NATUREZ') valid len(alltrim(_cNATURA))>0 .and. ExistCpo('SED',_cNATURA ) F3 CpoRetF3('C5_NATUREZ','SED') OF oNDlg PIXEL SIZE 80,009 HASBUTTON
 @ 040,010 SAY 'Tipo:[V]nd,[D]oa,[I]nst:' OF oNDlg PIXEL SIZE 070,009
 @ 040,070 MSGET _cTpPv PICTURE "!" Valid _cTpPv$("VDI") .and. ajusta_TO(_cTpPv) OF oNDlg PIXEL SIZE 80,009 HASBUTTON
 @ 050,010 SAY "Transp.    :" OF oNDlg PIXEL SIZE 070,009
 @ 050,070 MSGET _cTransp PICTURE PesqPict('SC5','C5_TRANSP') F3 CpoRetF3('C5_TRANSP','SA4') OF oNDlg PIXEL SIZE 80,009 HASBUTTON 
 
 @ 070,010 SAY  'Observação Cad.Cliente ' OF  oNDlg PIXEL SIZE 060,009
 @ 080,010 GET oMultiGet1 VAR _OBSCLI OF  oNDlg MULTILINE SIZE 180,40 COLORS 0, 16777215 HSCROLL PIXEL
 
 @ 070,200 SAY  'Observação Ped.Excel ' OF  oNDlg PIXEL SIZE 060,009
 @ 080,200 GET oMultiGet1 VAR _OBSPED OF  oNDlg MULTILINE SIZE 180,40 COLORS 0, 16777215 HSCROLL PIXEL
 

 @ 130,010 SAY  'Observação Interna para o PEDIDO ' OF  oNDlg PIXEL SIZE 060,009
 @ 140,010 GET oMultiGet1 VAR _OBSINT OF  oNDlg MULTILINE SIZE 180,40 COLORS 0, 16777215 HSCROLL PIXEL
 
 @ 130,200 SAY  'Mensagem para Nota ' OF  oNDlg PIXEL SIZE 060,009
 @ 140,200 MSGET _MENNOTA OF  oNDlg PIXEL SIZE 100,009
 
 @ 030,200 SAY oMensTT VAR cMensTT SIZE 200,50 PIXEL OF oNDlg FONT oBold2 COLOR CLR_HRED   // TOTAL PDIDO


 @ 230,020 TO 350,400 BROWSE (CSV2) FIELDS aCampos


 @ 380,010 BUTTON '&Cancela' SIZE 55 ,15 ACTION  oNDlg:End() Of oNDlg PIXEL
 @ 380,070 BUTTON '&Ok' SIZE 35 ,15 ACTION  (nopcao := 1, oNDlg:End()) Of oNDlg PIXEL
 @ 380,250 BUTTON "Alt.Preço Unit." SIZE 50,15 ACTION fAltPuni() Of oNDlg PIXEL
 oMensTT:Refresh()
 ACTIVATE MSDIALOG oNDlg CENTERED
 if nopcao =1 
   (CSV1)->(DBAppend()) //RecLock("CSV1",.T.)
   (CSV1)->CS1_VEND := cVend
   (CSV1)->CS1_CLIE := cClie
   (CSV1)->(DBCommit()) //CSV1->(msUnlock())
 else
   i:=FT_FLASTREC()
   lVAI := .f.
 endif
Endif
FT_FUSE()
if lVAI
  GERAPEDIDO()
else
  MsgStop(" Inconsistecias Foram Encontradas, Nao Irá GERAR o PEDIDO ") 
endif
(CSV1)->(dbCloseArea())
(CSV2)->(dbCloseArea())
Return 
 
Static Function fAltPuni()
local oCTDialog
Local XConta := ""
Local Xnopcao := 0
XConta := (CSV2)->C6_PRCVEN
//XConta := TRB->CUIDADO 
DEFINE MSDIALOG oCTDialog TITLE "Preço  item " + (CSV2)->C6_PRODUTO + "-" + alltrim((CSV2)->C6_DESCRI) FROM 000, 000  TO 350, 400 COLORS 0, 16777215 PIXEL
@ 010,010 SAY "Preço Unit.:" OF oCTDialog PIXEL SIZE 040,007
@ 010,070 MSGET XConta PICTURE "@E 999,999.99" OF oCTDialog PIXEL SIZE 040,007
@ 040,010 BUTTON "&OK" SIZE 35 ,15 ACTION  (Xnopcao := 1, oCTDialog:End()) Of oCTDialog PIXEL
ACTIVATE MSDIALOG oCTDialog CENTERED
if Xnopcao = 1
   RecLock(CSV2,.F.)
   (CSV2)->C6_PRCVEN := XConta 
   (CSV2)->C6_PRUNIT := XConta 
   (CSV2)->C6_VALOR  := ((CSV2)->C6_QTDVEN * Xconta)
   (CSV2)->(MsUnlock())
endif 
dbSelectArea(CSV2)
(CSV2)->(dbGoTop())
_TotalPedido := 0
While !EOF()
   _TotalPedido += ((CSV2)->C6_QTDVEN * (CSV2)->C6_PRCVEN)
   (CSV2)->(DbSkip())
enddo
oMensTT:Refresh()
Return

Static Function GERAPEDIDO
Private lMsErroAuto := .f.
Private lIrAdiante:=.t.
Private _GLog := .f.
(CSV1)->(dbGoTop()) 
While (CSV1)->(!Eof()) 
//     cNum := GetSXENum("SC5", "C5_NUM")
     SC5->(DbGoBottom())
     cNum := strzero(val(SC5->C5_NUM)+1,6)
     // GetSX8NUM("SC5", "C5_NUM")
     If File("C:\TEMP\LOG_PD"+cNum+".TXT")
       If FERASE("C:\TEMP\LOG_PD"+cNum+".TXT") == -1
           MsgAlert('Problemas com a eliminacao do Arquivo C:\TEMP\LOG_PD'+cNum+'.TXT')
       Endif
     endif
     aCabec := {} 
     aItem := {} 
     DbSelectArea("SA1")      
     DbSetOrder(1) 
     DbSeek( xFilial("SA1") + alltrim((CSV1)->CS1_CLIE) ) 
     If eof() 
        lIrAdiante:=.f.       
        MsgStop(" Cliente NAO Existe - Verifique! "+STR_PULA+"Cod.Cli. no CSV/Pedido Excel :"+alltrim((CSV1)->CS1_CLIE)) 
        exit
     Endif 
     if len(alltrim(_cCOND))=0
         GrvLogGP(cNum,"Cond. Pagto em Branco neste Cliente, Irá ficar como 001 - Avista ")
        _GLog := .t.
     endif
     if len(alltrim(_cNATURA))=0
        GrvLogGP(cNum,"Natureza em Branco neste Cliente, Irá ficar como 101001 - Venda de Mercadoria ")
        _GLog := .t.
     endif
     
     // A1_COND 
     // A1_TRANSP
     // A1_NATUREZ      
     // A1_TABELA
   //  aAdd( aCabec, {"C5_NUM"          , cNum                   ,Nil } ) 
     aAdd( aCabec, {"C5_TIPO"     , "N"                        ,Nil } ) 
     aAdd( aCabec, {"C5_CLIENTE"     , SA1->A1_COD             ,Nil } ) 
     aAdd( aCabec, {"C5_LOJACLI"     , SA1->A1_LOJA            ,Nil } ) 
     aAdd( aCabec, {"C5_CLIENT"     , SA1->A1_COD              ,Nil } ) 
     aAdd( aCabec, {"C5_LOJAENT"     , SA1->A1_LOJA            ,Nil } ) 
     aAdd( aCabec, {"C5_TIPOCLI"     , "F"                     ,Nil } ) 
     aAdd( aCabec, {"C5_CONDPAG"     , _cCOND                  ,Nil } )  // ver 
     aAdd( aCabec, {"C5_EMISSAO" , dDataBase                   ,Nil } ) 
     aAdd( aCabec, {"C5_MOEDA"     , 1                         ,Nil } ) 
     aAdd( aCabec, {"C5_TIPLIB"      , "1"                     ,Nil } ) 
     aAdd( aCabec, {"C5_TXMOEDA" , 2                           ,Nil } ) 
     aAdd( aCabec, {"C5_TABELA" , SA1->A1_TABELA               ,Nil } )    // ver 
     aAdd( aCabec, {"C5_NATUREZ" , alltrim(_cNATURA)           ,Nil } )    // ver 
     aAdd( aCabec, {"C5_TRANSP" , _cTransp                     ,Nil } )    // ver 
     aAdd( aCabec, {"C5_PRIORI" , "99"                         ,Nil } )    // ver 
     aAdd( aCabec, {"C5_TPFRETE" , "C"                         ,Nil } )    // ver 
     aAdd( aCabec, {"C5_VEND1" , (CSV1)->CS1_VEND                ,Nil } )    // ver 
     aAdd( aCabec, {"C5_OBSINT" , _OBSINT                      ,Nil } ) 
     aAdd( aCabec, {"C5_MENNOTA" , _MENNOTA                    ,Nil } ) 
     
//  SC5->C5_OBSINT := ALLTRIM(_nC5_OBSINT)
 // SC5->C5_MENNOTA := _nC5_MENNOTA
     
     
     nItem := 1 
//     u_zArrToTxt(aCabec, .T., "E:\aCabec_PDV.txt")
     dbSelectArea(CSV2)
	 (CSV2)->(dbGoTop())
     While !CSV2->(EOF()) 
          if len(alltrim( (CSV2)->C6_PRODUTO )) >0
           DbSelectArea("SB1") 
           DbSetorder (1) 
           DbSeek( xFilial("SB1") + (CSV2)->C6_PRODUTO ) 
           If eof() 
               lIrAdiante:=.f.       
               MsgStop(" Produto NAO Existe - Verifique! "+STR_PULA+" Cod.Produto :"+ (CSV2)->C6_PRODUTO) 
           Endif                           
           if len(alltrim(SA1->A1_TABELA)) > 0
             DbSelectArea("DA1") 
             DbSetOrder(1) 
             DbSeek( xFilial("DA1") + alltrim(SA1->A1_TABELA) + alltrim((CSV2)->C6_PRODUTO) ) // DA1_CODTAB DA1_CODPRO 
             If eof() 
               //  MsgStop("Cod.Prod : "+alltrim(CSV2->C6_PRODUTO)+" nao existe na tabela "+alltrim(SA1->A1_TABELA)+STR_PULA+" VERIFIQUE !! ") 
                if CSV2->C6_PRCVEN <> SB1->B1_PRV1
                    GrvLogGP(cNum,"Preço Diverge Cod: "+alltrim((CSV2)->C6_PRODUTO)+" No Pedido Excel: R$ "+alltrim(transform((CSV2)->C6_PRCVEN,"@E 999,999.99"))+;
                    " Na Cadastro R$ "+alltrim(transform(SB1->B1_PRV1,"@E 999,999.99"))+ " - SUBSTITUIDO O PRECO NO PEDIDO PELO PRECO DO CADASTRO")
                    _GLog := .t.
                endif
                xValor := (CSV2)->C6_QTDVEN * SB1->B1_PRV1 // Quantidade * Preco de Venda 
                xUnitario := SB1->B1_PRV1
             else   
                // Verifica divergencia de Preço na tabela do cliente e no cadastro do Produto.
                // Irá Gravar no Log de Divergencia do Pedido.
                if  (CSV2)->C6_PRCVEN <> DA1->DA1_PRCVEN
                    GrvLogGP(cNum,"Preço Diverge Cod: "+alltrim((CSV2)->C6_PRODUTO)+" No Pedido Excel: R$ "+alltrim(transform((CSV2)->C6_PRCVEN,"@E 999,999.99"))+;
                    " Na Tabela R$ "+alltrim(transform(DA1->DA1_PRCVEN,"@E 999,999.99"))+ " - SUBSTITUIDO O PRECO NO PEDIDO PELO PRECO DA TABELA")
                    _GLog := .t.
                endif
                //***********************
                // Calculo do Valor(subtotal) caso tenha o item na tabela de preco
                //**************************
                xValor := (CSV2)->C6_QTDVEN * DA1->DA1_PRCVEN // Quantidade * Preco de Venda 
                xUnitario := DA1->DA1_PRCVEN
             Endif                                        
           else
             // Verifica divergencia de Preço no cadastro do Produto.
             // Irá Gravar no Log de Divergencia do Pedido.
             //***********************
                if (CSV2)->C6_PRCVEN <> SB1->B1_PRV1
                    GrvLogGP(cNum,"Preço Diverge Cod: "+alltrim((CSV2)->C6_PRODUTO)+" No Pedido Excel: R$ "+alltrim(transform((CSV2)->C6_PRCVEN,"@E 999,999.99"))+;
                    " Na Cadastro R$ "+alltrim(transform(SB1->B1_PRV1,"@E 999,999.99"))+ " - SUBSTITUIDO O PRECO NO PEDIDO PELO PRECO DO CADASTRO")
                     _GLog := .t.
                endif
                xValor := (CSV2)->C6_QTDVEN * SB1->B1_PRV1 // Quantidade * Preco de Venda 
                xUnitario := SB1->B1_PRV1
           endif
           aAdd( aItem, {} ) 
           aAdd( aItem[nItem], {"C6_ITEM"    , strzero(nItem,2)      , Nil } ) 
           aAdd( aItem[nItem], {"C6_PRODUTO" , SB1->B1_COD           , Nil } ) 
           aAdd( aItem[nItem], {"C6_DESCRI"  , SB1->B1_DESC          , Nil } ) 
           aAdd( aItem[nItem], {"C6_UM"      , SB1->B1_UM            , Nil } ) 
           aAdd( aItem[nItem], {"C6_QTDVEN"  , (CSV2)->C6_QTDVEN     , Nil } ) 
           aAdd( aItem[nItem], {"C6_PRCVEN"  , xUnitario             , Nil } ) 
           aAdd( aItem[nItem], {"C6_PRUNIT"  , xUnitario             , Nil } ) 
           aAdd( aItem[nItem], {"C6_VALOR"   , xValor                , Nil } ) 
           aAdd( aItem[nItem], {"C6_TES"     , alltrim((CSV2)->C6_TES) , Nil } ) 
           aAdd( aItem[nItem], {"C6_QTDLIB"  , 0                     , Nil } ) 
           aAdd( aItem[nItem], {"C6_ENTREG"  , Date()                , Nil } ) 
           aAdd( aItem[nItem], {"C6_TPOP"    , "F"                   , Nil } ) 
           aAdd( aItem[nItem], {"C6_LOCAL"   , "EX"                  , Nil } ) 
           aAdd( aItem[nItem], {"C6_CF"      , (CSV2)->C6_CF         , Nil } ) 
           aAdd( aItem[nItem], {"C6_PRIORI"  , "99"                  , Nil } ) 
           aAdd( aItem[nItem], {"C6_CLI"     , SA1->A1_COD           , Nil } ) 
           aAdd( aItem[nItem], {"C6_LOJA"    , SA1->A1_LOJA          , Nil } )                               
           nItem += 1                              
          endif
          CSV2->(DbSkip())                
     End 
  //   u_zArrToTxt(aItem, .T., "E:\aItem_PDV.txt")
     // Inclui o pedido venda com a rotina automatica 
     if lIrAdiante
        MSExecAuto({|a,b,c| Mata410(a,b,c)},aCabec, aItem, 3)    
        If lMSErroAuto 
          MSGAlert("Erro na Gravacao do Pedido Venda: "+cNum) 
          MostraErro() 
          RollbackSx8()
        else   
          MSGAlert("Processo concluido! Pedido Venda: "+cNum) 
          ConfirmSx8() 
          CSV1->(DbSkip()) 
        EndIf 
     else   
          MSGAlert("Processo NAO concluido! "+STR_PULA+"Foi Encontrado Erros que impedem a inclusao deste pedido"+STR_PULA ) 
          RollbackSx8()
     endif
     if _GLog
       shellExecute( "Open", "C:\Windows\System32\notepad.exe", "LOG_PD"+cNum+".TXT", "C:\TEMP\", 1 )
     endif
     exit
ENDDO 
return(nil)


Static Function GrvLogGP(_cNum,_cTXT)
		      If File("C:\TEMP\LOG_PD"+_cNum+".TXT")
		         hdl := FOpen("C:\TEMP\LOG_PD"+_cNum+".TXT", 1)
		         FSeek(hdl,0,2)
			  Else
		      	if ! ExistDir("C:\TEMP")  
		           nRet := MakeDir( "C:\TEMP")
		           if nRet != 0
		              MsgInfo( "Não foi possível criar o diretório c:\temp . Erro: " + cValToChar( FError() ) )
		              Return
		           endif
		      	endif     
		        hdl := FCreate("C:\TEMP\LOG_PD"+_cNum+".TXT", 0)
		      Endif
  		      FWrite(hdl,_cTXT+CHR(13)+CHR(10))
		      FClose(hdl)
Return


StatiC Function Fecha()
Close(_oPT00005)
Return



Static Function AchaFile(cCodBar)
Local aCompl := {}
Local cCaminho := Caminho
Local lOk := .f.
Local oNf
Local oNfe
Local nArq := 1

If Empty(cCodBar)
	Return .t.
Endif

Static Function GetArq(cFile)        
cFile:= cGetFile( "Arquivo CSV (*.csv) | *.csv", "Selecione o Arquivo Exportado do Excel para CSV",,'C:\temp',.F.,nOr(GETF_LOCALHARD,GETF_NETWORKDRIVE),, ) 
Return cFile

static Function ajusta_TO(x_cTpPv)
cTIN := "01"
if alltrim(x_cTpPv) == "D"
   //  513 - TES DE BONIFICACAO SEM ICM
   //  514 - TES DE BONIFICACAO COM ICM
   cTIN := "03"
elseif alltrim(x_cTpPv) == "I"
   cTIN := "04"
endif
// cDesc := POSICIONE("SF4", 1, xFilial("SF4") + _cTES, "F4_CF")
Return nil
