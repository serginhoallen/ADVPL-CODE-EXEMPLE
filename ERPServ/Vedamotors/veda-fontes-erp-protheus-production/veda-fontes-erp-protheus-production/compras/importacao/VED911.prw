#include "rwmake.ch"
#include "topconn.ch"

User Function VED911

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VED911   ³ Autor ³                       ³ Data ³ 21/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Aglutina itens em SC1 conforme selecao dos parametros      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Private aCabec  := {}
Private aItens  := {}
Private aCabPV  := {}
Private aItemPV := {}
Private aIPV 	:= {}
Private	aItem   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if !pergunte("AGLSC1",.T.)
	return
endif

cQry := ""
cQry += "SELECT C1_NUM, C1_PRODUTO, C1_DATPRF, C1_UM, C1_FORNECE, C1_LOJA ,"
cQry += "COUNT(*) AS TOT FROM SC1010 WHERE D_E_L_E_T_ = ' ' AND C1_FILIAL = '" + xFilial("SC1")+"' "
cQry += "AND C1_NUM BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
cQry += "AND C1_FORNECE BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' "
cQry += "AND C1_PRODUTO BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' "
cQry += "AND C1_DATPRF BETWEEN '" + Dtos(MV_PAR07) + "' AND '" + Dtos(MV_PAR08) + "' "
cQry += "AND C1_QUANT > C1_QUJE "
cQry += "GROUP BY C1_NUM, C1_PRODUTO, C1_DATPRF, C1_UM, C1_FORNECE, C1_LOJA "
if Select("QRY") <> 0
	dbSelectArea("QRY")
	dbCloseArea("QRY")
Endif
TCQUERY cQry NEW ALIAS "QRY"
if Alltrim(Str(QRY->TOT)) = "0"
	MsgBox("Nao existem solicitacoes de compras para serem agrupadas com os parametros selecionados.","SC1","INFO")
	Return
else
	nTotReg := QRY->TOT
end
DbCloseArea("QRY")

Processa({|| AglSc1() },"Aglutinando Solicitacoes de Compras...")

Return

Static Function AglSc1
**********************
Local i,j
Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.

ProcRegua(nTotReg)

cQry := ""
cQry += "SELECT C1_NUM, C1_PRODUTO, B1_GRUPO, B1_ANUENTE, C1_DATPRF, C1_UM, C1_FORNECE, C1_LOJA , C1_QUANT, C1_QUJE,C1_ITEM "
cQry += "FROM SC1010, SB1010 WHERE SC1010.D_E_L_E_T_ = ' ' AND SB1010.D_E_L_E_T_  = ' ' "
cQry += "AND C1_FILIAL = '" + xFilial("SC1")+"' " 
//// cQry += "AND SC1010.C1_PRODUTO = SB1010.B1_COD AND SC1010.C1_FILIAL = SB1010.B1_FILIAL "    /// Correção Fabricio 21/11/2017
cQry += "AND SC1010.C1_PRODUTO = SB1010.B1_COD AND  B1_FILIAL = '" + xFilial("SB1")+"'"
cQry += "AND C1_NUM BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
cQry += "AND C1_FORNECE BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' "
cQry += "AND C1_PRODUTO BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' "
cQry += "AND C1_DATPRF BETWEEN '" + Dtos(MV_PAR07) + "' AND '" + Dtos(MV_PAR08) + "' "
cQry += "AND C1_QUANT > C1_QUJE "
cQry += "ORDER BY B1_GRUPO, B1_ANUENTE, C1_PRODUTO, C1_DATPRF, C1_UM, C1_FORNECE, C1_LOJA "
if Select("QRY") <> 0
	dbSelectArea("QRY")
	dbCloseArea("QRY")
Endif
TCQUERY cQry NEW ALIAS "QRY"

aSol   	:= {}

lP11    := .T.
lP12    := .T.
lP21    := .T.
lP22    := .T.
lP31    := .T.
lP32    := .T.
lPPC    := .T.                      

