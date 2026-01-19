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
* Funcao				: AMBRTMS5 
* Autor				: Wanderson Torrezan
* Data				: 25/01/2018
* DescriÃ§Ã£o			: Relatório de CT-e Excluída com Chave Gerada e Sem Envio 
* Observacoes		: 
*/
User Function AMBRTMS5()
//	Local nI := 0
//	Local cPerg	:= 'AMBRTMS5'
	
	Private aArray		:= {}

	Private cArqTxt 	:= ""
//	Private dDtRel		:= date() - 1
	Private lIsBlind	:=	IsBlind() .or. Type("__LocalDriver") == "U"
	  
			
	
/*	If	lIsBlind
		For nI := 1 To Len(aParam)
			Prepare Environment Empresa aParam[nI,01] Filial aParam[nI,02]
	
			SetModulo("SIGATMS","TMS")
		
			ConOut("                                       ")
			ConOut("----------- Iniciando o Job -----------")
			ConOut("                                       ")
			ConOut(DtoC(Date()))
			ConOut(Time())
			ConOut("AMBRTMS5 - Relatório de CT-e Excluída com Chave Gerada e Sem Envio.")
			
			fRodaJob(aParam[nI,02])
		
			ConOut("                                       ")
			ConOut("----------- Finalizar o Job -----------")
			ConOut("                                       ")
			                                               
			Reset Environment
		Next nI
	Else */
		//ValidPerg(cPerg)
		//If Pergunte(cPerg, .T.)
	 		Processa( { || CursorWait() , fCarga() , CursorArrow() } , "Carregando Dados")		  
		//EndIf
		
		cArqTxt := "c:\temp\CTeExcluidaComChaveGeradaSemEnvio.xls"
		
		If Len(aArray) > 0
			Processa( { || CursorWait() , fGeraExc("") , CursorArrow() } , "Montando Excel")
		Else
			Alert('Nenhum registro encontrado.')	
		EndIf
	//EndIf
	
Return() 

***************************************************************
//+-------------------------------------------
//|Função: fRoda
//+-------------------------------------------
/*STATIC FUNCTION fRodaJob(cFilJob)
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
   
RETURN() */
      
***************************************************************
//+-------------------------------------------
//|Função: fCarga - Monsta os Dados
//+-------------------------------------------
STATIC FUNCTION fCarga()
	Local cAlias   		:= GetNextAlias()
	Local cFilial  		:= ""
//	Local cViagem  		:= ""
//	Local cFilVia  		:= ""
//	Local cFilDoc  		:= ""
//	Local cDoc	   		:= ""
//	Local cSerie   		:= ""                  
//	Local nPedRec  		:= 0
//	Local nValFre  		:= 0
//	Local nValTot  		:= 0     
//	Local cOri     		:= ""
//	Local cDes   		:= ""    
	Local cFiltro  		:= "" 
	Local nReg     		:= 0
	Local aUuario  		:= {}
	Local cUsuario 		:= "" 
//	Local cStMen   		:= ""
				
	aArray := {}       
	
	cFiltro := " DT6.D_E_L_E_T_ = '*' AND DT6_RETCTE LIKE '003 - O CT%' AND "
	cFiltro += " DT6_CHVCTE <> '' AND DT6_FILIAL = '14' " 
	cFiltro := '%'+cFiltro+'%'		 

	
/*	If !lIsBlind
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
*/		          
	BeginSQL Alias cAlias

		SELECT 
			DT6_FILDOC, 
			DT6_DOC, 
			DT6_SERIE, 
			DT6_DATEMI, 
			DT6_HOREMI, 
			DT6_CLIDEV, 
			DT6_LOJDEV, 
			A1_NOME,
			DT6_CHVCTE, 
			DT6_RETCTE, 
			DT6_DOCTMS, 
			DT6_LOTNFC, 
			DT6_USRGER, 
			F3_CODRSEF,
			F3_DESCRET
		FROM 
			%TABLE:DT6% DT6
			LEFT JOIN %TABLE:SA1% AS SA1 ON SA1.%NOTDEL% AND DT6.DT6_FILIAL = SA1.A1_FILIAL AND DT6.DT6_CLIDEV = SA1.A1_COD AND DT6.DT6_LOJDEV = SA1.A1_LOJA
			LEFT JOIN %TABLE:SF3% AS SF3 ON SF3.%NOTDEL% AND DT6.DT6_FILDOC = SF3.F3_FILIAL AND DT6.DT6_DOC = SF3.F3_NFISCAL AND DT6.DT6_SERIE = SF3.F3_SERIE
		
		WHERE 
			%Exp:cFiltro% 

