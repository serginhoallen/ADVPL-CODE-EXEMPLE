#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบOriginal  ณ          บAutor  ณ Jean  Rehermann    บ Data ณ  07/11/2007 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบPrograma  ณCalc_PTS  บAdapt  ณ Fabio Briddi       บ Data ณ  13/02/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa chamado pelo roteiro de calculo para efetuar os   บฑฑ
ฑฑบ          ณ calculos de Premio por Tempo de Servico.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ _TmpIniPTS  - Tempo para iniciar recebimento do PTS (anos) บฑฑ
ฑฑบ          ณ _TmpAdicPTS - Tempo para novo adicional do PTS (anos)      บฑฑ
ฑฑบ          ณ _PerIniPTS  - Percentual do primeiro recebimento PTS       บฑฑ
ฑฑบ          ณ _PerAdicPTS - Percentual do adicional PTS                  บฑฑ
ฑฑบ          ณ _Sindicato  - C๓digo Sindicato para aplicar a regra        บฑฑ
ฑฑบ          ณ _Verba      - C๓digo da Verba que sera gerado o PTS        บฑฑ
ฑฑบ          ณ _Salario    - C๓digo da Verba onde Busca o Valor do Salarioบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ _nValor - Valor do Beneficio                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Industria Petroquimica do Sul                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function Calc_PTS(_TmpIniPTS,_TmpAdicPTS,_PerIniPTS,_PerAdicPTS,_Sindicato,_Verba,_Salario)

Local _nValor   := 0
Local _nTmpCasa := U_Tempo( SRA->RA_ADMISSA, .F. )
Local _nSalario := Iif( FunName() == "GPEM040", FBuscaPd("146"), SALARIO )
Local _aArea    := SRC->( GetArea() )
Local _AuxCalc  := 0
Local _nAux     := _TmpIniPTS
Local _cSindica := Iif( ValType( _Sindicato ) == "N",;
					Iif( _Sindicato <= 99 .And. _Sindicato > 0,;
					StrZero( _Sindicato, 2 ), "" ),;
					Iif( ValType( _Sindicato ) == "C",;
					Right( _Sindicato, 2 ),;
					"" ) )

If FunName() $ "GPEM020/GPEM030/GPEM040/GPEM270/GPEM250"
	If	_nTmpCasa > _TmpIniPTS .And. SRA->RA_SINDICA == _cSindica
		_AuxCalc := Int(_nTmpCasa) - _TmpIniPTS
		_nValor += Iif( _nSalario > &("M_LIMPTS"+_cSindica), &("M_LIMPTS"+_cSindica), _nSalario ) * (_PerIniPTS/100)

		_nTmpAux := Int( NoRound( ( _nTmpCasa - _TmpIniPTS ) / _TmpAdicPTS ) )
		_nValor += Iif( _nSalario > &("M_LIMPTS"+_cSindica), &("M_LIMPTS"+_cSindica), _nSalario ) * (_PerAdicPTS/100) * _nTmpAux

		FGeraVerba(_Verba,_nValor)

	EndIf
EndIf

RestArea( _aArea )
                              
Return( _nValor )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบOriginal  ณ          บAutor  ณ Jean  Rehermann    บ Data ณ  07/11/2007 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบPrograma  ณTmp_Casa  บAdapt  ณ Fabio Briddi       บ Data ณ  13/02/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para calcular o tempo de servico apartir da data    บฑฑ
ฑฑบ          ณ passada.                                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ _dData - Data apartir da qual deve ser contado o Tempo     บฑฑ
ฑฑบ          ณ _lMes  - Se .t. retorna em meses                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ _nAnos - Tempos decorrido apartir da data informada        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Industria Petroquimica do Sul                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function Tempo( _dData, _lMes )

Local _nAnos  := Val(Substr( DTOS(ddatabase),1,4)) - Val(SubStr( DTOS(_dData),1,4))
Local _nMeses := Val(   STR(Month(ddatabase)))     -    Val(STR(Month(_dData)))
Local _nDias  := Val(Substr( DTOS(ddatabase),7))   - Val(SubStr( DTOS(_dData),7))

If		_nMeses < 0
		_nAnos--
ElseIf	_nMeses == 0
		If _nDias < 0
			_nAnos--
		EndIf
EndIf

If	_lMes
	_nAnos := _nAnos * 12
	If		_nMeses > 0
			_nAnos += _nMeses
	ElseIf	_nMeses < 0
			_nAnos += ( 12 + _nMeses )
	EndIf
EndIf

Return( _nAnos )
