#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH" 
#INCLUDE "FWBROWSE.CH"
        
#define EX_LEFT		001                                                                      
#define EX_CENTER	002
#define EX_RIGHT	003

#define EX_GENERAL 	001
#define EX_NUMBER	002
#define EX_MONETARY	003                                                                                        
#define EX_DATETIME	004
/*
* Funcao			: CONTRDOC 
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 05/04/2016
* Descrição			: Controle de Documentos
* Observacoes		: 
*/     
USER FUNCTION CONTRDOC()  
	Local	oSize			:=	NIL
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
	         
	Local 	oCombo1			:= 	NIL
	Local 	aItem1          := 	{}
	Local 	oCombo2			:= 	NIL
	Local 	aItem2          := 	{}
	Local 	oCombo3			:= 	NIL
	Local 	aItem3          := 	{}
	
	Local 	oCombo4			:= 	NIL
	Local 	aItem4          := 	{}
		
	Local	oTButton1		:= 	NIL
	Local 	cFilTela 		:= Space(20)
   	
   	Private	nColsCD			:= 	{} 
	Private aOrdCD 	        :=	{}
	Private oFont			:= 	NIL 	
   	Private aArray			:= 	{}
   	Private cCadastro		:=  "Controle de Documentos"  
   	Private aLegenda		:=  {}
   	Private aLegAne			:=  {}
   	
	aAdd(aLegenda, {'BR_VERDE'		,'Documento OK'})
	aAdd(aLegenda, {'BR_LARANJA'	,'Documento Vencendo'})
	aAdd(aLegenda, {'BR_VERMELHO'	,'Documento Vencido'})
	
	aAdd(aLegAne, {'BR_VERDE'		,'Com Anexo'})
	aAdd(aLegAne, {'BR_VERMELHO'	,'Sem Anexo'})                                                     
   	
   	Processa( { || CursorWait() , fCarga() , CursorArrow() })

	oSize := FwDefSize():New(.T.)        
	
	oSize:lLateral     := .F. 
	     
	//oSize:aWorkArea := {000,000, 700, 300 }
	oSize:AddObject( "FILTRO",  100, 006, .T., .T. ) // Totalmente dimensionavel
	oSize:AddObject( "BROWSER",  100, 80, .T., .T. ) // Totalmente dimensionavel
	oSize:AddObject( "FOOTER",  100, 014, .T., .T. ) // Totalmente dimensionavel
	
	oSize:lProp 	:= .T. // Proporcional             
	oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3 
	
	oSize:Process() 	   // Dispara os calculos 
	   	
   	Setapilha()
   	DEFINE DIALOG oDlg TITLE cCadastro FROM oSize:aWindSize[1],oSize:aWindSize[2] TO oSize:aWindSize[3],oSize:aWindSize[4] Of oMainWnd PIXEL  		    

		oDlg:lMaximized := .t.            
		      
		aItem1 := fCombo1()
		cCombo1:= aItem1[1]
        oCombo1 := TComboBox():New(oSize:GetDimension("FILTRO","LININI")  ,oSize:GetDimension("FILTRO","COLINI"),{|u|if(PCount()>0,cCombo1:=u,cCombo1)},aItem1,100,20,oDlg,,,,,,.T.,,,,,,,,,'cCombo1')
		
		aItem2 := fCombo2()
		cCombo2:= aItem2[1]
        oCombo2 := TComboBox():New(oSize:GetDimension("FILTRO","LININI")  ,oSize:GetDimension("FILTRO","COLINI")+105,{|u|if(PCount()>0,cCombo2:=u,cCombo2)},aItem2,100,20,oDlg,,{|| aItem3 := fCombo3(SubStr(cCombo2,1,2)) , oCombo3:SetItems(aItem3) , oCombo3:Refresh() , oDlg:Refresh() },,,,.T.,,,,,,,,,'cCombo2')
		
		If Len(aItem3) == 0
			aItem3 := { "TODOS" }
		EndIf
		cCombo3 := aItem3[1]
        oCombo3 := TComboBox():New(oSize:GetDimension("FILTRO","LININI")  ,oSize:GetDimension("FILTRO","COLINI")+217,{|u|if(PCount()>0,cCombo3:=u,cCombo3)},aItem3,100,20,oDlg,,,,,,.T.,,,,,,,,,'cCombo3')
        
		aItem4 := fCombo4()
		cCombo4:= aItem4[1]
        oCombo4 := TComboBox():New(oSize:GetDimension("FILTRO","LININI")  ,oSize:GetDimension("FILTRO","COLINI")+324,{|u|if(PCount()>0,cCombo4:=u,cCombo4)},aItem4,100,20,oDlg,,,,,,.T.,,,,,,,,,'cCombo4')


		oTGetFil 	:= 	TGet():New(oSize:GetDimension("FILTRO","LININI")  ,oSize:GetDimension("FILTRO","COLINI")+431,bSetGet(cFilTela),oDlg,100,009,"@!",,0,,,.f.,,.t.,,.f.,,.f.,.f.,,.f.,.f.,,"cFilTela",,,,)

		oTButton1	:= 	TButton():New(oSize:GetDimension("FILTRO","LININI")  ,oSize:GetDimension("FILTRO","COLINI")+538,"Filtrar",oDlg,{|| fCarga(SubStr(cCombo1,1,2),SubStr(cCombo2,1,2),SubStr(cCombo3,1,2),SubStr(cCombo4,1,2),cFilTela) , oGrid:SetArray(aArray) , oGrid:Refresh() , oDlg:Refresh() },35,11,,,.f.,.t.,.f.,,.f.,,,.f.)
      						
		oGrid := TcBrowse():New(oSize:GetDimension("BROWSER","LININI")  ,oSize:GetDimension("BROWSER","COLINI"), oSize:GetDimension("BROWSER","COLEND"), oSize:GetDimension("BROWSER","LINEND");
								,,,,oDlg,,,,,,,,,,,,.f.,,.t.,,.f.,,,,)
		
		oGrid:AddColumn( TcColumn():New( "Status"    			,{ || aArray[oGrid:nAt,01]  	}	, "@!"					,,,"CENTER"	 ,030,.t.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Anexo"    			,{ || aArray[oGrid:nAt,02]  	}	, "@!"					,,,"CENTER"	 ,030,.t.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Grupo"  				,{ || aArray[oGrid:nAt,03]		}	, "@!"					,,,"LEFT"    ,080,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Sub-Grupo"  			,{ || aArray[oGrid:nAt,04]		}	, "@!"					,,,"LEFT"    ,080,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Tipo"  				,{ || aArray[oGrid:nAt,05]		}	, "@!"					,,,"LEFT"    ,080,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Documento"  			,{ || aArray[oGrid:nAt,06]		}	, "@!"					,,,"LEFT"    ,070,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Data Venc."			,{ || aArray[oGrid:nAt,07]		}	, "@!"  				,,,"LEFT"    ,060,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Tipo Equipamento"		,{ || aArray[oGrid:nAt,08]		}	, "@!"  				,,,"LEFT"    ,070,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Unidade"				,{ || aArray[oGrid:nAt,09]		}	, "@!"  				,,,"LEFT"    ,050,.f.,.f.,,,,.f.,) )
	  		  	
		Menu oMenu PopUp			
			MenuItem "Alterar"					Action Eval( { || ZZ3->(dbGoTo(aArray[oGrid:nAt,10])),AxAltera("ZZ3",aArray[oGrid:nAt,10],4) , oGrid:SetArray(aArray) , oGrid:Refresh() , oDlg:Refresh() , fCarga(SubStr(cCombo1,1,2),SubStr(cCombo2,1,2),SubStr(cCombo3,1,2),SubStr(cCombo4,1,2),cFilTela) , oGrid:SetArray(aArray) , oGrid:Refresh() , oDlg:Refresh() } )
			MenuItem "Visualizar"				Action Eval( { || ZZ3->(dbGoTo(aArray[oGrid:nAt,10])),AxVisual("ZZ3",aArray[oGrid:nAt,10],2) } )
			If __cUserID $ SuperGetMv("ZZ_USERDCD",.f.,'000000') //Verifica se o usuário tem permissão para acesso a rotina de exclusão  
				MenuItem "Excluir"				Action Eval( { || fExcluiT(AllTrim(Str(aArray[oGrid:nAt,10]))) , fCarga(SubStr(cCombo1,1,2),SubStr(cCombo2,1,2),SubStr(cCombo3,1,2),SubStr(cCombo4,1,2),cFilTela) , oGrid:SetArray(aArray) , oGrid:Refresh() , oDlg:Refresh() } )
			EndIf
			MenuItem "Anexos"					Action Eval( { || fAnexos(AllTrim(Str(aArray[oGrid:nAt,10]))) , fCarga(SubStr(cCombo1,1,2),SubStr(cCombo2,1,2),SubStr(cCombo3,1,2),SubStr(cCombo4,1,2),cFilTela) , oGrid:SetArray(aArray) , oGrid:Refresh() , oDlg:Refresh() } )
		EndMenu
		
		oGrid:bHeaderClick	:= 	{ |o,x,y|  fOrderCD( o , x , y , @oGrid  , @oDlg , @aArray, @aOrdCD )  	}	              								
	    
		oGrid:bRClicked   	:= 	{ |o,x,y| oMenu:Activate(x,y,oGrid)			}
		oGrid:bLDblClick	:=  { || iif(oGrid:nColPos == 01,fLegenda(),iif(oGrid:nColPos == 02,fLegAne(),NIL)) }
		oGrid:SetArray(aArray) 
		
		For w := 01 to Len(oGrid:aColumns) 
			oGrid:SetHeaderImage( w , "COLRIGHT" )
		Next w   
		
		nColsCD := 	Len(oGrid:aColumns)
		aOrdCD 	:= 	Array(nColsCD)
		
		Aadd(aButtons, {"", {|| AxInclui("ZZ3") , fCarga(SubStr(cCombo1,1,2),SubStr(cCombo2,1,2),SubStr(cCombo3,1,2),SubStr(cCombo4,1,2),cFilTela) , oGrid:SetArray(aArray) , oGrid:Refresh() , oDlg:Refresh() }, "Incluir"})	
		Aadd(aButtons, {"", {|| Processa( { || CursorWait() , fGeraExc(cCombo1,cCombo2,cCombo3,cCombo4,cFilTela) , CursorArrow() }) }, "Gerar Excel"})  		       
		
	ACTIVATE DIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| nOpc:=1, oDlg:End()},{|| nOpc:=0, oDlg:End() } , , aButtons)
	Setapilha()
