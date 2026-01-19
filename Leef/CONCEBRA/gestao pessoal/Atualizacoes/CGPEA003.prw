#include "rwmake.ch"
#include "topconn.ch"
#include "protheus.ch"
#include "tbiconn.ch"
#include "tbicode.ch"

/*
  Plano de Migracao=> 
  
  1-Retirar a verba 022 do parametro MV_XPDFALT
  2-Criar tabela SZE
  3


ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CGPEA003 ³ Autor ³ Diego Bueno           ³ Data ³ 20/06/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Faz o calculo dos beneficios conforme escala.              ³±±
±±³          ³                                      			          ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Atualizacoes / Especificos / Beneficios                    ³±±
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

User Function CGPEA003(cFilFunc,cMatricula,DataInicio,DataFim,cReferencia,cFornece,cLojafor,cLayout,nTipoLayout)

Local aArea			  := GetArea()
Local cVerbasFaltas   := GetMV("MV_XPDFALT",,"('416')")
Local cVerbasDevFaltas:= GetMV("MV_XPDDEVF",,"('125')")
Local cVerbasATestados:= GetMV("MV_XPDATES",,"('022')") 
Local lRastreia		  := GetMV("MV_XRASBEN",,.T.)
Local nDiasRetroAfa   := GetMV("MV_XDIASAF",,60) // Dias para serem retroagidos na busca de faltas
Local nTotalMes		  := 0                       
Local nValorUnitario  := 0 // Valor unitario do beneficio             
Local nDiasEscala	  := 0 // Dias Previstos para escala normal, ou seja, sem Afastamentos
Local nDiasEscTRB     := 0 // Dias previstos de trabalho na escala dentro do periodo informado, subtraindo os dias de afastamento 
Local nDiasMesAnt     := 0 // Dias trabalhados na escala no mÍs anterior ao periodo informado        
Local nFaltasMesAnt	  := 0 // Faltas descontadas no em anterior
Local nAtestadosMesAnt:= 0 // Dias de Ausencias por Atestados informado SR8
Local nFolgaTrbMesAnt := 0 // Folgas em que o colaborador trabalhou
Local nDevolMesAnt	  := 0 // Devolucoes de Faltas descontadas indevidamente na folha
Local nDiasExcecao    := 0 // Dias de excecao cadastrado para o funcionario
Local nTotalDias      := 0 // Total de dias calculado
Local nQtdPorDia	  := 0 // Quantidade de ticket/ vales por dia de trabalho
Local nDiasAfastados  := 0 // Total de dias de afastamentos
Local nDiasAfaTRB     := 0 // Total de Dias de Afastamento em dia de tabalho na escala
Local nDiasAbonados   := 0 // Total de dias abonados
Local cFolMes1PontoAnt := ''
Local aEscalaTrabalho := {}
Local cDiasForaDaEscala := ''
Local dIniAfas    	  := Ctod("//")
Local dFimAfas        := Ctod("//")
Local cTipAfas	      := ''
Local aAfasta         := {}
Local lAfast 		  := .F.
Local cTpBen		  := ''
Local nComplemento    := 0
Local nAdiantamento   := 0
Local cCartao		  := ""
Local dMesPosAdm 	  := StoD('')
Local cRefPassada 	  := ""
Local aPeriodoAtestado:= {}

local nGwx := 1
local nI := 1

Default cFilFunc   := '' 
Default cMatricula := ''
Default DataInicio := StoD('')
Default DataFim	   := StoD('')
Default cReferencia:= ''
Default cFornece	:= ''
Default cLojafor	:= ''
Default cLayout		:= ''
Default nTipoLayout:= 0

cMesIni := SubStr(DtoS(DataInicio),5,2)
cAnoIni := SubStr(DtoS(DataInicio),1,4)
cFolMes1PontoAnt :=  SubStr( DtoS(StoD(cAnoIni+cMesIni+'27') - nDiasRetroAfa ), 1,6)
cFolMes2PontoAnt :=  SubStr( DtoS(StoD(cAnoIni+cMesIni+'27') - nDiasRetroAfa - 30 ), 1,6)

/** Calcula Faltas e Devolucoes de Faltas na folha do mes anterior */
cQry:=" SELECT RD_PD, SUM(RD_HORAS) DIAS FROM "+RetSqlName("SRD")
cQry+=" WHERE RD_FILIAL = '"+cFilFunc+"' "
cQry+=" 			AND RD_MAT = '"+cMatricula+"' "
//cQry+=" 			AND RD_TIPO1 = 'D' " // Apenas tipo Dias
cQry+=" 			AND ( RD_PD IN "+cVerbasFaltas+" OR RD_PD IN "+cVerbasDevFaltas+" ) "
cQry+=" 			AND D_E_L_E_T_ <> '*' "
cQry+=" 			AND RD_DATARQ = '"+cFolMes1PontoAnt+"' "
cQry+=" GROUP BY RD_PD "

