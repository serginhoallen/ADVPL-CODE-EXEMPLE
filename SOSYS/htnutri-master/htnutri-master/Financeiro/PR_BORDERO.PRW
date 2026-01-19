#include 'protheus.ch'

// definicao das colunas de aList
#define NPOS_FLAG          1
#define NPOS_PREFIXO       2
#define NPOS_TITULO        3
#define NPOS_PARCELA       4
#define NPOS_TIPO          5
#define NPOS_NOMEFOR       6
#define NPOS_CNPJ          7
#define NPOS_EMISSAO       8
#define NPOS_VENCTO        9
#define NPOS_VENCREA      10
#define NPOS_PAGTO    11
#define NPOS_VALOR        12
#define NPOS_SALDO        13
#define NPOS_BCOFOR       14
#define NPOS_AGEFOR       15
#define NPOS_DIGAGE       16
#define NPOS_CCFOR        17
#define NPOS_DIGCON       18
#define NPOS_FORMAPGT     19
#define NPOS_CHEQUE       20
#define NPOS_CBARRA       21
#define NPOS_BCOBOR       22
#define NPOS_AGEBOR       23
#define NPOS_CCBOR        24
#define NPOS_MODELO       25
#define NPOS_TIPOPAG      26
#define NPOS_RECSE2       27
#define NPOS_NSEQ         28
#define NPOS_ACRESC       29
#define NPOS_DECRESC      30

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ DelM060   บAutor  ณJeferson           บ Data ณ  04/11/2004 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina para sele็ao dos titulos a pagar para gera็ใo dos  rบฑฑ
ฑฑบ          ณ Borderos.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ*/
User Function ClwBord()
   //=====================================================//
   //NOMEAR: CLWBORD.PRW
   //NOMEFU: CLWBORD()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Private cCadastro := 'Border๔s de Pagamento'
   Private cPerg     := 'DELM06'
   Private aPerg     := {}
   aadd(aPerg, { "01","Banco:              ","mv_ch1","C", 3,0,0,"G",""              ,"mv_par01" ,""            ,""          ,""     ,"SA6"})
   aadd(aPerg, { "02","Ag๊ncia:            ","mv_ch2","C", 5,0,0,"G",""              ,"mv_par02" ,""            ,""          ,""     ,""})
   aadd(aPerg, { "03","Cta Corrente:       ","mv_ch3","C",10,0,0,"G",""              ,"mv_par03" ,""            ,""          ,""     ,""})
   aadd(aPerg, { "04","Da Data Vencto:     ","mv_ch4","D", 8,0,0,"G",""              ,"mv_par04" ,""            ,""          ,""     ,""})
   aadd(aPerg, { "05","At้ a Data Vencto:  ","mv_ch5","D", 8,0,0,"G",""              ,"mv_par05" ,""            ,""          ,""     ,""})
   aadd(aPerg, { "06","Moeda:              ","mv_ch6","C", 1,0,0,"G","Entre('1','5')","mv_par06" ,""            ,""          ,""     ,""})
   aadd(aPerg, { "07","Ordenar por:        ","mv_ch7","N", 1,0,3,"C",""              ,"mv_par07" ,"Data Vencto" ,"Fornecedor","Valor",""})
   u_htsx1(cperg, aperg)
                        
   If Pergunte( cPerg, .t. )
   	if dDataBase<>MV_PAR05
   		alert("DATABASE INVALIDA PARA O VENCIMENTO !")
   		return .t.
   	endif	
      Processa( {|| DM06Proc( mv_par01, mv_par02, mv_par03, mv_par04, mv_par05, mv_par06, mv_par07 ) }, cCadastro, 'Selecionando dados...' )
   EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDM06Proc  บAutor  ณMicrosiga           บ Data ณ  04/28/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Processamento                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DM06Proc( cBanco, cAgencia, cConta, dDataDe, dDataAte, cMoeda, nOrdem )
   //=====================================================//
   //NOMEAR: CLWBORD.PRW
   //NOMEFU: DM06PROC( CBAN
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local oDlg
   Local oList
   Local aList  := {}
   Local aHeadCpos := { '', 'Prefixo', 'No Titulo', 'Parc', 'Tipo', 'Fornecedor', 'CNPJ', 'Data Emissao', 'Vencimento', 'Vencto Real','Dt Pagto', 'Vlr.Titulo', 'Saldo', 'Bco Forn', 'Age Forn','Dig.Age.','C/C Fornec','Dig.Con.', 'Forma Pagto', 'Cheque', 'C.Barras', 'Bco Bordero', 'Age Bordero', 'C/C Bordero', 'Modelo', 'Tipo  ', 'Seq.' }
   Local aColSizes := { 8 , 20       , 30         , 10    , 20    , 70          , 50    , 40            , 40          , 40           , 40       , 50          , 50     , 30        , 10        , 05       , 10         , 05       , 20           , 50      , 150       , 30           , 30           , 45           , 20      , 20      , 20 }
   Local nOpcA
   Local aButEnc := { { 'PENDENTE', {|| aList := u_DM06Mark( aList ), oList:Refresh() }, 'Selecao' }, ;
   { 'ANALITIC', {|| u_DM06ViewTit( aList[ oList:nAt, NPOS_RECSE2 ] ) }, 'Visualizar' }, ;
   { 'ANALITIC', {|| u_DM06ConFat( aList[ oList:nAt, NPOS_RECSE2 ] ) }, 'Fatura' } }
   Local cPesq  := Space( 50 )
   Local cOrdPesq := ''
   Private nSeq    := 0
   Private aOrdem := { 'Fornecedor', 'CNPJ Fornecedor', 'No Titulo', 'Vencimento', 'Valor','Seq.' }
   Private aPosOrd := { NPOS_NOMEFOR, NPOS_CNPJ, NPOS_TITULO, NPOS_VENCTO, NPOS_VALOR, NPOS_NSEQ }
   Private lMarkAll    := .f.
   Private oOk  := Loadbitmap( GetResources(), 'LBOK')
   Private oNo  := Loadbitmap( GetResources(), 'LBNO')
   Private oQtdTit
   Private nQtdTit := 0
   Private oValTit
   Private nValTit := 0
                                                           //                  alt lar
   Define MsDialog oDlg Title cCadastro + ' - Tํtulos-DM06PROC' From 30,10 To 600,1200 Of oMainWnd Pixel  // 460 780

   @ 035,004 Say 'Quant Tํtulos:' Of oDlg Pixel   //205
   @ 035,044 Say oQtdTit Var nQtdTit Picture '@E 999,999,999' Size 050,008 Of oDlg Pixel
   @ 035,204 Say 'Valor Total:' Of oDlg Pixel
   @ 035,244 Say oValTit Var nValTit Picture '@E 999,999,999,999.99' Size 060,008 Of oDlg Pixel
   
   @ 055,004 ComboBox oCmb Var cOrdPesq Items aOrdem Size 085,058 Of oDlg Pixel
   @ 055,090 Get cPesq Size 130,08 Of oDlg Pixel
   @ 055,222 Button 'Pesquisar' Size 42, 10 Action PesqList( cOrdPesq, cPesq, @oList, aList ) Of oDlg Pixel
   oList:= TWBrowse():New( 75,10,580,200,,aHeadCpos,aColSizes,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)   // 29,4,378,171
   oList:nFreeze := 1
   oList:bLDblClick := { || aList := DM06Selec( oList:nAt, aList ), oList:Refresh() }
   DM06Add( @oList, @aList, cBanco, cAgencia, cConta, dDataDe, dDataAte, cMoeda, nOrdem )
   Activate MsDialog oDlg On Init EnchoiceBar( oDlg, {||( nOpcA := 1, oDlg:End() )}, {||( nOpcA := 0, oDlg:End() )},, aButEnc ) Centered
   If nOpcA == 1
      DM06Grava( aList )
   EndIf
