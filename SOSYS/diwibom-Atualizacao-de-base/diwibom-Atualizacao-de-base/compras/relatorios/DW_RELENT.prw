#include "protheus.ch"
#include "report.ch"    
#include "topconn.ch"    
#INCLUDE "COLORS.CH"
#INCLUDE "TBICONN.CH"
#include "rwmake.ch"

User Function DW_RELENT()
Local oReport
Local oSection1
Local oSection2
Local oBreak
Local aItens := {}
Local aImpC := {}
Local aImpI := {}
Local z := 1
Local y := 1
local aTotal := {}
cPerg := "DW_RELENT"

If TRepInUse()        
	_validPerg()        
	Pergunte(cPerg,.T.)	
	oReport := ReportDef()
	oReport:PrintDialog()	
EndIf
Return

Static Function ReportDef()
	Local oReport
	Local oSection1
	Local oSection2
	Local oBreak
	Local oBreak2
	
	oReport := TReport():New("DW_RELENT","Relatorio de Compras por Fornecedor","DW_RELENT",{|oReport| PrintReport(oReport)},"Relatorio de Compras por Fornecedor")
	oReport:SetPortrait()//LandScape() 
	oReport:SetTotalInLine(.T.) 
	
	//NOTAS
	oSection1 := TRSection():New(oReport,"Fornecedores",{"SF1"})
	
	TRCell():New(oSection1,"NF_SERIE"," ","Serie",/*Picture*/,2,/*lPixel*/,{|| aImpN[z,1] },"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"NF_DOC"," ","Documento",/*Picture*/,6,/*lPixel*/,{|| aImpN[z,2] },"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"NF_EMISSAO"," ","Emissao",/*Picture*/,8,/*lPixel*/,{|| aImpN[z,3] },"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"NF_FOR"," ","Fornecedor",/*Picture*/,8,/*lPixel*/,{|| aImpN[z,4] },"LEFT",,,,,,,,.T.)
	
	oSection1:Cell("NF_FOR"):Hide()
	oSection1:Cell("NF_FOR"):HideHeader()
	
	oBreak := TRBreak():New(oSection1,oSection1:Cell("NF_FOR"),"Nome do Fornecedor")
//	oSection1:SetLeftMargin(1)
	
	//ITENS
	oSection2 := TRSection():New(oSection1,"Itens",{"SD1"})
//	oSection2:SetLeftMargin(20)		
	
	TRCell():New(oSection2,"IT_COD"," ","Código",/*Picture*/,10,/*lPixel*/,{|| aImpI[x,3] },"LEFT")
	TRCell():New(oSection2,"IT_DESC"," ","Descrição",/*Picture*/,40,/*lPixel*/,{|| aImpI[x,4] },"LEFT")
	TRCell():New(oSection2,"IT_QUANT"," ","Quant.","@E 999,999.99",10,/*lPixel*/,{|| aImpI[x,5] },"CENTER")
	TRCell():New(oSection2,"IT_PRCVEN"," ","Vlr Unit.","@E 999,999.99",10,/*lPixel*/,{|| aImpI[x,6] },"CENTER")
	TRCell():New(oSection2,"IT_TOTAL"," ","Total","@E 999,999.99",15,/*lPixel*/,{|| aImpI[x,7] },"CENTER")
	TRCell():New(oSection2,"IT_SERIE"," ","Serie",/*Picture*/,10,/*lPixel*/,{|| aImpI[x,1] },"LEFT") 
	TRCell():New(oSection2,"IT_DOC"," ","Documento",/*Picture*/,10,/*lPixel*/,{|| aImpI[x,2] },"LEFT")
    
    oSection2:Cell("IT_SERIE"):Hide()
    oSection2:Cell("IT_DOC"):Hide()
    oSection2:Cell("IT_SERIE"):HideHeader()
    oSection2:Cell("IT_DOC"):HideHeader()
    
	oBreak2 := TRBreak():New(oSection2,oSection2:Cell("IT_DOC"),"") 
	
	oSection2:SetTotalText("Totais da Nota")
	
	TRFunction():New(oSection2:Cell("IT_TOTAL")		,NIL,"SUM",NIL,"Total Venda   ","@E 999,999,999.99",NIL, .T., .F.)
	TRFunction():New(oSection2:Cell("IT_QUANT")		,NIL,"SUM",NIL,"Total Qtd     ","@E 999,999,999.99",NIL, .T., .F.)
      
Return oReport

Static Function PrintReport(oReport)

Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local _cQuery := "" 

MakeSqlExp("DW_RELENT")    
z := 1
y := 1 
aNota := {}
aItens := {}
aImpN := {}
aImpI := {}
_cliente := ""
_nota := "" 
_i := 0 

_cQuery := " SELECT F1_FORNECE, F1_DOC, F1_SERIE, F1_EMISSAO "
_cQuery += " FROM "+RetSqlName("SF1")+" SF1 "
_cQuery += " WHERE SF1.D_E_L_E_T_ = '' "
_cQuery += "   AND F1_FILIAL = '" + xfilial ("SF1") + "' "
_cQuery += "   AND F1_EMISSAO BETWEEN '"+ dtos(mv_par01) + "' AND '" + dtos(mv_par02) + "' "
_cQuery += " ORDER BY F1_FORNECE, F1_LOJA, F1_DOC, F1_SERIE "
	
_sNota := GetNextAlias()                                                 
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "_sNota", .F., .T.)



