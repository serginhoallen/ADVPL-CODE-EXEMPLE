#include "totvs.ch"
#INCLUDE "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CRFUN034 ³ Autor ³ Diego Bueno           ³ Data ³ 13/07/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com.br             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatório para consulta da escala de trabalho.             ³±±
±±³          ³                                      			          ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Relatorios / Especificos / Escala de Trabalho              ³±±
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

// cOpcao CONSULTA é utilizado no programa CGPEA003 - Cálculo dias de Benefícios
User function CRFUN034(cOpcao,cFilialDe,cFilialAte,cMatriDe,cMatriAte,cCcDe,cCcAte,dDataIni,dDataFim) 

Private _aColsXls 	:= {}
////////////////////////////////////////////////////////////////////////
///Cria as perguntas no SX1
////////////////////////////////////////////////////////////////////////
Private cPerg       := "CRFUN034"
Default cOpcao		:= 'RELATORIO'  // RELATORIO ou CONSULTA

ValPerg()

if cOpcao == 'RELATORIO' 
	if !Pergunte(cPerg,.T.)
		return(_aColsXls)
	endif
elseif cOpcao == 'CONSULTA'
	Default cFilialDe     	:= ''
	Default	cFilialAte    	:= ''
	Default	cMatriDe  	 	:= ''
	Default	cMatriAte   	:= ''
	Default	cCcDe			:= ''
	Default	cCcAte			:= ''
	Default	dDataIni        := StoD('')
	Default	dDataFim        := StoD('')	
else      
	MsgStop("Opção Inválido!") 
	if cOpcao == 'CONSULTA'	
		conout("CRFUN034 => Opção InválidA!") 			
	endif
	return(_aColsXls)
endif

DbSelectArea("SR6")
SR6->(DbSetOrder(1))

Private cSemana    	:= Space( GetSx3Cache( "PJ_SEMANA" , "X3_TAMANHO" ) )
Private cSequencia	:= IIF( Empty( cSemana ) , StrZero( 01 , GetSx3Cache( "PJ_SEMANA" , "X3_TAMANHO" ) ) , cSemana )
Private cFilSR6		:= SR6->R6_FILIAL
Private cTnoSR6		:= SR6->R6_TURNO
Private aTabCalend	:= {}
Private aTabPadrao	:= {}
Private _aHeadXls 	:= {}
Private cFilRegra   := ''				//-- Filial para uso na consulta do arquivo Regra
Private cEol        := chr(13)+chr(10)

if cOpcao == 'RELATORIO' 
	
	cFilialDe     	:= MV_PAR01
	cFilialAte    	:= MV_PAR02
	cMatriDe  	 	:= MV_PAR03
	cMatriAte   	:= MV_PAR04
	cCcDe			:= MV_PAR05
	cCcAte			:= MV_PAR06
	dDataIni        := MV_PAR07
	dDataFim        := MV_PAR08
endif	
// Traz os funcionarios conforme as perguntas

DbSelectArea("ZPO")
ZPO->(DbSetOrder(1))
If ! ZPO->(DbSeek(xFilial("ZPO") + DtoS(dDataIni) + DtoS(dDataFim) ) )
	MsgInfo("Data de início e fim inválidas! Informe um período do ponto válido.","PARAMETROS INVALIDOS")
	if cOpcao == 'CONSULTA'	
		conout("CRFUN034 => Data de início e fim inválidas! Informe um período do ponto válido.") 			
	endif
	return(_aColsXls)
Endif

if Empty((mv_par11)) .And. cOpcao <> 'CONSULTA'	
	MsgInfo("Informe o caminho onde será salvo a Planilha!","PARAMETROS INVALIDOS")
	return(_aColsXls)
endif

