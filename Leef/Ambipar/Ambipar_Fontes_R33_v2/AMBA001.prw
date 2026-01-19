#include 'protheus.ch'
#include 'parmtype.ch'

#define _LEGPC		1
#define _FILIAL 	2
#define _PEDIDO 	3
#define _EMIPC 		4
#define _FORNECEDOR 5
#define _DTENTREGA 	6
#define _LEGEN		7
#define _DTENTRADA 	8
#define _RESIDUO 	9
#define _APROVADO 	10
#define _SALDO		11
#define _VALOR		12
#define _APROVADOR	13
#define _OBSAPROV	14

/*/{Protheus.doc} AMBA001
Painel de Pedidos do Usuário
@author Fabio S. Assarice	
@since 25/04/2017
@version P11.8
@return N/A
@description - Mostra pedidos de compras abertos por usuário ou seu grupo de compras e o status atual, desde a aprovação até o lançamento
/*/


user function AMBA001()

	Local	oSize		:=	NIL
	Local	oDlg		:=	NIL
	Local	oLista		:=	NIL	
	Local	cTitulo		:=	"Painel de Pedidos do Usuário"
	Local	aButtons	:=	{}
	
	Local	w 		  	:=	0
	Private	aPedidos	:=	{}
	Private oProcess 	:= 	NIL
	Private bAtuList	:=	{|| oProcess := MsNewProcess():New({|| fCargaList()},"Carregando informações","Pedidos...",.t.),oProcess:Activate(),oLista:SetArray(aPedidos),oLista:Refresh(),oDlg:Refresh(),oLista:Gotop()}
 	Private bRefresh		:=	{|| Eval(bAtuList)}
 	Private nColsList 	:= 	0
	Private	aOrdList	:= 	{}
	Private aLegPC	:=	{	{ 'BR_AZUL'				, 'Em Aprovação' 					} , ;
							{ 'BR_VIOLETA'			, 'Reprovado'						} , ;
							{ 'BR_CINZA'			, 'Eliminado Por Resíduo'			} , ;
							{ 'BR_VERDE'			, 'Aguardando Entrega'   			} , ;	
							{ 'BR_AMARELO'			, 'Entregue Parcial'				} , ;							
							{ 'BR_VERMELHO'	  		, 'Pedido Finalizado'   			}   }
											
	Private aLegEN	:=	{	{ 'BR_AZUL'				, 'Pedido no Prazo' 										} , ;	
							{ 'BR_LARANJA'			, 'Pedido com Atraso'										} , ;					
							{ 'BR_VERDE'			, 'Entregue no Prazo'   									} , ;
							{ 'BR_VERMELHO'			, 'Entregue com Atraso'										}  }
														
	oSize := FwDefSize():New(.T.)        
	
	oSize:lLateral     := .F. 
	     
	//oSize:aWorkArea := {000,000, 700, 300 }
	oSize:AddObject( "BROWSER",  100, 100, .T., .T. ) // Totalmente dimensionavel
	
	oSize:lProp 	:= .T. // Proporcional             
	oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3 
	
	oSize:Process() 	   // Dispara os calculos 
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM  oSize:aWindSize[1],oSize:aWindSize[2] TO oSize:aWindSize[3],oSize:aWindSize[4]  PIXEL 	
	
	oLista := TcBrowse():New(oSize:GetDimension("BROWSER","LININI")  ,oSize:GetDimension("BROWSER","COLINI"), oSize:GetDimension("BROWSER","COLEND"), oSize:GetDimension("BROWSER","LINEND")  ,;
									  ,,,oDlg,,,,,,,,,,,,.f.,,.t.,,.f.,,,,)

    //Legendas de veiculos
	oLista:AddColumn( TcColumn():New( "PC "				  	,{ || If(Empty(aPedidos[oLista:nAt,_LEGPC])	,''		,LoadBitmap(Nil,aPedidos[oLista:nAt,_LEGPC]))	}	, ""  ,,, "CENTER"  	,010,.T.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Filial "				  	,{ || aPedidos[oLista:nAt,_FILIAL]				}	, "@!" ,,, "LEFT"  	,035,.f.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Pedido "				  	,{ || aPedidos[oLista:nAt,_PEDIDO]				}	, "@!" ,,, "CENTER"  	,035,.f.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Emissao PC "			  	,{ || aPedidos[oLista:nAt, _EMIPC]				}	, "@!" ,,, "CENTER"  	,035,.f.,.f.,,,,.f.,) ) 
	oLista:AddColumn( TcColumn():New( "Fornecedor "			  	,{ || aPedidos[oLista:nAt,_FORNECEDOR]			}	, "@!" ,,, "LEFT"  	,035,.f.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Dt. Entrega "		  	,{ || aPedidos[oLista:nAt, _DTENTREGA]				}	, "@!" ,,, "CENTER"  	,035,.f.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "ENTREGA "		  	,{ || If(Empty(aPedidos[oLista:nAt,_LEGEN])	,''		,LoadBitmap(Nil,aPedidos[oLista:nAt,_LEGEN]))	}	, ""  ,,, "CENTER"  	,010,.T.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Dt. Entrada "		  	,{ || aPedidos[oLista:nAt, _DTENTRADA]				}	, "@!" ,,, "CENTER"  	,035,.f.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Residuo? "			  	,{ || aPedidos[oLista:nAt,_RESIDUO]				}	, "@!" ,,, "CENTER"  	,035,.f.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Liberado? "			  	,{ || aPedidos[oLista:nAt,_APROVADO]			}	, "@!" ,,, "CENTER"  	,035,.f.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Saldo "				  	,{ || aPedidos[oLista:nAt,_SALDO]				}	, "@!" ,,, "RIGHT"  	,035,.f.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Valor Total "		  	,{ || aPedidos[oLista:nAt,_VALOR]				}	, "@!" ,,, "RIGHT"  	,035,.f.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Aprovador "			  	,{ || aPedidos[oLista:nAt,_APROVADOR]			}	, "@!" ,,, "LEFT"  	,035,.f.,.f.,,,,.f.,) )
	oLista:AddColumn( TcColumn():New( "Obs. Aprov. "		  	,{ || aPedidos[oLista:nAt,_OBSAPROV]			}	, "@!" ,,, "LEFT"  	,035,.f.,.f.,,,,.f.,) )	
	
	oLista:bHeaderClick 	:= { |o,x,y|  OrderList( o , x , y , @oLista  , @oDlg , @aPedidos, @aOrdList )  }					
	
	//oVeiculo:bLDblClick		:= { || U_TMSAZ031(aVeiculos[oVeiculo:nAt,VEI_UVIAG]) }   

	oLista:SetArray(aPedidos)

	For w := 01 to Len(oLista:aColumns) 
		oLista:SetHeaderImage( w , "COLRIGHT" )
	Next w       	
	
	nColsList := Len(oLista:aColumns)
	aOrdList	:= Array(nColsList)
   
	Eval(bAtuList)
	 
	SetKEY(VK_F5,{|| Eval(bRefresh)})
	
	aAdd(aButtons, { 'CARGA' , { || BrwLegenda(cTitulo,'Legenda Pedido',aLegPC) } , "Legenda Pedido" } )
	aAdd(aButtons, { 'CARGA' , { || BrwLegenda(cTitulo,'Legenda Entrega',aLegEN) } , "Legenda Entrega" } )     
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()},,aButtons)
	
	SetKEY(VK_F5,{||})
return
		
static function fCargaList()
	Local	cAliasQ		:=	GetNextAlias()
	Local	nI			:=	0
	Local	cUsuPed		:=	RetCodUsr()
	Local	nLinha		:=	0
	Local	cPicVal		:=	PesqPict("SC7","C7_TOTAL")
	Local	aAprov		:=	{}
		
	BeginSQL Alias cAliasQ
		SELECT 
			C7_FILIAL AS FILIAL, 
			C7_NUM AS PEDIDO, 
			C7_EMISSAO AS EMIPC, 
			A2_NOME AS FORNECEDOR, 
			A2_NREDUZ AS FORNFANTA, 
			C7_DATPRF AS DTENTREGA, 
			D1_DTDIGIT AS DTENTRADA,
			C7_RESIDUO AS RESIDUO, 
			C7_CONAPRO AS APROVADO, 
			SUM(C7_QUJE) AS QTDATEND,
			SUM(C7_QUANT) AS QTDE,
			SUM(C7_QUANT-(C7_QUJE+C7_QTDACLA))  AS SALDO,
			SUM(C7_TOTAL) AS VALOR,
			(SELECT TOP 1 CR_STATUS + '|' + CR_USER + ' | ' + IsNull(Cast(Cast(CR_OBS As VarBinary)as VarChar(250)),'') FROM %TABLE:SCR% SCR
			WHERE SCR.%NOTDEL% AND CR_FILIAL = SC7.C7_FILIAL AND CR_TIPO = 'PC' AND CR_NUM = SC7.C7_NUM AND CR_STATUS NOT IN ('03','05')
			ORDER BY CR_NIVEL) AS LIBERACAO
		FROM 
			%TABLE:SC7% AS SC7
			INNER JOIN %TABLE:SA2% AS SA2 ON SA2.%NOTDEL% AND A2_FILIAL = LEFT(C7_FILIAL,2) AND A2_COD = C7_FORNECE AND A2_LOJA = C7_LOJA
			LEFT JOIN %TABLE:SD1% AS SD1 ON SD1.%NOTDEL% AND D1_FILIAL=C7_FILIAL AND D1_PEDIDO=C7_NUM AND D1_ITEMPC=C7_ITEM
		WHERE 
			SC7.%NOTDEL% AND 
			(C7_USER = %EXP:cUsuPed% OR C7_USER IN ( 
					SELECT AJ_USER FROM %TABLE:SAJ% AS SAJ
					WHERE SAJ.%NOTDEL%
					AND AJ_GRCOM IN 
						(SELECT DISTINCT AJ_GRCOM FROM %TABLE:SAJ% AS SAJCOM WHERE SAJCOM.%NOTDEL% AND AJ_FILIAL=%XFILIAL:SAJ% AND AJ_USER=%EXP:cUsuPed% ) 
					)	
			) 			
			AND (
			((C7_QUJE=C7_QUANT OR C7_RESIDUO = 'S') AND C7_EMISSAO >= '20170801' ) 
			OR
			((C7_QUJE<C7_QUANT AND C7_RESIDUO <> 'S')  )
			)
		GROUP BY
			C7_FILIAL, C7_NUM, C7_EMISSAO, A2_NOME, A2_NREDUZ, C7_DATPRF, D1_DTDIGIT , C7_RESIDUO, C7_CONAPRO
		ORDER BY
			C7_FILIAL, C7_NUM		
	EndSQL
	
	aPedidos := {}
	While ( (cAliasQ)->(!Eof()) )

		aAdd(aPedidos,Array(nColsList))
		nLinha := Len(aPedidos)
		oProcess:IncRegua1("Pedido " + (cAliasQ)->PEDIDO) 
		
		If (cAliasQ)->RESIDUO=="S"
			aPedidos[nLinha][_LEGPC] := "BR_CINZA"
		ElseIf (cAliasQ)->APROVADO=="B" .And. (cAliasQ)->QTDATEND < (cAliasQ)->QTDE
			aPedidos[nLinha][_LEGPC] := "BR_AZUL"
		ElseIf (cAliasQ)->APROVADO=="L" .and. (cAliasQ)->SALDO == 0
			aPedidos[nLinha][_LEGPC] := "BR_VERMELHO"
		ElseIf (cAliasQ)->APROVADO=="L" .and. (cAliasQ)->QTDATEND == 0
			aPedidos[nLinha][_LEGPC] := "BR_VERDE"
		ElseIf (cAliasQ)->APROVADO=="L" .and. (cAliasQ)->QTDATEND > 0
			aPedidos[nLinha][_LEGPC] := "BR_AMARELO"			
		EndIf	
		//aPedidos[nLinha][_LEGEN] := "BR_VIOLETA"	
		//aPedidos[nLinha][_LEGEN] := "BR_AMARELO"
		//aPedidos[nLinha][_LEGEN] := "BR_BRANCO"
		
		If Empty((cAliasQ)->DTENTRADA)
			If StoD((cAliasQ)->DTENTREGA) >= Date()
				aPedidos[nLinha][_LEGEN] := "BR_AZUL" // No Prazo
			Else
				aPedidos[nLinha][_LEGEN] := "BR_LARANJA" //Atrasado
			EndIf		
		Else
			If StoD((cAliasQ)->DTENTRADA) <= StoD((cAliasQ)->DTENTREGA) 
				aPedidos[nLinha][_LEGEN] := "BR_VERDE" // Entregue No Prazo
			Else
				aPedidos[nLinha][_LEGEN] := "BR_VERMELHO" //Entregue Fora do Prazo
			EndIf			
		EndIf				

		aPedidos[nLinha][_FILIAL] := (cAliasQ)->FILIAL + " - " + FWFilialName("00",(cAliasQ)->FILIAL) 
		aPedidos[nLinha][_PEDIDO] := (cAliasQ)->PEDIDO
		aPedidos[nLinha][_EMIPC] := DtoC(StoD((cAliasQ)->EMIPC))
		aPedidos[nLinha][_FORNECEDOR] := (cAliasQ)->FORNECEDOR
		aPedidos[nLinha][_DTENTREGA] := DtoC(StoD((cAliasQ)->DTENTREGA))
		aPedidos[nLinha][_DTENTRADA] := DtoC(StoD((cAliasQ)->DTENTRADA))
		aPedidos[nLinha][_RESIDUO] := IIf((cAliasQ)->RESIDUO=="S","Sim","Não")
		aPedidos[nLinha][_APROVADO] := IIf((cAliasQ)->APROVADO=="L","Liberado","Bloqueado")
		aPedidos[nLinha][_SALDO] := (cAliasQ)->SALDO
		aPedidos[nLinha][_VALOR] := Transform((cAliasQ)->VALOR,cPicVal)
		If Empty((cAliasQ)->LIBERACAO)
			aPedidos[nLinha][_APROVADOR] := ""
			aPedidos[nLinha][_OBSAPROV] :=	""
		Else
			aAprov := StrToKarr((cAliasQ)->LIBERACAO,"|")
			If aAprov[1] == "04"
				aPedidos[nLinha][_LEGPC] := "BR_VIOLETA"
				aPedidos[nLinha][_APROVADO] := "Reprovado"				
			EndIf
			aPedidos[nLinha][_APROVADOR] := UsrFullName ( AllTrim(aAprov[2]))
			aPedidos[nLinha][_OBSAPROV] := aAprov[3]		
		EndIf
				
		(cAliasQ)->(dbSkip())	
	EndDo
	
	(cAliasQ)->(dbCloseArea())
	
return()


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