//END REPORT QUERY oReport:Section(1)                 

_nota := ""

// cria arquivo de trabalho com valor e mes da comissao 
dbSelectArea("_sNota")
dbgotop()
While !Eof()
	   
    // NOTA
    if _nota <> _sNota->F1_DOC
     
		aadd(aNota, _sNota->F1_SERIE)
		aadd(aNota, _sNota->F1_DOC)
		aadd(aNota, _sNota->F1_EMISSAO)
		aadd(aNota, _sNota->F1_FORNECE)
		
		aadd(aImpN, aNota)
		_nota := _sNota->F1_DOC
		aNota := {}
		                                                        
		oSection1:Cell("NF_SERIE"):SetBlock({|| aImpN[z,1] })	
		oSection1:Cell("NF_DOC"):SetBlock({|| aImpN[z,2] })
		oSection1:Cell("NF_EMISSAO"):SetBlock({|| aImpN[z,3] })
		oSection1:Cell("NF_FOR"):SetBlock({|| aImpN[z,4] }) 
				
	endif   
	
	// ITENS	
	cQuery := " SELECT D1_SERIE, D1_DOC, D1_COD, D1_QUANT, D1_VUNIT, D1_TOTAL   "
	cQuery += " FROM "+RetSqlName("SD1")+" SD1 "
	cQuery += " WHERE SD1.D_E_L_E_T_ = '' "
	cQuery += "   AND D1_DOC = '"+alltrim(_sNota->F1_DOC)+"' "
	cQuery += "   AND D1_SERIE = '"+alltrim(_sNota->F1_SERIE)+"' "
	cQuery += " ORDER BY D1_ITEM"
	
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "_sItem", .F., .T.)

	
	dbselectarea("_sItem")
	dbgotop()
	do While !Eof()
		aadd(aItens, _sItem->D1_SERIE)
		aadd(aItens, _sItem->D1_DOC)
		aadd(aItens, _sItem->D1_COD)
		_descri := Posicione("SB1",1,xFilial("SB1") + _sItem->D1_COD, "B1_DESC") 
		aadd(aItens, _descri) 
		aadd(aItens, _sItem->D1_QUANT)
		aadd(aItens, _sItem->D1_VUNIT)
		aadd(aItens, _sItem->D1_TOTAL)
		                                                                                                                               
		aadd(aImpI, aItens)
		aItens := {}
		print := 0
	                                             
		oSection2:Cell("IT_SERIE"):SetBlock({|| aImpI[x,1] })	
		oSection2:Cell("IT_DOC"):SetBlock({|| aImpI[x,2] })
		oSection2:Cell("IT_COD"):SetBlock({|| aImpI[x,3] })
		oSection2:Cell("IT_DESC"):SetBlock({|| aImpI[x,4] })
		oSection2:Cell("IT_QUANT"):SetBlock({|| aImpI[x,5] })
		oSection2:Cell("IT_PRCVEN"):SetBlock({|| aImpI[x,6] })
		oSection2:Cell("IT_TOTAL"):SetBlock({|| aImpI[x,7] }) 
		
		dbselectarea("_sItem")
		dbskip()
	enddo

	dbselectarea("_sItem")
	dbclosearea()
	
	dbselectarea("_sNota")
	dbskip()
enddo                      

dbselectarea("_sNota")
dbclosearea()
		
_fornec := ""	 	
For nN := 1 To Len(aImpN)
    
	if _fornec <> aImpN[nN][4]
		_nome := Posicione("SA2",1,xFilial("SA2") + aImpN[nN][4], "A2_NOME")
		_cliente := aImpN[nN][4] 
		linha := oReport:Row()
		oReport:SkipLine(5) 
		oReport:FatLine()
		oReport:SkipLine(5)
		oReport:PrintText("Fornecedor: "+ alltrim(_nome) +" / "+aImpN[nN][4],linha,,,,,.T.) 
		oReport:SkipLine(3)
	endif
	
	z := nN
    oSection1:SetHeaderBreak(.T.)
	oSection1:Init()
	oSection1:PrintLine()
				
	for nI := 1 To Len(aImpI)
		if aImpI[nI][1] = aImpN[z][1] .and. aImpI[nI][2] = aImpN[z][2] 
			x := nI
			oSection2:SetHeaderBreak(.F.) 
		  	oSection2:Init()
			oSection2:PrintLine() 
		endif                                                                                  
	next
	oSection2:Finish()
	
	
	oReport:SkipLine(2)
	oReport:FatLine()		
	oSection1:SetHeaderBreak(.T.)
	oSection1:Finish()
next                  
                                                           
Return

Static Function _ValidPerg ()
	local _aRegsPerg := {}
			
	//                     PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
	aadd (_aRegsPerg, {01, "Emissao de           		?", "D", 08, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {02, "Emissao ate          		?", "D", 08, 0,  "",   "   ", {},                           ""})
	
	U_ValPerg (cPerg, _aRegsPerg)
Return