#INCLUDE "PROTHEUS.CH"
#include 'topconn.ch'
#INCLUDE "FWBROWSE.CH" 

#define EX_LEFT		001                                                                      
#define EX_CENTER	002
#define EX_RIGHT	003

#define EX_GENERAL 	001
#define EX_NUMBER	002
#define EX_MONETARY	003                                                                                        
#define EX_DATETIME	004 
 
#DEFINE _SELECAO 	01  
#DEFINE _FILIAL 	02
#DEFINE _DOC  		03
#DEFINE _SERIE  	04
#DEFINE _FORNECE 	05
#DEFINE _LOJA 		06
#DEFINE _NOMEFOR 	07
#DEFINE _EMISSAO 	08
#DEFINE _DIGITACAO 	09
#DEFINE _VALOR 		10
#DEFINE _ESPECIE 	11
#DEFINE _UF 		12
#DEFINE _CHAMADO   	13
#DEFINE _CHAVE   	14
#DEFINE _RECNO   	15
                                             
/*
* Funcao			: CLASLOTE 
* Autor				: DANIEL TORNISIELO
* Data				: 29/11/2016
* Descrição			: Classificação automática em lote
* Observacoes		: 
*/                 
User Function CLASLOTE()
	Private aArray			:= 	{}
  	Private oProcess		:= 	NIL 
  	Private oDlg			:= 	NIL
	Private	oGrid			:= 	NIL
	Private bAtualiza		:= 	{|| Processa( { || CursorWait() , fCarga() , CursorArrow() } , "Carregando Dados") , oGrid:SetArray(aArray),oGrid:Gotop(),oGrid:Refresh(),oDlg:Refresh()}   
	Private bRefresh		:= 	{|| Eval(bAtualiza)}
	Private cPerg			:= 'CLASLOTE'
      	
  	If !fFiltrar()
		Return()
	Else
		fTela() 
	EndIf             				
Return()                            

