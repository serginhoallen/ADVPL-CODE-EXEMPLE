#INCLUDE "totvs.ch"
#INCLUDE "fileio.ch"
#INCLUDE "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RGPER004 ³ Autor ³ Diego Bueno           ³ Data ³ 25/08/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressão da Relação de Funcionários por Nivel e Diretoria ³±±
±±³          ³                                      			          ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Relatorios / Especificos / Funcionario por Nivel           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TRIUNFO CONCEBRA                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function RGPER004()
Processa( {||fGeraRel() },"Gerando relatorio..." )
Return


Static Function fGeraRel()

Local   aArea 			:= GetArea()
Local   cFilialDe  		:= ""
Local 	cFilialAte  	:= ""
Local 	cMatDe  		:= ""
Local 	cMatAte  		:= ""
Local 	cFuncaoDe  		:= ""
Local 	cFuncaoAte  	:= ""
Local 	dDtadmDe  		:= StoD("")
Local 	dDtadmAte  		:= StoD("")
Local    cQry          	:= ""
Local    cEol          	:= chr(13)+chr(10)

Local _ni := 1

private  nLayout 		:= 0
Private  dUltDia
private  cFilPer		:= "" // Filial no periodo selecionado
private  cCodFun		:= "" // Funcao no periodo selecionado
private  cDepart		:= "" // Departamento no periodo selecionado
private  cDiret			:= "" // Diretoria no periodo selecionado

private _aColsXls := {}
Private cPerg       := "RGPER004"

////////////////////////////////////////////////////////////////////////
///Cria as perguntas no SX1
////////////////////////////////////////////////////////////////////////
ValPer01()
if !Pergunte(cPerg,.t.)
	return
endif

cFilialDe   := mv_par01
cFilialAte  := mv_par02
cDiretDe   	:= mv_par03
cDiretAte  	:= mv_par04
cFuncaoDe   := mv_par05
cFuncaoAte  := mv_par06
cDptoDe	    := mv_par07
cDptoAte	:= mv_par08
cCustode	:= mv_par09
cCustoate   := mv_par10
nLayout		:= mv_par11
cAno		:= mv_par12
cMes		:= mv_par13

dPrimDia 	:= FirstDay( ctod( '01/' + cMes + '/' + cAno ) ) 
dUltDia 	:= LastDay ( ctod( '01/' + cMes + '/' + cAno ) ) 
dRefDe 		:= DtoS(dPrimDia)
dRefAte		:= DtoS(dUltDia)

If  val(cMes) <=0 .or. val(cMes) > 12
	MsgStop("Mês inválido! O mesmo deve ser em um intervalo de 01 a 12")
	return
Endif

//If nLayout == 3
	//MsgStop("Desabilitado momentaneamente. Utilize somente o Layout Diretoria ou Detalhado.")
	//return()
//Endif 

IF nLayout <> 3  // Diretoria  e Detalhado

	// CONSULTA DE COLABORADORES
	cQry:="SELECT RA_FILIAL, RA_MAT, RA_NOME, RA_ADMISSA, RA_DEMISSA, CTT_CUSTO, "
	cQry+="CASE WHEN SUBSTRING(CTT_CUSTO,1,2) = '15' THEN 'PRACA DE PEDAGIO' "
	cQry+="     WHEN SUBSTRING(CTT_CUSTO,1,2) = '16' THEN 'SAUS' "
	cQry+="     WHEN SUBSTRING(CTT_CUSTO,1,2) = '19' THEN 'BALANCAS' "
	cQry+="     ELSE CTT_DESC01 "
	cQry+="END CTT_DESC01 ,   
	cQry+="RA_CODFUNC, RJ_DESC, RJ_XNIVEL, " + cEol
	cQry+="CASE WHEN RJ_XNIVEL = '1' THEN 'Conselheiros'  " + cEol
	cQry+="     WHEN RJ_XNIVEL = '2' THEN 'Diretores'  " + cEol
	cQry+="     WHEN RJ_XNIVEL = '3' THEN 'Gerentes'  " + cEol
	cQry+="     WHEN RJ_XNIVEL = '4' THEN 'Coordenadores e Supervisores'  " + cEol
	cQry+="     WHEN RJ_XNIVEL = '5' THEN 'Administrativos'  " + cEol
	cQry+="     WHEN RJ_XNIVEL = '6' THEN 'Operacionais'  " + cEol
	cQry+="     WHEN RJ_XNIVEL = '7' THEN 'Estagiarios'  " + cEol
	cQry+="     WHEN RJ_XNIVEL = '8' THEN 'Aprendizes'  " + cEol
	cQry+="END FUN_NIV,  " + cEol
	cQry+="CTT_XDIRET, " + cEol
	cQry+="CASE WHEN CTT_XDIRET = '001' THEN 'Administrativo' " + cEol
	cQry+="     WHEN CTT_XDIRET = '002' THEN 'Engenharia' " + cEol
	cQry+="     WHEN CTT_XDIRET = '003' THEN 'Operacoes' " + cEol
	cQry+="     WHEN CTT_XDIRET = '004' THEN 'Presidencia' " + cEol
	cQry+="     ELSE 'Sem Diretoria' " + cEol
	cQry+="END  DIRETORIA,  RA_DEPTO, '" + cMes + "' MESREF , " + cEol 
	cQry+="RA_SALARIO FUN_SAL " + cEol
	cQry+="FROM "+RETSQLNAME("SRA")+" RA, "+RETSQLNAME("CTT")+" CT, "+RETSQLNAME("SRJ")+" RJ " + cEol
	cQry+="WHERE CT.D_E_L_E_T_ = ' ' AND RJ.D_E_L_E_T_  = ' ' AND RA.D_E_L_E_T_ = ' ' " + cEol
	cQry+="AND CT.CTT_CUSTO  = RA_CC " + cEol
	cQry+="AND CT.CTT_CUSTO  = RA.RA_CC " + cEol
	cQry+="AND RJ.RJ_FUNCAO  = RA.RA_CODFUNC " + cEol
	cQry+="AND RA_ADMISSA <= '"+dtos(dUltDia)+"'" + cEol 
	cQry+="AND (RA_DEMISSA = ' ' OR RA_DEMISSA > '"+dtos(dUltDia)+"' ) " + cEol 
	cQry+="AND RA.RA_CATFUNC NOT IN ('A') " + cEol 
	
	// ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO
	cQry+= "  AND ( (SELECT COUNT(*) FROM "+RetSqlName("SRE")+" WHERE RE_MATP = RA_MAT AND D_E_L_E_T_ <> '*' AND RE_EMPP = '"+cEmpAnt+"' ) = 0 OR '"+cEmpAnt+"'+RA_FILIAL+RA_MAT IN  ( " 
	cQry+= "  	 SELECT TOP 1 LTRIM(RTRIM(RE_EMPP))+LTRIM(RTRIM(RE_FILIALP))+LTRIM(RTRIM(RE_MATP)) " 
	cQry+= "  	 FROM " +RetSqlName("SRE")+" SRE  "
	cQry+= " 	  WHERE RE_MATP = RA_MAT AND SRE.D_E_L_E_T_ <> '*' AND RE_EMPP = '"+cEmpAnt+"'  "
	cQry+= "		AND SUBSTRING(RE_DATA,1,4)+SUBSTRING(RE_DATA,5,2) >= '"+dRefDe +"' "
	cQry+= "		AND SUBSTRING(RE_DATA,1,4)+SUBSTRING(RE_DATA,5,2) <= '"+dRefAte +"'  " 	
	cQry+= "	  ORDER BY RE_DATA DESC )  ) "
	///FIM DA ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO	

	If nLayout == 2
		cQry+="ORDER BY CTT_DESC01 "   
	Else                                                                             
		cQry+="ORDER BY RA_FILIAL, RA_MAT "   
	Endif	
	
