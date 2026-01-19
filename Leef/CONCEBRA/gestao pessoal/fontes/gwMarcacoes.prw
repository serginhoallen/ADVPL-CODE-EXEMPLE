#INCLUDE "PROTHEUS.CH"    
#INCLUDE "PONCALEN.CH"


#DEFINE ELEMENTOS_AMARC  	35	//Numero de Elementos do Array aMarcacoes

#DEFINE AMARC_DATA			01	//Data da Marcacao
#DEFINE AMARC_HORA			02	//Hora da Marcacao
#DEFINE AMARC_ORDEM			03	//Ordem da Marcacao
#DEFINE AMARC_FLAG			04	//Flag (Origem) da Marcacao
#DEFINE AMARC_RECNO			05	//Recno ou Logico Alterar Ordem/Turno
#DEFINE AMARC_TURNO			06	//Turno da Marcacao
#DEFINE AMARC_FUNCAO		07	//Funcao do Relogio
#DEFINE AMARC_GIRO			08	//Giro do Relogio
#DEFINE AMARC_CC			09	//Centro de Custo da Marcacao
#DEFINE AMARC_APONTA		10	//Flag de Marcacao Apontada
#DEFINE AMARC_RELOGIO		11	//Relogio da Marcacao
#DEFINE AMARC_TIPOMARC  	12	//Flag de Tipo de Marcacao
#DEFINE AMARC_L_ORIGEM		13	//Define Se a Marcacao Pode ou Nao ser (Re)Ordenada
#DEFINE AMARC_DTHR2STR		14	//String de Data/Hora para aSort
#DEFINE AMARC_PERAPONTA	  	15	//String de Data com o Periodo de Apontamento
#DEFINE AMARC_SEQ		  	16	//String de Sequencia da Tabela Padrao
#DEFINE AMARC_DIA		  	17	//String de Dia da Semana da Tabela de Horario Padrao
#DEFINE AMARC_PROCESSO	  	18	//Processo
#DEFINE AMARC_ROTEIRO	  	19	//Roteiro
#DEFINE AMARC_PERIODO	  	20	//Periodo
#DEFINE AMARC_NUM_PAGTO	  	21	//Num. pagto						
#DEFINE AMARC_DEPTO		  	22	//Depto
#DEFINE AMARC_POSTO		  	23	//Posto
#DEFINE AMARC_CODFUNC	  	24	//CСd. FUnc		
#DEFINE AMARC_DATAAPO	  	25	//Data de Apontamento
#DEFINE AMARC_NUMREP	  	26	//NИmero do REP
#DEFINE AMARC_TPMCREP	  	27	//Tipo de MarcaГЦo no REP
#DEFINE AMARC_TIPOREG	  	28	//Tipo de Registro
#DEFINE AMARC_MOTIVRG	  	29	//Motivo ModificaГЦo do Registro
#DEFINE AMARC_TNOPC	  		30	//Flag para controlar turno opcional
#DEFINE AMARC_EMPORG 		31	//Empresa Origem da marcacao
#DEFINE AMARC_FILORG  		32	//Filial Origem da marcacao
#DEFINE AMARC_MATORG  		33	//Matricula Origem da marcacao
#DEFINE AMARC_DHORG	  		34	//Data/Hora Origem da marcacao
#DEFINE AMARC_IDORG	  		35	//Identificacao da Origem da marcacao


User Function gwMarcacoes(	aMarcacoes			,;	//01 -> Marcacoes dos Funcionarios
aTabCalend			,;	//02 -> Calendario de Marcacoes
aTabPadrao			,;	//03 -> Tabela Padrao
aTurnos				,;	//04 -> Turnos de Trabalho
dPerIni 			,;	//05 -> Periodo Inicial
dPerFim				,;	//06 -> Periodo Final
cFil				,;	//07 -> Filial
cMat				,;	//08 -> Matricula
cTno				,;	//09 -> Turno
cSeq				,;	//10 -> Sequencia de Turno
cCc					,;	//11 -> Centro de Custo
cAlias				,;	//12 -> Alias para Carga das Marcacoes
lRecno				,;	//13 -> Se carrega Recno em aMarcacoes
lOrdem				,;	//14 -> Se considera Apenas Ordenadas
lDiasFolga			,;  //15 -> Verifica as Folgas Automaticas
lGrvFolgPa  		,;  //16 -> Se Grava Evento de Folga Mes Anterior
lGetMarcAuto		,;	//17 -> Se Carrega as Marcacoes Automaticas
aRecsMarcAut	    ,;	//18 -> Registros de Marcacoes Automaticas que deverao ser Desprezadas
bCondMarcAut		,;	//19 -> Bloco para avaliar as Marcacoes Automaticas que deverao ser Desprezadas
lChkPerAponta		,;	//20 -> Se Considera o Periodo de Apontamento das Marcacoes
lSncMaMe			,;	//21 -> Se Efetua o Sincronismo dos Horarios na Criacao do Calendario
lLoadDel			 ;  //22 -> Se carrega as marcacoes desconsideradas (Uso com lPort1510)
)

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Variaveis de Inicializacao Obrigatoria					  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Local aSvAlias			:= GetArea()
Local lGetMarcOk 		:= .T.
Local lQueryOpened		:= .F.

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Variaveis que serao inicializadas no Corpo da Funcao		  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/      

Local cFilMat
Local cFilSPJ	:=xFilial("SPJ")
Local cAliasQuery  
Local cPrefixo
Local cCod036N
Local cPriOrdem
Local cUltOrdem	
Local cAtuOrdem
Local cPerAponta
Local cAntOrdem
Local cPrxOrdem
Local cDtHrAntOrd
Local cDtHrPrxOrd
Local cDtHrLimIni
Local cDtHrLimFim
Local cDtHrAtu
Local cSetOrdem
Local lNotOrdena    
Local nLenMarc
Local nSerMarc
Local nSerIni
Local nSerFim
Local nSvIndexOrd
Local nPosUltOrdem
Local nLenTabCal
Local nPosPrxOrd
Local nPosAntOrd
Local nSetOrder

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Variaveis de Inicializacao Obrigatoria					  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Local aGetMarcFields	:= {}

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Variaveis que serao inicializadas no Corpo da Funcao		  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Local cQryMarcFields
Local cIniData
Local cFimData
Local cQuery
Local nGetMarcFields
Local nX

