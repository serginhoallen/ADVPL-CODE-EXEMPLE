#INCLUDE "PROTHEUS.CH"
#include 'topconn.ch'
#INCLUDE "FWBROWSE.CH" 

#DEFINE _SITPGT 01
#DEFINE _SITVEN 02
#DEFINE _SITNEG 03
#DEFINE _CODCLI 04
#DEFINE _LOJCLI 05
#DEFINE _RAZAO 	06
#DEFINE _FILIAL 07
#DEFINE _CNPJ   08
#DEFINE _PREFI  09
#DEFINE _NUMER  10
#DEFINE _PARCE  11
#DEFINE _TIPO  	12 
#DEFINE _EMISS  13
#DEFINE _VENC  	14
#DEFINE _VALOR  15
#DEFINE _DTBAI  16
#DEFINE _SALDO  17
#DEFINE _HISTO  18       

/*
* Funcao			: AMBCOB01 
* Autor				: DANIEL TORNISIELO
* Data				: 09/09/2014
* Descrição			: Painel de Cobrança.
* Observacoes		: 
* --------------------------------------------
* Alterações:
* Eduardo Souza	20/10/2016 -> Inclusão do campo CNPJ do Emitente (SM0), baseado na Filial
*/                 
User Function AMBCOB01()
	Private aArray			:= 	{}
  	Private oProcess		:= 	NIL 
  	Private oDlg			:= 	NIL
	Private	oGrid			:= 	NIL
	Private bAtualiza		:= 	{|| Processa( { || CursorWait() , fCarga() , CursorArrow() } , "Carregando Dados") , oGrid:SetArray(aArray),oGrid:Gotop(),oGrid:Refresh(),oDlg:Refresh()}   
	Private bRefresh		:= 	{|| Eval(bAtualiza)}
	Private cCliDe			:= ""
	Private cCliLDe			:= ""
	Private cCliAte			:= ""
	Private cCliLAte		:= ""   
 	Private cTitDe			:= "" 
  	Private	cTitAte			:= ""
  	Private	dVencDe  		:= StoD(" ")
  	Private	dVencAte		:= StoD(" ")
  	Private cFilDe          := ""
  	Private cFilAte			:= ""
  	Private aLegPgt        	:= {}
  	Private aLegVen         := {}
  	Private aLegNeg			:= {}
	
	aAdd(aLegPgt, {'BR_VERMELHO'	,'Pendente de Pagamento'})
	aAdd(aLegPgt, {'BR_LARANJA'		,'Pago Parcial'})
	aAdd(aLegPgt, {'BR_VERDE'		,'Pago'})

	aAdd(aLegVen, {'BR_VERDE'		,'A Vencer'})
	aAdd(aLegVen, {'BR_VERMELHO'	,'Vencido'})
	
	aAdd(aLegNeg, {'BR_VERDE'		,'Em negociacao'})
	aAdd(aLegNeg, {'BR_VERMELHO'	,'Pendente de negociacao'})
	
  	If fFiltrar()
		fPainel() 
	EndIf             				
Return()

***************************************************************
//+-------------------------------------------
//|Função: fFiltrar - Filtrar
//+-------------------------------------------
STATIC FUNCTION fFiltrar(lTela)
	Local cPerg	:= 'AMBCOB01'
	Local lRet 	:= .T. 
	
	Default lTela := .F.
	
	ValidPerg(cPerg)
	If Pergunte(cPerg, .T.)
 		cCliDe		:= MV_PAR01
	 	cCliLDe		:= MV_PAR02
	 	cCliAte		:= MV_PAR03
	 	cCliLAte	:= MV_PAR04   
 	 	cTitDe		:= MV_PAR05 
  		cTitAte		:= MV_PAR06
  		dVencDe  	:= MV_PAR07
  		dVencAte	:= MV_PAR08
  		cFilDe      := MV_PAR09
  		cFilAte		:= MV_PAR10
  	    
  		If !lTela 
 			Processa( { || CursorWait() , fCarga() , CursorArrow() } , "Carregando Dados")		  
		Else
			Eval(bRefresh)
		EndIf
		
		If Len(aArray) == 0
			Alert('Os parâmetros informados não retornaram nenhum registro.')
			lRet := .F.
		EndIf
	EndIf
	
RETURN(lRet)

