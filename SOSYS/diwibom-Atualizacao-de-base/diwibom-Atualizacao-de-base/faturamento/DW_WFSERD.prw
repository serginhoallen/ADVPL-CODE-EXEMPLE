#Include 'Protheus.ch'
#include "tbiconn.ch"
#include "ap5mail.ch"
#include "totvs.ch"

User Function DW_WFSERD()


	Local aSays    := {}
	Local aButtons := {}
	Local nOpca    := 0
	Local lPerg     := .F.

	cPerg    := "DW_WFSERD "
	ValidPerg()
	
	Pergunte(cPerg, .F. )



	AADD(aSays,"                                                                         ")
	AADD(aSays,"  Este programa tem com objetivo enviar para responsavel pelo cadastro   ")
	AADD(aSays,"  uma lista das notas fiscais que foram enviadas para o SERD.            ")
	cCadastro := "Workflow de Notas envias para o SERD"

	AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|| nOpca := If( lPerg .Or. Pergunte(cPerg,.T.), 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }})
	AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

	FormBatch( cCadastro, aSays, aButtons )


	If nOpca == 1
		Processa({||EnvMail(.F.)})
	Endif



	Return


USER Function DW_WFATSERD()

	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00" tables "SF2","SZR", "SA1"
	
	cPerg    := "DW_WFSERD "	
	ValidPerg()
	Pergunte(cPerg,.F. )//se em modo automático, carrega perguntas

	EnvMail(.T.)
	
	RESET ENVIRONMENT
	
Return


Static Function EnvMail(lBat)


	/*select F2_EMISSAO, F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA , A1_NOME, F2_DESPROM, F2_CTRBONI, 
	CASE SF2.F2_CTRBONI WHEN '      ' THEN 999
						ELSE (SELECT SZR.ZR_PARTDT 
										from SZR010 SZR 
										where SZR.D_E_L_E_T_ = ''
										      and SF2.F2_CLIENTE = SZR.ZR_CLIENTE
											  and SF2.F2_LOJA = SZR.ZR_LOJA
											  and SF2.F2_CTRBONI = SZR.ZR_CODIGO)
							 
	END AS ZR_PARTDT
	from SF2010 SF2, SA1010 SA1
	where SF2.D_E_L_E_T_ = ''
	and SA1.D_E_L_E_T_ = ''
	and (SF2.F2_CTRBONI <> ' ' or SF2.F2_DESPROM = 'S')
	and SF2.F2_EMISSAO = '20141015'
	and SF2.F2_CLIENTE = SA1.A1_COD
	and SF2.F2_LOJA = SA1.A1_LOJA
	order by F2_EMISSAO, F2_DOC*/


