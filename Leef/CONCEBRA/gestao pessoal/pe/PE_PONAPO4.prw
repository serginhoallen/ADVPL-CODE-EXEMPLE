#INCLUDE 'PROTHEUS.CH'
#INCLUDE "PONCALEN.CH"

/* 

Autor: Diego Bueno - diego@gwaya.com
Data: 22/06/2017         

Ponto de Entrada PONAPO4 - Alteração das horas apontadas
Descrição:
Este ponto de entrada é utilizado para alteração ou inclusão de novos eventos na tabela de apontamentos (SPC)
Eventos:
É chamado após o apontamento das marcações, antes da gravação da tabela de apontamentos (SPC)
Programa Fonte:
PONXAPO.PRX
Função:
Aponta()
Retorno:
Nenhum. O array "aEventos" é declarado como PRIVATE no programa PONXAPO.PRX e, por isso, pode ter seu conteúdo modificado pelo Ponto de Entrada. Caso tenha sido modificado, serão assumidas as modificações realizadas.

Observações 
O Ponto de Entrada PONAPO4 receberá o ParamIxb como parâmetro ‚ um Array com quatro Elementos, sendo o primeiro a cópia do array "aMarcacoes", o segundo a cópia do array "aTabCalend", o terceiro a cópia do array  "aCodigos" e o quarto a cópia do array "aEvesIds

*/                         