/*		SELECT 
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
	  	*/ 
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
	   
	   //cFilVia := (cAlias)->DTR_FILORI
	   //cViagem := (cAlias)->DTR_VIAGEM
	   //cFilDoc := U_AMBNumFt(cFilVia,cViagem,"DT6_FILDOC")
	   //cDoc	  := U_AMBNumFt(cFilVia,cViagem,"DT6_DOC")
	   //cSerie  := U_AMBNumFt(cFilVia,cViagem,"DT6_SERIE") 
	   
	    PswOrder(1)
		nReg   := PSWSeek((cAlias)->DT6_USRGER)
		aUuario := PswRet(1)
		If Len(aUuario) > 0
			cUsuario := Alltrim(aUuario[1][4])
		Else
			cUsuario := AllTrim(UsrRetName((cAlias)->DT6_USRGER))
		EndIf
		
		/*If !Empty(cDoc)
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
		*/	    
		
		aAdd(aArray , { 	(cAlias)->DT6_FILDOC,;
							fDescDoc((cAlias)->DT6_DOCTMS),;
							(cAlias)->DT6_DOC,;	
							(cAlias)->DT6_SERIE,;			
							DtoC(StoD((cAlias)->DT6_DATEMI)),;
							(cAlias)->DT6_HOREMI,;
							(cAlias)->DT6_CLIDEV,;
							(cAlias)->DT6_LOJDEV,;
							(cAlias)->A1_NOME,;
							(cAlias)->DT6_CHVCTE,;
							ALLTRIM((cAlias)->DT6_RETCTE),;
							(cAlias)->DT6_LOTNFC,;
							ALLTRIM(cUsuario),;
							ALLTRIM((cAlias)->F3_CODRSEF),;
							ALLTRIM((cAlias)->F3_DESCRET) })
							
							
							/*iif((cAlias)->DA4_TIPMOT=='1','PrÃ³prio',iif((cAlias)->DA4_TIPMOT=='2','Terceiro','Agregado')),;
							cViagem,;
							(cAlias)->DTR_PRCTRA,; //Contrato
							cOri,;
							cDes,;
							(cAlias)->DTR_VALFRE,; //Valor do Contrato
							(cAlias)->DTR_VALPDG,; //Valor do PedÃ¡gio
							(cAlias)->DTR_VALFRE * ((cAlias)->DTR_PERADI/100),; //Valor Adiantamento
							(cAlias)->DTR_VALFRE - ((cAlias)->DTR_VALFRE * ((cAlias)->DTR_PERADI/100)),; //Saldo
							AllTrim(cDoc) + "/" + AllTrim(cSerie),; 
							nPedRec,; //PedÃ¡gio Recebido
							nValFre - nPedRec,; //Frete Sem PedÃ¡gio
							nValTot,; //Valor Total
							cUsuario,;
							AllTrim(MSMM((cAlias)->DTQ_CODOBS,80)),;
							cStMen })*/
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())                                                                               
RETURN()
                                                                     
***************************************************************
//+-------------------------------------------
//|Função: fGeraHtml - Gera HTML no pardrão Ambipar
//+------------------------------------------- 
/*Static Function fGeraHtml()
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
	cHtml	+=	'    <td class="titulo" align="center"><font size="5" color="#000000">Relatório de CT-e Excluída com Chave Gerada e Sem Envio - ' + DtoC(dDtRel) + '</font></td>'									 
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
Return(cHtml)*/