ELSE // POR NIVEL 
	
	cQry :=""
	For _ni := 1 to val(cMes)
		
		dDtIniPeriodo := FirstDay(STOD(cAno + strzero(_ni,2)+'01')) 
		dDtFimPeriodo := LastDay (STOD(cAno + strzero(_ni,2)+'01')) 
		
		// CONSULTA DE COLABORADORES
		cQry+="SELECT RA_FILIAL, RA_MAT, RA_NOME, RA_ADMISSA, RA_DEMISSA, CTT_CUSTO, "
		cQry+="CASE WHEN SUBSTRING(CTT_CUSTO,1,2) = '15' THEN 'PRACA DE PEDAGIO' "
		cQry+="     WHEN SUBSTRING(CTT_CUSTO,1,2) = '16' THEN 'SAUS' "
		cQry+="     WHEN SUBSTRING(CTT_CUSTO,1,2) = '19' THEN 'BALANCAS' "
		cQry+="     ELSE CTT_DESC01 "
		cQry+="END CTT_DESC01 ,   
		cQry+="RA_CODFUNC, RJ_DESC, RJ_XNIVEL, " + cEol
		cQry+="CASE WHEN RJ_XNIVEL = '1' THEN 'Conselheiros'  " + cEol
		cQry+="     WHEN RJ_XNIVEL = '2' THEN 'Diretores'  " + cEol
		cQry+="     WHEN RJ_XNIVEL = '3' THEN 'Gerentes'  " + cEol
		cQry+="     WHEN RJ_XNIVEL = '4' THEN 'Coordenadores e Supervisores'  " + cEol
		cQry+="     WHEN RJ_XNIVEL = '5' THEN 'Administrativos'  " + cEol
		cQry+="     WHEN RJ_XNIVEL = '6' THEN 'Operacionais'  " + cEol
		cQry+="     WHEN RJ_XNIVEL = '7' THEN 'Estagiarios'  " + cEol
		cQry+="     WHEN RJ_XNIVEL = '8' THEN 'Aprendizes'  " + cEol
		cQry+="END FUN_NIV,  " + cEol
		cQry+="CTT_XDIRET, " + cEol
		cQry+="CASE WHEN CTT_XDIRET = '001' THEN 'Administrativo' " + cEol
		cQry+="     WHEN CTT_XDIRET = '002' THEN 'Engenharia' " + cEol
		cQry+="     WHEN CTT_XDIRET = '003' THEN 'Operacoes' " + cEol
		cQry+="     WHEN CTT_XDIRET = '004' THEN 'Presidencia' " + cEol
		cQry+="     ELSE 'Sem Diretoria' " + cEol
		cQry+="END  DIRETORIA,  RA_DEPTO, " + cEol

		cMesPer := strzero(_ni,2)
		cQry+= "'"+cMesPer +"' MESREF,"+cEOL

		cQry+="RA_SALARIO FUN_SAL " + cEol
		cQry+="FROM "+RETSQLNAME("SRA")+" RA, "+RETSQLNAME("CTT")+" CT, "+RETSQLNAME("SRJ")+" RJ " + cEol
		cQry+="WHERE CT.D_E_L_E_T_ = ' ' AND RJ.D_E_L_E_T_  = ' ' AND RA.D_E_L_E_T_ = ' ' " + cEol
		cQry+="AND CT.CTT_CUSTO  = RA_CC " + cEol
		cQry+="AND CT.CTT_CUSTO  = RA.RA_CC " + cEol
		cQry+="AND RJ.RJ_FUNCAO  = RA.RA_CODFUNC " + cEol
		cQry+="AND RA_ADMISSA <= '"+dtos(dDtFimPeriodo)+"'" + cEol 
		cQry+="AND (RA_DEMISSA = ' ' OR RA_DEMISSA > '"+dtos(dDtFimPeriodo)+"' ) " + cEol 
		cQry+="AND RA.RA_CATFUNC NOT IN ('A') " + cEol    
		
		// ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO
		cQry+= "  AND ( (SELECT COUNT(*) FROM "+RetSqlName("SRE")+" WHERE RE_MATP = RA_MAT AND D_E_L_E_T_ <> '*'  AND RE_EMPP = '"+cEmpAnt+"'   ) = 0 OR '"+cEmpAnt+"'+RA_FILIAL+RA_MAT IN  ( " 
		cQry+= "  	 SELECT TOP 1 LTRIM(RTRIM(RE_EMPP))+LTRIM(RTRIM(RE_FILIALP))+LTRIM(RTRIM(RE_MATP)) " 
		cQry+= "  	 FROM " +RetSqlName("SRE")+" SRE  "
		cQry+= " 	  WHERE RE_MATP = RA_MAT AND SRE.D_E_L_E_T_ <> '*' AND RE_EMPP = '"+cEmpAnt+"'  "
		cQry+= "		AND SUBSTRING(RE_DATA,1,4)+SUBSTRING(RE_DATA,5,2) >= '"+dRefDe +"' "
		cQry+= "		AND SUBSTRING(RE_DATA,1,4)+SUBSTRING(RE_DATA,5,2) <= '"+dRefAte +"'  " 	
		cQry+= "	  ORDER BY RE_DATA DESC )  ) "
		///FIM DA ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO		
			
		If _ni < val(cMes)
			cQry+=" UNION ALL "+cEOL
		Endif
	
	Next
    /*
	If nLayout == 2
		cQry+="ORDER BY CTT_DESC01 "   
	Else 
		cQry+="ORDER BY RA_FILIAL, RA_MAT "   
	Endif	
	*/