RETURN()
      
***************************************************************
//+-------------------------------------------
//|Função: fOrderCD - Ordena os Dados
//+-------------------------------------------
STATIC FUNCTION fOrderCD(oObj , nCol , nLin , oGrid  , oDlg , aDads , aOrd)
	Local 	w   	:=	0
	Local	nCols	:=	nColsCD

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
STATIC FUNCTION fCarga(cGrupo,cSubGru,cTipo,cEquip,cPesq)
	Local cAliasZZ3 := GetNextAlias()
	Local nCount	:= 0
	Local cFiltro	:= '' 
	
	Default cGrupo := ""
	Default cSubGru := ""
	Default cTipo := ""
	Default cEquip := ""
	Default cPesq := ""
	
	aArray := {}
	
	cFiltro := " ZZ3.D_E_L_E_T_ <> '*'  "
	If !Empty(cGrupo) .And. cGrupo <> 'TO'
		cFiltro += " AND ZZ3.ZZ3_GRUPO = '" + cGrupo + "' "
	EndIf
	
	If !Empty(cSubGru).And. cSubGru <> 'TO'
		cFiltro += " AND ZZ3.ZZ3_SUBGRU = '" + cSubGru + "' "
	EndIf 
	
	If !Empty(cTipo).And. cTipo <> 'TO'
		cFiltro += " AND ZZ3.ZZ3_TIPO = '" + cTipo + "' "
	EndIf     

	If !Empty(cEquip).And. cEquip <> 'TO'
		cFiltro += " AND ZZ3.ZZ3_TPEQUI = '" + substr(cEquip,1,1) + "' "
	EndIf     
	
	If !Empty(cTipo)
		cFiltro += " AND ZZ3.ZZ3_DOC LIKE '%" + AllTrim(cPesq) + "%' "
	EndIf  
	
	cFiltro := '%'+cFiltro+'%'
	
	BeginSQL Alias cAliasZZ3
		SELECT 
			ZZ3_GRUPO,
			ZZ3_SUBGRU,
			ZZ3_TIPO,
			ZZ4_DESCRI,
			ZZ5_DESCRI,
			ZZ6_DESCRI,
			ZZ6_DIASAV,
			ZZ3_DOC,
			ZZ3_DTVENC,
			ZZ3_TPEQUI,
			ZZ3_LOCAL,
			ZZ3.R_E_C_N_O_ RECNOZZ3
		FROM 
			%TABLE:ZZ3% ZZ3
			INNER JOIN %TABLE:ZZ4% ZZ4 ON ZZ4.%NOTDEL% AND ZZ4_COD = ZZ3_GRUPO
			INNER JOIN %TABLE:ZZ5% ZZ5 ON ZZ5.%NOTDEL% AND ZZ5_COD = ZZ3_SUBGRU
			INNER JOIN %TABLE:ZZ6% ZZ6 ON ZZ6.%NOTDEL% AND ZZ6_COD = ZZ3_TIPO AND ZZ6_SUBGRU = ZZ3_SUBGRU 
		WHERE
	  		%Exp:cFiltro%
	EndSQL
	
	(cAliasZZ3)->(DbGoTop())
	Count To nCount
	(cAliasZZ3)->(DbGoTop())
	
	ProcRegua(nCount)
	
	While (cAliasZZ3)->(!Eof())
		IncProc('Acumulando Dados...')
	
		aAdd(aArray , { 	iif(date() < DaySub(StoD((cAliasZZ3)->ZZ3_DTVENC),(cAliasZZ3)->ZZ6_DIASAV),'BR_VERDE',iif(DateDiffDay(StoD((cAliasZZ3)->ZZ3_DTVENC),date()) <= (cAliasZZ3)->ZZ6_DIASAV .And. date() <= StoD((cAliasZZ3)->ZZ3_DTVENC),"BR_LARANJA",iif(date() >= StoD((cAliasZZ3)->ZZ3_DTVENC),"BR_VERMELHO","BR_BRANCO"))),;		
							iif(U_INIPCDOC(AllTrim(Str((cAliasZZ3)->RECNOZZ3))),"BR_VERDE","BR_VERMELHO"),;
							(cAliasZZ3)->ZZ4_DESCRI,;
							(cAliasZZ3)->ZZ5_DESCRI,;
							(cAliasZZ3)->ZZ6_DESCRI,;
							(cAliasZZ3)->ZZ3_DOC,;
							DtoC(StoD((cAliasZZ3)->ZZ3_DTVENC)),;
							iif((cAliasZZ3)->ZZ3_TPEQUI=='T',"TRAÇÃO",iif((cAliasZZ3)->ZZ3_TPEQUI=='R',"REBOQUE","")),;
							(cAliasZZ3)->ZZ3_LOCAL,;
							(cAliasZZ3)->RECNOZZ3 })
		(cAliasZZ3)->(dbSkip())
	EndDo
	(cAliasZZ3)->(dbCloseArea())                                                                            
