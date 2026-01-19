#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#INCLUDE "TBICONN.CH  

#define EX_LEFT		001 
#define EX_CENTER		002
#define EX_RIGHT		003

#define EX_GENERAL 	001
#define EX_NUMBER		002
#define EX_MONETARY	003                                                                                        
#define EX_DATETIME	004 

/*
* Funcao				: AMBRTMS2 
* Autor				: DANIEL TORNISIELO
* Data				: 27/10/2016
* Descrição			: Relatório de Produtividade de Agregados
* Observacoes		: 
*/
User Function AMBRTMS2()
	Local nI := 0
	Local cPerg	:= 'AMBRTMS2'
	
	Private aArray		:= {}
	Private aParam 	:= {}
	Private cArqTxt 	:= ""
	Private dDtRel		:= date() - 1
	Private lIsBlind	:=	IsBlind() .or. Type("__LocalDriver") == "U"
	  
	aAdd(aParam, { "00" , "14140" })
	aAdd(aParam, { "00" , "14141" })
	aAdd(aParam, { "00" , "14142" })
	aAdd(aParam, { "00" , "14143" })
	aAdd(aParam, { "00" , "14144" })
	aAdd(aParam, { "00" , "14145" })
	aAdd(aParam, { "00" , "14146" })
	aAdd(aParam, { "00" , "14147" })
	aAdd(aParam, { "00" , "14148" })
	aAdd(aParam, { "00" , "14149" })				
	
	If	lIsBlind
		For nI := 1 To Len(aParam)
			Prepare Environment Empresa aParam[nI,01] Filial aParam[nI,02]
	
			SetModulo("SIGATMS","TMS")
		
			ConOut("                                       ")
			ConOut("----------- Iniciando o Job -----------")
			ConOut("                                       ")
			ConOut(DtoC(Date()))
			ConOut(Time())
			ConOut("Filial: " + aParam[nI,02])
			ConOut("AMBRTMS2 - Relatório de Receita Vs Repom Diário.")
			
			fRodaJob(aParam[nI,02])
		
			ConOut("                                       ")
			ConOut("----------- Finalizar o Job -----------")
			ConOut("                                       ")
			                                               
			Reset Environment
		Next nI
	Else
		ValidPerg(cPerg)
		If Pergunte(cPerg, .T.)
	 		Processa( { || CursorWait() , fCarga("") , CursorArrow() } , "Carregando Dados")		  
		EndIf
		
		cArqTxt := "c:\temp\RepomVSReceitaDiarioFilial"+cFilAnt+".xls"
		
		If Len(aArray) > 0
			Processa( { || CursorWait() , fGeraExc("") , CursorArrow() } , "Montando Excel")
		Else
			Alert('Nenhum registro encontrado com os parâmetros informados.')	
		EndIf
	EndIf
	
Return() 

***************************************************************
//+-------------------------------------------
//|Função: fRoda
//+-------------------------------------------
STATIC FUNCTION fRodaJob(cFilJob)
	Local cAssunto	:=	""
	Local cPara		:=	""
	Local	cCC      :=	""
	
	Private cMyPath 	:= ""
  
	fCarga(cFilJob)
	
	If Len(aArray) > 0
		cMyPath := GetSrvProfString("StartPath","")+"\mailspool\"
		cArqTxt := cMyPath+"RepomVSReceitaDiarioFilial"+cFilJob+".xls"
		
		fGeraExc(cFilJob)
		
		//Envia o E-mail
		cQuery	:=	" Select * "
		cQuery	+=	" From " + RetSqlName("ZEE")
		cQuery	+=	" Where ZEE_ROTINA = 'AMBRTMS2' AND D_E_L_E_T_= ' ' AND ZEE_MSBLQL = '2' "
			
		TcQuery ChangeQuery(cQuery) New Alias "EMAIL"
			
		Do while EMAIL->(!Eof())
		   
			cAssunto	:=	Alltrim(EMAIL->ZEE_ASSUNT) + " - FILIAL: " + cFilJob  
			cPara		:=	Alltrim(EMAIL->ZEE_PARA) 
			cCC		:=	Alltrim(EMAIL->ZEE_COPIA)
				
			if	!Empty(cPara) .or. !Empty(cCC)
				U_fEnvMail(cPara,cCC,cAssunto,fGeraHtml(),cArqTxt)
			endif         
				
			EMAIL->(dbskip())
		enddo
		EMAIL->(dbclosearea())
	Else
		Conout("Nenhum registro encontrado.")
		Return()
	EndIf
   
