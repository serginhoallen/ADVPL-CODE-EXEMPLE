#INCLUDE "PROTHEUS.CH"
#include 'topconn.ch'
#INCLUDE "FWBROWSE.CH"
#include "TbiCode.ch" 

/*
* Funcao			: HISCLI01 
* Autor				: DANIEL TORNISIELO
* Data				: 18/09/2015
* Descrição			: Histórico do Cliente
* Observacoes		: 
*/                 
User Function HISCLI01(cFilCli,cCliente,cLoja)
	Local		w				:= 	0  
	Local 	aSize   		:= 	MsAdvSize(Nil,.f.,430)
	Local 	aInfo   		:= 	{ aSize[1] , aSize[2] , aSize[3] , aSize[4] , 0 , 0 }
	Local 	aObjects		:= 	{{040,040,.t.,.t.},{100,100,.t.,.t.},{020,020,.t.,.t.}}
	Local 	aPosObj 		:= 	MsObjSize(aInfo,aObjects,.f.)
	Local		nAltu			:=		aPosObj[3,3]  
	Local		nLarg			:=		aPosObj[3,4]
	Local 	oNo			:=  	LoadBitmap(GetResources() , "LBNO")
	Local 	oOk	    	:= 	LoadBitmap(GetResources() , "LBOK")
	Local 	nOpc			:= 	0
	Local 	aButtons 		:= 	{}
   
   Private aArray			:= 	{}
  	Private oDlg			:= 	NIL
	Private	oGrid			:= 	NIL
   Private	nCols			:= 	{} 
	Private aOrd 	        :=	{}
	Private oFont			:= NIL
	Private aLegAne 		:= {}
	
	aAdd(aLegAne, {'BR_VERDE'		,'Com Anexo'})
	aAdd(aLegAne, {'BR_BRANCO'		,'Sem Anexo'})
   	
   	fCarga(cFilCli,cCliente,cLoja)
   	
   	Setapilha()
   	DEFINE DIALOG oDlg TITLE "Histórico do Cliente" FROM aSize[7],0 To aSize[6],aSize[5] Of oMainWnd PIXEL  		    

		oDlg:lMaximized := .t.
      						
		oGrid := TcBrowse():New(003,003,nLarg - 005, nAltu - 007 ,,,,oDlg,,,,,,,,,,,,.f.,,.t.,,.f.,,,,)
		
		oGrid:AddColumn( TcColumn():New( "Anexo"    		,{ || aArray[oGrid:nAt,01]  	}	, "@!"					,,,"CENTER"	 ,030,.t.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Código"  			,{ || aArray[oGrid:nAt,02]		}	, "@!"					,,,"LEFT"    ,050,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Assunto"		    ,{ || aArray[oGrid:nAt,03]		}	, "@!"					,,,"LEFT"    ,250,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Tipo Contato"		,{ || aArray[oGrid:nAt,04]		}	, "@!"					,,,"LEFT"    ,050,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Sucesso?"		    ,{ || aArray[oGrid:nAt,05]		}	, "@!"					,,,"LEFT"    ,050,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Usuário"			,{ || aArray[oGrid:nAt,06]		}	, "@!"  				,,,"LEFT" 	 ,100,.f.,.f.,,,,.f.,) )
		oGrid:AddColumn( TcColumn():New( "Data"				,{ || aArray[oGrid:nAt,07]		}	, "@!"				  	,,,"LEFT"    ,040,.f.,.f.,,,,.f.,) )     
		oGrid:AddColumn( TcColumn():New( "Hora"				,{ || aArray[oGrid:nAt,08]		}	, "@!"  				,,,"LEFT"    ,040,.f.,.f.,,,,.f.,) )
	  		  	
		oGrid:bHeaderClick	:= 	{ |o,x,y|  fOrder( o , x , y , @oGrid  , @oDlg , @aArray, @aOrd )  	}	              								
	    
		oGrid:bLDblClick	:=  { || fAlterar(aArray[oGrid:nAt,09]),fCarga(cFilCli,cCliente,cLoja),oGrid:SetArray(aArray),oGrid:Refresh(),oGrid:Gotop(),oDlg:Refresh()  }
		oGrid:SetArray(aArray) 
		
		For w := 01 to Len(oGrid:aColumns) 
			oGrid:SetHeaderImage( w , "COLRIGHT" )
		Next w   
		
		nCols := 	Len(oGrid:aColumns)
		aOrd 	:= 	Array(nCols)
		
		Aadd(aButtons, {"", {|| fIncluir(cFilCli,cCliente,cLoja) }, "Incluir"})
		Aadd(aButtons, {"", {|| fLegAne() }, 				"Legenda"})       
		
	ACTIVATE DIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| nOpc:=1, oDlg:End()},{|| nOpc:=0, oDlg:End() } , , aButtons)
	Setapilha()
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fLegAne - Legenda
//+-------------------------------------------     
STATIC FUNCTION fLegAne()    
	BrwLegenda('Anexo',"Legenda", aLegAne)	
