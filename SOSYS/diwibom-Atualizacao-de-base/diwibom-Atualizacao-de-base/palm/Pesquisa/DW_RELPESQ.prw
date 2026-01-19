//+--------------------------------------------------------------------+
//| Relatorio que exibe resultados de pesquisas     | Data | 11.09.2014 |
//+--------------------------------------------------------------------+

#include "protheus.ch"
#include "report.ch"
#include "rwmake.ch"

// -------------------- FUNCAO PRINCIPAL
User Function DW_RELPESQ
cPerg   := "DW_RELPESQ"
_ValidPerg()
Pergunte(cPerg,.F.)
oReport := ReportDef()
oReport:PrintDialog()
Return

// -------------------- FUNCAO INTERNA
Static Function ReportDef()

Local oReport
Local oBreak
Local cTitulo := 'Relatório de Resultados de Pesquisa'
Local oSection1
Local oSection2
Local oSection3

oReport := TReport():New(cPerg,cTitulo,cPerg,{|oReport| PrintReport(oReport)},cTitulo)
oReport:SetTotalInLine(.F.)
oReport:SetPortrait()
//oReport:SetLandscape()
//oReport:ShowHeader()

//------------------------- SESSÃO 1 - CLIENTE ou PESQUISA
oSection1 := TRSection():New(oReport,"Cliente",{""})
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1,"1_COD", 		" ","Cód.Cli.",	" "					,10,/*lPixel*/,{||      },"LEFT",,,,,,,,.T.)
TRCell():New(oSection1,"1_LOJACLI",		" ","Loja",	" "  					,05,/*lPixel*/,{||      },"LEFT",,,,,,,,.T.)
TRCell():New(oSection1,"1_DES", 		" ","Nome",	" "  					,50,/*lPixel*/,{||      },"LEFT",,,,,,,,.T.)

oBreak := TRBreak():New(oSection1,oSection1:Cell("1_COD"),"Cliente",.F.         ,     ,     .F.)
//New(oParent  ,uBreak                   ,uTitle,lTotalInLine,cName,lPageBreak)
oSection1:AddBreak(oBreak)
//TRFunction():New(oSection1:Cell("CODVEND"),/* cID */,"SUM",oBreak,"Total Vendedor",/*cPicture*/,/*uFormula*/,/*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)

//------------------------- SESSÃO 2 - PEQUISA OU CLIENTE
oSection2 := TRSection():New(oSection1,"Pesquisa",{""})
oSection2:SetTotalInLine(.F.)
oSection2:SetLeftMargin(3) 

TRCell():New(oSection2,"2_COD", 	" ","Cod.Pesq.",	   		" "					,10,/*lPixel*/,{||  	},"LEFT",,,,,,,,.T.)
TRCell():New(oSection2,"2_DES", 	" ","Descrição",  	   		" "					,50,/*lPixel*/,{||  	},"LEFT",,,,,,,,.T.)

TRCell():New(oSection2,"2_DTINI", 	" ","Dt.Inicio",  	   		" "					,10,/*lPixel*/,{||  	},"LEFT",,,,,,,,.T.)
TRCell():New(oSection2,"2_DTFIM", 	" ","Dt.Fim",  	   	 		" "					,10,/*lPixel*/,{||  	},"LEFT",,,,,,,,.T.)

//TRFunction():New(oSection2:Cell("TOTAL"),/* cID */,"SUM",    ,"Total Motivo",/*cPicture*/,/*uFormula*/,/*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)


//------------------------- SESSÃO 3 - Respostas
oSection3 := TRSection():New(oSection2,"Resposta",{""})
oSection3:SetTotalInLine(.F.)                                                                                                           
oSection3:SetLeftMargin(6)