/*revisao 20151210
select F2_EMISSAO, F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA , A1_NOME, '1',(CASE F2_DESPROM WHEN 'S' THEN 'PRO' ELSE 'CTR' END) AS F2_DESPROM, F2_CTRBONI, 
	 CASE SF2.F2_CTRBONI WHEN '      ' THEN 999 
	 						ELSE (SELECT SZR.ZR_PARTDT 
	 									from  SZR010  SZR 
	 									where SZR.D_E_L_E_T_ = '' 
	 									      and SF2.F2_CLIENTE = SZR.ZR_CLIENTE 
	 										  and SF2.F2_LOJA = SZR.ZR_LOJA 
	 										  and SF2.F2_CTRBONI = SZR.ZR_CODIGO) 
	 END AS ZR_PARTDT ,' ' as BM_SERD, ' ' AS C5_TABELA  
	 from  SF2010  SF2,  SA1010  SA1 
	 where SF2.D_E_L_E_T_ = '' 
	 and SA1.D_E_L_E_T_ = '' 
	 and (SF2.F2_CTRBONI <> ' ' or SF2.F2_DESPROM = 'S')   
	and SF2.F2_EMISSAO = '20151207' 
	 and SF2.F2_CLIENTE = SA1.A1_COD 
	 and SF2.F2_LOJA = SA1.A1_LOJA 
	
	 UNION ALL  
	
	select  DISTINCT D2_EMISSAO, D2_DOC, D2_SERIE, D2_CLIENTE, D2_LOJA , A1_NOME,'2','TTS'  , '', '', BM_SERD , C5_TABELA 
	 From SC5010 SC5, SD2010 SD2, SA1010 SA1 , SBM010 SBM 
	 Where SD2.D_E_L_E_T_ = ' ' 
	 and SA1.D_E_L_E_T_ = ' ' 
	 and SBM.D_E_L_E_T_ = ' ' 
	 and C5_TABELA IN (select DA0_CODTAB  
	 	from DA0010 D0  
	 	where  D0.D_E_L_E_T_ = ''  
	 	       and D0.DA0_DATDE <= D2_EMISSAO and (D0.DA0_DATATE >= D2_EMISSAO OR D0.DA0_DATATE = ' ') 
	 		   and D0.DA0_CODTTS <> ' ' )
	 and D2_GRUPO = BM_GRUPO  and BM_FILIAL = D2_FILIAL	
	 and C5_NUM = D2_PEDIDO 
	 and D2_COD <>  '999935' 
	 and D2_CLIENTE = A1_COD and D2_LOJA = A1_LOJA 
	and D2_EMISSAO = '20151207' 
	
	 UNION ALL  
	
	select  DISTINCT D2_EMISSAO, D2_DOC, D2_SERIE, D2_CLIENTE, D2_LOJA , A1_NOME, '3' , 'GRU'  , '', '', BM_SERD , C5_TABELA 
	 From SC5010 SC5, SD2010 SD2, SA1010 SA1 , SBM010 SBM 
	 Where SD2.D_E_L_E_T_ = ' ' 
	 and SA1.D_E_L_E_T_ = ' ' 
	 and SBM.D_E_L_E_T_ = ' ' 
	 and SBM.BM_SERD = 'S'  
	 and D2_GRUPO = BM_GRUPO  and BM_FILIAL = D2_FILIAL	
	 and C5_NUM = D2_PEDIDO 
	 and D2_COD <>  '999935' 
	 and D2_CLIENTE = A1_COD and D2_LOJA = A1_LOJA 
	and D2_EMISSAO = '20151207'
	
	 order by 1,2,7,8
	
*/

		     
	_sQuery := " select F2_EMISSAO, F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA , A1_NOME, '1',(CASE F2_DESPROM WHEN 'S' THEN 'PRO' ELSE 'CTR' END) AS F2_DESPROM, F2_CTRBONI, "
	_sQuery += " CASE SF2.F2_CTRBONI WHEN '      ' THEN 999 "
	_sQuery += " 						ELSE (SELECT SZR.ZR_PARTDT "
	_sQuery += " 									from " + RetSQLName ("SZR") + " SZR "
	_sQuery += " 									where SZR.D_E_L_E_T_ = '' "
	_sQuery += " 									      and SF2.F2_CLIENTE = SZR.ZR_CLIENTE "
	_sQuery += " 										  and SF2.F2_LOJA = SZR.ZR_LOJA "
	_sQuery += " 										  and SF2.F2_CTRBONI = SZR.ZR_CODIGO) "
	_sQuery += " END AS ZR_PARTDT ,' ' as BM_SERD, ' ' AS C5_TABELA " //, '' AS TABSTTS "
	_sQuery += " from " + RetSQLName ("SF2") + " SF2, " + RetSQLName ("SA1") + " SA1 "
	_sQuery += " where SF2.D_E_L_E_T_ = '' "
	_sQuery += " and SA1.D_E_L_E_T_ = '' "
	_sQuery += " and (SF2.F2_CTRBONI <> ' ' or SF2.F2_DESPROM = 'S') "  
	If lBat
		_sQuery += " and SF2.F2_EMISSAO = '"+DTOS(DDATABASE)+"' "
	Else
		_sQuery += " and SF2.F2_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' and '"+DTOS(mv_par02)+"' "
	Endif
	_sQuery += " and SF2.F2_CLIENTE = SA1.A1_COD "
	_sQuery += " and SF2.F2_LOJA = SA1.A1_LOJA "
	
	_sQuery += " UNION ALL " 
	
	_sQuery += "select  DISTINCT D2_EMISSAO, D2_DOC, D2_SERIE, D2_CLIENTE, D2_LOJA , A1_NOME,'2','TTS'  , '', '', BM_SERD , C5_TABELA "
	/*_sQuery += " CASE C5_TABELA IN (select DA0_CODTAB " 
	_sQuery += " 	from "+RetSqlName("DA0")+" D0  "
	_sQuery += " 	where  D0.D_E_L_E_T_ = ''  "
	_sQuery += " 	       and D0.DA0_DATDE <= D2_EMISSAO and (D0.DA0_DATATE >= D2_EMISSAO OR D0.DA0_DATATE = ' ') "
	_sQuery += " 		   and D0.DA0_CODTTS <> ' ' "
	_sQuery += " 				 ) THEN )  AS TABSTTS*/
	_sQuery += " From "+RetSqlName("SC5")+" SC5, "+RetSqlName("SD2")+" SD2, "+RetSqlName("SA1")+" SA1 , "+RetSqlName("SBM")+" SBM "
	_sQuery += " Where SD2.D_E_L_E_T_ = ' ' "
	_sQuery += " and SA1.D_E_L_E_T_ = ' ' "
	_sQuery += " and SBM.D_E_L_E_T_ = ' ' "
	_sQuery += " and C5_TABELA IN (select DA0_CODTAB " 
	_sQuery += " 	from "+RetSqlName("DA0")+" D0  "
	_sQuery += " 	where  D0.D_E_L_E_T_ = ''  "
	_sQuery += " 	       and D0.DA0_DATDE <= D2_EMISSAO and (D0.DA0_DATATE >= D2_EMISSAO OR D0.DA0_DATATE = ' ') "
	//_sQuery += " 		   and D0.DA0_CODTTS <> ' ' )"
	_sQuery += " 		   and D0.DA0_TTS = 'S' )"
	_sQuery += " and D2_GRUPO = BM_GRUPO  and BM_FILIAL = D2_FILIAL"	
	_sQuery += " and C5_NUM = D2_PEDIDO "
	_sQuery += " and D2_COD <>  '999935' "
	_sQuery += " and D2_CLIENTE = A1_COD and D2_LOJA = A1_LOJA "
	If lBat
		_sQuery += " and D2_EMISSAO = '"+DTOS(DDATABASE)+"' "
	Else
		_sQuery += " and D2_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' and '"+DTOS(mv_par02)+"' "
	Endif	
	
	_sQuery += " UNION ALL " 
	
	_sQuery += "select  DISTINCT D2_EMISSAO, D2_DOC, D2_SERIE, D2_CLIENTE, D2_LOJA , A1_NOME, '3' , 'GRU'  , '', '', BM_SERD , C5_TABELA "
	_sQuery += " From "+RetSqlName("SC5")+" SC5, "+RetSqlName("SD2")+" SD2, "+RetSqlName("SA1")+" SA1 , "+RetSqlName("SBM")+" SBM "
	_sQuery += " Where SD2.D_E_L_E_T_ = ' ' "
	_sQuery += " and SA1.D_E_L_E_T_ = ' ' "
	_sQuery += " and SBM.D_E_L_E_T_ = ' ' "
	_sQuery += " and SBM.BM_SERD = 'S'  "
	_sQuery += " and D2_GRUPO = BM_GRUPO  and BM_FILIAL = D2_FILIAL"	
	_sQuery += " and C5_NUM = D2_PEDIDO "
	_sQuery += " and D2_COD <>  '999935' "
	_sQuery += " and D2_CLIENTE = A1_COD and D2_LOJA = A1_LOJA "
	If lBat
		_sQuery += " and D2_EMISSAO = '"+DTOS(DDATABASE)+"' "
	Else
		_sQuery += " and D2_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' and '"+DTOS(mv_par02)+"' "
	Endif	
	
	_sQuery += " order by 1,2,7,8"
		
	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), "TMP", .F., .T.)
	dbselectarea("TMP")
	dbgotop()


	oProcess := Nil
	oProcess := TWFProcess():New( "SERD", "XMLS SERD" )
	oProcess:NewTask("SERD", "\workflow\fontes\xmlSerd.html") 
	oProcess:cSubject := "SERD - Notas Enviadas"
	oHtml :=oProcess:oHTML
	
	
   	_nCont := 0
   	//20150924 - resultado do sql pode gerar duas ocorrenias... grava quais já foram impresas e desconsidera as repetidas
   	aImpress:= {}
	//Loop para mandar para o setor financeiro com um extrato de títulos a vencer
	Do While TMP->(!Eof())
        If aScan(aImpress, TMP->F2_DOC) > 0  //JA EXISTE CAI FORA
        	TMP->(DbSkip())
        	Loop
        Else
        	AADD(aImpress, TMP->F2_DOC)
        Endif
        
		//20151210
		//if (TMP->F2_CTRBONI <> ' ' .and. TMP->ZR_PARTDT < 100) .or. Alltrim(TMP->F2_DESPROM) $ 'PRO/TTS/GRU'
		if (!Empty(Alltrim(TMP->F2_CTRBONI)) .and. TMP->ZR_PARTDT < 100) .or. Alltrim(TMP->F2_DESPROM) $ 'PRO/TTS/GRU'
			_nCont ++
			AAdd( (oHtml:ValByName( "p.emissao"    )), Alltrim(DTOC(STOD(TMP->F2_EMISSAO))) )
			AAdd( (oHtml:ValByName( "p.doc"        )), Alltrim(TMP->F2_DOC) )
			AAdd( (oHtml:ValByName( "p.cod"        )), Alltrim(TMP->F2_CLIENTE)  )
			AAdd( (oHtml:ValByName( "p.loja"       )), Alltrim(TMP->F2_LOJA) )
			AAdd( (oHtml:ValByName( "p.nome"       )), Alltrim(TMP->A1_NOME) ) 
			if Alltrim(TMP->F2_DESPROM) == "PRO"
				AAdd( (oHtml:ValByName( "p.tipo"       )), "Promoção" ) 
				//Busca contratos utilizados no SD2
				//select Distinct D2_CODPROM FROM SD2010 SD2 where SD2.D2_SERIE = '  ' and SD2.D2_DOC  = '000386166' and SD2.D_E_L_E_T_ = ' '
				_sQuery := " SELECT Distinct D2_CODPROM as CODPROM"
				_sQuery += " FROM  " + RetSqlName("SD2") + " SD2 where SD2.D2_SERIE = '"+TMP->F2_SERIE+"' and SD2.D2_DOC  = '"+Alltrim(TMP->F2_DOC)+"' and SD2.D_E_L_E_T_ = ' ' "
					
				DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), "_SD2", .F., .T.)
				_SD2->(dbgotop())
				    
				_cContratos := ""              
				Do While _SD2->(!Eof())  
					If !Empty(_SD2->CODPROM)
						_cContratos += _SD2->CODPROM + "/"      
					Endif
					_SD2->(DbSkip())
				Enddo
				_SD2->(DbCloseArea())
				           
				_cContratos := Substr(_cContratos, 1, Len(_cContratos)-1)
				AAdd( (oHtml:ValByName( "p.contratos"  )), Alltrim(_cContratos) )
				AAdd( (oHtml:ValByName( "p.grupodesc"  )), ' ' ) 
				
			ElseIf Alltrim(TMP->F2_DESPROM) == 'TTS'  
				AAdd( (oHtml:ValByName( "p.tipo"       )), "TTS" ) 
				AAdd( (oHtml:ValByName( "p.contratos"  )), Alltrim(TMP->F2_CTRBONI) )
				AAdd( (oHtml:ValByName( "p.grupodesc"  )), Alltrim(TMP->BM_SERD) )
			ElseIf Alltrim(TMP->F2_DESPROM) == 'GRU' 
				AAdd( (oHtml:ValByName( "p.tipo"       )), "Grupo" )
				AAdd( (oHtml:ValByName( "p.contratos"  )), Alltrim(TMP->F2_CTRBONI) )
				AAdd( (oHtml:ValByName( "p.grupodesc"  )), Alltrim(TMP->BM_SERD) )
			ElseIf Alltrim(TMP->F2_DESPROM) == 'CTR'
				AAdd( (oHtml:ValByName( "p.tipo"       )), "Bonificação" ) 
				AAdd( (oHtml:ValByName( "p.contratos"  )), Alltrim(TMP->F2_CTRBONI) )
				AAdd( (oHtml:ValByName( "p.grupodesc"  )), ' ' ) 
			Endif  

	    Endif
		TMP->(DbSkip())
	End do

	oHtml:ValByName( "total"  , Alltrim(Str(_nCont))) 	                     

	//Envia para o financeiro o extrato
	oProcess:cFromName:= "Protheus"

	oProcess:cTo      := Alltrim(Getmv("DW_EMCADAS"))
	//oProcess:cTo      := "germano@dwtti.com.br"

	oProcess:Start()
	oProcess:Free()
	


Return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
	cAlias := Alias()
	aRegs  := {}

//          Grupo/Ordem/Pergunta             /PE/PI/Variavel/Tip/T/D/P/GSC/Vl/Var01
	AADD(aRegs,{cPerg,"01","Emissao De ?          ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"02","Emissao Ate ?         ?","","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next

	DbSelectArea(cAlias)
	Return


	Return(.T.)