cQry := ChangeQuery(cQry)

//MemoWrite("C:\temp\CGPEA003a.sql",cQry)

if select("FALTAS") > 0
	FALTAS->(DbCloseArea())
endif

TcQuery cQry New Alias "FALTAS"
TcSetField("FALTAS","DIAS","N",17,2)

While ! FALTAS->(Eof())
    if FALTAS->RD_PD $ cVerbasFaltas
		nFaltasMesAnt += FALTAS->DIAS
    elseif FALTAS->RD_PD $ cVerbasDevFaltas
		nDevolMesAnt  += FALTAS->DIAS
	endif	
	FALTAS->(DbSkip())
End
FALTAS->(DbCloseArea())

/** Calcula ATESTADO na folha do mes anterior CONFRONTANDO COM  DIAS DE AUSENCIAS 
cQry:="  SELECT RD_PD, R8_DATAINI, R8_DATAFIM "  
cQry+="  FROM "+RetSqlName("SRD") + " SRD "
cQry+="  INNER JOIN "+RetSqlName("SR8") + " SR8 ON R8_FILIAL = RD_FILIAL "
cQry+=" 	AND R8_MAT = RD_MAT AND R8_PD = RD_PD "
cQry+=" 	AND SR8.D_E_L_E_T_ = SRD.D_E_L_E_T_ "
cQry+="   WHERE  RD_FILIAL = '"+cFilFunc+"' "
cQry+="   			AND SUBSTRING(R8_DATAINI,1,6) <= RD_DATARQ " 			
cQry+=" 			AND SUBSTRING(R8_DATAFIM,1,6) >= RD_DATARQ	"		
cQry+=" 			AND RD_MAT = '"+cMatricula+"' "
cQry+="   			AND ( RD_PD IN "+cVerbasATestados+" ) "
cQry+="   			AND SRD.D_E_L_E_T_ <> '*'  "
cQry+="   			AND RD_DATARQ = '"+cFolMes2PontoAnt+"' "
 cQry+=" GROUP BY RD_PD ,  R8_DATAINI, R8_DATAFIM "

   Conforme chamado 45315 Qualitor, nao sera checado na folha, apenas na SR8 */

cQry:="  SELECT R8_PD, R8_DATAINI, R8_DATAFIM " 
cQry+="  FROM " + RetSqlName("SR8") + " SR8 " 
cQry+="      WHERE  R8_FILIAL = '"+cFilFunc+"' "

cQry+="     		AND (
cQry+=" 				SUBSTRING(R8_DATAINI,1,6) <= '"+cFolMes1PontoAnt+"' AND SUBSTRING(R8_DATAFIM,1,6) >= '"+cFolMes1PontoAnt+"' 	
cQry+=" 				OR
cQry+=" 				SUBSTRING(R8_DATAINI,1,6) <= '"+cFolMes2PontoAnt+"' AND SUBSTRING(R8_DATAFIM,1,6) >= '"+cFolMes2PontoAnt+"'
cQry+=" 				)	
	
cQry+="    			AND R8_MAT = '"+cMatricula+"' "
cQry+="   			AND ( R8_PD IN "+cVerbasATestados+" ) "
cQry+="      		AND SR8.D_E_L_E_T_ <> '*' "    
cQry+="  GROUP BY R8_PD, R8_DATAINI, R8_DATAFIM " 

cQry := ChangeQuery(cQry)

//MemoWrite("C:\temp\CGPEA003sr8.sql",cQry)

if Select("ATESTADOS") > 0
	ATESTADOS->(DbCloseArea())
endif

TcQuery cQry New Alias "ATESTADOS"

TcSetField("ATESTADOS","R8_DATAINI","D",8,0)
TcSetField("ATESTADOS","R8_DATAFIM","D",8,0)

While ! ATESTADOS->(Eof())
  	  	
  	aAdd(aPeriodoAtestado, { ATESTADOS->R8_DATAINI , ATESTADOS->R8_DATAFIM } )
  	
	ATESTADOS->(DbSkip())
End
ATESTADOS->(DbCloseArea())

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

cMesIni 		  := SubStr(DtoS(DataInicio),5,2)
cAnoIni 		  := SubStr(DtoS(DataInicio),1,4)                 

c022MesAnterior   := SubStr( DtoS(StoD(cAnoIni+cMesIni+'27') - 90 ) , 1,6)
c022MesPosterior  := SubStr( DtoS(StoD(cAnoIni+cMesIni+'27') - 60 ) , 1,6)

