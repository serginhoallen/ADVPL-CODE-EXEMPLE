#include "rwmake.ch"
#include "topconn.ch"

User Function DWRFAT06()
	
	Local cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio dos "
	Local cDesc2  :="pedidos gerados pelo PALMTOP"
	Local cDesc3  :=""
	Local tamanho :="P"
	Local titulo  :="Pedidos PalmTop"
	Private wnrel
	Private cPerg   :=Padr("DWRFAT06",Len(SX1->X1_GRUPO))
	Private cString :="TMP"
	Private aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
	Private aLinha  :={ }
	Private nLastKey:=0
	Private nTipo   :=0
	Private nLin    :=0	
	Private _cVendedor  
	 
	ValidPerg()
	If !Pergunte(cPerg,.T.)
		Return
	EndIf	
	
	_cVendedor := mv_par02
	
	If (Select("TMP") <> 0)
		dbSelectArea("TMP")
		TMP->(DbCloseArea())
	Endif	
	
	cQuery := " SELECT C5_NUM, C5_CLIENT, C5_LOJACLI, C5_NOMCLI, C5_DDTVISI, C5_DHORVIS, C5_VEND1 "
	cQuery += " FROM " + RetSQLTab("SC5") + " "
	cQuery += " WHERE D_E_L_E_T_ = '' "
	If alltrim(_cVendedor) <> ''
	  cQuery += "   AND C5_VEND1 = '" + _cVendedor + "' "
	EndIf 
	cQuery += "   AND C5_EMISSAO = '" + DToS(mv_par01) + "'"
	cQuery += "   AND C5_DHORVIS <> '' "
	cQuery += "   ORDER BY C5_VEND1, C5_NUM "
	
	TCQuery cQuery New Alias "TMP"
	
	wnrel   :="REL_PED"+_cVendedor
	wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)
	
	If nLastKey == 27
		Return
	Endif
	
	fErase(__RelDir + wnrel + '.##r')
	SetDefault(aReturn,cString)
	
	If nLastKey == 27
		Return
	Endif
	
	RptStatus({|| RptDetail()})

Return