return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDM06Add   บAutor  ณMicrosiga           บ Data ณ  04/28/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para selecionar os titulos                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DM06Add( oList, aList, cBanco, cAgencia, cConta, dDataDe, dDataAte, cMoeda, nOrdem )
   //=====================================================//
   //NOMEAR: CLWBORD.PRW
   //NOMEFU: DM06ADD( OLIST
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cQuery
   Local aStru  := {}
   Local ni
   aList := {}
   SX3->( dbSetOrder( 2 ) )
   SX3->( dbSeek( 'E2_PREFIXO' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_NUM'  , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_PARCELA' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_TIPO' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_FORNECE' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, 20             , SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_LOJA' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_NOMFOR' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'A2_CGC'  , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_EMISSAO' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_VENCTO' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_VENCREA' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_PAGTO'  , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_VALOR' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_SALDO' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'A2_BANCO' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'A2_AGENCIA' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'A2_NUMCON' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_NBANCO' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_MODELO' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_TIPOPAG' , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_DIGCTA'  , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_DIGAGE'  , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'A2_DIGCTA'  , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'A2_DIGAGE'  , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_ACRESC'  , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
   SX3->( dbSeek( 'E2_DECRESC'  , .f. ) ); aAdd( aStru, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )

   cQuery := ""
   aEval( aStru, { |x| cQuery += "," + AllTrim( x[ 1 ] ) } )

   cQuery := "select " + SubStr( cQuery, 2 ) + ", SE2.R_E_C_N_O_"
   cQuery += " from " + RetSqlName( 'SE2' ) + " SE2, " + RetSqlName( "SA2" ) + " SA2"
   cQuery += " where E2_FILIAL = '" + xFilial( 'SE2' ) + "'"
   cQuery += " and E2_VENCREA between '" + DtoS( dDataDe )  + "' and '" + DtoS( dDataAte )  + "'"
   cQuery += " and E2_TIPO not in  ( 'PR ', 'NDF', 'DFC')"
   cQuery += " and E2_SALDO > 0"
   cQuery += " and E2_MOEDA = '" + cMoeda + "'"
   cQuery += " and E2_NUMBOR = '" + Space( Len( SE2->E2_NUMBOR ) ) + "'
   cQuery += " and E2_DATALIB <> '' "
   cQuery += " and SE2.D_E_L_E_T_ = ' '"
   cQuery += " and A2_FILIAL = '" + xFilial( 'SA2' ) + "'"
   cQuery += " and A2_COD = E2_FORNECE"
   cQuery += " and A2_LOJA = E2_LOJA"
   cQuery += " and A2_EST <> 'EX'"
   cQuery += " and SA2.D_E_L_E_T_ = ' '"

   If nOrdem == 1
      cQuery += " order by E2_VENCREA, E2_PREFIXO, E2_NUM, E2_PARCELA"
   ElseIf nOrdem == 2
      cQuery += " order by E2_NOMFOR, E2_PREFIXO, E2_NUM, E2_PARCELA"
   Else
      cQuery += " order by E2_VALOR, E2_PREFIXO, E2_NUM, E2_PARCELA"
   EndIf

   cQuery := ChangeQuery( cQuery )

   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'SE2TMP', .t., .t. )

   For ni := 1 to Len( aStru )
      If aStru[ ni, 2 ] <> 'C'
         TCSetField( 'SE2TMP', aStru[ ni, 1 ], aStru[ ni, 2 ], aStru[ ni, 3 ], aStru[ ni, 4 ] )
      EndIf
   Next

   // carrega as posicoes para o vetor listbox
   While SE2TMP->( !Eof() )

      // Verifica se jแ foi compensado - neste caso, o decrescimo jแ foi aplicado.
      // Machado 15/02/11
      cQuery:= "SELECT * FROM SE5010 WHERE D_E_L_E_T_=' '"
      cQuery+= "  AND E5_PREFIXO='"+SE2TMP->E2_PREFIXO+"'"
      cQuery+= "  AND E5_NUMERO ='"+SE2TMP->E2_NUM    +"'"
      cQuery+= "  AND E5_PARCELA='"+SE2TMP->E2_PARCELA+"'"
      //cQuery+= "  AND E5_MSFIL  ='"+SE2TMP->E2_FILIAL +"'"
      cQuery+= "  AND E5_FORNECE='"+SE2TMP->E2_FORNECE+"'"
      cQuery+= "  AND (E5_MOTBX  ='CEC' OR E5_MOTBX  ='CMP')"   // 'CMP' foi incluido em 10/04/13 devido tit 01-00006662 (reimer)
      cQuery := ChangeQuery( cQuery )
      dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'JACMP', .t., .t. )
      ltemcomp:=!EMPTY(JACMP->E5_NUMERO)
      dbselectarea("JACMP")
      dbCloseArea()

      aAdd( aList, { .f., ;
      SE2TMP->E2_PREFIXO, ;
      SE2TMP->E2_NUM, ;
      SE2TMP->E2_PARCELA, ;
      SE2TMP->E2_TIPO, ;
      SE2TMP->E2_NOMFOR, ;
      SE2TMP->A2_CGC, ;
      SE2TMP->E2_EMISSAO, ;
      SE2TMP->E2_VENCTO, ;
      SE2TMP->E2_VENCREA, ;
      If(Empty(SE2TMP->E2_PAGTO),SE2TMP->E2_VENCREA,SE2TMP->E2_PAGTO), ;
      SE2TMP->E2_VALOR, ;
      SE2TMP->E2_SALDO-if(ltemcomp,0,SE2TMP->E2_DECRESC)+SE2TMP->E2_ACRESC, ;
      SE2TMP->A2_BANCO, ;
      SE2TMP->A2_AGENCIA, ;
      SE2TMP->A2_DIGAGE, ;
      SE2TMP->A2_NUMCON, ;
      SE2TMP->A2_DIGCTA, ;
      "", ;
      "", ;
      SE2TMP->E2_NBANCO, ;
      cBanco, ;
      cAgencia, ;
      cConta, ;
      SE2TMP->E2_MODELO, ;
      SE2TMP->E2_TIPOPAG, ;
      SE2TMP->R_E_C_N_O_ , ;
      "" } )

      SE2TMP->( dbSkip() )
   End

   SE2TMP->( dbCloseArea() )

   If Len( aList ) == 0
      MsgInfo( 'Nใo existem tํtulos nos parโmetros informados!', cCadastro )
      aAdd( aList, { .f., '', '', '', '', '', '', CtoD( '' ), CtoD( '' ), CtoD( '' ), CtoD( '' ), 0, 0, '', '', '', '', '', '', '', '', '', '', '', '', '' , '' ,''} )
      //  1   2   3   4   5   6   7   8           9           10          11          12 13 14 15  16  17  18  19  20  21  22  23  24  25   26   27  28
   EndIf

   // configura a marcacao dos itens
   //MarcaTodos()

   oList:SetArray( aList )

   oList:bLine := { || { If( aList[ oList:nAt, 01 ], oOk, oNo ), ;
   aList[ oList:nAt, 02 ], ;
   aList[ oList:nAt, 03 ], ;
   aList[ oList:nAt, 04 ], ;
   aList[ oList:nAt, 05 ], ;
   aList[ oList:nAt, 06 ], ;
   aList[ oList:nAt, 07 ], ;
   aList[ oList:nAt, 08 ], ;
   aList[ oList:nAt, 09 ], ;
   aList[ oList:nAt, 10 ], ;
   aList[ oList:nAt, 11 ], ;
   Transform( aList[ oList:nAt, 12 ], PesqPict( 'SE2', 'E2_VALOR'  )), ;
   Transform( aList[ oList:nAt, 13 ], PesqPict( 'SE2', 'E2_SALDO'  )), ;
   aList[ oList:nAt, 14 ], ;
   aList[ oList:nAt, 15 ], ;
   aList[ oList:nAt, 16 ], ;
   aList[ oList:nAt, 17 ], ;
   aList[ oList:nAt, 18 ], ;
   aList[ oList:nAt, 19 ], ;
   aList[ oList:nAt, 20 ], ;
   aList[ oList:nAt, 21 ], ;
   aList[ oList:nAt, 22 ], ;
   aList[ oList:nAt, 23 ], ;
   aList[ oList:nAt, 24 ], ;
   aList[ oList:nAt, 25 ], ;
   aList[ oList:nAt, 26 ], ;
   aList[ oList:nAt, 27 ], ;
   aList[ oList:nAt, 28 ] } }
   oList:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDM06Mark  บAutor  ณMicrosiga           บ Data ณ  04/28/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao de Selecao (Marca/Desmarca) os Titulos             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function DM06Mark( aArray )
   //=====================================================//
   //NOMEAR: CLWBORD.PRW
   //NOMEFU: DM06MARK( AARRAY
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nPos
   For nPos := 1 to Len( aArray )
      nSeq := 0
      // se nao estao todos marcados e foi informado um tes...
      If !lMarkAll .and. ( !Empty( aArray[ nPos, NPOS_CBARRA ] ) .or. ;
         ( !Empty( aArray[ nPos, NPOS_CCFOR ] ) .and. !Empty( aArray[ nPos, NPOS_AGEFOR ] ) .and. !Empty( aArray[ nPos, NPOS_BCOFOR ] ) ) )
         If !aArray[ nPos, NPOS_FLAG ]
            nQtdTit ++
            nValTit += aArray[ nPos, NPOS_SALDO ]
         EndIf
         aArray[ nPos, NPOS_FLAG ] := .t.
         DM060ModTp( @aArray, nPos )
         nSeq++
         aArray[ nPos, NPOS_NSEQ ] := StrZero(nSeq,3)
      Else
         If aArray[ nPos, NPOS_FLAG ]
            nQtdTit --
            nValTit -= aArray[ nPos, NPOS_SALDO ]
         EndIf
         aArray[ nPos, NPOS_FLAG ] := .f.
         aArray[ nPos, NPOS_NSEQ ] := ' '
      EndIf
   Next nPos
   lMarkAll := !lMarkAll
   oQtdTit:Refresh()
   oValTit:Refresh()