***************************************************************
//+-------------------------------------------
//|Função: fFiltrar - Filtrar
//+-------------------------------------------
STATIC FUNCTION fFiltrar(lTela)
	Local lRet 	:= .T. 
	
	Default lTela := .F.
	
	ValidPerg()
	If Pergunte(cPerg, .T.)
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
//|Função: fTela - Monta tela
//+-------------------------------------------
STATIC FUNCTION fTela() 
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
	Local 	lClassificou	:=  .F.
	Local	aErro			:=  {}
   	
   	Private	nColsGrid		:= 	0 
	Private aOrdGrid        :=	{}
	Private oTButton1		:= NIL
    Private oTGetFil    	:= NIL
	Private cFilTela 		:= Space(44)
	Private oFont			:= NIL 	
   	
   	Setapilha()
   	DEFINE DIALOG oDlg TITLE "Classificação em Lote" FROM aSize[7],0 To aSize[6],aSize[5] Of oMainWnd PIXEL  		    

		oDlg:lMaximized := .t.
      	
      	oSayFil		:= 	TSay():Create(oDlg,{ || "Pesquisa:" },008,nLarg - 215,,oFont,,,,.t.,Nil,)
	 	oTGetFil 	:= 	TGet():New(005,nLarg - 190,bSetGet(cFilTela),oDlg,150,009,"@!",,0,,,.f.,,.t.,,.f.,,.f.,.f.,,.f.,.f.,,"cFilTela",,,,)
		oTButton1	:= 	TButton():New(005,nLarg - 038,"Pesquisar",oDlg,{|| fFilTela(cFilTela) },35,11,,,.f.,.t.,.f.,,.f.,,,.f.)
      						
		oGrid := TcBrowse():New(020,003,nLarg - 005, nAltu - 25 ,,,,oDlg,,,,,,,,,,,,.f.,,.t.,,.f.,,,,)
		       
		oGrid:AddColumn( TcColumn():New( " "    	     		,{ || iif(aArray[oGrid:nAt,_SELECAO],oOk,oNo) }	, "@!"	    	,,,"CENTER"	 ,015,.t.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Filial"    			,{ || aArray[oGrid:nAt,_FILIAL]  	}	, "@!"					,,,"LEFT"	 ,030,.f.,.f.,,,,.f.,) ) 
		oGrid:AddColumn( TcColumn():New( "Número"    			,{ || aArray[oGrid:nAt,_DOC]  		}	, "@!"					,,,"LEFT"	 ,043,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Série"    			,{ || aArray[oGrid:nAt,_SERIE]  	}	, "@!"					,,,"LEFT"	 ,030,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Cod. Fornecedor"    	,{ || aArray[oGrid:nAt,_FORNECE]  	}	, "@!"					,,,"LEFT"	 ,060,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Loja Fornecedor"		,{ || aArray[oGrid:nAt,_LOJA]		}	, "@!"					,,,"LEFT"    ,060,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Nome Fornecedor"		,{ || aArray[oGrid:nAt,_NOMEFOR]	}	, "@!"					,,,"LEFT"    ,100,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Emissão"				,{ || aArray[oGrid:nAt,_EMISSAO]	}	, "@!"  				,,,"LEFT" 	 ,050,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Digitação"			,{ || aArray[oGrid:nAt,_DIGITACAO]	}	, "@!"  				,,,"LEFT" 	 ,050,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Especie"				,{ || aArray[oGrid:nAt,_ESPECIE]	}	, "@!"  				,,,"LEFT"    ,040,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Valor"				,{ || aArray[oGrid:nAt,_VALOR]		}	, "@e 999,999,999.99"  	,,,"RIGHT"   ,040,.f.,.f.,,,,.f.,) )    
		oGrid:AddColumn( TcColumn():New( "Estado"				,{ || aArray[oGrid:nAt,_UF]			}	, "@!"  				,,,"LEFT"    ,035,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Chamado"				,{ || aArray[oGrid:nAt,_CHAMADO]	}	, "@!"  				,,,"LEFT"    ,040,.f.,.f.,,,,.f.,) ) 
		oGrid:AddColumn( TcColumn():New( "Chave"				,{ || aArray[oGrid:nAt,_CHAVE]		}	, "@!"  				,,,"LEFT"    ,150,.f.,.f.,,,,.f.,) )  
	  		  	
		Menu oMenu PopUp
			MenuItem "Chamado"				Action Eval( { || fChamado(aArray[oGrid:nAt,_CHAMADO],oGrid:nAt)	} )
		EndMenu
		
		oGrid:bHeaderClick	:= 	{ |o,x,y|  fOrderGrid( o , x , y , @oGrid  , @oDlg , @aArray, @aOrdGrid )  	}	              								
	    
		oGrid:bRClicked   	:= 	{ |o,x,y| oMenu:Activate(x,y,oGrid)			}
		oGrid:bLDblClick	:=  { || iif(oGrid:nColPos == _SELECAO,fMarca(oGrid:nAt),iif((oGrid:nColPos == _CHAVE),CopyChav(aArray[oGrid:nAt,_CHAVE]),iif((oGrid:nColPos == _CHAMADO),fChamado(aArray[oGrid:nAt,_CHAMADO],oGrid:nAt),NIL))) }
		oGrid:SetArray(aArray) 
		
		For w := 01 to Len(oGrid:aColumns) 
			oGrid:SetHeaderImage( w , "COLRIGHT" )
		Next w   
		
		nColsGrid := Len(oGrid:aColumns)
		aOrdGrid  := 	Array(nColsGrid) 
		
		Aadd(aButtons, {"", {|| If(!fFiltrar(.T.),oDlg:End(),NIL) }, "Filtro"})
		Aadd(aButtons, {"", {|| Processa( { || CursorWait() , fGeraExc() , CursorArrow() }) }, "Gerar Excel"})     
		
	ACTIVATE DIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| nOpc:=1, oDlg:End()},{|| nOpc:=0, oDlg:End() } , , aButtons)
	Setapilha()   
	
	If nOpc == 1 .And. Len(aArray) > 0
		For w := 1 To Len(aArray)
			If aArray[w,_SELECAO]  
				
				Processa( { || CursorWait() , aErro := fClassif(aArray[w,_FILIAL],aArray[w,_DOC],aArray[w,_SERIE],aArray[w,_FORNECE],aArray[w,_LOJA],w) , CursorArrow() } , "Classificando Nota " + AllTrim(aArray[w,_DOC]) + "/" + AllTrim(aArray[w,_SERIE]))
			    
				If Len(aErro) == 0
					lClassificou := .T.
				Else
					Processa( { || CursorWait() , fGeraEr(aErro) , CursorArrow() } , "Carregando Erros")
				EndIf           
				
			EndIf
		Next w
		
		If !lClassificou
			Alert("Nenhum documento selecionado para classificação ou foram encontrados erros!")
		EndIf 
	EndIf
	
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fMarca - Marca linha para classificação
//+-------------------------------------------
STATIC FUNCTION fMarca(nLinha)
	Local lRet := .T.
	
	If !aArray[nLinha,_SELECAO]
		If Empty(aArray[nLinha,_CHAVE])	.And. AllTrim(aArray[nLinha,_ESPECIE]) == 'SPED'
			Alert('Chave da NF-e não encontrada!')
			lRet := .F.
		EndIf 
		
		If lRet .And. Empty(aArray[nLinha,_CHAMADO])	
			Alert('Chamado da NF-e não encontrado!')
			lRet := .F.
		EndIf
		
		If lRet
			aArray[nLinha,_SELECAO] := !aArray[nLinha,_SELECAO]		
		EndIf
	Else
		aArray[nLinha,_SELECAO] := !aArray[nLinha,_SELECAO]		
	EndIf
	
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fOrderGrid - Ordena os Dados
//+-------------------------------------------
STATIC FUNCTION fOrderGrid(oObj , nCol , nLin , oGrid  , oDlg , aDads , aOrd)
	Local 	w   	:=	0
	Local	nCols	:=	nColsGrid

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
	Local cAlias := GetNextAlias()
	Local nCount	:= 0
	Local cFiltro	:= ''
	Local cNotEspe  := GetMV('ZZ_NOTESPE')
	
	aArray := {}
	
	cFiltro := " SF1.D_E_L_E_T_ <> '*' AND SF1.F1_STATUS = ' ' AND "
	cFiltro += " SF1.F1_FILIAL >= '" + MV_PAR01 + "' AND SF1.F1_FILIAL <= '" + MV_PAR02 + "' AND "
	cFiltro += " SF1.F1_ZZCHAMA >= '" + MV_PAR06 + "' AND SF1.F1_ZZCHAMA <= '" + MV_PAR07 + "' AND "
	cFiltro += " SF1.F1_EMISSAO >= '" + DtoS(MV_PAR03) + "' AND SF1.F1_EMISSAO <= '" + DtoS(MV_PAR04) + "' "
	   
	If !Empty(AllTrim(MV_PAR05)) 
		cFiltro += " AND SF1.F1_ESPECIE = '" + MV_PAR05 + "' "
	EndIf
	
	If !Empty(AllTrim(cNotEspe)) 
		cFiltro += " AND SF1.F1_ESPECIE NOT IN(" + cNotEspe + ") "
	EndIf
	
	cFiltro := '%'+cFiltro+'%'
	
	BeginSQL Alias cAlias
		SELECT 
		    F1_FILIAL,
			F1_DOC,
			F1_SERIE,
			F1_FORNECE,
			F1_LOJA,
			A2_NOME,
			F1_EMISSAO,
			F1_DTDIGIT,
			(SELECT SUM(D1_TOTAL) AS VALOR FROM %TABLE:SD1% SD1 WHERE SD1.%NOTDEL% AND SF1.F1_FILIAL = SD1.D1_FILIAL AND SF1.F1_DOC = SD1.D1_DOC AND SF1.F1_SERIE = SD1.D1_SERIE AND SF1.F1_FORNECE = SD1.D1_FORNECE AND SF1.F1_LOJA = SD1.D1_LOJA) AS VALORTOTAL,
            F1_ESPECIE,
			F1_EST,
			F1_CHVNFE,
			F1_ZZCHAMA,
			SF1.R_E_C_N_O_ AS RECNOSF1	
		FROM 
			%TABLE:SF1% SF1
			INNER JOIN %TABLE:SA2% SA2 ON SA2.%NOTDEL% AND SA2.A2_COD = SF1.F1_FORNECE AND SA2.A2_LOJA = SF1.F1_LOJA AND SA2.A2_FILIAL = LEFT(SF1.F1_FILIAL,2)
		WHERE
	  		%Exp:cFiltro%
	EndSQL
	
	(cAlias)->(DbGoTop())
	Count To nCount
	(cAlias)->(DbGoTop())
	
	ProcRegua(nCount)
	
	While (cAlias)->(!Eof())
		IncProc('Acumulando Dados...')
	
		aAdd(aArray , { 	.F.,;
							(cAlias)->F1_FILIAL,;
							(cAlias)->F1_DOC,;
							(cAlias)->F1_SERIE,;
							(cAlias)->F1_FORNECE,;
							(cAlias)->F1_LOJA,;
							(cAlias)->A2_NOME,;
							StoD((cAlias)->F1_EMISSAO),;
							StoD((cAlias)->F1_DTDIGIT),;
							(cAlias)->VALORTOTAL,;
							(cAlias)->F1_ESPECIE,;
							(cAlias)->F1_EST,;
							(cAlias)->F1_ZZCHAMA,;
							(cAlias)->F1_CHVNFE,;
						    (cAlias)->RECNOSF1 })   
						 
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())                                                                                
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: ValidPerg - Valida Perguntas
//+-------------------------------------------
Static Function ValidPerg()
	Local nTamSX1   := 	Len(SX1->X1_GRUPO)
	Local cPergun	:= 	PADR(cPerg,nTamSX1)
	Local aRegs		:= 	{}
	Local nI		:= 0
	Local nJ		:= 0
	
	//           Grupo  /Ordem/Pergunta                                             /Variavel/Tipo/Tamanho                  /Decimal/Presel/GSC/Valid/Var01/Def01 	/Cnt01/Var02/Def02      	/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	aAdd(aRegs, {cPergun, "01", "Filial de	?", "Filial de 	?", "Filial de  ?", "mv_ch1", "C", TamSX3("F1_FILIAL")[1]	, 00, 0, "G", "", "MV_PAR01", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SM0"	})
	aAdd(aRegs, {cPergun, "02", "Filial até	?", "Filial até ?", "Filial até ?", "mv_ch2", "C", TamSX3("F1_FILIAL")[1]	, 00, 0, "G", "", "MV_PAR02", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SM0"	})
    aAdd(aRegs, {cPergun, "03", "Emissão de	?", "Emissão de ?", "Emissão de ?", "mv_ch3", "D", 08						, 00, 0, "G", "", "MV_PAR03", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""		})
	aAdd(aRegs, {cPergun, "04", "Emissão até?", "Emissão até?", "Emissão até?", "mv_ch4", "D", 08						, 00, 0, "G", "", "MV_PAR04", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""		})
	aAdd(aRegs, {cPergun, "05", "Especie	?", "Especie	?", "Especie	?", "mv_ch5", "C", TamSX3("F1_ESPECIE")[1]	, 00, 0, "G", "", "MV_PAR05", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""		})
	aAdd(aRegs, {cPergun, "06", "Chamado de	?", "Chamado de ?", "Chamado de ?", "mv_ch6", "C", TamSX3("F1_ZZCHAMA")[1]	, 00, 0, "G", "", "MV_PAR06", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""	    })
	aAdd(aRegs, {cPergun, "07", "Chamado até?", "Chamado até?", "Chamado até?", "mv_ch7", "C", TamSX3("F1_ZZCHAMA")[1]	, 00, 0, "G", "", "MV_PAR07", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""	    })
	
   	SX1->(DbSetOrder(1))
	For nI := 1 to Len(aRegs)
		If !SX1->(DbSeek(cPergun + aRegs[nI, 2]))
			RecLock("SX1", .T.)
			For nJ := 1 to Len(aRegs[nI])
				FieldPut(nJ, aRegs[nI, nJ])                                                      
			Next nJ
			SX1->(MsUnlock())
		EndIf
	Next nI
RETURN(.T.) 

***************************************************************
//+-------------------------------------------
//|Função: CopyChav 
//+-------------------------------------------
STATIC FUNCTION CopyChav(cValor)
	Local oSay1     := NIL
	Local oTGet1    := NIL
	Local oDlgCopy   := NIL
	Local oTButton1 := NIL
	Local oFont		:= NIL 	  
    
	Define Dialog oDlgCopy Title "Chave da NF" From 000,000 To 080,390 Pixel
		oSay1		:= 	TSay():Create(oDlgCopy,{ || "Chave da NF :" },08,05,,oFont,,,,.t.,Nil,)
		oTGet1 		:= 	TGet():New(05,52,bSetGet(cValor),oDlgCopy,140,009,"@!",,0,,,.f.,,.t.,,.f.,,.f.,.f.,,.f.,.f.,,,,,,)
		oTButton1	:= 	TButton():New(25,150,"Ok",oDlgCopy,{ || oDlgCopy:End() },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
	Activate Dialog oDlgCopy Centered
RETURN()     

***************************************************************
//+-------------------------------------------
//|Função: fChamado 
//+-------------------------------------------
STATIC FUNCTION fChamado(cValor,nLinha)
	Local oSay1     := NIL
	Local oTGet1    := NIL
	Local oDlgCha   := NIL
	Local oTButton1 := NIL
	Local oTButton2 := NIL
	Local oFont		:= NIL
	Local nOpcCha	:= 0
	Local cChamado	:= Space(TamSX3("F1_ZZCHAMA")[1]) 	  
             
    If !Empty(cValor)
    	cChamado := cValor
    EndIf  
      
	Define Dialog oDlgCha Title "Chamado" From 000,000 To 080,280 Pixel
		oSay1		:= 	TSay():Create(oDlgCha,{ || "Chamado:" },08,05,,oFont,,,,.t.,Nil,)
		oTGet1 		:= 	TGet():New(05,35,bSetGet(cChamado),oDlgCha,100,009,"@!",,0,,,.f.,,.t.,,.f.,,.f.,.f.,,.f.,.f.,,,,,,)
		oTButton1	:= 	TButton():New(25,050,"Ok",oDlgCha,{ || nOpcCha := 1 , oDlgCha:End() },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
		oTButton2	:= 	TButton():New(25,095,"Cancelar",oDlgCha,{ || nOpcCha := 0 , oDlgCha:End() },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
	Activate Dialog oDlgCha Centered
	
	If nOpcCha == 1
		aArray[nLinha,_CHAMADO] := cChamado 
		oGrid:Refresh()
		oDlg:Refresh()
	EndIf
RETURN()  

***************************************************************
//+-------------------------------------------
//|Função: fFilTela - Filtra na Tela
//+-------------------------------------------
STATIC FUNCTION fFilTela(cFilTela)      		
	Local nPos	:= 0 
    Local nI	:= 0
    
    For nI := 1 To Len(aArray)
    	If AllTrim(cFilTela) $ aArray[nI,_DOC] .Or. AllTrim(cFilTela) $ aArray[nI,_CHAVE] .Or. AllTrim(cFilTela) $ aArray[nI,_NOMEFOR] .Or. AllTrim(cFilTela) $ aArray[nI,_CHAMADO]
    		nPos := nI
    		Exit 		
    	EndIf 		    
	Next nI

	If 	nPos > 0
		oGrid:nAt := nPos
		oGrid:SetFocus()
	else
		MsgStop("Chave de busca não pode ser encontrada!")
	endif
	oGrid:Refresh()
	oDlg:Refresh()
Return()     

***************************************************************
//+-------------------------------------------
//|Função: fGeraExc
//+-------------------------------------------
STATIC FUNCTION fGeraExc()
	Local w
	Local oExcel 	:= 	FwMsExcel():New()
	
	oExcel:AddworkSheet("Parametros")
	oExcel:AddTable("Parametros","Parâmetros")
	oExcel:AddColumn("Parametros","Parâmetros","Parâmetro"							, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Parametros","Parâmetros","Valor"								, EX_LEFT		, EX_GENERAL	)
	
	oExcel:AddRow("Parametros","Parâmetros",{ "Relatório: " 			  			, cPerg })
	oExcel:AddRow("Parametros","Parâmetros",{ "Emissão: " 				  			, DtoC(date()) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Hora: " 					  			, time() })
	
	oExcel:AddRow("Parametros","Parâmetros",{ "Filial de: " 			   			, AllTrim(MV_PAR01) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Filial até: " 			   			, AllTrim(MV_PAR02) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Emissão de: " 			   			, DtoC(MV_PAR03) 	})
	oExcel:AddRow("Parametros","Parâmetros",{ "Emissão até: " 			   			, DtoC(MV_PAR04) 	})
	oExcel:AddRow("Parametros","Parâmetros",{ "Especie: " 			   				, AllTrim(MV_PAR05) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Chamado de: " 			   			, AllTrim(MV_PAR06) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Chamado até: " 			   			, AllTrim(MV_PAR07) })
    
	oExcel:AddworkSheet("Relatorio")
	oExcel:AddTable("Relatorio","Relatorio")
	oExcel:AddColumn("Relatorio","Relatorio","Filial"			   					, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Número"			   					, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Série" 								, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Cod. Fornecedor"  					, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Loja Fornecedor"  					, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Nome Fornecedor"  	   				, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Emissão"  	   						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Digitação"   							, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Especie"			   					, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Valor" 								, EX_RIGHT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Estado"  		 						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Chamado" 								, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Chave" 								, EX_LEFT		, EX_GENERAL	)
		
	ProcRegua(Len(aArray))
	
	For w := 1 to Len(aArray)
		IncProc("Montando Excel...")
				         			
		oExcel:AddRow("Relatorio","Relatorio" ,	{		   	aArray[w,_FILIAL], ;														   
															aArray[w,_DOC], ;													   
															aArray[w,_SERIE], ;
															aArray[w,_FORNECE], ;													   												
															aArray[w,_LOJA], ;																
															aArray[w,_NOMEFOR], ;													   
															DtoC(aArray[w,_EMISSAO]), ;
															DtoC(aArray[w,_DIGITACAO]), ;
															aArray[w,_VALOR], ;
															aArray[w,_ESPECIE], ;
															aArray[w,_UF], ;
															aArray[w,_CHAMADO], ;
															aArray[w,_CHAVE]  } )	
  	Next w

	oExcel:Activate()
	
	if	File("c:\temp\"+cPerg+".xml")	
		fErase("c:\temp\"+cPerg+".xml")
	endif
	
	oExcel:GetXMLFile("c:\temp\"+cPerg+".xml")
	
	ShellExecute("open","excel.exe","c:\temp\"+cPerg+".xml","",5)
	//ShellExecute("open","c:\temp\MONITORNF.xml","","",5)
RETURN()  
  
***************************************************************
//+-------------------------------------------
//|Função: fClassif
//+-------------------------------------------
Static Function fClassif(cFilDoc,cDoc,cSerie,cForne,cLoja,nLinha)
	Local aCabec := {}
	Local aItens := {}
	Local aLinha := {}
	Local nX     := 0
	Local nY     := 0
	Local lOk    := .T.
	Local aErro  := {}
	Local cAliasSD1 := GetNextAlias()
	Local cMsg	 := ""
	Local cObs	 := ""	     
	         
	Private lMsHelpAuto := .T.
	PRIVATE lMsErroAuto := .F.
		    
	DbSelectArea("SF1")
	SF1->(DbSetOrder(1))
	If SF1->(MsSeek(cFilDoc+cDoc+cSerie+cForne+cLoja))	
		
		SA2->(DbSetOrder(1))
		SA2->(MsSeek(xFilial("SA2")+cForne+cLoja))
		
		aadd(aCabec,{"F1_TIPO"   ,SF1->F1_TIPO })		
		aadd(aCabec,{"F1_FORMUL" ,SF1->F1_FORMUL })		
		aadd(aCabec,{"F1_DOC"    ,SF1->F1_DOC })		
		aadd(aCabec,{"F1_SERIE"  ,SF1->F1_SERIE })		
		aadd(aCabec,{"F1_EMISSAO",SF1->F1_EMISSAO })
		aadd(aCabec,{"F1_DTDIGIT",SF1->F1_DTDIGIT })		
		aadd(aCabec,{"F1_FORNECE",SF1->F1_FORNECE })		
		aadd(aCabec,{"F1_LOJA"   ,SF1->F1_LOJA })
		aadd(aCabec,{"F1_EST"    ,SF1->F1_EST })		
		aadd(aCabec,{"F1_ESPECIE",SF1->F1_ESPECIE })		
		aadd(aCabec,{"F1_COND"	 ,SA2->A2_COND }) 
		aadd(aCabec,{"F1_ZZCHAMA",aArray[nLinha,_CHAMADO] })
		aadd(aCabec,{"E2_NATUREZ",SA2->A2_NATUREZ })
				       
		BeginSQL Alias cAliasSD1
			SELECT
				D1_COD,
				D1_QUANT,
				D1_VUNIT,
				D1_TOTAL,
				D1_PEDIDO,
				D1_ITEMPC
			FROM 
				%TABLE:SD1% SD1
			WHERE
				SD1.%NOTDEL% AND
				SD1.D1_FILIAL = %Exp:cFilDoc% AND 
				SD1.D1_DOC = %Exp:cDoc% AND
				SD1.D1_SERIE = %Exp:cSerie% AND
				SD1.D1_FORNECE = %Exp:cForne% AND
				SD1.D1_LOJA = %Exp:cLoja% 
		EndSQL
	     
		(cAliasSD1)->(DbGoTop())
		While (cAliasSD1)->(!Eof())
			SB1->(DbSetOrder(1))
			SB1->(MsSeek(xFilial("SB1")+(cAliasSD1)->D1_COD))
				
			If Empty(SB1->B1_TE)
				aAdd(aErro, { cDoc,cSerie,cForne,cLoja,"TES não cadastrada no cadastro de Produto: " + AllTrim(SB1->B1_COD) + " - " + AllTrim(SB1->B1_DESC) })			
			EndIf
			
			SC7->(DbSetOrder(1))
			If SC7->(MsSeek(xFilial("SC7")+(cAliasSD1)->D1_PEDIDO+(cAliasSD1)->D1_ITEMPC))
				cObs := SC7->C7_OBS
				If !Empty(SC7->C7_COND)
					aCabec[11,02] := SC7->C7_COND
				EndIf	
			EndIf  
			
			If Empty(cObs)
				cObs := "Material utilizado na prestação de serviços - Auto"
			EndIf
				
			aLinha := {}			
			aadd(aLinha,{"D1_COD"  	,(cAliasSD1)->D1_COD	,Nil})			
			aadd(aLinha,{"D1_QUANT"	,(cAliasSD1)->D1_QUANT	,Nil})			
			aadd(aLinha,{"D1_VUNIT"	,(cAliasSD1)->D1_VUNIT	,Nil})			
			aadd(aLinha,{"D1_TOTAL"	,(cAliasSD1)->D1_TOTAL	,Nil})			
			aadd(aLinha,{"D1_TES"	,SB1->B1_TE				,Nil})
			aadd(aLinha,{"D1_ZZOBS"	,cObs					,Nil})			
			aadd(aItens,aLinha)		
	
			(cAliasSD1)->(dbSkip())
		EndDo
		(cAliasSD1)->(dbCloseArea())
	   	
	   	If Len(aErro) == 0
			MSExecAuto({|x,y,z| mata103(x,y,z)},aCabec,aItens,4)  
			
			If lMsErroAuto
				DisarmTransaction()
					
				cMsg := Mostraerro("error.log")
			    
				aAdd(aErro, { cDoc,cSerie,cForne,cLoja,cMsg })
				
				//Aviso("Atencao!!!",cMsg,{"Ok"},3)
			EndIf
		EndIf				
	Else
		lOk := .F.
		aAdd(aErro, { cDoc,cSerie,cForne,cLoja,"Pré-Nota não encontrada" })	
	EndIf	
Return(aErro)

***************************************************************
//+-------------------------------------------
//|Função: fGeraEr - Gera Excel com erros
//+------------------------------------------- 
STATIC FUNCTION fGeraEr(aErro)
	Local w
	Local oExcel 	:= 	FwMsExcel():New()
	
	oExcel:AddworkSheet("Relatório")
	oExcel:AddTable("Relatório","Relatório")
	oExcel:AddColumn("Relatório","Relatório","Nota"				   				, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Série"			  				, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Fornecedor"						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Loja"				   				, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Mensagem"		   					, EX_LEFT		, EX_GENERAL	)
	
	ProcRegua(Len(aErro))
	
	For w := 1 to Len(aErro)
		IncProc("Montando Excel com os erros...")
				
		oExcel:AddRow("Relatório","Relatório" ,		{ 	aErro[w,01],;
														aErro[w,02],;
														aErro[w,03],;
														aErro[w,04],;
														aErro[w,05]})	
  	Next w

	oExcel:Activate()
	
	if	File("c:\temp\erro_"+ cPerg +".xml")	
		fErase("c:\temp\erro_"+ cPerg +".xml")
	endif
	
	oExcel:GetXMLFile("c:\temp\erro_"+ cPerg +".xml")
	ShellExecute("open","excel.exe","c:\temp\erro_"+ cPerg +".xml","",5)
RETURN()