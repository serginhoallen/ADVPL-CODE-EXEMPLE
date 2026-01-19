#Include 'Protheus.ch'
#include "report.ch"
#include "rwmake.ch"

#DEFINE ENTER CHR(13)+CHR(10)

  /*--------------------------------------------------------------------------------------------------*
| Func:  DWRB2B01()                                                     							|
| Autor: Valmor Marchi                                              								|
| Data:  04/02/2021                                                   								|
| Desc:  Relatório de Pedidos vindos B2B									        				|
|																									|
| Alterações .:  /                                                            						|
*--------------------------------------------------------------------------------------------------*/

User Function DWRB2B01()

	If FwCodEmp() <> '01'
		MsgAlert("Relatório Exclusivo para a Empresa Diwibom.", "Relatório Exclusivo")
		Return .T.
	EndIf

	cPerg := "DWRB2B01"
//	If TRepInUse()
		_validPerg()
		Pergunte(cPerg,.T.)
		oReport := ReportDef()
		oReport:PrintDialog()
//	EndIf
Return
//--------------------------------------------------------------------------
Static Function ReportDef()
	Local oReport
	Local oSection1
	Local oBreak
	oReport := TReport():New("DWRB2B01","Relatório de Pedidos - B2B","DWRB2B01",{|oReport| PrintReport(oReport)},"Pedidos B2B")
	oReport:SetTotalInLine(.F.)
	oReport:SetPortrait()	
	//PRODUTO
	oSection1 := TRSection():New(oReport,"Pedidos B2B",{"APC"})
	//New(oParent,cName,cAlias,cTitle,cPicture,nSize,lPixel,bBlock,cAlign,lLineBreak,cHeaderAlign,lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
	

	TRCell():New(oSection1,"PR_1" ," ","Pedido ERP"                     ,,6,/*lPixel*/,{|| aImpN[z,1] },"LEFT")
	TRCell():New(oSection1,"PR_2" ," ","Pedido B2B"                     ,,15,/*lPixel*/,{|| aImpN[z,2] },"LEFT")
	TRCell():New(oSection1,"PR_3" ," ","Emissão"                        ,,13,/*lPixel*/,{|| aImpN[z,3] },"LEFT")
	TRCell():New(oSection1,"PR_4" ," ","Cod. Cliente"                   ,,6,/*lPixel*/,{|| aImpN[z,4] },"LEFT")
	TRCell():New(oSection1,"PR_5" ," ","Nome"                           ,,40,/*lPixel*/,{|| aImpN[z,5] },"LEFT")
	TRCell():New(oSection1,"PR_6" ," ","Cidade"                         ,,40,/*lPixel*/,{|| aImpN[z,6] },"LEFT")
	TRCell():New(oSection1,"PR_7" ," ","Valor","@E 999,999.99"          ,10,/*lPixel*/,{|| aImpN[z,7] },"LEFT")
	TRCell():New(oSection1,"PR_8" ," ","Situação"						     ,,20,/*lPixel*/,{|| aImpN[z,8] },"LEFT")
	TRCell():New(oSection1,"PR_9" ," ","Rota"						           ,,6,/*lPixel*/,{|| aImpN[z,9] },"LEFT")
	
	
	//TRCell():New(oSection1,"PR_6" ," ","Data Retirada"                  ,,13,/*lPixel*/,{|| aImpN[z,6] },"LEFT")
	//TRCell():New(oSection1,"PR_7" ," ","Hora Retirada",                 , 05,/*lPixel*/, {|| aImpN[z,7] },"LEFT")
	//TRCell():New(oSection1,"PR_8" ," ","Data Entrega",                   ,13,/*lPixel*/,{|| aImpN[z,8] },"LEFT")
	//TRCell():New(oSection1,"PR_9" ," ","Hora entrega",                   ,05,/*lPixel*/,{|| aImpN[z,9] },"LEFT")
	//TRCell():New(oSection1,"PR_10" ," ","Valor","@E 999,999.99"          ,10,/*lPixel*/,{|| aImpN[z,10] },"LEFT")
	//TRCell():New(oSection1,"PR_11" ," ","Situação",	                     ,20,/*lPixel*/,{|| aImpN[z,11] },"LEFT")

	//oBreak := TRBreak():New(oSection1,oSection1:Cell("PR_9"),"Total")
	
	TRFunction():New(oSection1:Cell("PR_7"),"Total","SUM",oBreak,,,,,,,,)
	/*
	TRFunction():New(oSection1:Cell("PR_4"),NIL,"SUM",oBreak,,,,,,,,)
	TRFunction():New(oSection1:Cell("PR_5"),NIL,"SUM",oBreak,,,,,,,,)
	*/
	oSection1:SetLeftMargin(0)
	
