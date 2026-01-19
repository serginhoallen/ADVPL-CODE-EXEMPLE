#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT015Y ³ Autor ³ Silvio Cazela         ³ Data ³ 11.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Pedidos Por Caminhao (Guia de Carga)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 04.08.99 ³ Marcos Martins³ Emissao em faturamento (fora estado/geral) ³±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function KFAT015Y()

cString  := "SC5"
qts      := 04
cDesc1   := OemToAnsi("Este programa tem como objetivo, demostrar os pedidos")
cDesc2   := OemToAnsi("informados para cada caminhao por Ordem de Produto.")
cDesc3   := ""
tamanho  := "P"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "KFAT015Y"
aLinha   := { }
nLastKey := 0
titulo   := "Guia de Carga"
cCancel  := "***** CANCELADO PELO OPERADOR *****"
wnrel    := "KFAT015Y"
cbcont   := 0
cbtxt    := space(10)
cabec1   := replic(".",80)
cabec2   := ""
li       :=  m_pag  :=1
cPerg    := Padr("KFT006",Len(SX1->X1_GRUPO))

SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,tamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro        ³
//³ mv_par01  Da transportadora                ³
//³ mv_par02  Ate transportadora               ³
//³ mv_par03  Do Pedido                        ³
//³ mv_par04  Ate Pedido                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_Validperg()
Pergunte("KFT006",.f.)

If Empty(mv_par05)
	cQuery := "SELECT C5.C5_TRANSP, C5.C5_NUM,"
	cQuery := cQuery + "C6.C6_DESCRI, C6.C6_QTDVEN, C6.C6_UNSVEN, C6.C6_PRODUTO, C6.C6_NUM, "
	cQuery := cQuery + "B1.B1_GRUPO, B1.B1_UM, B1.B1_SUBGPO, B1.B1_QE, B1.B1_PESO, B1.B1_DCONV, C9.C9_QTDLIB "
	cQuery := cQuery + " FROM " + RetSqlName("SC5") + " C5, "
	cQuery := cQuery + RetSqlName("SC6") + " C6, "
	cQuery := cQuery + RetSqlName("SB1") + " B1, "
	cQuery := cQuery + RetSqlName("SC9") + " C9 "
	cQuery := cQuery + " WHERE C5.D_E_L_E_T_ = '' "
	cQuery := cQuery + " AND C6.D_E_L_E_T_ = '' "
	cQuery := cQuery + " AND B1.D_E_L_E_T_ = '' "
	cQuery := cQuery + " AND C9.D_E_L_E_T_ = '' "
	cQuery := cQuery + " AND C5.C5_FILIAL='"+xFilial("SC5")+"'"
	cQuery := cQuery + " AND C6.C6_FILIAL='"+xFilial("SC6")+"'"
	cQuery := cQuery + " AND C9.C9_FILIAL='"+xFilial("SC9")+"'"
	cQuery := cQuery + " AND B1.B1_FILIAL='"+xFilial("SB1")+"'"
	cQuery := cQuery + " AND C6.C6_NOTA    = '" + SPACE(06) + "'"
	cQuery := cQuery + " AND C9.C9_NFISCAL = '" + SPACE(06) + "'"
	cQuery := cQuery + " AND C5.C5_TRANSP BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
	cQuery := cQuery + " AND C5.C5_NUM    BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"
	cQuery := cQuery + " AND C6.C6_NUM     = C5.C5_NUM"
	cQuery := cQuery + " AND C9.C9_PEDIDO  = C5.C5_NUM"
	cQuery := cQuery + " AND C9.C9_PRODUTO = C6.C6_PRODUTO"
	cQuery := cQuery + " AND C9.C9_ITEM    = C6.C6_ITEM"
	cQuery := cQuery + " AND C9.C9_BLCRED  = '' "
	cQuery := cQuery + " AND C9.C9_BLEST   = '' "
	cQuery := cQuery + " AND C6.C6_PRODUTO = B1.B1_COD"
	cQuery := cQuery + " ORDER BY C5.C5_TRANSP, B1.B1_GRUPO, B1.B1_SUBGPO, B1.B1_COD"
	cQuery := changequery(cQuery)