Return( aArray )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDM06ViewTitบAutor  ณMicrosiga          บ Data ณ  04/28/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para visualizar o titulo                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function DM06ViewTit( nRecNo )
   //=====================================================//
   //NOMEAR: CLWBORD.PRW
   //NOMEFU: DM06VIEWTIT( NRE
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local aArea   := GetArea()
   SE2->( dbGoTo( nRecNo ) )
   AxVisual( 'SE2', nRecNo, 2 )
   RestArea( aArea )
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPesqList  บAutor  ณMicrosiga           บ Data ณ  04/28/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para pesquisar titulos                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PesqList( cOrdPesq, cPesq, oList, aList )
   //=====================================================//
   //NOMEAR: CLWBORD.PRW
   //NOMEFU: PESQLIST( CORD
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nLin
   Local nCol := aPosOrd[ aScan( aOrdem, cOrdPesq ) ]
   If ValType( aList[ 1, nCol ] ) == 'N'
      nLin := aScan( aList, { |x| x[ nCol ] = Val( cPesq ) } )
   ElseIf ValType( aList[ 1, nCol ] ) == 'D'
      nLin := aScan( aList, { |x| x[ nCol ] = CtoD( AllTrim( cPesq ) ) } )
   Else
      nLin := aScan( aList, { |x| x[ nCol ] = AllTrim( cPesq ) } )
   EndIf
   If nLin > 0
      oList:nAt := nLin
      oList:SetFocus()
      oList:Refresh()
   EndIf
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDM06Selec บAutor  ณMicrosiga           บ Data ณ  04/28/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para selecionar um titulo individualmente.          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function DM06Selec( nIt, aArray )
   //=====================================================//
   //NOMEAR: CLWBORD.PRW
   //NOMEFU: DM06SELEC( NIT
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//

   Local oDlg1, oBut1, oBut2
   Local nOpc  := 0
   Local cBcoBor := aArray[ nIt, NPOS_BCOBOR ]
   Local cAgeBor := aArray[ nIt, NPOS_AGEBOR ]
   Local cConBor := aArray[ nIt, NPOS_CCBOR ]
   Local cBcoFor := aArray[ nIt, NPOS_BCOFOR ]
   Local cAgeFor := aArray[ nIt, NPOS_AGEFOR ]
   Local cDigAge := aArray[ nIt, NPOS_DIGAGE ]
   Local cConFor := aArray[ nIt, NPOS_CCFOR ]
   Local cDigCon := aArray[ nIt, NPOS_DIGCON ]
   Local cCodBar := aArray[ nIt, NPOS_CBARRA ]
   Local dVencRea := aArray[ nIt, NPOS_VENCREA ]
   Local dPagto    := If(Empty(aArray[ nIt, NPOS_PAGTO ]),aArray[ nIt, NPOS_VENCREA ],aArray[ nIt, NPOS_PAGTO ])
   Local nSaldo := aArray[ nIt, NPOS_SALDO ]
   Local lCheque := .f.


   If GetNewPar("MV_VLTITAD",.F.) .And. !(aArray[nIt,5] $ MVPAGANT+"/"+MV_CPNEG)

      SE2->( dbGoTo( aArray[ nIt, NPOS_RECSE2 ] ) )

      nBusca := F090BuscAD( "SE2", SE2->E2_FORNECE, SE2->E2_LOJA )

      If nBusca <> 0
         lAD := .T.
         cMsg := "O Fornecedor deste titulo possui "
         Do Case
         Case nBusca = 1 // Adiantamento
            cMsg += "Adiantamento."
         Case nBusca = 2 // Devolucao
            cMsg += "Devolucao."
         EndCase
         cMsg += chr(13)+chr(10)
         cMsg += "Deseja mesmo assim seleciona-lo ?"
         If !MsgYesNo( cMsg )
            Return(aArray)
         Endif
      Endif
   Endif

   SE2->( dbGoTo( aArray[ nIt, NPOS_RECSE2 ] ) )
   // u_fa080chk() // verifica titulos a receber do fornecedor REMOVIDA DO PROJETO EM 06/09/12 - MACHADO

   If !aArray[ nIt, NPOS_FLAG ]

      Define msDialog oDlg1 Title cCadastro+'-DM06SELEC' From 00,00 To 15,45 Of oMainWnd

      @ 10,005 Say 'Bco Bor' Of oDlg1 Pixel
      @ 10,040 Say 'Age Bor' Of oDlg1 Pixel
      @ 10,080 Say 'Cta Bor' Of oDlg1 Pixel
      @ 18,005 msGet cBcoBor Picture '@!' F3 'SA6' Valid !Empty( cBcoBor ) Size 015,008 Of oDlg1 Pixel
      @ 18,040 msGet cAgeBor Picture '@!' Valid !Empty( cAgeBor ) Size 020,008 Of oDlg1 Pixel
      @ 18,080 msGet cConBor Picture '@!' Valid !Empty( cConBor ) Size 050,008 Of oDlg1 Pixel

      @ 29,005 Say 'Bco Forn' Of oDlg1 Pixel
      @ 29,040 Say 'Age Forn   Dg' Of oDlg1 Pixel
      @ 29,080 Say 'Cta Forn          Dg' Of oDlg1 Pixel
      @ 37,005 msGet cBcoFor Picture '@!' Size 015,008 Of oDlg1 Pixel
      @ 37,040 msGet cAgeFor Picture '@!' Size 020,008 Of oDlg1 Pixel
      @ 37,066 msGet cDigAge Picture '@!' Size 005,008 Of oDlg1 Pixel
      @ 37,080 msGet cConFor Picture '@!' Size 050,008 Of oDlg1 Pixel
      @ 37,131 msGet cDigCon Picture '@!' Size 010,008 Of oDlg1 Pixel

      @ 48,005 Say 'C๓digo de Barras' Of oDlg1 Pixel
      @ 56,005 msGet cCodBar Picture '@R 99999.99999 99999.999999 99999.999999 9 99999999999999' Size 155,008 Of oDlg1 Pixel

      @ 67,005 Say 'Vencto' Of oDlg1 Pixel
      @ 75,005 msGet dVencRea Size 050,008 Of oDlg1 Pixel When .F.

      @ 67,070 Say 'Dt Pagto' Of oDlg1 Pixel
      @ 75,070 msGet dPagto Size 050,008 Of oDlg1 Pixel

      @ 67,130 Say 'Saldo' Of oDlg1 Pixel
      @ 75,130 msGet nSaldo Picture PesqPict( 'SE2', 'E2_SALDO'  ) When .F. Size 050,008 Of oDlg1 Pixel

      @ 90,005 CheckBox lCheque Prompt 'Cheque Administrativo' ;
      When !Empty( cBcoFor ) .and. !Empty( cAgeFor ) .and. !Empty( cConFor ) Size 090,008 Of oDlg1 Pixel

      @ 037,145 Button 'Atualiza' Size 30,10 Action DM06GrvFor(nIt,aArray,cBcoFor,cAgeFor,cDigAge,cConFor,cDigCon) Of oDlg1 Pixel
      Define sButton oBut1 From 097,110 Type 01 Enable Of oDlg1 Pixel Action ( If(Valida(cBcoFor,cAgeFor,cConFor,cCodBar),Eval({ || nOpc:=1, oDlg1:End() }),;
      Alert("Aten็ใo. Preencha os dados bancแrios ou o c๓digo de barras.") ) )
      Define sButton oBut2 From 097,145 Type 02 Enable Of oDlg1 Pixel Action ( oDlg1:End() )

      Activate msDialog oDlg1 Center

      If nOpc == 1

         If len(alltrim(cCodBar)) == 33
            cCodBar := ALLTRIM(cCodBar) + str(dVencRea-ctod("07/10/1997"),4)
            cCodBar += strzero(nSaldo,8)+substr(str(nSaldo,10,2),9)
         Endif
         aArray[ nIt, NPOS_FLAG ] := .t.
         aArray[ nIt, NPOS_BCOBOR ] := cBcoBor
         aArray[ nIt, NPOS_AGEBOR ] := cAgeBor
         aArray[ nIt, NPOS_CCBOR ] := cConBor
         aArray[ nIt, NPOS_BCOFOR ] := cBcoFor
         aArray[ nIt, NPOS_AGEFOR ] := cAgeFor
         aArray[ nIt, NPOS_DIGAGE ] := cDigAge
         aArray[ nIt, NPOS_CCFOR ] := cConFor
         aArray[ nIt, NPOS_DIGCON ] := cDigCon
         aArray[ nIt, NPOS_CBARRA ] := cCodBar
         aArray[ nIt, NPOS_VENCREA ] := dVencRea
         aArray[ nIt, NPOS_PAGTO ] := dPagto
         aArray[ nIt, NPOS_SALDO ] := nSaldo
         aArray[ nIt, NPOS_CHEQUE ] := If( lCheque, 'Sim', '' )


         If !Empty(cCodBar)
            aArray[ nIt, NPOS_BCOFOR ] := SubStr(cCodBar,1,3)
         Endif

         DM060ModTp( @aArray, nIt )

         nQtdTit ++
         nValTit += aArray[ nIt, NPOS_SALDO ]

         nSeq++
         aArray[ nIt, NPOS_NSEQ ] := StrZero(nSeq,3)

      EndIf
   Else
      aArray[ nIt, NPOS_FLAG ] := .f.
      aArray[ nIt, NPOS_CHEQUE ] := ''

      nQtdTit--
      nValTit -= aArray[ nIt, NPOS_SALDO ]
   EndIf

   oQtdTit:Refresh()
   oValTit:Refresh()