RETURN()
          
***************************************************************
//+-------------------------------------------
//|Função: fCombo1 - Combo1
//+-------------------------------------------
STATIC FUNCTION fCombo1()
	Local cAliasCOM := GetNextAlias()
	Local aCombo	:= {}
	
	BeginSQL Alias cAliasCOM
		SELECT 
			ZZ4_COD,
			ZZ4_DESCRI
		FROM 
			%TABLE:ZZ4% ZZ4
		WHERE
	  		ZZ4.%NOTDEL%
	EndSQL
	                        
	aAdd(aCombo , "TODOS" )
	
	(cAliasCOM)->(DbGoTop())
	While (cAliasCOM)->(!Eof())	
		aAdd(aCombo , (cAliasCOM)->ZZ4_COD + " - " + AllTrim((cAliasCOM)->ZZ4_DESCRI) )
		(cAliasCOM)->(dbSkip())
	EndDo
	(cAliasCOM)->(dbCloseArea())                                                                            
RETURN(aCombo)     

***************************************************************
//+-------------------------------------------
//|Função: fCombo2 - Combo2
//+-------------------------------------------
STATIC FUNCTION fCombo2()
	Local cAliasCOM := GetNextAlias()
	Local aCombo	:= {}
	
	BeginSQL Alias cAliasCOM
		SELECT 
			ZZ5_COD,
			ZZ5_DESCRI
		FROM 
			%TABLE:ZZ5% ZZ5
		WHERE
	  		ZZ5.%NOTDEL%
	EndSQL
	                        
	aAdd(aCombo , "TODOS" )
	
	(cAliasCOM)->(DbGoTop())
	While (cAliasCOM)->(!Eof())	
		aAdd(aCombo , (cAliasCOM)->ZZ5_COD + " - " + AllTrim((cAliasCOM)->ZZ5_DESCRI) )
		(cAliasCOM)->(dbSkip())
	EndDo
	(cAliasCOM)->(dbCloseArea())                                                                            