Else
	cQuery := " ( SELECT C5.C5_TRANSP, "
	cQuery += "          B1.B1_GRUPO, "
	cQuery += "          B1.B1_SUBGPO, "
	cQuery += "          B1.B1_COD, "
	cQuery += "          C5.C5_NUM, "
	cQuery += "          C6.C6_DESCRI, "
	cQuery += "          C6.C6_QTDVEN, "
	cQuery += "          C6.C6_UNSVEN, "
	cQuery += "          C6.C6_PRODUTO, "
	cQuery += "          C6.C6_NUM, "
	cQuery += "          B1.B1_UM, "
	cQuery += "          B1.B1_QE, "
	cQuery += "          B1.B1_PESO, "
	cQuery += "          B1.B1_DCONV, "
	cQuery += "          C9.C9_QTDLIB "
	cQuery += " FROM "+RetSqlName("SC5")+" C5, "
	cQuery += "      "+RetSqlName("SC6")+" C6, "
	cQuery += "      "+RetSqlName("SB1")+" B1, "
	cQuery += "      "+RetSqlName("SC9")+" C9 "
	cQuery += "WHERE C5.D_E_L_E_T_ = '' "
	cQuery += "  AND C6.D_E_L_E_T_ = '' "
	cQuery += "  AND B1.D_E_L_E_T_ = '' "
	cQuery += "  AND C9.D_E_L_E_T_ = '' "
	cQuery += "  AND C5.C5_FILIAL='"+xFilial("SC5")+"'"
	cQuery += "  AND C6.C6_FILIAL='"+xFilial("SC6")+"'"
	cQuery += "  AND C9.C9_FILIAL='"+xFilial("SC9")+"'"
	cQuery += "  AND B1.B1_FILIAL='"+xFilial("SB1")+"'"
	cQuery += "  AND C6.C6_NOTA    = '" + SPACE(06) + "'"
	cQuery += "  AND C9.C9_NFISCAL = '" + SPACE(06) + "'"
	cQuery += "  AND C5.C5_TRANSP BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
	cQuery += "  AND C5.C5_NUM    BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"
	cQuery += "  AND C6.C6_NUM     = C5.C5_NUM"
	cQuery += "  AND C9.C9_PEDIDO  = C5.C5_NUM"
	cQuery += "  AND C9.C9_PRODUTO = C6.C6_PRODUTO"
	cQuery += "  AND C9.C9_ITEM    = C6.C6_ITEM"
	cQuery += "  AND C9.C9_BLCRED  = '' "
	cQuery += "  AND C9.C9_BLEST   = '' "
	cQuery += "  AND C6.C6_PRODUTO = B1.B1_COD "
	cQuery += " GROUP BY C5.C5_TRANSP, "
	cQuery += "         B1.B1_GRUPO, "
	cQuery += "         B1.B1_SUBGPO, "
	cQuery += "         B1.B1_COD, "
	cQuery += "         C5.C5_NUM, "
	cQuery += "         C6.C6_DESCRI, "
	cQuery += "         C6.C6_QTDVEN, "
	cQuery += "         C6.C6_UNSVEN, "
	cQuery += "         C6.C6_PRODUTO, "
	cQuery += "         C6.C6_NUM, "
	cQuery += "         B1.B1_UM, "
	cQuery += "         B1.B1_QE, "
	cQuery += "         B1.B1_PESO, "
	cQuery += "         B1.B1_DCONV, "
	cQuery += "         C9.C9_QTDLIB )"
	cQuery += " UNION ALL ("
	cQuery += "  SELECT C5.C5_TRANSP, "
	cQuery += "         B1.B1_GRUPO, "
	cQuery += "         B1.B1_SUBGPO, "
	cQuery += "         B1.B1_COD, "
	cQuery += "         C5.C5_NUM, "
	cQuery += "         C6.C6_DESCRI, "
	cQuery += "         C6.C6_QTDVEN, "
	cQuery += "         C6.C6_UNSVEN, "
	cQuery += "         C6.C6_PRODUTO, "
	cQuery += "         C6.C6_NUM, "
	cQuery += "         B1.B1_UM, "
	cQuery += "         B1.B1_QE, "
	cQuery += "         B1.B1_PESO, "
	cQuery += "         B1.B1_DCONV, "
	cQuery += "         C9.C9_QTDLIB "
	cQuery += " FROM " + RetSqlName("SC5") + " C5, "
	cQuery += "      " + RetSqlName("SC6") + " C6, "
	cQuery += "      " + RetSqlName("SB1") + " B1, "
	cQuery += "      " + RetSqlName("SC9") + " C9 "
	cQuery += " WHERE C5.D_E_L_E_T_ = '' "
	cQuery += "   AND C6.D_E_L_E_T_ = '' "
	cQuery += "   AND B1.D_E_L_E_T_ = '' "
	cQuery += "   AND C9.D_E_L_E_T_ = '' "
	cQuery += "   AND C5.C5_FILIAL='"+xFilial("SC5")+"'"
	cQuery += "   AND C6.C6_FILIAL='"+xFilial("SC6")+"'"
	cQuery += "   AND C9.C9_FILIAL='"+xFilial("SC9")+"'"
	cQuery += "   AND B1.B1_FILIAL='"+xFilial("SB1")+"'"
	cQuery += "   AND C6.C6_NOTA    = '" + SPACE(06) + "'"
	cQuery += "   AND C9.C9_NFISCAL = '" + SPACE(06) + "'"
	cQuery += "   AND C5.C5_TRANSP BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
	cQuery += "   AND C5.C5_NUM    BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
	cQuery += "   AND C6.C6_NUM     = C5.C5_NUM"
	cQuery += "   AND C9.C9_PEDIDO  = C5.C5_NUM"
	cQuery += "   AND C9.C9_PRODUTO = C6.C6_PRODUTO"
	cQuery += "   AND C9.C9_ITEM    = C6.C6_ITEM"
	cQuery += "   AND C9.C9_BLCRED  = '' "
	cQuery += "   AND C9.C9_BLEST   = '' "
	cQuery += "   AND C6.C6_PRODUTO = B1.B1_COD
	cQuery += " GROUP BY C5.C5_TRANSP, "
	cQuery += "         B1.B1_GRUPO, "
	cQuery += "         B1.B1_SUBGPO, "
	cQuery += "         B1.B1_COD, "
	cQuery += "         C5.C5_NUM, "
	cQuery += "         C6.C6_DESCRI, "
	cQuery += "         C6.C6_QTDVEN, "
	cQuery += "         C6.C6_UNSVEN, "
	cQuery += "         C6.C6_PRODUTO, "
	cQuery += "         C6.C6_NUM, "
	cQuery += "         B1.B1_UM, "
	cQuery += "         B1.B1_QE, "
	cQuery += "         B1.B1_PESO, "
	cQuery += "         B1.B1_DCONV, "
	cQuery += "         C9.C9_QTDLIB )"