Return( aArray )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDM060ModTp บAutor  ณMicrosiga          บ Data ณ  04/28/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que define o tipo de pagamento confrme o preenchi-  บฑฑ
ฑฑบ          ณ mento das informacoes solicitadas.                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function DM060ModTp( aList, nI )
   //=====================================================//
   //NOMEAR: CLWBORD.PRW
   //NOMEFU: DM060MODTP( AL
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   vModelo:="XX"
   // regra para definicao do modelo e tio
   aList[nI, NPOS_MODELO]  := '20'
   aList[nI, NPOS_TIPOPAG] := ''

   // credito em conta corrente
   If !Empty(aList[nI, NPOS_BCOFOR]) .and. !Empty(aList[nI, NPOS_AGEFOR]) .and. !Empty(aList[nI, NPOS_CCFOR]) .and. aList[nI, NPOS_BCOFOR] == aList[nI, NPOS_BCOBOR] .and. Empty(aList[nI, NPOS_CBARRA])
      aList[nI, NPOS_TIPOPAG] := "01"
   EndIf

   // DOC/TED
   If !Empty(aList[nI, NPOS_BCOFOR]) .and. !Empty(aList[nI, NPOS_AGEFOR]) .and. !Empty(aList[nI, NPOS_CCFOR]) .and. aList[nI, NPOS_BCOFOR] <> aList[nI, NPOS_BCOBOR] .and. Empty(aList[nI, NPOS_CBARRA])
      aList[nI, NPOS_TIPOPAG] := "03"
   EndIf

   // OP DISPONIVEL SEM AVISO
   If Empty(aList[nI, NPOS_BCOFOR]) .and. Empty(aList[nI, NPOS_AGEFOR]) .and. Empty(aList[nI, NPOS_CCFOR]) .and. Empty(aList[nI, NPOS_CBARRA])
      aList[nI, NPOS_TIPOPAG] := "10"
   EndIf

   // pagamento via boleto do proprio banco do bordero
   If !Empty(aList[nI, NPOS_BCOFOR]) .And. aList[nI, NPOS_BCOFOR] == aList[nI, NPOS_BCOBOR] .and. !Empty(aList[nI, NPOS_CBARRA])
      aList[nI, NPOS_TIPOPAG] := "30"
   EndIf

   // pagamento de titulos de outros bancos
   If !Empty(aList[nI, NPOS_BCOFOR]) .And. aList[nI, NPOS_BCOFOR] <> aList[nI, NPOS_BCOBOR] .and. !Empty(aList[nI, NPOS_CBARRA])
      aList[nI, NPOS_TIPOPAG] := "31"
   EndIf

   // pagamento com cheque administrativo
   If !Empty(aList[nI, NPOS_BCOFOR]) .and. !Empty(aList[nI, NPOS_AGEFOR]) .and. !Empty(aList[nI, NPOS_CCFOR]) .and. !Empty(aList[nI, NPOS_CHEQUE])
      aList[nI, NPOS_TIPOPAG] := "02"
   EndIf

   // outros
   If (Empty(aList[nI, NPOS_BCOFOR]) .and. Empty(aList[nI, NPOS_AGEFOR]) .and. Empty(aList[nI, NPOS_CCFOR]) .and. Empty(aList[nI, NPOS_CBARRA])) .and. aList[nI, NPOS_TIPOPAG] == ''
      aList[nI, NPOS_TIPOPAG] := "00"
      aList[nI, NPOS_MODELO] := "97"
      alert("TipoPag=00; Avise Programadores.")
   EndIf

   if aList[nI, NPOS_TIPOPAG] == ''
      alert("Nใo foi possivel encaixa-lo em nenhum Modelo. Avise Programadores.")
   endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDM06Grava บAutor  ณMicrosiga           บ Data ณ  04/28/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para gravar o bordero                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function DM06Grava( aList )
   //=====================================================//
   //NOMEAR: CLWBORD.PRW
   //NOMEFU: DM06GRAVA( ALI
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//

   Local nI
   Local cTipo, cMode
   Local cBco := "XXX"
   Local cAge := "XXXXXX"
   Local cCta := "XXXXXXXXXXXXXXX"
   Local cTipo := "XX"
   Local cBord := GetMV( 'MV_NUMBORP' )

   aList := aSort( aList ,,,{ |x,y| X[NPOS_BCOBOR]+X[NPOS_AGEBOR]+X[NPOS_CCBOR]+X[NPOS_TIPOPAG] < y[NPOS_BCOBOR]+y[NPOS_AGEBOR]+y[NPOS_CCBOR]+y[NPOS_TIPOPAG] } )

   For nI := 1 to Len( aList )

      If !aList[ nI, NPOS_FLAG ]
         Loop
      EndIf

      // novo num bordero
      If aList[nI, NPOS_BCOBOR]+aList[nI, NPOS_AGEBOR]+aList[nI, NPOS_CCBOR]+aList[nI, NPOS_TIPOPAG] <> cBco+cAge+cCta+cTipo

         cBco   := aList[nI, NPOS_BCOBOR]
         cAge   := aList[nI, NPOS_AGEBOR]
         cCta   := aList[nI, NPOS_CCBOR]
         cTipo  := aList[nI, NPOS_TIPOPAG]
         cBord  := Soma1( cBord, 6 )

         PutMV( 'MV_NUMBORP', cBord )

         Aviso( cCadastro , 'Bordero No. ' + cBord , {'OK'} )
      EndIf

      cMode  := aList[nI, NPOS_MODELO]
      cTipo  := aList[nI, NPOS_TIPOPAG]

      SE2->( dbGoTo( aList[ nI, NPOS_RECSE2 ] ) )

      SEA->( RecLock("SEA",.T.) )
      SEA->EA_FILIAL    := xFilial("SEA")
      SEA->EA_PREFIXO   := aList[nI, NPOS_PREFIXO]
      SEA->EA_NUM       := aList[nI, NPOS_TITULO]
      SEA->EA_PARCELA   := aList[nI, NPOS_PARCELA]
      SEA->EA_PORTADO   := aList[nI, NPOS_BCOBOR]
      SEA->EA_AGEDEP    := aList[nI, NPOS_AGEBOR]
      SEA->EA_NUMBOR    := cBord
      SEA->EA_DATABOR   := dDataBase
      SEA->EA_TIPO      := aList[nI, NPOS_TIPO]
      SEA->EA_CART      := "P"
      SEA->EA_FORNECE   := SE2->E2_FORNECE
      SEA->EA_LOJA      := SE2->E2_LOJA
      SEA->EA_NUMCON    := aList[nI, NPOS_CCBOR]
      SEA->EA_MODELO    := cTipo
      SEA->EA_TIPOPAG   := cMode
      SEA->EA_SEQ       := aList[nI, NPOS_NSEQ]
      SEA->EA_FILORIG	:= cFilAnt   // machado 26/09/13
      SEA->( MsUnlock() )

      SE2->( RecLock("SE2",.f.) )
      SE2->E2_NUMBOR    := SEA->EA_NUMBOR
      SE2->E2_VENCREA   := aList[nI, NPOS_VENCREA]
      SE2->E2_PAGTO     := aList[nI, NPOS_PAGTO]
      SE2->E2_BCOBOR    := SEA->EA_PORTADO
      SE2->E2_AGEBOR    := SEA->EA_AGEDEP
      SE2->E2_CTABOR    := SEA->EA_NUMCON
      SE2->E2_BCOPAG    := aList[nI, NPOS_BCOFOR]
      SE2->E2_BCOFOR    := aList[nI, NPOS_BCOFOR]
      SE2->E2_AGEFOR    := aList[nI, NPOS_AGEFOR]
      SE2->E2_DIGAGE    := aList[nI, NPOS_DIGAGE]
      SE2->E2_CTAFOR    := aList[nI, NPOS_CCFOR]
      SE2->E2_DIGCTA    := aList[nI, NPOS_DIGCON]
      SE2->E2_NBANCO    := aList[nI, NPOS_CBARRA]
      SE2->E2_MODELO    := cTipo
      SE2->E2_TIPOPAG   := cMode
      SE2->E2_PORTADO   := AllTrim(cBco)
      SE2->( MsUnlock() )
                                    
   Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDM06GrvForบAutor  ณMicrosiga           บ Data ณ  04/28/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para atualizar o cadastro de fornecedor com os dadosบฑฑ