Return()

***************************************************************
//+-------------------------------------------
//|Função: fOrder - Ordena os Dados
//+-------------------------------------------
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
                        
***************************************************************
//+-------------------------------------------
//|Função: fCarga - Monsta os Dados
//+-------------------------------------------
STATIC FUNCTION fCarga(cFilCli,cCliente,cLoja)
	Local cAliasZHC := GetNextAlias()
	Local nCount	:= 0
	Local cFiltro	:= '' 
	
	aArray := {}
	
	cFiltro := " ZHC.D_E_L_E_T_ <> '*' AND ZHC.ZHC_FILIAL = '" + cFilCli + "' AND ZHC.ZHC_CLIENT = '" + cCliente + "' AND ZHC.ZHC_LOJA = '" + cLoja + "' "
	
	cFiltro := '%'+cFiltro+'%'
	
	BeginSQL Alias cAliasZHC
		SELECT DISTINCT
			ZHC_COD,
			ZHC_ASSUNT,
			ZHC_USER,
			ZHC_DATA,
			ZHC_HORA,
			ZHC_TPCONT,
			ZHC_OCORRE,
			ZHC.R_E_C_N_O_ AS RECNOZHC,
			AC9.AC9_CODENT
		FROM 
			%TABLE:ZHC% ZHC
			LEFT JOIN %TABLE:AC9% AC9 ON AC9.%notdel% AND AC9.AC9_FILIAL = ZHC.ZHC_FILIAL AND AC9.AC9_ENTIDA = 'ZHC' AND RTRIM(AC9.AC9_CODENT) = ZHC.ZHC_COD 
		WHERE
	  		%Exp:cFiltro%
	EndSQL
	
	(cAliasZHC)->(DbGoTop())
	Count To nCount
	(cAliasZHC)->(DbGoTop())
	
	ProcRegua(nCount)
	
	While (cAliasZHC)->(!Eof())
		IncProc('Acumulando Dados...')
	
		aAdd(aArray , {iif(!Empty((cAliasZHC)->AC9_CODENT),"BR_VERDE","BR_BRANCO"),; 		
							(cAliasZHC)->ZHC_COD,;
							AllTrim((cAliasZHC)->ZHC_ASSUNT),;
							Tabela("ZC",(cAliasZHC)->ZHC_TPCONT,.f.),;
							iif((cAliasZHC)->ZHC_OCORRE=='S',"Sim",iif((cAliasZHC)->ZHC_OCORRE=='N',"Não","")),;
							AllTrim((cAliasZHC)->ZHC_USER),;
							DtoC(SToD((cAliasZHC)->ZHC_DATA)),;
							(cAliasZHC)->ZHC_HORA,;
							(cAliasZHC)->RECNOZHC })
		(cAliasZHC)->(dbSkip())
	EndDo
	(cAliasZHC)->(dbCloseArea()) 
	
	If Len(aArray) == 0
		aAdd(aArray , { "BR_BRANCO", "" , "" , "" , "" , "" , "" , "" , 0 })	
	EndIf
	                                                                               
