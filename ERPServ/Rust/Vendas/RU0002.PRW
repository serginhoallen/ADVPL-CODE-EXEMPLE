#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณ RU0002   บ Autor ณGeorge S Rodrigues     บ Data ณ 20/12/12 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบAlerado   ณ                                          บ Data ณ          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ RELATORIO DE VENDAS x PRODUTO / CLIENTE                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAltera็ใo ณ     														  บฑฑ
ฑฑบ          ณ 							                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PROTHEUS10 - RESINAR                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function RU0002()
// Variaveis Locais
Local   cDesc1      := "Este programa tem como objetivo imprimir o relatorio "
Local   cDesc2      := "de Venda por Produto e Cliente."
Local   cDesc3      := ""
Local   titulo      := ""
Local   nLin        := 80
// Variaveis Privadas
Private Cabec1      := ""
Private Cabec2      := ""
Private nTipo       := 18
Private aReturn     := {"Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nomeprog    := "RU0002"
Private cPerg       := "RU0002"
Private wnrel       := "RU0002"
Private cString     := "SC5"   // PEDIDO DE VENDA
Private nLastKey    := 0
Private cbTxt       := "registro(s) lido(s)"
Private nCont       := 01
Private m_pag       := 01
private aOrd        := {}


ValidPerg()
Pergunte(cPerg,.F.)

Private limite      := 132
Private tamanho     := "M"          // MODO PAISAGEM P=80, M=132, G=220
  
//
// Parametros do relat๓rio
//
// MV_PAR01 = TIPO DE RELATORIO ( ANALITICO / SINTETICO )
// MV_PAR02 = CLIENTE DE
// MV_PAR03 = CLIENTE ATE
// MV_PAR04 = EMISSAO DE
// MV_PAR05 = EMISSAO ATE
// MV_PAR06 = PRODUTO DE
// MV_PAR07 = PRODUTO ATE

// Define se o relat๓rio serแ Analitico ou Sint้tico

If mv_par01 = 1  // CLIENTE   1        2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9
	//                        1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	Cabec1      := "Cliente  Razใo Social                                                                            Periodo: " + DTOC(MV_PAR07) + " at้ " + DTOC(MV_PAR08) "
	//                         999999   xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
	Cabec2 		:= oemtoansi("Cod.Produto  Descri็ใo                                         QTD Ven  UM    2บ QTD  2บUM   QTD Fatura    Valor s/IPI    %Vendas ")
	//					      99.99.999XX  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  9999999  99  9999999    99      99999999  99.999.999,99          "
	titulo      := "Venda Cliente x Produto s/IPI"
    //
Else                        //         1         2         3         4         5         6         7         8         9         0         1         2         3
	//                        1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	Cabec1      := oemtoansi("Cod.Produto  Descri็ใo                                         QTD Ven  UM    2บ QTD  2บUM   QTD Fatura    Valor s/IPI    %Vendas ")
	//                        99.99.999XX  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  9999999  99   9999999   99      99999999  99.999.999,99            "
	titulo      := "Venda Produto s/IPI"  
	//
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
wnrel := SetPrint(cString,NomeProg,cperg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
/*
ExpC1 := SetPrint(ExpC2  , ExpC3  , ExpC4, ExpC5 , ExpC6, ExpC7,...,ExpC8,ExpL1,ExpA1,ExpL2,ExpC9)
Parโmetros
ExpC2 = Alias do Arquivo Principal (Se existir)
ExpC3 = Nome padrใo do relat๓rio
ExpC4 = Nome do grupo de perguntas
ExpC5 .. ExpC8 = Descri็ใo do Relat๓rio
ExpL1 = Habilita o Dicionแrio de Dados

.T. => Habilita (s๓ utilizar em conjunto com a funcใo ImpCadast)
.F. => Desabilita
ExpA1 = Array contendo as ordens de indexa็ใo do arquivo principal.
ExpL2 = Habilita a altera็ใo da compressใo do relat๓rio
.T. => Habilita
.F. => Desabilita
ExpC9 = Classifica็ใo do Relat๓rio por Tamanho ( "G", "M" ou "P" )
P = 80 colunas
M = 132 colunas
G = 220 colunas
*/   
//+--------------------
//| Se teclar ESC, sair
//+--------------------
If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
//+-------------------------------------
//| Verificar se sera reduzido ou normal
//+-------------------------------------
nTipo := Iif(aReturn[4] == 1, 15, 18)   

//+--------------------
//| Se teclar ESC, sair
//+--------------------
If nLastKey == 27
   Return
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|lEnd| R10RunReport(Cabec1,Cabec2,Titulo,nLin,@lEnd) }, "Aguarde...", "Imprimindo os dados...", .T.)  //Titulo)
// Chama funcao que processa os dados.
//RptStatus({|lEnd| R10RunReport(@lEnd) }, "Aguarde...", "Imprimindo os dados...", .T.)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma R10RunReportบAutor  ณMicrosiga           บ Data ณ  04/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R10RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem    := 0
Local _cQry     := ""
LOCAL _cFilial  := SM0->M0_CODFIL
LOCAL _nQtdv    := 0
LOCAL _nQtdf    := 0
LOCAL _nQttdseg := 0
LOCAL _nVlTotal := 0
LOCAL _cCodCli  := " " 
LOCAL _cLoja    := " "
LOCAL _cCliente := " "
LOCAL _cProduto := " "
LOCAL _cDescrpro:= " "
LOCAL _cUnipri  := " "
LOCAL _cUniseg  := " "
LOCAL _nQtdpri  := 0
LOCAL _nQtdseg  := 0
LOCAL _nQtdF   	:= 0           // QTD FATURADA
LOCAL _nVl     	:= 0
LOCAL _nVlTotprod := 0
LOCAL _nTotQTDpri := 0
LOCAL _nTotQTDseg := 0
LOCAL _nTotQTDF   := 0  
LOCAL _nTOTVENDA  := 0
local _lcont := .T.

