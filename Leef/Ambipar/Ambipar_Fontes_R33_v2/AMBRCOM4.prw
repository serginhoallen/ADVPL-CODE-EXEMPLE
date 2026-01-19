#include 'protheus.ch'
#include 'parmtype.ch'

#define EX_LEFT		001 
#define EX_CENTER		002
#define EX_RIGHT		003

#define EX_GENERAL 	001
#define EX_NUMBER		002
#define EX_MONETARY	003                                                                                        
#define EX_DATETIME	004 

/*/{Protheus.doc} AMBRCOM4

@author wanderson.torrezan
@since 14/05/2019
@version P12
@description Relatório de Performance de aprovação de pedidos de compra - Chamado 20190410349941

/*/
user function AMBRCOM4()
	Local cPerg	:= 'AMBRCOM4'

	Private aArray		:= {}
	Private cArqTxt 	:= ""

	//ValidPerg(cPerg)
	If Pergunte(cPerg, .T.)
 		Processa( { || CursorWait() , fCarga() , CursorArrow() } , "Carregando Dados")		  
	EndIf
	
	cArqTxt := "c:\temp\PerformanceDeAprovacao.xls"
	If Len(aArray) > 0
		Processa( { || CursorWait() , fGeraExc("") , CursorArrow() } , "Montando Excel")
	Else
		Alert('Nenhum registro encontrado.')	
	EndIf
return
***************************************************************
//+-------------------------------------------
//|Função: fCarga - Monsta os Dados
//+-------------------------------------------
STATIC FUNCTION fCarga()
	Local cAlias   		:= GetNextAlias()
//	Local cFiltro  		:= "" 
	Local nReg     		:= 0
	Local aUuario  		:= {}
	Local cUsuario 		:= "" 
	Local cChaveNivel	:= ""
	Local d_DataBase		:= ""
	Local cPedido		:= ""
	local cDataPlan 	:= ""

	aArray := {}       