Static aGetSP8Fields
Static cQrySP8Fields
Static cQrySPGFields
Static nGetSP8Fields
Static aGetSPGFields
Static nGetSPGFields

Static lExInAs400 := ExeInAs400()
Static lPort1510 := Port1510() 
/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
ЁDefine o Numero Maximo de Ordens para o P8_ORDEM             Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static __nTamP8Ordem	:= InitP8PgOrdSize(1)


DEFAULT cFil				:= SRA->RA_FILIAL
DEFAULT cMat				:= SRA->RA_MAT
DEFAULT cTno				:= SRA->RA_TNOTRAB
DEFAULT cSeq				:= SRA->RA_SEQTURN
DEFAULT dPerIni				:= Ctod("//")
DEFAULT dPerFim				:= Ctod("//")
DEFAULT aTabPadrao			:= {}
DEFAULT aTabCalend			:= {}
DEFAULT aTurnos				:= {}
DEFAULT cAlias				:= "SP8"
DEFAULT lRecno				:= .T.
DEFAULT lOrdem				:= .F.
DEFAULT lDiasFolga			:= .F.
DEFAULT lGrvFolgPa			:= .F.
DEFAULT lGetMarcAuto		:= .T.
DEFAULT bCondMarcAut		:= { || .T. }
DEFAULT lChkPerAponta		:= .T.
DEFAULT lSncMaMe			:= .T.
DEFAULT lLoadDel			:= .F.

aRecsMarcAut				:= {}