//
// Filtra informa็๕es do relat๓rio
//  1 QUERY DEVOLUCAO - ENTRADA
//
// DROPA A VIEW PROD
_cQry := "DROP VIEW PROD"
TCSQLExec(_cQry)
//
// CIRA A VIEW PROD
//	 
_cQry := "CREATE VIEW PROD AS " 
_cQry += "SELECT C6_PRODUTO PRODUTO, C6_DESCRI DESCRICAO, C6_QTDVEN QTD, C6_UM UM, C6_QTDENT QTDF, C6_UNSVEN QTDSEG, C6_SEGUM UMSEG, " 
_cQry += "       ROUND(C6_VALOR,2,2) VALOR, C5_CLIENTE CLIENTE, C5_LOJACLI LOJA , C5_EMISSAO DTEMI, C6_DATFAT DTFAT "
_cQry += "FROM " + RETSQLNAME("SC6") + " SC6, " + RETSQLNAME("SC5") + " SC5 " 
_cQry += "WHERE SC6.C6_FILIAL = SC5.C5_FILIAL AND SC6.C6_NUM = SC5.C5_NUM AND "
//                       RECEBIDO PELO PARAMETRO
_cQry += "   C5_XTPVEND = '" + MV_PAR02 + "' AND " 
IF MV_PAR01 = 2  
	_cQry += "   C6_PRODUTO BETWEEN '" +MV_PAR05+ "' AND '" +MV_PAR06+ "' AND "
ELSE
	_cQry += "   C5_CLIENTE BETWEEN '" +MV_PAR03+ "' AND '"+ MV_PAR04 +"' AND " 
ENDIF    
/*
IF MV_PAR09 = 2   // nใo
	_cQRY += "   C5_CLIENTE <> '000170' AND C5_CLIENTE <> '000189' AND "
ENDIF
*/
_cQry += "   C5_EMISSAO BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "' AND "
_cQry += "   C6_FILIAL = '01' AND SC6.D_E_L_E_T_ <> '*' AND SC5.D_E_L_E_T_ <> '*' 
    
TCSQLExec(_cQry)    
//
//QUERY TOTALIZADORA	
//
_cQry := "SELECT SUM(QTD) AS QTDV, SUM(QTDF) AS QTDF, SUM(QTDSEG) AS QTDSEG, SUM(VALOR)AS VALOR "
_cQry += " FROM PROD "
	
