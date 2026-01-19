#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

User Function VED910

Local i
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED910 บ Autor ณ 						 บ Data ณ  02/04/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Agrupar todas as valida็๕es existentes para o item do      บฑฑ
ฑฑบ          ณ pedido em um unico rdmake                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Faturamento                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
aArea := GetArea()
_NomePrg 	:= funname()
bErro := .F.
cRet := ""

// Retorno valido
if _NomePrg == "MATA410" .OR. _NomePrg = "VED911"
	cRet := M->C6_PRODUTO
elseIF _NomePrg == "MATA415"
	cRet := M->CK_PRODUTO
elseIf !_NomePrg == "RPC"
	cRet := M->UB_PRODUTO
EndIf

// Valida็ใo VED123
if !Empty(cRet)
	DbSelectArea("SB1")
	DbSetOrder(1)
	if DbSeek(xFilial("SB1")+cRet)
		if SB1->B1_LN == "B"
			MsgBox("ATENวรO. Produto BLOQUEADO. Falar com P&D.","VEDAMOTORS","INFO")
			bErro := .T.
		endif
	endif
endif

// Valida็ใo VED905
If !Empty(cRet) .And. !bErro
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+cRet,.T.)
	if SB1->B1_TIPO = "PX" .AND. EMPTY(SB1->B1_ALTER)
		MsgBox("Produto " + alltrim(SB1->B1_COD) +" foi Extinto. --> Nao pode ser utilizado <--","AP6","INFO")
		bErro := .T.
	else
		if SB1->B1_TIPO = "PX" .AND. !EMPTY(SB1->B1_ALTER)
			MsgBox("O Produto " + alltrim(SB1->B1_COD) +" foi Extinto, e possui um produto alternativo --> " + alltrim(SB1->B1_ALTER) + " <-- que sera utilizado agora.","AP6","INFO")
			cRet := SB1->B1_ALTER
			bErro := .F.
		else
			if SB1->B1_ALTER <> " "
				MsgBox("O Produto " + alltrim(SB1->B1_COD) +" possui um produto alternativo --> " + alltrim(SB1->B1_ALTER) + " <-- que sera utilizado agora.","AP6","INFO")
				cRet := SB1->B1_ALTER
				bErro := .F.
			endif
		endif
	endif
EndIf

// Valida็ใo VED127
If !Empty(cRet) .And. !bErro
	if _NomePrg == "MATA410" .OR. _NomePrg == "VED911"
		nCont := 0
		nPProd	:= ASCAN(aHeader, {|x| ALLTRIM(x[2])=="C6_PRODUTO"})
		nPItem	:= ASCAN(aHeader, {|x| ALLTRIM(x[2])=="C6_ITEM"})
		For i:=1 to len(aCols)
			if cRet == aCols[i,nPProd] .AND. aCols[N,nPItem] != aCols[i,nPItem]
				bErro := .T.
				Alert("Produto jแ incluํdo...")
				exit
			endif
		Next i
	elseIf _NomePrg == "MATA415"
		DbSelectArea("TMP1")
		regatu := Recno()
		nItem := TMP1->CK_ITEM
		DbGotop()
		While !EOF()
			if cRet == TMP1->CK_PRODUTO .AND. nItem != TMP1->CK_ITEM
				bErro := .T.
				Alert("Produto jแ incluํdo...")
				exit
			endif
			DbSelectArea("TMP1")
			DbSkip()
		Enddo
		DbGoto(regatu)
	Elseif _NomePrg != "RPC"
		nCont := 0
		nPProd	:= ASCAN(aHeader, {|x| ALLTRIM(x[2])=="UB_PRODUTO"})
		nPItem	:= ASCAN(aHeader, {|x| ALLTRIM(x[2])=="UB_ITEM"})
		For i:=1 to len(aCols)
			if cRet == aCols[i,nPProd] .AND. aCols[N,nPItem] != aCols[i,nPItem]
				bErro := .T.
				Alert("Produto jแ incluํdo...")
				exit
			endif
		Next i
	endif
EndIf