***************************************************************
//+-------------------------------------------
//|Função: fPainel - Painel de Cobrança
//+-------------------------------------------
STATIC FUNCTION fPainel() 
	Local	w				:= 	0  
	Local 	aSize   		:= 	MsAdvSize(Nil,.f.,430)
	Local 	aInfo   		:= 	{ aSize[1] , aSize[2] , aSize[3] , aSize[4] , 0 , 0 }
	Local 	aObjects		:= 	{{040,040,.t.,.t.},{100,100,.t.,.t.},{020,020,.t.,.t.}}
	Local 	aPosObj 		:= 	MsObjSize(aInfo,aObjects,.f.)
	Local	nAltu			:=	aPosObj[3,3]  
	Local	nLarg			:=	aPosObj[3,4]
	Local 	oNo				:=  LoadBitmap(GetResources() , "LBNO")
	Local 	oOk	    		:= 	LoadBitmap(GetResources() , "LBOK")
	Local 	nOpc			:= 	0
	Local 	aButtons 		:= 	{}
   	
   	Private	nColsNF			:= 	{} 
	Private aOrdNF 	        :=	{}
	Private oFont			:= NIL 	
   	
   	Setapilha()
   	DEFINE DIALOG oDlg TITLE "Painel de Cobrança" FROM aSize[7],0 To aSize[6],aSize[5] Of oMainWnd PIXEL  		    

		oDlg:lMaximized := .t.
      						
		oGrid := TcBrowse():New(003,003,nLarg - 005, nAltu - 010 ,,,,oDlg,,,,,,,,,,,,.f.,,.t.,,.f.,,,,)
		
		oGrid:AddColumn( TcColumn():New( "Sit. Pgto"    		,{ || aArray[oGrid:nAt,_SITPGT]  	}	, "@!"					,,,"CENTER"	 ,035,.t.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Sit. Venc."    		,{ || aArray[oGrid:nAt,_SITVEN]  	}	, "@!"					,,,"CENTER"	 ,035,.t.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Sit. Neg."    		,{ || aArray[oGrid:nAt,_SITNEG]  	}	, "@!"					,,,"CENTER"	 ,035,.t.,.f.,,,,.f.,) ) 
		oGrid:AddColumn( TcColumn():New( "Cod. Cliente"  		,{ || aArray[oGrid:nAt,_CODCLI]		}	, "@!"					,,,"LEFT"    ,050,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Loja"		   			,{ || aArray[oGrid:nAt,_LOJCLI]		}	, "@!"					,,,"LEFT"    ,030,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Razão Social"			,{ || aArray[oGrid:nAt,_RAZAO]		}	, "@!"  				,,,"LEFT" 	 ,130,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Filial"				,{ || aArray[oGrid:nAt,_FILIAL]		}	, "@!"				  	,,,"LEFT"    ,035,.f.,.f.,,,,.f.,) )     
		oGrid:AddColumn( TcColumn():New( "CNPJ Emitente"			,{ || aArray[oGrid:nAt,_CNPJ]		}	, "@R 99.999.999/9999-99"  				,,,"LEFT" 	 ,80,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Prefixo"				,{ || aArray[oGrid:nAt,_PREFI]		}	, "@!"  				,,,"LEFT"    ,040,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Número"				,{ || aArray[oGrid:nAt,_NUMER]		}	, "@!"				  	,,,"LEFT"    ,040,.f.,.f.,,,,.f.,) )     
		oGrid:AddColumn( TcColumn():New( "Parcela"				,{ || aArray[oGrid:nAt,_PARCE]		}	, "@!"  				,,,"LEFT"    ,040,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Tipo"					,{ || aArray[oGrid:nAt,_TIPO]		}	, "@!"  				,,,"LEFT"    ,040,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Emissão"				,{ || aArray[oGrid:nAt,_EMISS]		}	, "@!"  				,,,"LEFT"    ,035,.f.,.f.,,,,.f.,) )
	   	oGrid:AddColumn( TcColumn():New( "Vencimento"			,{ || aArray[oGrid:nAt,_VENC]		}	, "@!"  				,,,"LEFT"    ,045,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Valor"				,{ || aArray[oGrid:nAt,_VALOR]		}	, "@e 999,999,999.99"  	,,,"RIGHT"   ,040,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Dt. Baixa"			,{ || aArray[oGrid:nAt,_DTBAI]		}	, "@!"  				,,,"LEFT"    ,035,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Saldo"				,{ || aArray[oGrid:nAt,_SALDO]		}	, "@e 999,999,999.99"  	,,,"RIGHT"   ,040,.f.,.f.,,,,.f.,) )
	  	oGrid:AddColumn( TcColumn():New( "Histórico"			,{ || aArray[oGrid:nAt,_HISTO]		}	, "@!"  				,,,"LEFT"    ,150,.f.,.f.,,,,.f.,) )
	  		  	
		Menu oMenu PopUp
			MenuItem "Incluir Histórico"				Action Eval( { || fIncHis(aArray[oGrid:nAt,_FILIAL],aArray[oGrid:nAt,_PREFI],aArray[oGrid:nAt,_NUMER],aArray[oGrid:nAt,_PARCE],aArray[oGrid:nAt,_CODCLI],aArray[oGrid:nAt,_LOJCLI],oGrid:nAt) } ) 
			MenuItem "Visualizar Histórico"				Action Eval( { || Alert("Em desenvolvimento...") } )
		EndMenu
		
		oGrid:bHeaderClick	:= 	{ |o,x,y|  fOrderNF( o , x , y , @oGrid  , @oDlg , @aArray, @aOrdNF )  	}	              								
	    
		oGrid:bRClicked   	:= 	{ |o,x,y| oMenu:Activate(x,y,oGrid)			}
		oGrid:bLDblClick	:=  { || iif(oGrid:nColPos == _SITPGT,fLegPgt(),iif(oGrid:nColPos == _SITVEN,fLegVen(),iif(oGrid:nColPos == _SITNEG,fLegNeg(),NIL))) }
		oGrid:SetArray(aArray) 
		
		For w := 01 to Len(oGrid:aColumns) 
			oGrid:SetHeaderImage( w , "COLRIGHT" )
		Next w   
		
		nColsNF := 	Len(oGrid:aColumns)
		aOrdNF 	:= 	Array(nColsNF)
		
		Aadd(aButtons, {"", {|| If(!fFiltrar(.T.),oDlg:End(),NIL) }, "Filtro"})       
		
	ACTIVATE DIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| nOpc:=1, oDlg:End()},{|| nOpc:=0, oDlg:End() } , , aButtons)
	Setapilha()
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fOrderNF - Ordena os Dados
//+-------------------------------------------
STATIC FUNCTION fOrderNF(oObj , nCol , nLin , oGrid  , oDlg , aDads , aOrd)
	Local 	w   	:=	0
	Local	nCols	:=	nColsNF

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
                        
***************************************************************
//+-------------------------------------------
//|Função: fCarga - Monsta os Dados
//+-------------------------------------------
STATIC FUNCTION fCarga()
	Local cAliasCOB := GetNextAlias()
	Local nCount	:= 0
	Local cFiltro	:= '' 
	
	aArray := {}
	
	cFiltro := " SE1.D_E_L_E_T_ <> '*' "
	cFiltro += " AND SE1.E1_CLIENTE >= '" + cCliDe + "' AND SE1.E1_CLIENTE <= '" + cCliAte + "' "
	cFiltro += " AND SE1.E1_LOJA >= '" + cCliLDe + "' AND SE1.E1_LOJA <= '" + cCliLAte + "' "
	cFiltro += " AND SE1.E1_NUM >= '" + cTitDe + "' AND SE1.E1_NUM <= '" + cTitAte + "' " 
	cFiltro += " AND SE1.E1_VENCREA >= '" + DtoS(dVencDe) + "' AND SE1.E1_VENCREA <= '" + DtoS(dVencAte) + "' "
	cFiltro += " AND SE1.E1_FILIAL >= '" + cFilDe + "' AND SE1.E1_FILIAL <= '" + cFilAte + "' " 
	
	cFiltro := '%'+cFiltro+'%'
	
	BeginSQL Alias cAliasCOB
		SELECT DISTINCT
			A1_COD,
			A1_LOJA,
			A1_NOME,
			E1_FILIAL,
			E1_PREFIXO,
			E1_NUM,
			E1_PARCELA,
			E1_TIPO,
			E1_EMISSAO,
			E1_VENCREA,
			E1_VALOR,
			E1_BAIXA,
			E1_SALDO,
			E1_HIST,
			ZC1_NUM
		FROM 
			%TABLE:SE1% SE1
			INNER JOIN %TABLE:SA1% SA1 ON SA1.%NOTDEL% AND SA1.A1_COD = SE1.E1_CLIENTE AND SA1.A1_LOJA = SE1.E1_LOJA
			LEFT JOIN %TABLE:ZC1% ZC1 ON ZC1.%NOTDEL% AND ZC1.ZC1_FILIAL = SE1.E1_FILIAL AND ZC1.ZC1_PREFIX = SE1.E1_PREFIXO AND ZC1.ZC1_NUM = SE1.E1_NUM AND ZC1.ZC1_PARCEL = SE1.E1_PARCELA AND ZC1.ZC1_CLIENT = SE1.E1_CLIENTE AND ZC1.ZC1_LOJA = SE1.E1_LOJA   
		WHERE
	  		%Exp:cFiltro%
	EndSQL
	
	(cAliasCOB)->(DbGoTop())
	Count To nCount
	(cAliasCOB)->(DbGoTop())
	
	ProcRegua(nCount)
	
	While (cAliasCOB)->(!Eof())
		IncProc('Acumulando Dados...')
	
		aAdd(aArray , { 	iIf((cAliasCOB)->E1_VALOR==(cAliasCOB)->E1_SALDO,'BR_VERMELHO',IF((cAliasCOB)->E1_SALDO == 0,'BR_VERDE','BR_LARANJA')),;
							iIf(StoD((cAliasCOB)->E1_VENCREA) < date(),'BR_VERMELHO','BR_VERDE'),;
							iIf(Empty((cAliasCOB)->ZC1_NUM),'BR_VERMELHO','BR_VERDE'),;
							(cAliasCOB)->A1_COD,;
							(cAliasCOB)->A1_LOJA,;
							AllTrim((cAliasCOB)->A1_NOME),;
							AllTrim((cAliasCOB)->E1_FILIAL),;
							POSICIONE("SM0",1,"00"+(cAliasCOB)->E1_FILIAL, "M0_CGC"),;
							AllTrim((cAliasCOB)->E1_PREFIXO),;
							AllTrim((cAliasCOB)->E1_NUM),;
							AllTrim((cAliasCOB)->E1_PARCELA),;
							AllTrim((cAliasCOB)->E1_TIPO),;
							DtoC(SToD((cAliasCOB)->E1_EMISSAO)),;
							DtoC(SToD((cAliasCOB)->E1_VENCREA)),;
							(cAliasCOB)->E1_VALOR,;
							DtoC(SToD((cAliasCOB)->E1_BAIXA)),;
							(cAliasCOB)->E1_SALDO,;
							AllTrim((cAliasCOB)->E1_HIST) })
		(cAliasCOB)->(dbSkip())
	EndDo
	(cAliasCOB)->(dbCloseArea())                                                                                
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fLegPgt - Legenda do Situação Pagamento
//+-------------------------------------------     
STATIC FUNCTION fLegPgt()    
	BrwLegenda('Situação Pagamento',"Legenda", aLegPgt)	
Return()

***************************************************************
//+-------------------------------------------
//|Função: fLegVen - Legenda do Vencimento
//+-------------------------------------------     
STATIC FUNCTION fLegVen()    
	BrwLegenda('Situação Vencimento',"Legenda", aLegVen)	
Return()

***************************************************************
//+-------------------------------------------
//|Função: fLegNeg - Legenda da Negociação
//+-------------------------------------------     
STATIC FUNCTION fLegNeg()    
	BrwLegenda('Situação Negociação',"Legenda", aLegNeg)	
Return()

***************************************************************
//+-------------------------------------------
//|Função: ValidPerg - Valida Perguntas
//+-------------------------------------------
Static Function ValidPerg(cPerg)
	Local nTamSX1   := 	Len(SX1->X1_GRUPO)
	Local cPerg	    := 	PADR(cPerg,nTamSX1)
	Local aRegs		:= 	{}
	Local nI		:= 0                                                                   
	Local nJ		:= 0
	
	//           Grupo  /Ordem/Pergunta                                             /Variavel/Tipo/Tamanho                  /Decimal/Presel/GSC/Valid/Var01/Def01 	/Cnt01/Var02/Def02      	/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	aAdd(aRegs, {cPerg, "01", "Cliente de	 ?", "Cliente de	?", "Cliente de		?", "mv_ch1", "C", TamSX3("A1_COD")[1]		, 00, 0, "G", "", "MV_PAR01", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SA1"	})
	aAdd(aRegs, {cPerg, "02", "Loja de		 ?", "Loja de	  	?", "Loja de		?", "mv_ch2", "C", TamSX3("A1_LOJA")[1]		, 00, 0, "G", "", "MV_PAR02", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""		})
	aAdd(aRegs, {cPerg, "03", "Cliente ate   ?", "Cliente ate	?", "Cliente ate	?", "mv_ch3", "C", TamSX3("A1_COD")[1]		, 00, 0, "G", "", "MV_PAR03", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SA1"	})
	aAdd(aRegs, {cPerg, "04", "Loja ate		 ?", "Loja ate	  	?", "Loja ate		?", "mv_ch4", "C", TamSX3("A1_LOJA")[1]		, 00, 0, "G", "", "MV_PAR04", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""		})
	aAdd(aRegs, {cPerg, "05", "Titulo de	 ?", "Titulo de 	?", "Titulo de     	?", "mv_ch5", "C", TamSX3("E1_NUM")[1]		, 00, 0, "G", "", "MV_PAR05", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SE1"	})
	aAdd(aRegs, {cPerg, "06", "Titulo ate	 ?", "Titulo ate   	?", "Titulo ate    	?", "mv_ch6", "C", TamSX3("E1_NUM")[1]		, 00, 0, "G", "", "MV_PAR06", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SE1"	})
    aAdd(aRegs, {cPerg, "07", "Vencimento de ?", "Vencimento de ?", "Vencimento de 	?", "mv_ch7", "D", 08						, 00, 0, "G", "", "MV_PAR07", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""		})
	aAdd(aRegs, {cPerg, "08", "Vencimento ate?", "Vencimento ate?", "Vencimento ate	?", "mv_ch8", "D", 08						, 00, 0, "G", "", "MV_PAR08", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""		})
   	aAdd(aRegs, {cPerg, "09", "Filial de	 ?", "Filial de 	?", "Filial de     	?", "mv_ch9", "C", TamSX3("E1_FILIAL")[1]	, 00, 0, "G", "", "MV_PAR09", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SM0"	})
	aAdd(aRegs, {cPerg, "10", "Filial ate	 ?", "Filial ate   	?", "Filial ate    	?", "mv_cha", "C", TamSX3("E1_FILIAL")[1]	, 00, 0, "G", "", "MV_PAR10", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SM0"	})
   	
   	SX1->(DbSetOrder(1))
	For nI := 1 to Len(aRegs)
		If !SX1->(DbSeek(cPerg + aRegs[nI, 2]))
			RecLock("SX1", .T.)
			For nJ := 1 to Len(aRegs[nI])
				FieldPut(nJ, aRegs[nI, nJ])                                                      
			Next nJ
			SX1->(MsUnlock())
		EndIf
	Next nI
RETURN(.T.) 

//+-------------------------------------------
//|Função: fIncHis 
//+------------------------------------------- 
STATIC FUNCTION fIncHis(cFilCob,cPrefCob,cNumCob,cParCob,cCliCob,cLojCob,nLinha)
	Local oSay0		:= NIL
	Local oSay1     := NIL
	Local oTGet1    := NIL
	Local oDlgHis   := NIL
	Local oTButton1 := NIL
	Local oTButton2 := NIL
	Local oFont		:= NIL
	Local nOpcHis	:= 0
	Local cHisto	:= Space(250) 	  
        
	Define Dialog oDlgHis Title "Histórico" From 000,000 To 100,600 Pixel
		oSay0		:= 	TSay():Create(oDlgHis,{ || "Prefixo: " + cPrefCob + " Número: " + cNumCob + " Parcela: " + cParCob },08,05,,oFont,,,,.t.,Nil,)
		oSay1		:= 	TSay():Create(oDlgHis,{ || "Histórico:" },28,05,,oFont,,,,.t.,Nil,)
		oTGet1 		:= 	TGet():New(25,25,bSetGet(cHisto),oDlgHis,263,009,"@!",,0,,,.f.,,.t.,,.f.,,.f.,.f.,,.f.,.f.,,,,,,)
		oTButton1	:= 	TButton():New(38,207,"Ok",oDlgHis,{ || nOpcHis := 1 , oDlgHis:End() },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
		oTButton2	:= 	TButton():New(38,256,"Cancelar",oDlgHis,{ || nOpcHis := 0 , oDlgHis:End() },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
	Activate Dialog oDlgHis Centered
	
	If nOpcHis == 1
		If !Empty(cHisto)
			Reclock("ZC1",.T.)		
				ZC1->ZC1_FILIAL := cFilCob
				ZC1->ZC1_PREFIX := cPrefCob
				ZC1->ZC1_NUM    := cNumCob
				ZC1->ZC1_PARCEL := cParCob
				ZC1->ZC1_CLIENT := cCliCob
				ZC1->ZC1_LOJA   := cLojCob
				ZC1->ZC1_HISTO  := cHisto
				ZC1->ZC1_USER 	 := PSWRET()[1][4]
				ZC1->ZC1_DATA   := date()
				ZC1->ZC1_HORA 	 := time()  
			MsUnLock("ZC1")
			
			MsgAlert('Histórico incluído com sucesso.','AVISO')
			
			aArray[nLinha,_SITNEG] := "BR_VERDE"
			oGrid:Refresh()
			oDlg:Refresh()
		Else
			Alert("Histórico não pôde ser incluído. Verifique o campo Histórico.")
		EndIf
	EndIf
RETURN()  