ENDIF

//cQry := ChangeQuery(cQry)
if Select("QRY") > 0
	QRY->(DbCloseArea())
endif
MemoWrite("C:\temp\RGPER004.txt",cQry)
TcQuery cQry New Alias "QRY"

TcSetField("QRY","RA_ADMISSA","D",8,0)
TcSetField("QRY","RA_DEMISSA","D",8,0)
//TcSetField("QRY","RA_ADMISSA","C",8,0)

dbSelectArea("QRY")
QRY->(dbGoTop())


aIndx :={}
aStru :={} 
aAdd( aIndx , "FILIAL  + MATRICULA "  ) //Indice 1 
aAdd( aIndx , "FILIAL  + MATRICULA + MESREF"  ) //Indice 2 

aStru := { {"FILIAL"	, "C", 02,0} ,;
		   {"MATRICULA"	, "C", 06,0} ,;
		   {"NOME"		, "C", 30,0} ,;
		   {"ADMISSAO"	, "D", 08,0} ,;
		   {"DEMISSAO"	, "D", 08,0} ,;
		   {"CCUSTO"	, "C", 09,0} ,;
		   {"CCDESC"	, "C", 40,0} ,;
		   {"FUNCAO"	, "C", 05,0} ,;
		   {"FUNDES"	, "C", 20,0} ,;
		   {"FUNNIV"	, "C", 01,0} ,;
		   {"FUNNIVD"	, "C", 30,0} ,;
		   {"DIRCOD"	, "C", 03,0} ,;
		   {"DIRDES"	, "C", 20,0} ,;
		   {"DEPART"	, "C", 09,0} ,;
		   {"MESREF"	, "C", 02,0} ,;
		   {"SALARIO"	, "N", 14,2}  }	

cArq := criaTrab(aStru,.T.)
dbUseArea(.T.,,cArq,"FUN")    
dbSelectArea("FUN") // Cria indice para arquivo de Trabalho
IndRegua( "FUN",cArq,If (nLayout<>3, aIndx[1],aIndx[2]),,,"Criando Arquivo de Indice..." )

ProcRegua(QRY->(Reccount()) )
While !QRY->(EOF())

	IncProc("Processando a filial/matricula: "+QRY->RA_FILIAL + "-" + QRY->RA_MAT) 

	cPesq := PADR(QRY->RA_FILIAL ,02)
	cPesq += PADR(QRY->RA_MAT    ,06)
	If nLayout==3
		cPesq += PADR(QRY->MESREF ,02)
	Endif
	lPesq := FUN->(DbSeek(cPesq))
	
	cAnoMes := cAno + cMes
	
	cCodFun := ""
	cDepart := ""
	aCC := {}
	aCC := fRetCC (LastDay(date()), QRY->RA_FILIAL, QRY->RA_MAT, cAnoMes) 
	cDiret	:= Posicione("CTT",1,xFilial("CTT")+aCC[1][1],"CTT_XDIRET") 
	
	If !( alltrim(cFilPer) >= alltrim(cFilialDe) .and. alltrim(cFilPer)  <= alltrim(cFilialAte) )
		QRY->(dbskip())
		Loop
	Endif
	
	If !( alltrim(cDiret) >= alltrim(cDiretDe) .and. alltrim(cDiret)  <= alltrim(cDiretAte) )
		QRY->(dbskip())
		Loop
	Endif
	
	If !( alltrim(cCodFun) >= alltrim(cFuncaoDe) .and. alltrim(cCodFun)  <= alltrim(cFuncaoAte) )
		QRY->(dbskip())
		Loop
	Endif
	
	If !( alltrim(cDepart) >= alltrim(cDptoDe) .and. alltrim(cDepart)  <= alltrim(cDptoAte) )
		QRY->(dbskip())
		Loop
	Endif
	
	If !( alltrim(aCC[1][1]) >= alltrim(cCustoDe) .and. alltrim(aCC[1][1]) <= alltrim(cCustoAte) )
		QRY->(dbskip())
		Loop
	Endif
	
	// Funcao que verifica se existe rescisao para o funcionario no periodo selecionado
	If fRescPer(cFilPer , QRY->RA_MAT , cAno + cMes)
		QRY->(dbskip())
		Loop
	Endif
	
	// Tratamento somente para o centro de custo - TI INFRAESTRUTURA
	If alltrim(aCC[1][1]) == '1305'
		If alltrim(cDepart)  == "140700001"
			aCC[1][2] := 'TECNOLOGIA DA INFORMACAO'
		Else
			aCC[1][2] := 'SUPORTE'
		Endif
	Endif	
	
  	RecLock( "FUN", !lPesq )
  		cFunNiv 	:= Posicione("SRJ",1,xFilial("SRJ")+ cCodFun ,"RJ_XNIVEL") 
  		cFunNivDesc := ""
  		Do Case
  			Case cFunNiv == '1'
				cFunNivDesc :=  'Conselheiros' 
			Case cFunNiv == '2' 
				cFunNivDesc :=  'Diretores' 
			Case cFunNiv == '3' 
				cFunNivDesc := 'Gerentes' 
			Case cFunNiv == '4' 
				cFunNivDesc := 'Coordenadores e Supervisores'
			Case cFunNiv == '5' 
				cFunNivDesc := 'Administrativos' 
			Case cFunNiv == '6' 
				cFunNivDesc := 'Operacionais'
			Case cFunNiv == '7'
				cFunNivDesc := 'Estagiarios' 
			Case cFunNiv == '8' 
				cFunNivDesc := 'Aprendizes'
  		End
		FUN->FILIAL		:= cFilPer // QRY->RA_FILIAL
		FUN->MATRICULA	:= QRY->RA_MAT
		FUN->NOME		:= QRY->RA_NOME
		FUN->ADMISSAO	:= QRY->RA_ADMISSA
		FUN->DEMISSAO	:= QRY->RA_DEMISSA
		FUN->CCUSTO		:= aCC[1][1]
		FUN->CCDESC		:= aCC[1][2]
		FUN->FUNCAO		:= cCodFun // QRY->RA_CODFUNC
		FUN->FUNDES		:= Posicione("SRJ",1,xFilial("SRJ")+ cCodFun ,"RJ_DESC") // QRY->RJ_DESC
		FUN->FUNNIV		:= cFunNiv
		FUN->FUNNIVD	:= cFunNivDesc 
		FUN->DIRCOD		:= Posicione("CTT",1,xFilial("CTT")+aCC[1][1],"CTT_XDIRET") 
		cDirDesc := ""
		DO CASE 
			CASE Posicione("CTT",1,xFilial("CTT")+aCC[1][1],"CTT_XDIRET") == "001" 
				cDirDesc := "Administrativo"
			CASE Posicione("CTT",1,xFilial("CTT")+aCC[1][1],"CTT_XDIRET") == "002" 
				cDirDesc := "Engenharia"
			CASE Posicione("CTT",1,xFilial("CTT")+aCC[1][1],"CTT_XDIRET") == "003" 
				cDirDesc := "Operacoes"
			CASE Posicione("CTT",1,xFilial("CTT")+aCC[1][1],"CTT_XDIRET") == "004" 
				cDirDesc := "Presidencia"
		END
		FUN->DIRDES		:= cDirDesc
		FUN->DEPART		:= cDepart
		FUN->MESREF		:= QRY->MESREF
		FUN->SALARIO	:= if (aCC[1][3]>0,aCC[1][3], QRY->FUN_SAL)
	FUN->(MsUnLock())
	               
	QRY->(dbskip())