EndIf
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"TMP",.f.,.f.)

RptStatus({|| _GuiaPed() })

Set Device To Screen
dbSelectArea("TMP")
dbCloseArea()

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()

Return

//IMPRESSAO
static Function _GuiaPed()

cbcont   := 0
litros   := 0
cbtxt    := space(10)
cabec1   := replic(".",80)
cabec2   := ""
li       := 80
m_pag    := 1
xSgpo    := B1_SUBGPO
pQi1     := pQit1 := pQit2 := pesot := pesot1:= 0
qTrans   := qCarga:= Space(6)
_x:=1

nTipo  := IIF(aReturn[4]==1,15,18)

cabec1      := " QTDE NOME DO PRODUTO                UM                                         "
cabec2      := ""

dbselectarea("TMP")
SetRegua(LastRec())

While ( !eof() )
	
	IncRegua()
	
	litros := litros + TMP->C6_UNSVEN
	
	If li>55
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	Endif
	
	If ( qTrans <> C5_Transp ) .or. _x==1
		@ Li,000 psay "Guia de Carga - P E D I D O - KFAT015Y"
		Li := li + 1
		@ li,000 psay "Data   : "+dtoc(ddatabase)
		li:=li+1
		@ li,000 psay "Pedidos : "+mv_par03 + " a " + mv_par04
		li:=li+2
		qTrans := C5_TRANSP
		_x:=2
	EndIf
	
	qt   :=  qtp  :=  0
	yy   := trim(C6_DESCRI)   //+"-"+alltrim(str(B1_QE,9))
	um   := Alltrim(B1_UM)
	_Sub := B1_SUBGPO
	_Descri := C6_DESCRI
	
	Do while yy==trim(C6_DESCRI)   //+"-"+alltrim(str(B1_QE,9))
		//qt:=qt+C6_QTDVEN
		//qtp:=qtp+(B1_PESO*C6_QTDVEN)
		
		qt:=qt+C9_QTDLIB
		qtp:=qtp+(B1_PESO*C9_QTDLIB)
		
		dbskip()
	Enddo
	
	if _Sub $ "07/10/11/20/22/34/35/36/37" .and. !("4X2L" $ _Descri) //temporário, esse produto tem um situção especial que vai ser tratado - 924901
		_qt2 := qt / 4
	elseif _Sub $ "12"
		_qt2 := qt / 6
	elseif "4X2L" $ _Descri
		_qt2 := 0
	else
		_qt2 := 0
	endif
	
	@ li,000 psay str(qt,4)+SPACE(01)+yy+replic(".",29-len(yy)) + um + iif(_qt2<>0,str(_qt2,6,2)," ")
	
	pQi1   := pQi1   + qt
	pQit1  := pQit1  + qt
	pQit2  := pQit2  + qt
	pesot  := pesot  + qtp
	pesot1 := pesot1 + qtp
	
	li := li + 1
	
	If ( xSgpo<>B1_SUBGPO ) .or. ( Eof() ) .or. ( qTrans <> C5_TRANSP )
		xx:=alltrim(str(pQit2,7))
		@ li,000 psay replic("-",80-len(xx))+xx
		pQit2 := 0
		li := li + 1
		xSgpo := B1_SUBGPO
	EndIf
	
	/* 20131219 - sera colocado mais abaixo, ajustando a quantidade de volumes
	If ( qTrans <> C5_TRANSP ) .or. ( Eof() )
	li := li + 1
	@ li  ,000 psay "Total do Caminhao " + qTrans + " : "
	@ li  ,035 psay str(pQi1,7)+" Volumes / "
	//@ li  ,055 psay str(pEsot,7)+" Kilos / "
	@ li  ,055 psay str(litros,6,2) + " Litros"
	pQi1 := pesot := 0
	
	Endif
	*/
	