RETURN(aCombo)         
                
***************************************************************
//+-------------------------------------------
//|Função: fCombo3 - Combo3
//+-------------------------------------------
STATIC FUNCTION fCombo3(cSubGru)
	Local cAliasCOM := GetNextAlias()
	Local aCombo	:= {}
	
	BeginSQL Alias cAliasCOM
		SELECT 
			ZZ6_COD,
			ZZ6_DESCRI
		FROM 
			%TABLE:ZZ6% ZZ6
		WHERE
	  		ZZ6.%NOTDEL% AND
	  		ZZ6.ZZ6_SUBGRU = %Exp:cSubGru%
	EndSQL
	                        
	aAdd(aCombo , "TODOS" )
	
	(cAliasCOM)->(DbGoTop())
	While (cAliasCOM)->(!Eof())	
		aAdd(aCombo , (cAliasCOM)->ZZ6_COD + " - " + AllTrim((cAliasCOM)->ZZ6_DESCRI) )
		(cAliasCOM)->(dbSkip())
	EndDo
	(cAliasCOM)->(dbCloseArea())                                                                            
RETURN(aCombo)           
       
***************************************************************
***************************************************************
//+-------------------------------------------
//|Função: fCombo4 - Combo4
//+-------------------------------------------
STATIC FUNCTION fCombo4()
	Local aCombo	:= {}

	aAdd(aCombo , "TODOS" )
	aAdd(aCombo , "TRACAO" )
	aAdd(aCombo , "REBOQUE" )
	
RETURN(aCombo)     

***************************************************************


//+-------------------------------------------
//|Função: fLegenda
//+-------------------------------------------     
STATIC FUNCTION fLegenda()    
	BrwLegenda('Situação do Documento',"Legenda", aLegenda)	
Return()
    
***************************************************************
//+-------------------------------------------
//|Função: fLegAne
//+-------------------------------------------     
STATIC FUNCTION fLegAne()    
	BrwLegenda('Anexo',"Legenda", aLegAne)	
Return()

***************************************************************
//+-------------------------------------------
//|Função: Legenda - Rotina de Legenda
//+-------------------------------------------        
USER FUNCTION INIPCDOC(cChave)  
	Local lRet := .F.
	Local cAliasAC9 := GetNextAlias()
	
	BeginSQL Alias cAliasAC9
		SELECT 
			AC9_CODOBJ
		FROM 
			%TABLE:AC9% AC9
		WHERE
	  		AC9.%NOTDEL% AND
	  		AC9.AC9_FILIAL = %xFilial:AC9% AND
	  		AC9.AC9_ENTIDA = 'ZZ3' AND
	  		AC9.AC9_CODENT = %Exp:cChave%
	EndSQL
	                        	
	(cAliasAC9)->(DbGoTop())
	If (cAliasAC9)->(!Eof())	
        lRet := .T.
	Endif
	(cAliasAC9)->(dbCloseArea())                                          
RETURN(lRet)
             
***************************************************************
//+-------------------------------------------
//|Função: fExcluiT - Excluir Registro de Documento e Seus anexos.
//+-------------------------------------------
STATIC FUNCTION fExcluiT(cChave)
	Local cAliasAC9 := GetNextAlias()	
	
	If !MsgYesNo("Tem certeza que deseja excluir o Documento selecionado e todos os Anexos Relacionados?")
		Return()
	EndIf
	
	BeginSQL Alias cAliasAC9
		SELECT 
		 	AC9_CODOBJ		
		FROM 
			%TABLE:AC9% AC9
			INNER JOIN %TABLE:ACB% ACB ON ACB.%NOTDEL% AND ACB.ACB_CODOBJ = AC9.AC9_CODOBJ AND ACB.ACB_FILIAL = %xFilial:ACB% 
		WHERE
			AC9.%NOTDEL% AND
			AC9.AC9_FILIAL = %xFilial:AC9% AND
			AC9.AC9_CODENT = %exp:cChave% AND 
			AC9.AC9_ENTIDA = 'ZZ3'
	EndSQL
	
	(cAliasAC9)->(DbGoTop())
	While (cAliasAC9)->(!Eof())
		fExcXML((cAliasAC9)->AC9_CODOBJ) 
		(cAliasAC9)->(dbSkip())
	EndDo
	(cAliasAC9)->(dbCloseArea())
	
	ZZ3->(dbgoto(val(cChave)))
	Reclock("ZZ3",.f.)
		ZZ3->(dbdelete())
	MsUnLock()         
RETURN()
***************************************************************       
        