User Function PONAPO4()
	Local aArea			:= GetArea()
	Local lPonap04		:= GetMV("MV_XPONP04",,.T.)
	Local cMailDest 	:= AllTrim( GetMV("MV_XPONMAI",,"ponto@triunfoconcebra.com.br") )     
	Local __aMarcacoes  := aClone( ParamIxb[1] )
	Local __aTabCalend  := aClone( ParamIxb[2] )
	Local __aCodigos    := aClone( ParamIxb[3] )
	Local __aEvesIds    := aClone( ParamIxb[4] )
	Local __aEventos    := aClone( aEventos )
	Local aGwaResult     := aClone( aEventos )
	Local cEvedeFaltas  := __aEvesIds[ 009 , 02 ]+'/' + __aEvesIds[ 010 , 02 ]//Faltas Nao Autorizadas e Autorizadas
	Local cFilRegra     := fFilFunc("SPA")
	Local cFilSRA       := AllTrim(SRA->RA_FILIAL)
	Local cCCusto       := SRA->RA_CC
	Local cEveFalta     := AllTrim( GetMV("MV_XCPONP4",,"416" ) )
	Local cEOL			:= chr(13) + chr(10)
	Local aSpaFields    :={}
	Local aSpaInfo      :={}
	Local dDataApo      := CTOD('//')
	Local cTipodia      := ''
	Local cRegra        := ''
	Local cNewRegra     := ''
	Local cOrdem        := ''
	Local cEvento       := ''
	Local cTurno        := ''
	Local cSeqTurno     := ''
	Local lTrbFeriado   := .F.
	Local nX            := 0
	Local nHrsGera      := 0
	Local nGw 			:= 1

	If lPonap04 .AND. ValType(aEventos) == 'A'

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega os Campos para a PosSpa()                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		aAdd( aSpaFields , "PA_XFALFER" ) //01 - Se funcionario trabalha em Feriado e deve descontar a falta

		//Trata cada dia de apontamento
		//For nX := 1 To Len(__aTabCalend)
		nX := 1
		While nX <= Len(__aTabCalend)

			//Se a data de apontamento foi tratada vai para o proximo dia
			If dDataApo <> __aTabCalend[nX,48]

				dDataApo    := __aTabCalend[nX,48]
				cOrdem      := __aTabCalend[nX,02]
				cRegra      := __aTabCalend[nX,23]
				cTipoDia    := __aTabCalend[nX,06]
				cTurno      := __aTabCalend[nX,14]
				cSeqTurno   := __aTabCalend[nX,08]

				// Verifica se ha adicional no V.T. por turno
				DbSelectArea("SR6")
				SR6->(DbSetOrder(1))
				if SR6->(DbSeek(xFilial("SR6")+SRA->RA_TNOTRAB,.F. )) 
					nHrsGera := SR6->R6_XHRSDIA
				endif 

				//Se estiver demitido ou transferido e a data de apontamento for depois da  demissao/transferencia ou
				//se esta em situacao normal mas a data de apontamento for anterior a data de admissao
				//entao vai para o proximo dia
				If u_fEstaAsfatado(SRA->RA_FILIAL, SRA->RA_MAT, dDataApo )[1] .Or. ;
				 	SRA->( ( RA_SITFOLH $ 'D.T' .and. dDataApo > RA_DEMISSA) .or. ( Empty(RA_SITFOLH).and. dDataApo < RA_ADMISSA) )
					Loop
				Endif

				// Verifica se funcionario Trabalha em Feriado	          
				If cRegra <> cNewRegra
					cNewRegra   := cRegra
					//aSpaInfo    := PosSPA( cRegra , cFilRegra , aSpaFields , 1 , .F. )
					//lTrbFeriado := aSpaInfo[01] == "S"    
					lTrbFeriado	:= u_GetTrbFer( cFilRegra , cRegra ) 
				EndIf

				// Verifica na regra se desconta falta no feriado
				if PosSPA( cRegra , cFilRegra , "PA_XFALFER" , 1 , .F. ) == 'S' 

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

					// Se Trabalhado em dia de Feriado
					IF ValType(aGwaResult) == 'A' .And. ;
						 'F' $ iif( aTabCalend[ nX , 19 ] , ; // Dia eh feriado
						 	IF(  aTabCalend[ nX , 10 ]  == "E" , aTabCalend[ nX , 06 ] , ; // Se excecao, Tipo Dia
						 		IF(!lTrbFeriado,"F",aTabCalend[ nX , 06 ] ) ) , ; // Senao, se nao trabalha feriado F Tipo Dia
						 	aTabCalend[ nX , 06 ] ) ;             
						 .And. aTabCalend[ nX , 36 ] == 'S' .And. lTrbFeriado 
					
						//-- Se não tem marcacoes para o dia gera evento de faltas
						If  !( ( aScan( __aMarcacoes , { |x| x[25] == dDataApo }  ) ) > 0 )

							// Deleta Eventos gerados no dia do Feriado    
							nQtdDel := 0
							
							For nGw := 1 to Len(aGwaResult) 
								if ValType(aGwaResult) == 'A' .And. ValType(aGwaResult[nGw]) == 'A' .And. ValType(nGw) == 'N'  //.And. Len(aGwaResult[nGw]) > 0 
									if ValType(aGwaResult[nGw , 1 ]) == 'D' .And.  aGwaResult[nGw , 1 ] == dDataApo
										ADel( aGwaResult, nGw ) 
										nQtdDel++
									endif
								endif                
							Next

							if nQtdDel > 0 		                   
								ASize( aGwaResult, Len(aGwaResult) - nQtdDel )
							endif 

							fGeraRes(   aGwaResult               ,;  //01 -> Array com os Resultados do Dia
							dDataApo                ,;  //02 -> Data da Geracao
							nHrsGera                ,;  //03 -> Numero de Horas Resultantes
							cEveFalta                 ,;  //04 -> Codigo do Evento
							cCCusto                 ,;  //05 -> Centro de Custo a ser Gravado
							NIL                     ,; //06 -> Tipo de Marcacao
							.F.                     ,; //07 -> True para Acumular as Horas
							NIL                     ,; //08 -> Periodo de Apuracao
							NIL                     ,; //09 -> Tolerancia
							NIL                     ,; //10 -> Tipo de Arredondamento a Ser Utilizado
							.T.                     ,; //11 -> Substitui a(s) Hora(s) Existente(s) ( Garanto Apenas 1 DSR por Data )
							/*cFuncao   */          ,; //12 -> Funcao 
							/*cDepto    */          ,; //13 -> Depto para gravacao
							/*cPosto    */          ,; //14 -> Posto para gravacao
							/*cProcesso */          ,; //15 -> Periodo para Gravacao
							/*cRoteiro  */          ,; //16 -> Processo para Gravacao
							/*cPerApo   */          ,; //17 -> Periodo para Gravacao
							/*cNumPagto */          ,; //18 -> NumPagto para Gravacao
							cTurno                  ,; //19 -> Turno de Trabalho
							cSeqTurno               ;  //20 -> Semana/Sequencia do Turno
							)    

							aEventos := aClone( aGwaResult )

							cHtml := '<html> '+cEol
							cHtml += '<head> '+cEol
							cHtml += '<meta name=Title content=""> '+cEol
							cHtml += '<meta name=Keywords content=""> '+cEol
							cHtml += '<meta http-equiv=Content-Type content="text/html; charset=macintosh"> '+cEol
							cHtml += '</head> '+cEol
							cHtml += "<body lang=PT-BR style='tab-interval:36.0pt'> "+cEol
							cHtml += '<div> '+cEol
							cHtml += '<p>FALTA EM DIA DE TRABALHO EM FERIADO</p> '+cEol
							cHtml += ' '+cEol
							cHtml += '<p><o:p>&nbsp;</o:p></p> '+cEol
							cHtml += ' '+cEol
							cHtml += '<p><o:p>&nbsp;</o:p></p> '+cEol
							cHtml += ' '+cEol
							cHtml += '<p>Foi gerado evento '+cEveFalta+' no apontamento de ' + DtoC(dDataApo) + ' '+cEol
							cHtml += 'para o colaborador '+SRA->RA_MAT+' -' + AllTrim(SRA->RA_NOME) + ' </p> '+cEol
							cHtml += ' '+cEol
							cHtml += '<p><o:p>&nbsp;</o:p></p> '+cEol
							cHtml += ' '+cEol
							cHtml += '</div> '+cEol                       
							cHtml += " <br><br><i> <b>IMPORTANTE:</b> Esta mensagem foi gerada automaticamente, portanto não há necessidade de responder ao remetente.</i><br><br>"							
							cHtml += ' '+cEol
							cHtml += '</body> '+cEol
							cHtml += '</html> '+cEol		              

							u_sendMail(cMailDest,'',"Evento " + cEveFalta + " gerado automaticamente",cHtml)

						Endif  				     	   		     	   		
					Endif     
				Endif 
			Endif

			nx++

		EndDo    	 
		//Next nX
	endif

	RestArea(aArea)
Return (Nil)