// Valida็ใo VED059Y
If !Empty(cRet) .And. !bErro
	if _NomePrg = "MATA415"
		
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1")+M->CJ_CLIENTE+M->CJ_LOJA)
		
		if SA1->A1_B2B == "1" .AND.  M->CJ_TABELA <> "60 "
			
			DbSelectArea("DA1")
			DbSetOrder(1)
			if DbSeek(xFilial("DA1")+"60 "+cRet)
				MsgBox("Produto esta na Promocao. Utilize a Tabela 60.","STOP")
				bErro := .T.
			endif
		else
			if SA1->A1_B2B == "2" .AND.  M->CJ_TABELA <> "61 "
				
				DbSelectArea("DA1")
				DbSetOrder(1)
				if DbSeek(xFilial("DA1")+"61 "+cRet)
					MsgBox("Produto esta na Promocao. Utilize a Tabela 61.","STOP")
					bErro := .T.
				endif
			endif
		endif
		
	elseif _NomePrg = "MATA410" .OR. _NomePrg = "VED911" .OR. _NomePrg = "MATA416"
		
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1")+M->C5_CLIENTE+M->C5_LOJACLI)
		
		if SA1->A1_B2B == "1" .AND.  M->C5_TABELA <> "60 "
			
			DbSelectArea("DA1")
			DbSetOrder(1)
			if DbSeek(xFilial("DA1")+"60 "+cRet)
				MsgBox("Produto esta na Promocao. Utilize a Tabela 60.","STOP")
				bErro := .T.
			endif
		else
			if SA1->A1_B2B == "2" .AND.  M->C5_TABELA <> "61 "
				
				DbSelectArea("DA1")
				DbSetOrder(1)
				if DbSeek(xFilial("DA1")+"61 "+cRet)
					MsgBox("Produto esta na Promocao. Utilize a Tabela 61.","STOP")
					bErro := .T.
				endif
			endif
		endif
	ElseIf _NomePrg != "RPC"
		
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1")+M->UA_CLIENTE+M->UA_LOJA)
		
		if SA1->A1_B2B == "1" .AND.  M->UA_TABELA <> "60 "
			
			DbSelectArea("DA1")
			DbSetOrder(1)
			if DbSeek(xFilial("DA1")+"60 "+cRet)
				MsgBox("Produto esta na Promocao. Utilize a Tabela 60.","STOP")
				bErro := .T.
			endif
		else
			if SA1->A1_B2B == "2" .AND.  M->UA_TABELA <> "61 "
				
				DbSelectArea("DA1")
				DbSetOrder(1)
				if DbSeek(xFilial("DA1")+"61 "+cRet)
					MsgBox("Produto esta na Promocao. Utilize a Tabela 61.","STOP")
					bErro := .T.
				endif
			endif
		endif
		
	endif
EndIf

// Valida็ใo VED059X
If !Empty(cRet) .And. !bErro
	if _NomePrg = "MATA415"
		if M->CJ_TABELA == "111" .AND. M->CJ_DESC1 == 50.0
			DbSelectArea("DA1")
			DbSetOrder(1)
			if DbSeek(xFilial("DA1")+"3  "+cRet)
				MsgBox("Nao e possivel utilizar PRODUTO DE IMPORTACAO com DESCONTO 1 de 50%","ATENCAO","STOP")
				bErro := .F.
			endif
		else
			cQry := ""
			cQry += "SELECT COUNT(*) AS QTD FROM "+RetSqlName("DA1")+" WHERE D_E_L_E_T_ <> '*' "
			cQry += "AND DA1_FILIAL = '" + xFilial("DA1")+ "' AND DA1_CODTAB = '" + M->CJ_TABELA + "' AND DA1_CODPRO = '" + cRet + "' "
			cQry += "AND DA1_MOEDA = '" + str(M->CJ_MOEDA) + "' "
			
			If Select("QRY") <> 0
				dbSelectArea("QRY")
				dbCloseArea("QRY")
			Endif
			TCQUERY cQry NEW ALIAS "QRY"
			
			DbSelectArea("QRY")
			
			if QRY->QTD == 0
				MsgBox("Produto nใo cadastrado na TABELA com esta MOEDA.","ATENCAO","STOP")
				bErro := .T.
			endif
			
		endif
	elseif (_NomePrg = "MATA410" .OR. _NomePrg = "VED911" )
		if M->C5_TABELA == "111" .AND. M->C5_DESC1 == 50.0
			DbSelectArea("DA1")
			DbSetOrder(1)
			if DbSeek(xFilial("DA1")+"3  "+cRet)
				MsgBox("Nao e possivel utilizar PRODUTO DE IMPORTACAO com DESCONTO 1 de 50%","ATENCAO","STOP")
				bErro := .T.
			endif
		else
			cQry := ""
			cQry += "SELECT COUNT(*) AS QTD FROM "+RetSqlName("DA1")+" WHERE D_E_L_E_T_ <> '*' "
			cQry += "AND DA1_FILIAL = '" + xFilial("DA1")+ "' AND DA1_CODTAB = '" + M->C5_TABELA + "' AND DA1_CODPRO = '" + cRet + "' "
			cQry += "AND DA1_MOEDA = '" + str(M->C5_MOEDA) + "' "
			
			If Select("QRY") <> 0
				dbSelectArea("QRY")
				dbCloseArea("QRY")
			Endif
			TCQUERY cQry NEW ALIAS "QRY"
			
			DbSelectArea("QRY")
			
			if QRY->QTD == 0
				MsgBox("Produto nใo cadastrado na TABELA com esta MOEDA.","ATENCAO","STOP")
				bErro := .T.
			endif
		endif
	elseif _NomePrg != "RPC".and.!isBlind()
		if M->UA_TABELA == "111" .AND. M->UA_DESC1 == 50.0
			DbSelectArea("DA1")
			DbSetOrder(1)
			if DbSeek(xFilial("DA1")+"3  "+cRet)
				MsgBox("Nao e possivel utilizar PRODUTO DE IMPORTACAO com DESCONTO 1 de 50%","ATENCAO","STOP")
				bErro := .T.
			endif
		else
			cQry := ""
			cQry += "SELECT COUNT(*) AS QTD FROM "+RetSqlName("DA1")+" WHERE D_E_L_E_T_ <> '*' "
			cQry += "AND DA1_FILIAL = '" + xFilial("DA1")+ "' AND DA1_CODTAB = '" + M->UA_TABELA + "' AND DA1_CODPRO = '" + cRet + "' "
			cQry += "AND DA1_MOEDA = '" + str(M->UA_MOEDA) + "' "
			
			If Select("QRY") <> 0
				dbSelectArea("QRY")
				dbCloseArea("QRY")
			Endif
			TCQUERY cQry NEW ALIAS "QRY"
			
			DbSelectArea("QRY")
			
			if QRY->QTD == 0
				MsgBox("Produto nใo cadastrado na TABELA com esta MOEDA.","ATENCAO","STOP")
				bErro := .T.
			endif
		endif
	endif