While !EOF()
	
	IncProc("Processando Produto: " + QRY->C1_PRODUTO + " - Grupo: " + QRY->B1_GRUPO)
	lAchou := .F.
	If mv_par09 == 2 // Caso gere pedido de compra direto não controla as importacoes.
		lPPC  := .F.
		if QRY->B1_GRUPO >= 'C.01' .AND. QRY->B1_GRUPO <= 'C.49'
			if QRY->B1_ANUENTE = "1"
				if lP11
					cNum := GetSXENum("SC1")
					ConfirmSX8("SC1")
					nit  := 1
					lP11  := .F.
				else
					nit  += 1
				endif
			else
				if lP12
					cNum := GetSXENum("SC1")
					ConfirmSX8("SC1")
					nit  := 1
					lP12  := .F.
				else
					nit  += 1
				endif
			endif
		endif
		if QRY->B1_GRUPO >= 'C.50' .AND. QRY->B1_GRUPO <= 'C.98'
			if QRY->B1_ANUENTE = "1"
				if lP21
					cNum := GetSXENum("SC1")
					ConfirmSX8("SC1")
					nit  := 1
					lP21  := .F.
				else
					nit  += 1
				endif
			else
				if lP22
					cNum := GetSXENum("SC1")
					ConfirmSX8("SC1")
					nit  := 1
					lP22  := .F.
				else
					nit  += 1
				endif
			endif
		endif
		if QRY->B1_GRUPO >= 'D.01' .AND. QRY->B1_GRUPO <= 'D.98'
			if QRY->B1_ANUENTE = "1"
				if lP31
					cNum := GetSXENum("SC1")
					ConfirmSX8("SC1")
					nit  := 1
					lP31  := .F.
				else
					nit  += 1
				endif
			else
				if lP32
					cNum := GetSXENum("SC1")
					ConfirmSX8("SC1")
					nit  := 1
					lP32  := .F.
				else
					nit  += 1
				endif
			endif
		endif
		For i:=1 to len(aSol)
			if QRY->C1_PRODUTO = aSol[i,4] .and. QRY->C1_UM = aSol[i,5] .and. QRY->C1_FORNECE = aSol[i,10] .and. QRY->C1_LOJA = aSol[i,11]
				aSol[i,6]  += (QRY->C1_QUANT - QRY->C1_QUJE)
				aSol[i,13] += QRY->C1_NUM
				lAchou := .T.
				Exit
			endif
		Next i
		
		if (QRY->B1_GRUPO >= 'C.01' .AND. QRY->B1_GRUPO <= 'C.49') .OR. (QRY->B1_GRUPO >= 'C.50' .AND. QRY->B1_GRUPO <= 'C.98');
			.OR. (QRY->B1_GRUPO >= 'D.01' .AND. QRY->B1_GRUPO <= 'D.98')
			if !lAchou
				DbSelectArea("SB1")
				DbSetOrder(1)
				DbSeek(xFilial("SB1")+QRY->C1_PRODUTO)
				AAdd(aSol,{xFilial("SC1"),cNum,strzero(nit,2),QRY->C1_PRODUTO,QRY->C1_UM,QRY->C1_QUANT-QRY->C1_QUJE,Stod(QRY->C1_DATPRF),SB1->B1_LOCPAD,dDataBase,QRY->C1_FORNECE,QRY->C1_LOJA,"AGLSC1",QRY->C1_NUM})
			endif
		endif
	Else
		if lPPC
			cNum := GetSXENum("SC7")
			ConfirmSX8("SC7")               
						
			nit  := 1
			lPPC  := .F.
		else
			nit  += 1
		endif
		
		For i:=1 to len(aSol)
			if QRY->C1_PRODUTO = aSol[i,4] .and. QRY->C1_UM = aSol[i,5] .and. QRY->C1_FORNECE = aSol[i,10] .and. QRY->C1_LOJA = aSol[i,11]
				aSol[i,6]  += (QRY->C1_QUANT - QRY->C1_QUJE)
				aSol[i,13] += QRY->C1_NUM
				lAchou := .T.
				Exit
			endif
		Next i
		
		if !lAchou
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial("SB1")+QRY->C1_PRODUTO)
			AAdd(aSol,{xFilial("SC1"),cNum,strzero(nit,4),QRY->C1_PRODUTO,QRY->C1_UM,QRY->C1_QUANT-QRY->C1_QUJE,Stod(QRY->C1_DATPRF),SB1->B1_LOCPAD,dDataBase,QRY->C1_FORNECE,QRY->C1_LOJA,"AGLSC1",QRY->C1_NUM})		
		endif
	EndIf
	
	DbSelectArea("QRY")
	DbSkip()
Enddo
DbCloseArea("QRY")    