cFolMesAnterior   := SubStr( DtoS(StoD(cAnoIni+cMesIni+'27') - 30 ) , 1,6)
cFolMesPosterior  := SubStr( DtoS(StoD(cAnoIni+cMesIni+'27')  ) , 1,6)

dDtIniAtestados   := StoD(c022MesAnterior +'15')
dDtFimAtestados   := StoD(c022MesPosterior+'14') 

dDtIniPriQuinzena := StoD(cFolMesAnterior +'15')
dDtFimPriQuinzena := StoD(cFolMesPosterior+'14') 

dDtIniSegQuinzena := StoD(cFolMesPosterior+'15') 
dDtFimSegQuinzena := StoD(SubStr( DtoS(StoD(cFolMesPosterior+'01') + 31),1,6)+'14')

//MsgInfo("dDtIniAtestados " + DtoC(dDtIniAtestados)  )
//MsgInfo("dDtFimAtestados " + DtoC(dDtFimAtestados)  )

// Verifica dias de trabalho com atestados no periodo do ponto referente a folha
aEscalaTrabalho := u_CRFUN034('CONSULTA',cFilFunc,cFilFunc,cMatricula,cMatricula,'          ','ZZZZZZZZZZ',dDtIniAtestados,dDtFimAtestados)  
For nI := 1 to Len(aEscalaTrabalho)
                      
	//Verifica se ha excecao de dias trabalhados cadastrado para a matricula
	if aEscalaTrabalho[nI,3]  >= dDtIniAtestados .And.  aEscalaTrabalho[nI,3] <= dDtFimAtestados .And. SubStr(aEscalaTrabalho[nI,8],1,2) == '1E' 

		If u_fEstaAsfatado(SRA->RA_FILIAL, SRA->RA_MAT,aEscalaTrabalho[nI,3],'004')[1]  ;
  			.And. SubStr( aEscalaTrabalho[nI,6] ,1,1) == 'S'   //S - Afastado em dia de Trabalho
               	
			// Verifica te sem Atestados no periodo anterior              			               								               		                		               			
			For nGwx := 1 to Len(aPeriodoAtestado)
			
				if aEscalaTrabalho[nI,3] >= aPeriodoAtestado[nGwx,1] .Or. aEscalaTrabalho[nI,3] <= aPeriodoAtestado[nGwx,1] 													
   					nAtestadosMesAnt++ 
   					
//   					mSGiNFO( "nAtestadosMesAnt: " + sTR(nAtestadosMesAnt))
//       				MsgInfo( Str(nGwx) + " " + DtoC(aEscalaTrabalho[nI,3]) + " "  + aEscalaTrabalho[nI,6] ) 
        	  		exit              				
           		endif
           		
            Next

        Endif
            	
	Endif
	
Next


// Monta escala para dias de escala no mes seguinte para credito do sodexo
aEscalaTrabalho := u_CRFUN034('CONSULTA',cFilFunc,cFilFunc,cMatricula,cMatricula,'          ','ZZZZZZZZZZ',dDtIniPriQuinzena,dDtFimSegQuinzena)  //dDtFimPriQuinzena)
DbSelectArea("SR6")
SR6->(DbSetOrder(1))
If ! SR6->(DbSeek(XFILIAL("SR6")+SRA->RA_TNOTRAB))

	MsgInfo("Turno invalido para a matricula "+SRA->RA_MAT)
	Return()

Endif

