#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDTRAFL  บAutor  ณFabricio Cargnin    บ Data ณ  12/06/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa a transfer๊ncia entre filiais de todos os produtos บฑฑ
ฑฑบ          ณcom saldo disponํvel conforme parโmetros informados pelo    บฑฑ
ฑฑบ          ณusuแrio (conforme parโmetros da MTA310)                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function VEDTRAFL()
************************

If Pergunte("MTA310",.T.)
	
	Pergunte("MT460A",.T.)
	
	Pergunte("MTA310",.F.)
	
	If Aviso("Transferencia GERAL", "Confirma a transfer๊ncia GERAL de todos os produtos da filial 03 para filial 01 conforme parโmetros informados?",{"Sim","Nao"})==1
		Processa({|| fProcessa() },"Processando Transferencias...")
	Endif
	
Endif

Static Function fProcessa()
***************************

Local aParam310		:={}
Local aDadosTransf	:={}
Local aSeries		:={}
Local aNotasTransf	:={}
Local nItensNF		:=100
Local ni,i
///Local nItensNF		:=GetMV("MV_NUMITEN")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para parametros                               ณ
//ณ mv_par01        // De  Produto                                     ณ
//ณ mv_par02        // Ate Produto                                     ณ
//ณ mv_par03        // De  filial                                      ณ
//ณ mv_par04        // Ate filial                                      ณ
//ณ mv_par05        // De  Armazem                                     ณ
//ณ mv_par06        // Ate Armazem                                     ณ
//ณ mv_par07        // De  Tipo                                        ณ
//ณ mv_par08        // Ate Tipo                                        ณ
//ณ mv_par09        // De  Grupo                                       ณ
//ณ mv_par10        // Ate Grupo                                       ณ
//ณ mv_par11        // Filtra Categorias  1 Sim  2 Nao                 ณ
//ณ mv_par12        // Quebra informacoes 1 Por produto 2 Por Armazem  ณ
//ณ mv_par13        // Codigo da TES utilizada nas NFs de saida        ณ
//ณ mv_par14        // Indica como deve gerar o documento              ณ
//ณ mv_par15        // Codigo da TES utilizada nas NFs de entrada      ณ
//ณ mv_par16        // Codigo da condicao de pagamento                 ณ
//ณ mv_par17        // Sugere preco 1 Tab 2 Custo STD 3 Ult Pr 4 CM    ณ
//ณ mv_par18        // Dados origem - somente filial corrente / todas  ณ
//ณ mv_par19        // Utilizar Saldo de Terceiros ? 1=Sim / 2 = Nao   ณ
//ณ mv_par21        // Descricao de Produtos?                          ณ
//ณ mv_par22        // TP Oper. Saida?                                 ณ
//ณ mv_par23        // TP Oper. Entrada?                               ณ
//ณ mv_par24        // Informa produtos manualmente?                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

/*
While !A310VldOp()
Pergunte("MTA310",.T.)
Enddo
*/
For ni := 1 to 30
	AADD(aParam310, &("mv_par"+StrZero(ni,2)))
Next ni


cQueryA:=" SELECT COUNT(*) ITENS "

cQueryW:=" FROM "+RetSqlTab("SB2")
cQueryW+=" WHERE "+RetSqlFil("SB2")+" AND B2_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' AND B2_LOCAL BETWEEN '"+mv_par05+"' AND  '"+mv_par06+"' AND (B2_QATU-B2_RESERVA)>1 AND B2_COD NOT LIKE 'MOD%' AND "+RetSqlDel("SB2")

If Select("TMP2T") <> 0
	TMP2T->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQueryA+cQueryW),"TMP2T",.T.,.F.)

