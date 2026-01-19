#INCLUDE "PROTHEUS.CH"
#include 'topconn.ch'

#define EX_LEFT		001                                                                      
#define EX_CENTER	002
#define EX_RIGHT	003

#define EX_GENERAL 	001
#define EX_NUMBER	002
#define EX_MONETARY	003                                                                                        
#define EX_DATETIME	004 

/*
* Funcao			: AMBRCOMP 
* Autor				: DANIEL TORNISIELO
* Data				: 24/08/2016
* Descrição			: Relatório de Componentes de Frete
* Observacoes		: 
*/                 
User Function AMBRCOMP()
	Local cPerg	:= 'AMBRCOMP'

	Private aArray			:= 	{}
		 	 
 	Processa( { || CursorWait() , fCarga() , CursorArrow() } , "Carregando Dados")		  
	
	If Len(aArray) == 0
		Alert('Os parâmetros informados não retornaram nenhum registro.')
	Else
		Processa( { || CursorWait() , fGeraExc(cPerg) , CursorArrow() } , "Montando Excel")	
	EndIf			
Return()

***************************************************************
//+-------------------------------------------
//|Função: fCarga - Monta o Dados
//+-------------------------------------------
STATIC FUNCTION fCarga()
	Local cAlias := GetNextAlias()
	Local nCount	:= 0
	Local nI		:= 0   
		
	BeginSQL Alias cAlias
		SELECT 
			DT1.DT1_TABFRE AS TABELA,
			DTL_YDESCR AS DTABELA,
			DT1.DT1_CDRORI AS ORIGEM,
			DT1.DT1_CDRDES AS DESTINO,
			DUYORI.DUY_DESCRI AS DORIGEM,
			DUYDES.DUY_DESCRI AS DDESTINO			
		FROM 
			%TABLE:DT1% DT1 
			INNER JOIN %table:DUY% DUYORI ON DUYORI.%NOTDEL% AND DUYORI.DUY_FILIAL = DT1_FILIAL  AND DUYORI.DUY_GRPVEN = DT1_CDRORI
			INNER JOIN %table:DUY% DUYDES ON DUYDES.%NOTDEL% AND DUYDES.DUY_FILIAL = DT1_FILIAL  AND DUYDES.DUY_GRPVEN = DT1_CDRDES 
			INNER JOIN %table:DTL% DTL ON DTL.%NOTDEL% AND DTL_FILIAL = DT1_FILIAL AND DTL_TABFRE = DT1_TABFRE			
		WHERE 
			DT1.%NOTDEL% 
			AND DT1_FILIAL = %XFILIAL:DT1%
		GROUP BY
			DT1.DT1_TABFRE,
			DTL_YDESCR,
			DT1.DT1_CDRORI,
			DT1.DT1_CDRDES,
			DUYORI.DUY_DESCRI,
			DUYDES.DUY_DESCRI
	EndSQL
	
	(cAlias)->(DbGoTop())
	Count To nCount
	(cAlias)->(DbGoTop())
	
	ProcRegua(nCount)
	
	While (cAlias)->(!Eof())
		IncProc("Carregando dados...")
	
		aAdd(aArray, { 	(cAlias)->TABELA,;
						(cAlias)->DTABELA,; 
						(cAlias)->ORIGEM,;
						(cAlias)->DORIGEM,;  
						(cAlias)->DESTINO,;
						(cAlias)->DDESTINO,; 
						fGetComp((cAlias)->TABELA,(cAlias)->ORIGEM,(cAlias)->DESTINO,"00"),;
						fGetComp((cAlias)->TABELA,(cAlias)->ORIGEM,(cAlias)->DESTINO,"01"),;
						fGetComp((cAlias)->TABELA,(cAlias)->ORIGEM,(cAlias)->DESTINO,"09"),;
						fGetComp((cAlias)->TABELA,(cAlias)->ORIGEM,(cAlias)->DESTINO,"10"),;
						fGetComp((cAlias)->TABELA,(cAlias)->ORIGEM,(cAlias)->DESTINO,"04"),;
						fGetComp((cAlias)->TABELA,(cAlias)->ORIGEM,(cAlias)->DESTINO,"05"),;
						fGetComp((cAlias)->TABELA,(cAlias)->ORIGEM,(cAlias)->DESTINO,"08"),;
						fGetComp((cAlias)->TABELA,(cAlias)->ORIGEM,(cAlias)->DESTINO,"11"),;
						fGetComp((cAlias)->TABELA,(cAlias)->ORIGEM,(cAlias)->DESTINO,"03")})	      		    		 	
	
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())
                                                                                
RETURN() 

***************************************************************
//+-------------------------------------------
//|Função: fGetComp - Pega valor do Componente de Frete
//+-------------------------------------------
STATIC FUNCTION fGetComp(cTabela,cOrigem,cDestino,cComp)
	Local cAliasC 	:= GetNextAlias()
	Local nRet		:= 0  
		
	//TODO corrigir o relaório para mostrar por faixar e não somar
	BeginSQL Alias cAliasC
		SELECT 
			SUM(DT1C.DT1_VALOR) AS VALOR
		FROM 
			%TABLE:DT1% DT1C 
		WHERE 
			DT1C.%NOTDEL% AND
			DT1C.DT1_TABFRE = %Exp:cTabela% AND 
			DT1C.DT1_CDRORI = %Exp:cOrigem% AND 
			DT1C.DT1_CDRDES = %Exp:cDestino% AND 
			DT1C.DT1_CODPAS = %Exp:cComp% 
	EndSQL
	
	While (cAliasC)->(!Eof())
		
		nRet := (cAliasC)->VALOR
			
		(cAliasC)->(dbSkip())
	EndDo
	(cAliasC)->(dbCloseArea())
                                                                                