RETURN()            

***************************************************************
//+-------------------------------------------
//|Função: fIncluir - Incluir Histórico
//+-------------------------------------------
STATIC FUNCTION fIncluir(cFilCli,cCliente,cLoja)
	Local 	oDlgHis 	:=  Nil
	Local 	nOpcHis		:= 	0
	Local 	oHisMemo	:= 	NIL
 	Local 	oTButton1   := 	Nil
 	Local 	oTButton2	:= 	Nil
 	Local 	cHisMemo	:= 	""
 	Local 	oSay1
	Local 	oSay2
 	Local 	oSay3
 	Local 	oGet3
 	Local 	oSay4
 	Local 	oSay5
 	Local 	oGet1                               
 	Local 	oGet2
	Local 	cAssunto 	:= CriaVar("ZHC_ASSUNT")
	Local 	cResumo 		:= CriaVar("ZHC_RESUMO")
	Local 	cTpCont 		:= Space(6)
	Local 	oCombo		:= 	NIL
 	Local 	cCombo		:= 	'Selecione'
 	Local 	aItens		:=	{ "Selecione", "Sim" , "Não" }
  	Local 	nOpcao		:=	0
    
   SA1->(dbSetOrder(1))
	If !(SA1->(dbSeek(cFilCli + cCliente + cLoja )))
		Alert("Cliente não encontrado.")
		Return()
	EndIF
   	      
 	DEFINE MSDIALOG oDlgHis TITLE "Incluir Histórico" FROM 000, 000  TO 470, 700 COLORS 0, 16777215 PIXEL
	
	    @ 008, 005 SAY oSay1 PROMPT "Assunto:" SIZE 025, 007 OF oDlgHis COLORS 0, 16777215 PIXEL
	    @ 005, 030 MSGET oGet1 VAR cAssunto SIZE 315, 010 OF oDlgHis COLORS 0, 16777215 PIXEL
	    
	    @ 028, 005 SAY oSay5 PROMPT "Resumo:" SIZE 025, 007 OF oDlgHis COLORS 0, 16777215 PIXEL
	    @ 025, 030 MSGET oGet2 VAR cResumo SIZE 315, 010 OF oDlgHis COLORS 0, 16777215 PIXEL
	    
	    @ 048, 005 SAY oSay2 PROMPT "Histórico:" SIZE 025, 007 OF oDlgHis COLORS 0, 16777215 PIXEL
	    @ 045, 030 GET oMultiGe1 VAR cHisMemo OF oDlgHis MULTILINE SIZE 314, 150 COLORS 0, 16777215 HSCROLL PIXEL
	    
	    @ 208, 005 SAY oSay3 PROMPT "Contato:" SIZE 025, 007 OF oDlgHis COLORS 0, 16777215 PIXEL
	    @ 205, 030 MSGET oGet3 VAR cTpCont SIZE 050, 010 OF oDlgHis F3 "ZC" COLORS 0, 16777215 PIXEL
	    
	    @ 208, 100 SAY oSay4 PROMPT "Sucesso?:" SIZE 025, 007 OF oDlgHis COLORS 0, 16777215 PIXEL
	    @ 206, 130 ComboBox oCombo	Var cCombo	Items aItens Size 050,050 Pixel
	
		oTButton1	:= 	TButton():New(220,255,"Incluir",oDlgHis,{ || nOpcHis := 1 , nOpcao := oCombo:nAt , iIf(fValida(cAssunto,cResumo,cTpCont,nOpcao),oDlgHis:End(),nOpcHis:=0) },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
		oTButton2	:= 	TButton():New(220,303,"Cancelar",oDlgHis,{ || nOpcHis := 0 , , oDlgHis:End() },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
	ACTIVATE MSDIALOG oDlgHis CENTERED
   	
	If nOpcHis == 1
		Reclock("ZHC",.T.)		
			ZHC->ZHC_FILIAL := SA1->A1_FILIAL
			ZHC->ZHC_COD    := GETSXENUM("ZHC","ZHC_COD")                                                                                                       
			ZHC->ZHC_CLIENT := SA1->A1_COD
			ZHC->ZHC_LOJA   := SA1->A1_LOJA
			ZHC->ZHC_ASSUNT := cAssunto
			ZHC->ZHC_RESUMO := cResumo
			ZHC->ZHC_HISTOR := cHisMemo
			ZHC->ZHC_USER 	:= UsrFullName(__cUserID)
			ZHC->ZHC_DATA	:= date()
			ZHC->ZHC_HORA 	:= time()
			ZHC->ZHC_TPCONT := cTpCont
			ZHC->ZHC_OCORRE := aItens[nOpcao]
			ZHC->ZHC_ORIGEM := AllTrim(FUNNAME())  
		MsUnLock("ZHC")
			
		MsgAlert('Histórico incluído com sucesso.','AVISO')
		
		ConfirmSX8()
		
		fCarga(cFilCli,cCliente,cLoja)
		oGrid:SetArray(aArray)
		oGrid:Refresh()
		oGrid:Gotop()
		oDlg:Refresh()    
	EndIF                   
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fValida 
//+-------------------------------------------
STATIC FUNCTION fValida(cAssunto,cResumo,cTpCont,nOpcao)
	Local lRet := .T.
	
	If Empty(cAssunto)
		Alert("Você deve preencher o campo Assunto.")
		Return(.F.)
	EndIf  
	
	If Empty(cResumo)
		Alert("Você deve preencher o campo Resumo.")
		Return(.F.)
	EndIf
	
	If Empty(cTpCont)
		Alert("Você deve preencher o campo Tipo de Contato.")
		Return(.F.)
	EndIf        
	
	If nOpcao == 1
		Alert("Você deve escolher uma opção no campo Sucesso.")
		Return(.F.)
	EndIf
	
RETURN(lRet)

***************************************************************
//+-------------------------------------------
//|Função: fAlterar - Alterar Histórico
//+-------------------------------------------
STATIC FUNCTION fAlterar(nRecno)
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
	
	Private oGridAne	:= NIL
	Private aArrayAne	:= NIL
 	
 	ZHC->(dbgoto(nRecno)) 
 	
 	fCargaAne(ZHC->ZHC_COD)
 	   
 	DEFINE MSDIALOG oDlgHis TITLE "Histórico - " + ZHC->ZHC_COD FROM 000, 000  TO 470, 700 COLORS 0, 16777215 PIXEL
	    
		aTFolder := { 'Histórico' , 'Anexos' }
 		oTFoldRV := TFolder():New( 0,2,aTFolder,,oDlgHis,,,,.T.,,349,213 ) 
	
	    @ 008, 005 SAY oSay1 PROMPT "Assunto:" SIZE 025, 007 OF oTFoldRV:aDialogs[1] COLORS 0, 16777215 PIXEL
	    @ 005, 030 MSGET oGet1 VAR ZHC->ZHC_ASSUNT SIZE 315, 010 WHEN {|| .F. } OF oTFoldRV:aDialogs[1] COLORS 0, 16777215 PIXEL
	    
	    @ 028, 005 SAY oSay3 PROMPT "Resumo:" SIZE 025, 007 OF oTFoldRV:aDialogs[1] COLORS 0, 16777215 PIXEL
	    @ 025, 030 MSGET oGet2 VAR ZHC->ZHC_RESUMO SIZE 315, 010 WHEN {|| .F. } OF oTFoldRV:aDialogs[1] COLORS 0, 16777215 PIXEL
	    
	    @ 048, 005 SAY oSay2 PROMPT "Histórico:" SIZE 025, 007 OF oTFoldRV:aDialogs[1] COLORS 0, 16777215 PIXEL
	    @ 045, 030 GET oMultiGe1 VAR ZHC->ZHC_HISTOR OF oTFoldRV:aDialogs[1] MULTILINE SIZE 314, 145 COLORS 0, 16777215 HSCROLL PIXEL READONLY
	    
	    oTButton1	:= 	TButton():New(005,005,"Procurar",oTFoldRV:aDialogs[2],{ || fConhece(ZHC->ZHC_COD),oTFoldRV:aDialogs[2]:Refresh() },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
	                          
		oGridAne := TcBrowse():New(020,005,340,160,,,,oTFoldRV:aDialogs[2],,,,,,,,,,,,.f.,,.t.,,.f.,,,,)
		
		oGridAne:AddColumn( TcColumn():New( "Documento"  		,{ || aArrayAne[oGridAne:nAt,01]		}	, "@!"					,,,"LEFT"    ,150,.f.,.f.,,,,.f.,) )
		oGridAne:AddColumn( TcColumn():New( "Arquivo"		   	,{ || aArrayAne[oGridAne:nAt,02]		}	, "@!"					,,,"LEFT"    ,150,.f.,.f.,,,,.f.,) )
	  	
	  	Menu oMenu PopUp
			MenuItem "Excluir"	Action Eval( { || fExcluir(ZHC->ZHC_COD,aArrayAne[oGridAne:nAt,03],aArrayAne[oGridAne:nAt,02]) } )
			MenuItem "Salvar arquivo"	Action Eval( { || fSalvar(aArrayAne[oGridAne:nAt,03]) } )
		EndMenu
	  	
	  	oGridAne:bRClicked  := 	{ |o,x,y| oMenu:Activate(x,y,oGridAne)			}	  	    
		oGridAne:bLDblClick	:=  { || fVisDoc(aArrayAne[oGridAne:nAt,02]) }
		oGridAne:SetArray(aArrayAne)
	
		oTButton2	:= 	TButton():New(220,307,"Fechar",oDlgHis,{ || oDlgHis:End() },40,10,,,.f.,.t.,.f.,,.f.,,,.f.) 
	
	ACTIVATE MSDIALOG oDlgHis CENTERED
   	       
RETURN() 

***************************************************************
//+-------------------------------------------
//|Função: fCargaAne - Monsta os Dados de Anexo
//+-------------------------------------------
STATIC FUNCTION fCargaAne(cCodHis)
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
			AC9_ENTIDA = 'ZHC' AND
			AC9_CODENT = %EXP:cCodHis%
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
//|Função: fInsXML - Insere o XML no Banco de Conhecimento.
//+-------------------------------------------
STATIC FUNCTION fConhece(cChave)
	Local 	cArquivo 	:=	''
	Local	cFile		:=	''   
	Local	cPathFile	:=	''
	Local	lCopied		:=	.f.
	Local	cEntidade	:=	"ZHC" // Tabela personalizada de Histórico de Cliente 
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
			If	AC9->(dbseek( xFilial("AC9") + PadR(AllTrim(cCodObj),TamSx3('AC9_CODOBJ')[1]) + "ZHC" + xFilial("ZHC") , .f. ))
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
		LjMsgRun("Transferindo objeto","Aguarde...", { || lCopy := __CopyFile(cDirDocs + "\" + Alltrim(cObjeto),"c:\windows\temp\" + Alltrim(cObjeto)) } )
	
		If	lCopy	
			ShellExecute("open","c:\windows\temp\" + Alltrim(cObjeto),"","",5)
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
   	   	
	If ParamBox( aPergs , "Salvar arquivo" , @aRetParam , { || .t. } , , lCentered , 0 , 0 , , 'HISCLI01' , lCanSave , lUserSave )
		cDir := aRetParam[01]			
	Else
		lRet := .F.    	
	EndIf
RETURN(lRet)       