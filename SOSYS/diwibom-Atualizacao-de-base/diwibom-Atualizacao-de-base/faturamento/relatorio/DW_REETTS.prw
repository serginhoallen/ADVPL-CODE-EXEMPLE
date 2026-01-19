#include 'totvs.ch'
#include "protheus.ch"
#include "report.ch"
#include "rwmake.ch"

/* ***********************************************************************
*********************** RELATÓRIO DE REEMBOLSO DE TTS ********************
**************************************************************************
***** DATA: 19/01/2015 ***************************************************
************************************************************************** */

/*
Data    Modificação

*/

// -------------------- FUNCAO PRINCIPAL
User Function DW_REETTS()
	
	cPerg   := "DW_REETTS"
	_ValidPerg()
	Pergunte(cPerg,.F.)
	
	oReport := ReportDef()
	oReport:PrintDialog()
	
Return

// -------------------- FUNCAO INTERNA
Static Function ReportDef()
	
	Local oReport
	Local oSection1
	Local oSection2
	Local oBreak
	Local cTitulo:='Relatório de Reembolso de TTS'
	
	
	oReport := TReport():New("DW_REETTS",cTitulo,cPerg,{|oReport| PrintReport(oReport)},"Este relatório ira imprimir os registros de reembolso de TTS.")
	oReport:SetTotalInLine(.F.)
	oReport:SetPortrait()
	oReport:ShowHeader()
	//oReport:EndPage()
	
	oSection1 := TRSection():New(oReport,"Reembolso TTS",{""})
	oSection1:SetTotalInLine(.F.)
	
	TRCell():New(oSection1,"CLIENTE"		,	,"Cliente"   	,    					,08,, {|| ARQ->Cliente						},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"GRP_VENDA"	    ,	,"G. Venda"	    ,  						,08,, {|| ARQ->Grupo_Venda					},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"NOME"			,	,"Nome"  		,						,20,, {|| ARQ->Nome 						},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"NOTA"			,	,"Nota"  		,						,12,, {|| ARQ->Nota							},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"PRODUTO"		,	,"Produto"	   	,  						,10,, {|| ARQ->Produto						},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"DESCRICAO"		,	,"Descricao"	,  						,20,, {|| ARQ->Descricao					},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"QUANTIDADE"		,	,"Quant."	   	,"@E 9999"  		    ,06,, {|| ARQ->Quantidade					},"RIGHT" ,,,,,,,,.F.)
	TRCell():New(oSection1,"TOTAL_PROD"		,	,"Tot.Prod."	,"@E 999,999,999.99"  	,15,, {|| ARQ->Total_Produtos				},"RIGHT" ,,,,,,,,.F.)
	
	TRCell():New(oSection1,"TAB_NOTA"		,	,"Prc Tab Nota" ,"@E 999,999.9999"  	,15,, {|| nTab_Ref					},"RIGHT" ,,,,,,,,.F.)
	TRCell():New(oSection1,"TAB_REF"	    ,	,"Prc Tab Refe"	,"@E 999,999.9999"  	,15,, {|| nTab_Cli			    	},"RIGHT" ,,,,,,,,.F.)
	TRCell():New(oSection1,"TOT_REEMBOLSO"	,	,"Tot. Reemb."	,"@E 999,999.99"     	,15,, {|| nReembolso 				},"RIGHT" ,,,,,,,,.F.)
	TRCell():New(oSection1,"VAL_UNILEVER"	,	,"Val.Unilever"	,"@E 999,999.9999" 	    ,15,, {|| nTot_70				 	},"RIGHT" ,,,,,,,,.F.)
	TRCell():New(oSection1,"VAL_DIWIBOM"	,	,"Val.Diwibom"	,"@E 999,999.9999"	    ,15,, {|| nTot_30 					},"RIGHT" ,,,,,,,,.F.)
	TRCell():New(oSection1,"ENCARGOS"	    ,	,"Encargos"   	,"@E 999,999.9999"	    ,15,, {|| nEncargo					},"RIGHT" ,,,,,,,,.F.)


	TRFunction():New(oSection1:Cell("TOT_REEMBOLSO")	,NIL,"SUM",,,"@E 999,999,999.99",,.T.,.F.,,,)			
	TRFunction():New(oSection1:Cell("VAL_UNILEVER")	,NIL,"SUM",,,"@E 999,999,999.99",,.T.,.F.,,,)
	TRFunction():New(oSection1:Cell("VAL_DIWIBOM")	,NIL,"SUM",,,"@E 999,999,999.99",,.T.,.F.,,,)
	TRFunction():New(oSection1:Cell("ENCARGOS")	,NIL,"SUM",,,"@E 999,999,999.99",,.T.,.F.,,,)
	
	//seta bordas no cabeçalho e nos itens
	oSection1:Cell("CLIENTE"):SetBorder("RIGHT",1,,.T.)
	oSection1:Cell("CLIENTE"):SetBorder("RIGHT",1,,)
	oSection1:Cell("GRP_VENDA"):SetBorder("RIGHT",1,,.T.)
	oSection1:Cell("GRP_VENDA"):SetBorder("RIGHT",1,,)
	oSection1:Cell("NOME"):SetBorder("RIGHT",1,,.T.)
	oSection1:Cell("NOME"):SetBorder("RIGHT",1,,)
	oSection1:Cell("NOTA"):SetBorder("RIGHT",1,,.T.)
	oSection1:Cell("NOTA"):SetBorder("RIGHT",1,,)
	//oSection1:Cell("SUBGRUPO"):SetBorder("RIGHT",1,,.T.)
	//oSection1:Cell("SUBGRUPO"):SetBorder("RIGHT",1,,)
	oSection1:Cell("PRODUTO"):SetBorder("RIGHT",1,,.T.)
	oSection1:Cell("PRODUTO"):SetBorder("RIGHT",1,,)
	oSection1:Cell("DESCRICAO"):SetBorder("RIGHT",1,,.T.)
	oSection1:Cell("DESCRICAO"):SetBorder("RIGHT",1,,)
	oSection1:Cell("QUANTIDADE"):SetBorder("RIGHT",1,,.T.)
	oSection1:Cell("QUANTIDADE"):SetBorder("RIGHT",1,,)
	//oSection1:Cell("QNT_POTES"):SetBorder("RIGHT",1,,.T.)
	//oSection1:Cell("QNT_POTES"):SetBorder("RIGHT",1,,)
	oSection1:Cell("TOTAL_PROD"):SetBorder("RIGHT",1,,.T.)
	oSection1:Cell("TOTAL_PROD"):SetBorder("RIGHT",1,,)
	//oSection1:Cell("CAD_DESCONTO"):SetBorder("RIGHT",1,,.T.)
	//oSection1:Cell("CAD_DESCONTO"):SetBorder("RIGHT",1,,)
	//oSection1:Cell("INDENIZACAO"):SetBorder("RIGHT",1,,.T.)
	//oSection1:Cell("INDENIZACAO"):SetBorder("RIGHT",1,,)
	//oSection1:Cell("VP_POTE"):SetBorder("RIGHT",1,,.T.)
	//oSection1:Cell("VP_POTE"):SetBorder("RIGHT",1,,)
	//oSection1:Cell("VPT_REF_POTE"):SetBorder("RIGHT",1,,.T.)
	//oSection1:Cell("VPT_REF_POTE"):SetBorder("RIGHT",1,,)
	oSection1:Cell("TAB_NOTA"):SetBorder("RIGHT",1,,.T.)
	oSection1:Cell("TAB_NOTA"):SetBorder("RIGHT",1,,)
	oSection1:Cell("TAB_REF"):SetBorder("RIGHT",1,,.T.)
	oSection1:Cell("TAB_REF"):SetBorder("RIGHT",1,,)
	oSection1:Cell("TOT_REEMBOLSO"):SetBorder("RIGHT",1,,.T.)
	oSection1:Cell("TOT_REEMBOLSO"):SetBorder("RIGHT",1,,)
	oSection1:Cell("VAL_UNILEVER"):SetBorder("RIGHT",1,,.T.)
	oSection1:Cell("VAL_UNILEVER"):SetBorder("RIGHT",1,,)
	oSection1:Cell("VAL_DIWIBOM"):SetBorder("RIGHT",1,,.T.)
	oSection1:Cell("VAL_DIWIBOM"):SetBorder("RIGHT",1,,)
	
	
	//SESSÃO 2 - tabela clientes
	oSection2 := TRSection():New(oReport,"Resumo",{""})
	oSection2:SetTotalInLine(.F.)
	//New(oParent,cName,cAlias,cTitle,cPicture,nSize,lPixel,bBlock,cAlign,lLineBreak,cHeaderAlign,lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
	TRCell():New(oSection2,"S2_CLIENTE"	, ,"Cliente"		    ,	   					,10,/*lPixel*/,{|| aCliente[i][1]	},"LEFT" ,,,,,,,,.T.)
	TRCell():New(oSection2,"S2_LOJA"	, ,"Loja"			    ,  	   					,02,/*lPixel*/,{|| aCliente[i][2]  	},"LEFT" ,,,,,,,,.T.)
	TRCell():New(oSection2,"S2_NOME"	, ,"Nome"			    ,  	   					,30,/*lPixel*/,{|| aCliente[i][3]  	},"LEFT" ,,,,,,,,.T.)
	TRCell():New(oSection2,"S2_07"		, ,"Cremosíssimo (07)"	, "@E 999,999,999.99"  	,20,/*lPixel*/,{|| aCliente[i][4]  	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"S2_41"		, ,"Sorvet. 1,5L (41)"  , "@E 999,999,999.99"   ,20,/*lPixel*/,{|| aCliente[i][5]  	},"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection2,"S2_39"		, ,"Blast 1L (39)"		, "@E 999,999,999.99" 	,20,/*lPixel*/,{|| aCliente[i][6]	},"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection2,"S2_22"		, ,"Yogo 0,4L (22)"		, "@E 999,999,999.99" 	,20,/*lPixel*/,{|| aCliente[i][7] 	},"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection2,"S2_37"		, ,"Light 1L (37)"		, "@E 999,999,999.99"   ,20,/*lPixel*/,{|| aCliente[i][8]  	},"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection2,"S2_40"		, ,"3 Sel. 1,5L (40)"	, "@E 999,999,999.99"	,20,/*lPixel*/,{|| aCliente[i][9]	},"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection2,"S2_TOTAL"	, ,"Total"			    , "@E 999,999,999.99"	,20,/*lPixel*/,{|| _nTotal          },"RIGHT",,"RIGHT",,,,,,.T.)
	
	
	TRFunction():New(oSection2:Cell("S2_TOTAL")	,NIL,"SUM",,,"@E 999,999,999.99",,.T.,.F.,,,)
	
Return oReport

// -------------------- FUNCAO INTERNA
Static Function PrintReport(oReport)
	Local oSection1 := oReport:Section(1)
	Local oSection2 := oReport:Section(2)
	
	
	//---------------------CONSULTA DOS DADOS - SESSÃO 1
	
	/*
	84154954       
	84154949       
	84154973       
	84157077       
	*/
	cQuery := " SELECT D2_CLIENTE As Cliente, D2_LOJA as Loja, A1_GRPVEN as Grupo_Venda, A1_NOME as Nome, D2_DOC as Nota, D2_SERIE as Serie, B1_SUBGPO as SGrupo, D2_COD as Produto, "
	cQuery += " D2_DESCRI as Descricao, D2_QUANT as Quantidade, (D2_QUANT*B1_QE) as Quant_Potes, D2_PRCVEN as Preco_Nota, D2_TOTAL as Total_Produtos, "
	cQuery += " D2_DESCON as Desconto_Aplicado, D2_CODPROM as Cad_Desconto, D2_DESIND as Indenizacao, D2_EMISSAO AS Emissao, "
	cQuery += " DA1_PRCVEN as Prc_Tab_Ref,   DA1.DA1_CODTAB as Tab_Ref,
	cQuery += " DA0.DA0_DESCRI as Nome_tab_ref,
	cQuery += " DA0_1.DA0_CODTAB as Tab_Nota,
	cQuery += " DA0_1.DA0_DESCRI as Nome_Tab_Nota,
	cQuery += " E4_ENCARG As Perc_Encargo,
	cQuery += " DA1_PRCVEN, D2_QUANT, D2_PRUNIT, "
	cQuery += " D2_PRUNIT  as Prc_Tab_Cli,  "
	cQuery += " Round((DA1_PRCVEN - D2_PRUNIT)*D2_QUANT,2) as Total_Reembolso, "
	cQuery += " Round((((DA1_PRCVEN - D2_PRUNIT )*D2_QUANT)*0.7),4) as Total_70, "
	cQuery += " Round((((DA1_PRCVEN - D2_PRUNIT )*D2_QUANT)*0.3),4) as Total_30 "
	cQuery += " FROM " + RetSqlName("SD2") + " SD2, " 
	cQuery +=  RetSqlName("SA1") +" SA1, " 
	cQuery +=  RetSqlName("SB1") +" SB1, "
	cQuery +=  RetSqlName("DA1") +" DA1, "
	cQuery +=  RetSqlName("CC2") +" CC2, "
	cQuery +=  RetSqlName("SC5") +" SC5, "
	cQuery +=  RetSqlName("DA0") +" DA0, "
	cQuery +=  RetSqlName("DA0") +" DA0_1, "
	cQuery +=  RetSqlName("SE4") +" SE4, "
	cQuery +=  RetSqlName("SF2") +" SF2 "
	cQuery += " WHERE SD2.D_E_L_E_T_ = ' '	"
	cQuery += " AND SA1.D_E_L_E_T_ = ' ' "
	cQuery += " AND DA1.D_E_L_E_T_ = ' ' "
	cQuery += " AND SB1.D_E_L_E_T_ = ' ' "
	cQuery += " AND CC2.D_E_L_E_T_ = ' ' "
	cQuery += " AND DA0.D_E_L_E_T_ = ' ' "
	cQuery += " AND SC5.D_E_L_E_T_ = ' ' "
	cQuery += " AND SE4.D_E_L_E_T_ = ' ' "
	cQuery += " AND SF2.D_E_L_E_T_ = ' ' "
	cQuery += " AND SA1.A1_FILIAL = '"+ xFilial("SA1") + "' "
	cQuery += " AND DA1.DA1_FILIAL= '"+ xFilial("DA1") + "' "
	cQuery += " AND SB1.B1_FILIAL = '"+ xFilial("SB1") + "' "
	cQuery += " AND CC2.CC2_FILIAL = '"+ xFilial("CC2") + "' "
	cQuery += " AND SD2.D2_FILIAL = '"+ xFilial("SD2") + "' "
	cQuery += " AND SE4.E4_FILIAL = '"+ xFilial("SE4") + "' "
	cQuery += " AND D2_CLIENTE = A1_COD	"
	cQuery += " AND D2_LOJA = A1_LOJA "
	cQuery += "  and SE4.E4_CODIGO = SF2.F2_COND "
	cQuery += " AND D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' and '"+DTOS(MV_PAR02)+"' "
	cQuery += " and D2_CF IN ('5405') "
	//cQuery += " AND D2_GRUPO IN ('0002','0003')"
	If !Empty(mv_par04)
		cQuery += " AND D2_GRUPO  IN "+FORMATIN(alltrim(mv_par04), ";")
	Endif
	if !Empty(mv_par05)
		cQuery += " AND B1_SUBGPO  IN "+FORMATIN(alltrim(mv_par05), ";")
	Endif
	
	//20171207
	If !Empty(mv_par07) .and. !Empty(mv_par08)
		cQuery += " AND D2_DOC BETWEEN '"+MV_PAR07+"' and '"+MV_PAR08+"' "
	Endif
	
	cQuery += " AND A1_GRPVEN = '"+MV_PAR03+"' "
	cQuery += " AND CC2_CODMUN = A1_COD_MUN and CC2_EST = A1_EST "
	
	cQuery += " and SC5.C5_NUM = SD2.D2_PEDIDO  "
    cQuery += " and SC5.C5_FILIAL = SD2.D2_FILIAL "
    
    cQuery += " and SF2.F2_FILIAL = SD2.D2_FILIAL "
    cQuery += " and SF2.F2_DOC = SD2.D2_DOC "
    cQuery += " and SF2.F2_SERIE = SD2.D2_SERIE "
    cQuery += " and SF2.F2_CLIENTE = SD2.D2_CLIENTE "
    cQuery += " and SF2.F2_LOJA = SD2.D2_LOJA "
     
     
	//cQuery += " AND DA1_CODTAB = '"+mv_par04+"' "
	
	//20150521 - alterado para buscar a tabela refenreica do TSS
	/*cQuery += " AND DA1_CODTAB = (select DA0_CODTTS
	cQuery += " 		 from "+RetSqlName("DA1")+" D1, "+RetSQlName("DA0")+" D0 "
	cQuery += "			 where D1.DA1_CODPRO = D2_COD "
	cQuery += "					 and D1.D_E_L_E_T_ = ''  "
	cQuery += "					 and D0.D_E_L_E_T_ = '' "
	cQuery += "					 and D0.DA0_CODTAB = D1.DA1_CODTAB "
	cQuery += "					 and D0.DA0_DATDE <= D2_EMISSAO and D0.DA0_DATATE >= D2_EMISSAO "
	cQuery += "					 and D0.DA0_CODTTS <> ' ' "
	cQuery += "					 ) "*/
	//20150522 - alterado para buscar a tabela do pedido
	cQuery += " AND DA1_CODTAB = (select (CASE WHEN CC2_PRACA = 'S' THEN DA0_CODPRA ELSE DA0_CODTTS END) " 
	cQuery += " 			 FROM "+RetSqlName("DA0")+" DA0 "
	cQuery += " 			 where DA0_CODTAB  = SC5.C5_TABELA "
	cQuery += " 			 and DA0.D_E_L_E_T_ = ' ')   " "
    cQuery += " AND DA1_CODPRO = D2_COD "
	cQuery += " AND B1_COD = D2_COD	"
	cQuery += " and DA0.D_E_L_E_T_ = ' ' "
    cQuery += " and DA0.DA0_CODTAB = DA1.DA1_CODTAB "
    cQuery += " and DA0.DA0_FILIAL = DA1.DA1_FILIAL "
    
    cQuery += "  and DA0_1.D_E_L_E_T_ = ' '
    cQuery += "  and DA0_1.DA0_CODTAB = SC5.C5_TABELA "
      
	cQuery += " ORDER BY A1_NOME, D2_CLIENTE, D2_COD, D2_ITEM "
	
	dbUseArea( .T.,"TOPCONN", TCGENQRY(,,cQuery),"ARQ", .F., .T.)
	
	oReport:SetTitle("Relatório de Reembolso de TTS - Perído de "+DTOC(mv_par01)+ " ate "+ DTOC(mv_par02))
	oReport:SetMeter(ARQ->(LastRec()))
	
	oSection1:Init()
	oSection1:SetHeaderSection(.T.)
	
	aCliente:={} //para seção 2
	While !eof ()
		//tratamento para o periodo onde os produtos foram vendidos em unidades ao invés do fardo. Então para essas notas, o preço de tabela é dividido por 4
		If (alltrim(ARQ->Produto) $ "84154954/84154949/84154973/84157077" .and.  (  ARQ->Emissao >= '20150901' .and. ARQ->Emissao <= '20150927')) ;
			.or. (alltrim(ARQ->Produto) $ "548106" .and.  (  ARQ->Emissao >= '20160425' .and. ARQ->Emissao <= '20160525'))
			nTab_Ref   := (ARQ->DA1_PRCVEN/4)
			nTab_Cli   := ARQ->D2_PRUNIT
			nReembolso := Round(((ARQ->DA1_PRCVEN/4) - D2_PRUNIT)*ARQ->D2_QUANT,2)
			nTot_70    := Round(((((ARQ->DA1_PRCVEN/4) - D2_PRUNIT )*ARQ->D2_QUANT)*0.7),4)
			nTot_30    := Round(((((ARQ->DA1_PRCVEN/4) - D2_PRUNIT )*ARQ->D2_QUANT)*0.3),4)
			nEncargo   :=  Round((ARQ->Perc_Encargo/100) * ARQ->DA1_PRCVEN/4*ARQ->D2_QUANT,4)
		Else
			nTab_Ref   := ARQ->DA1_PRCVEN
			nTab_Cli   := ARQ->D2_PRUNIT
			nReembolso := Round((ARQ->DA1_PRCVEN - D2_PRUNIT)*ARQ->D2_QUANT,2)
			nTot_70    := Round((((ARQ->DA1_PRCVEN - D2_PRUNIT )*ARQ->D2_QUANT)*0.7),4)
			nTot_30    := Round((((ARQ->DA1_PRCVEN - D2_PRUNIT )*ARQ->D2_QUANT)*0.3),4)
			nEncargo   := Round( (ARQ->Perc_Encargo/100) *  ARQ->DA1_PRCVEN*ARQ->D2_QUANT,4)
		Endif
		
		If mv_par06 == 2 // não considera negativos  
			If nReembolso < 0 
				nReembolso :=0
				nTot_70 := 0
				nTot_30 := 0
			Endif
		Endif
		
		
		oSection1:PrintLine()
		
		_nPos := ascan(aCliente , { |x| x[1] == ARQ->Cliente} )
		If _nPos == 0
			//Cliente - loja - nome - 07, 41, 39, 22, 37, 40		// 07;41;39;22;37;40
			aTemp := {ARQ->Cliente,ARQ->Loja ,ARQ->Nome , 0, 0, 0 ,0 , 0, 0 }
			
			if Alltrim(ARQ->Sgrupo) == '07'
				aTemp[4] += nTot_70
			elseif	Alltrim(ARQ->Sgrupo) == '41'
				aTemp[5]+= nTot_70
			elseif	Alltrim(ARQ->Sgrupo) == '39'
				aTemp[6]+= nTot_70
			elseif	Alltrim(ARQ->Sgrupo) == '22'
				aTemp[7]+= nTot_70
			elseif	Alltrim(ARQ->Sgrupo) == '37'
				aTemp[8]+= nTot_70
			elseif	Alltrim(ARQ->Sgrupo) == '40'
				aTemp[9]+= nTot_70
			endif
			
			
			aadd(aCliente ,aTemp)
			
		Else
			if Alltrim(ARQ->Sgrupo) == '07'
				aCliente[_nPos][4]+= nTot_70
			elseif	Alltrim(ARQ->Sgrupo) == '41'
				aCliente[_nPos][5]+= nTot_70
			elseif	Alltrim(ARQ->Sgrupo) == '39'
				aCliente[_nPos][6]+= nTot_70
			elseif	Alltrim(ARQ->Sgrupo) == '22'
				aCliente[_nPos][7]+= nTot_70
			elseif	Alltrim(ARQ->Sgrupo) == '37'
				aCliente[_nPos][8]+= nTot_70
			elseif	Alltrim(ARQ->Sgrupo) == '40'
				aCliente[_nPos][9]+= nTot_70
			endif
		Endif
	
		dbselectarea("ARQ")
		dbskip()
		oReport:IncMeter()
		
	enddo
	dbselectarea("ARQ")
	DBCloseArea()
	
	oSection1:Finish()
	
	dbselectarea("TRA")
	DBCloseArea()
	
	
	oSection2:Init()
	oSection2:SetHeaderSection(.T.)
	For i:=1 to len (aCliente)
	
		
		_nTotal := aCliente[i][4]+aCliente[i][5]+aCliente[i][6]+aCliente[i][7]+aCliente[i][8]+aCliente[i][9]
		oSection2:PrintLine()
		
	Next
	oSection2:Finish()
	
	
	
	//	oReport:IncMeter()
	
	
	/*
	//---------------------CONSULTA DOS DADOS - SESSÃO 2
	cQuery := " SELECT D2_CLIENTE As Cliente, D2_LOJA as Loja,A1_NOME as Nome, B1_SUBGPO as Subgrupo,  "
	cQuery += " SUM(ROUND((((DA1_PRCVEN -D2_PRUNIT )*D2_QUANT)*0.7),2)) as Total_70, Sum((D2_QUANT*B1_QE)) as Quant_Potes "
	cQuery += " FROM " + RetSqlName("SD2") + " SD2, " + RetSqlName("SA1") +" SA1, " + RetSqlName("SB1") +" SB1, "+ RetSqlName("DA1") +" DA1 "
	cQuery += " WHERE SD2.D_E_L_E_T_ = ' '	"
	cQuery += " AND SA1.D_E_L_E_T_ = ' ' "
	cQuery += " AND DA1.D_E_L_E_T_ = ' ' "
	cQuery += " AND SB1.D_E_L_E_T_ = ' ' "
	cQuery += " AND SA1.A1_FILIAL = '"+ xFilial("SA1") + "' "
	cQuery += " AND DA1.DA1_FILIAL= '"+ xFilial("DA1") + "' "
	cQuery += " AND SB1.B1_FILIAL = '"+ xFilial("SB1") + "' "
	cQuery += " AND SD2.D2_FILIAL = '"+ xFilial("SD2") + "' "
	cQuery += " AND D2_CLIENTE = A1_COD	"
	cQuery += " AND D2_LOJA = A1_LOJA "
	cQuery += " AND D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' and '"+DTOS(MV_PAR02)+"' "
	//cQuery += " AND D2_GRUPO IN ('0002','0003')"
	cQuery += " AND D2_GRUPO  IN "+FORMATIN(mv_par05, ";")
	cQuery += " AND B1_SUBGPO  IN "+FORMATIN(mv_par06, ";")
	cQuery += " AND A1_GRPVEN = '"+MV_PAR03+"' "
	cQuery += " AND DA1_CODTAB = '"+mv_par04+"' "
	cQuery += " AND DA1_CODPRO = D2_COD "
	cQuery += " AND B1_COD = D2_COD	"
	cQuery += " GROUP BY D2_CLIENTE, D2_LOJA ,A1_NOME, B1_SUBGPO "
	cQuery += " ORDER BY D2_CLIENTE, D2_LOJA ,A1_NOME, B1_SUBGPO "
	
	dbUseArea( .T.,"TOPCONN", TCGENQRY(,,cQuery),"TRA", .F., .T.)
	
	//Cria array de clientes
	While !eof ()
		
		_nPos := ascan(aCliente , { |x| x[1] == TRA->Cliente} )
		If _nPos == 0
			//Cliente - loja - nome - 07, 41, 39, 22, 37, 40		// 07;41;39;22;37;40
			aTemp := {TRA->Cliente,TRA->Loja ,TRA->Nome , 0, 0, 0 ,0 , 0, 0 }
			
			if Alltrim(TRA->Subgrupo) == '07'
				aTemp[4] += TRA->Total_70
			elseif	Alltrim(TRA->Subgrupo) == '41'
				aTemp[5]+= TRA->Total_70
			elseif	Alltrim(TRA->Subgrupo) == '39'
				aTemp[6]+= TRA->Total_70
			elseif	Alltrim(TRA->Subgrupo) == '22'
				aTemp[7]+= TRA->Total_70
			elseif	Alltrim(TRA->Subgrupo) == '37'
				aTemp[8]+= TRA->Total_70
			elseif	Alltrim(TRA->Subgrupo) == '40'
				aTemp[9]+= TRA->Total_70
			endif
			
			
			aadd(aCliente ,aTemp)
			
		Else
			if Alltrim(TRA->Subgrupo) == '07'
				aCliente[_nPos][4]+= TRA->Total_70
			elseif	Alltrim(TRA->Subgrupo) == '41'
				aCliente[_nPos][5]+= TRA->Total_70
			elseif	Alltrim(TRA->Subgrupo) == '39'
				aCliente[_nPos][6]+= TRA->Total_70
			elseif	Alltrim(TRA->Subgrupo) == '22'
				aCliente[_nPos][7]+= TRA->Total_70
			elseif	Alltrim(TRA->Subgrupo) == '37'
				aCliente[_nPos][8]+= TRA->Total_70
			elseif	Alltrim(TRA->Subgrupo) == '40'
				aCliente[_nPos][9]+= TRA->Total_70
			endif
		Endif
		
		dbselectarea("TRA")
		dbskip()
	enddo
	dbselectarea("TRA")
	DBCloseArea()
	
	For i:=1 to len (aCliente)
		oSection2:Init()
		oSection2:SetHeaderSection(.T.)
		
		_nTotal := aCliente[i][4]+aCliente[i][5]+aCliente[i][6]+aCliente[i][7]+aCliente[i][8]+aCliente[i][9]
		oSection2:PrintLine()
		
	Next
	oSection2:Finish()
	*/
	//oReport:IncMeter()
Return

//---------------------- PERGUNTAS

Static Function _ValidPerg ()
	local _aRegsPerg := {}
	
	//                     PERGUNT                     TIPO TAM DEC VALID F3     Opcoes                        Help
	AADD(_aRegsPerg,{01,"Periodo de  	          ", 	"D", 8, 0, "",   ""		, {},                           ""})
	AADD(_aRegsPerg,{02,"Período até         	  ",	"D", 8, 0, "",   ""		, {},                           ""})
	AADD(_aRegsPerg,{03,"Grupo de Venda           ",	"C", 6, 0, "",   "ACY"	, {},                           ""})
	//AADD(_aRegsPerg,{05,"Tabela Referencia        ",	"C", 3, 0, "",   "DA0"	, {},                           ""})
	AADD(_aRegsPerg,{04,"Grupos                   ",	"C",30, 0, "",   "   "	, {}, "Informa separados por ;   "})
	AADD(_aRegsPerg,{05,"Sub Grupos               ",	"C",30, 0, "",   "   "	, {}, "Informa separados por ;   "})
	AADD(_aRegsPerg,{06,"Considerar Negativos     ",	"N",30, 0, "",   "   "	, {"Sim","Nao"}, })
	AADD(_aRegsPerg,{07,"Notas  de  	          ", 	"C", 9, 0, "",   ""		, {},                           ""})
	AADD(_aRegsPerg,{08,"Notas até           	  ",	"C", 9, 0, "",   ""		, {},                           ""})
	
	U_ValPerg (cPerg, _aRegsPerg)
	
Return