ฑฑบ          ณ bancario digitados no titulo.                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function DM06GrvFor(nIt,aArray,cBco,cAge,cDAge,cCon,cDCon)
   //=====================================================//
   //NOMEAR: CLWBORD.PRW
   //NOMEFU: DM06GRVFOR(NIT
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//

   If MsgYesNo('Deseja Atualizar o Cadastro de Fornecedores com os Seguintes Dados Bancแrios?' + chr( 10 ) + ;
      'Banco   : ' + Alltrim(cBco)  + ' Agencia : ' + Alltrim(cAge) + '-' + Alltrim(cDAge) + chr( 10 ) + ;
      'Conta   : ' + Alltrim(cCon) + Space(01) + Alltrim(cDCon) )

      SE2->( dbGoTo( aArray[ nIt, NPOS_RECSE2 ] ) )
      SA2->( dbSetOrder( 1 ) )
      SA2->( dbSeek( xFilial('SA2')+SE2->E2_FORNECE+SE2->E2_LOJA , .F. ) )

      SA2->( RecLock("SA2",.F.) )
      SA2->A2_BANCO     := cBco
      SA2->A2_AGENCIA   := cAge
      SA2->A2_DIGAGE    := cDAge
      SA2->A2_NUMCON    := cCon
      SA2->A2_DIGCTA    := cDCon
      SA2->( MsUnlock() )
   Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVerTitPa  บAutor  ณMicrosiga           บ Data ณ  04/28/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para visualizar os titulos PAs do fornecedor        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VerTitPa(cFornece, cLoja)
   //=====================================================//
   //NOMEAR: CLWBORD.PRW
   //NOMEFU: VERTITPA(CFORNEC
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//

   Local oDlgPA
   Local oBut1PA
   Local oBut2PA
   Local aArea     := GetArea()
   Local aAreaSC6  := SC6->( GetArea() )
   Local aAreaSE2  := SE2->( GetArea() )
   Local lRet      := .T.
   Local cChave    := cFornece+cLoja
   Private aListPAs    := Array(0)
   Private oListPAs


   dbSelectArea('SE2')
   dbSetOrder(6)
   dbSeek(xFilial('SE2')+cChave)

   Do While !Eof() .and. xFilial('SE2')+SE2->E2_FORNECE+SE2->E2_LOJA == SE2->E2_FILIAL+cChave
      If (SE2->E2_TIPO == 'PA ' .and. SE2->E2_SALDO > 0)  .OR. (SE2->E2_TIPO=='NDF' .and. SE2->E2_SALDO > 0)
         Aadd(aListPAs, {SE2->E2_PREFIXO,;
         SE2->E2_NUM,;
         SE2->E2_TIPO,;
         SE2->E2_EMISSAO,;
         SE2->E2_VENCTO,;
         Transform(SE2->E2_SALDO,"@E 99,999,999.99")})
      EndIf
      dbSkip()
   EndDo

   // se encontrou algum PA com saldo monta a tela de visualizacao
   If Len(aListPAs) > 0
      // pergunta
      If MsgYesNo('Existem PAs ou NDFs para este Fornecedor, deseja visualizar?')
         // monto uma Dialog com um Browse do SC6 para selecao
         DEFINE MSDIALOG oDlgPA TITLE 'PAs/NDF para o Fornecedor-VERTITPA' FROM 0,0 TO 18,80 OF oMainWnd

         DEFINE SBUTTON oBut1PA FROM 115,220 TYPE 01 ENABLE OF oDlgPA PIXEL ACTION (lRet := .T., oDlgPA:End())
         DEFINE SBUTTON oBut2PA FROM 115,255 TYPE 02 ENABLE OF oDlgPA PIXEL ACTION (lRet := .F., oDlgPA:End())
         oBut1PA:cToolTip := 'Aceitar'
         oBut2PA:cToolTip := 'Nao aceitar'

         @ 02,02  LISTBOX oListPAs  FIELDS HEADER 'Prefixo',;
         'No Titulo',;
         'Tipo',;
         'DT Emissao',;
         'Vencimento',;
         'Saldo'  SIZE 300,110 PIXEL

         // atualiza o ListBox com os novos dados
         Refresh_Vertit()

         ACTIVATE MSDIALOG oDlgPA CENTERED
      EndIf
   EndIf

   RestArea(aAreaSE2)
   RestArea(aAreaSC6)
   RestArea(aArea)