Enddo


// CRIA O ARQUIVO DE TRABALHO PARA MANIPULAR OS DADOS
aIndx :={}
aStru :={}
If nLayout == 1 // Diretoria  
	aAdd( aIndx , "DESC_CC  + DIRETORIA"  ) //Indice 1 
	aStru := { {"DESC_CC"	, "C", 30,0} ,;
			   {"DIRETORIA"	, "C", 03,0} ,;
			   {"DESC_DIR"	, "C", 20,0} ,;
			   {"TOT_SAL"	, "N", 14,2} ,;
			   {"TOT_FUN"	, "N", 06,0}  }	
ElseIf nLayout == 2 // Detalhado (Analitico)
	aAdd( aIndx , "FILIAL + MATRICULA" ) //Indice 2
	aStru := { {"FILIAL" 	, "C", 02,0} ,;
			   {"MATRICULA"	, "C", 06,0} ,;
			   {"NOME"		, "C", 50,0} ,;
			   {"ADMISSAO"	, "D", 08,0} ,;
			   {"CCUSTO"	, "C", 20,0} ,;
			   {"FUNCAO"	, "C", 20,0} ,;
			   {"DIRETORIA"	, "C", 20,0} ,;
			   {"SALARIO"	, "N", 14,2}  }	
ElseIf nLayout == 3 // Nivel cargo
	aAdd( aIndx , "NIVEL + MESREF" ) //Indice 3
	aStru := { {"NIVEL" 	, "C", 01,0} ,;
			   {"MESREF"	, "C", 02,0} ,;	
			   {"CARGO"		, "C", 30,0} ,;	
			   {"T_JAN_QTD"	, "N", 06,0} ,;	
			   {"T_JAN_SAL"	, "N", 14,2} ,;
			   {"T_FEV_QTD"	, "N", 06,0} ,;	
			   {"T_FEV_SAL"	, "N", 14,2} ,;
			   {"T_MAR_QTD"	, "N", 06,0} ,;	
			   {"T_MAR_SAL"	, "N", 14,2} ,;
			   {"T_ABR_QTD"	, "N", 06,0} ,;	
			   {"T_ABR_SAL"	, "N", 14,2} ,;
			   {"T_MAI_QTD"	, "N", 06,0} ,;	
			   {"T_MAI_SAL"	, "N", 14,2} ,;
			   {"T_JUN_QTD"	, "N", 06,0} ,;	
			   {"T_JUN_SAL"	, "N", 14,2} ,;
			   {"T_JUL_QTD"	, "N", 06,0} ,;	
			   {"T_JUL_SAL"	, "N", 14,2} ,;
			   {"T_AGO_QTD"	, "N", 06,0} ,;	
			   {"T_AGO_SAL"	, "N", 14,2} ,;
			   {"T_SET_QTD"	, "N", 06,0} ,;	
			   {"T_SET_SAL"	, "N", 14,2} ,;
			   {"T_OUT_QTD"	, "N", 06,0} ,;	
			   {"T_OUT_SAL"	, "N", 14,2} ,;
			   {"T_NOV_QTD"	, "N", 06,0} ,;	
			   {"T_NOV_SAL"	, "N", 14,2} ,;
			   {"T_DEZ_QTD"	, "N", 06,0} ,;	
			   {"T_DEZ_SAL"	, "N", 14,2} }
Endif

cArq := criaTrab(aStru,.T.)
dbUseArea(.T.,,cArq,"TRB")    
dbSelectArea("TRB") // Cria indice para arquivo de Trabalho
IndRegua( "TRB",cArq,aIndx[1],,,"Criando Arquivo de Indice..." ) 


ProcRegua(FUN->(Reccount()) )

