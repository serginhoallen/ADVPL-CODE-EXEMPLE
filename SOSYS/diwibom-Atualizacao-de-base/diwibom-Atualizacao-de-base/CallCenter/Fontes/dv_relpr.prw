#include "protheus.ch"
#include "report.ch"
#include "topconn.ch"
#INCLUDE "COLORS.CH"
#INCLUDE "TBICONN.CH"
#include "rwmake.ch"

User Function DV_RELPR()
Local oReport
Local oSection1
Local oBreak
local z := 1
Local y := 1
local aTotal := {}
Local aImpN   := {}
cPerg := "DV_RELPR"

//If TRepInUse()
_validPerg()
Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()
//EndIf
Return

Static Function ReportDef()

Local oReport
Local oGrupoEco 
Local oCliente
Local oPromo      

Local oBreak

Local cGrupoEco := ""
Local cNomeEco := ""

Local cGrupoCli := ""
Local cNomeGrpo := ""

Local cCliente := ""
Local cLoja := ""
Local cNome := ""
Local cCnpj := ""
Local cCodDiv := ""
Local cPotenc  := "" 
Local cSegmento := ""

Local cPromo := ""                                          
Local cNota  := ""                             
Local cSerie := ""    
Local cItem  := ""
Local cProduto := ""  
Local cDesc   := ""                   
Local nQtde  := 0
Local nValorT := 0
Local nLitros := 0
Local nDesc   := 0
Local nDesPro := 0
Local nPartDT := 0
Local nPartKB := 0
Local dInicio := CTOD("  /  /   ")
Local dFim    := CTOD("  /  /   ")               

oReport := TReport():New("DV_RELPR","Relatorio de Contratos Promocionais","DV_RELPR",{|oReport| PrintReport(oReport,oGrupoEco,oCliente,oPromo)},"Relatorio de Contratos Promocionais")
oReport:SetLandScape()
                                             
oGrupoEco := TRSection():New(oReport,"Grupo Economico",{"SA1"},,,,,,,.T. )   


TRCell():New(oGrupoEco,"GRPECO"   ," ",RetTitle("A1_CODECO") ,/*Picture*/,10,/*lPixel*/,{|| cGrupoEco },"LEFT")
TRCell():New(oGrupoEco,"NOMGRPECO"," ","Grupo Econômico"     ,/*Picture*/,60,/*lPixel*/,{|| cNomeEco  },"LEFT")


oCliente := TRSection():New(oGrupoEco,"Cliente",{"SA1"})//,,,,,,,.T. )   

TRCell():New(oCliente,"GRPCLI"   ," ",RetTitle("A1_GRPVEN")             ,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| cGrupoCli },"LEFT")
TRCell():New(oCliente,"NOMGRPCLI"," ","Grupo Cliente"                   ,/*Picture*/,30,/*lPixel*/,{|| cNomeGrpo },"LEFT")
TRCell():New(oCliente,"CLIENTE"	 ,/*Tabela*/,RetTitle("A1_COD")	        ,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Substr(cCliente,1,6) })
TRCell():New(oCliente,"LOJA"	 ,/*Tabela*/,RetTitle("A1_LOJA")		,/*Picture*/,/*Tamanho*/,/*lPixel*/,{||  cLoja})
TRCell():New(oCliente,"NOMECLI"	 ,/*Tabela*/,RetTitle("A1_NOME")		,/*Picture*/,40,/*lPixel*/,{||  cNome})
TRCell():New(oCliente,"CNPJ"	 ,/*Tabela*/,RetTitle("A1_CGC")     	,PesqPict("SA1","A1_CGC"	),20,/*lPixel*/,{||  cCnpj})
TRCell():New(oCliente,"CODDIV"	 ,/*Tabela*/,RetTitle("A1_CODDIV")		,/*Picture*/,/*Tamanho*/,/*lPixel*/,{||  cCodDiv })     
TRCell():New(oCliente,"POTENC"	 ,/*Tabela*/,RetTitle("A1_KPOTEN1")		,/*Picture*/,/*Tamanho*/,/*lPixel*/,{||  cPotenc })     
TRCell():New(oCliente,"SEGMENTO" ,/*Tabela*/,RetTitle("A1_WTIPNEG")		,/*Picture*/,/*Tamanho*/,/*lPixel*/,{||  cSegmento })     

oPromo := TRSection():New(oCliente,"Promocoes",{"SZB"})//,,,,,,,.T. )   
oPromo:SetLeftMargin(3)   
oPromo:SetTotalInLine(.F.)