If TMP2T->ITENS>0
	nItens:=TMP2T->ITENS
	
	ProcRegua(nItens)
	
	cQueryA:=" SELECT B2_COD, B2_LOCAL, (B2_QATU-B2_RESERVA) AS SALDO "
	
	If Select("TMP2T") <> 0
		TMP2T->(dbCloseArea())
	End
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQueryA+cQueryW),"TMP2T",.T.,.F.)
	
	
	// Array com dados para transferencia
	// [01] Filial  origem
	// [02] Produto origem
	// [03] Armazem origem
	// [04] Quantidade origem
	// [05] Quantidade origem 2a UM
	// [06] Filial  destino
	// [07] Armazem destino
	// [08] Cliente na Origem
	// [09] Loja na Origem
	// [10] Fornecedor no destino    /// 000487
	// [11] Loja no destino
	// [12] Documento na origem
	// [13] Serie do documento na origem
	// [14] Identificados Poder 3
	// [15] Cliente/Fornecedor Poder 3
	// [16] Loja Poder 3
	// [17] Lote Origem
	// [18] Sub-Lote Origem
	// [19] Data de Validade
	// [20] Endere็o
	// [21] Numero de Serie
	// [22] Numero Sequencial do CQ
	// [23] TES Saida
	// [24] TES Entrada
	// [25] preco saida
	// [26] qtd destino
	
	
	While TMP2T->(!Eof())
		ni:=1
		Pergunte("MTA310",.F.)
		
		aDadosTransf:={}
		aSeries		:={}
		aNotasTransf:={}
		aLibBloqueio:={}
		SB1->(DBSetOrder(1))
		While ni<=nItensNF.and.TMP2T->(!Eof())
			///			aadd(aDadosTransf,{	"03",TMP2T->B2_COD,TMP2T->B2_LOCAL,TMP2T->SALDO,0,"01",TMP2T->B2_LOCAL,	"22111 ","01","000487","01","","","","","","","",CTOD(""),"","" ,"",mv_par13,mv_par15,0,TMP2T->SALDO} )

			SB1->(DBSeek(xFilial("SB1")+TMP2T->B2_COD))

			If SB1->B1_MSBLQL=="1"
				aadd(aLibBloqueio,SB1->(Recno()))
				Reclock("SB1",.f.)
				SB1->B1_MSBLQL:=" "
				SB1->(MSUnlock())
			Endif


			aadd(aDadosTransf,{	"03",TMP2T->B2_COD,TMP2T->B2_LOCAL,TMP2T->SALDO,0,"01",SB1->B1_LOCPAD,"22111 ","01","000487","03","","","","","","","",CTOD(""),"","" ,"",mv_par13,mv_par15,0,TMP2T->SALDO} )
			
			TMP2T->(DBSkip())
			aadd(aSeries,{cFilAnt,"1  ",""})
			ni++
			
			IncProc("Processando Produto.: " + TMP2T->B2_COD )
		End
		
		Private lAutoErrNoFile 	:= .T.     
				
		If len(aDadosTransf)>0
			IncProc("Processando Nota Fiscal....")
			A310Proc(aDadosTransf,aParam310,aSeries,aNotasTransf)
		Endif


		For i:=1 to len(aLibBloqueio)
			SB1->(DBGoto(aLibBloqueio[i]))
			Reclock("SB1",.f.)
			SB1->B1_MSBLQL:="1"
			SB1->(MSUnlock())
		Next i

		cErro := ""

		aErro := GetAutoGRLog()
		For i := 1 To Len(aErro)
			cErro += aErro[i] + Chr(13)+Chr(10)
		Next i

		If !Empty(cErro)		
			ALERT(CERRO)
			Return
		Endif	

	End
	
Endif



Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDTRAFL  บAutor  ณFabricio Cargnin    บ Data ณ  12/06/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processa a transfer๊ncia entre Filiais dos produtos infor- บฑฑ
ฑฑบ          ณ mados pelo usuแrio                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function VEDTRAF2()
************************
Local cPerg:="VEDTRAF2"
Local aItens
Private cVDFOrigem, cVDFDest, cVDLocOri, lLocPad
fAjustSX1(cPerg)