TRCell():New(oSection3,"3_DTPESQ", 	" ","Data Pesq.",	   			" "						,10 ,/*lPixel*/,{||  	},"LEFT",,,,,,,,.T.)
TRCell():New(oSection3,"3_CODPER", 	" ","Cod.Perg.",	   			" "						,08 ,/*lPixel*/,{||  	},"LEFT",,,,,,,,.T.)
TRCell():New(oSection3,"3_DESPER", 	" ","Desc.Pergunta",	   		" "						,40 ,/*lPixel*/,{|| 	},"LEFT",,,,,,,,.T.)
TRCell():New(oSection3,"3_CODRES", 	" ","Cod.Resp.",  	   	     	" "	      			 	,08 ,/*lPixel*/,{||  	},"LEFT",,,,,,,,.T.)
TRCell():New(oSection3,"3_DESRES", 	" ","Desc.Resposta",    	   	" "	     				,40 ,/*lPixel*/,{||  	},"LEFT",,,,,,,,.T.)
TRCell():New(oSection3,"3_OBS", 	" ","Observações",    	   		" "	     				,40,/*lPixel*/,{||  	},"LEFT",,,,,,,,.T.)

Return oReport


// -------------------- FUNCAO INTERNA
Static Function PrintReport(oReport)
 
Local _cQuery := ""
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local oSection3 := oReport:Section(1):Section(1):Section(1)

//-- SELECT DAS RESPOTAS
_cQuery := " SELECT ZZJ_FILIAL,ZZJ_CODCLI,ZZJ_CDPESQ,ZZJ_DTPESQ,ZZJ_CDPERG ,ZZJ_CDRESP,ZZJ_OBSRES "
_cQuery += " FROM "+RetSQLName("ZZJ")+" ZZJ ,"+RetSQLName("SA1")+" SA1 ,"+RetSQLName("SA3")+" SA3 "
_cQuery += "  WHERE ZZJ.D_E_L_E_T_ = '' AND SA1.D_E_L_E_T_ = '' AND SA3.D_E_L_E_T_ = '' "
_cQuery += " AND ZZJ_FILIAL = '"+xFilial("ZZJ")+"' "
_cQuery += " AND A1_FILIAL = '"+xFilial("SA1")+"' "
_cQuery += " AND A3_FILIAL = '"+xFilial("SA3")+"' "
_cQuery += " AND SUBSTRING(ZZJ_CODCLI, 1, 6) BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' " // FILTRO CLIENTE
_cQuery += " AND ZZJ_CDPESQ BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' " // FILTRO PESQUISA
_cQuery += " AND ZZJ_CDPERG BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' " // FILTRO PERGUNTA
_cQuery += " AND ZZJ_DTPESQ BETWEEN '"+DTOS(MV_PAR11)+"' AND '"+DTOS(MV_PAR12)+"' " // FILTRO PERGUNTA
_cQuery += " AND A1_COD = SUBSTRING(ZZJ_CODCLI, 1, 6) AND A1_LOJA = SUBSTRING(ZZJ_CODCLI, 7, 2)" 
_cQuery += " AND A1_VEND BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "
_cQuery += " AND A3_COD =  A1_VEND "
_cQuery += " AND A3_SUPER BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
_cQuery += " ORDER BY ZZJ_CODCLI, ZZJ_CDPESQ, ZZJ_CDPERG "
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_cQuery),"ZZJ",.F.,.F.)

