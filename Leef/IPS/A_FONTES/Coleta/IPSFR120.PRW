#INCLUDE "PROTHEUS.CH"  

#Define  CRLF      (chr(13)+chr(10))
#Define  nTamLinha 60

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IPSFR120  ºAutor  ³ Fernando Mazzarolo º Data ³  12/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³IMPRESSAO DA NOTA DE DEBITO                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ IPS - COLETA                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


USER FUNCTION IPSFR120(cPref,cNumTit)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Titulo     := "EMISSÃO DE NOTA DE DEBITO"
cDesc1     := "Emissão de Nota de Debito"
cDesc2     := ""
cDesc3     := ""
cString    := "ZF9"
NomeProg   := "IPSFR120"
wnrel      := "IPSFR120"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis padrao de todos os relatorios       				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLastKey   	:= 0
cPerg      	:= PADR("IPS120",10)
Tamanho    	:= "L"     
// {Formulario,No de vias, Destinatario,Formato 1=Comprimido 2-Normal, Midia 1=Disco 2=Via Spool 3=Direto na Porta, Porta 1=Lpt1 4=Com1, Filtro, Ordem, Campos a processar}
aReturn   	:= { "Zebrado", 1, "Administracao", 2, 3, 1, "", 0 }

//Cria as perguntas no SX1
AjustaSx1( cPerg )

If cPref == Nil

	If !Pergunte(cPERG,.T.)
		Return
	EndIf
Else
	Pergunte(cPERG,.f.)
	Mv_par01 := cPref   //"      "
	Mv_par02 := cNumTit //"ZZZZZZ"
EndIf
	
REPDETAIL(TITULO,NomeProg,cPref,cNumTit)

RETURN()

//Perguntas
Static Function AJUSTASX1(cPERG)

cPerg  := cPerg 
aAlias := Alias()
// - Verifica se Existem as Perguntas da Rotina, Se não existirem serao criadas
//    cGrupo,cOrd,cPergunt              ,  ,  ,cVa     ,cTipo,nTam,nDec,nPresel,cGSC,cVal,cF3  ,cGrpSxg,cPyme,cVar01    ,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)
PutSx1(cPerg,"01","Prefixo Nota Deb?","","","mv_ch1","C"  ,03  ,0   ,0      ,"G" ,""  ,""   ,""     ,""   ,"mv_par01",""    ,""      ,""      ,""    ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,""   )
PutSx1(cPerg,"02","Num Nota Debito ?","","","mv_ch2","C"  ,06  ,0   ,0      ,"G" ,""  ,""   ,""     ,""   ,"mv_par02",""    ,""      ,""      ,""    ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,""   )

Return .T.

//Report
Static Function REPDETAIL(TITULO,NomeProg,cPref,cNumTit)
    
Local nX
Local nyCalc	:= 0
Local nLfCalc 	:= 0
//FONTES DO LAYOUT
Private oFont12n 	:= TFont():New("Arial"		,9,11,.T.,.T.,5,.T.,5,.T.,.F.)
Private oFont12  	:= TFont():New("Arial"		,9,11,.T.,.F.,5,.T.,5,.T.,.F.)

PRIVATE nLIN 		:= 100	
PRIVATE nPAG		:= 1
PRIVATE cREPTITLE	:= "Nota de Debito"
PRIVATE cBITMAP 	:= "IPSLOGO.bmp"  
PRIVATE aDados 		:= {}

//Novas
Private nTotQtde    := 0
Private nTotVal     := 0
Private nSoma       := 0
Private nTotReg     := 0 
Private nTotINSS    := 0
Private nTRegioes   := 0
//Private cStringRe   := ""                        
Private cStringRe1   := ""                        
Private cStringRe2   := ""                        
Private cStringRe3   := ""                        
Private nRegistros  := 0
Private nContador   := 0
Private cTipoVenda  := ""
Private cDescPro    := ""
Private cTXT        := ""
Private nTaxaINSS   := GetNewPar("IP_TXINSS", 0.11)
Private nValInss    := 0