dbSelectArea("FUN")
FUN->(dbGoTop())
CARQ:=""
While !FUN->(EOF())

	If nLayout == 1 // Layout Diretoria
		IncProc("Processando a filial/matricula: "+FUN->FILIAL + "-" + FUN->MATRICULA) 
		cPesq := PADR(FUN->CCDESC  ,30)
		cPesq += FUN->DIRCOD
		lPesq := TRB->(DbSeek(cPesq))
	  	RecLock( "TRB", !lPesq )
			TRB->DESC_CC	:= PADR(FUN->CCDESC ,30)
			TRB->DIRETORIA	:= FUN->DIRCOD
			TRB->DESC_DIR	:= FUN->DIRDES
			TRB->TOT_SAL	+= FUN->SALARIO
			TRB->TOT_FUN	+= 1
		TRB->(MsUnLock())
		CARQ += FUN->MATRICULA + CHR(9) + TRB->DESC_CC + CHR(9) +  alltrim(str(FUN->SALARIO)) +CHR(13)+CHR(10)		
	ElseIf nLayout == 2 // Layout detalhado
		IncProc("Processando a matricula: "+QRY->RA_MAT)
		cPesq := FUN->FILIAL
		cPesq += FUN->MATRICULA
		lPesq := TRB->(DbSeek(cPesq))
	  	RecLock( "TRB", !lPesq )
			TRB->FILIAL 	:= FUN->FILIAL
			TRB->MATRICULA	:= FUN->MATRICULA
			TRB->NOME		:= FUN->NOME
			TRB->ADMISSAO	:= FUN->ADMISSAO
			TRB->CCUSTO		:= FUN->CCDESC
			TRB->FUNCAO		:= FUN->FUNDES
			TRB->DIRETORIA	:= FUN->DIRDES
			TRB->SALARIO	+= FUN->SALARIO
		TRB->(MsUnLock())
	ElseIf nLayout == 3 // Layout por nivel de cargos
		IncProc("Processando cargos...")

		cPesq := ALLTRIM(FUN->FUNNIV)
		//cPesq += FUN->MESREF
		
		lPesq := TRB->(DbSeek(cPesq))
	  	RecLock( "TRB", !lPesq )

		TRB->NIVEL  := FUN->FUNNIV
		TRB->MESREF := FUN->MESREF

		TRB->CARGO  := FUN->FUNDES
        
        DO CASE 
        	CASE FUN->MESREF == '01'
				TRB->T_JAN_QTD ++
				TRB->T_JAN_SAL += FUN->SALARIO
        	CASE FUN->MESREF == '02'
				TRB->T_FEV_QTD ++
				TRB->T_FEV_SAL += FUN->SALARIO
        	CASE FUN->MESREF == '03'
				TRB->T_MAR_QTD ++
				TRB->T_MAR_SAL += FUN->SALARIO
        	CASE FUN->MESREF == '04'
				TRB->T_ABR_QTD ++
				TRB->T_ABR_SAL += FUN->SALARIO
        	CASE FUN->MESREF == '05'
				TRB->T_MAI_QTD ++
				TRB->T_MAI_SAL += FUN->SALARIO
        	CASE FUN->MESREF == '06'
				TRB->T_JUN_QTD ++
				TRB->T_JUN_SAL += FUN->SALARIO
        	CASE FUN->MESREF == '07'
				TRB->T_JUL_QTD ++
				TRB->T_JUL_SAL += FUN->SALARIO
        	CASE FUN->MESREF == '08'
				TRB->T_AGO_QTD ++
				TRB->T_AGO_SAL += FUN->SALARIO
        	CASE FUN->MESREF == '09'
				TRB->T_SET_QTD ++
				TRB->T_SET_SAL += FUN->SALARIO
        	CASE FUN->MESREF == '10'
				TRB->T_OUT_QTD ++
				TRB->T_OUT_SAL += FUN->SALARIO
        	CASE FUN->MESREF == '11'
				TRB->T_NOV_QTD ++
				TRB->T_NOV_SAL += FUN->SALARIO
        	CASE FUN->MESREF == '12'
				TRB->T_DEZ_QTD ++
				TRB->T_DEZ_SAL += FUN->SALARIO
		END
		TRB->(MsUnLock())
	
	Endif


	FUN->(dbskip())
Enddo
FUN->(DbCloseArea())
MEMOWRITE("C:\TMP\ARQ.TXT",CARQ)  

SPCPR06Excel()

QRY->(DbCloseArea())
TRB->(DbCloseArea())
RestArea(aArea)
return


//Rotina que verifica se existe rescisï¿½o calculada para o funcionï¿½rio no perï¿½odo selecionado
Static function fRescPer(cFil , cMat, cPer)
Local lRet := .f.
dbSelectArea("SRD")
SRD->(dbSetOrder(1))
IF SRD->( dbSeek(  cFil + cMat + cPer + '496' ) ) 	
	lRet := .t.
ENDIF
Return lRet



// Retorna o centro de custo para o perï¿½odo selecionado
Static Function fRetCC(dDataRef, cFilDe, cMatDe, cAnoMesRef)
Local aCC  :={}
Local lFim := .f.
Local cFolMes := SuperGetMv("MV_FOLMES") 

_cAlias  := GetNextAlias() 

