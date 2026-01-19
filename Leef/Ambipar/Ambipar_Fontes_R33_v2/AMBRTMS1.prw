#INCLUDE "PROTHEUS.CH"
#include 'topconn.ch'
 
#define EX_LEFT		001                                                                      
#define EX_CENTER		002
#define EX_RIGHT		003

#define EX_GENERAL 	001
#define EX_NUMBER		002
#define EX_MONETARY	003                                                                                        
#define EX_DATETIME	004 

/*
* Funcao				: AMBRTMS1 
* Autor				: DANIEL TORNISIELO
* Data				: 01/03/2016
* Descrição			: Relatório de Produtividade de Agregados
* Observacoes		: 
*/                 
User Function AMBRTMS1()
	Local cPerg	:= 'AMBRTMS1'
	
	Private aArray	:= {}
  
	ValidPerg(cPerg)
	If Pergunte(cPerg, .T.)
 		Processa( { || CursorWait() , fCarga() , CursorArrow() } , "Carregando Dados")		  
	EndIf
	
	If Len(aArray) > 0
		Processa( { || CursorWait() , fGeraExc() , CursorArrow() } , "Montando Excel")
	Else
		Alert('Nenhum registro encontrado com os parâmetros informados.')	
	EndIf
	
RETURN()


***************************************************************
//+-------------------------------------------
//|Função: fCarga - Monsta os Dados
//+-------------------------------------------
STATIC FUNCTION fCarga()
	Local cAlias := GetNextAlias()
	
	BeginSQL Alias cAlias
		SELECT 
			DTR_FILORI,
			DA31.DA3_PLACA AS PLACAVEI,
			DA32.DA3_PLACA AS PLACARBO,
			DA4_NOME,
			DA4_TIPMOT,
			DTQ_DATGER,
			DTR_VIAGEM,
			DTR_PRCTRA,
			DTR_VALFTA,
			DTR_VALFRE,
			DTR_VALPDG,
			DTR_CIOT			
		FROM 
			%TABLE:DTR% DTR
			INNER JOIN %TABLE:DTQ% DTQ ON DTQ.%NOTDEL% AND DTR.DTR_FILORI = DTQ.DTQ_FILORI AND DTR.DTR_VIAGEM = DTQ.DTQ_VIAGEM 
			INNER JOIN %TABLE:DUP% DUP ON DUP.%NOTDEL% AND DTR.DTR_FILORI = DUP.DUP_FILORI AND DTR.DTR_VIAGEM = DUP.DUP_VIAGEM 
			INNER JOIN %TABLE:DA3% DA31 ON DA31.%NOTDEL% AND DA31.DA3_COD = DTR.DTR_CODVEI AND DTR_FILIAL = DA31.DA3_FILIAL
			INNER JOIN %TABLE:DA3% DA32 ON DA32.%NOTDEL% AND DA32.DA3_COD = DTR.DTR_CODRB1 AND DTR_FILIAL = DA32.DA3_FILIAL
			INNER JOIN %TABLE:DA4% DA4 ON DA4.%NOTDEL% AND DUP.DUP_CODMOT = DA4.DA4_COD AND DTR_FILIAL = DA4.DA4_FILIAL
		WHERE
	  		DTR.%NOTDEL% AND
	  		DTR.DTR_FILORI >= %EXP:MV_PAR01% AND DTR.DTR_FILORI <= %EXP:MV_PAR02% AND
	  		DTR.DTR_CODVEI >= %EXP:MV_PAR03% AND DTR.DTR_CODVEI <= %EXP:MV_PAR04% AND
	  		DUP.DUP_CODMOT >= %EXP:MV_PAR05% AND DUP.DUP_CODMOT <= %EXP:MV_PAR06% AND
	  		DTQ.DTQ_DATGER >= %EXP:MV_PAR07% AND DTQ.DTQ_DATGER <= %EXP:MV_PAR08% 
	EndSQL
	
	(cAlias)->(DbGoTop())
	Count To nCount
	(cAlias)->(DbGoTop())
	
	ProcRegua(nCount)
	
	While (cAlias)->(!Eof())
		IncProc('Acumulando Dados...')
	
		aAdd(aArray , { 	(cAlias)->DTR_FILORI,;
								(cAlias)->PLACAVEI,;
								(cAlias)->PLACARBO,;
								(cAlias)->DA4_NOME,;
								iif((cAlias)->DA4_TIPMOT=='1','Proprio',iif((cAlias)->DA4_TIPMOT=='2','Terceiro','Agregado')),;
								DtoC(StoD((cAlias)->DTQ_DATGER)),;
								(cAlias)->DTR_VIAGEM,;
								(cAlias)->DTR_PRCTRA,;
								(cAlias)->DTR_CIOT,;
								(cAlias)->DTR_VALFTA,;
								(cAlias)->DTR_VALPDG,;
								fValDesp((cAlias)->DTR_FILORI,(cAlias)->DTR_VIAGEM,'000007'),;
								fValDesp((cAlias)->DTR_FILORI,(cAlias)->DTR_VIAGEM,'000008'),;
								fValDesp((cAlias)->DTR_FILORI,(cAlias)->DTR_VIAGEM,'000010'),;
								fValDesp((cAlias)->DTR_FILORI,(cAlias)->DTR_VIAGEM,'000012'),;
								fValDesp((cAlias)->DTR_FILORI,(cAlias)->DTR_VIAGEM,'000013'),;
								(cAlias)->DTR_VALFRE })
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())                                                                               
RETURN()
 