If mv_par09 == 2 .and. cfilant == '01'
	For i:=1 to len(aSol)         
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+asol[i,4])
		
		If sb1->b1_qe > 0
			aSol[i,6] := round(aSol[i,6] / SB1->B1_QE,0)* sb1->B1_qe
		EndIf
	                         
		RecLock("SC1",.T.)
		SC1->C1_FILIAL  := aSol[i,1]
		SC1->C1_NUM     := aSol[i,2]
		SC1->C1_ITEM    := aSol[i,3]
		SC1->C1_PRODUTO := aSol[i,4]
		SC1->C1_UM      := aSol[i,5]
		SC1->C1_QUANT   := aSol[i,6]
		SC1->C1_DATPRF  := aSol[i,7]
		SC1->C1_LOCAL   := aSol[i,8]
		SC1->C1_EMISSAO := aSol[i,9]
		SC1->C1_FORNECE := aSol[i,10]
		SC1->C1_LOJA    := aSol[i,11]
		SC1->C1_ORIGEM  := aSol[i,12]
		SC1->C1_IMPORT  := "S"
		SC1->C1_COTACAO := "IMPORT"
		MsUnLock("SC1")
		IncProc("Finalizando Processo...")
		For j:=1  to len(aSol[i,13])
			cNumAnt := Substr(aSol[i,13],j,6)
			cQry := ""
			cQry += "UPDATE SC1010 "
			cQry += "SET C1_SCNOVA = '" + aSol[i,2] + "', C1_QUJE = C1_QUANT, C1_COTACAO = 'IMPORX' "
			cQry += "FROM SC1010 WHERE D_E_L_E_T_ = ' ' AND C1_FILIAL = '" + xFilial("SC1")+"' "
			cQry += "AND C1_NUM = '" + cNumAnt + "' AND C1_PRODUTO = '" + aSol[i,4] + "' "
			TCSQLEXEC(cQry)
			j += 5
		Next j
	Next i
	MsgBox("Aglutinacoes efetuadas com Sucesso.","SC1","INFO")
