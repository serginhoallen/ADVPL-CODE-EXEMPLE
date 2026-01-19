#INCLUDE "totvs.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fHorasPrevistas ³ Autor ³ Diego Bueno    ³ Data ³ 04/01/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna horas prevista de escala.                          ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Relatorios / Especificos / Absenteismo                     ³±±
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

User Function fHorasPrevistas(cFilSRD,cMatricula,cPeriodo,lPerPonto)
Local aRetorno   :=  {  0 , 0, 0, 0, ' ' , 0 }
Local nQtd   	 := 0.0
Local cQuery 	 := " "
Local cTnoSR6    := ""
Local cSequencia := ""
Local aTabPadrao := { }
Local aTabCalend := { }
Local dDataIni
Local dDataFim
Local cPerIni    := cPeriodo

/** Calcula Dias de Escala sobre o periodo informado

Estrutura do Array calculado por CRFUN034

{ "Matricula","Colaborador","Data ref.", "Dia da semana","Desc.Turno","Legenda dia",
"Hora","Marcacao tipo", "Turno", "Seq","Ordem","Centro de Custo","Hrs. trab" }

Calcula conforme periodo de ponto

MV_PONMES = 20160515/20160614

Legenda dia
'Trabalhado'
'Compensado'
'Feriado'
'DSR'
*/

Local DataInicio 		:= StoD(cPeriodo + "01")
Local DataFim			:= LastDay(DataInicio)
Local cMesIni 		    := SubStr(DtoS(DataInicio),5,2)
Local cAnoIni 		  	:= SubStr(DtoS(DataInicio),1,4)
Local cFolMesAnterior   := SubStr( DtoS(StoD(cAnoIni+cMesIni+'27') - 30 ) , 1,6)
Local cFolMesPosterior  := SubStr( DtoS(StoD(cAnoIni+cMesIni+'27')  ) , 1,6)
Local dDtIniPriQuinzena := StoD(cFolMesAnterior +'15')
Local dDtFimPriQuinzena := StoD(cFolMesPosterior+'14')
Local dDtIniSegQuinzena := StoD(cFolMesPosterior+'15')
Local dDtFimSegQuinzena := StoD(SubStr( DtoS(StoD(cFolMesPosterior+'01') + 31),1,6)+'14')
Local aEscalaTrabalho   := {}
Local nDiasINSS         := 0
Local nDiasAfastados	:= 0
Local nDiasExcecao		:= 0
Local nDiasEscala		:= 0
Local nDiasFerias       := 0
Local cMotivos          := ''

Default cFilSRD    	    := ''
Default cMatricula      := ''
Default cPeriodo        := ''
Default lPerPonto 		:= .F.

aEscalaTrabalho   := u_CRFUN034('CONSULTA',cFilSRD,cFilSRD,cMatricula,cMatricula,'          ','ZZZZZZZZZZ',dDtIniPriQuinzena,  iif( lPerPonto, dDtFimPriQuinzena, dDtFimSegQuinzena ) )

DbSelectArea("SRA")
SRA->(DbSetOrder(1))
If SRA->(DbSeek(cFilSRD + cMatricula))
	
	DbSelectArea("SR6")
	SR6->(DbSetOrder(1))
	If !SR6->(DbSeek(XFILIAL("SR6") + SRA->RA_TNOTRAB))
		
		MsgInfo("Turno invalido para a matricula " + SRA->RA_MAT)
		Return(aRetorno)
		
	Endif
	
Endif

if ! Empty(cPeriodo) .And. !Empty(cFilSRD) .And. !Empty(cMatricula)
	
	DataInicio	:= iif ( lPerPonto, dDtIniPriQuinzena, DataInicio )
	DataFim 	:= iif ( lPerPonto, dDtFimPriQuinzena, DataFim )
	
	For nI := 1 to Len(aEscalaTrabalho)
		
		//Verifica se ha excecao de dias trabalhados cadastrado para a matricula
		if aEscalaTrabalho[nI,3]  >= DataInicio .And.  aEscalaTrabalho[nI,3] <= DataFim .And. SubStr(aEscalaTrabalho[nI,8],1,2) == '1E'
			
			DbSelectArea("SP2")
			SP2->(DbSetOrder(3)) //P2_FILIAL+P2_MAT+P2_CC+P2_TURNO+DTOS(P2_DATA)+P2_TIPODIA
			
			// Se trabalhado fora da escala
			if SP2->(DbSeek(cFilSRD+SRA->RA_MAT+SPACE(09)+SPACE(03)+DtoS(aEscalaTrabalho[nI,3]) )) ;
				.And. SP2->P2_TRABA == 'C' // Dia foi compensado
				nDiasExcecao++
			endif
			
			// Se Feriado cadastrodo em Excecao
			if SP2->(DbSeek(cFilSRD+SRA->RA_MAT+SPACE(09)+SPACE(03)+DtoS(aEscalaTrabalho[nI,3]) )) ;
				.And. SP2->P2_TRABA == 'N'  ; // Dia foi feriado mas esta na escala do colaborador
				.And. 'FERIADO' $ UPPER(AllTrim(SP2->P2_MOTIVO)) ;
				.And. ( SubStr(aEscalaTrabalho[nI,6],1,1) == 'S' .Or. 'TRABALHADO' $ UPPER(aEscalaTrabalho[nI,6]) )
				nDiasExcecao++												
				nDiasEscala++
			endif
			
			
			// Não precisa verificar no turno pois a regra de apontamento (PA_FERIADO) retorna trabalhado quando colaborador pode trabalhar no feriado
			//	.Or. ( UPPER(aEscalaTrabalho[nI,6]) == 'FERIADO'  .And. SR6->R6_XVRFERI == 'S') ) */ 	// Ou feriado que trabalha na escala
			
			if 'TRABALHADO' $ UPPER(aEscalaTrabalho[nI,6])  //.And. ( ! u_fEstaAsfatado(SRA->RA_FILIAL, SRA->RA_MAT,aEscalaTrabalho[nI,3])[1] )
				nDiasEscala++
			else
				dIniAfas    := Ctod("//")
				dFimAfas    := Ctod("//")
				cTipAfas	  := ''
				aAfasta     := {}
				
				aRet := u_fEstaAsfatado(cFilSRD, SRA->RA_MAT,aEscalaTrabalho[nI,3],'003,004,006,008' )//'O,P,Q')
				
				If SubStr(aEscalaTrabalho[nI,6],1,1) == 'S' .And. "AFASTADO" $ UPPER(aEscalaTrabalho[nI,6])
				
					if aRet[2] $ '003,004,006,008' //'O,P,Q' // Afatastamento por licenca
					
						if aRet[3] 
							nDiasINSS++
						else
							nDiasAfastados++
						endif						
						
					else					
						//S - Afastado em dia de Trabalho					
						aRet := u_fEstaAsfatado(cFilSRD, SRA->RA_MAT,aEscalaTrabalho[nI,3],'001')//,'F') // Férias
					
						If aRet[1] // Afatastamento por Ferias
							nDiasFerias++
						endif
						
					endif	 
	
					if ! (aRet[2] $ cMotivos)
						cMotivos += aRet[2]
					endif				
					
				endif
				
			endif
			
		endif
		
	Next
	
endif

aRetorno := {  nDiasEscala , SR6->R6_XHRSDIA, nDiasAfastados, nDiasFerias, cMotivos, nDiasINSS }

Return( aRetorno )