End
li++
li++                                                         
//20140113 - Inserção de subtotais por cidade******************************************************************
@ li, 45 pSay '------------- VOLUMES -------------'
li++
//****************QNT. DE PEDIDOS LIBERADOS******************

@ li, 00 pSay 'Cidade'
@ li, 30 pSay 'Qtd.Ped.'
@ li, 40 pSay 'Total  Impulse  Take_Home  Scooping'
@ li, 00 pSay '__________________________________________________________________________'
li++  
li++ 

cQuery2:= " SELECT A1.A1_MUN, A1_EST,COUNT(DISTINCT C5_NUM)  AS PEDIDOS, SUM (C6_QTDVEN) AS VOLUME   "
cQuery2+= " FROM " + RetSqlName("SA1") + " A1, " + RetSqlName("SC5") + " C5, " + RetSqlName("SC6") + " C6 "
cQuery2+= " WHERE  A1.A1_COD = C5.C5_CLIENTE "
cQuery2+= " AND A1.A1_LOJA = C5.C5_LOJACLI "
cQuery2+= " AND A1.A1_FILIAL = '"+xFilial("SA1")+"'"
cQuery2+= " AND C5.C5_FILIAL = '"+xFilial("SC5")+"'"
cQuery2+= " AND C6.C6_FILIAL = '"+xFilial("SC6")+"'"
cQuery2+= " AND A1.D_E_L_E_T_ =' ' "
cQuery2+= " AND C5.D_E_L_E_T_ =' ' "
cQuery2+= " AND C6.D_E_L_E_T_ =' ' "
cQuery2+= " AND C6.C6_NUM=C5.C5_NUM "
cQuery2+= " AND C6.C6_CLI = C5.C5_CLIENTE "
cQuery2+= " AND C6.C6_LOJA =C5.C5_LOJACLI "
cQuery2+= " AND ((C5.C5_NUM BETWEEN '"+ MV_PAR03 +"' AND '"+MV_PAR04+"')OR (C5.C5_NUM BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"')) "
cQuery2+= " GROUP BY A1.A1_MUN, A1_EST "
cQuery2+= " ORDER BY  A1.A1_MUN "
PEDIDOS = U_Qry2Array(cQuery2)

//VARIAVEIS DOS TOTAIS RODAPE 
	nImpulseTot	:=0
	n_Take		:=0
	nTotGer		:=0
	nScooping	:=0
	nPed		:=0