If Pergunte(cPerg,.T.)
	
	cVDFOrigem	:=mv_par01
	cVDFDest	:=mv_par02
	cVDLocOri	:=mv_par03
	lLocPad     :=mv_par04==2
	Pergunte("MTA310",.T.)
	
	Pergunte("MT460A",.T.)
	
	Pergunte("MTA310",.F.)
	
	aItens:=fSelItens()
	
	If len(aItens)>0
		Processa({|| fProces2(aItens) },"Processando Transferencias...")
	Endif
	
Endif

Static Function fProces2(aItens)
********************************

Local aParam310		:={}
Local aDadosTransf	:={}
Local aSeries		:={}
Local aNotasTransf	:={}
Local nItensNF		:=200
Local ni
///Local nItensNF		:=GetMV("MV_NUMITEN")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para parametros                               ณ
//ณ mv_par01        // De  Produto                                     ณ
//ณ mv_par02        // Ate Produto                                     ณ
//ณ mv_par03        // De  filial                                      ณ
//ณ mv_par04        // Ate filial                                      ณ
//ณ mv_par05        // De  Armazem                                     ณ
//ณ mv_par06        // Ate Armazem                                     ณ
//ณ mv_par07        // De  Tipo                                        ณ
//ณ mv_par08        // Ate Tipo                                        ณ
//ณ mv_par09        // De  Grupo                                       ณ
//ณ mv_par10        // Ate Grupo                                       ณ
//ณ mv_par11        // Filtra Categorias  1 Sim  2 Nao                 ณ
//ณ mv_par12        // Quebra informacoes 1 Por produto 2 Por Armazem  ณ
//ณ mv_par13        // Codigo da TES utilizada nas NFs de saida        ณ
//ณ mv_par14        // Indica como deve gerar o documento              ณ
//ณ mv_par15        // Codigo da TES utilizada nas NFs de entrada      ณ
//ณ mv_par16        // Codigo da condicao de pagamento                 ณ
//ณ mv_par17        // Sugere preco 1 Tab 2 Custo STD 3 Ult Pr 4 CM    ณ
//ณ mv_par18        // Dados origem - somente filial corrente / todas  ณ
//ณ mv_par19        // Utilizar Saldo de Terceiros ? 1=Sim / 2 = Nao   ณ
//ณ mv_par21        // Descricao de Produtos?                          ณ
//ณ mv_par22        // TP Oper. Saida?                                 ณ
//ณ mv_par23        // TP Oper. Entrada?                               ณ
//ณ mv_par24        // Informa produtos manualmente?                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

/*
While !A310VldOp()
Pergunte("MTA310",.T.)
Enddo
*/
For ni := 1 to 30
	AADD(aParam310, &("mv_par"+StrZero(ni,2)))
Next ni


// Array com dados para transferencia
// [01] Filial  origem
// [02] Produto origem
// [03] Armazem origem
// [04] Quantidade origem
// [05] Quantidade origem 2a UM
// [06] Filial  destino
// [07] Armazem destino
// [08] Cliente na Origem
// [09] Loja na Origem
// [10] Fornecedor no destino    /// 000487
// [11] Loja no destino
// [12] Documento na origem
// [13] Serie do documento na origem
// [14] Identificados Poder 3
// [15] Cliente/Fornecedor Poder 3
// [16] Loja Poder 3
// [17] Lote Origem
// [18] Sub-Lote Origem
// [19] Data de Validade
// [20] Endere็o
// [21] Numero de Serie
// [22] Numero Sequencial do CQ
// [23] TES Saida
// [24] TES Entrada
// [25] preco saida
// [26] qtd destino

ProcRegua(len(aItens))


ni:=1
Pergunte("MTA310",.F.)

aDadosTransf:={}
aSeries		:={}
aNotasTransf:={}

SB1->(DbSetOrder(1))

