#INCLUDE "TOTVS.CH"

// ------------------------------------------------------------------------------- //
// ZENVIA LTDA                                                                     //
// ------------------------------------------------------------------------------- //
// Referencia: FA740BRW.PRW                                                        //
// ParÃ¢metros: Nenhum                                                             //
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     //
// ------------------------------------------------------------------------------- //
// Autor.....: Guilherme Barrios                                                   //
//             Harald Hans Löschenkohl                                             //
// Data......: 14/04/2021                                                          //
// Objetivo..: Ponto de Entrada que cria novas chamadas nas Outras Ações do Contas //
//             a Receber.                                                          //
// ------------------------------------------------------------------------------- //

User Function FA740BRW()

   Local aBotao := {}

   // http://tdn.totvs.com/pages/releaseview.action?pageId=6071250
   // Apareceu no  FINA740
   aAdd( aBotao, { "1 - Impressao de Boletos", "U_Boletos(.F.)",   0 , 3 } )
   aAdd( aBotao, { "2 - Impressao de NFS-e ", "U_NOTASERV(SE1->E1_NUM, SE1->E1_PREFIXO, .F.)",   0 , 3 } )
   aAdd( aBotao, { "3 - Baixa TotalVoice", "U_BAIXATV()",   0 , 3 } )
   //aAdd( aBotao, { "4 - Baixa PayPal", "U_BPAYPAL()",   0 , 3 } )
   aAdd( aBotao, { "5 - Impressao FATURA", "U_FATZENVIA(.F., SE1->E1_NUM, SE1->E1_PREFIXO)",   0 , 3 } )
   aAdd( aBotao, { "6 - Detalhes Título PIX", "U_BCO_BRASIL_APIS(4, STRZERO(INT(VAL(SE1->E1_NUMBCO)),10))",  0 , 3 } )
   aAdd( aBotao, { "7 - Cancela bordero PIX", "U_CANCBORPIX(SE1->E1_NUM,SE1->E1_PREFIXO,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_NUMBOR) ",  0 , 3 } )

Return(aBotao)//

// Função BPAYPAL
User Function BPAYPAL()   

   If SE1->E1_ZENFMRC<>'2'
	  MsgInfo("Este titulo nao contem a forma de pagamento como cartao de credito.")
	  Return
   EndIf

   If MsgYesNo("Tem certeza que deseja baixar este titulo via PayPal?")
	  U_PayPalCC(SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_PREFIXO, SE1->E1_TIPO,.T.)
	  //SE1->E1_NUM  
	  //SE1->E1_PARCELA
	  //SE1->E1_PREFIXO
	  //SE1->E1_TIPO	
   EndIf

Return

// Função que Imprime Boletos Bancários
User Function Boletos()
	
   Local oMemo1
   Local cMemo1   := ""
   Local cPrefixo := Space(3)
   Local cNum     := Space(9)
   Local cParcDe  := Space(2)

   Private oGet1
   Private oGet2
   Private oGet4
   Private oDlg
   //Local cNum     := AllTrim(SE1->E1_NUM)
   //Local cPrefixo := AllTrim(SE1->E1_PREFIXO)
   //Local cParcDe  := AllTrim(SE1->E1_PARCELA)*/
   //cBol:=U_SANTANDER(.T., cNum, cPrefixo, cParcDe) // Caso automatização

   DEFINE MSDIALOG oDlg TITLE "Impressão de Boletos" FROM C(178),C(181) TO C(512),C(430) PIXEL
   
   @ C(032),C(002) GET oMemo1 Var cMemo1 MEMO Size C(117),C(001) PIXEL OF oDlg

   @ C(064),C(020) Say "Informe dados abaixo para emissão de boletos" Size C(111),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(078),C(005) Say "Prefixo"                                      Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(099),C(005) Say "Do Título"                                    Size C(025),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(121),C(005) Say "Da Parcela"                                   Size C(030),C(008) COLOR CLR_BLACK PIXEL OF oDlg

   @ C(087),C(005) MsGet    oGet1   Var cPrefixo Size C(016),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(109),C(005) MsGet    oGet2   Var cNum     Size C(050),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(130),C(005) MsGet    oGet4   Var cParcDe  Size C(016),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   
   @ C(151),C(022) Button "Imprimir" Size C(037),C(012) PIXEL OF oDlg ACTION( Imprimir(cPrefixo,cNum,cParcDe) )
   @ C(151),C(061) Button "Voltar"   Size C(037),C(012) PIXEL OF oDlg ACTION( oDlg:End() )
   
   ACTIVATE MSDIALOG oDlg CENTERED 
	