cEndProd   := "" 
cPedCli    := ""
cCEPProd   := ""
cMunProd   := ""
cEstProd   := ""
cDTEmiss   := ctod("")
cCNPJ      := ""
cTpVenc    := ""
cVencto    := ctod("")
cInscEst   := ""
cDescReg   := ""

oPrint:=TMSPrinter():New( "CONTROLE" )
oPrint:SetPortrait()	//SetLandscape()

// Query principal
cQuery := " SELECT	  ZF9.ZF9_CODSEL AS ZF9_CODSEL" + CRLF
cQuery += "     	, SX5.X5_DESCRI AS X5_DESCRI" + CRLF
cQuery += " 		, SUM(ZF0_QTDVEN) AS QTDE " + CRLF
cQuery += " 		, MAX(ZF9_MOBRA) AS MAO_DE_OBRA " + CRLF
cQuery += " 		, (SUM(ZF0_QTDVEN) * MAX(ZF9_MOBRA)) / 1000 AS TOTAL_MAO_OBRA " + CRLF
cQuery += " 		, MAX(ZF9_LOCVEI) AS LOCACAO_VEICULOS " + CRLF
cQuery += " 		, (SUM(ZF0_QTDVEN) * MAX(ZF9_LOCVEI)) / 1000 AS TOTAL_LOCACAO_VEICULOS " + CRLF
cQuery += " 		, ((SUM(ZF0_QTDVEN) * MAX(ZF9_MOBRA)) / 1000) + ((SUM(ZF0_QTDVEN) * MAX(ZF9_LOCVEI)) / 1000) AS SOMA" + CRLF
cQuery += " 		, MAX(ZF9_PRECO) AS ZF9_PRECO " + CRLF
cQuery += " 		, MAX(ZF9_VALTOT) AS ZF9_VALTOT " + CRLF
cQuery += " 		, MAX(A1_END) AS A1_END " + CRLF
cQuery += " 		, MAX(A1_CEP) AS A1_CEP " + CRLF
cQuery += " 		, MAX(A1_MUN) AS A1_MUN " + CRLF
cQuery += " 		, MAX(A1_EST) AS A1_EST " + CRLF
cQuery += " 		, MAX(A1_INSCR) AS A1_INSCR " + CRLF
cQuery += " 		, MAX(A1_CGC) AS A1_CGC " + CRLF
cQuery += " 		, MAX(ZF9_VENCTO) AS ZF9_VENCTO " + CRLF
cQuery += " 		, MAX(ZF9_DTEMIS) AS ZF9_DTEMIS " + CRLF
cQuery += " 		, MAX(ZF9_NOMCLI) AS ZF9_NOMCLI " + CRLF
cQuery += " 		, MAX(ZF9_TIPO)   AS ZF9_TIPO   " + CRLF
cQuery += " 		, MAX(ZF9_PEDCLI) AS ZF9_PEDCLI " + CRLF
cQuery += " 		, MAX(ZF9_TPVENC) AS ZF9_TPVENC " + CRLF
cQuery += "			, SUM(ZF9_QTDE)   AS ZF9_QTDE   " + CRLF
cQuery += "			, SUM(ZF9_VALTOT) AS ZF9_VALTOT " + CRLF
cQuery += "			, SUM(ZF9_RTINSS) AS ZF9_RTINSS " + CRLF 
cQuery += " 		, MAX(ZF9_COMPET) AS ZF9_COMPET " + CRLF 
cQuery += " 		, MAX(ZF9_CONTR ) AS ZF9_CONTR  " + CRLF 
cQuery += " FROM " + RetSqlName("ZF9") + " ZF9 " + CRLF
cQuery += " INNER JOIN " + RetSqlName("ZF0") + " ZF0 ON ZF0.ZF0_FILIAL = ' ' AND ZF0_CODSEL    = ZF9_CODSEL  AND ZF0.D_E_L_E_T_ = ' ' " + CRLF
cQuery += " INNER JOIN " + RetSqlName("SX5") + " SX5 ON SX5.X5_FILIAL  = ' ' AND SX5.X5_TABELA = 'Z2' AND SUBSTRING(SX5.X5_DESCENG,1,2) = ZF0.ZF0_UF AND SX5.D_E_L_E_T_ = ' ' " + CRLF
cQuery += " INNER JOIN " + RetSqlName("SA1") + " SA1 ON SA1.A1_FILIAL  = ' ' AND SA1.A1_COD = ZF9.ZF9_CODCLI AND SA1.A1_LOJA = ZF9.ZF9_LOJCLI AND SA1.D_E_L_E_T_ = ' ' " + CRLF
cQuery += " WHERE ZF9.ZF9_FILIAL = '" + xFilial("ZF9") + "' " + CRLF
cQuery += "   AND ZF9.ZF9_PREF   = '" + MV_PAR01 + "' " + CRLF
cQuery += "   AND ZF9.ZF9_NUMTIT = '" + MV_PAR02 + "' " + CRLF
cQuery += "   AND ZF9.D_E_L_E_T_ = ' ' " + CRLF
cQuery += "   AND ZF0.D_E_L_E_T_ = ' ' " + CRLF
cQuery += " GROUP BY ZF9.ZF9_CODSEL,SX5.X5_DESCRI " + CRLF
cQuery += " ORDER BY ZF9.ZF9_CODSEL,SX5.X5_DESCRI " + CRLF
MemoWrite("IPSFR120.SQL",cQuery)
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRABA",.F.,.T.) 
Count to nRegistros
TcSetField('TRABA','ZF9_DTEMIS','D')
TcSetField('TRABA','ZF9_VENCTO','D')     
DbGoTop()
While !Eof()

	nContador ++
    /*
	// Montagem da string com regioes e totais
	cStringRe += IIf( nContador ==1, "",Iif( nRegistros - nContador > 0,", "," e ")) +;
				  " R$ " + Trim( Transform( TRABA->ZF9_PRECO, "@E 999,999,999.99" ) ) +;
				 " na regiao " +Trim(TRABA->X5_DESCRI) +;
				 Iif( nContador == nRegistros, ".","" )
    */
    
	If nContador >= 1 .And. nContador <= 3 //== 1
		cStringRe1 += " R$ "+ AllTrim( Transform( TRABA->ZF9_PRECO, "@E 999,999,999.99" ) ) + " na regiao " + AllTrim(TRABA->X5_DESCRI) + Iif( nContador == nRegistros, ".","," )
	//ElseIf nContador >= 4 .And. nContador <= 5
	//	cStringRe1 += Iif( nRegistros - nContador > 0,", "," e ")
	//	cStringRe1 += " R$ "+ AllTrim( Transform( TRABA->ZF9_PRECO, "@E 999,999,999.99" ) ) + " na regiao " + AllTrim(TRABA->X5_DESCRI) + Iif( nContador == nRegistros, ".","" )
	ElseIf	nContador >= 4 .And. nContador <= 5
		cStringRe2 += Iif( nRegistros - nContador > 0,""," e ")
		cStringRe2 += " R$ "+ AllTrim( Transform( TRABA->ZF9_PRECO, "@E 999,999,999.99" ) ) + " na regiao " + AllTrim(TRABA->X5_DESCRI) + Iif( nContador == nRegistros, ".","," )
	EndIF
	
	If !( TRABA->ZF9_CODSEL $ cDescReg )
	
		nTotQtde += TRABA->QTDE
		nTotVal  += TRABA->ZF9_VALTOT
     	nSoma    += TRABA->SOMA
		nTotINSS += TRABA->ZF9_RTINSS
       
        cDescReg := TRABA->ZF9_CODSEL

    EndIF
    
	aAdd ( aDados,  { 	TRABA->ZF9_CODSEL,;
						TRABA->X5_DESCRI,;
						TRABA->QTDE,;
						TRABA->MAO_DE_OBRA,;
						TRABA->TOTAL_MAO_OBRA,;
						TRABA->LOCACAO_VEICULOS,;
						TRABA->TOTAL_LOCACAO_VEICULOS,;
						TRABA->ZF9_PRECO,;
						TRABA->ZF9_VALTOT,;
						TRABA->A1_END,;
						TRABA->A1_CEP,;
						TRABA->A1_MUN,;
						TRABA->A1_EST,;
						TRABA->A1_INSCR,;
						TRABA->A1_CGC,;
						TRABA->ZF9_VENCTO,;
						TRABA->ZF9_DTEMIS,;
						TRABA->ZF9_NOMCLI,;
						TRABA->SOMA;
					} )

	cTipoVenda := TRABA->ZF9_TIPO
	cDescPro   := TRABA->ZF9_NOMCLI
	cEndProd   := TRABA->A1_END                    
	cPedCli    := TRABA->ZF9_PEDCLI
	cCEPProd   := Transform(TRABA->A1_CEP,"@R 99999-999")
	cMunProd   := TRABA->A1_MUN 
	cEstProd   := TRABA->A1_EST
	cDTEmiss   := TRABA->ZF9_DTEMIS
	cCNPJ      := Transform(TRABA->A1_CGC,"@R 99.999.999/9999-99")
	cTpVenc    := TRABA->ZF9_TPVENC
	cVencto    := TRABA->ZF9_VENCTO
   cInscEst   := TRABA->A1_INSCR
	cCompet    := TRABA->ZF9_COMPET
	cContr     := TRABA->ZF9_CONTR  

	DbSelectArea("TRABA")
	DbSkip()