Begin Sequence

	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	ЁCarrega o Calendario do Periodo Caso Esteja Vazio            Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF Empty( aTabCalend )
		IF ( Empty( dPerIni ) .or. Empty( dPerFim ) )
			IF !( lGetMarcOk := PerAponta( @dPerIni , @dPerFim , NIL , NIL , cFil ) )
				Break
			EndIF	
		EndIF	
		IF !( lGetMarcOk := CriaCalend(	dPerIni 	,;	//01 -> Data Inicial do Periodo
		dPerFim		,;	//02 -> Data Final do Periodo
		cTno		,;	//03 -> Turno Para a Montagem do Calendario
		cSeq		,;	//04 -> Sequencia Inicial para a Montagem Calendario
		@aTabPadrao	,;	//05 -> Array Tabela de Horario Padrao
		@aTabCalend	,;	//06 -> Array com o Calendario de Marcacoes
		cFil     	,;	//07 -> Filial para a Montagem da Tabela de Horario
		cMat   		,;	//08 -> Matricula para a Montagem da Tabela de Horario
		cCc   		,;	//09 -> Centro de Custo para a Montagem da Tabela
		@aTurnos	,;	//10 -> Array com as Trocas de Turno
		NIL			,;	//11 -> Array com Todas as Excecoes do Periodo
		NIL			,;	//12 -> Se executa Query para a Montagem da Tabela Padrao
		lSncMaMe	,;	//13 -> Se executa a funcao se sincronismo do calendario
		NIL			 ;	//14 -> Se Forca a Criacao de Novo Calendario
		);
		)
			Break
		EndIF
	ElseIF ( Empty( dPerIni ) .or. Empty( dPerFim ) )
		cPriOrdem		:= aTabCalend[ 01 , CALEND_POS_ORDEM	]
		dPerIni			:= aTabCalend[ 01 , CALEND_POS_DATA		]
		nLenTabCal		:= Len( aTabCalend )
		cUltOrdem		:= aTabCalend[ nLenTabCal , CALEND_POS_ORDEM ]
		nPosUltOrdem    := aScan( aTabCalend , { |x| ( x[ CALEND_POS_ORDEM ] == cUltOrdem  ) .and. ( x[CALEND_POS_TIPO_MARC] == "1E" ) } )
		IF ( nPosUltOrdem > 0 )
			dPerFim := aTabCalend[ nPosUltOrdem , CALEND_POS_DATA ]
		ElseIF !( lGetMarcOk := PerAponta( @dPerIni , @dPerFim , NIL , NIL , cFil ) )
			Break
		EndIF
	EndIF	

	cAlias			:= Upper( AllTrim( cAlias ) )
	cAliasQuery 	:= cAlias
	cPrefixo		:= ( PrefixoCpo( cAliasQuery ) + "_" )
	aMarcacoes  	:= {}
	nLenTabCal		:= Len( aTabCalend )
	cPriOrdem		:= aTabCalend[ 01			, CALEND_POS_ORDEM	]
	cUltOrdem		:= aTabCalend[ nLenTabCal	, CALEND_POS_ORDEM	]
	IF ( lChkPerAponta )
		cPerAponta		:= Dtos( aTabCalend[ 01 , CALEND_POS_DATA ] )
		nPosUltOrdem    := aScan( aTabCalend , { |x| ( x[ CALEND_POS_ORDEM ] == cUltOrdem  ) .and. ( x[CALEND_POS_TIPO_MARC] == "1E" ) } )
		cPerAponta		+= Dtos( aTabCalend[ nPosUltOrdem , CALEND_POS_DATA ] )
	EndIF
	cDtHrLimIni		:= DataHora2Str(;
	aTabCalend[ 01 , CALEND_POS_LIM_MARCACAO , 01 ],;
	aTabCalend[ 01 , CALEND_POS_LIM_MARCACAO , 02 ];
	)
	cDtHrLimFim		:= DataHora2Str(;
	aTabCalend[ nLenTabCal , CALEND_POS_LIM_MARCACAO , 01 ],;
	aTabCalend[ nLenTabCal , CALEND_POS_LIM_MARCACAO , 02 ];
	)
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	ЁVerifica os Seriais Apenas Quando Marcacoes nao ordenadas	  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF !( lOrdem )
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		ЁDefine Numero Serial para o Inicio do Periodo        		  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		nSerIni	:= RetSerIni(	aClone( aTabCalend )	,;	//01 -> Copia do Calendario de Marcacoes
		@aTabPadrao				,;	//02 -> Tabela de Horario Padrao
		dPerIni					,;	//03 -> Inicio do Periodo de Apontamento
		dPerFim					,; 	//04 -> Final do Periodo de Apontamento
		cTno					,;	//05 -> Turno de Trabalho
		cSeq					,;	//06 -> Sequencia de Turno
		cFil     				,;	//07 -> Filial do Funcionario
		cMat   					,;	//08 -> Matricula do Funcionario
		cCc   					,;	//09 -> Centro de Custo do Funcionario
		lOrdem		 			 ;	//10 -> Marcacoes Sendo carregadas pela Ordem
		)
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		ЁDefine Numero Serial para o Final do Periodo        		  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		nSerFim	:= RetSerFim(	aClone( aTabCalend )	,;	//01 -> Copia do Calendario de Marcacoes
		@aTabPadrao				,;	//02 -> Tabela de Horario Padrao
		dPerIni					,;	//03 -> Inicio do Periodo de Apontamento
		dPerFim					,; 	//04 -> Final do Periodo de Apontamento
		cTno					,;	//05 -> Turno de Trabalho
		cSeq					,;	//06 -> Sequencia de Turno
		cFil     				,;	//07 -> Filial do Funcionario
		cMat   					,;	//08 -> Matricula do Funcionario
		cCc   		 			,;	//09 -> Centro de Custo do Funcionario
		lOrdem		 			 ;	//10 -> Marcacoes Sendo carregadas pela Ordem
		)
	EndIF

	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Seleciona o Arquivo de Marca┤■es e Seta a Ordem correspondenЁ
	Ё te:														  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	nSvIndexOrd := ( cAlias )->( IndexOrd() )
	cSetOrdem	:= ""
	IF ( lOrdem )
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		ЁOrdem <=> _FILIAL+_MAT+_ORDEM+_DTOS(_DATA)+STR(_HORA,5,2)	  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		cSetOrdem += cPrefixo+"FILIAL+"
		cSetOrdem += cPrefixo+"MAT+"
		cSetOrdem += cPrefixo+"ORDEM+"
		cSetOrdem += "DTOS("+cPrefixo+"DATA)+"
		cSetOrdem += "STR("+cPrefixo+"HORA,5,2)" 
	Else
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		ЁData  <=> _FILIAL+_MAT+_DTOS(_DATA)+STR(_HORA,5,2)    	  	  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		cSetOrdem += cPrefixo+"FILIAL+"
		cSetOrdem += cPrefixo+"MAT+"
		cSetOrdem += "DTOS("+cPrefixo+"DATA)+"
		cSetOrdem += "STR("+cPrefixo+"HORA,5,2)" 
	EndIF
	nSetOrder	:= RetOrdem( cAlias , cSetOrdem )
	IF !( nSvIndexOrd == nSetOrder )
		( cAlias )->( dbSetOrder( nSetOrder ) )
	EndIF

	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Cria array com as marca┤■es do Periodo para o funcion═rio.  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF !( lExInAs400 )

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Monta Query para Carga das Marcacoes                         Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( cAlias == "SP8" )
			IF ( aGetSP8Fields == NIL )
				aGetSP8Fields	:= (cAlias)->( dbStruct() )
				nGetSP8Fields	:= Len( aGetSP8Fields )
				cQrySP8Fields	:= ""
				For nX := 1 To nGetSP8Fields
					cQrySP8Fields += aGetSP8Fields[ nX , 01 ] + ", "
				Next nX
			EndIF
			aGetMarcFields	:= aClone( aGetSP8Fields )
			cQryMarcFields	:= cQrySP8Fields
			nGetMarcFields	:= nGetSP8Fields
		ElseIF ( cAlias == "SPG" )
			IF ( aGetSPGFields == NIL )
				aGetSPGFields	:= (cAlias)->( dbStruct() )
				nGetSPGFields	:= Len( aGetSPGFields )
				cQrySPGFields	:= ""
				For nX := 1 To nGetSPGFields
					cQrySPGFields += aGetSPGFields[ nX , 01 ] + ", "
				Next nX
			EndIF	
			aGetMarcFields	:= aClone( aGetSPGFields )
			cQryMarcFields	:= cQrySPGFields
			nGetMarcFields	:= nGetSPGFields
		EndIF
		cIniData	:= Dtos( aTabCalend[ 01			, CALEND_POS_DATA ] - 7 )
		cFimData	:= Dtos( aTabCalend[ nLenTabCal , CALEND_POS_DATA ] + 7 )
		cAliasQuery := ( "__Q" + cAliasQuery + "QRY" )
		cQuery := "SELECT "
		cQuery += cQryMarcFields
		cQuery += "R_E_C_N_O_ RECNO "
		cQuery += " FROM "
		cQuery += InitSqlName(cAlias)
		cQuery += " WHERE "
		cQuery += cPrefixo + "FILIAL='"+cFil+"'"
		cQuery += " AND "
		cQuery += cPrefixo + "MAT='"+cMat+"'"
		cQuery += " AND "
		cQuery += cPrefixo + "DATA>='"+cIniData+"'"
		cQuery += " AND "
		cQuery += cPrefixo + "DATA<='"+cFimData+"'"
		IF ( lChkPerAponta )
			cQuery += " AND "
			cQuery += " ( "
			cQuery +=		cPrefixo + "PAPONTA='"+cPerAponta+"'"
			cQuery += 		" OR "
			cQuery +=		cPrefixo + "PAPONTA='"+Space(Len(cPerAponta))+"'"
			cQuery += " ) "
		EndIF
		cQuery += " AND "
		cQuery += "D_E_L_E_T_=' ' "
		cQuery += "ORDER BY " + SqlOrder( (cAlias)->( IndexKey() ) )
		cQuery := ChangeQuery(cQuery)
		IF ( lQueryOpened := MsOpenDbf(.T.,"TOPCONN",TcGenQry(NIL,NIL,cQuery),cAliasQuery,.F.,.T.) )
			For nX := 1 To nGetMarcFields
				IF ( aGetMarcFields[ nX , 02 ] <> "C" )
					TcSetField(cAliasQuery,aGetMarcFields[nX,01],aGetMarcFields[nX,02],aGetMarcFields[nX,03],aGetMarcFields[nX,04])
				EndIF
			Next nX
			TcSetField(cAliasQuery,"RECNO","N",10,0)
		Else
			cAliasQuery := cAlias
		EndIF	

	EndIF

	cFilMat := ( cFil + cMat )

	IF !( lQueryOpened )
		cAliasQuery := cAlias
		( cAliasQuery )->( dbSeek( cFilMat , .F. ) )
	EndIF		



	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Obtem as Marcacoes validas para o Periodo                    Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	While ( cAliasQuery )->( !Eof() .and. ( &( cPrefixo+"FILIAL+"+cPrefixo+"MAT" ) == cFilMat ) )

		//Verifica se deve carregar as marcacoes desconsideradas
		If lPort1510 .and. !lLoadDel
			If ( cAliasQuery )->( &(cPrefixo+"TPMCREP") ) == "D"
				( cAliasQuery )->( dbSkip() )
				Loop
			EndIf
		EndIf

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Verificando a Ordem das Marcacoes                            Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( lOrdem )
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Ignora Marcacoes nao Ordenadas                               Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF Empty( cAtuOrdem := ( cAliasQuery )->( &( cPrefixo+"ORDEM" ) ) )
				( cAliasQuery )->( dbSkip() )
				Loop
			EndIF	
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Obtem String de Data Hora da Marcacao Referente a Ordem AtualЁ
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			cDtHrAtu 	:= ( cAliasQuery )->( DataHora2Str( &( cPrefixo+"DATA" ) , &( cPrefixo+"HORA" ) ) )
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Ignora Marcacoes Fora dos Limites Considerando a Ordem 	   Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/     
			//-- Verifica a ordem se nao for checar o periodo de apontamento ou
			//-- se for para checar, mas o periodo de apontamento estah vazio (ou seja verifico a ordem pois a 
			//-- checagem do periodo nao consiguirah verificar se a marcacao se encontra entre os limites do periodo)
			IF !( lChkPerAponta ) .OR. ( lChkPerAponta .and. Empty( (cAliasQuery)->( &(cPrefixo+"PAPONTA") ) ) )
				IF (;
				(;
				( cAtuOrdem >= cPriOrdem   ) .and. ( cDtHrAtu < cDtHrLimIni );	//Marcacao de Periodo Posterior
				) .or. ;
				(;
				( cAtuOrdem <= cUltOrdem   ) .and. ( cDtHrAtu > cDtHrLimFim );	//Marcacao de Periodo Anterior
				);
				)		
					( cAliasQuery )->( dbSkip() )
					Loop
				EndIF

				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				ЁSe for a Primeira Ordem, compara Horarios em Relacao ao LimiteЁ
				ЁFinal da Proxima Ordem									   	   Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF ( cAtuOrdem == cPriOrdem )
					IF Empty( nPosPrxOrd )
						cPrxOrdem	:= StrZero( ( Val( cAtuOrdem ) + 1 ) , __nTamP8Ordem )
						nPosPrxOrd	:= aScan(;
						aTabCalend , { |x|;
						( x[ CALEND_POS_ORDEM ] == cPrxOrdem ) .and.;
						!Empty( x[ CALEND_POS_LIM_MARCACAO , 01 ] ) .and.;
						( x[ CALEND_POS_TIPO_MARC ] <> "1E" );
						};
						)
						IF ( nPosPrxOrd > 0 )
							cDtHrPrxOrd := DataHora2Str(;
							aTabCalend[ nPosPrxOrd , CALEND_POS_LIM_MARCACAO , 01 ],;
							aTabCalend[ nPosPrxOrd , CALEND_POS_LIM_MARCACAO , 02 ];
							)
						EndIF
					EndIF
					IF ( nPosPrxOrd > 0 )
						IF ( cDtHrAtu > cDtHrPrxOrd )
							( cAliasQuery )->( dbSkip() )
							Loop
						EndIF
					EndIF	
				EndIF
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				ЁSe for a Ultima Ordem, compara Horarios em Relacao ao   LimiteЁ
				ЁInicial da Ordem Anterior       							   Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF ( cAtuOrdem == cUltOrdem )
					IF Empty( nPosAntOrd )
						cAntOrdem	:= StrZero( ( Val( cAtuOrdem ) - 1 ) , __nTamP8Ordem )
						nPosAntOrd	:= aScan(;
						aTabCalend , { |x|;
						( x[ CALEND_POS_ORDEM ] == cAntOrdem ).and.; 
						( x[ CALEND_POS_TIPO_MARC ] == "1E" );
						};
						)
						IF ( nPosAntOrd > 0 )
							cDtHrAntOrd := DataHora2Str(;
							aTabCalend[ nPosAntOrd , CALEND_POS_LIM_MARCACAO , 01 ],;
							aTabCalend[ nPosAntOrd , CALEND_POS_LIM_MARCACAO , 02 ];
							)
						EndIF
					EndIF
					IF ( nPosAntOrd > 0 )
						IF ( cDtHrAtu <= cDtHrAntOrd )
							( cAliasQuery )->( dbSkip() )
							Loop
						EndIF
					EndIF	
				EndIF
			Endif	
		Else
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Ignora Marcacoes Fora dos Limites Considerando o Serial      Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF (;
			( cAliasQuery )->(;
			(;
			nSerMarc := __fDHtoNS( &( cPrefixo+"DATA" ),&( cPrefixo+"HORA" ) );
			);
			) < nSerIni;
			.or.;
			( nSerMarc > nSerFim );
			)
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Ignora Marcacoes Fora dos Limites Considerando o Serial      Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				( cAliasQuery )->( dbSkip() )
				Loop
			EndIF
		EndIF

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Ignora Marcacoes Fora do Periodo de Apontamento              Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( lChkPerAponta )
			IF ( !Empty( (cAliasQuery)->( &(cPrefixo+"PAPONTA") ) ) .and. ( (cAliasQuery)->( &(cPrefixo+"PAPONTA") ) <> cPerAponta ) )
				( cAliasQuery )->( dbSkip() )
				Loop
			EndIF	
		EndIF

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Verifica se Deve Carregar as Marcacoes Automaticas           Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( !( lGetMarcAuto ) .and. ( cAliasQuery )->( &( cPrefixo+"FLAG" ) == "A" .and. Eval( bCondMarcAut ) ) )
			IF !( lQueryOpened )
				aAdd( aRecsMarcAut , ( cAliasQuery )->( Recno() ) )
			Else
				aAdd( aRecsMarcAut , ( cAliasQuery )->( RECNO ) )
			EndIF
			( cAliasQuery )->( dbSkip() )
			Loop
		EndIF

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Carrega as Marcacoes do Funcionario                          Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		aAdd( aMarcacoes , Array( ELEMENTOS_AMARC ) )
		nLenMarc := Len( aMarcacoes )
		( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_DATA   ] := &(cPrefixo+"DATA")	)					//01 - Data
		( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_HORA   ] := &(cPrefixo+"HORA")	)					//02 - Hora
		( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_ORDEM  ] := &(cPrefixo+"ORDEM")	)				//03 - Ordem
		( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_FLAG   ] := &(cPrefixo+"FLAG")	)					//04 - Flag
		IF ( lRecno )
			IF !( lQueryOpened )
				( cAliasQuery )->(aMarcacoes[ nLenMarc , AMARC_RECNO ] := Recno() 	)					//05 - Recno 
			Else                                                                                	
				( cAliasQuery )->(aMarcacoes[ nLenMarc , AMARC_RECNO ] := RECNO		)				//05 - Recno 
			EndIF
		Else
			aMarcacoes[ nLenMarc , AMARC_RECNO ] := 0														//05 - Recno
		EndIF
		( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_TURNO		] := &(cPrefixo+"TURNO")	)			//06 - Turno
		( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_FUNCAO		] := &(cPrefixo+"FUNCAO")	)			//07 - Funcao 
		( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_GIRO		] := &(cPrefixo+"GIRO") 	)			//08 - Giro
		( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_CC			] := &(cPrefixo+"CC")		)			//09 - Centro de Custo
		( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_APONTA		] := &(cPrefixo+"APONTA")	)			//10 - Flag de Apontamento
		( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_RELOGIO		] := &(cPrefixo+"RELOGIO")	)			//11 - Relogio
		( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_TIPOMARC	] := &(cPrefixo+"TPMARCA")	)			//12 - Tipo da Marcacao
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Verifica se a Marcacao sera ordenada                         Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		lNotOrdena := (;
		( aMarcacoes[ nLenMarc , AMARC_FLAG ] $ "M,I" ) .and.;
		!Empty( aMarcacoes[ nLenMarc , AMARC_ORDEM  ] );
		)		
		aMarcacoes[ nLenMarc , AMARC_L_ORIGEM ] := lNotOrdena												//13 - Logico Origem 
		aMarcacoes[ nLenMarc , AMARC_DTHR2STR ] := DataHora2Str(;                                           
		aMarcacoes[ nLenMarc , AMARC_DATA ] ,;
		aMarcacoes[ nLenMarc , AMARC_HORA ]  ;
		)                                           //14 - String de Data/Hora para aSort
		( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_PERAPONTA	] := &(cPrefixo+"PAPONTA")	)	   		//15 - Periodo de Apontamento
		If lPort1510
			( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_SEQ			] := &(cPrefixo+"SEMANA") 	)
			( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_DATAAPO		] := &(cPrefixo+"DATAAPO") 	)		//25 - Data de Apontamento
			( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_NUMREP		] := &(cPrefixo+"NUMREP") 	)		//26 - Numero do REP
			( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_TPMCREP		] := &(cPrefixo+"TPMCREP")	)		//27 - Tipo de Marcacao no REP
			( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_TIPOREG		] := &(cPrefixo+"TIPOREG")	)		//28 - Tipo de Registro
			( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_MOTIVRG		] := &(cPrefixo+"MOTIVRG")	)		//29 - Motivo da desconsideracao/inclusao
			( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_EMPORG		] := &(cPrefixo+"EMPORG")	)		//31 - Empresa Origem da marcacao
			( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_FILORG		] := &(cPrefixo+"FILORG")	)		//32 - Filial Origem da marcacao
			( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_MATORG		] := &(cPrefixo+"MATORG")	)		//33 - Matricula Origem da marcacao
			( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_DHORG		] := &(cPrefixo+"DHORG")	)		//34 - Data/Hora Origem da marcacao
			( cAliasQuery )->( aMarcacoes[ nLenMarc , AMARC_IDORG		] := &(cPrefixo+"IDORG")	)       //35 - Identificacao da Origem da marcacao
		EndIf
		( cAliasQuery )->( dbSkip() )
	End While

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Fecha a Query e Seta a Area do Arquivo Original              Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( ( lQueryOpened ) .and. ( Select( cAliasQuery ) > 0 ) )
		( cAliasQuery )->( dbCloseArea() )
		dbSelectArea( cAlias )
	EndIF	

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Restaura a Ordem de Entrada                                  Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF !( nSvIndexOrd == IF( lOrdem , 1 , 2 ) )
		( cAlias )->( dbSetOrder( nSvIndexOrd ) )
	EndIF	

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Verifica as Folgas Automaticas apenas Quando Marcacoes ja  tiЁ
	Ё verem Sido Ordenadas										   Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( ( lDiasFolga ) .and. ( lOrdem ) )
		cCod036N := PosSP9("036N",cFil,"P9_CODIGO",2)
		fDiasFolga(aClone(aMarcacoes),@aTabCalend,dPerIni,dPerFim,cCod036N,( cAlias == "SPG" ) , lGrvFolgPa )
	EndIF