Static Function RptDetail()

	SetRegua(LastRec())

	_cArq:= StrTran("\relato\faturamento\"+AllTrim(mv_par02)+"_"+DtoS(mv_par01)+Time()+".txt", ":", "")

	_nHandle:= FCREATE(_cArq)
	If _nHandle == -1
		Alert("Erro ao criar arquivo - ferror " + Str(Ferror()))
	EndIf

	nTipo := IIF(aReturn[4]==1,15,18)
	li    := 0
	m_pag := 1
	_nCli := 0

	li := 60
	
	DbSelectArea("TMP")
	DbGoTop()

	_cPedIni := TMP->C5_NUM

	Do While !Eof()
		If li>55
			li := 2
			@ li, 000 PSAY Replicate("*",80)
			FWrite(_nHandle, Replicate("*",80)+Chr(13)+Chr(10))
			li := li + 1
			FWrite(_nHandle, ""+Chr(13)+Chr(10))
			@ li, 000 PSAY "* PEDIDO    ROTA          C L I E N T E"+Space(56)+"*"
			FWrite(_nHandle, "*  PEDIDO    ROTA          C L I E N T E"+Space(56)+"*"+Chr(13)+Chr(10))
			li := li + 1
			FWrite(_nHandle, ""+Space(56)+"*"+Chr(13)+Chr(10))
			@ li, 000 PSAY Replicate("*",80)
			FWrite(_nHandle, Replicate("*",80)+Chr(13)+Chr(10))
			li := li + 1
			FWrite(_nHandle, ""+Chr(13)+Chr(10))
			//@ li, 002 PSAY "R O T A :  " + _cVendedor + "               DATA IMPORTACAO : "+ DTOC(DATE())
			//FWrite(_nHandle, "R O T A :  " + _cVendedor+ "               DATA IMPORTACAO : "+ DTOC(DATE())+Chr(13)+Chr(10))
			@ li, 002 PSAY "               DATA IMPORTACAO : "+ DTOC(DATE())
			FWrite(_nHandle, "               DATA IMPORTACAO : "+ DTOC(DATE())+Chr(13)+Chr(10))
			li := li + 2
		Endif
		//20180403
		If !Empty(TMP->C5_NUM )
			@ li, 002 PSAY TMP->C5_NUM
			@ li, 013/*010*/ PSAY TMP->C5_VEND1
			@ li, 013/*020*/ PSAY TMP->C5_CLIENT
			@ li, 020/*027*/ PSAY TMP->C5_LOJACLI
			@ li, 023/*030*/ PSAY Substr(TMP->C5_NOMCLI,1,35)
			@ Li, 060/*067*/ Psay Left(Posicione("SA1",1,xFilial("SA1")+TMP->C5_CLIENT+TMP->C5_LOJACLI,"A1_MUN"),15)
			@ li, 075/*082*/ psay DToC(SToD(TMP->C5_DDTVISI)) 
			FWrite(_nHandle,  cValToChar(TMP->C5_NUM)+Space(5)+cValToChar(TMP->C5_CLIENT)+Space(5)+cValToChar(TMP->C5_LOJACLI)+Space(5)+Substr(TMP->C5_NOMCLI,1,39)+Space(5)+Left(Posicione("SA1",1,xFilial("SA1")+TMP->C5_CLIENT+TMP->C5_LOJACLI,"A1_MUN"),15)+Space(5)+cValToChar(TMP->C5_DDTVISI)+Space(5)+Chr(13)+Chr(10))
		/*Else
			If !Empty(TMP->P02)
				LI := LI + 1
				FWrite(_nHandle,  ""+Chr(13)+Chr(10))
				@ li, 001 PSAY TMP->P02
				@ li, 008 PSAY TMP->P08
				FWrite(_nHandle, cValToChar(TMP->P02)+SPace(5)+cValToChar(TMP->P08)+Chr(13)+Chr(10))
			EndIf
			If !Empty(TMP->P09)
				LI := LI + 1
				FWrite(_nHandle,  ""+Chr(13)+Chr(10))
				@ li, 008 PSAY TMP->P09
				FWrite(_nHandle, cValToChar(TMP->P09)+Chr(13)+Chr(10))
			EndIf*/
		EndIf
		li := li + 1
		FWrite(_nHandle,  ""+Chr(13)+Chr(10))

		_nCli := _nCli + 1
		_cPedFim := TMP->C5_NUM
		DbSelectArea("TMP")
		DbSkip()

	Enddo
	
	DbCloseArea("TMP")

	@ li, 00 PSAY "."
	FWrite(_nHandle,  "."+Chr(13)+Chr(10))

	nInit := 1

	li++
	FWrite(_nHandle,  ""+Chr(13)+Chr(10))
	@ li, 000 psay "Total de pedidos ---------------> " + transform(_nCli , "@E 99999" )
	FWrite(_nHandle,  "Total de pedidos ---------------> " + transform(_nCli , "@E 99999" )+Chr(13)+Chr(10))


	// Copiado de outro fonte, não será utilizado
/*	//20131219
	li++
	li++

	//20140113 - Inclusão de subtotais por cidade******************************************************************	

	@ li, 45 pSay '------------- VOLUMES -------------'
	li++
	//****************QNT. DE PEDIDOS LIBERADOS******************

	@ li, 00 pSay 'Cidade'
	@ li, 30 pSay 'Qtd.Ped.'
	@ li, 40 pSay 'Total  Impulse  Take_Home  Scooping'
	//@ li, 40 pSay   'Impulse  Take_Home  Scooping  Total'
	li++
	@ li, 00 pSay '___________________________________________________________________________'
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
	cQuery2+= " AND ((C5.C5_NUM BETWEEN '"+ _cPedIni +"' AND '"+_cPedFim+"')OR (C5.C5_NUM BETWEEN '"+_cPedIni+"' AND '"+_cPedFim+"')) "
	cQuery2+= " GROUP BY A1.A1_MUN, A1_EST "
	cQuery2+= " ORDER BY  A1.A1_MUN "
	PEDIDOS = U_Qry2Array(cQuery2)

	_total := 0
	//VARIAVEIS DOS TOTAIS RODAPE 
	nImpulseTot	:=0
	n_Take		:=0
	nTotGer		:=0
	nScooping	:=0
	nPed			:=0

	For i:=1 to len(PEDIDOS)
		If li>55
			li := 2
			@ li, 000 PSAY Replicate("*",80)
			FWrite(_nHandle, Replicate("*",80)+Chr(13)+Chr(10))
			li := li + 1
			FWrite(_nHandle, ""+Chr(13)+Chr(10))
			@ li, 000 PSAY "* PEDIDO  C L I E N T E"+Space(56)+"*"
			FWrite(_nHandle, "* PEDIDO  C L I E N T E"+Space(56)+"*"+Chr(13)+Chr(10))
			li := li + 1
			FWrite(_nHandle, ""+Space(56)+"*"+Chr(13)+Chr(10))
			@ li, 000 PSAY Replicate("*",80)
			FWrite(_nHandle, Replicate("*",80)+Chr(13)+Chr(10))
			li := li + 1
			FWrite(_nHandle, ""+Chr(13)+Chr(10))
			@ li, 002 PSAY "R O T A :  " + _cVendedor
			FWrite(_nHandle, "R O T A :  " + _cVendedor+Chr(13)+Chr(10))
			li := li + 2
		Endif

		@ li,00 pSay AllTrim(PEDIDOS[i,1]) + ' - ' +AllTrim(PEDIDOS[i,2])                                               	
		@ li,30 pSay PEDIDOS[i,3]

		nPed:= nPed + PEDIDOS[i,3]    

		_nTotal := 0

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
		cQuery3 += " AND ((C5.C5_NUM BETWEEN '"+ _cPedIni +"' AND '"+_cPedFim+"')OR (C5.C5_NUM BETWEEN '"+_cPedIni+"' AND '"+_cPedFim+"')) "
		cQuery3 += "GROUP BY A1.A1_MUN, A1_EST "

		DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery3),"TMP5",.f.,.f.)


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
		cQuery4 += " AND ((C5.C5_NUM BETWEEN '"+ _cPedIni +"' AND '"+_cPedFim+"')OR (C5.C5_NUM BETWEEN '"+_cPedIni+"' AND '"+_cPedFim+"')) "
		cQuery4 += "GROUP BY A1.A1_MUN, A1_EST "

		DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery4),"TMP6",.f.,.f.)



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
		cQuery5 += " AND ((C5.C5_NUM BETWEEN '"+ _cPedIni +"' AND '"+_cPedFim+"')OR (C5.C5_NUM BETWEEN '"+_cPedIni+"' AND '"+_cPedFim+"')) "
		cQuery5 += "GROUP BY A1.A1_MUN, A1_EST "

		DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery5),"TMP7",.f.,.f.)
		nTMP5:=0
		nTMP6:=0
		nTMP7:=0
		IF TMP5->C6_QTDVEN > 0
			nTMP5:=TMP5->C6_QTDVEN
		ELSE
			nTMP5:= 0
		endif
		nImpulseTot:= nImpulseTot+TMP5->C6_QTDVEN
		_nTotal += TMP5->C6_QTDVEN 

		IF TMP6->C6_QTDVEN > 0
			nTMP6:=TMP6->C6_QTDVEN
		ELSE
			nTMP6:=0
		endif
		n_Take:= n_Take+TMP6->C6_QTDVEN
		_nTotal += TMP6->C6_QTDVEN


		IF TMP7->C6_QTDVEN > 0
			nTMP7:=TMP7->C6_QTDVEN
		ELSE
			nTMP7:=0
		endif

		nScooping := nScooping+TMP7->C6_QTDVEN
		_nTotal += TMP7->C6_QTDVEN

		if _nTotal <= 0
			_nTotal := 1
		endif


		@ li,40 pSay _nTotal
		@ li,50 pSay nTMP5
		@ li,60 pSay nTMP6
		@ li,70 pSay nTMP7

		nTotGer := nTotGer+_nTotal

		dbselectarea("TMP5")
		dbclosearea()
		dbselectarea("TMP6")
		dbclosearea()
		dbselectarea("TMP7")
		dbclosearea()

		_total += _nTotal

		li++	
	Next


	@ li++
	@ li, 00 pSay '__________________________________________________________________________'
	li++ 

	// TOTAIS GERAIS
	@ li, 00 pSay 'TOTAIS:'
	@ li, 30 psay nPed  
	@ li, 40 pSay nTotGer 
	@ li, 50 pSay nImpulseTot
	@ li, 60 pSay n_Take
	@ li, 70 pSay nScooping

	//20140113 - Fim Inclusão de subtotais por cidade******************************************************************	
	////////////////////////////////////////

	li:=60
	//20131219 @ 00,00 psay "."
	//20131219 FWrite(_nHandle,  ""+Chr(13)+Chr(10))
*/

	FClose(_nHandle)

	//eject
	Set Device To Screen

	If aReturn[5]==1
		Set Printer TO
		dbcommitAll()
		ourspool(wnrel)
	Endif

	MS_FLUSH()

Return

Static Function ValidPerg()
	local _aArea  := GetArea ()
	local _aRegs  := {}
	local _aHelps := {}
	local _i      := 0
	local _j      := 0

	_aRegs = {}
	//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3   PYME   GRPSXG   HELP   PICTURE
	AADD(_aRegs,{cPerg, "01", "Data:					", "",    "",    "mv_ch1", "D", 08, 0,  0,     "G", "",           "mv_par01", "",                "",                 "",                 "",   "",   "",                "",                	"",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   ""   ,   "S",   "",	   "",    ""            })		
	AADD(_aRegs,{cPerg, "02", "Rota:					", "",    "",    "mv_ch2", "C", 03, 0,  0,     "G", "",           "mv_par02", "",                "",                 "",                 "",   "",   "",                "",                	"",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",      "S",   "",	   "",    ""            })

	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelps = {}
	//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	//AADD (_aHelps, {"01", {"                                        ", "                                        ", "                                        "}})

	DbSelectArea ("SX1")
	DbSetOrder (1)
	For _i := 1 to Len (_aRegs)
		If ! DbSeek (cPerg + _aRegs [_i, 2])
			RecLock("SX1", .T.)
		Else
			RecLock("SX1", .F.)
		Endif
		For _j := 1 to FCount ()
			// Campos CNT nao sao gravados para preservar conteudo anterior.
			If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
				FieldPut(_j, _aRegs [_i, _j])
			Endif
		Next
		MsUnlock()
	Next

	// Deleta do SX1 as perguntas que nao constam em _aRegs
	DbSeek (cPerg, .T.)
	do while ! eof () .and. x1_grupo == cPerg
		if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
			reclock("SX1", .F.)
			dbdelete()
			msunlock()
		endif
		dbskip()
	enddo

	// Gera helps das perguntas
	For _i := 1 to Len (_aHelps)
		PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
	Next

	Restarea(_aArea)

Return