TCQuery _cQry New Alias "FXC"
FXC->(dbGotop())                             
//
// SOMATำRIO GERAL DAS QUANTIDADES E DA VENDA 
//
_nQtdv    := ROUND(QTDV,2)			 // total vendido
_nQtdf    := ROUND(QTDF,2)           // total faturado
_nQttdseg := ROUND(QTDSEG,2)         // total seg unidade
_nVlTotal := ROUND(VALOR,2)          // Total vendido/faturado
//
// QUERY UTILIZADA
//             
IF MV_PAR01 = 1
	_cQry := "SELECT PRODUTO, DESCRICAO, UM, UMSEG, CLIENTE, LOJA, SUM(QTD) QTD, SUM(QTDSEG) QTDSEG, SUM(QTDF) QTDF, SUM(VALOR) VALOR "
	_cQry += "FROM PROD "
	_cQry += "GROUP BY PRODUTO, DESCRICAO, UM, UMSEG, CLIENTE, LOJA "  
	_cQry += "ORDER BY CLIENTE, VALOR DESC "
ELSE
	_cQry := "SELECT PRODUTO, DESCRICAO, UM, UMSEG, SUM(QTD) QTD, SUM(QTDSEG) QTDSEG, SUM(QTDF) QTDF, SUM(VALOR) VALOR " 
	_cQry += "FROM PROD " 
	_cQry += "GROUP BY PRODUTO, DESCRICAO, UM, UMSEG "
	_cQry += "ORDER BY VALOR DESC "
ENDIF

dbUseArea( .T., "TOPCONN", TcGenQry(,,_cQry), "FXR", .F., .T.)
dbEval( { || nCont := nCont + 1 })
SetRegua(nCont)                  
//
// posiciono no primeiro registro
//
FXR->(dbGotop())	
//
//inicializo os totalizadores
//
If nLin > 75
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   	nLin := 9
Endif
If mv_par01 = 1  // CLIENTE
	While !Eof()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica o cancelamento pelo usuario...                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If lEnd
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		//
		IF _cCodCli <> FXR->CLIENTE
			_cCodCli    := FXR->CLIENTE
			_cLoja      := FXR->LOJA
			_cCliente  	:= Posicione("SA1",1,xFilial("SA1")+FXR->CLIENTE+FXR->LOJA,"A1_NOME")
		ENDIF
		//
		_cProduto   := FXR->PRODUTO 
		_cDescrpro  := FXR->DESCRICAO
		_cUnipri  	:= FXR->UM
		_cUniseg  	:= FXR->UMSEG
		_nQtdpri  	:= FXR->QTD
		_nQtdseg   	:= FXR->QTDSEG
		_nQtdF   	:= FXR->QTDF            // QTD FATURADA
		_nVl     	:= FXR->VALOR
	    //         1         2         3         4         5         6         7         8         9         0         1         2
	    //12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345
		//Cliente  Razใo Social ")                                                                    PERIODO: 99/99/99 ATษ 99/99/99
		// 999999  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
	    //Cod.Produto  Descri็ใo                                         QTD Ven  UM   2บ QTD   2บUM  QTD Fatura     Valor s/IPI  %Vendas ")
	    //99.99.999XX  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  9999999  99  9999999    99     99999999   99.999.999,99          "		
        //
		IF _lCont = .T.
			@nLin,001 Psay _cCodCli + " - " + _cLoja + " - " + _cCliente                                     
			_lCont := .F.
			nLIN+=2
		endif
   	 	//	
		@nLin,001 	Psay _cProduto   Picture "XXXXXXXXXXX"
		@nLin,014 	Psay _cDescrpro  PicTUre "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"   
		@NLIN,060   PSAY _nQtdpri    PICTURE "@E 999,999.99" 
		@NLIN,073   PSAY _cUnipri    PICTURE "XX" 
		@nLin,075	Psay _nQtdseg    PICTURE "@E 999,999.99"
		@nLin,088	Psay _cUniseg    Picture "XX"
		@nLin,093	Psay _nQtdF 	 PICTURE "@E 999,999.99"
		@nLin,105	Psay _nVl        Picture "@E 99,999,999.99"
		
		nLin+=2
		
		// soma quantidades
		                        
		_nTotQTDpri := _nTotQTDpri  + _nQtdpri
		_nTotQTDseg := _nTotQTDseg  + _nQtdseg
		_nTotQTDF   := _nTotQTDF    + _nQtdF 
		// soma valor sem ipi
		_nVlTotprod :=  _nVlTotprod + _nVl 
        _nTOTVENDA  := _nTOTVENDA + _nVL   
       	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Impressao do cabecalho do relatorio. . .                            ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	    //
	 	IF nLin > 75
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		   	nLin := 9
    	Endif
		
		dbskip()
		
		IF _cCodCli <> FXR->CLIENTE 
			
			@nlin,010   Psay "Total Cliente  -->"
	    	@NLIN,059   PSAY _nTotQtdpri    PICTURE "@E 999,999.99"    // GSR - 16/10/14 - solicitante: Flavio
			@nLin,074	Psay _nTotQtdseg    PICTURE "@E 999,999.99"
		//	@nLin,092	Psay _nTotQtdF 	    PICTURE "@E 999,999.99"
			@nLin,104	Psay _nVlTotprod    Picture "@E 99,999,999.99"  
			@nlin,123   psay round((_nVlTotprod/_nVlTotal)*100,2) PICTURE "@E 999.99"
			// zero os totalizadores
		   
			_nTotQtdpri := 0 
			_nTotQtdseg := 0   
			_nTotQtdF 	:= 0    
			_nVlTotprod := 0 

			_lCont := .T.
			nlin++
			@nlin, 000 psay replicate("_",132)
			nlin := nlin+2
	 		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Impressao do cabecalho do relatorio. . .                            ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	    	//
	 		If nLin > 75
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		   		nLin := 9
    		Endif
		Endif
 	ENDDO