//	cFiltro := " SCR.CR_FILIAL >= '" + AllTrim(MV_PAR01) + "' AND SCR.CR_FILIAL <= '" + alltrim(MV_PAR02) + "' AND "
//  	cFiltro += " SCR.CR_EMISSAO >= '" + DtoS(MV_PAR03) + "' AND SCR.CR_EMISSAO <= '" + DtoS(MV_PAR04) + "' "

	BeginSQL Alias cAlias
		SELECT DISTINCT 
			SCR.CR_FILIAL,  
			SCR.CR_NUM, 
			SCR.CR_TOTAL, 
			SCR.CR_NIVEL, 
			SCR.CR_USER, 
			CASE SCR.CR_STATUS
				WHEN '01' THEN 'Bloqueado (aguardando outros niveis)'
				WHEN '02' THEN 'Aguardando Liberacao do usuario'
				WHEN '03' THEN 'Documento Liberado pelo usuario'
				WHEN '04' THEN 'Documento Bloqueado pelo usuario'
				WHEN '05' THEN 'Documento Tratado por outro usuario'
				WHEN '06' THEN 'Documento Rejeitado pelo usuário'
			END AS CRSTATUS,
			SCR.CR_EMISSAO, 
			SCR.CR_DATALIB, 
			CASE 
				WHEN SCR.CR_DATALIB <> '' THEN (CONVERT(int,CR_DATALIB, 112) - CONVERT(int,CR_EMISSAO, 112)) 
				WHEN SCR.CR_DATALIB = '' THEN (CONVERT(char(17),GETDATE(), 112) - CONVERT(int,CR_EMISSAO, 112))
			END as TEMPO, 
			SC7.C7_RESIDUO,  
			SCR.R_E_C_N_O_, 
			SCR.D_E_L_E_T_ AS DELETADOS, 
			SCR.CR_STATUS
		FROM 
			%TABLE:SCR% SCR
			INNER JOIN %TABLE:SC7% AS SC7 ON (SC7.%NOTDEL% AND SC7.C7_FILIAL = SCR.CR_FILIAL AND SC7.C7_NUM = SCR.CR_NUM)
		WHERE 
			//(SCR.%NOTDEL%) AND
			(SCR.CR_FILIAL >= %Exp:MV_PAR01% AND
			SCR.CR_FILIAL <= %Exp:MV_PAR02%) AND 
			(SCR.CR_EMISSAO >= %Exp:DtoS(MV_PAR03)% AND 
			SCR.CR_EMISSAO <= %Exp:DtoS(MV_PAR04)%)
		ORDER BY 
			SCR.CR_FILIAL, SCR.CR_EMISSAO, SCR.CR_NUM, SCR.R_E_C_N_O_, SCR.CR_NIVEL, SCR.CR_STATUS
	EndSQL

	
	(cAlias)->(DbGoTop())
	Count To nCount
	(cAlias)->(DbGoTop())
	ProcRegua(nCount)
	
	cChaveNivel := ((cAlias)->CR_FILIAL+(cAlias)->CR_NUM+(cAlias)->CR_NIVEL)
	d_DataBase	:= StoD((cAlias)->CR_EMISSAO)
	cPedido		:= ((cAlias)->CR_FILIAL+(cAlias)->CR_NUM)
	
	While (cAlias)->(!Eof())
		IncProc('Acumulando Dados...')

		if ((cAlias)->CR_FILIAL+(cAlias)->CR_NUM+(cAlias)->CR_NIVEL) != cChaveNivel
			if cPedido = ((cAlias)->CR_FILIAL+(cAlias)->CR_NUM)
				d_DataBase	:= dDataAnterior
			else 
				d_DataBase	:= StoD((cAlias)->CR_EMISSAO)
				cPedido 	:= ((cAlias)->CR_FILIAL+(cAlias)->CR_NUM)
			endif
			cChaveNivel := ((cAlias)->CR_FILIAL+(cAlias)->CR_NUM+(cAlias)->CR_NIVEL)
		endif

		
		if alltrim((cAlias)->CR_DATALIB) == ''
			dDataAnterior 	:= date()
			cDataPlan 		:= str(date() - d_DataBase)
		else
			cDataPlan 		:= str(StoD((cAlias)->CR_DATALIB) - d_DataBase)
			dDataAnterior 	:= StoD((cAlias)->CR_DATALIB)
		endif
		
	    PswOrder(1)
		nReg   := PSWSeek((cAlias)->CR_USER)
		aUuario := PswRet(1)
		If Len(aUuario) > 0
			cUsuario := substr(Alltrim(aUuario[1][4]),1,20)
		Else
			cUsuario := substr(AllTrim(UsrRetName((cAlias)->CR_USER)),1,20)
		EndIf
		
		aAdd(aArray , { 	(cAlias)->CR_FILIAL,;
							(cAlias)->CR_NUM,;
							(cAlias)->CR_TOTAL,;	
							(cAlias)->CR_NIVEL,;
							ALLTRIM(cUsuario),;			
							(cAlias)->CRSTATUS,;
							DtoC(StoD((cAlias)->CR_EMISSAO)),;
							DtoC(StoD((cAlias)->CR_DATALIB)),;
							cDataPlan,;
							(cAlias)->DELETADOS})

//							(cAlias)->DELETADOS,;
//							(cAlias)->C7_RESIDUO, })
		
		
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())                                                                               
RETURN()
	