EndDo
TRABA->( DbCloseArea() )
//========================================================================================================================================================================
// Inicio Cabecalho
//========================================================================================================================================================================

//Bloco que corrige os centavos perdidos nos arredondamentos dos calculos da relação anterior
for nyCalc := 1 to len(aDados)
	nLfCalc += ( NoRound( aDados[nyCalc][5], 2) + Round( aDados[nyCalc][7],2))
next nyCalc
	nLfCalc := nLfCalc - nTotVal

If len(aDados) > 0
	If(nLfCalc == -0.01)
		aDados[1][5] := aDados[1][5] +0.01
	EndIf
	If(nLfCalc == 0.01)
		aDados[1][5] := aDados[1][5] -0.01
	EndIf
	If(nLfCalc == -0.02)
		aDados[1][5] := aDados[1][5] +0.01;aDados[1][7] := aDados[1][7] +0.01
	EndIf
	If(nLfCalc == 0.02)
		aDados[1][5] := aDados[1][5] -0.01;aDados[1][7] := aDados[1][7] -0.01
	EndIf
EndIf
//Fim do bloco que corrige os centavos


oPRINT:STARTPAGE()

//Box de Informações do Produtor
oPrint:BOX(0100,0100,0600,1300 )
oPrint:BOX(0110,0110,0590,1290 )