Return(lRet)



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณListRefresบAuthor ณMarllon Figueiredo  บ Date ณ  10/04/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza o vetor de lista de itens                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Refresh_Vertit()
   //=====================================================//
   //NOMEAR: CLWBORD.PRW
   //NOMEFU: REFRESH_VERTIT
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//

   // atualiza o ListBox com os novos dados
   oListPAs:SetArray(aListPAs)
   oListPAs:bLine:={|| {aListPAs[oListPAs:nAt,01],;
   aListPAs[oListPAs:nAt,02],;
   aListPAs[oListPAs:nAt,03],;
   aListPAs[oListPAs:nAt,04],;
   aListPAs[oListPAs:nAt,05],;
   aListPAs[oListPAs:nAt,06]}}
   oListPAs:Refresh()

Return


User Function RetTpPag()
   //=====================================================//
   //NOMEAR: CLWBORD.PRW
   //NOMEFU: RETTPPAG()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//

   Local __cTipo   := Space(0)

   // alterado por Luciano Correa, verificar se esta correto...
   //If SEA->EA_MODELO = '01'
   If SEA->EA_MODELO = '01' .or. SEA->EA_MODELO = '00'
      __cTipo := '072'
   ElseIf SEA->EA_MODELO = '02'
      __cTipo := '073'
   ElseIf SEA->EA_MODELO = '03'
      __cTipo := '071'
   ElseIf SEA->EA_MODELO = '30'
      __cTipo := '081'
   ElseIf SEA->EA_MODELO = '31'
      __cTipo := '081'
   EndIf