cQuery:="SELECT SRA.RA_FILIAL FILIAL, SRA.RA_MAT MATRICULA, SRA.RA_NOME NOME,SRA.RA_TNOTRAB TURNO,SRA.RA_CC CC, SRA.RA_SEQTURN SEQ, SRA.RA_XESCALA "
cQuery+= "FROM "+RetSqlName("SRA")+" SRA"+cEOL
cQuery+="WHERE SRA.D_E_L_E_T_ <> '*'"+cEOL
cQuery+="AND SRA.RA_FILIAL BETWEEN '"+cFilialDe+"' AND  '"+cFilialAte+"'"+cEOL                               
cQuery+="AND SRA.RA_MAT BETWEEN '"+cMatriDe+"' AND '"+cMatriAte+"'"+cEOL
cQuery+="AND SRA.RA_DEMISSA = ' ' "+cEOL
cQuery+="AND SRA.RA_CC BETWEEN '"+cCcDe+"' AND '"+cCcAte+"'"+cEOL             
cQuery+="ORDER BY SRA.RA_MAT"+cEOL
cQuery := ChangeQuery(cQuery)

if Select("TMP1") > 0
	TMP1->(DbCloseArea())
endif

TcQuery cQuery New Alias "TMP1" // Cria uma nova area com o resultado do query

//MemoWrite("C:\temp\CRFUN0341.sql",cQuery)

// Verifica qual o turno atual, caso ele não tenha trocado de turno ainda considerar o turno que está na SRA

if ! tmp1->(eof())
	// Adiciona cabeçalho planilha
	_aHeadXls := {"Matrícula","Nome do Colaborador","Data referência", "Dia da semana","Desc.Turno","Legenda dia","Hora","Marcação tipo", "Turno", "Sequência","Escala Específica","Ordem","Centro de Custo","Hrs. trab"}
	//_aHeadxls := {'1','2',	'3',	'4',	'5',	'6',	'7',	'8',	'9',	'10',	'11',	'12',	'13',	'14',	'15',	'16',	'17',	'18',	'19',	'20',	'21',	'22',	'23',	'24',	'25',	'26',	'27',	'28',	'29',	'30',	'31',	'32',	'33',	'34',	'35',	'36',	'37',	'38',	'39',	'40',	'41',	'42',	'43',	'44',	'45',	'46',	'47',	'48',	'49',	'50',	'51',	'52','53','54','55'}
endif

Processa( {|| fCalcula(cOpcao,cFilialDe,cFilialAte,cMatriDe,cMatriAte,cCcDe,cCcAte,dDataIni,dDataFim) }, "Aguarde...", "Calculando escalas conforme turno do colaborador...",.F.)

if cOpcao == 'RELATORIO'
	Processa( {|| SPCPR34Excel() }, "Aguarde...", "Gerando planilha eletrônica com as informações...",.F.)	
endif

TMP1->(DbCloseArea())

return(_aColsXls)


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  fCalcula       ºAutor ³Diego Bueno      º Data ³  25/08/2016 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Calcula escala conforme calendario.                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Concebra                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fCalcula(cOpcao,cFilialDe,cFilialAte,cMatriDe,cMatriAte,cCcDe,cCcAte,dDataIni,dDataFim)

Local dBkpDataBase := dDataBase
Local cFRegra	   := ''   
Local lTrbFeriado  :=.F.
Local cTipodia 	   := ''  

Local n1 := 1