//Box de Informações da Nota de Debito
oPrint:BOX(0100,1400,0600,2200 )
oPrint:BOX(0110,1410,0590,2190 )

nLin += nTamLinha

//-- Inicio dos dados dos Boxes
oPrint:SAY	(nLIN,0150, "PRODUTOR: ", oFONT12n )

cTXT := IF( cTipoVenda == "1" , "NOTA DE DÉBITO: " , "RECIBO: " )

oPrint:SAY	(nLIN,1450, cTXT + MV_PAR02 , oFONT12n )
nLin += 100

oPrint:SAY	(nLIN,0150, cDescPro, oFONT12n )

// HERE
// cTXT := IIf( cTipoVenda == "1" , "VALOR DO DÉBITO: R$ " , "VALOR DO RECIBO: R$ " )
// oPrint:SAY	(nLIN,1450, cTXT + ALLTRIM(Transform( nTRegioes,"@E 99,999,999.99")), oFONT12 )

nLin += nTamLinha

oPrint:SAY	(nLIN,0150, cEndProd, oFONT12 )
If !Empty(cPedCli) 
	oPrint:SAY	(nLIN,1450, "Pedido Cliente: " + cPedCli , oFONT12 )
EndIf	
nLin += nTamLinha

oPrint:SAY	(nLIN,0150, "Cep: " + cCEPProd + " - " + Trim(cMunProd) + " - " + cEstProd , oFONT12 )
oPrint:SAY	(nLIN,1450, "Data de Emissão: " + DtoC(cDTEmiss), oFONT12 )
nLin += nTamLinha