Return(__cTipo)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDM06ConFatบAutor  ณMicrosiga           บ Data ณ  04/28/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Visulaiza os titulos da fatura                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function DM06ConFat()
   //=====================================================//
   //NOMEAR: CLWBORD.PRW
   //NOMEFU: DM06CONFAT()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//

   Local aAreaAtu := GetArea()
   Local cKey
   Local aRecSE2 := {}
   Local cTipoFat
   Local lFound
   Local oDlg
   Local cCada
   Private aTitulos := Array(0)

   If SE2->E2_TIPO == 'FT '

      cKey := xFilial( 'SE2' ) + SE2->E2_FORNECE + SE2->E2_LOJA + SE2->E2_PREFIXO + SE2->E2_NUM

      SE2->( dbSetOrder( 9 ) )
      SE2->( dbSeek( cKey, .f. ) )

      While SE2->( !Eof() ) .and. ( SE2->E2_FILIAL + SE2->E2_FORNECE + SE2->E2_LOJA + SE2->E2_FATPREF + SE2->E2_FATURA ) == cKey

         aAdd( aRecSE2, SE2->( RecNo() ) )

         aAdd(aTitulos,{SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,Transform(SE2->E2_VALOR,"@E 999,999,999.99"),SE2->E2_VENCTO,SE2->E2_NOMFOR})

         SE2->( dbSkip() )
      End

      If Len( aRecSE2 ) > 0

         RestArea( aAreaAtu )

         Define msDialog oDlg Title 'Tํtulos da Fatura ' + SE2->E2_NUM+'-DM06CONFAT' Of oMainWnd Pixel From 005, 005 To 244, 744

         Define Font oCourier Name 'Courier New' Size 0,-11

         @ 008, 010  ListBox oListFat ;
         Fields Header  'Prefixo','Numero','Parcela','Tipo','Valor','Vencimento','Fornecedor' ;
         Size 350,090 ;
         Pixel Of oDlg ;
         On dblClick( SE1->( dbGoTo( aRecSE1[ oListFat:nAt ] ) ), AxVisual( 'SE1', aRecSE1[ oListFat:nAt ], 2 ),oListFat:Refresh() )
         oListFat:SetArray( aTitulos )
         oListFat:bLine := { || { aTitulos[ oListFat:nAt, 01 ], ;
         aTitulos[ oListFat:nAt, 02 ], ;
         aTitulos[ oListFat:nAt, 03 ], ;
         aTitulos[ oListFat:nAt, 04 ], ;
         aTitulos[ oListFat:nAt, 05 ], ;
         aTitulos[ oListFat:nAt, 06 ], ;
         aTitulos[ oListFat:nAt, 07 ] } }

         oListFat:Refresh()

         Define sButton From 105,250 Type 15 Action ( SE2->( dbGoTo( aRecSE2[ oListFat:nAt ] ) ), AxVisual( 'SE2', aRecSE2[ oListFat:nAt ], 2 ) ) Enable Of oDlg Pixel
         Define sButton From 105,281 Type 2  Action ( aTitulos:=Array( 0 ), oDlg:End() ) Enable Of oDlg Pixel

         Activate Dialog oDlg Centered
      Else
         MsgStop( 'Nใo foram localizados os tํtulos desta fatura !', cCadastro )
      EndIf

   Else

      lFound  := .f.
      cTipoFat := SE2->E2_TIPOFAT
      cKey  := xFilial( 'SE2' ) + SE2->E2_FATPREF + SE2->E2_FATURA

      SE2->( dbSetOrder( 1 ) )
      SE2->( dbSeek( cKey, .f. ) )

      While SE2->( !Eof() ) .and. ( SE2->E2_FILIAL + SE2->E2_PREFIXO + SE2->E2_NUM ) == cKey

         If SE2->E2_FATURA == 'NOTFAT' .and. SE2->E2_TIPO == cTipoFat
            lFound := .t.
            Exit
         EndIf

         SE2->( dbSkip() )
      End

      If lFound

         AxVisual( 'SE2', SE2->( RecNo() ), 2 )
      Else
         MsgStop( 'A Fatura deste tํtulo nใo foi localizada !', cCadastro )
      EndIf
   EndIf

   RestArea( aAreaAtu )

Return
//-------------------------------------------------------------------------------------------//
Static Function Valida(cBcoFor,cAgeFor,cConFor,cCodBar)
   //=====================================================//
   //NOMEAR: CLWBORD.PRW
   //NOMEFU: VALIDA(CBCOFOR
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local lRetorno := .T.

   If (Empty(alltrim(cBcoFor)) .or. Empty(alltrim(cAgeFor)) .or. Empty(alltrim(cConFor)) ) .and. Empty(alltrim(cCodBar))
      ALERT("NรO EXISTEM DADOS PARA DOC. SERม GERADA OP A DISPOSICAO SEM AVISO !")
   Endif

Return(lRetorno)
//*****************************************************************