TRCell():New(oPromo,"CODPROM"	 ,/*Tabela*/,RetTitle("D2_CODPROM")	    ,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| cPromo })
TRCell():New(oPromo,"NOTA"	 ,/*Tabela*/,RetTitle("D2_DOC")		    ,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| cNota  })
TRCell():New(oPromo,"SERIE"	 ,/*Tabela*/,RetTitle("D2_SERIE")		,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| cSerie })
TRCell():New(oPromo,"EMISSAO"	 ,/*Tabela*/,"Dt.Emissao"		,PesqPict("SD2","D2_EMISSAO"	),/*Tamanho*/,/*lPixel*/,{|| dEmissao }) //20131010
TRCell():New(oPromo,"ITEM"	 ,/*Tabela*/,RetTitle("D1_ITEM")     	,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| cItem  })
TRCell():New(oPromo,"PRODUTO"	 ,/*Tabela*/,RetTitle("D2_COD")		    ,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| cProduto })     
TRCell():New(oPromo,"DESCPROD" ,/*Tabela*/,RetTitle("B1_DESC")		,/*Picture*/,50,/*lPixel*/,{|| cDesc    })     
TRCell():New(oPromo,"QTDE"     ,/*Tabela*/,RetTitle("D2_QUANT")		,PesqPict("SD2","D2_QUANT"	),/*Tamanho*/,/*lPixel*/,{|| nQtde    })     
TRCell():New(oPromo,"VLRTOT"   ,/*Tabela*/,RetTitle("D2_TOTAL")		,PesqPict("SD2","D2_TOTAL"	),/*Tamanho*/,/*lPixel*/,{|| nValorT  })  
TRCell():New(oPromo,"LITROS"   ,/*Tabela*/,"Litros"               ,PesqPict("SD2","D2_QTSEGUM"	),/*Tamanho*/,/*lPixel*/,{|| nLitros  })  
TRCell():New(oPromo,"DESCON"   ,/*Tabela*/,RetTitle("D2_DESC")		,PesqPict("SD2","D2_DESC"	),/*Tamanho*/,/*lPixel*/,{|| nDesc  })  
TRCell():New(oPromo,"DESPROM"   ,/*Tabela*/,RetTitle("D2_DESPRM")		,PesqPict("SD2","D2_DESPRM"	),/*Tamanho*/,/*lPixel*/,{|| nDesPro  })  
TRCell():New(oPromo,"PARTDW"   ,/*Tabela*/,RetTitle("Z3_PARTDT")		,PesqPict("SZ3","Z3_PARTDT"	),/*Tamanho*/,/*lPixel*/,{|| nPartDT  })  
TRCell():New(oPromo,"PARTKB"   ,/*Tabela*/,RetTitle("Z3_PARTKB")		,PesqPict("SZ3","Z3_PARTKB"	),/*Tamanho*/,/*lPixel*/,{|| nPartKB  }) 
TRCell():New(oPromo,"VALDIW"   ,/*Tabela*/,"Val Diwibom"		,PesqPict("SD2","D2_VALBRUT"	),/*Tamanho*/,/*lPixel*/,{|| nValDiw  })  //20131010 
TRCell():New(oPromo,"Z3INICIO"   ,/*Tabela*/,RetTitle("Z3_INICIO")		,PesqPict("SZ3","Z3_INICIO"	),/*Tamanho*/,/*lPixel*/,{|| dInicio  })  
TRCell():New(oPromo,"Z3FIM"   ,/*Tabela*/,RetTitle("Z3_FIM")		,PesqPict("SZ3","Z3_FIM"	),/*Tamanho*/,/*lPixel*/,{|| dFim  })  

//oBreak := TRBreak():New(oCliente,oCliente:Cell("CLIENTE"),,.F.)