cCustoDesc := ""
While !lFim

	_cQry := "SELECT * "+chr(13)+chr(10)
	_cQry += "  FROM "+retsqlname("SRE")+" "+chr(13)+chr(10)
	_cQry += "WHERE D_E_L_E_T_ = ' '"+chr(13)+chr(10)
	_cQry += "AND RE_EMPD    = '"+ cEmpAnt +"' "+chr(13)+chr(10)         
	_cQry += "AND RE_EMPP    = '"+ cEmpAnt +"' "+chr(13)+chr(10)         
	_cQry += "AND RE_FILIALP = '"+ cFilDe  +"' "+chr(13)+chr(10)         
	_cQry += "AND RE_MATP    = '"+ cMatDe  +"'"+chr(13)+chr(10)         
	_cQry += "AND RE_DATA <  '"+DTOS(dDataRef)+"'"+chr(13)+chr(10)
	_cQry += "ORDER BY RE_DATA DESC"
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,_cQry),_cAlias,.F.,.T.) 
	
	dbSelectArea(_cAlias)
	If (_cAlias)->(!Eof()) 
		
		cFilDe   := (_cAlias)->RE_FILIALD
		cMatDe   := (_cAlias)->RE_MATD
		cCCDe	 := (_cAlias)->RE_CCD
		dDataRef := stod((_cAlias)->RE_DATA)
		cFilPer  := Alltrim(cFilDe)
		
		If cAnoMesRef > SUBSTR((_cAlias)->RE_DATA,1,6)
			aCC :={}
			cCustoDesc := Posicione("CTT",1,xFilial("CTT")+(_cAlias)->RE_CCP,"CTT_DESC01") 
			Do Case
				Case substr((_cAlias)->RE_CCP,1,2) == "15"
					cCustoDesc := "PRACA DE PEDAGIO"
				Case substr((_cAlias)->RE_CCP,1,2) == "16"
					cCustoDesc := "SAUS"
				Case substr((_cAlias)->RE_CCP,1,2) == "17"
					cCustoDesc := "REPUBLICAS"
				Case substr((_cAlias)->RE_CCP,1,2) == "19"
					cCustoDesc := "BALANCAS"
				Case substr((_cAlias)->RE_CCP,1,4) == "1303"
					cCustoDesc := "MANUTENCAO"
			EndCase
			
			cFilDe 	 := (_cAlias)->RE_FILIALP  
			cMatDe   := (_cAlias)->RE_MATP
			cCCDe	 := (_cAlias)->RE_CCP
			cDepart  := (_cAlias)->RE_DEPTOP
			cFilPer  := Alltrim(cFilDe)
			
			aadd(aCC,{(_cAlias)->RE_CCP, cCustoDesc, 0 })
			lFim := .T. 
		ELSEIf cAnoMesRef < SUBSTR((_cAlias)->RE_DATA,1,6)
			If !fExistTransf(cFilDe, cMatDe, dDataRef, cAnoMesRef)
				aCC :={}
				cCustoDesc := Posicione("CTT",1,xFilial("CTT")+(_cAlias)->RE_CCD,"CTT_DESC01") 
				cDepart    := (_cAlias)->RE_DEPTOD
				cFilPer    := alltrim((_cAlias)->RE_FILIALP)
				Do Case
					Case substr((_cAlias)->RE_CCD,1,2) == "15"
						cCustoDesc := "PRACA DE PEDAGIO"
					Case substr((_cAlias)->RE_CCD,1,2) == "16"
						cCustoDesc := "SAUS"
					Case substr((_cAlias)->RE_CCD,1,2) == "17"
						cCustoDesc := "REPUBLICAS"
					Case substr((_cAlias)->RE_CCD,1,2) == "19"
						cCustoDesc := "BALANCAS"
					Case substr((_cAlias)->RE_CCP,1,4) == "1303"
						cCustoDesc := "MANUTENCAO"
				EndCase
				aadd(aCC,{(_cAlias)->RE_CCD, cCustoDesc, 0})
				lFim := .T. 
			Endif
		Elseif cAnoMesRef == SUBSTR((_cAlias)->RE_DATA,1,6) 
			aCC :={}
			cCustoDesc := Posicione("CTT",1,xFilial("CTT")+(_cAlias)->RE_CCP,"CTT_DESC01") 
			cDepart    := (_cAlias)->RE_DEPTOP
			cFilPer    := alltrim((_cAlias)->RE_FILIALP)
			Do Case
				Case substr((_cAlias)->RE_CCP,1,2) == "15"
					cCustoDesc := "PRACA DE PEDAGIO"
				Case substr((_cAlias)->RE_CCP,1,2) == "16"
					cCustoDesc := "SAUS"
				Case substr((_cAlias)->RE_CCP,1,2) == "17"
					cCustoDesc := "REPUBLICAS"
				Case substr((_cAlias)->RE_CCP,1,2) == "19"
					cCustoDesc := "BALANCAS"
				Case substr((_cAlias)->RE_CCP,1,4) == "1303"
					cCustoDesc := "MANUTENCAO"
			EndCase
			aadd(aCC,{(_cAlias)->RE_CCP, cCustoDesc, 0 })
			lFim := .T.
		EndIf
		
	Else
		If empty(cCustoDesc)
			aCC :={}
			cCustoDesc := Posicione("CTT",1,xFilial("CTT")+QRY->CTT_CUSTO,"CTT_DESC01") 
			cDepart    := QRY->RA_DEPTO
			cFilPer    := alltrim(QRY->RA_FILIAL)
			Do Case
				Case substr(QRY->CTT_CUSTO,1,2) == "15"
					cCustoDesc := "PRACA DE PEDAGIO"
				Case substr(QRY->CTT_CUSTO,1,2) == "16"
					cCustoDesc := "SAUS"
				Case substr(QRY->CTT_CUSTO,1,2) == "17"
					cCustoDesc := "REPUBLICAS"
				Case substr(QRY->CTT_CUSTO,1,2) == "19"
					cCustoDesc := "BALANCAS"
				Case substr(QRY->CTT_CUSTO,1,4) == "1303"
					cCustoDesc := "MANUTENCAO"
			EndCase
			aadd(aCC,{QRY->CTT_CUSTO, cCustoDesc, 0 })		 
			//aadd(aCC,{QRY->CTT_CUSTO, QRY->CTT_DESC01})
		Endif
		lFim := .T.
	EndIf
	
	(_cAlias)->(dbCloseArea())	
	
EndDo

SRA->( dbSeek(  ALLTRIM(cFilDe) + cMatDe ) ) 
cCodFun := fRetFUN( ALLTRIM(cFilDe), cMatDe, dUltDia )
nVlrSal := fBuscaSal(dUltDia) 

If nVlrSal > 0 .AND. nVlrSal <= SRA->RA_SALARIO

	cTab := If(cFolMes == MesAno(dUltDia),"SRC","SRD")
	_cQry := "SELECT  SUM("+SUBSTR(cTab,2,2)+"_HORAS) DIAS , SUM("+SUBSTR(cTab,2,2)+"_VALOR) SALARIO "+chr(13)+chr(10)
	_cQry += "  FROM "+retsqlname(cTab)+" "+chr(13)+chr(10)
	_cQry += "WHERE D_E_L_E_T_ = ' '"+chr(13)+chr(10)
	_cQry += "AND "+SUBSTR(cTab,2,2)+"_FILIAL = '"+ alltrim(cFilDe)  +"' "+chr(13)+chr(10)         
	_cQry += "AND "+SUBSTR(cTab,2,2)+"_MAT    = '"+ cMatDe  +"' "+chr(13)+chr(10)
	If cFolMes == MesAno(dUltDia)
		_cQry += "AND SUBSTRING("+SUBSTR(cTab,2,2)+"_DATA,1,6) = '"+ MesAno(dUltDia) +"' "+chr(13)+chr(10)         
	Else
		_cQry += "AND "+SUBSTR(cTab,2,2)+"_DATARQ = '"+ MesAno(dUltDia) +"' "+chr(13)+chr(10)         
	Endif
	_cQry += "AND "+SUBSTR(cTab,2,2)+"_PD     = '010' "+chr(13)+chr(10)         
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,_cQry),"SAL",.F.,.T.)
	If SAL->(!Eof()) .and. SAL->DIAS >= 30
//		nVlrSal := IF(SAL->SALARIO > nVlrSal, SAL->SALARIO, nVlrSal)
		nVlrSal := IF(SAL->SALARIO > 0 , SAL->SALARIO, nVlrSal)
		aCC[1][3] := nVlrSal
	Else
		aCC[1][3] := nVlrSal
	EndIf 
	
	SAL->(dbCloseArea())

Endif

Return aCC


Static Function fExistTransf(cFilD, cMatD, dDataRef)
Local lRet := .f.

_cQry := "SELECT * "+chr(13)+chr(10)
_cQry += "  FROM "+retsqlname("SRE")+" "+chr(13)+chr(10)
_cQry += "WHERE D_E_L_E_T_ = ' '"+chr(13)+chr(10)
_cQry += "AND RE_EMPP    = '"+ cEmpAnt +"' "+chr(13)+chr(10)         
_cQry += "AND RE_FILIALP = '"+ cFilD   +"' "+chr(13)+chr(10)         
_cQry += "AND RE_MATP    = '"+ cMatD   +"'"+chr(13)+chr(10)         
_cQry += "AND RE_DATA <  '"+DTOS(dDataRef)+"'"+chr(13)+chr(10)
_cQry += "ORDER BY RE_DATA DESC"
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,_cQry),"TRN",.F.,.T.) 
If TRN->(!Eof())
	lRet := .t.