***************************************************************
//+-------------------------------------------
//|Função: fGeraExc
//+-------------------------------------------
STATIC FUNCTION fGeraExc(cFilJob)
	Local w
	Local oExcel 	:= 	FwMsExcel():New()          
	
	oExcel:AddworkSheet("Parametros")
	oExcel:AddTable("Parametros","Parâmetros")
	oExcel:AddColumn("Parametros","Parâmetros","Parmetro"						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Parametros","Parâmetros","Valor"								, EX_LEFT		, EX_GENERAL	)
	
	oExcel:AddRow("Parametros","Parâmetros",{ "Relatório: " 			  			, "AMBRTMS5" })
	oExcel:AddRow("Parametros","Parâmetros",{ "Descrição: " 			  			, "Relatório de CT-e Excluída com Chave Gerada e Sem Envio" })
	oExcel:AddRow("Parametros","Parâmetros",{ "Emissão: " 				  		, DtoC(date()) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Hora: " 					  		, time() })
	         
	If	!lIsBlind
		//oExcel:AddRow("Parametros","ParÃ¢metros",{ "Filial de: " 			   		, AllTrim(MV_PAR01) })
		//oExcel:AddRow("Parametros","ParÃ¢metros",{ "Filial atÃ©: " 			   	, AllTrim(MV_PAR02) })
		//oExcel:AddRow("Parametros","ParÃ¢metros",{ "Viagem de: " 			   		, AllTrim(MV_PAR03) })
		//oExcel:AddRow("Parametros","ParÃ¢metros",{ "Viagem atÃ©: " 			   	, AllTrim(MV_PAR04) })
		//oExcel:AddRow("Parametros","ParÃ¢metros",{ "Frota de: " 				   	, AllTrim(MV_PAR05) })
		//oExcel:AddRow("Parametros","ParÃ¢metros",{ "Frota atÃ©: " 					   , AllTrim(MV_PAR06) })
	 	//oExcel:AddRow("Parametros","ParÃ¢metros",{ "Data de: " 			   		, DtoC(MV_PAR07) 	  })
		//oExcel:AddRow("Parametros","ParÃ¢metros",{ "Data atÃ©: " 			   		, DtoC(MV_PAR08) 	  })
   Else
   		//oExcel:AddRow("Parametros","ParÃ¢metros",{ "Filial de: " 			   		, AllTrim(cFilJob) })
		//oExcel:AddRow("Parametros","ParÃ¢metros",{ "Filial atÃ©: " 			   	, AllTrim(cFilJob) })
	 	//oExcel:AddRow("Parametros","ParÃ¢metros",{ "Data de: " 			   		, DtoC(dDtRel) 	  })
		//oExcel:AddRow("Parametros","ParÃ¢metros",{ "Data atÃ©: " 			   		, DtoC(dDtRel) 	  })
   EndIf
     
	oExcel:AddworkSheet("Relatório")
	oExcel:AddTable("Relatório","Relatório")
	oExcel:AddColumn("Relatório","Relatório","Filial Doc"			   		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Tipo Doc" 		 	   				, EX_LEFT		, EX_GENERAL		)                                                             
	oExcel:AddColumn("Relatório","Relatório","Documento"  	   						, EX_LEFT		, EX_GENERAL	)  
	oExcel:AddColumn("Relatório","Relatório","Série"  								, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Emissão"  	   					, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Hora"   						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Código"  	  						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Loja"  	  						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Cliente Devedor"  				, EX_LEFT		, EX_GENERAL		)
	oExcel:AddColumn("Relatório","Relatório","Chave"   				, EX_LEFT		, EX_GENERAL		)
	oExcel:AddColumn("Relatório","Relatório","Retorno" 			, EX_GENERAL		, EX_GENERAL		)                           
	oExcel:AddColumn("Relatório","Relatório","Lote"			   		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Usuário Gerador" 				, EX_LEFT		, EX_GENERAL		)
	oExcel:AddColumn("Relatório","Relatório","Cód.Ret.SEFAZ" 				, EX_LEFT		, EX_GENERAL		)
	oExcel:AddColumn("Relatório","Relatório","Descr. Retorno" 				, EX_LEFT		, EX_GENERAL		)
	
   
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
													aArray[w,15]})	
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
/*Static Function ValidPerg(cPerg)
	Local nTamSX1   := 	Len(SX1->X1_GRUPO)
	Local cPerg	    := 	PADR(cPerg,nTamSX1)
	Local aRegs		:= 	{}
	Local nI		:= 0
	Local nJ		:= 0
	
	//           Grupo  /Ordem/Pergunta                                             /Variavel/Tipo/Tamanho                  /Decimal/Presel/GSC/Valid/Var01/Def01 	/Cnt01/Var02/Def02      	/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	aAdd(aRegs, {cPerg, "01", "Filial de		?", "Filial de 	  	?", "Filial de    	?", "mv_ch1", "C", TamSX3("DTR_FILIAL")[1], 00, 0, "G", "", "MV_PAR01", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SM0"	})
	aAdd(aRegs, {cPerg, "02", "Filial ate		?", "Filial ate 	  	?", "Filial ate   	?", "mv_ch2", "C", TamSX3("DTR_FILIAL")[1], 00, 0, "G", "", "MV_PAR02", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SM0"	})
	aAdd(aRegs, {cPerg, "03", "Viagem de		?", "Viagem atÃ©   	?", "Viagem atÃ©   	?", "mv_ch3", "C", TamSX3("DTR_VIAGEM")[1], 00, 0, "G", "", "MV_PAR03", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "DTQ"	})
 	aAdd(aRegs, {cPerg, "04", "Viagem ate		?", "Viagem atÃ© 	  	?", "Viagem atÃ©    	?", "mv_ch4", "C", TamSX3("DTR_VIAGEM")[1], 00, 0, "G", "", "MV_PAR04", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "DTQ"	})
  	aAdd(aRegs, {cPerg, "05", "Frota de			?", "Frota de   		?", "Frota de   		?", "mv_ch5", "C", TamSX3("DA4_TIPMOT")[1], 00, 0, "G", "", "MV_PAR05", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""	})
	aAdd(aRegs, {cPerg, "06", "Frota ate		?", "Frota atÃ©  		?", "Frota atÃ©			?", "mv_ch6", "C", TamSX3("DA4_TIPMOT")[1], 00, 0, "G", "", "MV_PAR06", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""	})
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
*/
***************************************************************
//+-------------------------------------------
//|Função: fValDesp - Retorna o valor da Despesa
//+-------------------------------------------
/*Static Function fValDesp(cFil,cVia,cDesp)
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
Return(nRet)*/

***************************************************************
//+-------------------------------------------
//|Função: fDescDoc - Retorna a descrição do tipo de documento
//+-------------------------------------------
Static Function fDescDoc(cTipDoc)
	Local cRet := ""
	
	Do Case
	Case (cTipDoc == '1')
		cRet := 'Ordem de Coleta'
	Case (cTipDoc == '2')
		cRet := 'CTRC'
	Case (cTipDoc == '3')
		cRet := 'AWB'
	Case (cTipDoc == '4')
		cRet := 'Docto.Bx.Estoque'
	Case (cTipDoc == '5')
		cRet := 'Nota Fiscal'
	Case (cTipDoc == '6')
		cRet := 'CTRC Devolução'
	Case (cTipDoc == '7')
		cRet := 'CTRC Reentrega'
	Case (cTipDoc == '8')
		cRet := 'CTRC Complemento'
	Case (cTipDoc == '9')
		cRet := 'CTRC Retorno'
	Case (cTipDoc == 'A')
		cRet := 'CTRC Cortesia'
	Case (cTipDoc == 'B')
		cRet := 'Romaneio'
	Case (cTipDoc == 'C')
		cRet := 'Estadia'
	Case (cTipDoc == 'D')
		cRet := 'NF Reentrega'
	Case (cTipDoc == 'E')
		cRet := 'CTRC Armazenagem'
	Case (cTipDoc == 'F')
		cRet := 'NF Armazenagem'
	Case (cTipDoc == 'G')
		cRet := 'NF Complemento'
	Case (cTipDoc == 'H')
		cRet := 'Doc Apoio 3'
	Case (cTipDoc == 'I')
		cRet := 'Doc Apoio 4'
	Case (cTipDoc == 'J')
		cRet := 'CRT'
	Case (cTipDoc == 'K')
		cRet := 'Carregto em Partes'
	Case (cTipDoc == 'L')
		cRet := 'CRT Complemento'
	Case (cTipDoc == 'M')
		cRet := 'CTRC Anulação'
	Case (cTipDoc == 'N')
		cRet := 'Doc Apoio 5'
	Case (cTipDoc == 'O')
		cRet := 'Doc Apoio 6'
	Case (cTipDoc == 'P')
		cRet := 'CTRC Substituição'
	OtherWise
		cRet := cTipDoc
	EndCase

Return(cRet)