TRFunction():New(oPromo:Cell("QTDE")     ,/* cID */,"SUM",/*oBreak*/,/*cTitle*/,PesqPict("SD2","D2_QUANT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oPromo:Cell("VLRTOT")   ,/* cID */,"SUM",/*oBreak*/,/*cTitle*/,PesqPict("SD2","D2_TOTAL"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oPromo:Cell("LITROS")   ,/* cID */,"SUM",/*oBreak*/,/*cTitle*/,PesqPict("SD2","D2_QUANT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oPromo:Cell("DESPROM")   ,/* cID */,"SUM",/*oBreak*/,/*cTitle*/,PesqPict("SD2","D2_DESPRM"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oPromo:Cell("VALDIW")   ,/* cID */,"SUM",/*oBreak*/,/*cTitle*/,PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)

Return oReport

Static Function PrintReport(oReport,oGrupoEco,oCliente,oPromo)

Local oGrupoEco := oReport:Section(1)    
Local oCliente  := oReport:Section(1):Section(1)  
Local oPromo    := oReport:Section(1):Section(1) :Section(1)  

Local _cQryProm  := ""


// cria arquivo de trabalho
aCampos := {}
AADD(aCampos,{"GRPECO",    "C",06,0})
AADD(aCampos,{"ORDGRPECO", "C",06,0})
AADD(aCampos,{"NOMGRPECO", "C",35,0})
AADD(aCampos,{"GRPCLI",    "C",06,0})
AADD(aCampos,{"NOMGRPCLI", "C",35,0})
AADD(aCampos,{"CLIENTE",   "C",06,0})
AADD(aCampos,{"LOJA",      "C",02,0})
AADD(aCampos,{"NOMECLI",   "C",35,0})
AADD(aCampos,{"CNPJ",      "C",14,0})
AADD(aCampos,{"CODDIV",    "C",02,0})
AADD(aCampos,{"POTENC",    "C",03,0})
AADD(aCampos,{"SEGMENTO",  "C",04,0})
AADD(aCampos,{"CODPROM",   "C",06,0})
AADD(aCampos,{"FATDEV",    "C",01,0})
AADD(aCampos,{"NOTA",      "C",09,0})
AADD(aCampos,{"SERIE",     "C",03,0})
AADD(aCampos,{"EMISSAO",   "D",8,0}) //20131010
AADD(aCampos,{"PRODUTO",   "C",15,0})
AADD(aCampos,{"ITEM",      "C",04,0})
AADD(aCampos,{"DESCPROD",  "C",35,0})
AADD(aCampos,{"QTDE",      "N",15,2})
AADD(aCampos,{"VLRTOT",    "N",15,2})
AADD(aCampos,{"LITROS",    "N",15,2})
AADD(aCampos,{"DESCON",    "N",15,2})
AADD(aCampos,{"DESPROM",   "N",15,2})
AADD(aCampos,{"PARTDW",    "N",7,2})
AADD(aCampos,{"PARTKB",    "N",7,2}) 
AADD(aCampos,{"VALDIW",    "N",7,2}) //20131010
AADD(aCampos,{"Z3INICIO",  "D",8,0}) 
AADD(aCampos,{"Z3FIM",     "D",8,0})  


cArqTra := CriaTrab(aCampos)
DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
cArqTra1:=Substr(cArqTra,1,7)+"1"
DbSelectArea(cArqTra)

//Index on ORDGRPECO+GRPCLI+CLIENTE+FATDEV+CODPROM+NOTA+SERIE+ITEM to &cArqTra1
Index on ORDGRPECO+GRPCLI+CLIENTE+FATDEV+NOTA+SERIE+ITEM to &cArqTra1
Set Index to &cArqTra1

_cQryProm := "  "
_cQryProm += "SELECT D2_DOC NF, D2_SERIE SER, D2_COD PROD, A1_COD CLIENTE, A1_LOJA LOJA, A1_CODECO GRPECO, A1_GRPVEN GRPCLI, D2_CODPROM CODPROM, D2_ITEM ITEM, "
_cQryProm += "  A1_CGC CNPJ, A1_CODDIV CODDIV, A1_KPOTEN1 POTENC, A1_WTIPNEG SEGMENTO, B1_DESC DESCPROD, A1_NOME NOME, D2_QUANT QUANT, D2_TOTAL VALOR , "
_cQryProm += "  Z3_INICIO, Z3_FIM, Z3_GRPDESC, Z3_GRUPO, Z3_PARTDT, Z3_PARTKB, D2_QTSEGUM AS LITROS, D2_DESC, D2_DESPRM, D2_EMISSAO EMIS "
_cQryProm += "  FROM "+RetSqlName("SD2")+ " SD2, "
_cQryProm +=          +RetSqlName("SA1")+ " SA1, "
_cQryProm +=          +RetSqlName("SZ3")+ " SZ3, "
_cQryProm +=          +RetSqlName("SB1")+ " SB1, "
_cQryProm +=          +RetSqlName("SF4")+ " SF4 "
_cQryProm += " WHERE SD2.D_E_L_E_T_ = '' "
//_cQryProm += "   AND D2_EMISSAO BETWEEN  Z3_INICIO AND Z3_FIM "
_cQryProm += "   AND D2_EMISSAO BETWEEN '" + dtos(mv_par07) +"' AND '" + dtos(mv_par08) + "' "
_cQryProm += "   AND D2_CLIENTE BETWEEN '" + mv_par05 +"' AND '" + mv_par06 + "' " 

If  Empty(mv_par09)
	mv_par09 := "000000" // estava trazendo notas sem promoção
Endif

_cQryProm += "   AND D2_CODPROM BETWEEN '" + mv_par09 +"' AND '" + mv_par10 + "' " 
_cQryProm += "   AND A1_CODECO BETWEEN '" + mv_par01 +"' AND '" + mv_par02 + "' "
_cQryProm += "   AND A1_GRPVEN BETWEEN '" + mv_par03 +"' AND '" + mv_par04 + "' "
_cQryProm += "   AND SF4.F4_FILIAL = '" + xfilial ("SF4") + "' "
_cQryProm += "   AND SD2.D2_FILIAL = '" + xfilial ("SD2") + "' "
_cQryProm += "   AND SA1.A1_FILIAL = '" + xfilial ("SA1") + "' "
_cQryProm += "   AND SZ3.Z3_FILIAL = '" + xfilial ("SZ3") + "' "
_cQryProm += "   AND SB1.B1_FILIAL = '" + xfilial ("SB1") + "' "
_cQryProm += "   AND A1_COD = D2_CLIENTE "
//_cQryProm += "   AND A1_LOJA = Z3_LOJA "
//_cQryProm += "   AND (A1_COD = Z3_CLIENTE OR Z3_CLIENTE = '') "
_cQryProm += "   AND A1_LOJA = D2_LOJA "
_cQryProm += "   AND SA1.D_E_L_E_T_ = '' "
_cQryProm += "   AND SB1.D_E_L_E_T_ = '' "
_cQryProm += "   AND SF4.D_E_L_E_T_ = '' "
_cQryProm += "   AND SZ3.D_E_L_E_T_ = '' "
//_cQryProm += "   AND Z3_GRPCLI = A1_GRPVEN "
_cQryProm += "   AND B1_COD = D2_COD "
//_cQryProm += "   AND B1_SUBGPO = Z3_SUBGPO "
_cQryProm += "   AND Z3_CODIGO = D2_CODPROM "
_cQryProm += "   AND SD2.D2_TES = SF4.F4_CODIGO "
//_cQryProm += "   AND D2_CODPROM  = Z3_CODIGO "
_cQryProm += "   AND D2_CODPROM <> ' ' "
_cQryProm += "   AND F4_CALCLIT  = 'S' "
_cQryProm += "   ORDER BY A1_CODECO, A1_COD, D2_CODPROM, D2_DOC, D2_SERIE, D2_ITEM "

_sPromo = GetNextAlias ()



DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQryProm), _sPromo,.F.,.F.)
while !(_sPromo) -> (eof ())
	
	DbSelectArea(cArqTra)
	
	_xDescGrp := FBuscaCpo("SX5",1,xFilial("SX5")+"ZD"+(_sPromo)->GRPECO,"X5_DESCRI")
	_xOrdem   := iif(empty((_sPromo)->GRPECO), "ZZZZZZ", (_sPromo)->GRPECO)  
	    
	_cGrupo   := FBuscaCpo("ACY",1,xFilial("ACY")+(_sPromo)->GRPCLI, "ACY_DESCRI")
	
	
	Reclock(cArqTra,.T.)
	
	Replace ORDGRPECO   With  _xOrdem
	Replace GRPECO      With (_sPromo)->GRPECO
	Replace NOMGRPECO   With  _xDescGrp
	Replace GRPCLI      With Iif(Empty((_sPromo)->GRPCLI),"ZZZZZZ",(_sPromo)->GRPCLI)
	Replace NOMGRPCLI   With _cGrupo
	Replace CLIENTE     With (_sPromo)->CLIENTE
	Replace LOJA        With (_sPromo)->LOJA
	Replace NOMECLI     With (_sPromo)->NOME
	Replace CNPJ        With (_sPromo)->CNPJ
	Replace CODDIV      With (_sPromo)->CODDIV
	Replace POTENC      With (_sPromo)->POTENC
	Replace SEGMENTO    With (_sPromo)->SEGMENTO
	Replace CODPROM     With (_sPromo)->CODPROM
	Replace FATDEV      With "1F"
	Replace NOTA        With (_sPromo)->NF
	Replace SERIE       With (_sPromo)->SER
	Replace EMISSAO     With STOD((_sPromo)->EMIS)   //20131010
	Replace PRODUTO     With (_sPromo)->PROD
	Replace ITEM        With (_sPromo)->ITEM
	Replace DESCPROD    With (_sPromo)->DESCPROD
	Replace QTDE        With (_sPromo)->QUANT
	Replace VLRTOT      With (_sPromo)->VALOR
	Replace LITROS      With (_sPromo)->LITROS
	Replace DESCON      With (_sPromo)->D2_DESC
	Replace DESPROM     With (_sPromo)->D2_DESPRM
	Replace PARTDW      With (_sPromo)->Z3_PARTDT
	Replace PARTKB      With (_sPromo)->Z3_PARTKB
	Replace VALDIW      With (_sPromo)->D2_DESPRM * (_sPromo)->Z3_PARTKB / 100        //20131010
	Replace Z3INICIO    With STOD((_sPromo)->Z3_INICIO)
	Replace Z3FIM       With STOD((_sPromo)->Z3_FIM)

	MsUnLock()
	
	(_sPromo)-> (dbskip ())