End Sequence

/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Restaura a Area de Entrada                                   Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
RestArea( aSvAlias )

Return( lGetMarcOk )

Static Function CriaCalend(	dDataIni	,; //01 -> Data Inicial do Periodo
		 				dDataFim	,; //02 -> Data Final do Periodo
						cTno		,; //03 -> Turno Para a Montagem do Calendario
						cSeq		,; //04 -> Sequencia Inicial para a Montagem Calendario
						aTabPadrao	,; //05 -> Array Tabela de Horario Padrao
						aTabCalend	,; //06 -> Array com o Calendario de Marcacoes
						cFil		,; //07 -> Filial para a Montagem da Tabela de Horario
						cMat		,; //08 -> Matricula para a Montagem da Tabela de Horario
						cCc			,; //09 -> Centro de Custo para a Montagem da Tabela
						aTurnos		,; //10 -> Array com as Trocas de Turno
						aExcePer	,; //11 -> Array com Todas as Excecoes do Periodo
						lExecQryTop ,; //12 -> Se executa Query para a Montagem da Tabela Padrao
						lSncMaMe	,; //13 -> Se executa a funcao se sincronismo do calendario
						lForceNew	,; //14 -> Se Forca a Criacao de Novo Calendario
						aMarcacoes  ;  //15 -> Array com marcacoes para tratamento de Turnos Opcionais
					)