For nI := 1 to Len(aEscalaTrabalho)

	//Verifica se ha excecao de dias trabalhados cadastrado para a matricula
	if aEscalaTrabalho[nI,3]  >= DataInicio .And.  aEscalaTrabalho[nI,3] <= DataFim .And. SubStr(aEscalaTrabalho[nI,8],1,2) == '1E' 
	 
		DbSelectArea("SP2")
		SP2->(DbSetOrder(3)) //P2_FILIAL+P2_MAT+P2_CC+P2_TURNO+DTOS(P2_DATA)+P2_TIPODIA
		
		// Se trabalhado fora da escala                                                                                                     
		if SP2->(DbSeek(SRA->RA_FILIAL+SRA->RA_MAT+SPACE(09)+SPACE(03)+DtoS(aEscalaTrabalho[nI,3]) )) ;
				.And. SP2->P2_TRABA == 'C' // Dia foi compensado
				nDiasExcecao++
		endif
		
		// Se Feriado cadastrodo em Excecao
		if SP2->(DbSeek(SRA->RA_FILIAL+SRA->RA_MAT+SPACE(09)+SPACE(03)+DtoS(aEscalaTrabalho[nI,3]) )) ;
				.And. SP2->P2_TRABA == 'N'  ; // Dia foi feriado mas esta na escala do colaborador
				.And. 'FERIADO' $ UPPER(AllTrim(SP2->P2_MOTIVO))
				nDiasExcecao++
				nDiasEscala++
				nDiasEscTRB++ 	
		endif		
		
	endif

	If aEscalaTrabalho[nI,3]  >= DataInicio .And.  aEscalaTrabalho[nI,3] <= DataFim ;
			.And. SubStr(aEscalaTrabalho[nI,8],1,2) == '1E'	
	
			// Nao precisa verificar no turno pois a regra de apontamento (PA_FERIADO) retorna trabalhado quando colaborador pode trabalhar no feriado  
			//	.Or. ( UPPER(aEscalaTrabalho[nI,6]) == 'FERIADO'  .And. SR6->R6_XVRFERI == 'S') ) */ 	// Ou feriado que trabalha na escala 		
					
			if 'TRABALHADO' $ UPPER(aEscalaTrabalho[nI,6]) .And. ( ! u_fEstaAsfatado(SRA->RA_FILIAL, SRA->RA_MAT,aEscalaTrabalho[nI,3])[1] )
				nDiasEscTRB++
				
				nDiasEscala++
				 	
			else
			
			  if SubStr( aEscalaTrabalho[nI,6] ,1,1) == 'S'   //S - Afastado em dia de Trabalho
			  		nDiasEscala++
			  endif
			  
			  dIniAfas    := Ctod("//")
              dFimAfas    := Ctod("//")
              cTipAfas	  := ''
              aAfasta     := {}
              lAfast      := u_fEstaAsfatado(SRA->RA_FILIAL, SRA->RA_MAT,aEscalaTrabalho[nI,3])[1] // SRA->(fAfasta(SRA->RA_FILIAL,SRA->RA_MAT,aEscalaTrabalho[nI,3],@dIniAfas,@dFimAfas,@cTipAfas,aAfasta))
    
               If lAfast	              	
               		nDiasAfastados++
               		
               		if SubStr( aEscalaTrabalho[nI,6] ,1,1) == 'S'   //S - Afastado em dia de Trabalho
               			nDiasAfaTRB++                  			
               		endif               		               		               		
               endif               
			endif		
	endif
	
Next                        
    
dDtIniPriQuinzena := StoD(cFolMes1PontoAnt + '15')
dDtFimPriQuinzena := StoD(cFolMes1PontoAnt + '14') 

cPerPonMesAnt 	  := DtoS(dDtIniPriQuinzena - 30)

dDtIniFolga 	  := StoD(SubStr(cPerPonMesAnt,1,6) + '15')
dDtFimFolga 	  := ( dDtIniPriQuinzena - 1 )



//MsgInfo(" Consulta escala de " + DtoC(dDtIniFolga) + " ate " + DtoC(dDtFimFolga)  )

aEscalaTrabalho := u_CRFUN034('CONSULTA',cFilFunc,cFilFunc,cMatricula,cMatricula,'          ','ZZZZZZZZZZ',dDtIniFolga,dDtFimFolga)
For nI := 1 to Len(aEscalaTrabalho)

//	If aEscalaTrabalho[nI,6] $ 'Compensado/DSR' .And. SubStr(aEscalaTrabalho[nI,8],1,2) == '1E'	
	If ! ('TRABALHADO' $ UPPER(aEscalaTrabalho[nI,6])) .And. SubStr(aEscalaTrabalho[nI,8],1,2) == '1E'	
			// Verifica se ha apontamentos no dia de folga com pelo menos 4 marcacoes
			
			// Se o ponto ja foi fechado, procura no historico de marcacoes
			DbSelectArea("SPG")
			SPG->(DbSetOrder(3)) //PG_FILIAL+PG_MAT+DTOS(PG_DATAAPO)+STR(PG_HORA,5,2)                                                                                                                 
			cMatDataFolga := SRA->RA_FILIAL+SRA->RA_MAT+DtoS(aEscalaTrabalho[nI,3] ) 
			if SPG->( DbSeek(cMatDataFolga  )  )	 
				nQtdMarcacoes := 0
				While ! SPG->(EOF()) .And. cMatDataFolga == SPG->PG_FILIAL+SPG->PG_MAT+DTOS(SPG->PG_DATAAPO)
					if ! GetMV("MV_XPGAPON",,.F.) // Se parametro desabilidado, nao checa PG_APONTA 
						nQtdMarcacoes++
					elseif SPG->PG_APONTA == 'S' 
						nQtdMarcacoes++
					endif
					SPG->(DbSkip())					
				End
				if nQtdMarcacoes >= 4  
					nFolgaTrbMesAnt++ 
					cDiasForaDaEscala +=  DtoC(aEscalaTrabalho[nI,3])+" | "				 
				endif
			endif   
			