EndIf

// Valida็ใo VED059F
If !Empty(cRet) .And. !bErro
	if _NomePrg = "MATA415"
		DbSelectArea("DA1")
		DbSetOrder(1)
		if DbSeek(xFilial("DA1")+M->CJ_TABELA+cRet)
			if DA1->DA1_MOEDA <> M->CJ_MOEDA
				MsgBox("A Moeda utilizado no Orcamento e diferente da Tabela Preco.","ATENCAO","STOP")
				bErro := .T.
			endif
		else
			MsgBox("Produto nao Encontrado na Tabela de Preco utilizada.","ATENCAO","STOP")
			bErro := .T.
		endif
	elseif _NomePrg = "MATA410" .OR. _NomePrg = "VED911"
		DbSelectArea("DA1")
		DbSetOrder(1)
		if DbSeek(xFilial("DA1")+M->C5_TABELA+cRet)
			if DA1->DA1_MOEDA <> M->C5_MOEDA
				MsgBox("A Moeda utilizado no Pedido e diferente da Tabela Preco.","ATENCAO","STOP")
				bErro := .T.
			endif
		else
			MsgBox("Produto nao Encontrado na Tabela de Preco utilizada.","ATENCAO","STOP")
			bErro := .T.
		endif
	elseif _NomePrg != "RPC"
		DbSelectArea("DA1")
		DbSetOrder(1)
		if DbSeek(xFilial("DA1")+M->UA_TABELA+cRet)
			if DA1->DA1_MOEDA <> M->UA_MOEDA
				MsgBox("A Moeda utilizado no Pedido e diferente da Tabela Preco.","ATENCAO","STOP")
				bErro := .T.
			endif
		else
			MsgBox("Produto nao Encontrado na Tabela de Preco utilizada.","ATENCAO","STOP")
			bErro := .T.
		endif
	endif
EndIf

If bErro
	cRet := ""
EndIf

// Retorno valido
if _NomePrg == "MATA410" .OR. _NomePrg = "VED911"
	M->C6_PRODUTO := cRet
elseIF _NomePrg == "MATA415"
	M->CK_PRODUTO := cRet
elseIf !_NomePrg == "RPC"
	M->UB_PRODUTO := cRet
EndIf


RestArea(aArea)

Return(cRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED910    บAutor  ณFabricio            บ Data ณ  06/08/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se o gatilho deve ser executado                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED910V()
***********************
Local lRet:=.T.
Local aRotinas:={}
Local i

If IsInCallStack("MA410BOM")  ///   Explosใo da estrutura no pedido de venda
	lRet:=.F.
ElseIf FUNNAME() = "RPC".or.L410AUTO  /// Rotina automแtica ou chamada via JOB
	lRet:=.F.
Endif

Return lRet