enddo
(_sPromo) -> (dbclosearea ())


_cQryDev  := "  "
_cQryDev  += "SELECT D1_DOC NF, D1_SERIE SER, D1_COD PROD, A1_COD FORNEC, A1_LOJA LOJA, A1_CODECO GRPECO, A1_GRPVEN GRPCLI, D1_ITEM ITEM, B1_DESC DESCPROD, "
_cQryDev  += "     A1_NOME NOME, D1_QUANT QUANT, D1_TOTAL VALOR, A1_CGC CNPJ, A1_CODDIV CODDIV, A1_KPOTEN1 POTENC, A1_WTIPNEG SEGMENTO,  "
_cQryDev  += "     D1_NFORI, D1_SERIORI, D1_ITEMORI, D1_QTSEGUM, D1_VALDESC"
_cQryDev  += "  FROM "+RetSqlName("SD1")+ " SD1, "
_cQryDev  +=          +RetSqlName("SA1")+ " SA1, "
_cQryDev  +=          +RetSqlName("SB1")+ " SB1, "
_cQryDev  +=          +RetSqlName("SF4")+ " SF4 "
_cQryDev  += " WHERE SD1.D_E_L_E_T_ = '' "
_cQryDev  += "   AND SF4.F4_FILIAL = '" + xfilial ("SF4") + "' "
_cQryDev  += "   AND SD1.D1_FILIAL = '" + xfilial ("SD1") + "' "
_cQryDev  += "   AND SA1.A1_FILIAL = '" + xfilial ("SA1") + "' "
_cQryDev  += "   AND SB1.B1_FILIAL = '" + xfilial ("SB1") + "' "
_cQryDev  += "   AND D1_DTDIGIT BETWEEN '" + dtos(mv_par07) +"' AND '" + dtos(mv_par08) + "' "
_cQryDev  += "   AND D1_FORNECE BETWEEN '" + mv_par05 +"' AND '" + mv_par06 + "' "
_cQryDev  += "   AND A1_CODECO BETWEEN '" + mv_par01 +"' AND '" + mv_par02 + "' "
_cQryDev  += "   AND A1_GRPVEN BETWEEN '" + mv_par03 +"' AND '" + mv_par04 + "' "
_cQryDev  += "   AND A1_COD = D1_FORNECE "
_cQryDev  += "   AND A1_LOJA = D1_LOJA "
_cQryDev  += "   AND D1_TIPO = 'D' "
_cQryDev  += "   AND D1_CF = '1411' "
_cQryDev  += "   AND D1_COD = B1_COD "
_cQryDev  += "   AND D1_LOCAL  = '01' "
_cQryDev  += "   AND SA1.D_E_L_E_T_ = '' "
_cQryDev  += "   AND SB1.D_E_L_E_T_ = '' "
_cQryDev  += "   AND SF4.D_E_L_E_T_ = '' "
_cQryDev  += "   AND B1_ENVDMIS = 'S' "
_cQryDev  += "   AND B1_COD = D1_COD "
_cQryDev  += "   AND SD1.D1_TES = SF4.F4_CODIGO "
_cQryDev  += "   ORDER BY A1_CODECO, A1_COD, D1_DOC, D1_SERIE, D1_ITEM "