/*
			// se ponto ainda aberto, procura nos apontamentos
			DbSelectArea("SP8")
			SP8->(DbSetOrder(2)) //  P8_FILIAL+P8_MAT+DTOS(P8_DATA)+STR(P8_HORA,5,2)                                                                                                                 
			cMatDataFolga := SRA->RA_FILIAL+SRA->RA_MAT+DtoS(aEscalaTrabalho[nI,3] ) 
			if SP8->( DbSeek(cMatDataFolga  )  )			
				nQtdMarcacoes := 0
				While ! SP8->(EOF()) .And. cMatDataFolga == SP8->P8_FILIAL+SP8->P8_MAT+DTOS(SP8->P8_DATA)
					if SP8->P8_APONTA == 'S'
						nQtdMarcacoes++
					endif
					SP8->(DbSkip())					
				End
				if nQtdMarcacoes > 4 
					nFolgaTrbMesAnt++
				endif
			endif   			
						
*/						
	endif
Next

// Verifica se houve ausencia justificada
nDiasAbonados := U_fQtdDiasAbonado(SRA->RA_FILIAL, SRA->RA_MAT, dDtIniFolga,dDtFimFolga)
nComplemento  := 0

// Verifica qual tipo de beneficio e obtem a quantidade por dia
DbSelectArea("SZ7")
SZ7->(DbSetOrder(1)) // Z7_FILIAL+Z7_FORNECE+Z7_LOJAFOR+Z7_LAYOUT+Z7_TIPO+Str(Z7_POSCOLU)                                                                                               
If SZ7->(DbSeek(xFilial("SZ7") + cFornece + cLojafor + cLayout + iif(nTipoLayout==1,'E','R') ))

	cCartao := ""

	If SZ7->Z7_TPBEN $ "02/03" // AlimentaÁao ou RefeiÁ„o
		
		nQtdPorDia 		:= 1
		nValorUnitario 	:= GetMV("MV_XVLRREF",,16.5) // Valor unit·rio do Vale AlimentaÁ„o/RefeiÁ„o, ainda n„o foi implantado padr„o do sistema

		// Verifica se ha adicional no V.T. por turno
		DbSelectArea("SR6")
		SR6->(DbSetOrder(1))
		if SR6->(DbSeek(xFilial("SR6")+SRA->RA_TNOTRAB,.F. )) .And. SR6->R6_XVLRVR > 0
			nValorUnitario += SR6->R6_XVLRVR
		endif 	
		
		// Verifica se é primeiro pagato e calcula ajuste de adiantamento ou desconto
		nAdiantamento	:= 0
		
		//Bloqueio para nao executar lancamento no mes de admissao
		if  Year( SRA->RA_ADMISSA ) == Year( DataInicio ) .And.  ( Month( SRA->RA_ADMISSA ) ==  Month( DataInicio ) )
			return ()
		endif
				
		dMesPosAdm := MonthSum(SRA->RA_ADMISSA,1)
				
		if  Year( dMesPosAdm ) == Year( DataInicio ) .And.  ( Month( dMesPosAdm ) ==  Month( DataInicio ) ) // Se o mÍs de admiss„o foi um mÍs anterior ao perÌodo que est· calculando...
			
			cRefPassada := DtoS(SRA->RA_ADMISSA)
			cRefPassada := SubStr(cRefPassada,5,2) + SubStr(cRefPassada,1,4) 
					
			DbSelectArea("SZB") // Verifica se n„o houve pagamento no mÍs anterior
			SZB->(DbSetOrder(1))
			If ! SZB->(DbSeek(SRA->RA_FILIAL + cRefPassada + cFornece+cLojafor+cLayout+iif(nTipoLayout == 1,'E','R')+SRA->RA_MAT ))
				
				// Calcula Escala do MÍs Anterior				
				cMesIni 		  := SubStr( DtoS(SRA->RA_ADMISSA),5,2)
				cAnoIni 		  := SubStr( DtoS(SRA->RA_ADMISSA),1,4) 
				cFolMesAnterior   := SubStr( DtoS(StoD(cAnoIni+cMesIni+'27') - 30 ) , 1,6)
				cFolMesPosterior  := SubStr( DtoS(StoD(cAnoIni+cMesIni+'27')  ) , 1,6)
				dDtIniPriQuinzena := StoD(cFolMesAnterior +'15')
				dDtFimPriQuinzena := StoD(cFolMesPosterior+'14') 
				dDtIniSegQuinzena := StoD(cFolMesPosterior+'15') 
				dDtFimSegQuinzena := StoD(SubStr( DtoS(StoD(cFolMesPosterior+'01') + 31),1,6)+'14')
				
				DataInicio		  := StoD(cFolMesPosterior+'01') 
				DataFim			  := StoD(cFolMesPosterior+'31') 	