Else
	cITEM	:= "01"
	For i:=1 to len(aSol)
	
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+aSol[i,4])
		
		If sb1->b1_qe > 0
			aSol[i,6] := round(aSol[i,6] / SB1->B1_QE,0)* sb1->B1_qe
		EndIf

        If i == 1
			aadd(aCabec,{"C7_NUM"			,aSol[i,2]})
			aadd(aCabec,{"C7_TIPO"			,1})
			aadd(aCabec,{"C7_FORNECE"		,"R00013"})	
			aadd(aCabec,{"C7_LOJA"			,"01"})	
			aadd(aCabec,{"C7_EMISSAO"		,aSol[i,9]})	
			aadd(aCabec,{"C7_COND"			,"001"})	
			aadd(aCabec,{"C7_FILENT"		,"02"})	
			aadd(aCabec,{"C7_CONTATO" 		,"Adriano"})
			aadd(aCabec,{"C7_MOEDA"  		,1})	
			aadd(aCabec,{"C7_TXMOEDA"       ,1})	                    
			aadd(aCabec,{"C7_FRETE"   		,0})
			aadd(aCabec,{"C7_DESPESA" 		,0})
			aadd(aCabec,{"C7_SEGURO"  		,0})
			aadd(aCabec,{"C7_DESC1"   		,0})
			aadd(aCabec,{"C7_DESC2"   		,0})
			aadd(aCabec,{"C7_DESC3"   		,0})
			aadd(aCabec,{"C7_MSG"     		,""})
			aadd(aCabec,{"C7_REAJUST" 		,""})   
			cNumPedi	:= aSol[i,2]

			// Busca proximo numero do pedido de venda na Matriz.
			_cFilAnt := cFilAnt
			cFilAnt := "01"
			cNumPV := GetSXENum("SC5")
			ConfirmSX8("SC5")
			cFilAnt := _cFilAnt
			// Monta cab. dos pedidos de vendas para a Matriz
			aCabPV := {{"C5_NUM"    ,cNumPV      ,Nil},; // Numero do pedido
			{"C5_TIPO"   ,"N"         ,Nil},; // Tipo de pedido
			{"C5_CLIENTE","22111"    ,Nil},; // Codigo do cliente
  			{"C5_LOJAENT","02"        ,Nil},; // Loja para entrada
			{"C5_LOJACLI","02"        ,Nil},; // Loja do cliente
			{"C5_TRANSP" ,"000669"    ,Nil},; // Tipo de pedido
			{"C5_TIPOCLI","R"         ,Nil},; // Tipo de pedido
			{"C5_EMISSAO",dDatabase   ,Nil},; // Data de emissao
			{"C5_ENTREG" ,dDatabase+3 ,Nil},; // Data de emissao
			{"C5_CONDPAG","001"       ,Nil},; // Tipo de pedido
			{"C5_VEND1"  ,"000013"    ,Nil},; // Tipo de pedido
			{"C5_TIPLIB" ,"1"         ,Nil},; // Tipo de Liberacao
			{"C5_TABELA" ,"6  "         ,Nil},; // Tabela
			{"C5_MOEDA"  ,1           ,Nil}} // Moeda
		  //	{"C5_MENPAD"  ,"061"          ,Nil}} // Mensagem padrão
		EndIF

		aLinha := {}
		Aadd(aLinha,{"C7_ITEM"			,aSol[i,3]     	,Nil})	
		Aadd(aLinha,{"C7_PRODUTO"		,aSol[i,4]     	,Nil})	
		Aadd(aLinha,{"C7_QUANT" 		,aSol[i,6]  	,Nil})	
		Aadd(aLinha,{"C7_PRECO"			,SB1->B1_CUSTD	,Nil})	
		Aadd(aLinha,{"C7_DATPRF"    	,aSol[i,7]  	,Nil})	
		Aadd(aLinha,{"C7_TOTAL"    		,aSol[i,6]*SB1->B1_CUSTD  	,Nil})	
		Aadd(aLinha,{"C7_LOCAL"			,aSol[i,8]  	,Nil})	
		Aadd(aLinha,{"C7_DESCRI"		,SB1->B1_DESC  	,Nil})	
		Aadd(aLinha,{"C7_ORIGEM"		,aSol[i,12]    	,Nil})	
		Aadd(aLinha,{"C7_TES"	    	,"150"         	,Nil})	
		Aadd(aLinha,{"C7_CONAPRO"	   	,"L"         	,Nil})	
		aadd(aItens,aLinha)
		// Monta itens do pedido de venda para matriz
		//aadd (aIPV,{{"C6_NUM"    ,cNumPV            ,Nil},; // Numero do Pedido

		// teste rafael
		//aadd (aIPV,{{"C6_ITEM"   ,cITEM,Nil},; // Numero do Item no Pedido
		aadd (aIPV,{{"C6_ITEM"   ,SUBS(aSol[i,3],3,2),Nil},; // Numero do Item no Pedido
					{"C6_PRODUTO",aSol[i,4]         ,Nil},; // Codigo do Produto
					{"C6_UM"     ,SB1->B1_UM        ,Nil},; // Tipo de Entrada/Saida do Item
					{"C6_QTDVEN" ,aSol[i,6]         ,Nil},; // Quantidade Vendida
					{"C6_PRCVEN" ,SB1->B1_CUSTD     ,Nil},; // Preco Unitario Liquido
					{"C6_ENTREG" ,dDatabase+3       ,Nil},; // Data da Entrega
					{"C6_TES"    ,"550"             ,Nil},; // Tipo de Entrada/Saida do Item
					{"C6_LOCAL"  ,aSol[i,8]         ,Nil},; // Almoxarifado
					{"C6_CLI"    ,"22111"           ,Nil},; // Cliente
					{"C6_LOJA"   ,"02"              ,Nil},; // Loja do Cliente
					{"C6_COMIS1" ,0                 ,Nil},; // Comissao Vendedor
					{"C6_PEDCLI" ,aSol[i,2]         ,Nil},; // Comissao Vendedor
					{"C6_NUMSERI" ,aSol[i,3]         ,Nil},; // Comissao Vendedor
					{"C6_PRUNIT" ,SB1->B1_CUSTD     ,Nil}}) // Preco Unitario Liquido

		IncProc("Finalizando Processo Item : "+aSol[i,3])
         
	 	For j:=1  to len(aSol[i,13])
			cNumAnt := Substr(aSol[i,13],j,6)
			cQry := ""
			cQry += "UPDATE SC1010 "
			cQry += "SET C1_SCNOVA = '" + aSol[i,2] + "', C1_QUJE = C1_QUANT, C1_COTACAO = 'PEDIDO', C1_IMPORT = 'N' "
			cQry += "FROM SC1010 WHERE D_E_L_E_T_ = ' ' AND C1_FILIAL = '" + xFilial("SC1")+"' "
			cQry += "AND C1_NUM = '" + cNumAnt + "' AND C1_PRODUTO = '" + aSol[i,4] + "' "
			TCSQLEXEC(cQry)
			j += 5
		Next j 
		
		SOMA1(cITEM,2)
	Next i

	MsExecAuto({|v,x,y,z|Mata120(v,x,y,z)},1,aCabec,aItens,3)		         
	If lMsErroAuto
		MostraErro()
		DisarmTransaction()
		Break
	Endif	

	cQry := ""
	cQry += "UPDATE SC7010 "
	cQry += "SET C7_CONAPRO = 'L' "
	cQry += "FROM SC7010 WHERE D_E_L_E_T_ = ' ' AND C7_FILIAL = '" + xFilial("SC7")+"' "
	cQry += "AND C7_NUM = '" + cNumPedi + "'
	TCSQLEXEC(cQry)               
	
    // Grava pedido de venda Matriz
	lMsHelpAuto := .T.
	lMsErroAuto := .F.

	_cFilAnt := cFilAnt
  	cFilant	:= "01"				
	MSExecAuto({|x,y,z|Mata410(x,y,z)},aCabPv,aIPV,3) 
	cFilAnt := _cFilAnt

	If lMsErroAuto
		MostraErro()
		DisarmTransaction()
		Break
	Endif
EndIf

Return