Elseif mv_par01 = 2  // PRODUTO
	While !Eof()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica o cancelamento pelo usuario...                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If lEnd
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		_cProduto   := FXR->PRODUTO 
		_cDescrpro  := FXR->DESCRICAO          
		_cUnipri  	:= FXR->UM
		_cUniseg  	:= FXR->UMSEG
		_nQtdpri  	:= FXR->QTD
		_nQtdseg   	:= FXR->QTDSEG
		_nQtdF   	:= FXR->QTDF            // QTD FATURADA
		_nVl     	:= FXR->VALOR
		//         1         2         3         4         5         6         7         8         9         0         1         2     
		//12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345
		//Cliente  Razใo Social ")
		// 999999  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
		//Cod.Produto  Descri็ใo                                         QTD Ven     QTD Fat      Valor s/IPI      % Vendas  ")
		//99.99.999XX  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  99,999.99   99,999.99  99,999,999.99        999.99
		
		@nLin,001 	Psay _cProduto   Picture "XXXXXXXXXXX"
		@nLin,014 	Psay _cDescrpro  PicTUre "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"   
		@NLIN,060   PSAY _nQtdpri    PICTURE "@E 999,999.99" 
		@NLIN,073   PSAY _cUnipri    PICTURE "XX" 
		@nLin,075	Psay _nQtdseg    PICTURE "@E 999,999.99"
		@nLin,088	Psay _cUniseg    Picture "XX"
		@nLin,093	Psay _nQtdF 	 PICTURE "@E 999,999.99"
		@nLin,105	Psay _nVl        Picture "@E 99,999,999.99"
		@nlin,123   psay round((_nVl/_nVlTotal)*100,2) PICTURE "@E 999.99"    
        nlin++
        //
	  	//_nTotQTDpri := _nTotQTDpri  + _nQtdpri
	  	_nVlTotprod := _nVlTotprod + _nVl 
        _nTOTVENDA  := _nTOTVENDA  + _nVL   
       	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Impressao do cabecalho do relatorio. . .                            ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	    //
	 	IF nLin > 75
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		   	nLin := 9
    	Endif
		//
		dbskip()                 // PEGO O PROXIMO REGISTRO
		//
	ENDDO
Endif

// Imprime totais
If nLin+9 > 75
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
 	nLin := 9 
	@nlin, 000 psay replicate("_", 132)  
	nlin++