//			MsgInfo(" Consulta escala de " + DtoC(dDtIniPriQuinzena) + " ate " + DtoC(dDtFimSegQuinzena)  )
				
				aEscalaTrabalho := u_CRFUN034('CONSULTA',cFilFunc,cFilFunc,cMatricula,cMatricula,'          ','ZZZZZZZZZZ',dDtIniPriQuinzena,dDtFimSegQuinzena)  
						
				For nI := 1 to Len(aEscalaTrabalho)
				
					//Verifica se ha excecao de dias trabalhados cadastrado para a matricula
					if aEscalaTrabalho[nI,3]  >= DataInicio .And.  aEscalaTrabalho[nI,3] <= DataFim .And. SubStr(aEscalaTrabalho[nI,8],1,2) == '1E'  
						DbSelectArea("SP2")
						SP2->(DbSetOrder(3)) //P2_FILIAL+P2_MAT+P2_CC+P2_TURNO+DTOS(P2_DATA)+P2_TIPODIA   
						
						// Se trabalhado fora da escala                                                                                                     
						if SP2->(DbSeek(SRA->RA_FILIAL+SRA->RA_MAT+SPACE(09)+SPACE(03)+DtoS(aEscalaTrabalho[nI,3]) )) ;
								.And. SP2->P2_TRABA == 'C' // Dia foi compensado
								nDiasExcecao++
						endif
						
						// Se Feriado cadastrodo em Excecao
						if SP2->(DbSeek(SRA->RA_FILIAL+SRA->RA_MAT+SPACE(09)+SPACE(03)+DtoS(aEscalaTrabalho[nI,3]) )) ;
								.And. SP2->P2_TRABA == 'N'  ; // Dia foi feriado mas esta na escala do colaborador
								.And. 'FERIADO' $ UPPER(AllTrim(SP2->P2_MOTIVO))
								nDiasExcecao++
								nDiasMesAnt++
						endif		
						
					endif
				
					If aEscalaTrabalho[nI,3]  >= DataInicio .And.  aEscalaTrabalho[nI,3] <= DataFim ;
							.And. SubStr(aEscalaTrabalho[nI,8],1,2) == '1E'	
					
							// N„o precisa verificar no turno pois a regra de apontamento (PA_FERIADO) retorna trabalhado quando colaborador pode trabalhar no feriado  
							//	.Or. ( UPPER(aEscalaTrabalho[nI,6]) == 'FERIADO'  .And. SR6->R6_XVRFERI == 'S') ) */ 	// Ou feriado que trabalha na escala 		
									
							if 'TRABALHADO' $ UPPER(aEscalaTrabalho[nI,6]) .And. ( ! u_fEstaAsfatado(SRA->RA_FILIAL, SRA->RA_MAT,aEscalaTrabalho[nI,3])[1] )
							 	nDiasMesAnt++
							else
							
							  dIniAfas    := Ctod("//")
				              dFimAfas    := Ctod("//")
				              cTipAfas	  := ''
				              aAfasta     := {}
				              lAfast      := u_fEstaAsfatado(SRA->RA_FILIAL, SRA->RA_MAT,aEscalaTrabalho[nI,3])[1] // SRA->(fAfasta(SRA->RA_FILIAL,SRA->RA_MAT,aEscalaTrabalho[nI,3],@dIniAfas,@dFimAfas,@cTipAfas,aAfasta))
				    
				               If lAfast		
				               		nDiasAfastados++
				               endif
				               
							endif
						/*else
					cMsg := "Erro foi calculado beneficio no mes de adimissao "+cAnoIni+cMesIni + " para o funcionario:"
					cMsg += "Nome: " + alltrim(SRA->RA_NOME)+cEoL
					cMsg += "Filial: " + alltrim(SRA->RA_FILIAL)+cEoL
					cMsg += "Matricula: " + alltrim(SRA->RA_MAT)+cEoL +cEoL
					cMsg += "Deseja continuar?"
					if !MsgYesNo(cMsg,"Erro calculo boas vindas")

					endif*/
					endif
					
				Next   				
					
				nComplemento := nValorUnitario  * nDiasMesAnt * nQtdPorDia	
									
				DbSelectArea("SZC") // ...Verifica se houve adiantamento ( ex. cart„o Boas Vindas Sodexo) e calcula diferenÁa
				SZC->(DbSetOrder(4))
				if SZC->( DbSeek( xFilial("SZC")  + SRA->RA_MAT ) )
					nComplemento -= SZC->ZC_VALOR	
				endif
			endif										
		endif
									

	ElseIf SZ7->Z7_TPBEN $ "01" // Vale Transporte
		
		DbSelectArea("SR0")
		SR0->(DbSetOrder(1))
		if SR0->( DbSeek(SRA->RA_FILIAL + SRA->RA_MAT) )
		
			nQtdPorDia		 := 0
			nValorUnitario	 := 0
		
			While ! SR0->( EOF() ) .And. SR0->R0_FILIAL + SR0->R0_MAT == SRA->RA_FILIAL + SRA->RA_MAT 
	
				nQtdPorDia		 += SR0->R0_QDIAINF
				nValorUnitario   += SR0->R0_VLRVALE
				cCartao			 += SR0->R0_XCARTAO + " "
					
				SR0->(DbSkip())
				
			End
			
		Endif
		  
	EndIf