***************************************************************
//+-------------------------------------------
//|Função: fExcXML - Exclui o arquivo do banco de Conhecimento
//+------------------------------------------- 
STATIC FUNCTION fExcXML(cCodObj)
	Local cDirDocs 	:= 	MsDocRmvBar(MsDocPath())
 	Local cCodEnt	:= 	''   
    
	AC9->(dbsetorder(1))
	If	AC9->(dbseek( xFilial("AC9") + PadR(AllTrim(cCodObj),TamSx3('AC9_CODOBJ')[1]) + 'ZZ3' + xFilial('ZZ3') , .f. ))
		cCodEnt := AC9->AC9_CODENT
		
		ACB->(dbsetorder(1))
		If	ACB->(dbseek( xFilial("ACB") + AC9->AC9_CODOBJ , .f. ))
			If	File(cDirDocs + "\" + Alltrim(ACB->ACB_OBJETO))
				fErase(cDirDocs + "\" + Alltrim(ACB->ACB_OBJETO))
				RecLock("ACB",.f.,.t.)
					ACB->(dbdelete())
				MsUnlock("ACB")
					
				RecLock("AC9",.f.,.t.)
					AC9->(dbdelete())
				MsUnlock("AC9")
			EndIf
		EndIf
	EndIf 
RETURN()      
      
***************************************************************
//+-------------------------------------------
//|Função: fAnexos
//+-------------------------------------------
STATIC FUNCTION fAnexos(cChave)
	Local 	oDlgHis 	:=  Nil
	Local 	oHisMemo	:= 	NIL
    Local 	cHisMemo	:= 	""
    Local 	oSay1
	Local 	oSay2
    Local 	oGet1
    Local 	aTFolder	:= {}
	Local 	oTFoldRV	:= NIL
	Local 	oTButton1	:= NIL
	Local 	oTButton2	:= NIL
	Local 	oMenuAne
	
	Private oGridAne	:= NIL
	Private aArrayAne	:= NIL
 	
 	fCargaAne(cChave)
 	   
 	DEFINE MSDIALOG oDlgHis TITLE "Anexos - Controle de Documentos" FROM 000, 000  TO 430, 700 COLORS 0, 16777215 PIXEL
	    
		aTFolder := { 'Anexos' }
 		oTFoldRV := TFolder():New( 0,2,aTFolder,,oDlgHis,,,,.T.,,349,213 ) 
	    
	    oTButton1	:= 	TButton():New(005,005,"Procurar",oTFoldRV:aDialogs[1],{ || fConhece(cChave),oTFoldRV:aDialogs[1]:Refresh() },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
	                          
		oGridAne := TcBrowse():New(020,005,340,160,,,,oTFoldRV:aDialogs[1],,,,,,,,,,,,.f.,,.t.,,.f.,,,,)
		
		oGridAne:AddColumn( TcColumn():New( "Documento"  		,{ || aArrayAne[oGridAne:nAt,01]		}	, "@!"					,,,"LEFT"    ,150,.f.,.f.,,,,.f.,) )
		oGridAne:AddColumn( TcColumn():New( "Arquivo"		   	,{ || aArrayAne[oGridAne:nAt,02]		}	, "@!"					,,,"LEFT"    ,150,.f.,.f.,,,,.f.,) )
	  	
	  	Menu oMenuAne PopUp
			MenuItem "Excluir"	Action Eval( { || fExcluir(cChave,aArrayAne[oGridAne:nAt,03],aArrayAne[oGridAne:nAt,02]) } )
			MenuItem "Salvar arquivo"	Action Eval( { || fSalvar(aArrayAne[oGridAne:nAt,03]) } )
		EndMenu
	  	
	  	oGridAne:bRClicked  := 	{ |o,x,y| oMenuAne:Activate(x,y,oGridAne)			}	  	    
		oGridAne:bLDblClick	:=  { || fVisDoc(aArrayAne[oGridAne:nAt,02]) }
		oGridAne:SetArray(aArrayAne)
	
		oTButton2	:= 	TButton():New(200,307,"Fechar",oDlgHis,{ || oDlgHis:End() },40,10,,,.f.,.t.,.f.,,.f.,,,.f.) 
	
	ACTIVATE MSDIALOG oDlgHis CENTERED
   	       
RETURN() 

***************************************************************
//+-------------------------------------------
//|Função: fCargaAne - Monsta os Dados de Anexo
//+-------------------------------------------
STATIC FUNCTION fCargaAne(cPesq)
	Local cAliasANE := GetNextAlias()
	
	aArrayAne := {}
	
	BeginSQL Alias cAliasANE
		SELECT
			ACB_CODOBJ AS CODOBJ, 
			ACB_DESCRI AS DESCDOC,
			ACB_OBJETO AS OBJETO
		FROM 
			%TABLE:AC9% AC9 
			INNER JOIN %TABLE:ACB% ACB ON ACB.%NOTDEL% AND ACB_CODOBJ = AC9_CODOBJ AND ACB.ACB_FILIAL = %xFilial:ACB%
		WHERE
			AC9.%NOTDEL% AND
			AC9.AC9_FILIAL = %xFilial:AC9% AND 
			AC9_ENTIDA = 'ZZ3' AND
			AC9_CODENT = %EXP:cPesq%
		ORDER BY 
			AC9_CODOBJ ASC
	EndSQL
	
	(cAliasANE)->(DbGoTop())		
	While (cAliasANE)->(!Eof())	
		aAdd(aArrayAne , {	AllTrim((cAliasANE)->DESCDOC), AllTrim((cAliasANE)->OBJETO), (cAliasANE)->CODOBJ })
		(cAliasANE)->(dbSkip())
	EndDo
	(cAliasANE)->(dbCloseArea()) 
	
	If Len(aArrayAne) == 0
		aAdd(aArrayAne , { "" , "" , ""  })	
	EndIf                                                                              
RETURN() 

***************************************************************
//+-------------------------------------------
//|Função: fConhece 
//+-------------------------------------------
STATIC FUNCTION fConhece(cChave)
	Local 	cArquivo 	:=	''
	Local	cFile		:=	''   
	Local	cPathFile	:=	''
	Local	lCopied		:=	.f.
	Local	cEntidade	:=	"ZZ3" 
	Local	cCodEnt		:=	Alltrim(cChave)
	Local	cExt		:=	''
	Local 	cNome		:= 	''	
	Local	cDirDocs	:=	''
	Local	cObjeto		:=	''
	Local 	cDescricao	:=  ''	 

 	cArquivo 	:=	cGetFile("Todos (*.pdf)|*.pdf|","Pesquisa arquivos",0,,.T.,GETF_LOCALFLOPPY + GETF_LOCALHARD + GETF_NETWORKDRIVE)
	    
	If Empty(cArquivo)
		Return()
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Recupera a extensão do arquivo				                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SplitPath(cArquivo,,,@cNome,@cExt)
		
	aDescri := fAnexo(cNome)
	If aDescri[1]
		If Empty(aDescri[2])
			Alert('Para incluir é necessário preencher a Descrição do Arquivo.')
		 	Return()
		Else
			cDescricao := aDescri[2]
		EndIf
	Else
		Alert('CANCELADA a inclusão do anexo ' + AllTrim(cNome))
		Return()
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o diretório que irá salvar no servidor                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If 	MsMultDir()
	   	cDirDocs := MsRetPath(cFile)
	Else
		cDirDocs := MsDocPath()
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retira a ultima barra invertida ( se houver )                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cDirDocs := MsDocRmvBar(cDirDocs)
	
	RegToMemory("ACB",.t./* lInc */,.f./*lDic*/,.t./*lInitPad*/,/*cStack*/) 
    
	&& Define o novo nome do objeto
	cObjeto 		:= 	AllTrim(M->ACB_CODOBJ)
	cFile 			:= 	cNome+cExt	
	cFile 			:=  Renomeia(cFile)
	
	cPathFile := cDirDocs + "\" + cFile 	
	
	M->ACB_FILIAL 	:=  xFilial("ACB")
	M->ACB_OBJETO	:= 	cFile
	M->ACB_DESCRI 	:= 	cDescricao
	
	RecLock("ACB",.t.) 		
		ACB->ACB_FILIAL	:= 	M->ACB_FILIAL
		ACB->ACB_CODOBJ	:= 	M->ACB_CODOBJ
		ACB->ACB_OBJETO	:= 	M->ACB_OBJETO
		ACB->ACB_DESCRI	:= 	M->ACB_DESCRI
	MsUnLock("ACB")				                                          

	ConfirmSX8()

	ACB->(dbCloseArea())
	
	If !lCopied
		Processa( { || lCopied := __CopyFile( cArquivo , cPathFile ) }, "Transferindo arquivo", "Aguarde...", .f. )
	EndIf
    
	If lCopied
		&& Grava Banco de Conhecimento
		RegToMemory("AC9",.t./* lInc */,.f./*lDic*/,.t./*lInitPad*/,/*cStack*/) 
        
		M->AC9_FILIAL := xFilial("AC9")
		M->AC9_FILENT := xFilial(cEntidade)
		M->AC9_ENTIDA := cEntidade
		M->AC9_CODENT := cCodEnt
		M->AC9_CODOBJ := cObjeto
		
		RecLock("AC9",.t.) 		
			AC9->AC9_FILIAL := M->AC9_FILIAL
			AC9->AC9_FILENT := M->AC9_FILENT
			AC9->AC9_ENTIDA := M->AC9_ENTIDA
			AC9->AC9_CODENT := M->AC9_CODENT                                          
			AC9->AC9_CODOBJ := M->AC9_CODOBJ
		MsUnLock("AC9")				
	
		AC9->(dbCloseArea())
	    
	    If Len(aArrayAne) == 0 .Or. Empty(aArrayAne[01,02])
	    	aArrayAne := {}
	    EndIf
	    
	    aAdd(aArrayAne , {	AllTrim(cDescricao), AllTrim(cFile), cObjeto })
		oGridAne:SetArray(aArrayAne)
		oGridAne:Refresh()
		
		MsgAlert('Arquivo incluído com sucesso.','AVISO')
	Else
		Alert('Falha ao copiar o arquivo.')
	EndIf	
Return()

***************************************************************
//+-------------------------------------------
//|Função: Renomeia - Verifica se o arquivo já existe com o nome no banco de conehcimento e renomeia o mesmo
//+-------------------------------------------
STATIC FUNCTION Renomeia(cNome)
	Local cRet		:= cNome
	Local aNome		:= StrToKarr(AllTrim(cNome),".")
	Local cNomeArq	:= aNome[1]
	Local cExtArq	:= aNome[2]
	Local aNome2	:= {}
	Local cNomeArq2	:= ""
	Local cExtArq2	:= ""
	Local cNext		:= "0"
	Local cQuery	:= ""
	
	cQuery := "SELECT TOP 1 ACB_OBJETO FROM " + RetSqlName("ACB") + " WHERE D_E_L_E_T_ 	= ' ' AND ACB_OBJETO LIKE '%" +cNomeArq + "%' ORDER BY ACB_OBJETO DESC"
	TcQuery ChangeQuery(cQuery) New Alias "cAliasREN"
	
	cAliasREN->(DbGoTop())
	If !cAliasREN->(Eof()) .And. !cAliasREN->(Bof())
		aNome2		:= StrToKarr(AllTrim(cAliasREN->ACB_OBJETO),".")
		cNomeArq2	:= aNome2[1]
		cExtArq2	:= aNome2[2]
		
		If AT("[",cNomeArq2) > 0	
	 		cNext := SubStr(cNomeArq2,AT("[",cNomeArq2)+1,(AT("]",cNomeArq2)-AT("[",cNomeArq2))-1)
	   		cNext := Soma1(cNext)
	    	cRet := SubStr(cNomeArq2,1,AT("[",cNomeArq2)) + AllTrim(cNext) + "]." + cExtArq
	   	Else
	   		cNext := Soma1(cNext)
	    	cRet := cNomeArq2 + "[" + AllTrim(cNext) + "]." + cExtArq
		EndIf
	EndIf
	cAliasREN->(dbCloseArea())                                                          
RETURN(cRet) 

***************************************************************
//+-------------------------------------------
//|Função: fAnexo 
//+-------------------------------------------
STATIC FUNCTION fAnexo(cNome)
	Local oSay1     := NIL
	Local oTGet1    := NIL
	Local oDlgAne   := NIL
	Local oTButton1 := NIL
	Local oTButton2 := NIL
	Local oFont		:= NIL
	Local nOpcAne	:= 0
	Local cDescri 	:= Space(60)
	Local lRet 		:= .F. 	  
                                  
    cDescri := PadR(AllTrim(cNome),60)
    
	Define Dialog oDlgAne Title "Anexo" From 000,000 To 080,400 Pixel
		oSay1		:= 	TSay():Create(oDlgAne,{ || "Descrição :" },08,05,,oFont,,,,.t.,Nil,)
		oTGet1 		:= 	TGet():New(05,35,bSetGet(cDescri),oDlgAne,165,009,"@!",,0,,,.f.,,.t.,,.f.,,.f.,.f.,,.f.,.f.,,,,,,)
		oTButton1	:= 	TButton():New(25,115,"Ok",oDlgAne,{ || nOpcAne := 1 , oDlgAne:End() },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
		oTButton2	:= 	TButton():New(25,160,"Cancelar",oDlgAne,{ || nOpcAne := 0 , oDlgAne:End() },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
	Activate Dialog oDlgAne Centered
    
	If nOpcAne == 1
		lRet  := .T.
	EndIf

RETURN({lRet,cDescri})  

***************************************************************
//+-------------------------------------------
//|Função: fExcluir - Exclui o arquivo do banco de Conhecimento
//+------------------------------------------- 
STATIC FUNCTION fExcluir(cCodHis,cCodObj,cArq)
	Local cDirDocs 	:= 	MsDocRmvBar(MsDocPath())
 	Local cCodEnt	:= 	''   
    
  	If !Empty(cCodObj)
  		
  		If MsgYesNo("Tem certeza que deseja excluir o arquivo " + AllTrim(cArq) + "?")

			AC9->(dbsetorder(1))
			If	AC9->(dbseek( xFilial("AC9") + PadR(AllTrim(cCodObj),TamSx3('AC9_CODOBJ')[1]) + "ZZ3" + xFilial("ZZ3") , .f. ))
				cCodEnt := AC9->AC9_CODENT
				
				ACB->(dbsetorder(1))
				If	ACB->(dbseek( xFilial("ACB") + AC9->AC9_CODOBJ , .f. ))
					If	File(cDirDocs + "\" + Alltrim(ACB->ACB_OBJETO))
						fErase(cDirDocs + "\" + Alltrim(ACB->ACB_OBJETO))
						RecLock("ACB",.f.,.t.)
							ACB->(dbdelete())
						MsUnlock("ACB")
							
						RecLock("AC9",.f.,.t.)
							AC9->(dbdelete())
						MsUnlock("AC9")
					EndIf
				EndIf
			EndIf 
			
			fCargaAne(cCodHis)
			oGridAne:SetArray(aArrayAne)
			oGridAne:Refresh()
		EndIf
	
	EndIf
	
RETURN() 

***************************************************************
//+-------------------------------------------
//|Função: fVisDoc - Função que Abre o Documento selecionado
//+------------------------------------------- 
Static Function fVisDoc(cObjeto)
	Local lCopy		:=	.f.
	Local cDirDocs 	:= 	MsDocRmvBar(MsDocPath())
	
	If	File(cDirDocs + "\" + Alltrim(cObjeto))
		LjMsgRun("Transferindo objeto","Aguarde...", { || lCopy := __CopyFile(cDirDocs + "\" + Alltrim(cObjeto),"c:\temp\" + Alltrim(cObjeto)) } )
	
		If	lCopy	
			ShellExecute("open","c:\temp\" + Alltrim(cObjeto),"","",5)
		Else
			Alert("Não foi possível copiar o arquivo para a pasta temporária c:\windows\temp")
		EndIf
	Else
		Alert("Documento não encontrado.")
	EndIf
Return()    

***************************************************************
//+-------------------------------------------
//|Função: fSalvar - Função exporta o arquivo selecionado.
//+------------------------------------------- 
Static Function fSalvar(cCodObj)
	Local lCopy		:=	.f.
	Local cDirDocs 	:= 	MsDocRmvBar(MsDocPath())
	Local cObjeto	:=  ''
	Local cDir		:= 	'' 
	
	If Empty(cCodObj)
		Return()	
	EndIf
	
	ACB->(DbSetOrder(1))
	If ACB->(DbSeek(xFilial("ACB") + cCodObj))
		
		cObjeto := ACB->ACB_OBJETO    
	
		If	File(cDirDocs + "\" + Alltrim(cObjeto))
			If GeraPerg(@cDir)
				LjMsgRun("Transferindo arquivo","Aguarde...", { || lCopy := __CopyFile(cDirDocs + "\" + Alltrim(cObjeto),AllTrim(cDir) + Alltrim(cObjeto)) } )
				If !lCopy
					Alert("Não foi possível copiar o arquivo para a pasta temporária.")
				EndIf
			EndIf
		Else
			Alert("Arquivo não encontrado.")
		EndIf
	Else
		Alert("Arquivo não encontrado.")		
	EndIf
Return()

***************************************************************
//+-------------------------------------------
//|Função: GeraPerg - Diretório de Gravação do Arquivo
//+------------------------------------------- 
STATIC FUNCTION GeraPerg(cDir)
	Local lRet 		:= 	.t.
	Local lCanSave		:=	.t.
	Local lUserSave	:=	.t.
	Local lCentered	:= 	.t.
	Local aPergs		:=	{}  
	Local aRetParam	:=	{}        
	
   	aAdd( aPergs , {06, "Diretório de Gravação:" ,"", '', '', '', 90, .t., "",, GETF_LOCALHARD+GETF_RETDIRECTORY } )
   	   	
	If ParamBox( aPergs , "Salvar arquivo" , @aRetParam , { || .t. } , , lCentered , 0 , 0 , , 'CONTRDOC' , lCanSave , lUserSave )
		cDir := aRetParam[01]			
	Else
		lRet := .F.    	
	EndIf
RETURN(lRet)

***************************************************************
//+-------------------------------------------
//|Função: fGeraExc
//+-------------------------------------------
STATIC FUNCTION fGeraExc(cGrupo,cSubGru,cTipo,cPesq)
	Local w
	Local oExcel 	:= 	FwMsExcel():New()
	
	oExcel:AddworkSheet("Parametros")
	oExcel:AddTable("Parametros","Parâmetros")
	oExcel:AddColumn("Parametros","Parâmetros","Parâmetro"							, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Parametros","Parâmetros","Valor"								, EX_LEFT		, EX_GENERAL	)
	
	oExcel:AddRow("Parametros","Parâmetros",{ "Relatório: " 			  			, "CONTRDOC" })
	oExcel:AddRow("Parametros","Parâmetros",{ "Emissão: " 				  			, DtoC(date()) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Hora: " 					  			, time() })
                          
	oExcel:AddworkSheet("Relatorio")
	oExcel:AddTable("Relatorio","Relatorio")
	oExcel:AddColumn("Relatorio","Relatorio","Status"			   			, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Anexo"			   			, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Grupo"  						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Sub-Grupo"  					, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Tipo"  						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Documento"  	   				, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Data Venc."  	   				, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Tipo Equipamento"   			, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatorio","Relatorio","Unidade"			   			, EX_LEFT		, EX_GENERAL	)
	
	ProcRegua(Len(aArray))
	
	For w := 1 to Len(aArray)
		IncProc("Montando Excel...")
				
		oExcel:AddRow("Relatorio","Relatorio" ,	{ 		   	iif(aArray[w,01]=="BR_VERDE","Documento OK",iif(aArray[w,01]=="BR_LARANJA","Documento Vencendo",iif(aArray[w,01]=="BR_VERMELHO","Documento Vencido","")))	, ;
														   	iif(aArray[w,02]=="BR_VERDE","Com Anexo","Sem Anexo") , ;														   
															aArray[w,03]	, ;													   
															aArray[w,04]	, ;
															aArray[w,05]	, ;													   												
															aArray[w,06]	, ;																
															aArray[w,07]	, ;													   
															aArray[w,08]  	, ;
															aArray[w,09]    } )	
  	Next w

	oExcel:Activate()
	
	if	File("c:\temp\CONTRDOC.xml")	
		fErase("c:\temp\CONTRDOC.xml")
	endif
	
	oExcel:GetXMLFile("c:\temp\CONTRDOC.xml")
	
	//ShellExecute("open","excel.exe","c:\temp\MONITORNF.xml","",5)
	ShellExecute("open","c:\temp\CONTRDOC.xml","","",5)
RETURN()   

       
USER FUNCTION AJUSTZZ3()  
	Local cAlias := GetNextAlias()
	Local aArray := {}
	Local aArray2 := {}
	Local nI 	 := 0
	             
	BeginSQL Alias cAlias
		SELECT 
			ZZ3_GRUPO,
			ZZ3_SUBGRU,
			ZZ3_TIPO,
			ZZ3_DOC,
			ZZ3.R_E_C_N_O_ RECNOZZ3
		FROM 
			%TABLE:ZZ3% ZZ3 
		WHERE
	  		ZZ3.%notdel%
	EndSQL
	
	(cAlias)->(DbGoTop())	
	While (cAlias)->(!Eof())
		aAdd(aArray , {(cAlias)->ZZ3_GRUPO+(cAlias)->ZZ3_SUBGRU+(cAlias)->ZZ3_TIPO+(cAlias)->ZZ3_DOC,(cAlias)->RECNOZZ3 })
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea()) 
	
	For nI := 1 to Len(aArray)
		BeginSQL Alias cAlias
			SELECT
				AC9.R_E_C_N_O_ AS RECNOAC9
			FROM 
				%TABLE:AC9% AC9 
			WHERE
				AC9.%NOTDEL% AND
				AC9.AC9_FILIAL = %xFilial:AC9% AND 
				AC9_ENTIDA = 'ZZ3' AND
				AC9_CODENT = %EXP:aArray[nI,01]%
		EndSQL
	
		(cAlias)->(DbGoTop())		
		While (cAlias)->(!Eof())	
			aAdd(aArray2 , { (cAlias)->RECNOAC9, AllTrim(Str(aArray[nI,02])) })
			(cAlias)->(dbSkip())
		EndDo
		(cAlias)->(dbCloseArea())
	Next nI
	
	For nI := 1 To Len(aArray2)
		AC9->(dbgoto(aArray2[nI,01]))
		Reclock("AC9",.f.)
			AC9->AC9_CODENT := aArray2[nI,02]
		MsUnLock()      
	Next nI                         
RETURN()
