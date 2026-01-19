#INCLUDE "PROTHEUS.CH"

User Function IPS057()

	Local _nRetorno := 0
	Local _aArea := GetArea()
	Local _nDiaHora := 0
	Local _lAfast := .F. // Nao ha afastamento
	
	// Tempo de trabalho
	_nTrabalhado := U_Idade( SRA->RA_ADMISSA, dDataDem, .F. )
	// Idade
	_nIdade      := U_Idade( SRA->RA_NASC, dDataBase, .F. )
	
	If( cTipRes $ M_TIPORES )

		If( SRA->RA_SINDICA == "01" )

			// Caso haja afastamentos por motivo diferente de Ferias, perde o beneficio
			dbSelectArea("SR8")
			dbSetOrder(1)
			If( dbSeek( xFilial("SR8") + SRA->RA_MAT ) )
				While !SR8->( Eof() ) .And. xFilial("SR8") + SR8->R8_MAT == SRA->RA_FILIAL + SRA->RA_MAT
					If( SR8->R8_TIPO <> 'F' )
						_lAfast := .T. // Ha afastamento
						Exit
					EndIf
					SR8->( dbSkip() )
				End
			EndIf

			If( _nIdade >= 45 .And. !_lAfast )

				If( _nTrabalhado >= 10 )
					_nRetorno := SALMES
					_nDiaHora := 30
				ElseIf( _nTrabalhado >= 5 .And. _nTrabalhado < 10  )
					_nRetorno := SALMES / 2
					_nDiaHora := 15
				EndIf

			EndIf

		ElseIf( SRA->RA_SINDICA == "03" )
		
			_nTrabalhado := U_Idade( SRA->RA_ADMISSA, dDataDem, .T. )

			If( _nTrabalhado > 60 )
			
				_nMeses := ( _nTrabalhado - 60 )
				_nFracao := 5 / 12
				_nFracao := Iif( _nMeses > 6, _nMeses * _nFracao, 0 )
				
				_nRetorno := SALDIA * _nFracao
				_nDiaHora := Iif( _nMeses > 6, _nFracao, 0 )

			EndIf
			
		EndIf

	EndIf

	RestArea( _aArea )

	FGeraVerba( "185", _nRetorno, _nDiaHora )

Return( _nRetorno )

/*
Funcao IDADE - Calcula diferenca de tempo am anos ou meses
 
 Idade( Exp1, Exp2, Exp3 ) => Ret1
 
 Exp1 = Data inicial a ser comparada (exemplo: data de nascimento) - Tipo D
 Exp2 = Data final a ser comparada (exemplo: data de hoje)         - Tipo D
 Exp3 = Infoma se deve retornar em anos (.F.) ou meses (.T.)       - Tipo L
*/

User Function Idade( _dData, _dDataDif, _lMes )

	Local _nAnos  := Val( Substr( DTOS( _dDataDif ), 1, 4 ) ) - Val( SubStr( DTOS( _dData ), 1, 4 ) )
	Local _nMeses := Val( STR(Month( _dDataDif ) )) - Val( STR(Month( _dData ) ))
	Local _nDias  := Val( Substr( DTOS( _dDataDif ), 7 ) ) - Val( SubStr( DTOS( _dData ), 7 ) )
	
	If _nMeses < 0
		_nAnos--
	ElseIf _nMeses == 0
		If _nDias < 0
			_nAnos--
		EndIf
	EndIf
	
	If( _lMes )
		_nAnos := _nAnos * 12
		If( _nMeses > 0  )
			_nAnos += _nMeses
		ElseIf( _nMeses < 0 )
			_nAnos += ( 12 + _nMeses )
		EndIf
	EndIf
	
Return( _nAnos )