Endif
TRN->(dbCloseArea())	
Return lRet



Static Function fRetFUN( cFilFun, cMatFun, dDataRef )
Local cCodFunc := ""
aRecno :={}
If SR7->( dbSeek( cFilFun + cMatFun ) ) 
  
	While SR7->(!EOF()) .and. MesAno(SR7->R7_DATA)	<= MesAno(dDataRef) .AND. SR7->R7_FILIAL ==	cFilFun .AND. SR7->R7_MAT == cMatFun							
		AADD(aRecno, {DTOS(SR7->R7_DATA), strzero(SR7->(Recno()),10) , SR7->R7_FUNCAO, SR7->R7_DESCFUN }) 
		SR7->(dbSkip())
	EndDo 

	If Len(aRecno) > 0 
		aSort( aRecno,,,{ |x,y| x[1] + x[2] < y[1] + y[2]  } ) 
		nPos 		:= Len( aRecno ) 
		cCodFunc 	:= aRecno[nPos,3]+ space(1)
	Endif

Endif

cCodFunc 	:= IF(!EMPTY(cCodFunc)   ,cCodFunc  , "" )

Return cCodFunc





Static Function SPCPR06Excel()
Local oFWMSExcel := FWMSExcel():New()
Local oMsExcel
Local aCells
Local cType
Local cColumn
Local cFile
Local cFileTMP
Local cPicture
Local lTotal
Local nRow
Local nRows
Local nField
Local nFields
Local nAlign
Local nFormat
Local uCell  
Local cVlrCpo   := ""
Local _aHeadXls :={}
Local cTipRel    := Iif(nLayout==1,"por Diretoria - "+cAno+" - ",if(nLayout==2,"Detalhado - "+cAno+" - ","por Nivel - "+cAno+" - "))
Local cWorkSheet := cAno
Local cTable     := "Relacaoo de Funcionarios " + cTipRel + ""+DtoC(Date())+" as "+Time()
Local lTotalize  := .F.
Local lPicture   := .F.

dbSelectArea("TRB")
TRB->(dbGoTop())

IF nLayout == 1 // diretoria
	_aHeadXls := {" ","Diretor Adm e finaceiro","Diretor de engenharia","Diretor de operacoes",'Diretor presidente','Total soma de salario', "Total contagem de funcao"}
elseif nLayout == 2 // detalhado
	_aHeadXls := {"Filial","Matricula","Nome completo","Data admis.","Localidade","Funcao","Diretoria","Salario"}
else // por nivel
	_aHeadXls := {"Cargos","Qtd jan.","Salario jan.","Qtd fev.","Salario fev.","Qtd mar.","Salario mar.","Qtd abr.","Salario abr.","Qtd mai.","Salario mai.",;
	"Qtd jun.","Salario jun.","Qtd jul.","Salario jul.","Qtd ago.","Salario ago.","Qtd set.","Salario set.","Qtd out.","Salario out.",;
	"Qtd nov.","Salario nov.","Qtd dez.","Salario dez."}
endif


nAdmSalTot := 0
nEngSalTot := 0
nOpeSalTot := 0
nPreSalTot := 0

nFunTot := 0  
nSalTot := 0

While !TRB->(Eof())

	IncProc("Lendo tabela temporaria... ")
	
	IF nLayout == 1 // diretoria
		
		
		Do Case 
			Case TRB->DIRETORIA == "001" // Administrativo / Financeiro
				aAdd(_aColsXls,{TRB->DESC_CC,TRB->TOT_SAL,0,0,0,TRB->TOT_SAL,TRB->TOT_FUN})
				nAdmSalTot += TRB->TOT_SAL
			Case TRB->DIRETORIA == "002" // Engenharia
				aAdd(_aColsXls,{TRB->DESC_CC,0,TRB->TOT_SAL,0,0,TRB->TOT_SAL,TRB->TOT_FUN})
				nEngSalTot += TRB->TOT_SAL
			Case TRB->DIRETORIA == "003" // Operacional
				aAdd(_aColsXls,{TRB->DESC_CC,0,0,TRB->TOT_SAL,0,TRB->TOT_SAL,TRB->TOT_FUN})
				nOpeSalTot += TRB->TOT_SAL
			Case TRB->DIRETORIA == "004" // Presidente
				aAdd(_aColsXls,{TRB->DESC_CC,0,0,0,TRB->TOT_SAL,TRB->TOT_SAL,TRB->TOT_FUN})
				nPreSalTot += TRB->TOT_SAL
			Otherwise
				aAdd(_aColsXls,{TRB->DESC_CC,0,0,0,0,TRB->TOT_SAL,TRB->TOT_FUN})
		EndCase
		
		nFunTot	+= TRB->TOT_FUN	
		nSalTot += TRB->TOT_SAL

	elseif nLayout == 2 // detalhado

		aAdd(_aColsXls,{TRB->FILIAL ,TRB->MATRICULA,TRB->NOME,TRB->ADMISSAO,TRB->CCUSTO,TRB->FUNCAO,TRB->DIRETORIA,TRB->SALARIO})

	elseif nLayout == 3 // Layout por nivel

		aAdd(_aColsXls,{TRB->CARGO , ;
						TRB->T_JAN_QTD, TRB->T_JAN_SAL, ;
						TRB->T_FEV_QTD, TRB->T_FEV_SAL, ;
						TRB->T_MAR_QTD, TRB->T_MAR_SAL, ;
						TRB->T_ABR_QTD, TRB->T_ABR_SAL, ;
						TRB->T_MAI_QTD, TRB->T_MAI_SAL, ;
						TRB->T_JUN_QTD, TRB->T_JUN_SAL, ;
						TRB->T_JUL_QTD, TRB->T_JUL_SAL, ;
						TRB->T_AGO_QTD, TRB->T_AGO_SAL, ;
						TRB->T_SET_QTD, TRB->T_SET_SAL, ;
						TRB->T_OUT_QTD, TRB->T_OUT_SAL, ;
						TRB->T_NOV_QTD, TRB->T_NOV_SAL, ;
						TRB->T_DEZ_QTD, TRB->T_DEZ_SAL })

	endif


	TRB->(DbSkip())
	
End