RETURN() 
      
***************************************************************
//+-------------------------------------------
//|Função: fCarga - Monsta os Dados
//+-------------------------------------------
STATIC FUNCTION fCarga(cFilJob)
	Local cAlias   		:= GetNextAlias()
	Local cFilial  		:= ""
	Local cViagem  		:= ""
	Local cFilVia  		:= ""
	Local cFilDoc  		:= ""
	Local cDoc	   		:= ""
	Local cSerie   		:= ""                  
	Local nPedRec  		:= 0
	Local nValFre  		:= 0
	Local nValTot  		:= 0     
	Local cOri     		:= ""
	Local cDes   		:= ""    
	Local cFiltro  		:= "" 
	Local nReg     		:= 0
	Local aUuario  		:= {}
	Local cUsuario 		:= "" 
	Local cStMen   		:= ""
				
	aArray := {}       
	
	If !lIsBlind
		cFiltro := " DTR.D_E_L_E_T_ <> '*' AND DTR.DTR_PRCTRA <> '' AND "
	  	cFiltro += " DTR.DTR_FILORI >= '" + MV_PAR01 + "' AND DTR.DTR_FILORI <= '" + MV_PAR02 + "' AND " 
	  	cFiltro += " DTR.DTR_VIAGEM >= '" + MV_PAR03 + "' AND DTR.DTR_VIAGEM <= '" + MV_PAR04 + "' AND "
	  	cFiltro += " DA4.DA4_TIPMOT >= '" + MV_PAR05 + "' AND DA4.DA4_TIPMOT <= '" + MV_PAR06 + "' AND "
	  	cFiltro += " DTQ.DTQ_DATGER >= '" + DtoS(MV_PAR07) + "' AND DTQ.DTQ_DATGER <= '" + DtoS(MV_PAR08) + "'     "
	Else
		cFiltro := " DTR.D_E_L_E_T_ <> '*' AND DTR.DTR_PRCTRA <> '' AND "
	  	cFiltro += " DTQ.DTQ_DATGER >= '" + DtoS(dDtRel) + "' AND DTQ.DTQ_DATGER <= '" + DtoS(dDtRel) + "' AND " 
	  	cFiltro += " DTR.DTR_FILORI >= '" + cFilJob + "' AND DTR.DTR_FILORI <= '" + cFilJob + "' " 
	EndIf	  		
		
	cFiltro := '%'+cFiltro+'%'
		          
	BeginSQL Alias cAlias
		SELECT 
			DTR_FILORI,
			DTQ_DATGER,
			DA4_TIPMOT,
			DTR_VIAGEM,
			DTR_PRCTRA,
			DTR_VALFTA,
			DTR_VALFRE,
			DTR_VALPDG,
			DTR_PERADI,
			DTQ_CODOBS,
			DTR_ZZUSRF,
			DTY_STATUS			
		FROM 
			%TABLE:DTR% DTR
			INNER JOIN %TABLE:DTQ% DTQ ON DTQ.%NOTDEL% AND DTR.DTR_FILORI = DTQ.DTQ_FILORI AND DTR.DTR_VIAGEM = DTQ.DTQ_VIAGEM 
			INNER JOIN %TABLE:DUP% DUP ON DUP.%NOTDEL% AND DTR.DTR_FILORI = DUP.DUP_FILORI AND DTR.DTR_VIAGEM = DUP.DUP_VIAGEM 
			INNER JOIN %TABLE:DA4% DA4 ON DA4.%NOTDEL% AND DUP.DUP_CODMOT = DA4.DA4_COD AND DTR.DTR_FILIAL = DA4.DA4_FILIAL
			INNER JOIN %TABLE:DTY% DTY ON DTY.%NOTDEL% AND DTR.DTR_FILORI = DTY.DTY_FILIAL AND DTR.DTR_PRCTRA = DTY.DTY_PRCTRA
		WHERE
	  		%Exp:cFiltro% 
	EndSQL
	
	(cAlias)->(DbGoTop())
	
	If !lIsBlind
		Count To nCount
		(cAlias)->(DbGoTop())

		ProcRegua(nCount)
	EndIf
	
	While (cAlias)->(!Eof())
		If !lIsBlind
			IncProc('Acumulando Dados...')
	   EndIf
	   
	   cFilVia := (cAlias)->DTR_FILORI
	   cViagem := (cAlias)->DTR_VIAGEM
	   cFilDoc := U_AMBNumFt(cFilVia,cViagem,"DT6_FILDOC")
	   cDoc	  := U_AMBNumFt(cFilVia,cViagem,"DT6_DOC")
	   cSerie  := U_AMBNumFt(cFilVia,cViagem,"DT6_SERIE") 
	   
	   PswOrder(1)
		nReg   := PSWSeek((cAlias)->DTR_ZZUSRF)
		aUuario := PswRet(1)
		If Len(aUuario) > 0
			cUsuario := Alltrim(aUuario[1][4])
		Else
			cUsuario := AllTrim(UsrRetName((cAlias)->DTR_ZZUSRF))
		EndIf
		
		If !Empty(cDoc)
			cOri  := AllTrim(Posicione("DUY",1,xFilial("DUY")+U_AMBNumFt(cFilVia,cViagem,"DT6_CDRORI"),"DUY_DESCRI"))
			cDes	:= AllTrim(Posicione("DUY",1,xFilial("DUY")+U_AMBNumFt(cFilVia,cViagem,"DT6_CDRDES"),"DUY_DESCRI"))
			nPedRec := U_EDIComp(cFilDoc,cDoc,cSerie,{'04','05','08','11','31','34','56'},.F.)                
			nValFre := U_AMBNumFt(cFilVia,cViagem,"DT6_VALFRE")
			nValTot := U_AMBNumFt(cFilVia,cViagem,"DT6_VALTOT")             
		Else
			cOri    := ""
			cDes	  := "" 
			nPedRec := 0                
			nValFre := 0
			nValTot := 0
		EndIf              
		
		If (cAlias)->DTY_STATUS == "1"
			cStMen := "Em Aberto"
		ElseIf (cAlias)->DTY_STATUS == "2"
			cStMen := "Quitado"
		ElseIf (cAlias)->DTY_STATUS == "3"
			cStMen := "Autorizado"
		Else
			cStMen := ""
		EndIf	    
		
		aAdd(aArray , { 	cFilVia,;								
							DtoC(StoD((cAlias)->DTQ_DATGER)),;
							iif((cAlias)->DA4_TIPMOT=='1','Próprio',iif((cAlias)->DA4_TIPMOT=='2','Terceiro','Agregado')),;
							cViagem,;
							(cAlias)->DTR_PRCTRA,; //Contrato
							cOri,;
							cDes,;
							(cAlias)->DTR_VALFRE,; //Valor do Contrato
							(cAlias)->DTR_VALPDG,; //Valor do Pedágio
							(cAlias)->DTR_VALFRE * ((cAlias)->DTR_PERADI/100),; //Valor Adiantamento
							(cAlias)->DTR_VALFRE - ((cAlias)->DTR_VALFRE * ((cAlias)->DTR_PERADI/100)),; //Saldo
							AllTrim(cDoc) + "/" + AllTrim(cSerie),; 
							nPedRec,; //Pedágio Recebido
							nValFre - nPedRec,; //Frete Sem Pedágio
							nValTot,; //Valor Total
							cUsuario,;
							AllTrim(MSMM((cAlias)->DTQ_CODOBS,80)),;
							cStMen })
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())                                                                               
RETURN()
                                                                     