Return oReport
//--------------------------------------------------------------------------
Static Function PrintReport(oReport)
	
	Local oSection1 := oReport:Section(1)
	Local _z         := 1
	Local _nN        := 0
	Local _sStatus   := ""
	cAliasAPC        := GetNextAlias()
	MakeSqlExp("DWRB2B01")
	
	aNota           := {}
	aItens          := {}
	aImpN           := {}
	aImpI           := {}
	print           := 1
	_prod           := ""
	_vend           := ""
	_cli            := ""

	cQuery1 := "SELECT C5_NUM                           " + ENTER
	cQuery1 += "     , C5_B2BPDID                       " + ENTER
	cQuery1 += "     , C5_EMISSAO                       " + ENTER
	cQuery1 += "     , C5_CLIENTE                       " + ENTER
	cQuery1 += "     , C5_NOMCLI                        " + ENTER
	cQuery1 += "     , A1_MUN                           " + ENTER
	cQuery1 += "     , (SELECT SUM(C6_VALOR)            " + ENTER
	cQuery1 += "		  FROM "+RetSqlName("SC6")+" SC6               " + ENTER
	cQuery1 += "		 WHERE "+RetSqlCond("SC6")+"      " + ENTER
	cQuery1 += "		   AND C6_NUM = C5_NUM ) VALOR  " + ENTER
	cQuery1 += "	  , C5_B2BSTAT                      " + ENTER
	cQuery1 += "	  , C5_B2BPAY                       " + ENTER
	cQuery1 += "	  , C5_VEND1 ROTA                       " + ENTER
	cQuery1 += "  FROM "+RetSqlName("SC5")+" SC5          " + ENTER
	cQuery1 += "     , "+RetSqlName("SA1")+" SA1          " + ENTER
	cQuery1 += "  WHERE "+RetSqlCond("SC5")+"  " + ENTER
	cQuery1 += "    AND "+RetSqlCond("SA1")+"  " + ENTER
	cQuery1 += "    AND A1_COD = C5_CLIENTE    " + ENTER
	cQuery1 += "    AND C5_B2BPDID <> ''       " + ENTER
	cQuery1 += " 	AND C5_EMISSAO BETWEEN '"+ Dtos(MV_PAR01)+ "' AND '"+ Dtos(MV_PAR02) +"'" + ENTER
	cQuery1 += " 	AND C5_NUM BETWEEN '"+ MV_PAR03 +"' AND '"+ MV_PAR04 +"'" + ENTER
	if MV_PAR05==1
		cQuery1 += " AND C5_NOTA = ''" + ENTER
		cQuery1 += " AND C5_LIBEROK = ''" + ENTER
	ElseIf MV_PAR05 == 2 
		cQuery1 += " AND (C5_LIBEROK = 'S' OR C5_B2BPAY = 'AP') " + ENTER
		cQuery1 += " AND C5_NOTA = ''" + ENTER
	ElseIf MV_PAR05 == 3
		cQuery1 += " 	AND C5_NOTA NOT LIKE '%XXX%'" + ENTER
		cQuery1 += " 	AND C5_NOTA <> ''" + ENTER
	ElseIf MV_PAR05 == 4
		cQuery1 += " 	AND C5_NOTA LIKE '%XXX%'" + ENTER
	Endif
		//cQuery1 += " GROUP BY 	ZZ1_CODCL, ZZ1_NOMCL, ZZ1_NUM, ZZ1_EMISS, ZZ2_NUMPED"
		cQuery1 += " ORDER BY C5_EMISSAO, C5_NUM"
		
			
		cQuery1 := ChangeQuery(cQuery1)
		DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery1), "_SC5", .F., .T.)	
		
			DbSelectArea("_SC5")
		DbGoTop()  

	While !Eof()
		
		Do Case
		Case Upper(Right(("_SC5")->C5_B2BPDID,1)) == "C"
			_sStatus := " Cópia/Canc. "
		Case  ("_SC5")->C5_B2BSTAT == "WMS"
			_sStatus := " Liberado "
		Case  ("_SC5")->C5_B2BSTAT == "NFS"
			_sStatus := " Fat. Parcial "
		Case  ("_SC5")->C5_B2BSTAT == "FAT"
			_sStatus := " Fat. Total "
		Case  ("_SC5")->C5_B2BSTAT == "ETR"
			_sStatus := " Saiu Entrega "
		Case  ("_SC5")->C5_B2BSTAT == "ENT"
			_sStatus := " Entregue "
		Case  ("_SC5")->C5_B2BSTAT == "CAN"
			_sStatus := " Cancelado "
		Otherwise
			If Empty(("_SC5")->C5_B2BPAY)
				_sStatus := " Aguard. Pag. "
			Elseif Alltrim(("_SC5")->C5_B2BPAY) == "AP"
				_sStatus := " Aberto " 
			Else
				_sStatus := "  " 
			EndIf		
		EndCase

		//adiciona os valores do arquivo de trabalho no array de impressao
		aadd(aNota, ("_SC5")->C5_NUM)                  //1
		aadd(aNota, ("_SC5")->C5_B2BPDID)              //2
		aadd(aNota, DtoC(Stod(("_SC5")->C5_EMISSAO)))  //3
		aadd(aNota, ("_SC5")->C5_CLIENTE)			   //4
		aadd(aNota, ("_SC5")->C5_NOMCLI)			   //5
		aadd(aNota, ("_SC5")->A1_MUN)				   //6
		aadd(aNota, ("_SC5")->VALOR)				   //7
		aadd(aNota, _sStatus)						   //8
		aadd(aNota, ("_SC5")->ROTA)					//9
		aadd(aImpN, aNota)
		
		aNota := {}
		print := 0
		
		oSection1:Cell("PR_1") :SetBlock({|| aImpN[_z,1] })
		oSection1:Cell("PR_2") :SetBlock({|| aImpN[_z,2] })
		oSection1:Cell("PR_3") :SetBlock({|| aImpN[_z,3] })
		oSection1:Cell("PR_4") :SetBlock({|| aImpN[_z,4] })
		oSection1:Cell("PR_5") :SetBlock({|| aImpN[_z,5] })
		oSection1:Cell("PR_6") :SetBlock({|| aImpN[_z,6] })
		oSection1:Cell("PR_7") :SetBlock({|| aImpN[_z,7] })
		oSection1:Cell("PR_8") :SetBlock({|| aImpN[_z,8] })
		oSection1:Cell("PR_9") :SetBlock({|| aImpN[_z,9] })
		
		For _nN := 1 To Len(aImpN)
			_z := _nN
			oSection1:Init()
			oSection1:PrintLine()
		next
		aImpN := {}
		aImpI := {}
		DbSelectArea("_SC5")
		dbskip()
	enddo
	dbclosearea("_SC5")
	oSection1:Finish()
Return
//--------------------------------------------------------------------------
Static Function _ValidPerg ()
	local _aRegsPerg := {}
	//                     PERGUNT                           _Tipo TAM DEC VALID F3     Opcoes                        Help
	//aadd (_aRegsPerg, {01, "Produto de                   ?", "C", 15, 0,  "",   "SB1", {},                           ""})
	//aadd (_aRegsPerg, {02, "Produto ate                  ?", "C", 15, 0,  "",   "SB1", {},                           ""})
	aadd (_aRegsPerg, {01, "Emissão de              ?", "D", 08, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {02, "Emissão ate             ?", "D", 08, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {03, "Pedido de               ?", "C", 09, 0,  "",   "SC5", {},                           ""})
	aadd (_aRegsPerg, {04, "Pedido ate              ?", "C", 09, 0,  "",   "SC5", {},                           ""})
	aadd (_aRegsPerg, {05, "Situacao     	  	    ?", "N", 01, 0,  "",   "   ", {'Em aberto','Liberados','Faturados', 'Cancelados','Todos'},    ""})
	
	U_ValPerg (cPerg, _aRegsPerg)
Return