***************************************************************
//+-------------------------------------------
//|Função: fGeraExc
//+-------------------------------------------
STATIC FUNCTION fGeraExc()
	Local w
	Local oExcel 	:= 	FwMsExcel():New()
	
	oExcel:AddworkSheet("Parametros")
	oExcel:AddTable("Parametros","Parâmetros")
	oExcel:AddColumn("Parametros","Parâmetros","Parâmetro"						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Parametros","Parâmetros","Valor"								, EX_LEFT		, EX_GENERAL	)
	
	oExcel:AddRow("Parametros","Parâmetros",{ "Relatório: " 			  			, "AMBRTMS1" })
	oExcel:AddRow("Parametros","Parâmetros",{ "Emissão: " 				  		, DtoC(date()) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Hora: " 					  		, time() })
	
	oExcel:AddRow("Parametros","Parâmetros",{ "Filial de: " 			   		, AllTrim(MV_PAR01) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Filial até: " 			   	, AllTrim(MV_PAR02) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Veículo de: " 			   	, AllTrim(MV_PAR03) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Veículo até: " 			   	, AllTrim(MV_PAR04) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Motorista de: " 			   	, AllTrim(MV_PAR05) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Motorista até: " 			   , AllTrim(MV_PAR06) })
 	oExcel:AddRow("Parametros","Parâmetros",{ "Data de: " 			   		, DtoC(MV_PAR07) 	  })
	oExcel:AddRow("Parametros","Parâmetros",{ "Data até: " 			   		, DtoC(MV_PAR08) 	  })
     
	oExcel:AddworkSheet("Relatório")
	oExcel:AddTable("Relatório","Relatório")
	oExcel:AddColumn("Relatório","Relatório","Filial Origem"			   		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Veículo"			   				, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Reboque"  							, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Motorista"  						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Frota"  								, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Data"  	   						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Viagem"  	   					, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Contrato"   						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","CIOT"  		 						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Frete Bruto"			   		, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório","Valor Pedágio" 					, EX_RIGHT		, EX_NUMBER		)
   oExcel:AddColumn("Relatório","Relatório","Despesa Aluguel de Carreta" 	, EX_RIGHT		, EX_NUMBER		)
   oExcel:AddColumn("Relatório","Relatório","Despesa Contrato Rastreador" 	, EX_RIGHT		, EX_NUMBER		)
   oExcel:AddColumn("Relatório","Relatório","Despesa Multa" 					, EX_RIGHT		, EX_NUMBER		)
   oExcel:AddColumn("Relatório","Relatório","Despesa Uniforme" 				, EX_RIGHT		, EX_NUMBER		)
   oExcel:AddColumn("Relatório","Relatório","Despesa EPI" 						, EX_RIGHT		, EX_NUMBER		)
   oExcel:AddColumn("Relatório","Relatório","Frete Líquido" 					, EX_RIGHT		, EX_NUMBER		)

	ProcRegua(Len(aArray))
	
	For w := 1 to Len(aArray)
		IncProc("Montando Excel...")
				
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
																	aArray[w,17]})	
  	Next w

	oExcel:Activate()
	
	if	File("c:\windows\temp\AMBRTMS1.xml")	
		fErase("c:\windows\temp\AMBRTMS1.xml")
	endif
	
	oExcel:GetXMLFile("c:\windows\temp\AMBRTMS1.xml")
	ShellExecute("open","excel.exe","c:\windows\temp\AMBRTMS1.xml","",5)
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
	aAdd(aRegs, {cPerg, "03", "Veiculo de		?", "Veiculo até   	?", "Veiculo até   	?", "mv_ch3", "C", TamSX3("DTR_CODVEI")[1], 00, 0, "G", "", "MV_PAR03", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "DA3"	})
 	aAdd(aRegs, {cPerg, "04", "Veiculo ate		?", "Veiculo até 	  	?", "Veiculo até    	?", "mv_ch4", "C", TamSX3("DTR_CODVEI")[1], 00, 0, "G", "", "MV_PAR04", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "DA3"	})
  	aAdd(aRegs, {cPerg, "05", "Motorista de	?", "Motorista de   	?", "Motorista de   	?", "mv_ch5", "C", TamSX3("DUP_CODMOT")[1], 00, 0, "G", "", "MV_PAR05", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "DA4"	})
	aAdd(aRegs, {cPerg, "06", "Motorista ate	?", "Motorista até  	?", "Motorista até	?", "mv_ch6", "C", TamSX3("DUP_CODMOT")[1], 00, 0, "G", "", "MV_PAR06", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "DA4"	})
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