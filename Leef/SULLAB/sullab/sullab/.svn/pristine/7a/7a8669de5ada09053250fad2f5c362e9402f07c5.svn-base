#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOPCONN.CH'

/*/-----------------------------------------------------------------/
{Protheus.doc} CRIASDBD
Ponto de entrada executado logo após a criação do registro no SDB

@type  User Function - Ponto de Entrada
@author Jean Rehermann - Solutio IT
@since 10/09/2019
@version P12

@return .T.
/-----------------------------------------------------------------/*/

USER FUNCTION CRIASDBD()

Local _cGrvPri    := ''
Local _cQuery    := ''
Local _cAliasQry := ''
Local _cUltMesa  := ''
Local _cProxMesa := ''
Local _nRecSDB    := PARAMIXB
Local _aAreaSDB  := GetArea()
Local cPrior     := SuperGetMV('MV_WMSPRIO', .F., '' )
Local _lRadioF   := ( SuperGetMV('MV_RADIOF', .F., 'N') == 'S' ) // Jean Rehermann - Solutio IT - Não executar quando RF OFF

If _lRadioF

	dbSelectArea("SDB")
	dbGoTo( _nRecSDB )

	IF SDB->DB_SERVIC ='001' .And. SDB->DB_ORIGEM == 'SC9' .And. SDB->DB_ATUEST = 'N'

		//Localiza ultima mesa que recebeu um pedido no dia de hoje
		_cQuery := " SELECT TOP 100 ISNULL(TAB.DB_ENDDES,'') ULTMESA, TAB.R_E_C_N_O_ FROM ( "
		_cQuery += " SELECT DB_FILIAL, DB_ENDDES, DB_DOC, R_E_C_N_O_ "
		_cQuery += " FROM "+RetSqlName("SDB")+" SDB "
		_cQuery += " WHERE DB_FILIAL = '"+ SDB->DB_FILIAL +"' "
		_cQuery += " AND DB_SERVIC   = '001' "
		_cQuery += " AND DB_DATA     = '"+ DtoS( dDataBase ) +"' "
		_cQuery += " AND D_E_L_E_T_  = ' ' "
		_cQuery += " AND DB_ESTORNO = ' ' "
		_cQuery += " WHERE TAB.DB_ENDDES LIKE 'MESA%' "
		_cQuery += " ORDER BY TAB.R_E_C_N_O_ DESC"

		_cAliasQry := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,_cQuery),_cAliasQry,.F.,.T.)
		(_cAliasQry)->( dbGoTop() )

		_cUltMesa := (_cAliasQry)->ULTMESA

		(_cAliasQry)->(DbCloseArea())

		If !Empty(_cUltMesa)

			_cProxMesa := SOMA1( ALLTRIM( _cUltMesa ) )

			_cQuery := " SELECT COUNT(*) NMESA FROM "+RetSqlName("SBE")+" SBE"
			_cQuery += " WHERE SBE.BE_FILIAL = '"+ SDB->DB_FILIAL +"' "
			_cQuery += " AND SBE.BE_LOCALIZ = '"+ _cProxMesa +"' "
			_cQuery += " AND SBE.BE_STATUS <> '3' "
			_cQuery += " AND SBE.D_E_L_E_T_ = ' ' "

			_cAliasQry := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,_cQuery),_cAliasQry,.F.,.T.)

			If !(_cAliasQry)->NMESA > 0
				_cProxMesa := "MESA01"
			EndIf

			(_cAliasQry)->(DbCloseArea())

		Else
			_cProxMesa := 'MESA01'
		EndIf

		dbSelectArea("SDB")
		dbGoTo( _nRecSDB )

		IF SDB->DB_TAREFA = '002'  // Apanhe

			IF SDB->DB_ATIVID = '015'  // Separar Produto

				SDB->( Reclock("SDB",.F.) )
					SDB->DB_ENDDES  := _cProxMesa
				SDB->( MSUNLOCK() )

			ENDIF

		ELSEIF SDB->DB_TAREFA = '003' // Conferencia

			IF SDB->DB_ATIVID = '022'  // Conferir Mercadoria
				SDB->( Reclock("SDB",.f.) )
					SDB->DB_LOCALIZ := _cProxMesa
					SDB->DB_ENDDES  := "DOCAEXP"
					SDB->DB_RHFUNC  := "00000" // Para não ser convocado no coletor
				SDB->( MSUNLOCK() )
			ENDIF

		ENDIF

	// Serviço de reabastecimento
	ELSEIF  SDB->DB_SERVIC = '005'  // Armazengem

		// Jean Rehermann - Solutio IT - Altera a prioridade para que atividade seja considerada a mais prioritária
		IF SDB->DB_TAREFA = '001'  // Reabastecimento
			IF SDB->DB_ATIVID = '009'  // Reabastecimento de picking
				Reclock( "SDB", .F. )
					SDB->DB_PRIORI := "AA"+ SDB->DB_DOC
				SDB->( MsUnLock() )
			ENDIF
		ENDIF

	ENDIF

	// Serviço de Recebimento, Tarefa de conferência e endereçamento e atividade de conferência e endereçamento
	If ( SDB->DB_SERVIC $ '003/014' .And. ( ( SDB->DB_TAREFA == '009' .And. SDB->DB_ATIVID == '041' ) .Or. ( SDB->DB_TAREFA == '014' .And. SDB->DB_ATIVID == '042' ) .Or. ( SDB->DB_TAREFA == '003' .And. SDB->DB_ATIVID == '022' ) ) )

		Reclock( "SDB", .F. )

			If Empty( SDB->DB_SEQPRI )
				SDB->DB_SEQPRI := WMSBuscaSeqPri( SDB->( Recno() ) )
			EndIf

			If Empty( SDB->DB_PRIORI ) .Or. AllTrim( SDB->DB_PRIORI ) == 'ZZ'
				_cGrvPri := "ZZ" + IIf( Empty( cPrior ), '', &cPrior ) + StrZero( Val( SDB->DB_ITEM ), 2 )
				SDB->DB_PRIORI := _cGrvPri
			EndIf

		SDB->( MsUnLock() )

	EndIf

ENDIF

RestArea( _aAreaSDB )

RETURN(.T.)