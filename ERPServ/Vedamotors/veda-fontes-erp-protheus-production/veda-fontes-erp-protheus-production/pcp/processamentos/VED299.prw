#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED299    บAutor  ณFabricio Cargnin    บ Data ณ  06/05/2021 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte pra Encerramento de Ordem de Produ็ใo.                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function VED299()
**********************
Local aHeader := {}
Local aCols   := {}                                      '
Local cPerg:="VED299"
Local aButtons:={}
Local aAlter:={"TR_MOVRAT"}
bCancel :={|| oDlgPPed:End()}
bOk 	:={|| oDlgPPed:End()}
bOk := {|| iif(Aviso("Aten็ใo","Confirma o rateio dos movimentos  das OPs selecionadas?",{"Sim","Nใo"}) == 1,Processa({||iif(fGrava(),oDlgPPed:End(),)}, "Realizando rateio de movimentos de OPs..."),)}

fAjusSX1(cPerg)

If pergunte(cPerg,.t.)
	
	Private lTodos := .F.
	
	Aadd( aButtons, {"HISTORIC", {|| MTC050Exc()}, "Exportando para Excel...", "Gerar em Excel" , {|| .T.}} )     		
		
	Aadd(aHeader, {" ","OK","@BMP",2,0,".F.","","C","","V","","","","V"})
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("D3_OP")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT, SX3->X3_CBOX,,"oBItens:aCols[oBItens:nAt][gdFieldPos('TR_NOVO',oBItens:aHeader)] == 'S'" } )
	
	dbSeek("C2_PRODUTO")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	dbSeek("B1_DESC")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,30,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	dbSeek("C2_QUANT")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	dbSeek("C2_QUJE")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	dbSeek("D3_QUANT")
	aadd(aHeader,{ Alltrim("Qtd.Prod.Mes "+Alltrim(Str(Month(mv_par01)))),"TR_PRODMES",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )

	aadd(aHeader,{ Alltrim("Qtd.Prod.Ap๓s Mes "+Alltrim(Str(Month(mv_par01)))),"TR_PRODAPO",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )

	dbSeek("D4_COD")
	aadd(aHeader,{ "Prod. Requisitado",SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	dbSeek("B1_DESC")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	dbSeek("D4_QUANT")
	aadd(aHeader,{ "Empenho da OP",SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	aadd(aHeader,{ Alltrim("Q.Req.Mes "+Alltrim(Str(Month(mv_par01)))),"TR_MOVMES",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )

	aadd(aHeader,{ "Q.Req.Outros Meses ","TR_MOVOUT",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )

	aadd(aHeader,{ "Requisitar Mes","TR_MOVRAT",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	MsgRun("Carregando OPs...","Aguarde",{|| aCols := fLoadDados(aHeader)})
	
	oMainWnd:ReadClientCoords()
	oDlgPPed := MSDialog():New(oMainWnd:nTop+20,oMainWnd:nLeft+20,oMainWnd:nBottom-20,oMainWnd:nRight-20,OemToAnsi("Processamento do Rateio de MP Mensal"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	
	oPnlBottom := TPanel():New(1,1,,oDlgPPed,,.T.,.F.,,,15,15,,)
	oPnlBottom:Align := CONTROL_ALIGN_BOTTOM
	oCheck := TCheckBox():New(2,5,"Todos",bSetGet(lTodos),oPnlBottom,100,210,,{|| fMarkAll(@oBItPPed)},,,,,,.T.,,,) //Ativar visualiza็ใo
	
	oPnlClient := TPanel():New(1,1,,oDlgPPed,,.T.,.F.,,,1,1,,)
	oPnlClient:Align := CONTROL_ALIGN_ALLCLIENT
	
	Private oBItPPed:= MsNewGetDados():New(1, 1, 1, 1,GD_UPDATE,,,,aAlter ,,,,,,oPnlClient ,aHeader,aCols)
//		      oProd := MsNewGetDados():New(1, 1, 1, 1,GD_UPDATE,,,,aCpo   ,,,,,,oPnlRLeft,aHeader,aCols)
///	oProd:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	/////////oDados := MsNewGetDados():New(020,003,190,445,GD_UPDATE,,,,aCampos,,,,,,oPC,aHeader,aCols)
	
	oBItPPed:oBrowse:Align 	:= CONTROL_ALIGN_ALLCLIENT
	oBItPPed:oBrowse:BLDBLCLICK :=  {|| IIF(oBItPPed:oBrowse:nColPos == 1 ,fMark(oBItPPed),oBItPPed:EditCell()) }
	
	Activate MSDialog oDlgPPed On Init Eval({|| oBItPPed:oBrowse:Refresh(), EnchoiceBar(oDlgPPed , bOk , bCancel, , aButtons)}) Centered
	
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  16/02/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAnalisa e carrega as OPs em aberto.                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fLoadDados(aHeader)
***********************************
Local cQuery := ""
Local aCols  := {}
Local nPropor:=0

cQuery := " SELECT D3_OP ,C2_PRODUTO,B1_DESC,C2_QUANT, C2_QUJE, SUM(D3_QUANT) PROD_MES, "
cQuery += " ISNULL((SELECT SUM(D3_QUANT) FROM  "+ RetSqlName("SD3") +"  D32 WHERE D32.D3_FILIAL='"+ xFilial("SD3") +"' AND D32.D3_OP=SD3.D3_OP AND " 
cQuery += " 			 D32.D3_CF ='PR0' AND D32.D3_ESTORNO<>'S' AND D32.D_E_L_E_T_<>'*' AND "
cQuery += " 			 D32.D3_EMISSAO >'"+DTOS(mv_par01)+"'),0) PROD_POSMES "
cQuery += " FROM " + RetSqlName("SD3") + " SD3 "
cQuery += " INNER JOIN " + RetSqlName("SC2") + " SC2 ON C2_FILIAL=SD3.D3_FILIAL AND C2_NUM=SUBSTRING(SD3.D3_OP,1,6) AND C2_ITEM=SUBSTRING(SD3.D3_OP,7,2) AND C2_SEQUEN=SUBSTRING(SD3.D3_OP,9,3) AND SC2.D_E_L_E_T_<>'*' "
cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON SB1.B1_FILIAL = '" + xFilial("SB1") + "'  AND SB1.B1_COD = SC2.C2_PRODUTO  AND SB1.D_E_L_E_T_ <> '*' "
cQuery += " WHERE "
cQuery += " 	SD3.D3_FILIAL = '" + xFilial("SD3") + "' AND "
cQuery += " 	SD3.D3_OP BETWEEN '"+mv_par02+"' AND '"+mv_par03+"' AND "
cQuery += " 	SD3.D3_EMISSAO BETWEEN '"+DTOS(GetMV("MV_ULMES"))+"' AND '"+DTOS(mv_par01)+"' AND "
cQuery += " 	SD3.D3_CF='PR0' AND SD3.D3_ESTORNO<>'S' AND SD3.D_E_L_E_T_<>'*' AND "
cQuery += "  	( C2_DATRF=' ' OR C2_DATRF>'"+DTOS(mv_par01)+"') AND "
cQuery += " 	EXISTS (SELECT D3_CF FROM " + RetSqlName("SD3") + " D32 WHERE "
cQuery += " 			D32.D3_FILIAL=SD3.D3_FILIAL AND D32.D3_OP=SD3.D3_OP AND D32.D3_CF IN ('RE0','DE0') AND D32.D3_ESTORNO<>'S' AND D32.D_E_L_E_T_<>'*' AND "
cQuery += " 			D32.D3_LOCAL<>'"+GetMV("MV_LOCPROC")+"' )"
///// AND D32.D3_EMISSAO BETWEEN '"+DTOS(GetMV("MV_ULMES"))+"' AND '"+DTOS(mv_par01)+"' )" /// Retirado da regra pois estava deixando a query lenta
cQuery += " GROUP BY SD3.D3_OP , C2_PRODUTO, C2_QUJE, B1_DESC, C2_QUANT  "
cQuery += " ORDER BY SD3.D3_OP   "


if Select("QSD3") <> 0
	QSD3->(dbCloseArea())
Endif

TCQuery cQuery Alias "QSD3" New

While QSD3->(!EOF())

	cQuery := " SELECT D3_FILIAL, D3_OP , D3_COD ,B1_DESC, D4_QTDEORI, SUM(CASE WHEN D3_CF='DE0' THEN D3_QUANT*-1 ELSE D3_QUANT END ) REQ_MES,"
	cQuery += " 	ISNULL((SELECT SUM(CASE WHEN D3_CF='DE0' THEN D3_QUANT*-1 ELSE D3_QUANT END ) FROM " + RetSqlName("SD3") + " D32 WHERE  "
	cQuery += " 		D32.D3_FILIAL=SD3.D3_FILIAL AND D32.D3_OP=SD3.D3_OP AND D32.D3_CF IN ('RE0','DE0') AND D32.D3_ESTORNO<>'S' AND D32.D_E_L_E_T_<>'*' AND "
	cQuery += " 		D32.D3_COD=SD3.D3_COD AND D32.D3_LOCAL<>'99' AND ( D32.D3_EMISSAO >'"+DTOS(mv_par01)+"' OR D32.D3_EMISSAO <'"+DTOS(GetMV("MV_ULMES")+1)+"') ),0) REQ_POSMES "
	cQuery += " FROM " + RetSqlName("SD3") + " SD3 	"		
	cQuery += " LEFT JOIN " + RetSqlName("SD4") + " SD4 ON D4_FILIAL=SD3.D3_FILIAL AND D4_OP=SD3.D3_OP AND D4_COD=SD3.D3_COD AND SD4.D_E_L_E_T_<>'*' "
	cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL='" + xFilial("SB1") + "' AND B1_COD=D3_COD AND SB1.D_E_L_E_T_<>'*' "
	cQuery += " WHERE " 
	cQuery += " SD3.D3_FILIAL='" + xFilial("SD3") + "' AND SD3.D3_OP='"+QSD3->D3_OP+"' AND SD3.D3_EMISSAO BETWEEN  '"+DTOS(GetMV("MV_ULMES"))+"' AND '"+DTOS(mv_par01)+"' AND " 
	cQuery += " SD3.D3_CF IN ('RE0','DE0')  AND SD3.D3_ESTORNO<>'S' AND SD3.D_E_L_E_T_<>'*' AND SD3.D3_LOCAL<>'"+GetMV("MV_LOCPROC")+"' " 
	cQuery += " GROUP BY  D3_FILIAL, D3_OP , D3_COD ,B1_DESC, D4_QTDEORI "
				
	if Select("QSD32") <> 0
		QSD32->(dbCloseArea())
	Endif
	
	TCQuery cQuery Alias "QSD32" New	

	While QSD32->(!EOF())
		If QSD32->D4_QTDEORI<>0
			nPropor:=QSD32->D4_QTDEORI/QSD3->C2_QUANT*QSD3->PROD_MES
		Else
			nPropor:=0
		Endif
		
		If nPropor<>QSD32->REQ_MES .and.; 
			( (mv_par04==1 .and. nPropor<QSD32->REQ_MES ) .or.;
			 (mv_par04==2 .and. nPropor>QSD32->REQ_MES ) .or.;
			 (mv_par04==3  ) ) 
			aadd(aCols,{"LBNO",QSD3->D3_OP,  QSD3->C2_PRODUTO, QSD3->B1_DESC,QSD3->C2_QUANT,QSD3->C2_QUJE,QSD3->PROD_MES,QSD3->PROD_POSMES,;
			  				QSD32->D3_COD,QSD32->B1_DESC ,QSD32->D4_QTDEORI ,QSD32->REQ_MES ,QSD32->REQ_POSMES ,nPropor ,.F.})
		Endif  					
		QSD32->(dbSkip())
	/*
		dbSelectArea("SX3")
		dbSetOrder(2)
		dbSeek("D3_OP")
		dbSeek("C2_PRODUTO")
		dbSeek("B1_DESC")
		dbSeek("C2_QUANT")
		dbSeek("C2_QUJE")
		aadd(aHeader,{ "Qtd.Prod.Mes "+Str(Month(mv_par01)),"TR_PRODMES",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
		aadd(aHeader,{ "Qtd.Prod.Ap๓s Mes "+Str(Month(mv_par01)),"TR_PRODAPO",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
		dbSeek("D4_COD")
		dbSeek("B1_DESC")
		dbSeek("D4_QUANT")
		aadd(aHeader,{ "Q.Req.Mes "+Str(Month(mv_par01)),"TR_MOVMES",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
		aadd(aHeader,{ "Q.Req.Outros Meses ","TR_MOVOUT",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
		aadd(aHeader,{ "Requisitar Mes","TR_MOVRAT",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	*/
	End
	
	QSD3->(dbSkip())
EndDo

Return aCols



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  16/02/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fGrava()
************************
Local aCols := oBItPPed:aCols
Local aHeader  := oBItPPed:aHeader
Local nPosFLAG := aScan(aHeader,{|x| AllTrim(x[2]) == "OK"})
Local nPC2NUM  := gdFieldPos("D3_OP",aHeader)
Local nPC2MOV := gdFieldPos("TR_MOVRAT",aHeader)
Local nPC2REQ := gdFieldPos("TR_MOVMES",aHeader)
Local nPC2PROD:= gdFieldPos("D4_COD",aHeader)

Local i
Private nQtdErro := 0
Private nQtdEncer:= 0

ProcRegua(Len(aCols))

For i := 1 to Len(aCols)
	
	if aCols[i][nPosFlag] == "LBOK"
		
		incProc("Processando " + cValToChar(i) + " de " + cValToChar(Len(aCols)) + " !")
		
		fRateia(aCols[i][nPC2NUM],aCols[i][nPC2MOV],aCols[i][nPC2REQ],aCols[i][nPC2PROD])
		
	Endif
	
Next i

Aviso('Aten็ใo','Processamento finalizado!',{"OK"})

Return .T.

Static Function fRateia(cOP, nQtdeMov, nQtdeReq,cProduto)
*********************************************************
Local lReq:=nQtdeReq>nQtdeMov
Local cTMReq	:="521"
Local cTMDev	:="021"
Local aDados	:={}
Local cPerg		:="VED299"
Local cDocVeda	:="VED299"

Pergunte(cPerg, .F.)

Begin Transaction 

SB1->(DBSeek(xFilial("SB1")+cProduto))

SC2->(DBSetOrder(1))
SC2->(DBSeek(xFilial("SC2")+cOP))

dDatEnc:=SC2->C2_DATRF

If !Empty(dDatEnc)
	RecLock("SC2",.F.)
	SC2->C2_DATRF := CTOD(" ")
	SC2->(MsUnLock())
Endif


aAdd(aDados, {"D3_FILIAL" , xFilial("SD3")      , Nil  })
aAdd(aDados, {"D3_TM"     , If(lReq,cTMDev,cTMReq), Nil  })
aAdd(aDados, {"D3_OP"    , cOP			, Nil  })
aAdd(aDados, {"D3_EMISSAO", mv_par01			, Nil  })
aAdd(aDados, {"D3_COD"    , cProduto			, Nil  })
aAdd(aDados, {"D3_LOCAL"  , SB1->B1_LOCPAD    	,   Nil  })
aAdd(aDados, {"D3_QUANT"  ,  abs(nQtdeReq-nQtdeMov)   		, Nil  })
aAdd(aDados, {"D3_DOCVEDA"  , cDocVeda    , Nil  })

lMsErroAuto := .F.
lMostraErro := .T.

// Efetuando a inclusใo da requisicao
msExecAuto({|x,y| Mata240(x,y)},aDados,3)

If !lMsErroAuto

	Pergunte(cPerg, .F.)

	SB1->(DBSeek(xFilial("SB1")+cProduto))
	aDados:={}
	
	aAdd(aDados, {"D3_FILIAL" , xFilial("SD3")      , Nil  })
	aAdd(aDados, {"D3_TM"     , If(!lReq,cTMDev,cTMReq), Nil  })
	aAdd(aDados, {"D3_OP"    , cOP			, Nil  })
	aAdd(aDados, {"D3_EMISSAO", mv_par01+1			, Nil  })
	aAdd(aDados, {"D3_COD"    , cProduto			, Nil  })
	aAdd(aDados, {"D3_LOCAL"  , SB1->B1_LOCPAD    	,   Nil  })
	aAdd(aDados, {"D3_QUANT"  ,  abs(nQtdeReq-nQtdeMov)   		, Nil  })
	aAdd(aDados, {"D3_DOCVEDA"  , cDocVeda    , Nil  })
	
	lMsErroAuto := .F.
	lMostraErro := .T.
	
	msExecAuto({|x,y| Mata240(x,y)},aDados,3)

	If lMsErroAuto
		DisarmTransaction()
		MostraErro()
		Return
	Endif

Else
	DisarmTransaction()
	MostraErro()
	Return
Endif

If !Empty(dDatEnc)
	SC2->(DBSetOrder(1))
	SC2->(DBSeek(xFilial("SC2")+cOP))
	RecLock("SC2",.F.)
	SC2->C2_DATRF := dDatEnc
	SC2->(MsUnLock())
Endif


End Transaction 



Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  16/02/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMarca/Desmarca o item selecionado.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fMarkAll(oObjeto)
*********************************
Local nPosFLAG := aScan(oObjeto:aHeader,{|x| AllTrim(x[2]) == "OK"})
Local i

For i := 1 to Len(oObjeto:aCols)
	If lTodos
		oObjeto:aCols[i][nPosFLAG]:= "LBOK"           // MARCADO
	Else
		oObjeto:aCols[i][nPosFLAG]:= "LBNO"
	EndIf
Next i

oObjeto:oBrowse:Refresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  16/02/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMarca/Desmarca o item selecionado.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fMark(oObjeto)
******************************
Local nPosFLAG  := aScan(oObjeto:aHeader,{|x| AllTrim(x[2]) == "OK"})
If oObjeto:oBrowse:nColPos == nPosFLAG
	If oObjeto:aCols[oObjeto:nAt][nPosFLAG] == "LBNO"
		oObjeto:aCols[oObjeto:nAt][nPosFLAG] := "LBOK"           // MARCADO
	Else
		oObjeto:aCols[oObjeto:nAt][nPosFLAG]:= "LBNO"
	EndIf
	
	oObjeto:oBrowse:Refresh()
Endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  16/02/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjusta perguntas da tela de libera็ใo do PCP                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAjusSX1(cPerg)
********************************
Local aArea := GetArea()

U_XPutSx1(cPerg,"01","Dt.Final do Processamento"		,"","","mv_ch1","D",08,0,1,"G","",""	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a Data final para processamento (Mesma data final do custo m้dio)"},{""},{""})
U_XPutSx1(cPerg,"02","Ordem de Produ็ใo De"				,"","","mv_ch2","C",13,0,1,"G","","SC2"	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a Data final para processamento (Mesma data final do custo m้dio)"},{""},{""})
U_XPutSx1(cPerg,"03","Ordem de Produ็ใo Ate"			,"","","mv_ch3","C",13,0,1,"G","","SC2"	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe a Data final para processamento (Mesma data final do custo m้dio)"},{""},{""})
U_XPutSx1(cPerg,"04","Listar  		"					,"","","mv_ch4","N",01,0,1,"C","",""	,"","","mv_par04","Cons.Maior que Empenho","","","","Cons. Menor que Empenho","","","Todos","","","","","","","","",{"Define se gera cadastro de rateios ou excel para conferencia"},{""},{""})

RestArea(aArea)

Return


Static function MTC050Exc()
***************************
Local c1Titulo:="Rateio de MP"
Local i
Local aCabec:={}

For i:= 1 to len( oBItPPed:aHeader)
	aadd(aCabec,oBItPPed:aHeader[i][1])
Next i

MsgRun("Aguarde....", "Exportando para o Excel",{||DlgToExcel({{"ARRAY",c1Titulo,aCabec,oBItPPed:aCols}})})

Return