_sDev = GetNextAlias ()

DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQryDev), _sDev,.F.,.F.)
while !(_sDev) -> (eof ())
	
	_cCodPromo := ""
	_nDesc   := 0
	_nDesPrm := 0
	_nPartDt := 0
	_nPartKb := 0
	_Z3Inicio := CTOD("  /  /   ")
	_Z3Fim    := CTOD("  /  /   ")
	
	//busca valors da promoção da nota de saída
	//D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
	DbSelectArea("SD2")	
	DbSetOrder(3)
	If DbSeek(xFilial("SD2")+(_sDev)->D1_NFORI+(_sDev)->D1_SERIORI+(_sDev)->FORNEC+(_sDev)->LOJA+(_sDev)->PROD+(_sDev)->D1_ITEMORI)
		
		_nDesc   := SD2->D2_DESC
		_nDesPrm := Round( (SD2->D2_DESPRM / SD2->D2_QUANT ) * (_sDev)->QUANT, 2) // calcula o valor por item 
		_cCodPromo  := SD2->D2_CODPROM
		
		DbSelectArea("SZ3")
		DbSetOrder(1)
		If DbSeek(xFilial("SZ3")+_cCodPromo)
			_nPartDt  := SZ3->Z3_PARTDT
			_nPartKb  := SZ3->Z3_PARTKB
			_Z3Inicio := SZ3->Z3_INICIO
			_Z3Fim    := SZ3->Z3_FIM
		Endif

	Endif  

	_xDescGrp := posicione("SX5",1,xFilial("SX5")+"ZD"+(_sDev)->GRPECO,"X5_DESCRI")
	_xOrdem   := iif(empty((_sDev)->GRPECO), "ZZZZZZ", (_sDev)->GRPECO)     
	_cGrupo   := FBuscaCpo("ACY",1,xFilial("ACY")+(_sDev)->GRPCLI, "ACY_DESCRI")

	If !Empty(_cCodPromo)    
	
		DbSelectArea(cArqTra)
		Reclock(cArqTra,.T.)
		
		Replace ORDGRPECO   With  _xOrdem
		Replace GRPECO      With (_sDev)->GRPECO
		Replace NOMGRPECO   With  _xDescGrp
		Replace GRPCLI      With Iif(Empty((_sDev)->GRPCLI),"ZZZZZZ",(_sDev)->GRPCLI)
		Replace NOMGRPCLI   With _cGrupo
		Replace CLIENTE     With (_sDev)->FORNEC
		Replace LOJA        With (_sDev)->LOJA
		Replace NOMECLI     With (_sDev)->NOME
		Replace CNPJ        With (_sDev)->CNPJ
		Replace CODDIV      With (_sDev)->CODDIV
		Replace POTENC      With (_sDev)->POTENC
		Replace SEGMENTO    With (_sDev)->SEGMENTO
		Replace CODPROM     With "D"+_cCodPromo
		Replace FATDEV      With "D"
		Replace NOTA        With (_sDev)->NF
		Replace SERIE       With (_sDev)->SER
		Replace PRODUTO     With (_sDev)->PROD
		Replace ITEM        With (_sDev)->ITEM
		Replace DESCPROD    With (_sDev)->DESCPROD
		Replace QTDE        With (_sDev)->QUANT * (-1)
		Replace VLRTOT      With ((_sDev)->VALOR- (_sDev)->D1_VALDESC) * (-1)
		Replace LITROS      With (_sDev)->D1_QTSEGUM* (-1)
		Replace DESCON      With _nDesc
		Replace DESPROM     With _nDesPrm * (-1)
		Replace PARTDW      With _nPartDt
		Replace PARTKB      With _nPartKb          
		Replace Z3INICIO    With _Z3Inicio
		Replace Z3FIM       With _Z3Fim
		
		MsUnLock()
		
	Endif
	
	(_sDev)-> (dbskip ())