Return 

// Função que imprime Boletos Bancários
Static Function Imprimir(cPrefixo,cNum,cParcDe) // Imprimi no banco que o contrato está cadastrado
	
   Local cTipo := ""

   If Alltrim(cPrefixo)=='BOL'
	  cTipo:=PadR( 'BOL', TamSX3("E1_TIPO")[01] )
   Else
	  cTipo:=PadR( 'NF', TamSX3("E1_TIPO")[01] )
   EndIf

	dbselectarea("SE1") // Busca o título digitado na E1 
	dbSetOrder(1) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	If dbSeek(xFilial("SE1") + PadR( AllTrim(cPrefixo), TamSX3("E1_PREFIXO")[01] ) + PadR( AllTrim(cNum), TamSX3("E1_NUM")[01] ) + PadR( AllTrim(cParcDe), TamSX3("E1_PARCELA")[01]) + AllTrim(cTipo))
	  	If Empty(SE1->E1_PORTADO)
         dbselectarea("SZ1")
         dbSetOrder(1) // Codigo+Cliente+Loja
		   If dbSeek(xFilial("SZ1") + SE1->E1_ZENCTRO)
		   	If Alltrim(SZ1->Z1_BANCO)=='033' .OR. Alltrim(SZ1->Z1_BANCO)=='655'
		     	   U_SANTANDER(.F., AllTrim(cNum), AllTrim(cPrefixo), AllTrim(cParcDe))
		   	ElseIf Alltrim(SZ1->Z1_BANCO)=='341'
		   	   U_ITAU(.F., AllTrim(cNum), AllTrim(cPrefixo), AllTrim(cParcDe))
		   	ElseIf Alltrim(SZ1->Z1_BANCO)=='104'
		   	   U_BolCaixa(Nil, AllTrim(cNum), AllTrim(cPrefixo), AllTrim(cParcDe))
		   	ElseIf Alltrim(SZ1->Z1_BANCO)=='001'
		   	   U_BANCOBRASIL(.F., AllTrim(cNum), AllTrim(cPrefixo), AllTrim(cParcDe))
		   	Else
		   	   MsgInfo("Contrato não está cadastrado no Santander, Itaú, Caixa, Banco do Brasil ou Votorantim. Votorantim é impresso no Santander.")
		   	EndIf 
		   Else 
		   	MsgInfo("Banco não cadastrado para esse contrato.")
		   EndIf 
      Else // Caso já tenha sido impresso mantém o mesmo banco
	      If Alltrim(SE1->E1_PORTADO)=='033' .OR. Alltrim(SE1->E1_PORTADO)=='655'
	      	U_SANTANDER(.F., AllTrim(cNum), AllTrim(cPrefixo), AllTrim(cParcDe))
	      ElseIf Alltrim(SE1->E1_PORTADO)=='341'
	      	U_ITAU(.F., AllTrim(cNum), AllTrim(cPrefixo), AllTrim(cParcDe))
	      ElseIf Alltrim(SE1->E1_PORTADO)=='104'
		      U_BolCaixa(Nil, AllTrim(cNum), AllTrim(cPrefixo), AllTrim(cParcDe))
	      ElseIf Alltrim(SE1->E1_PORTADO)=='001'
		      U_BANCOBRASIL(.F., AllTrim(cNum), AllTrim(cPrefixo), AllTrim(cParcDe))
	      Else
	      	MsgInfo("Contrato não está cadastrado no Santander, Itaú, Caixa, Banco do Brasil ou Votorantim. Votorantim é impresso no Santander.")
	      EndIf 
      EndIf 
   Else 
      MsgInfo("Título não encontrado: "+cPrefixo+", "+cNum+", "+cParcDe)
   EndIf 
Return 
