#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF140  บ Autor ณ Fabio Briddi       บ Data ณ  15/08/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio e Atualizacao Apuracao de Metas                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS - Coleta                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function IPSF140()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local   cDesc1      := "Este programa tem como objetivo imprimir relatorio "
Local   cDesc2      := "de acordo com os parametros informados pelo usuario."
Local   cDesc3      := "Apura็ใo de Metas"
Local   cPict       := ""
Local   titulo      := "Apura็ใo de Metas"
Local   Cabec1      := "                                                                    Coleta           Lt Bruto           Drenagem           Desconta          Realizado               Meta     Atingimento"
Local   Cabec2      := ""
Local   imprime     := .T.
Local   aOrd        := {}
Local   nLin        := 80
Private lEnd        := .F.
Private lAbortPrint := .F.
Private CbTxt       := ""
Private limite      := 220
Private tamanho     := "G"
Private nomeprog    := "IPSF140"
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "IPSF140"
Private cPerg       := PADR("PSF140",10)

// - Verifica se Existem as Perguntas da Rotina, Se nใo existirem serao criadas
//     cGpo ,cOrd,cPergunt               ,  ,  ,cVa     ,cTp,nT ,nD,nP,cGSC,cVal,cF3  ,cGrpSxg,cPyme,cVar01    ,cDef01             ,cDefSpa1,cDefEng1,cCnt01,cDef02               ,cDefSpa2,cDefEng2,cDef03            ,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)
PutSx1(cPerg,"01","Perํodo de .........:","","","mv_ch1","D",008,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR01",""                 ,""      ,""      ,""    ,""                   ,""      ,""      ,""                ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"02","Perํodo at้ ........:","","","mv_ch2","D",008,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR02",""                 ,""      ,""      ,""    ,""                   ,""      ,""      ,""                ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"03","Do Motorista .......:","","","mv_ch3","C",006,00,00,"G" ,""  ,"SA1",""     ,""   ,"MV_PAR03",""                 ,""      ,""      ,""    ,""                   ,""      ,""      ,""                ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"04","Atualiza (S/N) .....:","","","mv_ch4","N",001,00,00,"C" ,""  ,""   ,""     ,""   ,"MV_PAR04","Sim"              ,""      ,""      ,""    ,"Nใo"                ,""      ,""      ,""                ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"05","Bloqueados .........:","","","mv_ch5","N",001,00,00,"C" ,""  ,""   ,""     ,""   ,"MV_PAR05","Exceto Bloqueados",""      ,""      ,""    ,"Somente Bloqueados" ,""      ,""      ,"Considera Ambos" ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint("",NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
EndIf

SetDefault(aReturn,"ZF5")

If nLastKey == 27
	Return
EndIf

nTipo := If(aReturn[4]==1,15,18)

Pergunte(cPerg,.F.)

//Cabec1 := "Perido: " + DTOC(MV_PAR01) + " a " + DTOC(MV_PAR02)
titulo := "Apura็ใo de Metas - Perido: " + DTOC(MV_PAR01) + " a " + DTOC(MV_PAR02) + " - " + If(MV_PAR04=1,"Definitivo","Provis๓rio") 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. Processa monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Processa({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  15/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
					
//          1         2         3         4         5         6         7         8         9        10        12        13        14        15        16        17        18        19        20        21       21
//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//                                                                    Coleta           Lt Bruto           Drenagem           Desconta          Realizado               Meta     Atingimento
//999999-99  123456789012345678901234567890123456780123456789012345678999999123459.9999.9999,99123459.9999.9999,99     9.9999.9999,99     9.9999.9999,99     9.9999.9999,99             
//Total Motorista: 999999-99  123456789012345678901234567890          999999     9.9999.9999,99     9.9999.9999,99     9.9999.9999,99     9.9999.9999,99     9.9999.9999,99         SIM

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local   cTexto := ""

		cQuery := "SELECT A2_COD, A2_LOJA, A2_NOME, A2_METALIT, A2_NAOATME, A2_ULTRAME, A2_MXADIAN, A2_VLCOLE "
		cQuery += "FROM " + RetSqlName("SA2") + " SA2 "
		cQuery += "WHERE A2_FILIAL       = '" + xFilial("SA2") + "' "
If 		!Empty(MV_PAR03)
		cQuery += "AND   A2_COD          = '" + MV_PAR03       + "' "
EndIf
		cQuery += "AND   A2_IDFOR       IN ('1','2') "
		cQuery += "AND   A2_CONSIDE      = 'S' "
If 		MV_PAR05 = 1
		cQuery += "AND   A2_MSBLQL      <> 'S' "
ElseIf	MV_PAR05 = 2
		cQuery += "AND   A2_MSBLQL       = 'S' "
EndIf
		cQuery += "AND   SA2.D_E_L_E_T_  = ' ' "
		cQuery += "ORDER BY A2_COD "

MemoWrite("IPSF140A.SQL",cQuery)

cQuery := ChangeQuery(cQuery)
MsAguarde({|| DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB01"  ,.F.,.T.)},"Aguarde...","Processando Cadastro de Motoristas...")

DbSelectArea("TRB01")
Count To nRecno
DbGotop()
ProcRegua(nRecno)

aColetas := {}
If !Eof()
	Do While !Eof()
		IncProc()
		cQuery := "SELECT ZF5_COLETA, ZF5_CODMOT, ZF5_LOJMOT, ZF5_NOMMOT, ZF5_QBRUTA, ZF5_QDRENA "
		cQuery += "FROM " + RetSqlName("ZF5") + " ZF5 "
		cQuery += "WHERE ZF5_FILIAL      = '" + xFilial("ZF5") + "' "
		cQuery += "AND   ZF5_CODMOT      = '" + TRB01->A2_COD  + "' "
		cQuery += "AND   ZF5_LOJMOT      = '" + TRB01->A2_LOJA + "' "
	//	cQuery += "AND   ZF5_ATUAL       = '2' "
		cQuery += "AND   ZF5_STATUS      = 'S' "
		cQuery += "AND   ZF5.D_E_L_E_T_  = ' ' "
		cQuery += "ORDER BY ZF5_CODMOT, ZF5_COLETA "
		MemoWrite("IPSF140B.SQL",cQuery)
		cQuery := ChangeQuery(cQuery)
		MsAguarde({|| DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB02"  ,.F.,.T.)},"Aguarde...","Processando Registros de Coletas...")
		DbSelectArea("TRB02")
		DbGotop()
		Do While !Eof()
			cQuery := "SELECT SUM(ZF6_QTDE) AS TB_TOTAL "
			cQuery += "FROM " + RetSqlName("ZF6") + " ZF6 "
			cQuery += "WHERE ZF6_FILIAL      = '" + xFilial("ZF6") + "' "
			cQuery += "AND   ZF6_COLETA      = '" + TRB02->ZF5_COLETA + "' "
			cQuery += "AND   ZF6_META        = 'N' "
			cQuery += "AND   ZF6.D_E_L_E_T_  = ' ' "
			cQuery += "GROUP BY ZF6_CERTIF "
			cQuery += "ORDER BY ZF6_CERTIF "
			MemoWrite("IPSF140C.SQL",cQuery)
			cQuery := ChangeQuery(cQuery)
			MsAguarde({|| DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB03"  ,.F.,.T.)},"Aguarde...","Processando อtens de Coletas...")
			DbSelectArea("TRB03")
			DbGotop()
			nQtdeMot := 0
			If !Eof()
				nQtdeMot := TRB03->TB_TOTAL
			EndIf
			TRB03->(DbCloseArea())
			AAdd(aColetas,{	TRB02->ZF5_CODMOT,;													// 01 - Cod Motorista
							TRB02->ZF5_LOJMOT,;													// 02 - Loja Motorista
							TRB02->ZF5_NOMMOT,;													// 03 - Nome Motorista
							TRB02->ZF5_COLETA,;													// 04 - Num Coleta
							TRB02->ZF5_QBRUTA,;													// 05 - Qtde Bruta
							TRB02->ZF5_QDRENA,;													// 06 - Qtde Drenada
							nQtdeMot,;															// 07 - Qtde a descontar da Coleta
							TRB02->ZF5_QBRUTA-(TRB02->ZF5_QDRENA+nQtdeMot),;					// 08 - Qtde Realizada
							TRB01->A2_METALIT,;													// 09 - Meta do Motorista
							TRB01->A2_METALIT+((TRB01->A2_METALIT*TRB01->A2_NAOATME)/100),;		// 10 - Qtde Considera abaixo da Meta
							TRB01->A2_METALIT-((TRB01->A2_METALIT*TRB01->A2_NAOATME)/100)})		// 11 - Qtde Considera acima da Meta
			DbSelectArea("TRB02")
			DbSkip()
		EndDo
		TRB02->(DbCloseArea())
		DbSelectArea("TRB01")
		DbSkip()
	EndDo

	If Len(aColetas) > 0
		cMotAnt   := aColetas[1,01]
		nMotMeta  := aColetas[1,09]
		nTotMeta  := aColetas[1,09]
		nUltMeta  := aColetas[1,10]
		nAbxMeta  := aColetas[1,11]
		nMotBruto := nMotDrena := nMotDesco := nMotLiqui := 0
		nTotBruto := nTotDrena := nTotDesco := nTotLiqui := 0
		If nLin > 55
			nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo) + 1
		EndIf
		@ nLin , 000 PSAY 	aColetas[1,1] + "-" + aColetas[1,2]	+ Space(02) +	aColetas[1,3]
		For x := 1 To Len(aColetas)
			If nLin > 55
				nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo) + 1
			EndIf
			If cMotAnt <> aColetas[x,1]
				nLin++
				cTexto  := "Total Motorista: " + aColetas[x-1,1] + "-" + aColetas[x-1,2]	+ Space(02) +	aColetas[x-1,3]
				cTexto2 := If(nMotLiqui>=nAbxMeta,"         Sim","         Nใo")
				fImpTotal(nLin,cTexto,nMotBruto,nMotDrena,nMotDesco,nMotLiqui,nMotMeta,cTexto2)
				cMotAnt   := aColetas[x,01]
				nMotMeta  := aColetas[x,09]
				nTotMeta  += aColetas[x,09]
				nUltMeta  := aColetas[x,10]
				nAbxMeta  := aColetas[x,11]
				nMotBruto := nMotDrena := nMotDesco := nMotLiqui := 0
				nTotBruto := nTotDrena := nTotDesco := nTotLiqui := 0
				nLin++
				nLin++
				@ nLin , 000 PSAY	aColetas[x,1] + "-" + aColetas[x,2]	+ Space(02) +	aColetas[x,3]
			EndIf

			@ nLin , 068 PSAY			  aColetas[x,4]							+ Space(05) +;
								TransForm(aColetas[x,5],"@E 999,999,999.99")	+ Space(05) +;
								TransForm(aColetas[x,6],"@E 999,999,999.99")	+ Space(05) +;
								TransForm(aColetas[x,7],"@E 999,999,999.99")	+ Space(05) +;
								TransForm(aColetas[x,8],"@E 999,999,999.99")
			
			nMotBruto += aColetas[x,5];	nMotDrena += aColetas[x,6];	nMotDesco += aColetas[x,7];	nMotLiqui += aColetas[x,8]
			nTotBruto += aColetas[x,5];	nTotDrena += aColetas[x,6];	nTotDesco += aColetas[x,7];	nTotLiqui += aColetas[x,8]
			nLin++
		Next
		nLin++
		cTexto := "Total Motorista: " + aColetas[x-1,1] + "-" + aColetas[x-1,2]	+ Space(02) +	aColetas[x-1,3]
		cTexto2 := If(nMotLiqui>=nAbxMeta,"         Sim","         Nใo")
		fImpTotal(nLin,cTexto,nMotBruto,nMotDrena,nMotDesco,nMotLiqui,nMotMeta,cTexto2)
		nLin++
		nLin++
		@ nLin , 000 PSAY "Total Geral: "
		cTexto  := "Total Geral: "
		cTexto2 := " "
		fImpTotal(nLin,cTexto,nTotBruto,nTotDrena,nTotDesco,nTotLiqui,nTotMeta,cTexto2)
	EndIf
	Set Device To Screen
	If aReturn[5]==1
		DbCommitAll()
		Set Printer To
		OurSpool(wnrel)
	EndIf
	MS_FLUSH()
EndIf

TRB01->(DbCloseArea())

Return()

/*
------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------
*/

Static Function fImpTotal(nLin,cTexto,nToVlr1,nToVlr2,nToVlr3,nToVlr4,nToVlr5,cTexto2)

@ nLin , 000 PSay 	cTexto
@ nLin , 079 PSay	TransForm(nToVlr1,"@E 999,999,999.99")	+ Space(05) +;
					TransForm(nToVlr2,"@E 999,999,999.99")	+ Space(05) +;
					TransForm(nToVlr3,"@E 999,999,999.99")	+ Space(05) +;
					TransForm(nToVlr4,"@E 999,999,999.99")	+ Space(05) +;
					TransForm(nToVlr5,"@E 999,999,999.99")	+ cTexto2

Return()

/*
------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------
*/
