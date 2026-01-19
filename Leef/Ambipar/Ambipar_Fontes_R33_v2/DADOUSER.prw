#include "protheus.ch"
#include "topconn.ch"
  
#define EX_LEFT		001                                                                      
#define EX_CENTER	002
#define EX_RIGHT	003

#define EX_GENERAL 	001
#define EX_NUMBER	002
#define EX_MONETARY	003                                                                                        
#define EX_DATETIME	004 

/*
* Funcao			: DADOUSER 
* Autor				: DANIEL TORNISIELO
* Data				: 09/08/2016
* Observacoes		: Gera relatório com os dados dos usuários
*/   
User Function DADOUSER() 
	Private aUsers := {}
	Private aRelat := {}
	Private cPerg := "DADOUSER"
	Private aMenu := {}
	Private aModulos := RetModName()
	Private oProcess := NIL
        	
	ValidPerg()
	If Pergunte(cPerg, .T.)
 		Processa( { || CursorWait() , fCarga() , CursorArrow() } , "Carregando Dados")		  
	EndIf
		
	If Len(aRelat) > 0 
		oProcess := MsNewProcess():New( { || CursorWait() , fGeraExc(aRelat) , CursorArrow() } , "Gerando Excel" , "Aguarde..." , .F. )
    	oProcess:Activate()
	   
	   oProcess := NIL                                                                                                    
	   
	   oProcess := MsNewProcess():New( { || CursorWait() , fExpCSV(aRelat) , CursorArrow() } , "Gerando CSV" , "Aguarde..." , .F. )
    	oProcess:Activate()
	Else
		Alert('Os parâmetros informados não retornaram nenhum registro.')
	EndIf
Return() 
         

***************************************************************
//+-------------------------------------------
//|Função: fCarga
//+-------------------------------------------
STATIC FUNCTION fCarga()
	Local nI 		:= 0
	Local nY 		:= 0
	Local nPos      := 0
	Local aArray 	:= {}
	Local cCodMod   := ""
	Local cDescMod	:= ""

	If Empty(MV_PAR01)
		aAdd(aUsers, { "000000" })
		MV_PAR01 := "000001"
	EndIf                 

	For nI := val(MV_PAR01) To Val(MV_PAR02)
		aAdd(aUsers, { StrZero(nI,6) })
	Next nI                   
	
	For nI := 1 To Len(aUsers)
		PswOrder(1)
		If PswSeek(aUsers[nI,01], .T. )  
			aArray := PswRet() // Retorna vetor com informações do usuário
			
			aAdd(aRelat, { 	aArray[1,1],; //Código do Usuário
							aArray[1,2],; //Usuário
							aArray[1,4],; //Nome do Usuário
							iif(aArray[1,17],"Bloqueado",""),;
							fUltLog(aArray[1,1]) }) 
		 	
		 	For nY := 1 To Len(aArray[3])
		 		If SubStr(aArray[3,nY],3,1) != "X"  
		 		    
		 		    cCodMod := SubStr(aArray[3,nY],1,2)
		 		    nPos := aScan(aModulos, {|x| x[01] == Val(cCodMod) })
		 			If nPos > 0 
		 				cDescMod := aModulos[nPos,03]
		 			Else
		 				cDescMod := ""
		 			EndIf
		 			    
		 			aAdd(aMenu, { aArray[1,1], SubStr(aArray[3,nY],1,2), AllTrim(cDescMod), SubStr(aArray[3,nY],4,Len(aArray[3,nY])) })
		 		EndIf
		 	Next nY	
		 	
		EndIf
	Next nI
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fUltLog
//+-------------------------------------------
STATIC FUNCTION fUltLog(cUsrID)
	Local cRet 		:= ""
	Local aReturn 	:= {}
	
	aReturn := FWUsrUltLog(cUsrID) 
	
	cRet := dtoc(aReturn[1]) + " " + aReturn[2] 
Return(cRet)
             