***************************************************************
//+-------------------------------------------
//|Função: fGeraHtml - Gera HTML no pardrão Ambipar
//+------------------------------------------- 
Static Function fGeraHtml()
	Local cHtml		:= ""
	Local w			:= 0

	&& Cabeçalho
	cHtml	:=	'<html>' 																																		 
	cHtml	+=	'<title>.:: Totvs Protheus 11 - Relatório ::.</title>' 																	 
	cHtml	+=	'<style>' 																																		 
	cHtml	+=	'.TarjaTopoCor {' 																															 
	cHtml	+=	'	text-decoration: none;height: 6px; background-color: #6699CC' 																 
	cHtml	+=	'}' 																																				 
	cHtml	+=	'.texto-layer {' 																																 
	cHtml	+=	'	font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 9px; color: #000000; text-decoration: none' 	 
	cHtml	+=	'}' 																																				 
	cHtml	+=	'.titulo {' 																																	 
	cHtml	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 16px; color: #FFFFFF; text-decoration: none; font-weight: bold;' 						 
	cHtml	+=	'}' 																																				 
	cHtml	+=	'.texto {' 																																		 
	cHtml	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 12px; color: #333333; text-decoration: none; font-weight: normal;' 					 
	cHtml	+=	'}' 																																				 
	cHtml	+=	'</style>' 																																		 
	cHtml	+=	'<head>' 																																		 
	cHtml	+=	'  <title>Relatório</title>' 																									 
	cHtml	+=	'  <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">' 												 
	cHtml	+=	'</head>' 																																		 
	cHtml	+=	'<body>' 																																		 
	cHtml	+=	'<table border="0" cellpadding="0" cellspacing="0" width="100%">' 															 
	cHtml	+=	'  <tbody>' 																																	 
	cHtml	+=	'    <tr>' 																																		 
	cHtml	+=	'      <td>'																																	 
	cHtml	+=	'      <img style="width: 151px; height: 38px;" src="http://www.grupoambipar.com.br/images/logo-ambipar.png" border="0"></td>'					 
	cHtml	+=	'      </td>'																																	 
	cHtml	+=	'    </tr>' 																																	 
	cHtml	+=	'  </tbody>' 																																	 
	cHtml	+=	'</table>' 																																		 
	cHtml	+=	'<table width="100%" border="0" cellpadding="0" cellspacing="0" height="10">' 											 
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td height="1" class="TarjaTopoCor" colspan="3">' 																			 
	cHtml	+=	'  </tr>' 																																		 
	cHtml	+=	'</table>' 																																		 
    
  	cHtml	+=	'<br>' 																																			 
	cHtml	+=	'<table width="100%" border="0" align="center" cellpadding="0" cellspacing="3">' 										     
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td class="titulo" align="center"><font size="5" color="#000000">RELATÓRIO DE RECEITA vs REPOM - ' + DtoC(dDtRel) + '</font></td>'									 
	cHtml	+=	'  </tr>' 																																		  
 	cHtml	+=	'</table>' 
   	    
	&& Rodapé
	cHtml	+=	'<br>'
	cHtml	+=	'<table width="100%" border="1" align="center" cellpadding="0" cellspacing="0" bordercolor="#E5E5E5" bgcolor="#F7F7F7" >' 	 
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td width="100%" bordercolor="#FFFFFF"><div align="right" class="texto-layer">WorkFlow @ Grupo Ambipar</div></td>' 	 
	cHtml	+=	'  </tr>' 																																		 
	cHtml	+=	'</table>' 																																		 
	cHtml	+=	'</body>' 																																		 
	cHtml	+=	'</html>' 		