Local lCriaCalOk	:= .T.
Local lNewCalend	:= .F.
Local lChkMat		:= ( cMat <> NIL )
Local lAcumulado	:= .F.
Local aTipo
Local dDataAux
Local dPerIni
Local dPerFim
Local dPerAuxIni
Local dPerAuxFim
Local dIniCalend
Local dFimCalend
Local bQualSeq
Local nPosTrcT
Local nLoop
Local nLoops

local __dPerCalIni := nil
local __dPerCalFim := nil

DEFAULT lSncMaMe	:= .F.
DEFAULT lForceNew	:= .T.
DEFAULT aMarcacoes	:= {}
DEFAULT __lChkTnoOpc	:= SuperGetMv("MV_TNOOPC",NIL,"N") == "S"
DEFAULT lPnmTabCalen	:= ExistBlock( "PNMTABC01" )

Begin Sequence

	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Garanto que dDataFim nunca sera menor que dDataIni          Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( dDataFim < dDataIni )
		dDataAux := dDataIni
		dDataIni := dDataFim
		dDataFim := dDataAux	
	EndIF

	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Verifica se Devera Criar Novo Calendario                    Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( ( lChkMat ) .and. ( lForceNew ) )
		IF ( ( __dPerCalIni == NIL ) .or. ( __dPerCalFim == NIL ) )
			IF !( lCriaCalOk := GetPonMesDat( @__dPerCalIni , @__dPerCalFim , cFil ) )
				Break
			EndIF
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Garanto que __dPerCalFim nunca sera menor que __dPerCalIni  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF ( __dPerCalFim < __dPerCalIni )
				dDataAux 		:= __dPerCalIni
				__dPerCalIni	:= __dPerCalFim
				__dPerCalFim	:= dDataAux	
			EndIF
		EndIF	
		dPerIni := __dPerCalIni
		dPerFim := __dPerCalFim
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Forca a Criacao de um novo Calendario sempre que o   PeriodoЁ
		Ё for Diferente do Periodo Atual para que Busquemos o Turno	 eЁ
		Ё a Sequencia Referentes a Data Inicial de Geracao do  CalendaЁ
		Ё rio														  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		lNewCalend := ( dDataIni <> dPerIni )	
	Else
		dPerIni := dDataIni
		dPerFim := dDataFim
	EndIF					  

	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Para Periodos Anteriores Criar novo Calendario apenas QuandoЁ
	Ё nao Existir Troca de Turno para o Inicio do Periodo         Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( ( lChkMat ) .and. ( lForceNew ) )
		IF !( lNewCalend ) 
			IF ( dDataFim < dPerIni )
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Remonta o Calendario Apenas se Nao Existir Troca de Turno paЁ
				Ё ra o Primeiro dia da Montagem do Calendario                 Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				fTrocaTno( Min( dPerIni , dDataIni ) , Max( dPerFim , dDataFim ) , @aTurnos , NIL , NIL , .F. )
				IF ( lNewCalend := ( ( nPosTrcT := aScan( aTurnos , { |x| x[2] == If(dDataIni < SRA->RA_ADMISSA .and. dDataFim >= SRA->RA_ADMISSA, SRA->RA_ADMISSA, dDataIni) } ) ) == 0 ) )
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Para Periodos Anteriores Criar novo Calendario apenas QuandoЁ
					Ё nao Existir Troca de Turno para o Inicio do Periodo         Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					IF ( Len( aTurnos ) > 0 )
						dPerIni	:= aTurnos[ 01 , 02 ]
						dPerFim := ( dPerIni + ( ( dDataFim - dDataIni ) + 1 ) )
						cTno	:= aTurnos[ 01 , 01 ]
						cSeq	:= aTurnos[ 01 , 03 ]
					EndIF
				Else
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Se Tiver Troca de Turno, os Turnos e Sequencias Serao  RetorЁ
					Ё nados pelo Proprio Calendario                               Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					dPerIni := dDataIni
					dPerFim := dDataFim
					cTno	:= aTurnos[ nPosTrcT , 01 ]
					cSeq	:= aTurnos[ nPosTrcT , 03 ]
				EndIF
			EndIF	
		Else
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Remonta o Calendario Apenas se Nao Existir Troca de Turno paЁ
			Ё ra o Primeiro dia da Montagem do Calendario                 Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			fTrocaTno( Min( dPerIni , dDataIni ) , Max( dPerFim , dDataFim ) , @aTurnos , NIL , NIL , .F. )
			IF !( lNewCalend := ( ( nPosTrcT := aScan( aTurnos , { |x| x[2] == If(dDataIni < SRA->RA_ADMISSA .and. dDataFim >= SRA->RA_ADMISSA, SRA->RA_ADMISSA, dDataIni) } ) ) == 0 ) )
				dPerIni	:= dDataIni
				dPerFim	:= dDataFim
				cTno	:= aTurnos[ nPosTrcT , 01 ]
				cSeq	:= aTurnos[ nPosTrcT , 03 ]
			EndIF
		EndIF
	EndIF

	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Verifica a Data para a Montagem do 1o Calendario			  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( lNewCalend )
		IF ( dDataIni > dPerFim )
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Inicio do Periodo Solicitado Posterior ao Periodo em Aberto Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF ( aScan( aTurnos , { |x| x[2] > dPerFim .and. x[2] <= dDataFim } ) > 0 )
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Se Houver Troca de Turno, considera a Menor e a Maior   DataЁ
				Ё para a Montagem do Calendario para que sejam Consideradas asЁ
				Ё Trocas de Turno											  Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				dIniCalend	:= Min( dPerIni , dDataIni )
				dFimCalend	:= Max( dPerFim , dDataFim )
			Else
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Caso Contrario o Turno e a Sequencia serao retornados   pelaЁ
				Ё fQualSeq()												  Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				dIniCalend	:= dPerIni
				dFimCalend	:= dPerFim
			EndIF
		ElseIF ( dDataFim < dPerIni )
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Final do Periodo Solicitado Anterior ao Periodo em Aberto   Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			dIniCalend	:= dPerIni
			dFimCalend	:= dPerFim
		ElseIF ( dDataIni <> dPerIni )
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Periodo Solicitado Diferente do Periodo em Aberto			  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			dIniCalend	:= Min( dPerIni , dDataIni )
			dFimCalend	:= Max( dPerFim , dDataFim )
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Se Nao Tiver Troca de Turno no Inicio do Periodo para a GeraЁ
			Ё cao do Primeiro Calendario, Verifica o Periodo Anterior	  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF ( aScan( aTurnos , { |x| x[2] == dIniCalend } ) == 0 )
				dPerAuxIni := dPerIni
				dPerAuxFim := dPerFim
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Cria o Calendario do Periodo Anterior                       Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF !( lCriaCalOk := PerAponta( @dPerAuxIni , @dPerAuxFim , ( dPerIni - 1 ) , .F. , cFil , .T. , NIL , .F. , .T. ) )
					Break
				EndIF
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Carrega as Trocas de Turno a Partir do Inicio do Periodo  AnЁ
				Ё Terior													  Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				fTrocaTno( dPerAuxIni , dFimCalend , @aTurnos , NIL , NIL , .F. )
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Busca a Primeira Troca inferior ao Periodo para a Geracao doЁ
				Ё Calendario          										  Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF ( ( nPosTrcT := aScan( aTurnos , { |x| x[2] <= dIniCalend } ) ) > 0 )
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Busca a Troca mais Proxima                                  Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					nLoops := ( nPosTrcT + 1 )
					While ( ( nLoops := aScan( aTurnos , { |x| x[2] <= dIniCalend } , nLoops ) ) > 0 )
						nPosTrcT := nLoops
						++nLoops
					End While
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Adiciona a Troca de Turno para o Inicio do Periodo para a GeЁ
					Ё racao do Calendario										  Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					IF ( nPosTrcT > 0 )
						aAdd( aTurnos , aClone( aTurnos[ nPosTrcT ] ) )
						aTurnos[ Len( aTurnos ) , 02 ] := dIniCalend
						/*/
						зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						Ё Ordena as Trocas por Ordem de Data						  Ё
						юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						aSort( @aTurnos , NIL , NIL , { |x,y| ( x[2] < y[2] ) } )
					EndIF
				EndIF
			EndIF
		EndIF
	Else
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Neste Caso o Periodo Solicitado eh Equivalente ao Periodo emЁ
		Ё Aberto													  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		dIniCalend	:= dPerIni
		dFimCalend	:= dPerFim
	EndIF     
    
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Verifica Se Calendario e do Periodo Anterior			  	  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
    lAcumulado := ( dFimCalend < dPerIni )
	
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Cria o Calendario do Periodo Atual       				  	  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF !( lCriaCalOk := CalendCria(	dIniCalend								,; //01 -> Data Inicial do Periodo
		 		  					dFimCalend								,; //02 -> Data Final do Periodo
				  					cTno									,; //03 -> Turno Para a Montagem do Calendario
				  					cSeq									,; //04 -> Sequencia Inicial para a Montagem Calendario
					  				@aTabPadrao								,; //05 -> Array Tabela de Horario Padrao
					  				@aTabCalend								,; //06 -> Array com o Calendario de Marcacoes
					  				cFil									,; //07 -> Filial para a Montagem da Tabela de Horario
					  				cMat									,; //08 -> Matricula para a Montagem da Tabela de Horario
					  				cCc										,; //09 -> Centro de Custo para a Montagem da Tabela
				  					@aTurnos								,; //10 -> Array com as Trocas de Turno
				  					@aExcePer								,; //11 -> Array com Todas as Excecoes do Periodo
				  					lExecQryTop 							,; //12 -> Se executa Query para a Montagem da Tabela Padrao
				  					( ( lSncMaMe ) .and. !( lNewCalend ) )	,; //13 -> Se executa a funcao se sincronismo do calendario
				  					lAcumulado								,; //14 -> Se o Calendario eh do periodo anterior
				  					aMarcacoes								;  //15 -> Array de Marcacoes para tratamento de Turnos Opcionais
					  			);
		 )				  			
		Break
	EndIF

	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Se nao for Criar novo Calendario, Abandona				  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF !( lNewCalend )
		Break
	EndIF

	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Obtem o Turno para o Novo Calendario       			  	  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	cTno	:= GetInfoPosTab(	CALEND_POS_TURNO	,;	//01 -> Posicao em aTabCalend para Obtencao da Informacao
								"1E"				,;	//02 -> Flag da Marcacao "1E,1S,..."
								dDataIni			,;	//03 -> Data em aTabCalend
								aTabCalend			 ;	//04 -> Calendario de Marcacoes
				   		 	)
	IF Empty( cTno )
		IF ( dDataFim < dPerIni )
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Pode Ocorrer Turno em Branco para Periodo Anterior		  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			cTno := GetInfoPosTab(	CALEND_POS_TURNO	,;	//01 -> Posicao em aTabCalend para Obtencao da Informacao
									"1E"				,;	//02 -> Flag da Marcacao "1E,1S,..."
									dIniCalend			,;	//03 -> Data em aTabCalend
									aTabCalend			 ;	//04 -> Calendario de Marcacoes
					   		 	 )
		Else
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Ou Quando a Existe Jornada Continua e a Data Inicial nao corЁ
			Ё responte ao Inicio da Jornada								  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			aTipo	:= { "1E" , "1S" , "2E" , "2S" , "3E" , "3S" , "4E" , "4S" }
			nLoops	:= Len( aTipo )
			For nLoop := 2 To nLoops
				cTno := GetInfoPosTab(	CALEND_POS_TURNO	,;	//01 -> Posicao em aTabCalend para Obtencao da Informacao
										aTipo[ nLoop ]		,;	//02 -> Flag da Marcacao "1E,1S,..."
										dDataIni			,;	//03 -> Data em aTabCalend
										aTabCalend			 ;	//04 -> Calendario de Marcacoes
					 	 			  )
				IF !Empty( cTno )
					Exit
				EndIF
			Next nLoop
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Se ainda assim nao achou o turno, procura a Partir do  PerioЁ
			Ё do Final do Periodo em Aberto                               Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF Empty( cTno )
				dPerIni := ( dPerFim - 1 )
				While ( Empty( cTno ) .and. ( ( ++dPerIni ) < dDataFim ) )
					For nLoop := 1 To nLoops
						cTno := GetInfoPosTab(	CALEND_POS_TURNO	,;	//01 -> Posicao em aTabCalend para Obtencao da Informacao
												aTipo[ nLoop ]		,;	//02 -> Flag da Marcacao "1E,1S,..."
												dPerIni				,;	//03 -> Data em aTabCalend
												aTabCalend			 ;	//04 -> Calendario de Marcacoes
							 	 			  )
						IF !Empty( cTno )
							Exit
						EndIF
					Next nLoop
				End While
			EndIF
		EndIF
	EndIF					   		 	

	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Obtem a Sequencia para o Novo Calendario       			  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	cSeq	:= GetInfoPosTab(	CALEND_POS_SEQ_TURNO	,;	//01 -> Posicao em aTabCalend para Obtencao da Informacao
								"1E"					,;	//02 -> Flag da Marcacao "1E,1S,..."
								dDataIni				,;	//03 -> Data em aTabCalend
								aTabCalend				 ;	//04 -> Calendario de Marcacoes
				   		 	)

	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Retorna a Sequencia do Proximo Periodo 					  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	bQualSeq	:= { || IF( Empty( cSeq ) , fQualSeq( aClone( aTabCalend ) , @aTabPadrao , dDataIni , cTno, aClone( aTurnos ) ) , cSeq ) }

	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Cria o Calendario do Periodo Selecionado					  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF !( lCriaCalOk := CalendCria(	dDataIni			,; //01 -> Data Inicial do Periodo
		 		  					dDataFim			,; //02 -> Data Final do Periodo
					  				cTno				,; //03 -> Turno Para a Montagem do Calendario
					  				Eval( bQualSeq )	,; //04 -> Sequencia Inicial para a Montagem Calendario
					  				@aTabPadrao			,; //05 -> Array Tabela de Horario Padrao
					  				@aTabCalend			,; //06 -> Array com o Calendario de Marcacoes
					  				cFil				,; //07 -> Filial para a Montagem da Tabela de Horario
				  					cMat				,; //08 -> Matricula para a Montagem da Tabela de Horario
				  					cCc					,; //09 -> Centro de Custo para a Montagem da Tabela
				  					@aTurnos			,; //10 -> Array com as Trocas de Turno
					  				@aExcePer			,; //11 -> Array com Todas as Excecoes do Periodo
					  				lExecQryTop 		,; //12 -> Se executa Query para a Montagem da Tabela Padrao
					  				lSncMaMe			 ; //13 -> Se executa a funcao se sincronismo do calendario
					  			);
		 )				  			
		Break
	EndIF			  			
	
End Sequence

/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Ponto de Entrada para edicao do array aTabCalend             Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
IF ( lPnmTabCalen )
	IF ( ValType( uRet := ExecBlock("PNMTABC01",.F.,.F., { aTabCalend, lCriaCalOk, cFil, cMat }) ) == "A" )
		aTabCalend := aClone(uRet)
		uRet	   := NIL
	EndIF
EndIF
Return( lCriaCalOk )