ProcRegua(RecCount())
While ! tmp1->(eof())

	IncProc("Processando matrícula: " + TMP1->MATRICULA)
	

	DbSelectArea("ZPO")
	ZPO->(DbSetOrder(1))
	If ! ZPO->(DbSeek(xFilial("ZPO") + DtoS(dDataIni) ) ) 
		MsgInfo("Data início e fim inválidas! Informe um período do ponto válido.","PARAMETROS INVALIDOS")
		if cOpcao == 'CONSULTA'	
			conout("CFRUN034 => Data início e fim inválidas! Informe um período do ponto válido.") 			
		endif
		return(_aColsXls)
	Endif
	
	while  !ZPO->(EOF()) .And. ZPO->ZPO_FILIAL == xFilial("ZPO") .And. DtoS(ZPO->ZPO_DATAFI) <= DtoS(dDataFim)
	
		cQuery:="SELECT MAX(PF_DATA)DAT,PF_TURNOPA TURNO,PF_SEQUEPA SEQ, PF_ESCALAP "+cEOL
		cQuery+="FROM "+RetSqlName("SPF")+" SPF"+cEOL
		cQuery+="WHERE SPF.D_E_L_E_T_ <> '*'"+cEOL
		cQuery+="AND SPF.PF_MAT = '"+TMP1->MATRICULA+"' AND SPF.PF_DATA <= '" + DtoS(ZPO->ZPO_DATAFI) + "' "+cEOL
		cQuery+="GROUP BY PF_TURNOPA,PF_SEQUEPA,PF_ESCALAP"+cEOL
		cQuery+="ORDER BY MAX(PF_DATA)DESC,PF_TURNOPA,PF_SEQUEPA"+cEOL
		
		if Select("TMP2") > 0 
			TMP2->(DbCloseArea())
		endif
		
		TcQuery cQuery New Alias "TMP2" // Cria uma nova area com o resultado do query
		
		//	MemoWrite("C:\temp\CRFUN0342.sql",cQuery)
		
		if ! TMP2->(EOF())
			cTnoSR6   := tmp2->turno 
			cSequencia:= tmp2->seq
			cEscala	  := tmp2->PF_ESCALAP
		else
			cTnoSR6 	:= tmp1->turno 
			cSequencia  := tmp1->seq	
			cEscala	    := tmp1->RA_XESCALA	
		endif
		
		TMP2->(DbCloseArea())
		
		aTabPadrao := { }
		aTabCalend := { }
	
		SR6->(DbSeek(XFILIAL("SR6")+cTnoSR6))
		
		dDataBase := dBkpDataBase
		
		dDataBase := ZPO->ZPO_DATAIN //dDataIni // Consultar conforme período
	
		// Carrega o Calendario do Periodo Para o Funcionario          
		cFilRegra:= fFilFunc("SPA") 
		DbSelectArea("SRA")
		SRA->(DBSetOrder(1))
		
		IF SRA->(DbSeek(TMP1->FILIAL+TMP1->MATRICULA)) .And. SRA->( !CriaCalend(	ZPO->ZPO_DATAIN		,;	//01 -> Periodo Inicial
								ZPO->ZPO_DATAFI		,;	//02 -> Periodo Final
								SRA->RA_TNOTRAB	,;	//03 -> Turno de Trabalho
								SRA->RA_SEQTURN	,;	//04 -> Sequencia de Turno
								@aTabPadrao	,;		//05 -> Tabela de Horario Padrao
								@aTabCalend	,;		//06 -> Calendario de Marcacoes
								SRA->RA_FILIAL	,;	//07 -> Filial 							
								SRA->RA_MAT		,;	//08 -> Matricula
								SRA->RA_CC		,;	//09 -> Centro de Custo
						   		NIL			,;		//10 -> Array com as Trocas de Turno
								NIL			,;		//11 -> Array com Todas as Excecoes do Periodo
								NIL			,;		//12 -> Se executa Query para a Montagem da Tabela Padrao
								.T.			;		//13 -> Se executa a funcao se sincronismo do calendario
							  );
				 )
			Help(' ',1,'TPADNCAD') 
	       
		EndIF        
	
		dDataBase := dBkpDataBase // Restaura backp da data base
		
		SR6->(DbSeek(XFILIAL("SR6")+cTnoSR6))
			
		//Adiciona as linhas da planilha
		for n1:=1 to len(aTabCalend)
		     
	IF		 aTabCalend[n1,1] == StoD('20170228')
		pagar := ""
	endif
		
			    //-- Verifica se funcionario Trabalha em Feriado
		    If cfRegra <> ( cFilRegra + aTabCalend[ n1 , 23 ] )
		       cFRegra		:= ( cFilRegra + aTabCalend[ n1 , 23 ]  )
		       lTrbFeriado	:= u_GetTrbFer( cFilRegra , aTabCalend[ n1 , 23 ] )   
			Endif
		
		    // *** Verifica Tipo Dia ***
		    //-- Se Feriado 
		         //-- Se Excecao
		              //Tipo Dia
		         //--Senao Excecao     
			         //-- Se NaoTrabalha Feriado
			         //   Tipo dia  = "Feriado"
			         //---Senao NaoTrabalha Feriado
			         //   Tipo dia     
			         //-- Fim se Nao Trabalha Feriado
		         //-- Fim se Escecao
		    //Senao
		    //   Tipo Dia
		    //-- Fim se Feriado
		    
			cTipoDia	:= IF( aTabCalend[ n1 , 19 ] , IF(  aTabCalend[ n1 , 10 ]  == "E" , aTabCalend[ n1 , 06 ] , IF(!lTrbFeriado,"F",aTabCalend[ n1 , 06 ] ) ) , aTabCalend[ n1 , 06 ] )                  
			
			// Tipo do dia de trabalho
			if cTipoDia == 'S'
				cLegenDia := 'Trabalhado'
			elseif cTipoDia == 'C'
				cLegenDia := 'Compensado'
			elseif cTipoDia == 'F'  
					Do Case				
					
					Case aTabCalend[ n1 , 36 ] == 'S' .And. lTrbFeriado
					 	cLegenDia := 'Trabalhado em dia de Feriado' 