While ni<=len(aItens)
	SB1->(DBSeek(xFilial("SB1")+aItens[ni][1]))
	
	aadd(aDadosTransf,{	cVDFOrigem,aItens[ni][1],If(lLocPad,SB1->B1_LOCPAD,cVDLocOri),aItens[ni][2],0,cVDFDest,SB1->B1_LOCPAD,	"22111 ",cVDFDest,"000487",cVDFOrigem,"","","","","","","",CTOD(""),"","" ,"",mv_par13,mv_par15,0,aItens[ni][2]} )
	aadd(aSeries,{cFilAnt,"1  ",""})
	
	IncProc("Processando Produto.: " + aItens[ni][1] )
	ni++
	
End


If len(aDadosTransf)>0
	IncProc("Processando Nota Fiscal....")
	A310Proc(aDadosTransf,aParam310,aSeries,aNotasTransf)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDTRAFL  บAutor  ณMicrosiga           บ Data ณ  12/06/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria็ใo das perguntas                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAjustSX1(cPerg)
********************************

Local aArea := GetArea()

U_XPutSx1(cPerg,"01","Filial Origem"			,"","","mv_ch1","C",2,0,1,"G","",""	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a filial origem"},{""},{""})
U_XPutSx1(cPerg,"02","Filial Destino"			,"","","mv_ch2","C",2,0,1,"G","",""	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a filial destino"},{""},{""})
U_XPutSx1(cPerg,"03","Local Origem"				,"","","mv_ch3","C",2,0,1,"G","",""	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o local"},{""},{""})
u_XPutSx1(cPerg,"04","Origem Arm.Padrใo"		,"","","mv_ch4","N",1,0,1,"C","",""	,"","","mv_par04","Nao","","","","Sim","","","","","","","","","","","",{"Define se usa armaz้m padrใo na saida"},{""},{""})

RestArea(aArea)

Return



Static Function fSelItens()
***************************

Local aArea		:= getArea()
Local aAreaSB2	:= SB2->(getArea())
Local nSuperior := 05
Local nEsquerda := 05
Local nInferior := 200
Local nDireita  := 485
Local aItens    := {}
Local i         := 0
Local nScan     := 0
Local aAreaD2   := SD2->(GetArea())


Private oDlg
Private cEstDest	:= "SC"
Private oGetProd
Private aHeader 	:= {}
Private aAlter 	:= {}
Private aCols   	:= {}
Private cTes		:= "550" //Tes Informada no parametro
///Private cLocal		:= aItens[1][3][2] //Local Informado no parametro
//Private cProd		:= aItens[1][2][2] //Produto Informado no primeiro item
///Private nQtdven	:= aItens[1][4][2] //Quantidade Informada no primeiro item
Private aRet		:= {}
Private cLocalPad	:=""
///	oDlg := msDialog():New(0,0,450,950/*460*/,"Produtos para Transferencia",,,.F.,,,,,oMainWnd,.T.,,,.F.)
DEFINE MsDialog oDlg From 0,0 To 450,950 Title "Produtos para Transferencia" Pixel Style DS_MODALFRAME
StrutDados()
oGetProd 	:= MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita  - 20,GD_INSERT+GD_UPDATE+GD_DELETE,"U_VDTRQVLD(.F.)","U_VDTRQVLD(.T.)",,aAlter,,,,,, oDlg,aHeader,aCols)
oBotao1 := TButton():New(205,200,"&Ok",oDlg,{|| MsgRun("Incluindo Produtos...",,{|| aRet := fProcProd()	,CLR_HRED})},30,10,,,,.T.)
oBotao2 := TButton():New(205,250,"&Cancelar",oDlg,{|| aRet := {},oDlg:end() },30,10,,,,.T.)
Activate msDialog oDlg Centered
RestARea(aArea)
RestArea(aAreaSB2)


Return aRet



Static function StrutDados()
****************************
Local cPerg:="VDM310ITEM"
Local cQuery:=""

aHeader := {}
aCols   := {}
aAlter := {}

Aadd(aHeader,{"Codigo" 		,"TRANSF_COD"			,X3PICTURE("B1_COD")		, TAMSX3("B1_COD")[1]	,TAMSX3("B1_COD")[2]	,"U_VDTRFILC()"	,"","C","SB1","","","","","",""})
Aadd(aHeader,{"Descri็ใo" 	,"TRANSF_DESC"			,X3PICTURE("B1_DESC")		, TAMSX3("B1_DESC")[1]	,TAMSX3("B1_DESC")[2]	,""					,"","C","SB1","","","","","",""})
Aadd(aHeader,{"U.M." 		,"TRANSF_UM"			,X3PICTURE("B1_UM")			, TAMSX3("B1_UM")[1]	,TAMSX3("B1_UM")[2]		,""					,"","C","SB1","","","","","",""})
Aadd(aHeader,{"Local" 		,"TRANSF_LOCAL"			,X3PICTURE("C6_LOCAL") 		, TAMSX3("C6_LOCAL")[1] ,TAMSX3("C6_LOCAL")[2]	,""					,"","C","","","",""})
Aadd(aHeader,{"Saldo" 		,"TRANSF_SAL"			,X3PICTURE("B2_QATU")		, TAMSX3("B2_QATU")[1]	,TAMSX3("B2_QATU")[2]	,""					,"","N","","","","","","",""})
Aadd(aHeader,{"Quant" 		,"TRANSF_QTDVEN"		,X3PICTURE("C6_QTDVEN")		, TAMSX3("C6_QTDVEN")[1],TAMSX3("C6_QTDVEN")[2]	,"U_M310Quant()"	,"","N","","","",""})
Aadd(aHeader,{"Custo" 		,"TRANSF_Custo"			,X3PICTURE("C6_PRCVEN")		, TAMSX3("C6_PRCVEN")[1],TAMSX3("C6_PRCVEN")[2]	,""					,"","N","","","",""})

aadd(aAlter,"TRANSF_COD")
aadd(aAlter,"TRANSF_LOCAL")
aadd(aAlter,"TRANSF_QTDVEN")
aadd(aAlter,"TRANSF_Custo")

///aDesUM := BusDesUM(cProd)

Aadd(aCols,{CriaVar("B1_COD",.F.) , CriaVar("B1_DESC",.F.), CriaVar("B1_UM",.F.), CriaVar("B1_LOCPAD",.F.) , 0, 0 , 0 ,.f.})


Return


Static Function fProcProd()
***************************
Local aLinha 	:= {}
Local aItens	:= {}
Local bRet		:= .T.
Local aSps		:= {}
Local i
If !U_VDTRQVLD(.T.)
	Return .F.
Endif

For i := 1 to len(oGetProd:aCols)
	If !oGetProd:aCols[i][8]
		If M310QVLTT(oGetProd:aCols[i][6])
			aadd(aItens,{oGetProd:aCols[i][1],oGetProd:aCols[i][6]})
		Else
			bRet := .F.
			aItens:={}
			Exit
		EndIf
	EndIf
Next i

If(bRet)
	oDlg:end()
EndIf

Return aItens



User Function VDTRFILC
**********************
Local cProd := &(readvar())
Local lRet:=.T.
Local c
SB1->(DBSetOrder(1))

If !Empty(cProd)
	If SB1->(DbSeek(xFilial("SB1")+cProd))
		For c:=1 to len(oGetProd:aCols)
			If oGetProd:aCols[c][1]==cProd .and. c<>oGetProd:NAT
				Alert("Produto jแ foi informado na linha "+str(c)+". Verifique o c๓digo digitado!")
				lRet:=.F.
			Endif
		Next c
		
		If Empty(cLocalPad)
			cLocalPad:=SB1->B1_LOCPAD
		Endif
		
		If lRet
			oGetProd:aCols[oGetProd:NAT][2] := SB1->B1_DESC
			oGetProd:aCols[oGetProd:NAT][3] := SB1->B1_UM
			oGetProd:aCols[oGetProd:NAT][4] := SB1->B1_LOCPAD
			oGetProd:aCols[oGetProd:NAT][7] := getCusto(cProd, oGetProd:aCols[oGetProd:NAT][4], "C")
			oGetProd:aCols[oGetProd:NAT][5] := getSaldo(cProd,If(lLocPad,SB1->B1_LOCPAD,cVDLocOri))
			lRet:=.T.
		Endif
	Else
		Alert("Produto nใo localizado. Verifique o c๓digo digitado!")
		lRet:=.F.
	EndIf
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM310ITENS บAutor  ณTotvs SC           บ Data ณ  08/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Pegando saldo atual do produto.                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function getSaldo(cProd,cLocal)
**************************************
Local nSaldo := 0

SB2->(DBSETORDER(1))
If SB2->(DBSEEK(XFILIAL("SB2") + cProd + cLocal))
	nSaldo := SALDOSB2()
End

Return nSaldo


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM310ITENS บAutor  ณTotvs SC           บ Data ณ  08/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Pegando o ICM.                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function getCusto(cProd, cLocal, cTipo)
**********************************************
/*Local nAliq
Local cEstCli := cEstDest
Local nPerc	  := GetMV("MV_DESCTAB")
*/
Local aSaveArea	:= SaveArea1({"SB1", "SB2"})
Local nValor 		:= 0
Local cTipoRet	:= ""
Local cTipoCusto := "S"

If AllTrim(cTipoCusto) != "M" .AND. AllTrim(cTipoCusto) != "S"
	cTipoCusto := "S"
EndIf

SB2->(DBSetOrder(1))
If SB2->(DBSeek(xFilial("SB2")+cProd+cLocal)) .AND. SB2->B2_CM1 > 0 .AND. AllTrim(cTipoCusto) == "M"
	nValor 		:= SB2->B2_CM1
	cTipoRet  := "M"
Else
	SB1->(DBSETORDER(1))
	//nAliq	:= U_fGetPicm(cEstCli)
	//cCampo	:= "SB1->B1_PRV" + strzero(nAliq , 2)
	If SB1->(DBSEEK(XFILIAL("SB1") + cProd))
		nValor 		:=  SB1->B1_CUSTD  //(&(cCampo) * nPerc ) / 100
		cTipoRet		:= "S"
	EndIf
EndIf

RestArea1(aSaveArea)

Return IIF(AllTrim(cTipo)=="C",nValor,cTipoRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM310ITENS บAutor  ณTotvs SC           บ Data ณ  08/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a linha da get dados nao deixando passar sem inform บฑฑ
ฑฑบ          ณ ar a quantidade.                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VDTRQVLD(lTudoOK)
*******************************
Local i

If oGetProd:aCols[oGetProd:NAT][6] == 0 .OR. Empty(oGetProd:aCols[oGetProd:NAT][4]) .OR. oGetProd:aCols[oGetProd:NAT][7] <= 0
	Return .F.
End

If lTudoOK
	For i:=1 to len(oGetProd:aCols)
		If oGetProd:aCols[i][4]<>cLocalPad.and.!oGetProd:aCols[i][8]
			Alert("Apenas itens do local "+cLocalPad+" podem ser digitados para essa nota fiscal")
			Return .F.
		Endif
	Next i
Else
	If oGetProd:aCols[oGetProd:NAT][4]<>cLocalPad.and.!oGetProd:aCols[oGetProd:NAT][8]
		Alert("Apenas itens do local "+cLocalPad+" podem ser digitados para essa nota fiscal")
		Return .F.
	Endif
Endif

Return .T.

Static Function M310QVLTT(nQuant)
*********************************
If nQuant <= 0
	Aviso("Aten็ใo!" , "Favor informar quantidade para todos os itens!" , {"Fechar"})
	Return .F.
EndIf
Return .T.