oPrint:SAY	(nLIN,0150, "INSCR CNPJ: " + cCNPJ	, oFONT12 )

cVencto := If( cTpVenc == "1" , DtoC(cVencto) , "Apresentação" )
		
oPrint:SAY	(nLIN,1450, "Data de Vencto: " + cVencto, oFONT12 )
nLin += nTamLinha

oPrint:SAY	(nLIN,0150, "INSCR EST: " +cInscEst	, oFONT12 )
nLin += 200

//-- Fim dos Dados dos Boxes

oPrint:SAY	(nLIN,0200, "INDÚSTRIA PETROQUÍMICA DO SUL LTDA, estabelecida na Av. Arno da Silva Feijó, 2777 - Alvorada - RS, com ",oFONT12 )
nLin += nTamLinha
oPrint:SAY	(nLIN,0200, "CNPJ: 92.678.432/0001-74, coletor contratado para recolher o óleo usado de responsabilidade do Produtor acima", oFONT12 )
 
nLin += nTamLinha

// Linha 1 das regios e totais
//oPrint:SAY	(nLIN,0200, "haver coletado " + Alltrim( Transform(nTotQtde,"@E 999,999,999") ) + " litros de óleo usado ou contaminado, ao preço de " + Trim(Substr(cStringRe,1,46)) ,oFONT12 )
//oPrint:SAY	(nLIN,0200, "declara haver coletado " + Transform(nTotQtde,"@E 999,999,999" ) + " litros de óleo usado ou contaminado, ao preço de ",oFONT12 )
oPrint:SAY	(nLIN,0200, "declara haver coletado  " + AllTrim(Transform(nTotQtde,"@E 999,999,999" )) + " litros de óleo usado ou contaminado, conforme quadro abaixo:",oFONT12 )

nLin += nTamLinha
nLin += nTamLinha

/*
oPrint:SAY	(nLIN,0200,   cStringRe1 ,oFONT12 )
nLin += nTamLinha                 

// Linha 2 das regios e totais
If !Empty( cStringRe2 )

	oPrint:SAY	(nLIN,0200, cStringRe2 ,oFONT12 )	
	nLin += nTamLinha
EndIf

// Linha 3 das regios e totais
If !Empty( cStringRe3 )
	oPrint:SAY	(nLIN,0200, cStringRe3 ,oFONT12 )
	nLin += nTamLinha
EndIf

nLin += nTamLinha 
*/

//========================================================================================================================================================================
// Fim Cabecalho
//========================================================================================================================================================================