Else
	MsgStop("Falha ao abrir layout " + AllTrim(cLayout) + " para o funcionário " + SRA->RA_MAT + " " + AllTrim(SRA->RA_NOME) )
	RestArea(aArea)
	return(nTotalMes)
EndIf                                

nTotalDias:= (nDiasEscTRB + nFolgaTrbMesAnt + nDevolMesAnt - nFaltasMesAnt - nAtestadosMesAnt - nDiasAbonados)
nTotalMes := nValorUnitario  * nTotalDias * nQtdPorDia

if nTotalMes < 0
	nTotalMes	:= 0
endif

// Grava rastreabilidade
if lRastreia
	DbSelectArea("SZA") 
	RecLock("SZA",.T.)
	SZA->ZA_FILIAL	:= SRA->RA_FILIAL
	SZA->ZA_DATA    := dDataBase
	SZA->ZA_HORA    := time()
	SZA->ZA_MAT 	:= SRA->RA_MAT
	SZA->ZA_NOME    := SRA->RA_NOME                                      
	SZA->ZA_FORNECE := cFornece
	SZA->ZA_LOJA    := cLojafor
	SZA->ZA_LAYOUT  := cLayout         
	SZA->ZA_TIPO    := iif(nTipoLayout == 1,'E','R')
	SZA->ZA_VLRUNIT := nValorUnitario            

	SZA->ZA_DIASESC := nDiasEscala // Dias Previsto para Escala  
	SZA->ZA_AFASESC := nDiasAfaTRB // Dias de Afastamento em Dia de Trabalho na Escala
	SZA->ZA_DIATESC := nDiasEscTRB // Dias da escala trabalhando, subtraido do afastamento
	SZA->ZA_DIASAFA := nDiasAfastados // Dias de Afastamento total, incluindo o DSR	

	SZA->ZA_FOLMEAT := nFolgaTrbMesAnt            
	SZA->ZA_FALDEVM := nDevolMesAnt            
	SZA->ZA_FALDESC := nFaltasMesAnt + nAtestadosMesAnt            
	SZA->ZA_USUARIO := cUserName  
	SZA->ZA_VLRTOT  := nTotalMes
	SZA->ZA_REFEREN := cReferencia
	SZA->ZA_DIASEXC := nDiasExcecao
	SZA->ZA_TOTDIAS := nTotalDias
	SZA->ZA_QPORDIA := nQtdPorDia
	SZA->ZA_DIASFOR := cDiasForaDaEscala
	SZA->ZA_DIASABO := nDiasAbonados	
	SZA->ZA_XCARTAO := cCartao	
	MsUnlock()          
endif


DbSelectArea("SZB") 
SZB->(DbSetOrder(1)) //ZB_FILIAL+ZB_REFEREN+ZB_FORNECE+ZB_LOJA+ZB_LAYOUT+ZB_TIPO+ZB_MAT                                                                                                
If SZB->(DbSeek(SRA->RA_FILIAL+cReferencia+cFornece+cLojafor+cLayout+iif(nTipoLayout == 1,'E','R')+SRA->RA_MAT ))
	RecLock("SZB",.F.)
	nComplemento 	:= SZB->ZB_COMPLEM // N„o sobreescreve o complemento...
Else
	RecLock("SZB",.T.)