IF nLayout == 1 // Adiciona o totalizador
	aAdd(_aColsXls,{"Total Geral R$",nAdmSalTot,nEngSalTot,nOpeSalTot,nPreSalTot,nSalTot,nFunTot})
ENDIF


If Len(_aColsXls) > 0
	
	BEGIN SEQUENCE
	
	oFWMSExcel:AddworkSheet(cWorkSheet)
	oFWMSExcel:AddTable(cWorkSheet,cTable)
	
	nFields := Len( _aHeadXls )
	For nField := 1 To nFields
		cType   := "C"
		cVlrCpo := _aColsXls[1][nField]
		If nField == 7 .and. nLayout == 1 // Formatar quantidade, somente para o layout 1
			cVlrCpo := Transform(cVlrCpo,"@E 999999")
			cType   := ValType(cVlrCpo)
			nAlign  := IF(cType=="C",3,IF(cType=="N",3,2))
			nFormat := IF(cType=="D",4,IF(cType=="N",2,1))
		Else
			cType   := ValType(cVlrCpo)
			nAlign  := IF(cType=="C",1,IF(cType=="N",3,2))
			nFormat := IF(cType=="D",4,IF(cType=="N",2,1))
		Endif
		cColumn := _aHeadXls[nField]
		lTotal  := .F. // ( lTotalize .and. cType == "N" )
		oFWMSExcel:AddColumn(@cWorkSheet,@cTable,@cColumn,@nAlign,@nFormat,@lTotal)
	Next nField
	
	oFWMSExcel:CBGCOLOR2LINE := '#FFFFFF'
	oFWMSExcel:CBGCOLORLINE  := '#FFFFFF'
	
	aCells := Array(nFields)
	nRows  := Len( _aColsXls )
	For nRow := 1 To nRows
		IncProc("Gerando planilha.. [Linha: "+TRANSFORM(nRow,"@E 999999")+"]")
		For nField := 1 To nFields
			uCell := _aColsXls[nRow][nField]
			If nField == 7 .and. nLayout == 1 
				uCell := Transform(_aColsXls[nRow][nField],"@E 999999")
			Endif
			If Valtype(uCell) == "D" .AND. EMPTY(uCell)
				aCells[nField] := space(8)
			Else
				aCells[nField] := uCell
			Endif
		Next nField
		oFWMSExcel:AddRow(@cWorkSheet,@cTable,aClone(aCells))
	Next nRow
	oFWMSExcel:Activate()
	
	cFile := ( CriaTrab( NIL, .F. ) + ".xls" )
	
	While File( cFile )
		cFile := ( CriaTrab( NIL, .F. ) + ".xls" )
	End While
	
	oFWMSExcel:GetXMLFile( cFile )
	oFWMSExcel:DeActivate()
	
	IF .NOT.( File( cFile ) )
		MsgStop("Falha ao tentar criar arquivo "+cFile)
		cFile := ""
		BREAK
	EndIF
	
	mv_par14 := AllTrim(mv_par14)
	if SubStr(mv_par14,Len(mv_par14),1) <> '\'
		mv_par14 += '\'
	endif

	cFileTMP := ( mv_par14 + cFile )
	IF .NOT.( __CopyFile( cFile , cFileTMP ) )
		MsgStop("Falha ao tentar salvar arquivo em "+mv_par14)
		fErase( cFile )
		cFile := ""
		BREAK
	EndIF
	
	fErase( cFile )
	
	cFile := cFileTMP
	
	IF .NOT.( File( cFile ) )
		MsgStop("Falha ao tentar salvar arquivo em "+mv_par14)
		cFile := ""
		BREAK
	EndIF
	
	IF .NOT.( ApOleClient("MsExcel") )
		MsgStop("Falha ao tentar abrir arquivo "+cFile+". Excel não instalado!")
		BREAK
	EndIF
	
	oMsExcel:= MsExcel():New()
	oMsExcel:WorkBooks:Open( cFile )
	oMsExcel:SetVisible( .T. )
	oMsExcel:= oMsExcel:Destroy()
	END SEQUENCE
	
	oFWMSExcel := FreeObj( oFWMSExcel )
	
else
	MsgInfo("Não há dados para serem impressos!","VERIFIQUE OS PARAMETROS")
	
endif

Return





Static Function ValPer01()

dbSelectArea("SX1")
dbSetOrder(1)
cPerg 	:=	PADR(cPerg,10)

putSx1(     cPerg,"01","Filial De?"			,"."     ,"."       ,"mv_CH1","C",02,0,0,"G","","SM0","","","MV_PAR01","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"02","Filial Ate?"		,"."     ,"."       ,"mv_CH2","C",02,0,0,"G","","SM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"03","Diretoria de?"		,"."     ,"."       ,"mv_CH3","C",03,0,0,"G","","ZW","","","MV_PAR03","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"04","Diretoria Ate?"		,"."     ,"."       ,"mv_CH4","C",03,0,0,"G","","ZW","","","MV_PAR04","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"05","Funcao De?"			,"."     ,"."       ,"mv_CH5","C",04,0,0,"G","","SRJ","","","MV_PAR05","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"06","Funcao Ate?"		,"."     ,"."       ,"mv_CH6","C",04,0,0,"G","","SRJ","","","MV_PAR06","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"07","Dpto De?"			,"."     ,"."       ,"mv_CH7","C",09,0,0,"G","","SQB","","","MV_PAR07","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"08","Dpto Ate?"			,"."     ,"."       ,"mv_CH8","C",09,0,0,"G","","SQB","","","MV_PAR08","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"09","C. custo De?"		,"."     ,"."       ,"mv_CH9","C",09,0,0,"G","","CTT","","","MV_PAR09","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"10","C. custo Ate?"		,"."     ,"."       ,"mv_CHa","C",09,0,0,"G","","CTT","","","MV_PAR10","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"11","Layout Impressao?"	,"."     ,"."       ,"mv_CHb","N",01,0,0,"C","","","","","MV_PAR11","Diretoria","Diretoria","Diretoria","","Detalhado","Detalhado","Detalhado","Nivel Cargo","Nivel Cargo","Nivel Cargo","","","","","","")
putSx1(     cPerg,"12","Ano?"				,"."     ,"."       ,"mv_CHc","C",04,0,0,"G","","","","","MV_PAR12","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"13","Mes?"				,"."     ,"."       ,"mv_CHd","C",02,0,0,"G","","","","","MV_PAR13","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"14","Salvar Em?"         ,"."     ,"."       ,"mv_CHE","C",50,0,0,"G","","DIR","","","MV_PAR14","","","","","","","","","","","","","","","","")

Return