//========================================================================================================================================================================
// Inicio da Linha Detalhe
//========================================================================================================================================================================
nValMO := 0
//-- Imprime as regioes e seus totais quanto a mao de obra e locacao de veiculos
For nX := 1 to Len(aDados)

	//-- Mao de Obra
	oPrint:SAY	(nLIN,0200, "Mão de Obra(Região " + Trim(aDados[nX][2]) + ")" ,oFONT12 )
    oPrint:SAY	(nLIN,1000, Transform( aDados[nX][3], "@E 999,999,999") ,oFONT12 )
	oPrint:SAY	(nLIN,1300, "lts" ,oFONT12 )
	oPrint:SAY	(nLIN,1350, "X" ,oFONT12 )
	oPrint:SAY	(nLIN,1450, "R$ "+Alltrim( Transform( aDados[nX][4], "@E 999,999,999.9999") ) ,oFONT12 )
	oPrint:SAY	(nLIN,1750, "=" ,oFONT12 )
	oPrint:SAY	(nLIN,1800, "R$ "+ALLTRIM( TRANSFORM( NoRound( aDados[nX][5], 2), "@E 999,999,999.99") ) ,oFONT12 )
	
	nLin += nTamLinha
	nValMO += NoRound(  aDados[nX][5], 2)  

	//-- Locacao de Veiculo
	oPrint:SAY	(nLIN,0200, "Locação de Veículo(Região " + Trim(aDados[nX][2]) + ")" ,oFONT12 )
	oPrint:SAY	(nLIN,1000, Transform( aDados[nX][3], "@E 999,999,999") ,oFONT12 )
	oPrint:SAY	(nLIN,1300, "lts" ,oFONT12 )
	oPrint:SAY	(nLIN,1350, "X" ,oFONT12 )
	oPrint:SAY	(nLIN,1450, "R$ " + Alltrim( Transform( aDados[nX][6], "@E 999,999,999.9999") )  ,oFONT12 )
	oPrint:SAY	(nLIN,1750, "=" ,oFONT12 )
	oPrint:SAY	(nLIN,1800, "R$ " + ALLTRIM( Transform( Round( aDados[nX][7], 2),"@E 999,999,999.99") ) ,oFONT12 )
	nLin += nTamLinha
	
	oPrint:Line(nLIN+2,1720,nLIN+2,2100)
	
	oPrint:SAY	(nLIN,0800, "Total (Região " + Trim(aDados[nX][2]) + ")" ,oFONT12n )
	oPrint:SAY	(nLIN,1750, "=" ,oFONT12 )

	//nTotReg :=  ( Round(aDados[nX][5], 2) + Round(aDados[nX][7], 2) )
	nTotReg :=  ( NoRound( aDados[nX][5], 2) + Round( aDados[nX][7], 2) )
	oPrint:SAY	(nLIN,1800, "R$ "+Alltrim(Transform(nTotReg,"@E 999,999,999.99")) ,oFONT12n )
	
	nTRegioes += nTotReg
	
	nLin += nTamLinha
    
Next nX

// Personalização Total Regiões

oPrint:Line(nLIN+20,1720,nLIN+20,2100)
//nLin += nTamLinha - 50        
nLin += 30 //nTamLinha

oPrint:SAY	(nLIN,0800, "Total Regiões", oFONT12n )
oPrint:SAY	(nLIN,1750, "=" ,oFONT12 )
oPrint:SAY	(nLIN,1800, "R$ "+ALLTRIM(Transform( nTRegioes,"@E 99,999,999.99")) ,oFONT12n ) // oPrint:SAY	(nLIN,1800, "R$ "+ALLTRIM(Transform( nSoma,"@E 99,999,999.99")) ,oFONT12n )

nLin := nLIN+090                  
nLin += nTamLinha

//INSS
nValInss := 0 
If nTotINSS > 0
	nValInss := NoRound((nValMO * nTaxaINSS), 2)
EndIf	
If nValInss > 0

	oPrint:SAY	(nLIN,0200, "Retenção INSS - 11% sobre mão de obra de coleta (Art. 31, Lei 9711/98)" ,oFONT12 )
	oPrint:SAY	(nLIN,1750, "-" ,oFONT12 )
	oPrint:SAY	(nLIN,1800, "( R$ "+Alltrim(Transform( nValInss,"@E 999,999,999.99")) +" )" ,oFONT12 )				
	//nLin := nLIN+060
	nLin += nTamLinha 
	
	nTotVal := nTRegioes - nValInss
	
EndIf

// HERE
cTXT := IIf( cTipoVenda == "1" , "VALOR DO DÉBITO: R$ " , "VALOR DO RECIBO: R$ " )
oPrint:SAY	(260,1450, cTXT + ALLTRIM(Transform( nTRegioes,"@E 99,999,999.99")), oFONT12 )

//oPrint:Line(nLIN+20,1720,nLIN+20,2100)   -> Ch:65416 - Leef.Sérgio