For i:=1 to len(PEDIDOS)
	If li>55
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	Endif
	
	_nTotal := 0
	
	@ li,00 pSay AllTrim(PEDIDOS[i,1]) + ' - ' +AllTrim(PEDIDOS[i,2])
	@ li,30 pSay PEDIDOS[i,3]

	nPed:= nPed + PEDIDOS[i,3]
	
	//TMP5 = Impulse
	cQuery3 := "SELECT SUM(C6_QTDVEN) AS C6_QTDVEN "
	cQuery3 += "FROM SA1010 A1,SC6010 C6, SC5010 C5, SB1010 B1 "
	cQuery3 += "WHERE A1.D_E_L_E_T_ = '' "
	cQuery3 += "AND C6.D_E_L_E_T_ = '' "
	cQuery3 += "AND C5.D_E_L_E_T_ = '' "
	cQuery3 += "AND B1.D_E_L_E_T_ = '' " 
	cQuery3 += "AND C5.C5_FILIAL = '00' "
	cQuery3 += "AND C6.C6_FILIAL = '00' " 
	cQuery3 += "AND B1_COD=C6_PRODUTO "
	cQuery3 += "AND C6.C6_NUM=C5.C5_NUM  "
	cQuery3 += "AND C6.C6_CLI = C5.C5_CLIENTE " 
	cQuery3 += "AND C6.C6_LOJA =C5.C5_LOJACLI "
	cQuery3 += "AND A1_COD = C6_CLI  "
	cQuery3 += "AND A1_LOJA = C6_LOJA "
	cQuery3 += "AND A1_MUN = '" + PEDIDOS[i,1] + "' "
	cQuery3 += "AND B1_GRUPO = '0001' "
	cQuery3 += " AND ((C5.C5_NUM  BETWEEN '"+ MV_PAR03 +"' AND '"+MV_PAR04+"')OR (C5.C5_NUM  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"')) "
	cQuery3 += "GROUP BY A1.A1_MUN, A1_EST "
	
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery3),"TMP5",.f.,.f.)
	
	IF TMP5->C6_QTDVEN > 0
		//@ li,65 pSay TMP5->C9_QTDLIB
		@ li,50 pSay TMP5->C6_QTDVEN //- 1
	ELSE
		@ li,50 pSay 0
	endif
	
	nImpulseTot:= nImpulseTot+TMP5->C6_QTDVEN
	
	_nTotal += TMP5->C6_QTDVEN //- 1
	
	//TMP6 - Take Home
	cQuery4 := "SELECT SUM(C6_QTDVEN) AS C6_QTDVEN "
	cQuery4 += "FROM SA1010 A1, SC6010 C6,SC5010 C5, SB1010 B1 "
	cQuery4 += "WHERE A1.D_E_L_E_T_ = '' "
	cQuery4 += "AND C6.D_E_L_E_T_ = '' "
	cQuery4 += "AND C5.D_E_L_E_T_ = '' "
	cQuery4 += "AND B1.D_E_L_E_T_ = '' " 
	cQuery4 += "AND C5.C5_FILIAL = '00' "
	cQuery4 += "AND C6.C6_FILIAL = '00' " 
	cQuery4 += "AND B1_COD=C6_PRODUTO "
	cQuery4 += "AND C6.C6_NUM=C5.C5_NUM  "
	cQuery4 += "AND C6.C6_CLI = C5.C5_CLIENTE " 
	cQuery4 += "AND C6.C6_LOJA =C5.C5_LOJACLI "
	cQuery4 += "AND A1_COD = C6_CLI  "
	cQuery4 += "AND A1_LOJA = C6_LOJA "
	cQuery4 += "AND A1_MUN = '" + PEDIDOS[i,1] + "' "
	cQuery4 += "AND B1_GRUPO = '0002' "
	cQuery4 += " AND ((C5.C5_NUM  BETWEEN '"+ MV_PAR03 +"' AND '"+MV_PAR04+"')OR (C5.C5_NUM  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"')) "
	cQuery4 += "GROUP BY A1.A1_MUN, A1_EST "
	
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery4),"TMP6",.f.,.f.)
	
	IF TMP6->C6_QTDVEN > 0
		@ li,60 pSay TMP6->C6_QTDVEN
	ELSE
		@ li,60 pSay 0
	endif 
	
	n_Take:= n_Take+TMP6->C6_QTDVEN
	
	_nTotal += TMP6->C6_QTDVEN
	
	//TMP6 - Scooping
	cQuery5 := "SELECT SUM(C6_QTDVEN) AS C6_QTDVEN "
	cQuery5 += "FROM SA1010 A1, SC6010 C6,SC5010 C5, SB1010 B1 "
	cQuery5 += "WHERE A1.D_E_L_E_T_ = '' "
	cQuery5 += "AND C6.D_E_L_E_T_ = '' "
	cQuery5 += "AND C5.D_E_L_E_T_ = '' "
	cQuery5 += "AND B1.D_E_L_E_T_ = '' " 
	cQuery5 += "AND C5.C5_FILIAL = '00' "
	cQuery5 += "AND C6.C6_FILIAL = '00' " 
	cQuery5 += "AND B1_COD=C6_PRODUTO "
	cQuery5 += "AND C6.C6_NUM=C5.C5_NUM  "
	cQuery5 += "AND C6.C6_CLI = C5.C5_CLIENTE " 
	cQuery5 += "AND C6.C6_LOJA =C5.C5_LOJACLI "
	cQuery5 += "AND A1_COD = C6_CLI  "
	cQuery5 += "AND A1_LOJA = C6_LOJA "
	cQuery5 += "AND A1_MUN = '" + PEDIDOS[i,1] + "' "
	cQuery5 += "AND B1_GRUPO = '0003' "
	cQuery5 += " AND ((C5.C5_NUM  BETWEEN '"+ MV_PAR03 +"' AND '"+MV_PAR04+"')OR (C5.C5_NUM  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"')) "
	cQuery5 += "GROUP BY A1.A1_MUN, A1_EST "
	
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery5),"TMP7",.f.,.f.)
	
	IF TMP7->C6_QTDVEN > 0
		@ li,70 pSay TMP7->C6_QTDVEN
	ELSE
		@ li,70 pSay 0
	endif
	
	nScooping := nScooping+TMP7->C6_QTDVEN
	_nTotal += TMP7->C6_QTDVEN
	
	if _nTotal <= 0
		_nTotal := 1
	endif
	 
	@ li,42 pSay _nTotal
	 
	nTotGer := nTotGer+_nTotal
	
	dbselectarea("TMP5")
	dbclosearea()
	dbselectarea("TMP6")
	dbclosearea()
	dbselectarea("TMP7")
	dbclosearea()
	
	li++