//					Case aTabCalend[ n1 , 36 ] == 'C' 
//					 	cLegenDia := aTabCalend[ n1 , 36 ] + ' - Feriado em dia Compensado' 
//					Case aTabCalend[ n1 , 36 ] == 'D' 
//					 	cLegenDia := aTabCalend[ n1 , 36 ] + ' - Feriado em dia de DSR' 
//					Case aTabCalend[ n1 , 36 ] == 'F' 
//					 	cLegenDia := 'Feriado' 
					Otherwise
						cLegenDia := 'Feriado'				
					EndCase									
				
			elseif cTipoDia == 'D'
				cLegenDia := 'DSR'
			elseif cTipoDia == 'N'
				if u_fEstaAsfatado(SRA->RA_FILIAL, SRA->RA_MAT, aTabCalend[n1,1])[1]
					Do Case				
										
					/***
						Sempre manter o caracter aTabCalend[ n1 , 36 ] na primeira posicao da legenda de afastados.
						É utilizada na comparacao por outros programa que envoquem CRFUN034					
					*/
					
					Case aTabCalend[ n1 , 36 ] == 'S' 
					 	cLegenDia := aTabCalend[ n1 , 36 ] + ' - Afastado em dia de Trabalho' 
					Case aTabCalend[ n1 , 36 ] == 'C' 
					 	cLegenDia := aTabCalend[ n1 , 36 ] + ' - Afastado em dia Compensado' 
					Case aTabCalend[ n1 , 36 ] == 'D' 
					 	cLegenDia := aTabCalend[ n1 , 36 ] + ' - Afastado em dia de DSR' 
					Case aTabCalend[ n1 , 36 ] == 'F' 
					 	cLegenDia := aTabCalend[ n1 , 36 ] + ' - Afastado em dia de Feriado' 
					Otherwise
						cLegenDia := aTabCalend[ n1 , 36 ] + ' - Afastado'				
					EndCase					 
				else
													
					Do Case	
						Case aTabCalend[ n1 , 10 ] == 'E' .And. "FERIADO MUNICIPAL" $ aTabCalend[ n1 , 11 ] 
							cLegenDia := aTabCalend[ n1 , 10 ] + ' - Trabalhado - FERIADO MUNICIPAL'
						Otherwise
							cLegenDia := 'NAO Trabalhando'
					EndCase
				endif
			else
				cLegenDia := ' '		
			endif
			
			if DtoS( aTabCalend[n1,1] ) >= DtoS(SRA->RA_ADMISSA)
				aAdd(_aColsXls,{TMP1->MATRICULA,TMP1->NOME,aTabCalend[n1,1],DIASEMANA(aTabCalend[n1,1]),SR6->R6_DESC,cLegenDia,cValToChar(aTabCalend[n1,3])+":00",aTabCalend[n1,4]+" - "+substr(aTabCalend[n1,4],1,1)+"a. "+iif(substr(aTabCalend[n1,4],2,1) == "E","Entrada","Saida"),SR6->R6_TURNO,aTabCalend[n1,8],cEscala,aTabCalend[n1,2],TMP1->CC,cValToChar(aTabCalend[n1,7])+":00"})
			endif	

		next
				
		ZPO->(DbSkip())
	
	end
	
	tmp1->(dbskip())
	
