#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT097LOK
Ponto de Entrada para validar a aprovação de documento (pedidos)
@author Fabio S. Assarice	
@since 25/04/2017
@version P11.8
@return Boolean, Se deve processeguir com o processo de aprovação, onde o usuário poderá liberar ou rejeitar o documento/pedido
@description - Mostra para o aprovador, pedidos com o mesmo produto e fornecedor num prazo de 'n' dias (ZZ_DHISTAPR), em que o pedido foi rejeitado e eliminado residuo.
/*/


user function MT097LOK()
	Local	aArea		:=	GetArea()
	Local	cAliasQ		:=	GetNextAlias()
	Local	dDataIni	:= 	DaySub(dDataBase,SuperGetMv("ZZ_DHISTAPR",,90))
	Local	cTipo		:=	AllTrim(SCR->CR_TIPO)
	Local	cNumero		:=	AllTrim(SCR->CR_NUM)
	Local	lRet		:=	.T.
	Local	aDados		:=	{}

	If cTipo <> "PC" // tratamento especifico para pedidos de compra
		RETURN(.T.)	
	EndIf
	
	BeginSQL Alias cAliasQ
		SELECT
			SC7OLD.C7_NUM,
			SC7OLD.C7_PRODUTO,
			SC7OLD.C7_DESCRI,
			SC7OLD.C7_OBS,
			CR_USERLIB,
			CR_DATALIB,
			IsNull(Cast(Cast(CR_OBS As VarBinary)as VarChar(250)),'') AS CR_OBS
		FROM
			%TABLE:SC7% AS SC7PED
			INNER JOIN %TABLE:SC7% AS SC7OLD ON 
				SC7OLD.%NOTDEL% 
				AND SC7OLD.C7_FILIAL = SC7PED.C7_FILIAL
				AND SC7OLD.C7_PRODUTO = SC7PED.C7_PRODUTO
				AND SC7OLD.C7_FORNECE = SC7PED.C7_FORNECE
				AND SC7OLD.C7_LOJA = SC7PED.C7_LOJA	
				AND SC7OLD.C7_EMISSAO >= %EXP:DtoS(dDataIni)% 
				AND SC7OLD.C7_RESIDUO = 'S'	
				AND SC7OLD.C7_NUM <> SC7PED.C7_NUM	
			INNER JOIN %TABLE:SCR% AS SCR ON 
				CR_FILIAL = SC7OLD.C7_FILIAL 
				AND CR_TIPO = 'PC' 
				AND CR_NUM = SC7OLD.C7_NUM 
				AND CR_STATUS = '04'
		WHERE 
			SC7PED.%NOTDEL%
			AND SC7PED.C7_FILIAL = %XFILIAL:SC7%
			AND SC7PED.C7_NUM = %EXP:cNumero% 
	EndSQL
	// se o parametro MV_EXAPROV estiver .t. o sistema deve tirar o delet ao consultar o SCR quando o pedido estiver eliminado residuo
	
	(cAliasQ)->(dbGoTop())
	While ! (cAliasQ)->(EOF())
		aAdd(aDados,{;
			(cAliasQ)->C7_NUM,;
			(cAliasQ)->C7_PRODUTO,;
			(cAliasQ)->C7_DESCRI,;
			(cAliasQ)->C7_OBS,;
			UsrFullName ((cAliasQ)->CR_USERLIB),;
			DtoC(StoD((cAliasQ)->CR_DATALIB)),;
			(cAliasQ)->CR_OBS})		
		(cAliasQ)->(dbSkip())
	EndDo

	(cAliasQ)->(dbCloseArea())
	
	If Len(aDados) > 0
		lRet := fMostra(aDados)
	Else
		lRet := .T.
	EndIf
		
	RestArea(aArea)
return(lRet)


static function fMostra(aDados)
	Local 	aSize   		:= 	MsAdvSize(Nil,.f.,430)
	Local 	aInfo   		:= 	{ aSize[1] , aSize[2] , aSize[3] , aSize[4] , 0 , 0 }
	Local 	aObjects		:= 	{{040,040,.t.,.t.},{100,100,.t.,.t.},{020,020,.t.,.t.}}
	Local 	aPosObj 		:= 	MsObjSize(aInfo,aObjects,.f.)
	Local	nAltu			:=	aPosObj[3,3]  
	Local	nLarg			:=	aPosObj[3,4]
	Local 	aButtons 		:= 	{}
	Local	lRet			:=	.T.
	Local	oSize		:=	NIL // inserido em 25/01/2019 - Wanderson - Equalização de tamanho de tela
	Local w := 0
   
	Private aArray			:= 	aDados
  	Private oDlg			:= 	NIL
	Private	oGrid			:= 	NIL
	Private	nCols			:= 	{} 
	Private aOrd 	        :=	{}

  	//DEFINE DIALOG oDlg TITLE "Itens rejeitados recentemente" FROM aSize[7],0 To aSize[6],aSize[5] Of oMainWnd PIXEL  		    

		//oDlg:lMaximized := .t.
      						
		//oGrid := TcBrowse():New(003,003,nLarg - 005, nAltu - 007 ,,,,oDlg,,,,,,,,,,,,.f.,,.t.,,.f.,,,,)
		
		
		//************************ inserido em 25/01/2019 - Wanderson ************************
		oSize := FwDefSize():New(.T.)        
	
		oSize:lLateral     := .F. 
	     
		oSize:AddObject( "BROWSER",  100, 100, .T., .T. ) // Totalmente dimensionavel
	
		oSize:lProp 	:= .T. // Proporcional             
		oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3 
	
		oSize:Process() 	   // Dispara os calculos 
	
		DEFINE MSDIALOG oDlg TITLE "Itens rejeitados recentemente (com resíduos eliminados)" FROM  oSize:aWindSize[1],oSize:aWindSize[2] TO oSize:aWindSize[3],oSize:aWindSize[4] Of oMainWnd PIXEL 	

		oGrid := TcBrowse():New(oSize:GetDimension("BROWSER","LININI")  ,oSize:GetDimension("BROWSER","COLINI"), oSize:GetDimension("BROWSER","COLEND"), oSize:GetDimension("BROWSER","LINEND")  ,;
									  ,,,oDlg,,,,,,,,,,,,.f.,,.t.,,.f.,,,,)
		
		//************************************************************************************

		oGrid:AddColumn( TcColumn():New( "Pedido"    			,{ || aArray[oGrid:nAt,01]  	}	, "@!"					,,,"LEFT"	 ,035,.f.,.f.,,,,.f.,) )		
		oGrid:AddColumn( TcColumn():New( "Cod. Produto"    		,{ || aArray[oGrid:nAt,02]  	}	, "@!"					,,,"LEFT"	 ,050,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Produto"  			,{ || aArray[oGrid:nAt,03]		}	, "@!"					,,,"LEFT"    ,050,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Obs. Pedido"		    ,{ || aArray[oGrid:nAt,04]		}	, "@!"					,,,"LEFT"    ,250,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Usuário Rej."			,{ || aArray[oGrid:nAt,05]		}	, "@!"					,,,"LEFT"    ,050,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Data Rejeita"		    ,{ || aArray[oGrid:nAt,06]		}	, "@!"					,,,"LEFT"    ,050,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Obs. Rejeita"		    ,{ || aArray[oGrid:nAt,07]		}	, "@!"					,,,"LEFT"    ,250,.f.,.f.,,,,.f.,) )
	  		  	
		oGrid:bHeaderClick	:= 	{ |o,x,y|  fOrder( o , x , y , @oGrid  , @oDlg , @aArray, @aOrd )  	}	              								
		
		For w := 01 to Len(oGrid:aColumns) 
			oGrid:SetHeaderImage( w , "COLRIGHT" )
		Next w   
		
		oGrid:SetArray(aArray) 
		
		nCols := 	Len(oGrid:aColumns)
		aOrd 	:= 	Array(nCols)
		
		
	//ACTIVATE DIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| lRet := .T., oDlg:End()},{|| lRet := .F., oDlg:End() } , , aButtons)
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()},,aButtons)
	
return(lRet)

STATIC FUNCTION fOrder(oObj , nCol , nLin , oGrid  , oDlg , aDads , aOrd)
	Local 	w   	:=	0
	Local	nCols	:=	nCols

	For w := 1 to nCols
		oGrid:SetHeaderImage( w , "COLRIGHT" )
	Next w      
	
	oGrid:SetHeaderImage( nCol , "COLDOWN" )
	
	If Empty(aOrd[nCol])
		aDads := aSort( aDads ,,, { |x,y| x[nCol] < y[nCol] } )
		
		aOrd[nCol] := 'C'
		oGrid:SetHeaderImage( nCol , "COLDOWN" ) 
	Else
		aDads := aSort( aDads ,,, { |x,y| x[nCol] > y[nCol] } )	
		
		aOrd[nCol] := ''    
		oGrid:SetHeaderImage( nCol , "ZZCOLUP" ) 
	EndIf   
	    
	oGrid:Refresh()
	oGrid:Gotop()
	oDlg:Refresh()
RETURN()        