Next  

@ li, 00 pSay '__________________________________________________________________________'
li++ 

// TOTAIS GERAIS
@ li, 00 pSay 'TOTAIS:'
@ li, 30 psay nPed
@ li, 41 pSay nTotGer
@ li, 50 pSay nImpulseTot
@ li, 60 pSay n_Take
@ li, 70 pSay nScooping                      '

li++
@ li, 00 pSay '__________________________________________________________________________'
li++
//	@ li, 10 pSay 'TOTAL'
//	@ li,60 pSay _total
//20140113 - Fim alteração de subtotais por cidade******************************************************************
/*
If ( qTrans <> C5_TRANSP ) //.or. ( Eof() )
	li := li + 1
	@ li  ,000 psay "Total do Caminhao " + qTrans + " : "
	@ li  ,035 psay Str(_total)+" Volumes / "    //str(pQi1,7)+" Volumes / "
	//@ li  ,055 psay str(pEsot,7)+" Kilos / "
	@ li  ,055 psay str(litros,6,2) + " Litros"
	pQi1 := pesot := 0
	
Endif
*/

return

//Cria Perguntas no SX1
static Function _ValidPerg()

local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}

//           GRUPO  ORDEM PERGUNT                          PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05   F3  GRPSXG
AADD(_aRegs,{cPerg, "01", "Transportadora de            ?", "",    "",	  "mv_ch1", "C", 08, 0,  0,	  "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg, "02", "Transportadora ate 			  ?", "",    "",	  "mv_ch2", "C", 08, 0,  0,	  "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg, "03", "Pedido de          			  ?", "",    "",	  "mv_ch3", "C", 09, 0,  0,	  "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SC5", ""})
AADD(_aRegs,{cPerg, "04", "Pedido ate         			  ?", "",    "",	  "mv_ch4", "C", 09, 0,  0,	  "G", "",   "mv_par04", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SC5", ""})
AADD(_aRegs,{cPerg, "05", "Pedido de          			  ?", "",    "",	  "mv_ch5", "C", 09, 0,  0,	  "G", "",   "mv_par05", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SC5", ""})
AADD(_aRegs,{cPerg, "06", "Pedido ate         			  ?", "",    "",	  "mv_ch6", "C", 09, 0,  0,	  "G", "",   "mv_par06", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SC5", ""})

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock ("SX1", .T.)
	else
		RecLock ("SX1", .F.)
	endif
	For _j := 1 to FCount ()
		
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut (_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock ()
	
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock ("SX1", .F.)
		dbdelete ()
		msunlock ()
	endif
	dbskip ()
enddo

restarea(_aArea)

Return