enddo

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  SPCPR34Excel   ºAutor ³Diego Bueno      º Data ³  20/03/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera a impressão em planilha eletronica.                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Concebra                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SPCPR34Excel()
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
Local cQuery 	:= ""

Local cWorkSheet := "Consulta da escala de trabalho em "+DtoC(Date())+" as "+Time()
Local cTable     := cWorkSheet
Local lTotalize  := .F.
Local lPicture   := .F.

If Len(_aColsXls) > 0
	
	BEGIN SEQUENCE
	
	oFWMSExcel:AddworkSheet(cWorkSheet)
	oFWMSExcel:AddTable(cWorkSheet,cTable)
	
	nFields := Len( _aHeadXls )
	For nField := 1 To nFields
		cType   := "C"
		cType := ValType(_aColsXls[1][nField])
		nAlign  := IF(cType=="C",1,IF(cType=="N",3,2))
		nFormat := IF(cType=="D",4,IF(cType=="N",2,1))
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
	
//	cFileTMP := ( GetTempPath() + cFile )
	mv_par11 := AllTrim(mv_par11)
	if SubStr(mv_par11,Len(mv_par11),1) <> '\'
		mv_par11 += '\'
	endif

	cFileTMP := ( mv_par11 + cFile )
	IF .NOT.( __CopyFile( cFile , cFileTMP ) )
		MsgStop("Falha ao tentar salvar arquivo em "+mv_par11)
		fErase( cFile )
		cFile := ""
		BREAK
	EndIF
	
	fErase( cFile )
	
	cFile := cFileTMP
	
	IF .NOT.( File( cFile ) )
		MsgStop("Falha ao tentar salvar arquivo em "+mv_par11)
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
Return( cFile )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ ValPerg()  ³ Autor ³ Diego Bueno               ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Cria perguntas no SX1	                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³                                                                  ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ValPerg()
Local aArea	:= GetArea()
dbSelectArea("SX1")
dbSetOrder(1)

putSx1(     cPerg,"01","Filial De       ?","."     ,"."       ,"mv_CH1","C",02,0,0,"G","","SM0"/**campo para consulta padrao*/,"","","MV_PAR01","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"02","Filial Ate      ?","."     ,"."       ,"mv_CH2","C",02,0,0,"G","","SM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"03","Matricula De    ?","."     ,"."       ,"mv_CH3","C",06,0,0,"G","","SRA","","","MV_PAR03","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"04","Matricula Ate   ?","."     ,"."       ,"mv_CH4","C",06,0,0,"G","","SRA","","","MV_PAR04","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"05","C. Custo De		?","."     ,"."       ,"mv_CH7","C",09,0,0,"G","","CTT","","","MV_PAR05","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"06","C. Custo Ate    ?","."     ,"."       ,"mv_CH8","C",09,0,0,"G","","CTT","","","MV_PAR06","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"07","Data De         ?","."     ,"."       ,"mv_CH9","D",08,0,0,"G","","ZPOINI","","","MV_PAR07","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"08","Data Ate        ?","."     ,"."       ,"mv_CH0","D",08,0,0,"G","","ZPOFIM","","","MV_PAR08","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"09","Turno De        ?","."     ,"."       ,"mv_CHA","C",03,0,0,"G","","SR6","","","MV_PAR09","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"10","Turno Ate       ?","."     ,"."       ,"mv_CHB","C",03,0,0,"G","","SR6","","","MV_PAR10","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"11","Salvar Em       ?","."     ,"."       ,"mv_CHC","C",50,0,0,"G","","GW_DIR","","","MV_PAR11","","","","","","","","","","","","","","","","")

RestArea(aArea)
Return( )     