enddo
(_sDev) -> (dbclosearea ())


dbSelectArea(cArqTra)                   
DbSetOrder(1)

oReport:SetMeter((cArqTra)->(LastRec()))

dbgotop()
//U_showtrb(cArqTra)   


//variaveis para a quebra

_cGrpEco  := (cArqTra)->GRPECO   
_cCliente := (cArqTra)->CLIENTE
_cPromo   := (cArqTra)->CODPROM    
      
//oGrupoEco:SetHeaderBreak(.F.)               
//oCliente:SetHeaderBreak(.F.)               
//oPromo:SetHeaderBreak(.F.) 
//oReport:SetHeaderSection(.T.)             
                                                                 
    
oGrupoEco:Cell("GRPECO"  ):SetBlock({|| cGrupoEco })
oGrupoEco:Cell("NOMGRPECO"):SetBlock({||cNomeEco  })

oCliente:Cell("GRPCLI" ):SetBlock({|| cGrupoCli })
oCliente:Cell("NOMGRPCLI"):SetBlock({|| cNomeGrpo })
oCliente:Cell("CLIENTE"):SetBlock({|| Substr(cCliente,1,6) })
oCliente:Cell("LOJA"):SetBlock({||  cLoja})
oCliente:Cell("NOMECLI"):SetBlock({||  cNome})
oCliente:Cell("CNPJ"):SetBlock({|| cCnpj})
oCliente:Cell("CODDIV"):SetBlock({||  cCodDiv })     
oCliente:Cell("POTENC"):SetBlock({||  cPotenc })     
oCliente:Cell("SEGMENTO" ):SetBlock({||  cSegmento })  

