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
User Function DW_REET2()
	
	cPerg   := "DW_REET2"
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
		
	oReport := TReport():New("DW_REET2",cTitulo,cPerg,{|oReport| PrintReport(oReport)},"Este relatório ira imprimir os registros de reembolso de TTS.")
	oReport:SetTotalInLine(.F.)
	oReport:SetPortrait()
	oReport:ShowHeader()
	//oReport:EndPage()
	
	oSection1 := TRSection():New(oReport,"Reembolso TTS",{""})
	oSection1:SetTotalInLine(.F.)
	
	TRCell():New(oSection1,"CLIENTE"		,	,"Cliente"   	,    					,08,, {|| ARQ->Cliente						},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"GRP_VENDA"	    ,	,"G. Venda"	    ,  						,08,, {|| ARQ->Grupo_Venda					},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"NOME"			,	,"Nome"  		,						,20,, {|| ARQ->Nome 						},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"CNPK"			,	,"Cnpj"  		,						,20,, {|| ARQ->Cnpj 						},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"SEGMENTO"		,	,"Segmento"  		,					,20,, {|| ARQ->Segmento 						},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"CANAL"			,	,"Canal"  		,						,20,, {|| ARQ->Canal 						},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"NOTA"			,	,"Nota"  		,						,12,, {|| ARQ->Nota							},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"PRODUTO"		,	,"Produto"	   	,  						,10,, {|| ARQ->Produto						},"LEFT"  ,,,,,,,,.F.)
	
	TRCell():New(oSection1,"GRUPO"		,	,"Grupo_Desc"	   	,  						,10,, {|| ARQ->Grupo						},"LEFT"  ,,,,,,,,.F.)

	TRCell():New(oSection1,"EAN"		   ,	,"Ean"	   	,  				  			,16,, {|| ARQ->Ean				  			},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"DESCRICAO"		,	,"Descricao"	,  						,20,, {|| ARQ->Descricao					},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"QUANTIDADE"		,	,"Quant."	   	,"@E 9999"  		    ,06,, {|| ARQ->Quantidade					},"RIGHT" ,,,,,,,,.F.)
	TRCell():New(oSection1,"TOTAL_PROD"		,	,"Tot.Prod."	,"@E 999,999,999.99"  	,15,, {|| ARQ->Total_Produtos				},"RIGHT" ,,,,,,,,.F.)

	TRCell():New(oSection1,"EMISSAO"			,	,"Emissao"  	,				,18,, {|| ARQ->Emissao						},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"VENCIMENTO"			,	,"Vencto"  		,				,18,, {|| ARQ->Vencimento					},"LEFT"  ,,,,,,,,.F.)
	TRCell():New(oSection1,"Pagamento"			,	,"Pagto"  		,				,18,, {|| ARQ->Pagamento					},"LEFT"  ,,,,,,,,.F.)
	
		
	TRCell():New(oSection1,"TAB_NOTA"		,	,"Prc Tab Nota" ,"@E 999,999.9999"  	,15,, {|| nTab_Ref					},"RIGHT" ,,,,,,,,.F.)
	TRCell():New(oSection1,"TAB_REF"	    ,	,"Prc Tab Refe"	,"@E 999,999.9999"  	,15,, {|| nTab_Cli			    	},"RIGHT" ,,,,,,,,.F.)
	TRCell():New(oSection1,"ENCARGOS"	 	,	,"Encargos ","@E 999,999.9999"	    ,15,, {|| nEncargo2					},"RIGHT" ,,,,,,,,.F.)
	TRCell():New(oSection1,"REAL_ENCARGOS" ,  ,	"Real_Encargos","@E 999,999.9999"	    ,15,, {|| nEncargoR				},"RIGHT" ,,,,,,,,.F.)
	TRCell():New(oSection1,"ANT_ENCARGOS",  ,	"Ant_Encargos","@E 999,999.9999"	    ,15,, {|| nEncargo			},"RIGHT" ,,,,,,,,.F.)
	TRCell():New(oSection1,"TOT_REEMBOLSO"	,	,"Tot. Reemb."	,"@E 999,999.99"     	,15,, {|| nReembolso 				},"RIGHT" ,,,,,,,,.F.)
	TRCell():New(oSection1,"VAL_UNILEVER"	,	,"Val.Unilever"	,"@E 999,999.9999" 	    ,15,, {|| nTot_70				 	},"RIGHT" ,,,,,,,,.F.)
	TRCell():New(oSection1,"VAL_DIWIBOM"	,	,"Val.Diwibom"	,"@E 999,999.9999"	    ,15,, {|| nTot_30 					},"RIGHT" ,,,,,,,,.F.)

	TRFunction():New(oSection1:Cell("ENCARGOS")	,NIL,"SUM",,,"@E 999,999,999.99",,.T.,.F.,,,)
	TRFunction():New(oSection1:Cell("REAL_ENCARGOS")	,NIL,"SUM",,,"@E 999,999,999.99",,.T.,.F.,,,)
	TRFunction():New(oSection1:Cell("ANT_ENCARGOS")	,NIL,"SUM",,,"@E 999,999,999.99",,.T.,.F.,,,)
	TRFunction():New(oSection1:Cell("TOT_REEMBOLSO")	,NIL,"SUM",,,"@E 999,999,999.99",,.T.,.F.,,,)			
	TRFunction():New(oSection1:Cell("VAL_UNILEVER")	,NIL,"SUM",,,"@E 999,999,999.99",,.T.,.F.,,,)
	TRFunction():New(oSection1:Cell("VAL_DIWIBOM")	,NIL,"SUM",,,"@E 999,999,999.99",,.T.,.F.,,,)
	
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
	oSection1:Cell("GRUPO"):SetBorder("RIGHT",1,,.T.)
	oSection1:Cell("GRUPO"):SetBorder("RIGHT",1,,)	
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
	Local nTXCalc := ((1+mv_par09)^(mv_par10/360)-1)
	Local nTXCalcR := 0
	
	//---------------------CONSULTA DOS DADOS - SESSÃO 1
	
	/*
	84154954       A
	84154949       
	84154973       
	84157077       360
	
	*/
		
	cQuery := " SELECT D2_CLIENTE As Cliente, D2_LOJA as Loja, A1_GRPVEN as Grupo_Venda, A1_NOME as Nome, A1_CGC AS CNPJ, "
	cQuery += " B1_CODBAR AS Ean , CONVERT(DATE,E1_VENCTO) AS Vencimento, "
	cQuery += "	(SELECT CONVERT(DATE,MIN(E5_DATA)) FROM SE5010 SE5 WHERE SE5.D_E_L_E_T_ = '' AND SE5.E5_NUMERO = D2_DOC AND SE5.E5_PREFIXO = D2_SERIE AND SE5.E5_RECPAG ='R' AND SE5.E5_TIPODOC = 'VL') Pagamento, "
	cQuery += "	(SELECT X5_DESCRI FROM SX5010 SEG WHERE SEG.D_E_L_E_T_ = '' AND SEG.X5_TABELA = 'Z5' AND SEG.X5_CHAVE = SA1.A1_WTIPNEG) Segmento , "
	cQuery += "	(SELECT X5_DESCRI FROM SX5010 SEG WHERE SEG.D_E_L_E_T_ = '' AND SEG.X5_TABELA = 'ZE' AND SEG.X5_CHAVE = SA1.A1_CODCAN) Canal , "
	cQuery += "	D2_DOC as Nota, D2_SERIE as Serie, B1_SUBGPO as SGrupo, D2_COD as Produto, "
	cQuery += " D2_DESCRI as Descricao, D2_QUANT as Quantidade, (D2_QUANT*B1_QE) as Quant_Potes, D2_PRCVEN as Preco_Nota, D2_TOTAL as Total_Produtos, "
	cQuery += " D2_DESCON as Desconto_Aplicado, D2_CODPROM as Cad_Desconto, D2_DESIND as Indenizacao, CONVERT(DATE,D2_EMISSAO) AS Emissao, "
	cQuery += " DA1_PRCVEN as Prc_Tab_Ref,   DA1.DA1_CODTAB as Tab_Ref, 
	cQuery += " DA0.DA0_DESCRI as Nome_tab_ref, "
	cQuery += " DA0_1.DA0_CODTAB as Tab_Nota, "
	cQuery += " DA0_1.DA0_DESCRI as Nome_Tab_Nota, "
	cQuery += " E4_ENCARG As Perc_Encargo, "
	cQuery += " DA1_PRCVEN, D2_QUANT, D2_PRUNIT, "
	cQuery += " D2_PRUNIT  as Prc_Tab_Cli,  "
	cQuery += " Round((DA1_PRCVEN - D2_PRUNIT)*D2_QUANT,2) as Total_Reembolso, "
	cQuery += " Round((((DA1_PRCVEN - D2_PRUNIT )*D2_QUANT)*0.7),4) as Total_70, "
	cQuery += " Round((((DA1_PRCVEN - D2_PRUNIT )*D2_QUANT)*0.3),4) as Total_30, BM_DESC GRUPO "
	cQuery += " FROM " + RetSqlName("SD2") + " SD2, " 
	cQuery +=  RetSqlName("SA1") +" SA1, " 
	cQuery +=  RetSqlName("SB1") +" SB1, "
	cQuery +=  RetSqlName("DA1") +" DA1, "
	cQuery +=  RetSqlName("CC2") +" CC2, "
	cQuery +=  RetSqlName("SC5") +" SC5, "
	cQuery +=  RetSqlName("DA0") +" DA0, "
	cQuery +=  RetSqlName("DA0") +" DA0_1, "
	cQuery +=  RetSqlName("SE4") +" SE4, "
	cQuery +=  RetSqlName("SF2") +" SF2, "
	cQuery +=  RetSqlName("SBM") +" SBM, "
	cQuery +=  RetSqlName("SE1") +" SE1 "
	cQuery += " WHERE SD2.D_E_L_E_T_ = ' '	"
	cQuery += " AND SA1.D_E_L_E_T_ = ' ' "
	cQuery += " AND DA1.D_E_L_E_T_ = ' ' "
	cQuery += " AND SB1.D_E_L_E_T_ = ' ' "
	cQuery += " AND CC2.D_E_L_E_T_ = ' ' "
	cQuery += " AND DA0.D_E_L_E_T_ = ' ' "
	cQuery += " AND DA0_1.D_E_L_E_T_ = ' ' "
	cQuery += " AND SC5.D_E_L_E_T_ = ' ' "
	cQuery += " AND SE4.D_E_L_E_T_ = ' ' "
	cQuery += " AND SF2.D_E_L_E_T_ = ' ' "
	cQuery += " AND SBM.D_E_L_E_T_ = ' ' "
	cQuery += " AND SE1.D_E_L_E_T_ = ' ' "
	cQuery += " AND SA1.A1_FILIAL = '"+ xFilial("SA1") + "' "
	cQuery += " AND DA1.DA1_FILIAL= '"+ xFilial("DA1") + "' "
	cQuery += " AND SB1.B1_FILIAL = '"+ xFilial("SB1") + "' "
	cQuery += " AND CC2.CC2_FILIAL = '"+ xFilial("CC2") + "' "
	cQuery += " AND SD2.D2_FILIAL = '"+ xFilial("SD2") + "' "
	cQuery += " AND SE4.E4_FILIAL = '"+ xFilial("SE4") + "' "
	cQuery += " AND SE1.E1_FILIAL = '"+ xFilial("SE1") + "' "
	cQuery += " AND D2_CLIENTE = A1_COD	"
	cQuery += " AND D2_LOJA = A1_LOJA "
	cQuery += " AND B1_GRUPO = BM_GRUPO "
	cQuery += "  and SE4.E4_CODIGO = SF2.F2_COND "
	cQuery += " AND D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' and '"+DTOS(MV_PAR02)+"' "
	cQuery += " and D2_CF IN ('5405','5102') " //20201028 - Marchi - Adicionado CFOP 5102 cfe solicitado por Diogo Solic. 18637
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

    cQuery += " and SE1.E1_NUM = SF2.F2_DOC "
    cQuery += " and SE1.E1_PREFIXO = SF2.F2_SERIE "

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
			nEncargo2   :=  Round((nTXCalc) * (ARQ->D2_PRUNIT*ARQ->D2_QUANT),4) //(ARQ->DA1_PRCVEN/4*ARQ->D2_QUANT),4)
			
			If !empty(ARQ->Pagamento)
				_nDias := DateDiffDay(ARQ->Pagamento, ARQ->Emissao) - 20
				If _nDias > 0
					nTXCalcR := ((1+mv_par09)^(_nDias/360)-1)
				EndIf	
				nEncargoR := Round((nTXCalcR) * (ARQ->D2_PRUNIT*ARQ->D2_QUANT),4) //(ARQ->DA1_PRCVEN/4*ARQ->D2_QUANT),4)
			Else
			  	nEncargoR :=  nEncargo2
			Endif	
		Else
			nTab_Ref   := ARQ->DA1_PRCVEN
			nTab_Cli   := ARQ->D2_PRUNIT
			nReembolso := Round((ARQ->DA1_PRCVEN - D2_PRUNIT)*ARQ->D2_QUANT,2)
			nTot_70    := Round((((ARQ->DA1_PRCVEN - D2_PRUNIT )*ARQ->D2_QUANT)*0.7),4)
			nTot_30    := Round((((ARQ->DA1_PRCVEN - D2_PRUNIT )*ARQ->D2_QUANT)*0.3),4)
			nEncargo   := Round( (ARQ->Perc_Encargo/100) *  (ARQ->DA1_PRCVEN*ARQ->D2_QUANT),4)
			nEncargo2  := Round( (nTXCalc) * (ARQ->D2_PRUNIT*ARQ->D2_QUANT),4) //(ARQ->DA1_PRCVEN*ARQ->D2_QUANT),4)
			
			If !empty(ARQ->Pagamento)
				_nDias := DateDiffDay(ARQ->Pagamento, ARQ->Emissao) - 20
				If _nDias > 0
					nTXCalcR := ((1+mv_par09)^(_nDias/360)-1)
				EndIf	
				nEncargoR := Round( (Iif(VALTYPE(nTXCalcR) == "U",1,nTXCalcR)) * (ARQ->D2_PRUNIT*ARQ->D2_QUANT),4) //(ARQ->DA1_PRCVEN*ARQ->D2_QUANT),4)
			Else
			  	nEncargoR :=  nEncargo2
			Endif				
			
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
	AADD(_aRegsPerg,{09,"Indice Selic         	  ",	"N", 9, 3, "",   ""		, {},                           ""})
	AADD(_aRegsPerg,{10,"Dias Padrão           	  ",	"N", 4, 1, "",   ""		, {},                           ""})
	
	U_ValPerg (cPerg, _aRegsPerg)
	
Return