***************************************************************
//+-------------------------------------------
//|Função: fGeraExc
//+-------------------------------------------
STATIC FUNCTION fGeraExc(cFilJob)
	Local w
	Local oExcel 	:= 	FwMsExcel():New()          
	
	oExcel:AddworkSheet("Parametros")
	oExcel:AddTable("Parametros","Parâmetros")
	oExcel:AddColumn("Parametros","Parâmetros","Parâmetro"							, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Parametros","Parâmetros","Valor"								, EX_LEFT		, EX_GENERAL	)
	
	oExcel:AddRow("Parametros","Parâmetros",{ "Relatório: " 			  			, "AMBRCOM4" })
	oExcel:AddRow("Parametros","Parâmetros",{ "Descrição: " 			  			, "Relatório de Performance de aprovação de pedidos de compra" })
	oExcel:AddRow("Parametros","Parâmetros",{ "Emissão: " 				  			, DtoC(date()) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Hora: " 					  			, time() })

	oExcel:AddRow("Parametros","Parâmetros",{ "Filial de: " 			   			, AllTrim(MV_PAR01) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Filial até: " 			   			, AllTrim(MV_PAR02) })
 	oExcel:AddRow("Parametros","Parâmetros",{ "Dt.Emissão de: " 			   		, DtoC(MV_PAR03) 	  })
	oExcel:AddRow("Parametros","Parâmetros",{ "Dt.Emissão até: " 			   		, DtoC(MV_PAR04) 	  })
	         
     
	oExcel:AddworkSheet("Relatório")
	oExcel:AddTable("Relatório","Relatório")
	oExcel:AddColumn("Relatório","Relatório","Filial"			   		, EX_CENTER		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Pedido" 		 	   				, EX_CENTER		, EX_GENERAL		)                                                             
	oExcel:AddColumn("Relatório","Relatório","Vl.Total"  	   						, EX_RIGHT		, EX_NUMBER	)  
	oExcel:AddColumn("Relatório","Relatório","Nivel"  								, EX_CENTER		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Usuário"  	   					, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Status"   						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Emissão"  	  						, EX_CENTER		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Liberação"  	  						, EX_CENTER		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Tempo"  				, EX_RIGHT		, EX_GENERAL		)
	oExcel:AddColumn("Relatório","Relatório","Delet"   				, EX_CENTER		, EX_GENERAL		)
//	oExcel:AddColumn("Relatório","Relatório","Resíduo" 			, EX_CENTER		, EX_GENERAL		)                           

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
													aArray[w,10]})	
  	Next w

	oExcel:Activate()
	
	if File(cArqTxt)	
		fErase(cArqTxt)
	endif
	
	oExcel:GetXMLFile(cArqTxt)
	
	ShellExecute("open","excel.exe",cArqTxt,"",5)
RETURN()     


***************************************************************
//+-------------------------------------------
//|Função: ValidPerg - Valida Perguntas
//+-------------------------------------------
Static Function ValidPerg(cPerg)
	Local nTamSX1   := 	Len(SX1->X1_GRUPO)
	Local cPerg	    := 	PADR(cPerg,nTamSX1)

	Local nI		:= 0
	Local nJ		:= 0
	
	//           Grupo  /Ordem/Pergunta                                             		/Variavel/Tipo/Tamanho                  /Decimal/Presel/GSC/Valid/Var01/Def01 	/Cnt01/Var02/Def02      	/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	aRegs		:= 	{}
	aAdd(aRegs, {cPerg, "01", "Filial de		?", "Filial de 	  	?", "Filial de    	?", "mv_ch1", "C", TamSX3("SCR_FILIAL")[1] , 00, 0, "G", "", "MV_PAR01", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SM0"	})
	aAdd(aRegs, {cPerg, "02", "Filial ate		?", "Filial ate   	?", "Filial ate   	?", "mv_ch2", "C", TamSX3("SCR_FILIAL")[1] , 00, 0, "G", "", "MV_PAR02", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SM0"	})
	aAdd(aRegs, {cPerg, "03", "Dt.Emissão de	?", "Dt.Emissão de	?", "Dt.Emissão de	?", "mv_ch3", "D", TamSX3("SCR_EMISSAO")[1], 00, 0, "G", "", "MV_PAR03", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""		})
	aAdd(aRegs, {cPerg, "04", "Dt.Emissão ate	?", "Dt.Emissão ate	?", "Dt.Emissão ate	?", "mv_ch4", "D", TamSX3("SCR_EMISSAO")[1], 00, 0, "G", "", "MV_PAR04", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""		})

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