Endif

	SZB->ZB_FILIAL	:= SRA->RA_FILIAL 
	SZB->ZB_DATA    := dDataBase
	SZB->ZB_HORA    := time()
	SZB->ZB_MAT 	:= SRA->RA_MAT
	SZB->ZB_NOME    := SRA->RA_NOME                                      
	SZB->ZB_FORNECE := cFornece
	SZB->ZB_LOJA    := cLojafor
	SZB->ZB_LAYOUT  := cLayout         
	SZB->ZB_TIPO    := iif(nTipoLayout == 1,'E','R')
	SZB->ZB_VLRUNIT := nValorUnitario
	SZB->ZB_COMPLEM := nComplemento            
	
	// Chamado Qualitor 29208
	SZB->ZB_DIASESC := nDiasEscala // Dias Previsto para Escala  
	SZB->ZB_AFASESC := nDiasAfaTRB // Dias de Afastamento em Dia de Trabalho na Escala
	SZB->ZB_DIATESC := nDiasEscTRB // Dias da escala trabalhando, subtraido do afastamento
	SZB->ZB_DIASAFA := nDiasAfastados // Dias de Afastamento total, incluindo o DSR	
	//	
	SZB->ZB_FOLMEAT := nFolgaTrbMesAnt            
	SZB->ZB_FALDEVM := nDevolMesAnt            
	SZB->ZB_FALDESC := nFaltasMesAnt + nAtestadosMesAnt           
	SZB->ZB_USUARIO := cUserName  
	SZB->ZB_VLRTOT  := nTotalMes + nComplemento
	SZB->ZB_REFEREN := cReferencia
	SZB->ZB_DIASEXC := nDiasExcecao
	SZB->ZB_QPORDIA := nQtdPorDia
	SZB->ZB_TOTDIAS := nTotalDias
	SZB->ZB_DIASFOR := cDiasForaDaEscala
	SZB->ZB_DIASABO := nDiasAbonados
	SZB->ZB_XCARTAO := cCartao
	MsUnlock()          


RestArea(aArea)
return(nTotalMes)

User Function fQtdDiasAbonado(cFilSPH, cMatSPH,dDatIni, dDatFim)
Local cEventosSemAbono := AllTrim(GetMV("MV_XPDNABO",,"('001','010','014','022')"))
Local nQuant   := 0
Local aArea	   := GetArea()
Local cQry     := ''

Default cFilSPH:= ''
Default cMatSPH:= ''
Default dDatIni:= StoD('')
Default dDatFim:= StoD('')

cQry:=" SELECT PH_MAT, PH_DATA, COUNT(*) AS QUANT_MARCACOES FROM "+RetSQLName("SPH")+" SPH " 
cQry+=" 		INNER JOIN "+RetSQLName("SP6")+" SP6 ON P6_FILIAL = '"+xFilial("SP6")+"' " 
cQry+=" 			AND PH_ABONO = P6_CODIGO  " 
cQry+=" 			AND SPH.D_E_L_E_T_ = SP6.D_E_L_E_T_ " 
cQry+=" 		LEFT JOIN "+RetSQLName("SPG")+" SPG  ON PG_FILIAL = PH_FILIAL "
cQry+=" 			AND PG_MAT = PH_MAT "
cQry+=" 			AND PG_DATA = PH_DATA "
cQry+=" 			AND SPH.D_E_L_E_T_ = SPG.D_E_L_E_T_ "
cQry+=" 	WHERE SPH.D_E_L_E_T_ <> '*' " 
cQry+=" 		AND SPH.PH_FILIAL = '"+cFilSPH+"' " 
cQry+=" 		AND SPH.PH_MAT	  = '"+cMatSPH+"' " 
cQry+=" 		AND SPH.PH_DATA BETWEEN '"+DtoS(dDatIni)+"' AND '"+DtoS(dDatFim)+"' " 
cQry+=" 		AND SP6.P6_ABHORAS = 'S'  " 
cQry+=" 		AND SP6.P6_CODIGO NOT IN "+cEventosSemAbono
cQry+=" 	GROUP BY PH_MAT, PH_DATA "

cQry := ChangeQuery(cQry)

//MemoWrite("C:\temp\diasAbonos.sql",cQry)

if select("ABONOS") > 0
	ABONOS->(DbCloseArea())
endif

TcQuery cQry New Alias "ABONOS"
TcSetField("ABONOS","QUANT_MARCACOES","N",3,0)
While ! ABONOS->(Eof())                
		
	if ABONOS->QUANT_MARCACOES <= GetMv("MV_XNMARCA",,2) // MV_XNMARCA - Quantidade maxima de marcacoes para considerar como dia abonado.
		nQuant++
	Endif  
	
	ABONOS->(DbSkip())
	
End
ABONOS->(DbCloseArea())

RestArea(aArea)
Return(nQuant)