oPromo:Cell("CODPROM"):SetBlock({|| cPromo })
oPromo:Cell("NOTA"):SetBlock({|| cNota  })
oPromo:Cell("SERIE"	):SetBlock({|| cSerie })
oPromo:Cell("EMISSAO"	):SetBlock({|| dEmissao })   //20131010
oPromo:Cell("ITEM"):SetBlock({|| cItem  })
oPromo:Cell("PRODUTO"):SetBlock({|| cProduto })     
oPromo:Cell("DESCPROD" ):SetBlock({|| cDesc    })     
oPromo:Cell("QTDE"):SetBlock({||nQtde    })     
oPromo:Cell("VLRTOT" ):SetBlock({|| nValorT  })     
oPromo:Cell("LITROS" ):SetBlock({|| nLitros  })     
oPromo:Cell("DESCON" ):SetBlock({|| nDesc  })     
oPromo:Cell("DESPROM" ):SetBlock({|| nDesPro  })     
oPromo:Cell("PARTDW" ):SetBlock({|| nPartDT  })     
oPromo:Cell("PARTKB" ):SetBlock({|| nPartKB  })     
oPromo:Cell("VALDIW" ):SetBlock({|| nValDiw  })     //20131010
oPromo:Cell("Z3INICIO" ):SetBlock({|| dInicio  })     
oPromo:Cell("Z3FIM" ):SetBlock({|| dFim  })     

While !oReport:Cancel()  .and. (cArqTra)->(!Eof())
    
    //imprime nome e código do grupo economico               
    
    _cGrpEco  := (cArqTra)->GRPECO   
	cGrupoEco := IIF((cArqTra)->GRPECO=="ZZZZZZ"," ",(cArqTra)->GRPECO)
	cNomeEco  := IIF((cArqTra)->GRPECO=="ZZZZZZ","SEM GRUPO ECONOMICO",(cArqTra)->NOMGRPECO) 
	
	oGrupoEco:SetHeaderSection(.T.)  
	oGrupoEco:Init()			
	oGrupoEco:PrintLine()           
	
	while (cArqTra)->(!Eof()) .and. _cGrpEco == (cArqTra)->GRPECO   
        
		//imprime dados do cliente
    	
    	/*oCliente:Cell("GRPCLI" ):SetBlock({|| cGrupoCli })
		oCliente:Cell("NOMGRPCLI"):SetBlock({|| cNomeGrpo })
		oCliente:Cell("CLIENTE"):SetBlock({|| Substr(cCliente,1,6) })
		oCliente:Cell("LOJA"):SetBlock({||  cLoja})
		oCliente:Cell("NOMECLI"):SetBlock({||  cNome})
		oCliente:Cell("CNPJ"):SetBlock({|| cCnpj})
		oCliente:Cell("CODDIV"):SetBlock({||  cCodDiv })     
		oCliente:Cell("POTENC"):SetBlock({||  cPotenc })     
		oCliente:Cell("SEGMENTO" ):SetBlock({||  cSegmento })  */
		
    	cGrupoCli := IIF((cArqTra)->GRPCLI=="ZZZZZZ", " ",(cArqTra)->GRPCLI)
		cNomeGrpo := (cArqTra)->NOMGRPECO
    	cCliente := (cArqTra)->CLIENTE
		cLoja    := (cArqTra)->LOJA
		cNome    := (cArqTra)->NOMECLI
		cCnpj    := (cArqTra)->CNPJ
		cCodDiv  := (cArqTra)->CODDIV
		cPotenc  := (cArqTra)->POTENC 
		cSegmento := (cArqTra)->SEGMENTO                            
		
		//rel:oGrupoEco:oCliente 
		oCliente:SetHeaderSection(.T.)
		oCliente:Init()			
		oCliente:PrintLine()
		
		
		While (cArqTra)->(!Eof()) .and. _cGrpEco == (cArqTra)->GRPECO  .and. _cCliente == (cArqTra)->CLIENTE
			
			oReport:IncMeter()
	        		
	 		/*oPromo:Cell("CODPROM"):SetBlock({|| cPromo })
			oPromo:Cell("NOTA"):SetBlock({|| cNota  })
			oPromo:Cell("SERIE"	):SetBlock({|| cSerie })
			oPromo:Cell("ITEM"):SetBlock({|| cItem  })
			oPromo:Cell("PRODUTO"):SetBlock({|| cProduto })     
			oPromo:Cell("DESCPROD" ):SetBlock({|| cDesc    })     
			oPromo:Cell("QTDE"):SetBlock({||nQtde    })     
			oPromo:Cell("VLRTOT" ):SetBlock({|| nValorT  })     
			oPromo:Cell("LITROS" ):SetBlock({|| nLitros  })     
			oPromo:Cell("DESCON" ):SetBlock({|| nDesc  })     
			oPromo:Cell("DESPROM" ):SetBlock({|| nDesPro  })     
			oPromo:Cell("PARTDW" ):SetBlock({|| nPartDT  })     
			oPromo:Cell("PARTKB" ):SetBlock({|| nPartKB  })     
			oPromo:Cell("Z3INICIO" ):SetBlock({|| dInicio  })     
			oPromo:Cell("Z3FIM" ):SetBlock({|| dFim  })     */
		
			cPromo   := (cArqTra)->CODPROM                                         
			cNota    := (cArqTra)->NOTA                    
			cSerie   := (cArqTra)->SERIE  
			dEmissao := (cArqTra)->EMISSAO  //20131010  
			cItem    := (cArqTra)->ITEM
			cProduto := (cArqTra)->PRODUTO
			cDesc    := (cArqTra)->DESCPROD         
			nQtde    := (cArqTra)->QTDE
			nValorT  := (cArqTra)->VLRTOT   
			nLitros := (cArqTra)->LITROS
			nDesc   := (cArqTra)->DESCON
			nDesPro := (cArqTra)->DESPROM
			nPartDT := (cArqTra)->PARTDW
			nPartKB := (cArqTra)->PARTKB   
			nValDiw := (cArqTra)->VALDIW
			dInicio := (cArqTra)->Z3INICIO
			dFim    := (cArqTra)->Z3FIM
			
			//rel:oGrupoEco:oCliente:oPromo
			oPromo:SetHeaderSection(.T.)
			oPromo:Init()			
			oPromo:PrintLine()	
            

			(cArqTra)->(DbSkip())	 
		Enddo                         
		
		oCliente:Finish()			
	   	oPromo:Finish()
			   
		//(cArqTra)->(DbSkip())	
	 	_cCliente := (cArqTra)->CLIENTE
	Enddo    
	                    
    oGrupoEco:Finish()
	_cGrpEco := (cArqTra)->GRPECO
