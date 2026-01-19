#include 'protheus.ch'
#include 'parmtype.ch'

#define _LEGEN		1
#define _FILIAL 	2
#define _PEDIDO 	3
#define _EMIPC 		4
#define _FORNECE	5
#define _AGAPROV	6
#define _TEMPPED	7
#define _ITEM		8
#define _GRUPO		9
#define _CODPROD	10	
#define _DESCPROD	11		
#define _UNIDADE	12
#define _QUANTID	13
#define _VLRUNIT	14
#define _VLRTOTAL	15
#define _FRETE		16
#define _OBS		17
#define _COMPRADOR  18
#define _RECSCR		19

/*/{Protheus.doc} AMBA002
Mapa de Aprovação

@author 		Fabio S. Assarice	
@since 			18/05/2017
@description 	Exibe Pedidos de Compra com aprovações pendentes do usuário que está logado. 

@obs			Atualização 2021.05.25. Eurai Rapelli - #69695 - MAPA DE APROVACOES
@obs			Atualização 2021.06.15. Eurai Rapelli - #70183 - MAPA DE APROVACOES
@obs			Atualização 2021.06.22. Eurai Rapelli - #70505 - wTMH Ambipar MAPA DE APROVACOES
@obs			Atualização 2022.03.07. Eurai Rapelli - #79274 - Mapa de aprovacao - exportacao Excel
/*/
user function AMBA002()	
	Local	oSize		:=	NIL
	Local	oDlg		:=	NIL
		
	Local	cTitulo		:=	"Mapa de Aprovação"
	Local	aButtons	:=	{}
		
	Local	w 		  	:=	0
	Private	aPedidos	:=	{}
	Private bAtuList	:=	{|| Processa( { || CursorWait() , fCargaList(), oLista:SetArray(aPedidos),oLista:Refresh(),oDlg:Refresh(),oLista:Gotop() , CursorArrow() } , "Carregando informações")}  
 	Private bRefresh	:=	{|| Eval(bAtuList)}
 	Private nColsList 	:= 	0
	Private	aOrdList	:= 	{}
	Private	aAprNome	:=	{}
	Private	aAprCod		:=	{}
	Private	cSel		:=	""
	Private	oLista		:=	NIL
	Private	oPedCount	:=	""
	Private cNomeAprov	:=	""
	
	Pergunte("MTA097",.F.)

	oSize := FwDefSize():New(.T.)        
	
	oSize:lLateral     := .F. 

	oSize:AddObject( "FILTRO",  100, 6, .T., .T. ) // Totalmente dimensionavel	     
	oSize:AddObject( "BROWSER",  100, 80, .T., .T. ) // Totalmente dimensionavel
	
	oSize:lProp 	:= .T. // Proporcional             
	//oSize:aMargins 	:= { 5, 5, 5, 5 } // Espaco ao lado dos objetos 0, entre eles 3 
	
	oSize:Process() 	   // Dispara os calculos 
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM  oSize:aWindSize[1],oSize:aWindSize[2] TO oSize:aWindSize[3],oSize:aWindSize[4]  PIXEL 	

	fGetAprovs()
	
	@ oSize:GetDimension("FILTRO","LININI")+3    ,oSize:GetDimension("FILTRO","COLINI")     SAY "Aprovador: " Of oDlg PIXEL SIZE 56 ,9
	oCombo1 := TComboBox():New(oSize:GetDimension("FILTRO","LININI")    ,oSize:GetDimension("FILTRO","COLINI")+40 ,{|u|if(PCount()>0,cSel:=u,cSel)},;
									aAprNome,100,20,oDlg,,{||Eval(bAtuList)},,,,.T.,,,,{||U_AMBVLDGP("000084")}	,,,,,'cSel')	

	@ oSize:GetDimension("FILTRO","LININI")+3    ,oSize:GetDimension("FILTRO","COLINI")+160     SAY oPedCount PROMPT  " Pedidos " Of oDlg PIXEL SIZE 56 ,9
	
	//Atualização 2021.05.25. Eurai Rapelli - #69695 - MAPA DE APROVACOES
	oLista := TcBrowse():New(oSize:GetDimension("BROWSER","LININI")  ,oSize:GetDimension("BROWSER","COLINI"), oSize:GetDimension("BROWSER","COLEND"), oSize:GetDimension("BROWSER","LINEND")-70  ,;
									  ,,,oDlg,,,,,,,,,,,,.f.,,.t.,,.f.,,,,)

 	oLista:AddColumn( TcColumn():New( "Status "				  	,{ || If(Empty(aPedidos[oLista:nAt,_LEGEN])	,''		,LoadBitmap(Nil,aPedidos[oLista:nAt,_LEGEN]))	}	, ""  ,,, "CENTER"  	,010,.T.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Filial "				  	,{ || aPedidos[oLista:nAt,_FILIAL]				}	, "@!" ,,, "LEFT"  	,035,.f.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Pedido "				  	,{ || aPedidos[oLista:nAt,_PEDIDO]				}	, "@!" ,,, "CENTER"	,035,.f.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Emissao PC "			  	,{ || aPedidos[oLista:nAt, _EMIPC]				}	, "@!" ,,, "CENTER"	,035,.f.,.f.,,,,.f.,) ) 
	oLista:AddColumn( TcColumn():New( "Fornecedor "			  	,{ || aPedidos[oLista:nAt,_FORNECE]				}	, "@!" ,,, "LEFT"  	,035,.f.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Dia(s) Aprov. "		  	,{ || aPedidos[oLista:nAt,_AGAPROV]				}	, "@!" ,,, "LEFT"  	,035,.f.,.f.,,,,.f.,) )	
	oLista:AddColumn( TcColumn():New( "Dia(s) Pedido"		  	,{ || aPedidos[oLista:nAt,_TEMPPED]				}	, "@!" ,,, "LEFT"  	,035,.f.,.f.,,,,.f.,) )	
	oLista:AddColumn( TcColumn():New( "Item "		  			,{ || aPedidos[oLista:nAt,_ITEM]				}	, "@!" ,,, "LEFT"  	,035,.f.,.f.,,,,.f.,) )		
	oLista:AddColumn( TcColumn():New( "Grupo "		  			,{ || aPedidos[oLista:nAt,_GRUPO]				}	, "@!" ,,, "LEFT"  	,035,.f.,.f.,,,,.f.,) )		
	oLista:AddColumn( TcColumn():New( "Cod. Prod. "		  		,{ || aPedidos[oLista:nAt,_CODPROD]				}	, "@!" ,,, "LEFT"  	,035,.f.,.f.,,,,.f.,) )		
	oLista:AddColumn( TcColumn():New( "Produto "		  		,{ || aPedidos[oLista:nAt,_DESCPROD]			}	, "@!" ,,, "LEFT"  	,035,.f.,.f.,,,,.f.,) )	
	oLista:AddColumn( TcColumn():New( "Unidade "		  		,{ || aPedidos[oLista:nAt,_UNIDADE]				}	, "@!" ,,, "LEFT"  	,035,.f.,.f.,,,,.f.,) )	
	oLista:AddColumn( TcColumn():New( "Quantidade "		  		,{ || aPedidos[oLista:nAt,_QUANTID]				}	, PesqPict('SC7','C7_QUANT') ,,, "RIGHT" 	,035,.f.,.f.,,,,.f.,) )	
	oLista:AddColumn( TcColumn():New( "Vlr Unitario "		  	,{ || aPedidos[oLista:nAt,_VLRUNIT]				}	, PesqPict('SC7','C7_PRECO') ,,, "RIGHT" 	,035,.f.,.f.,,,,.f.,) )	
	oLista:AddColumn( TcColumn():New( "Valor Total "		  	,{ || aPedidos[oLista:nAt,_VLRTOTAL]			}	, PesqPict('SC7','C7_TOTAL') ,,, "RIGHT" 	,035,.f.,.f.,,,,.f.,) )	
	oLista:AddColumn( TcColumn():New( "Valor Frete "		  	,{ || aPedidos[oLista:nAt,_FRETE]				}	, PesqPict('SC7','C7_VALFRE') ,,, "RIGHT" 	,035,.f.,.f.,,,,.f.,) )	 	 
	oLista:AddColumn( TcColumn():New( "Observações "		  	,{ || aPedidos[oLista:nAt,_OBS]					}	, "@!" ,,, "LEFT"  	,035,.f.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Comprador "		  		,{ || aPedidos[oLista:nAt,_COMPRADOR]			}	, "@!" ,,, "LEFT"  	,035,.f.,.f.,,,,.f.,) )
 
	oLista:bHeaderClick 	:= { |o,x,y|  OrderList( o , x , y , @oLista  , @oDlg , @aPedidos, @aOrdList )  }					
	
	//oVeiculo:bLDblClick		:= { || U_TMSAZ031(aVeiculos[oVeiculo:nAt,VEI_UVIAG]) }   

	nColsList := Len(oLista:aColumns)
	aOrdList	:= Array(nColsList)

	Eval(bAtuList)
	
	oLista:SetArray(aPedidos)
	
	For w := 01 to nColsList 
		oLista:SetHeaderImage( w , "COLRIGHT" )
	Next w
	
	Aadd(aButtons, {"", {|| fPrint() 				}, "Imprimir"})	     
/*	
	Aadd(aButtons, {"", {||SCR->(dbGoTo(aPedidos[oLista:nAt,_RECSCR])),A097Visual("SCR",aPedidos[oLista:nAt,_RECSCR]	,2) 				}, "Consulta pedido"})  
	Aadd(aButtons, {"", {||SCR->(dbGoTo(aPedidos[oLista:nAt,_RECSCR])),A097Consulta("SCR",aPedidos[oLista:nAt,_RECSCR]	,2)					}, "Consulta Saldos"})  
	Aadd(aButtons, {"", {||SCR->(dbGoTo(aPedidos[oLista:nAt,_RECSCR])),A097Libera("SCR",aPedidos[oLista:nAt,_RECSCR]	,4),Eval(bRefresh)	}, "Liberar"})  	
*/	 
	SetKEY(VK_F5,{|| Eval(bRefresh)})

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()},,aButtons)
	
	SetKEY(VK_F5,{||})
	
return

static function fCargaList()
	Local	cAliasPed	:= 	""
	Local	nCount		:=	0	
	Local	nI			:=	0
	Local	nLinha		:=	0
	Local	cPicVal		:=	PesqPict("SC7","C7_TOTAL")
	Local 	dEmissao		
	Local 	dUltApro	
	Local	nDias		:=	0
	Local	cCorApro	:=	""
	Local	nDiasAprov	:=	0
	Local	nSel		:=	0
	Local	aPedCount	:=	{}
	Local	nPos		:=	0
	Local w := 0

	nSel := aScan(aAprCod ,{|x| AllTrim(cSel) == x[1]})
	
	cAliasPed	:= 	fConsPed(aAprCod[nSel][2])
	
	cNomeAprov := UsrFullName(aAprCod[nSel][2])
	
	(cAliasPed)->(dbGoTop())
	Count To nCount
	(cAliasPed)->(dbGoTop())
	
	ProcRegua(nCount)
	
	aPedCount	:=	{}
	aPedidos := {}
	While (cAliasPed)->(!Eof())
		IncProc("Pedido " + (cAliasPed)->C7_NUM)
		
		If (nPos := aScan(aPedCount,{|x| x == (cAliasPed)->C7_FILIAL + (cAliasPed)->C7_NUM})) == 0
			aAdd(aPedCount, (cAliasPed)->C7_FILIAL + (cAliasPed)->C7_NUM )
		EndIf
		
		aAdd(aPedidos,Array(nColsList+1))
		nLinha := Len(aPedidos)
				
		dEmissao := StoD((cAliasPed)->C7_EMISSAO) 	
		dUltApro := StoD((cAliasPed)->ULT_LIBER) 	
		nDias := Date() - dEmissao
		nDiasAprov := Date() - (If(Empty(dUltApro),dEmissao,dUltApro))
		
		If nDias <= 1
			aPedidos[nLinha][_LEGEN] := "BR_AZUL"
		ElseIf nDias == 2
			aPedidos[nLinha][_LEGEN] := "BR_AMARELO"
		ElseIf nDias >= 3
			aPedidos[nLinha][_LEGEN] := "BR_VERMELHO"
		EndIf
		 
		aPedidos[nLinha][_FILIAL]    := (cAliasPed)->C7_FILIAL + " - " + FWFilialName("00",(cAliasPed)->C7_FILIAL )
		aPedidos[nLinha][_PEDIDO]    := (cAliasPed)->C7_NUM
		aPedidos[nLinha][_EMIPC]     := DtoC(dEmissao)
		aPedidos[nLinha][_FORNECE]   := (cAliasPed)->A2_NOME
		aPedidos[nLinha][_AGAPROV]   := nDiasAprov
		aPedidos[nLinha][_TEMPPED]   := nDias
		aPedidos[nLinha][_ITEM]      := (cAliasPed)->C7_ITEM
		aPedidos[nLinha][_GRUPO]     := (cAliasPed)->C7_ZZGRUPO
		aPedidos[nLinha][_CODPROD]   := (cAliasPed)->C7_PRODUTO
		aPedidos[nLinha][_DESCPROD]  := (cAliasPed)->C7_DESCRI
		aPedidos[nLinha][_UNIDADE]   := (cAliasPed)->C7_UM
		// aPedidos[nLinha][_QUANTID]   := Transform((cAliasPed)->C7_QUANT,cPicVal)
		// aPedidos[nLinha][_VLRUNIT]   := Transform((cAliasPed)->C7_PRECO,cPicVal)
		// aPedidos[nLinha][_VLRTOTAL]  := Transform((cAliasPed)->C7_TOTAL,cPicVal)
		// aPedidos[nLinha][_FRETE]     := Transform((cAliasPed)->C7_VALFRE,cPicVal)
		aPedidos[nLinha][_QUANTID]   := (cAliasPed)->C7_QUANT
		aPedidos[nLinha][_VLRUNIT]   := (cAliasPed)->C7_PRECO
		aPedidos[nLinha][_VLRTOTAL]  := (cAliasPed)->C7_TOTAL
		aPedidos[nLinha][_FRETE]     := (cAliasPed)->C7_VALFRE
		aPedidos[nLinha][_OBS]       := (cAliasPed)->C7_OBS
		aPedidos[nLinha][_COMPRADOR] := UsrFullName( AllTrim((cAliasPed)->C7_USER) )
		aPedidos[nLinha][_RECSCR]    := (cAliasPed)->SCRREC
 
		(cAliasPed)->(dbSkip())	
	EndDo
	
	(cAliasPed)->(dbCloseArea()) 
	
	For w := 01 to nColsList 
		oLista:SetHeaderImage( w , "COLRIGHT" )
	Next w
	
	oPedCount:cCaption := AllTrim(Str(Len(aPedCount))) + " Pedido(s)"  
return		
		
		
static function fConsPed(cCodApr)
	Local	cAliasPed	:=	GetNextAlias()
	Local	cUsuSCR		:=	cCodApr

	//Atualização 2021.06.22. Eurai Rapelli - #70505 - wTMH Ambipar MAPA DE APROVACOES

	BeginSQL Alias cAliasPed
		SELECT DISTINCT 
			C7_ITEM,
			C7_ZZGRUPO,
			C7_PRODUTO,
			REPLACE(C7_DESCRI, '''', ' ') as C7_DESCRI, //Lucas Raminelli - 14/07/2020 - Correção erro log caracter especial
			C7_UM,
			C7_QUANT,
			C7_PRECO,
			C7_TOTAL,
			C7_VALFRE,
			REPLACE(C7_OBS, '''', ' ') as C7_OBS,  //Lucas Raminelli - 14/07/2020 - Correção erro log caracter especial
			C7_FILIAL,
			C7_NUM,
			C7_USER,
			A2_NOME,
			A2_CGC,
			CR_USER,
			C7_EMISSAO,
			SCR.R_E_C_N_O_ SCRREC,
			(SELECT TOP 1 CR_DATALIB  FROM  %TABLE:SCR% SCR
			WHERE SCR.%NOTDEL% AND CR_FILIAL = SC7.C7_FILIAL AND CR_TIPO IN ('PC','IP') AND CR_NUM = SC7.C7_NUM AND CR_LIBAPRO <> ''
			ORDER BY CR_NIVEL DESC) AS ULT_LIBER					
		FROM 
			%TABLE:SC7% SC7
			INNER JOIN %TABLE:SA2% SA2 ON SA2.%NOTDEL% AND SA2.A2_COD = SC7.C7_FORNECE AND SA2.A2_LOJA = SC7.C7_LOJA AND SA2.A2_FILIAL = SUBSTRING(SC7.C7_FILIAL,1,2)
			INNER JOIN %TABLE:SCR% SCR ON SCR.%NOTDEL% AND SCR.CR_NUM = SC7.C7_NUM AND SCR.CR_FILIAL = SC7.C7_FILIAL 
		WHERE
	  		SC7.%NOTDEL% AND
	  		SCR.CR_TIPO IN ('PC','IP') AND 
	  		SCR.CR_STATUS = '02' AND
	  		SCR.CR_USER = %EXP:cUsuSCR% AND
	  		SC7.C7_RESIDUO <> 'S'
	  	ORDER BY 
	  		CR_USER,
	  		C7_FILIAL,
			C7_NUM,
			C7_ITEM ASC
	EndSQL
return(cAliasPed)		


//+-------------------------------------------
//|Função: OrderList - Ordena grid
//+-------------------------------------------     
                                                                      
STATIC FUNCTION OrderList( oObj , nCol , nLin , oGrid  , oDlg , aDados,aOrd)
	Local	nCols	:=	Len(oObj:aColumns)
	Local w := 0

	For w := 1 to nCols
		oGrid:SetHeaderImage( w , "COLRIGHT" )
	Next w
	   
	
	If Empty(aOrd[nCol])
		aDados := aSort( aDados ,,, { |x,y| x[nCol]  < y[nCol]  } )
		aOrd[nCol] := 'C'
		oGrid:SetHeaderImage( nCol , "COLDOWN" ) 
	Else
		aDados := aSort( aDados ,,, { |x,y| x[nCol]  > y[nCol]  } )	
		aOrd[nCol] := ''    
		oGrid:SetHeaderImage( nCol , "ZZCOLUP" ) 
	EndIf   
	
	oGrid:Refresh()
	oDlg:Refresh()
RETURN()

static function fGetAprovs()
	Local	cAliasApr		:=	GetNextAlias()
	Local	cUsuSCR			:=	RetCodUsr()
	Local	aTmp			:=	{}
	Local	nI				:=	0
	
	BeginSQL Alias cAliasApr
		SELECT DISTINCT
			CR_USER
		FROM
			%TABLE:SCR% AS SCR
		WHERE 
			SCR.%NOTDEL%
			AND CR_USER <> %EXP:cUsuSCR%
			AND SCR.CR_STATUS = '02' 
	EndSQL
	
	aAdd(aAprNome,UsrFullName(cUsuSCR))
	aAdd(aAprCod,{UsrFullName(cUsuSCR),cUsuSCR})
		
	while ( (cAliasApr)->(!Eof()) )
		aAdd(aTmp,{UsrFullName((cAliasApr)->CR_USER),(cAliasApr)->CR_USER})
		(cAliasApr)->(dbSkip())
	Enddo
	(cAliasApr)->(dbCloseArea())
	
	aTmp := aSort( aTmp ,,, { |x,y| x[1]  < y[1]  } )	
	
	For nI := 1 to Len(aTmp)
		aAdd(aAprNome,aTmp[nI][1])
		aAdd(aAprCod,{aTmp[nI][1],aTmp[nI][2]}	)
	Next nI
return()


static function fPrint()
	Local 	oReport

	oReport := ReportDef()
	oReport:PrintDialog()

return()

//+-------------------------------------------
//|Função: ReportDef - Definicao do objeto do relatorio personalizavel e das secoes que serao utilizadas. 
//+-------------------------------------------
Static Function ReportDef()
	Local 	oReport
	Local 	oSection1
	Local 	cReport 		:= "AMBA002" 				// Nome do relatorio
	Local 	cDescri 		:= "Este programa tem a função de emitir a lista de pedidos do Mapa de Aprovação" 
	Local 	cTitulo 		:= "Mapa de Aprovação - " + cNomeAprov
	Local	nI				:=	0
	
	oReport := TReport():New(cReport, cTitulo, ""/*cPerg*/, {|oReport| ReportPrint(oReport)}, cDescri) 

	oReport:SetPortrait()	//Imprime o relatorio no formato retrato

	
	oSection1 := TRSection():New(oReport, "PEDIDOS" , {""})

	For nI := 1 to Len(oLista:aColumns)
		If ! oLista:aColumns[nI]:lBitmap
			TRCell():New(oSection1, AllTrim(Str(nI)), "", oLista:aColumns[nI]:cHeading	, oLista:aColumns[nI]:cPicture , 70	,/*lPixel*/,{||})
		EndIf
	Next nI

		
return oReport

//+-------------------------------------------
//|Função: ReportPrint - Imprime o objeto oReport definido na funcao ReportDef.
//+-------------------------------------------
Static Function ReportPrint(oReport)
	Local	nI				:=	0
	Local	nY				:=	0
	Private	oSection 		:= 	oReport:Section(1)	
	Private xVal		
		
	oSection:Init()
	For nI := 1 to Len(oLista:aArray)
		For nY := 1 To (Len(oSection:aCell) - 1)
			xVal := oLista:aArray[nI][Val(oSection:aCell[nY]:cName)]
			// If ValType( xVal ) == 'N'
			// 	xVal := Alltrim(Str(xVal))
			// ElseIf ValType( xVal ) == 'D'
			// 	xVal := DtoC(xVal)
			// EndIf
			// oSection:Cell(oSection:aCell[nY]:cName):SetBlock( &( "{||'" + xVal + "'}") )
			oSection:Cell(oSection:aCell[nY]:cName):SetValue( xVal )
		Next nY
		oSection:PrintLine()
	Next nI
	oSection:Finish()
		
return