Return(cHtml)

***************************************************************
//+-------------------------------------------
//|Função: fGeraExc
//+-------------------------------------------
STATIC FUNCTION fGeraExc(cFilJob)
	Local w
	Local oExcel 	:= 	FwMsExcel():New()          
	
	oExcel:AddworkSheet("Parametros")
	oExcel:AddTable("Parametros","Parâmetros")
	oExcel:AddColumn("Parametros","Parâmetros","Parâmetro"						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Parametros","Parâmetros","Valor"								, EX_LEFT		, EX_GENERAL	)
	
	oExcel:AddRow("Parametros","Parâmetros",{ "Relatório: " 			  			, "AMBRTMS2" })
	oExcel:AddRow("Parametros","Parâmetros",{ "Emissão: " 				  		, DtoC(date()) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Hora: " 					  		, time() })
	         
	If	!lIsBlind
		oExcel:AddRow("Parametros","Parâmetros",{ "Filial de: " 			   		, AllTrim(MV_PAR01) })
		oExcel:AddRow("Parametros","Parâmetros",{ "Filial até: " 			   	, AllTrim(MV_PAR02) })
		oExcel:AddRow("Parametros","Parâmetros",{ "Viagem de: " 			   		, AllTrim(MV_PAR03) })
		oExcel:AddRow("Parametros","Parâmetros",{ "Viagem até: " 			   	, AllTrim(MV_PAR04) })
		oExcel:AddRow("Parametros","Parâmetros",{ "Frota de: " 				   	, AllTrim(MV_PAR05) })
		oExcel:AddRow("Parametros","Parâmetros",{ "Frota até: " 					   , AllTrim(MV_PAR06) })
	 	oExcel:AddRow("Parametros","Parâmetros",{ "Data de: " 			   		, DtoC(MV_PAR07) 	  })
		oExcel:AddRow("Parametros","Parâmetros",{ "Data até: " 			   		, DtoC(MV_PAR08) 	  })
   Else
   	oExcel:AddRow("Parametros","Parâmetros",{ "Filial de: " 			   		, AllTrim(cFilJob) })
		oExcel:AddRow("Parametros","Parâmetros",{ "Filial até: " 			   	, AllTrim(cFilJob) })
	 	oExcel:AddRow("Parametros","Parâmetros",{ "Data de: " 			   		, DtoC(dDtRel) 	  })
		oExcel:AddRow("Parametros","Parâmetros",{ "Data até: " 			   		, DtoC(dDtRel) 	  })
   EndIf
     
	oExcel:AddworkSheet("Relatório")
	oExcel:AddTable("Relatório","Relatório")
	oExcel:AddColumn("Relatório","Relatório","Filial Origem"			   		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Data"  	   						, EX_LEFT		, EX_GENERAL	)  
	oExcel:AddColumn("Relatório","Relatório","Frota"  								, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Viagem"  	   					, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Contrato"   						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Origem"  	  						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Destino"  	  						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Valor do Contrato"  				, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório","Valor do Pedágio"   				, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório","Valor do Adiantamento" 			, EX_RIGHT		, EX_NUMBER		)                           
	oExcel:AddColumn("Relatório","Relatório","Saldo" 		 	   				, EX_RIGHT		, EX_NUMBER		)                                                             
	oExcel:AddColumn("Relatório","Relatório","Numero Doc."			   		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Pedágio Recebido" 				, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório","Frete sem Pedágio" 				, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório","Valor Total" 						, EX_RIGHT		, EX_NUMBER		) 
	oExcel:AddColumn("Relatório","Relatório","Usuário Inclusão" 				, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Observação" 						, EX_LEFT		, EX_GENERAL	)   
   oExcel:AddColumn("Relatório","Relatório","Status Contrato" 					, EX_LEFT		, EX_GENERAL	) 
   
   If	!lIsBlind                                      
		ProcRegua(Len(aArray))
	EndIf
	
	For w := 1 to Len(aArray)
		If	!lIsBlind
			IncProc("Montando Excel...")
		EndIf
				
		oExcel:AddRow("Relatório","Relatório" ,	{	aArray[w,01],;
																	aArray[w,02],;
																	aArray[w,03],;													   												
																	aArray[w,04],;																
																	aArray[w,05],;													   
																	aArray[w,06],;
																	aArray[w,07],;
																	aArray[w,08],;
																	aArray[w,09],;
																	aArray[w,10],;
																	aArray[w,11],;
																	aArray[w,12],;
																	aArray[w,13],;
																	aArray[w,14],;
																	aArray[w,15],;
																	aArray[w,16],;
																	aArray[w,17],;
																	aArray[w,18]})	
  	Next w

	oExcel:Activate()
	
	if File(cArqTxt)	
		fErase(cArqTxt)
	endif
	
	oExcel:GetXMLFile(cArqTxt)
	
	If	!lIsBlind 
		ShellExecute("open","excel.exe",cArqTxt,"",5)
	EndIf
RETURN()     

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
	aAdd(aRegs, {cPerg, "01", "Filial de		?", "Filial de 	  	?", "Filial de    	?", "mv_ch1", "C", TamSX3("DTR_FILIAL")[1], 00, 0, "G", "", "MV_PAR01", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SM0"	})
	aAdd(aRegs, {cPerg, "02", "Filial ate		?", "Filial ate 	  	?", "Filial ate   	?", "mv_ch2", "C", TamSX3("DTR_FILIAL")[1], 00, 0, "G", "", "MV_PAR02", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SM0"	})
	aAdd(aRegs, {cPerg, "03", "Viagem de		?", "Viagem até   	?", "Viagem até   	?", "mv_ch3", "C", TamSX3("DTR_VIAGEM")[1], 00, 0, "G", "", "MV_PAR03", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "DTQ"	})
 	aAdd(aRegs, {cPerg, "04", "Viagem ate		?", "Viagem até 	  	?", "Viagem até    	?", "mv_ch4", "C", TamSX3("DTR_VIAGEM")[1], 00, 0, "G", "", "MV_PAR04", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "DTQ"	})
  	aAdd(aRegs, {cPerg, "05", "Frota de			?", "Frota de   		?", "Frota de   		?", "mv_ch5", "C", TamSX3("DA4_TIPMOT")[1], 00, 0, "G", "", "MV_PAR05", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""	})
	aAdd(aRegs, {cPerg, "06", "Frota ate		?", "Frota até  		?", "Frota até			?", "mv_ch6", "C", TamSX3("DA4_TIPMOT")[1], 00, 0, "G", "", "MV_PAR06", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""	})
	aAdd(aRegs, {cPerg, "07", "Data de			?", "Data de			?", "Data de			?", "mv_ch7", "D", 08							, 00, 0, "G", "", "MV_PAR07", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""		})
	aAdd(aRegs, {cPerg, "08", "Data ate			?", "Data de	  		?", "Data de			?", "mv_ch8", "D", 08							, 00, 0, "G", "", "MV_PAR08", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""		})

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

***************************************************************
//+-------------------------------------------
//|Função: fValDesp - Retorna o valor da Despesa
//+-------------------------------------------
Static Function fValDesp(cFil,cVia,cDesp)
	Local nRet := 0
	Local cAliasDES := GetNextAlias()
	
	BeginSQL Alias cAliasDES
		SELECT 
			DG_TOTAL
		FROM 
			%TABLE:SDG% SDG
		WHERE
	  		SDG.%NOTDEL% AND
	  		SDG.DG_FILORI = %EXP:cFil% AND
	  		SDG.DG_VIAGEM = %EXP:cVia% AND
	  		SDG.DG_CODDES = %EXP:cDesp% 
	EndSQL
	
	(cAliasDES)->(DbGoTop())
	While (cAliasDES)->(!Eof())
	
		nRet += (cAliasDES)->DG_TOTAL
							
		(cAliasDES)->(dbSkip())
	EndDo
	(cAliasDES)->(dbCloseArea())
Return(nRet)