//nLin += 30//nTamLinha         -> Ch:65416 - Leef.Sérgio
//
//oPrint:SAY	(nLIN,0200, "Liquido a ser depositado na conta do Coletor" ,oFONT12n )
//oPrint:SAY	(nLIN,1750, "=" ,oFONT12 )
//oPrint:SAY	(nLIN,1800, "R$ "+Alltrim(Transform(nTotVal,"@E 999,999,999.99")) ,oFONT12n )

//nLin += 100 //nTamLinha * 2
//========================================================================================================================================================================
// Fim da Linha Detalhe
//========================================================================================================================================================================
		
		If nLin > 2600                               
		
			oPrint:ENDPAGE()   	// Inicia uma nova página     
			oPRINT:STARTPAGE()

			nLIN 		:= 100	

			//Box de Informações do Produtor
			oPrint:BOX(0100,0100,0600,1300 )
			oPrint:BOX(0110,0110,0590,1290 )
			
			//Box de Informações da Nota de Debito
			oPrint:BOX(0100,1400,0600,2200 )
			oPrint:BOX(0110,1410,0590,2190 )
			
			nLin += nTamLinha
			
			//-- Inicio dos dados dos Boxes
			oPrint:SAY	(nLIN,0150, "PRODUTOR: ", oFONT12n )
			
			cTXT := IF( cTipoVenda == "1" , "NOTA DE DÉBITO: " , "RECIBO: " )
			
			oPrint:SAY	(nLIN,1450, cTXT + MV_PAR02 , oFONT12n )
			nLin += 100
			
			oPrint:SAY	(nLIN,0150, cDescPro, oFONT12n )
			
			cTXT := IIf( cTipoVenda == "1" , "VALOR DO DÉBITO: R$ " , "VALOR DO RECIBO: R$ " )
			oPrint:SAY	(nLIN,1450, cTXT + ALLTRIM(Transform( nTotVal,"@E 99,999,999.999")), oFONT12 )
			nLin += nTamLinha
			
			oPrint:SAY	(nLIN,0150, cEndProd, oFONT12 )
			If !Empty(cPedCli) 
				oPrint:SAY	(nLIN,1450, "Pedido Cliente: " + cPedCli , oFONT12 )
			EndIf	
			nLin += nTamLinha
			
			oPrint:SAY	(nLIN,0150, "Cep: " + cCEPProd + " - " + Trim(cMunProd) + " - " + cEstProd , oFONT12 )
			oPrint:SAY	(nLIN,1450, "Data de Emissão: " + DtoC(cDTEmiss), oFONT12 )
			nLin += nTamLinha
			
			oPrint:SAY	(nLIN,0150, "INSCR CNPJ: " + cCNPJ	, oFONT12 )
			
			// cVencto := If( cTpVenc == "1" , DtoC(cVencto) , "Apresentação" )
					
			oPrint:SAY	(nLIN,1450, "Data de Vencto: " + cVencto, oFONT12 )
			nLin += nTamLinha
			
			oPrint:SAY	(nLIN,0150, "INSCR EST: " +cInscEst	, oFONT12 )
			nLin += 200
	
		EndIf
        
          
	    //oPrint:SAY	(nLIN,0200, "O referido recolhimento foi realizado conforme contrato de coleta de óleo usado, destinação e outras avenças, cele-",oFONT12 )
    	
		oPrint:SAY	(nLIN,0200, "O referido recolhimento foi realizado  para atendimento das Resoluções ANP: 18,19 e 20 de 18 de Junho de 2009.",oFONT12 )
		nLin := nLIN+060
		//oPrint:SAY	(nLIN,0200, "Destinação e Outras Avenças, celebrado em 01 de outubro de 2001, para atendimento ",oFONT12 )
		
		//oPrint:SAY	(nLIN,0200, "brado em " + AllTrim(cContr) + ", para atendimento das Resoluções ANP: 18,19 e 20 de 18 de Junho de 2009.",oFONT12 )
		
    	//nLin := nLIN+060                                                                         
		cTXT := IF( cTipoVenda == "1" , "A presente Nota de Débito" , "O presente Recibo" )    	
		oPrint:SAY	(nLIN,0200, cTXT + " refere-se a coleta de óleo usado ou contaminado, efetuada no mês de " + Trim(cCompet)+"." ,oFONT12 )
    	//nLin := nLIN+060
		//oPrint:SAY	(nLIN,0200, "refere-se a coleta de óleo usado ou contaminado, efetuada no mês de " + cCompet , oFONT12 ) //Outubro de 2008.",oFONT12 )
    	
		/* Retirando trecho abaixo conforme CH62302 - Douglas-Leef 25/08/2022
		
		nLin := nLIN+060
		oPrint:SAY	(nLIN,0200, "O valor acima apurado constitui débito do produtor, que deverá ser quitado mediante depósito na conta bancária do ",oFONT12 )
    	nLin := nLIN+060
		oPrint:SAY	(nLIN,0200, "Coletor, no vencimento aprazado, conforme segue.",oFONT12 )
    	nLin := nLIN+060
    		//Dados do Banco
		oPrint:SAY	(nLIN,0300, "Banco:",oFONT12 )
		oPrint:SAY	(nLIN,0700, "BRADESCO",oFONT12 )
		oPrint:SAY	(nLIN,1200, "ITAÚ",oFONT12 )
		oPrint:SAY	(nLIN,1600, "BRASIL",oFONT12 )
		nLin := nLIN+060
		oPrint:SAY	(nLIN,0300, "Agência:",oFONT12 )
		oPrint:SAY	(nLIN,0700, "3708-7",oFONT12 )
		oPrint:SAY	(nLIN,1200, "1444",oFONT12 )
		//oPrint:SAY	(nLIN,1600, "04085-1",oFONT12 )
		oPrint:SAY	(nLIN,1600, "3415-0",oFONT12 )
		nLin := nLIN+060
		oPrint:SAY	(nLIN,0300, "Conta Corrente:",oFONT12 )
		oPrint:SAY	(nLIN,0700, "013761-8",oFONT12 )
		oPrint:SAY	(nLIN,1200, "00030-9",oFONT12 )
		oPrint:SAY	(nLIN,1600, "3293-X",oFONT12 )
    	nLin := nLIN+060

		
    
    
		oPrint:SAY	(nLIN,0200, "A quitação se dá com depósito bancário compensado e liberado e entrega de cópias dos recolhimentos das retenções",oFONT12 )
		nLin := nLIN+060
		oPrint:SAY	(nLIN,0200, "para o Coletor.",oFONT12 )*/
		nLin := nLIN+060
	
		If nValInss > 0 		
			oPrint:SAY	(nLIN,0200, "Observação:",oFONT12 )
			nLin := nLIN+060
			oPrint:SAY	(nLIN,0400, "1. O valor do INSS retido deverá ser recolhido até o dia 20(Vinte) do mês subsequente ao do pagamento ",oFONT12 )
			nLin := nLIN+060
			oPrint:SAY	(nLIN,0400, "desta nota de débito, em nome do COLETOR.",oFONT12 )
			
			nLin := nLIN+060
		EndIf
		nLin := nLIN+040
		
		oPrint:SAY	(nLIN,700, "Alvorada, "+STRZERO(Day(dDataBase),2)+" de "+MesExtenso(dDataBase)+" de "+StrZero(Year(dDataBase),4)+".",oFONT12 )
		nLin := nLIN+060
		oPrint:SAY	(nLIN,700, "_________________________________________",oFONT12 )
		nLin := nLIN+060		
		oPrint:SAY	(nLIN,830, "Indústria Petroquímica do Sul Ltda."      ,oFONT12 )		
		//nLin := nLIN+060		
		//oPrint:SAY	(nLIN,1000, "Administrador",oFONT12 )		
		
		nPAG := nPAG+1   
		oPrint:ENDPAGE()   	// Inicia uma nova página
  
        
        
//    Next 	
//ENDIF


      oPRINT:PREVIEW()


RETURN()