***************************************************************
//+-------------------------------------------
//|Função: fGeraExc
//+-------------------------------------------
STATIC FUNCTION fGeraExc(aRelat)
	Local w, nI
	Local lFirst 	:=  .T.
	Local oExcel 	:= 	FwMsExcel():New()
	Local cChave 	:= ""
	Local aMenuLido := {}
	Local cNomeArq := "c:\temp\DADOUSER.xml"
	
	oExcel:AddworkSheet("Parametros")
	oExcel:AddTable("Parametros","Parâmetros")
	oExcel:AddColumn("Parametros","Parâmetros","Parâmetro"								, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Parametros","Parâmetros","Valor"										, EX_LEFT		, EX_GENERAL	)
	
	oExcel:AddRow("Parametros","Parâmetros"	,{ "Relatório: " 			  				, "Relatório de Usuários" })
	oExcel:AddRow("Parametros","Parâmetros"	,{ "Emissão: " 				  			, DtoC(date()) })
	oExcel:AddRow("Parametros","Parâmetros"	,{ "Hora: " 					  			, time() })
 	oExcel:AddRow("Parametros","Parâmetros"	,{ "Usuário de: " 					  	, MV_PAR01 })
  	oExcel:AddRow("Parametros","Parâmetros"	,{ "Usuário até: " 					  	, MV_PAR02 })
   oExcel:AddRow("Parametros","Parâmetros"	,{ "Abre Menu?: " 					  	, iif(MV_PAR03==1,"Sim","Não") })
   oExcel:AddRow("Parametros","Parâmetros"	,{ "Abre Menu Usuário bloqueado?: " , iif(MV_PAR04==1,"Não","Sim") })   
    
	oExcel:AddworkSheet("Resumo")
	oExcel:AddTable("Resumo","Resumo")
	oExcel:AddColumn("Resumo","Resumo","Código"			   				, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Resumo","Resumo","Usuário"			   				, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Resumo","Resumo","Nome Completo"  					, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Resumo","Resumo","Status"  							, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Resumo","Resumo","Ultimo LogIn"  					, EX_LEFT		, EX_GENERAL	)
	
	oProcess:SetRegua1( Len(aRelat) )
	
	For w := 1 to Len(aRelat)
		
		oProcess:IncRegua1("Montando Resumo...")
				
		oExcel:AddRow("Resumo","Resumo" ,	{ 		aRelat[w,01]	, ;													   
																aRelat[w,02]	, ;
																aRelat[w,03]	, ;													   												
																aRelat[w,04]	, ;																
																aRelat[w,05]	} )	
  	Next w 
  	
  	If MV_PAR03 == 1
   	    
   	oProcess:SetRegua1( Len(aMenu) )
	  	       
	  	oExcel:AddworkSheet("Geral")
		oExcel:AddTable("Geral","Geral")
		oExcel:AddColumn("Geral","Geral",'Usuário'			, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Nome Usuário'		, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Módulo'				, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Pasta'				, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Subpasta'			, EX_LEFT		, EX_GENERAL	) 
		oExcel:AddColumn("Geral","Geral",'Menu'				, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Rotina'				, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Nome Menu'			, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Permissão 1'		, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Permissão 2'		, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Permissão 3'		, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Permissão 4'		, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Permissão 5'		, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Permissão 6'		, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Permissão 7'		, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Permissão 8'		, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Permissão 9'		, EX_LEFT		, EX_GENERAL	)
		oExcel:AddColumn("Geral","Geral",'Permissão 10'		, EX_LEFT		, EX_GENERAL	)        
	  	        	
	  	For nI := 1 To Len(aMenu)
		  	
		  	If MV_PAR04 == 1 .And. !Empty(aRelat[aScan(aRelat, {|x| x[01] == aMenu[nI,01] }),04])
		  		Loop
		  	EndIf
		  		    
			If cChave != aMenu[nI,01]
				oProcess:IncRegua1("Lendo Menu do Usuário: " + aMenu[nI,01])	
			EndIF
					
			aMenuLido := fLeMenu(aMenu[nI,04])            
			
			oProcess:SetRegua2( Len(aMenuLido) )	                         
				
			For w := 1 To Len(aMenuLido)                                    
				
				oProcess:IncRegua2("Menu: " + AllTrim(aMenu[nI,04]))
							 																
				oExcel:AddRow("Geral","Geral" ,	{ 						aMenu[nI,01],;
																					aRelat[aScan(aRelat, {|x| AllTrim(x[01]) == AllTrim(aMenu[nI,01]) }),03],;
																					aMenu[nI,02] + " - " + aMenu[nI,03],;
						 															aMenuLido[w,01],;
						 															aMenuLido[w,02],;
						 															aMenuLido[w,03],;
						 															aMenuLido[w,04],;
						 															aMenu[nI,04],;
						 															aMenuLido[w,05],;
						 															aMenuLido[w,06],;
						 															aMenuLido[w,07],;
						 															aMenuLido[w,08],;
						 															aMenuLido[w,09],;
						 															aMenuLido[w,10],;
						 															aMenuLido[w,11],;
						 															aMenuLido[w,12],;
						 															aMenuLido[w,13],;
						 															aMenuLido[w,14] })			
			Next w 
			
			cChave := aMenu[nI,01]  
			
	  	Next nI     
  	EndIf
  	
	oExcel:Activate()
	
	if	File(cNomeArq)	
		fErase(cNomeArq)
	endif
	
	oExcel:GetXMLFile(cNomeArq)
	
	ShellExecute("open","excel.exe",cNomeArq,"",5)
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
	aAdd(aRegs, {cPergun, "01", "Usuário de	?", "Usuário de	?", "Usuário de	?", "mv_ch1", "C", 6	, 00, 0, "G", "", "MV_PAR01", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "USR"	})
	aAdd(aRegs, {cPergun, "02", "Usuário até?", "Usuário até?", "Usuário até?", "mv_ch2", "C", 6	, 00, 0, "G", "", "MV_PAR02", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "USR"	})
    aAdd(aRegs, {cPergun, '03', "Abre Menu  ?", "Abre Menu  ?", "Abre Menu  ?", "mv_ch3", "C", 1    , 00, 0, "C", "", "MV_PAR03", "Sim", 	"Sim", "Sim", 			"", "",	"Nao", "Nao", "Nao", "",	"",	"",  "", "", "", "", "", "", "", "", "", "","","", ""      })
	aAdd(aRegs, {cPergun, '04', "Abre Menu Usu. bloqueado?", "Abre Menu Usu. bloqueado?", "Abre Menu Usu. bloqueado?", "mv_ch4", "C", 1 , 00, 0, "C", "", "MV_PAR14", "Nao", "Nao", "Nao", 			"", "",	"Sim", "Sim", "Sim", "",	"",	"",  "", "", "", "", "", "", "", "", "", "","","", ""      })

   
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
//|Função: fLeMenu - Lê o Menu
//+-------------------------------------------
Static Function fLeMenu(cMenu)
	Local cBuffer   := ""
	Local nTam      := 0 
	Local aPerMenu 	:= {}
	Local cMenu1	:= ""
	Local lMenu1	:= .F.
	Local cMenu2  	:= ""
	Local lMenu2	:= .F.
	Local cMenu3   	:= ""
	Local lMenu3	:= .F.
	Local cFunction	:= "" 
	Local cAccess	:= ""    

	If !File(cMenu)
	   Return(aPerMenu)
	EndIf    

	FT_FUSE(cMenu)                
	FT_FGOTOP()                 
	
	While !FT_FEOF()
		cBuffer := FT_FREADLN()
		
		If lMenu1
	    	If !lMenu2 .And. '<Title lang="pt">' $ StrTran(AllTrim(cBuffer),Chr(9),"")
	   			cMenu2 := StrTran(StrTran(StrTran(AllTrim(cBuffer),Chr(9),""),'<Title lang="pt">',""),'</Title>',"")
	   			cMenu2 := StrTran(cMenu2,"&","")
	   			lMenu2 := .T.
	    	EndIf
	    EndIf
		
		If !lMenu1 .And. '<Title lang="pt">' $ StrTran(AllTrim(cBuffer),Chr(9),"") 
	   		cMenu1 := StrTran(StrTran(StrTran(AllTrim(cBuffer),Chr(9),""),'<Title lang="pt">',""),'</Title>',"")
	   		cMenu1 := StrTran(cMenu1,"&","")
	   		lMenu1 := .T.
	    EndIf
	    
	    If lMenu3 .And. Empty(cMenu3) 
	    	cMenu3 := StrTran(StrTran(StrTran(AllTrim(cBuffer),Chr(9),""),'<Title lang="pt">',""),'</Title>',"") 
	    	cMenu3 := StrTran(cMenu3,"&","")	
	    EndIf
	    
	    If StrTran(AllTrim(cBuffer),Chr(9),"") == '<MenuItem Status="Enable">' 
	    	lMenu3 := .T.
	    EndIf
	    
	    If '<Function>' $ StrTran(AllTrim(cBuffer),Chr(9),"") 
	    	cFunction := StrTran(StrTran(StrTran(AllTrim(cBuffer),Chr(9),""),'<Function>',""),'</Function>',"")
	    EndIf
	        
	    If '<Access>' $ StrTran(AllTrim(cBuffer),Chr(9),"") 
	    	cAccess := StrTran(StrTran(StrTran(AllTrim(cBuffer),Chr(9),""),'<Access>',""),'</Access>',"")
	    EndIf
	    
	    If !Empty(cAccess)
	    	//1º – (X): Pesquisa;
	 		//2º – (X): Visualiza;
			//3º – (X): Inclui;
	 		//4º – (X): Altera;
	 		//5º – (X): Exclui.
	    
	    	aAdd(aPerMenu, { cMenu1,;
	    					 cMenu2,;
	    					 cMenu3,;
	    					 cFunction,;
	    					 SubStr(cAccess,1,1),;
	    					 SubStr(cAccess,2,1),;
	    					 SubStr(cAccess,3,1),;
	    					 SubStr(cAccess,4,1),;
	    					 SubStr(cAccess,5,1),;
	    					 SubStr(cAccess,6,1),;
	    					 SubStr(cAccess,7,1),;
	    					 SubStr(cAccess,8,1),;
	    					 SubStr(cAccess,9,1),;
	    					 SubStr(cAccess,10,1) })
	    	
	    	cAccess 	:= ""
	    	cFunction 	:= ""
	    	cMenu3 		:= ""
	    	lMenu3 		:= .F.
	    EndIf
	    
	    If StrTran(AllTrim(cBuffer),Chr(9),"") == '</Menu>'
	    	If !lMenu2
		    	If lMenu1
		    		cMenu1 := ""
		    		lMenu1 := .F.
		    	EndIf 
	    	EndIf
	    	
	    	If lMenu2
	    		cMenu2 := ""
	    		lMenu2 := .F.
	    	EndIf 
	    EndIf
	
	    FT_FSKIP()
	endDo 
	FT_FUSE()  
	
Return(aPerMenu)

***************************************************************
//+-------------------------------------------
//|Função: fExpCSV 
//+------------------------------------------- 
STATIC FUNCTION fExpCSV()     
	Local cArqTxt 	:= ""    
	Local nHdl    	:= 0
	Local cEOL    	:= ""
	Local cCpoAux	:= ""
	Local cLin    := ""
	Local cCpo    := ""
	Local nTamLin := 398
	Local cChave 	:= ""
	Local nI			:= 0
	Local aMenuLido := {}    
	Local w := 0
	
	cArqTxt := "c:\temp\DADOUSER.csv"
	nHdl    := fCreate(cArqTxt)
	cEOL    := "CHR(13)+CHR(10)"
	If Empty(cEOL)
		cEOL := CHR(13)+CHR(10)
	Else
		cEOL := Trim(cEOL)
		cEOL := &cEOL
	Endif
	
	If nHdl == -1
		Return
	Endif
	
	cLin := Space(nTamLin)+cEOL // Variavel para criacao da linha do registros para gravacao
   
	cCpo := "Usuário;"
	cCpo += "Nome Usuário;"
	cCpo += "Módulo;"
	cCpo += "Pasta;"
	cCpo += "Subpasta;"
	cCpo += "Menu;"
	cCpo += "Rotina;"
	cCpo += "Nome Menu;"
	cCpo += "Permissão 1;"
	cCpo += "Permissão 2;"
	cCpo += "Permissão 3;"
	cCpo += "Permissão 4;"
	cCpo += "Permissão 5;"
	cCpo += "Permissão 6;"
	cCpo += "Permissão 7;"
	cCpo += "Permissão 8;"
	cCpo += "Permissão 9;"
	cCpo += "Permissão 10;"
	
	cLin := Stuff(cLin,01,Len(cCpo),cCpo)

	If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
		Return()
	Endif
	
	oProcess:SetRegua1( Len(aMenu) )
	
	For nI := 1 To Len(aMenu)
		  	
		If MV_PAR04 == 1 .And. !Empty(aRelat[aScan(aRelat, {|x| x[01] == aMenu[nI,01] }),04])
			Loop
		EndIf
		  		    
		If cChave != aMenu[nI,01]
			oProcess:IncRegua1("Lendo Menu do Usuário: " + aMenu[nI,01])	
		EndIF
					
		aMenuLido := fLeMenu(aMenu[nI,04])            
			
		oProcess:SetRegua2( Len(aMenuLido) )	                         
				
		For w := 1 To Len(aMenuLido)                                    
				
			oProcess:IncRegua2("Menu: " + AllTrim(aMenu[nI,04]))
			 
			cLin := Space(nTamLin)+cEOL // Variavel para criacao da linha do registros para gravacao
										 																
			cCpo := aMenu[nI,01]+";"
			cCpo += aRelat[aScan(aRelat, {|x| AllTrim(x[01]) == AllTrim(aMenu[nI,01]) }),03]+";"
			cCpo += aMenu[nI,02] + " - " + aMenu[nI,03]+";"
			cCpo += aMenuLido[w,01]+";"
			cCpo += aMenuLido[w,02]+";"
			cCpo += aMenuLido[w,03]+";"
			cCpo += aMenuLido[w,04]+";"
			cCpo += aMenu[nI,04]+";"
			cCpo += aMenuLido[w,05]+";"
			cCpo += aMenuLido[w,06]+";"
			cCpo += aMenuLido[w,07]+";"
			cCpo += aMenuLido[w,08]+";"
			cCpo += aMenuLido[w,09]+";"
			cCpo += aMenuLido[w,10]+";"
			cCpo += aMenuLido[w,11]+";"
			cCpo += aMenuLido[w,12]+";"
			cCpo += aMenuLido[w,13]+";"
			cCpo += aMenuLido[w,14]+";"			
		
			cLin := Stuff(cLin,01,Len(cCpo),cCpo)
		
			If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
				Exit
			Endif
		
		Next w 
			
		cChave := aMenu[nI,01]  
			
	Next nI
	
	fClose(nHdl)
Return()