//   	oCliente:Finish()
		
	//(cArqTra)->(DbSkip())	
Enddo                       
	               
//oPromo:Finish() 
//oCliente:Finish()
oGrupoEco:Finish()
	

dbselectarea(cArqTra)
dbclosearea()

//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
// Revisar ate aqui
//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Return

Static Function _ValidPerg ()
local _aRegsPerg := {}

//                     PERGUNT                           TIPO TAM DEC VALID  F3      Opcoes   Help
aadd (_aRegsPerg, {01, "Grupo Economico de           ?", "C", 06,  0,  "",   "ZD",   {},      "Informe o Grupo Economico Inicial"})
aadd (_aRegsPerg, {02, "Grupo Economico ate          ?", "C", 06,  0,  "",   "ZD",   {},      "Informe o Grupo Economico Final"})
aadd (_aRegsPerg, {03, "Grupo de Clientes de         ?", "C", 06,  0,  "",   "ACY",  {},      "Informe o Grupo de Clientes Inicial"})
aadd (_aRegsPerg, {04, "Grupo de Clientes ate        ?", "C", 06,  0,  "",   "ACY",  {},      "Informe o Grupo de Clientes Final"})
aadd (_aRegsPerg, {05, "Cliente de                   ?", "C", 06,  0,  "",   "SA1",  {},      "Informe o Codigo de Clientes Inicial"})
aadd (_aRegsPerg, {06, "Cliente ate                  ?", "C", 06,  0,  "",   "SA1",  {},      "Informe o Codigo de Clientes Final"})
aadd (_aRegsPerg, {07, "Data Emissao de              ?", "D", 08,  0,  "",   "",     {},      "Informe a Data de Emissao Inicial"})
aadd (_aRegsPerg, {08, "Data Emissao ate             ?", "D", 08,  0,  "",   "",     {},      "Informe a Data de Emissao Final"})
aadd (_aRegsPerg, {09, "Cod Promocao de              ?", "C", 06,  0,  "",   "SZ3",  {},      "Informe o Codigo da Promocao Inicial"})
aadd (_aRegsPerg, {10, "Cod Promocao ate             ?", "C", 06,  0,  "",   "SZ3",  {},      "Informe o Codigo da Promocao Final"})

U_ValPerg (cPerg, _aRegsPerg)
Return	