Endif
//  
@nlin,010   Psay "Total Geral   ------------------------------------------------------------------>"
@nLin,104	Psay _nTOTVENDA  Picture "@E 99,999,999.99"

*/
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()
// FECHO TODAS AS มREAS DE TRABALHO. 
_cQry := "DROP VIEW PROD"
TCSQLExec(_cQry)
DbSelectArea("FXC")
DBCLOSEAREA( "FXC" )
DbSelectArea("FXR")
DBCLOSEAREA( "FXR" )
Return 

/*/
+-------------------------------------------------------------------------+
| Funcao	 | VALPERG	| Author | George S Rodrigues   | Data | 23.08.05 |
|------------|------------------------------------------------------------|
| Descricao  | Verifica a exist๊ncia das perguntas criando-as caso seja   |
| 		     | necessแrio 												  |
|------------|------------------------------------------------------------|
| Uso		 | SIGAGPE 			       | Rel Proj	 |      			  |
|------------|------------------------------------------------------------|
| Alteracao  |                                                            |
|------------|------------------------------------------------------------|
| Projeto    |RUST / RESINAR                                              |
+-------------------------------------------------------------------------+
/*/
STATIC FUNCTION VALIDPERG()
//06/05/2011 - ok
Local aArea := GetArea()

PutSx1(cPerg,"01","Relat๓rio por:" ," "," ","mv_ch1","N",01,0,1,"C",""          ,""   ,"","","mv_par01","Cliente"	,"Cliente"	,"Cliente"	,"","Produto"	,"Produto"	,"Produto"	,"","","","","","","","","",{"Informe Tipo Relat๓io"}		,"","","")
PutSx1(cPerg,"02","Tipo de Venda:" ," "," ","mv_ch2","C",02,0,0,"G",""          ,"SZI","","","mv_par02",""			,""			,""			,"",""			,""			,""			,"","","","","","","","","",{"Informe Tipo Venda"}			,"","","")
PutSx1(cPerg,"03","Cliente de: 	 " ," "," ","mv_ch3","C",09,0,0,"G",""          ,"SA1","","","mv_par03",""			,""			,""			,"",""			,""			,""			,"","","","","","","","","",{"Informe Cliente Inicial"}  	,"","","")
PutSx1(cPerg,"04","Cliente at้:  " ," "," ","mv_ch4","C",09,0,0,"G",""          ,"SA1","","","mv_par04",""			,""			,""			,"",""			,""			,""			,"","","","","","","","","",{"Informe Cliente Final"}  		,"","","")
PutSx1(cPerg,"05","Produto de:   " ," "," ","mv_ch5","C",09,0,0,"G",""          ,"SB1","","","mv_par05",""			,""			,""			,"",""			,""			,""			,"","","","","","","","","",{"Informe Produto Inicial"}   	,"","","")
PutSx1(cPerg,"06","Produto at้:  " ," "," ","mv_ch6","C",09,0,0,"G",""          ,"SB1","","","mv_par06",""			,""			,""			,"",""			,""			,""			,"","","","","","","","","",{"Informe Produto Final"}   	,"","","")
PutSx1(cPerg,"07","Periodo de:   " ," "," ","mv_ch7","D",15,0,0,"G","naovazio()",""   ,"","","mv_par07",""			,""			,""			,"",""			,""			,""			,"","","","","","","","","",{"Informe Periodo Inicial"}		,"","","")
PutSx1(cPerg,"08","Periodo at้:  " ," "," ","mv_ch8","D",15,0,0,"G","naovazio()",""   ,"","","mv_par08",""			,""			,""			,"",""			,""			,""			,"","","","","","","","","",{"Informe Periodo Final"}  		,"","","")
//PutSx1(cPerg,"09","Inclui Gail e Frigo P" ," "," ","mv_ch9","N",01,0,1,"C",""          ,""   ,"","","mv_par09","SIM"	,"SIM"	,"SIM"	,"","NรO"	,"NรO"	,"NรO"	,"","","","","","","","","",{"Inclui Gail e Frigo Piso ?"}		,"","","")

RestArea(aArea)
RETURN