RETURN(nRet)

***************************************************************
//+-------------------------------------------
//|Função: fGeraExc
//+-------------------------------------------
STATIC FUNCTION fGeraExc(cPerg)
	Local w
	Local oExcel 	:= 	FwMsExcel():New()
	Local cArquivo 	:=  ''   
	Local cPasta	:=	''
	
	If fDiretor(@cPasta)
	
		cArquivo := cPasta + "AMBRCOMP.xml"
	
		oExcel:AddworkSheet("Parametros")
		oExcel:AddTable("Parametros","Parâmetros")
		oExcel:AddColumn("Parametros","Parâmetros","Parâmetro"							, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Parametros","Parâmetros","Valor"								, EX_LEFT		, EX_GENERAL	)
		
		oExcel:AddRow("Parametros","Parâmetros",{ "Relatório: " 			  			, cPerg })
		oExcel:AddRow("Parametros","Parâmetros",{ "Emissão: " 				  			, DtoC(date()) })
		oExcel:AddRow("Parametros","Parâmetros",{ "Hora: " 					  			, time() })
			        
		oExcel:AddworkSheet("Relatorio")
		oExcel:AddTable("Relatorio","Relatorio")
		oExcel:AddColumn("Relatorio","Relatorio","Cod. Tabela"		   	, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Relatorio","Relatorio","Tabela"			   	, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Relatorio","Relatorio","Cód. Origem"		   	, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Relatorio","Relatorio","Origem"			   	, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Relatorio","Relatorio","Cód. Destino" 		, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Relatorio","Relatorio","Destino"  			, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Relatorio","Relatorio","Frete Viagem"  		, EX_RIGHT		, EX_NUMBER		)
		oExcel:AddColumn("Relatorio","Relatorio","Frete Peso"  			, EX_RIGHT		, EX_NUMBER		)
		oExcel:AddColumn("Relatorio","Relatorio","Frete"  				, EX_RIGHT		, EX_NUMBER		)
		oExcel:AddColumn("Relatorio","Relatorio","Frete Cubado"  		, EX_RIGHT		, EX_NUMBER		)	
		oExcel:AddColumn("Relatorio","Relatorio","Pedágio"  			, EX_RIGHT		, EX_NUMBER		)
		oExcel:AddColumn("Relatorio","Relatorio","Pedágio Eixo"  		, EX_RIGHT		, EX_NUMBER		)
		oExcel:AddColumn("Relatorio","Relatorio","Pedágio Tonelada"  	, EX_RIGHT		, EX_NUMBER		)
		oExcel:AddColumn("Relatorio","Relatorio","Pedágio Mis"  		, EX_RIGHT		, EX_NUMBER		)
		oExcel:AddColumn("Relatorio","Relatorio","Advalorem"  			, EX_RIGHT		, EX_NUMBER		)
		              	
		ProcRegua(Len(aArray))
		
		For w := 1 to Len(aArray)
			IncProc("Montando Excel...")
					
			oExcel:AddRow("Relatorio","Relatorio" ,	{ 	aArray[w,01]	, ;													   												
														aArray[w,02]	, ;																
														aArray[w,03]	, ;													   
														aArray[w,04]  	, ;
														aArray[w,05]   	, ;
														aArray[w,06]   	, ;
														aArray[w,07]   	, ;
														aArray[w,08]   	, ;
														aArray[w,09]   	, ;
														aArray[w,10]   	, ;
														aArray[w,11]   	, ;
														aArray[w,12]   	, ;
														aArray[w,13]   	, ;
														aArray[w,14]   	, ;
														aArray[w,15]    	} )	
	  	Next w
	
		oExcel:Activate()
		
		if	File(cArquivo)	
			fErase(cArquivo)
		endif
		
		oExcel:GetXMLFile(cArquivo)
		
		ShellExecute("open","excel.exe",cArquivo,"",5)
	EndIf
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fDiretor - Diretório
//+------------------------------------------- 
STATIC FUNCTION fDiretor(cDirExpL)
	Local lRet 			:= 	.t.
	Local lCanSave		:=	.F.
	Local lUserSave		:=	.F.
	Local lCentered		:= 	.t.
	Local aPergs		:=	{}  
	Local aRetParam		:=	{}        
	
	aAdd( aPergs , { 06 , "Diretório: ", ""	, '' , '' ,'' , 90 	, .t., "" ,, GETF_LOCALHARD+GETF_RETDIRECTORY } )
   	   	
	If ParamBox( aPergs , "Salvar no Diretório" , @aRetParam , { || .t. } , , lCentered , 0 , 0 , , 'CBROTEST' , lCanSave , lUserSave )
		cDirExpL := AllTrim(aRetParam[01])			
	Else
		lRet := .F.    	
	EndIf
RETURN(lRet)	   	