dbSelectArea("ZZJ") 
dbGoTop()
//dbSetOrder(1)
oReport:SetMeter(ZZJ->(RecCount()))
While ! EOF()
	    
	//SEÇÃO 1
	oSection1:Init()
	oSection1:Cell("1_COD")	:SetBlock({|| SubStr(ZZJ->ZZJ_CODCLI,1,6) }) 
	oSection1:Cell("1_LOJACLI")	:SetBlock({|| SubStr(ZZJ->ZZJ_CODCLI,7,2) })
	cDesc := Posicione("SA1",1,xFilial("SA1")+ SubStr(ZZJ->ZZJ_CODCLI,1,6) + SubStr(ZZJ->ZZJ_CODCLI,7,2),"A1_NOME")
	oSection1:Cell("1_DES")	:SetBlock({|| Alltrim(cDesc) })	
	oSection1:PrintLine()
		
	//SEÇÃO 2
	oSection2:Init()
	oSection2:Cell("2_COD")	  :SetBlock({|| ZZJ->ZZJ_CDPESQ })
	oSection2:Cell("2_DES")	  :SetBlock({|| Alltrim(POSICIONE("ZZD",1, xFilial("ZZD") + ZZJ->ZZJ_CDPESQ, "ZZD_DESC"))   })        
	oSection2:Cell("2_DTINI") :SetBlock({|| POSICIONE("ZZD",1, xFilial("ZZD") + ZZJ->ZZJ_CDPESQ, "ZZD_DTINI")   })        
	oSection2:Cell("2_DTFIM") :SetBlock({|| POSICIONE("ZZD",1, xFilial("ZZD") + ZZJ->ZZJ_CDPESQ, "ZZD_DTFIM")   })        
	oSection2:PrintLine()
		
	//SEÇÃO 3	                
	oSection3:Init()  
	cCli := ZZJ->ZZJ_CODCLI
	cPesq := ZZJ->ZZJ_CDPESQ
	While ZZJ->ZZJ_FILIAL == xFilial("ZZJ") .and. ZZJ->ZZJ_CDPESQ == cPesq .and. ZZJ->ZZJ_CODCLI == cCli  	
		oSection3:Cell("3_DTPESQ")	:SetBlock({|| STOD(ZZJ->ZZJ_DTPESQ) })
		oSection3:Cell("3_CODPER")	:SetBlock({|| ZZJ->ZZJ_CDPERG })	
		oSection3:Cell("3_DESPER")	:SetBlock({|| Alltrim(Posicione("ZZF",1,xFilial("ZZF")+ZZJ->ZZJ_CDPERG, "ZZF_DESC")) })
		oSection3:Cell("3_CODRES")	:SetBlock({|| ZZJ->ZZJ_CDRESP })
		oSection3:Cell("3_DESRES")	:SetBlock({|| Alltrim(Posicione("ZZH",1,xFilial("ZZH")+ZZJ->ZZJ_CDRESP, "ZZH_DESC")) })
		oSection3:Cell("3_OBS")   	:SetBlock({|| alltrim(ZZJ->ZZJ_OBSRES) }) 		
		oSection3:PrintLine()		
		dbSelectArea("ZZJ")
		dbSkip() 
		oReport:IncMeter()
	EndDo							
EndDo
oSection1:Finish()
oSection2:Finish()
oSection3:Finish() 
dbSelectArea("ZZJ")
dbCloseArea()
Return

//---------------------- PERGUNTAS
Static Function _ValidPerg ()
local _aRegsPerg := {}
// código de indenização, cliente, vendedor, e Situação
//        PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
AADD(_aRegsPerg,{01,"Cliente de ?      	   ",	"S", 6, 0, "",   	"SA1", {},                           ""})
AADD(_aRegsPerg,{02,"Cliente até ?         ",	"S", 6, 0, "",   	"SA1", {},                           ""})
AADD(_aRegsPerg,{03,"Pesquisa de ?    	   ",	"S", 3, 0, "",   	"ZZD", {},                           ""})
AADD(_aRegsPerg,{04,"Pesquisa até ?        ",	"S", 3, 0, "",    	"ZZD", {},                           ""})
AADD(_aRegsPerg,{05,"Pesgunta de?          ",	"S", 3, 0, "",    	"ZZF" , {},                           ""})
AADD(_aRegsPerg,{06,"Pergunta ate?         ",	"S", 3, 0, "",    	"ZZF" , {},                           ""})
AADD(_aRegsPerg,{07,"Coordenador de ?  	   ",	"S", 6, 0, "",   	"SA3", {},                           ""})
AADD(_aRegsPerg,{08,"Coordenador ate ?     ",	"S", 6, 0, "",   	"SA3", {},                           ""})
AADD(_aRegsPerg,{09,"Vendedor de ?     	   ",	"S", 6, 0, "",   	"SA3", {},                           ""})
AADD(_aRegsPerg,{10,"Vendedor ate ?        ",	"S", 6, 0, "",   	"SA3", {},                           ""})
AADD(_aRegsPerg,{11,"Data Resposta de  ?   ",	"D", 8, 0, "",   	"   ", {},                           ""})
AADD(_aRegsPerg,{12,"Data Resposta ate ?   ",	"D", 8, 0, "",   	"   ", {},                           ""})

U_ValPerg (cPerg, _aRegsPerg)

Return