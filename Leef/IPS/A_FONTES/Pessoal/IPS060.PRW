#INCLUDE "protheus.ch"

/*/
Jean Rehermann - 20/03/2008
Calculo do desconto de Plano de Saude
/*/

User Function IPS060

	Local _nSoma    := 0                 // Total a ser retornado
	Local _nEmpresa := 0				 // Valor para base, empresa
	Local _cMat     := SRA->RA_MAT       // Matrícula do funcionario
	Local _cTpPlan  := SRA->RA_ASMEDIC   // Tipo de plano cadastrado no parametro 22
	Local _aDepend  := {}  // Matriz para guardar os dados dos dependentes, caso haja
	Local _nIdade   := U_Idade( SRA->RA_NASC, dDataBase, .F. )  // Idade do funcionario
	Local _nCount   := 0    // Contador
	Local _cGrauPar := '' // Grau de parentesco do dependente ou agregado.
	
	_aDepend  := {}
	dbSelectArea("SRB")
	dbSetOrder(1)
	If( dbSeek( xFilial("SRB") + _cMat ) )
		Do While !SRB->( Eof() ) .And. xFilial("SRB") == SRB->RB_FILIAL .And. SRB->RB_MAT == _cMat 
			If( !Empty( AllTrim( SRB->RB_ASMEDIC ) ) )
				aAdd( _aDepend, { U_Idade( SRB->RB_DTNASC, dDataBase, .F. ), SRB->RB_ASMEDIC, SRB->RB_GRAUPAR } )
			EndIf
			SRB->( dbSkip() )
		EndDo
	EndIf
	
	dbSelectArea("ZZF")
	dbSetOrder(1)
	If( dbSeek( xFilial("ZZF") + _cTpPlan  ) ) // Ordena por tipo de plano
		Do While !ZZF->( Eof() ) .And. xFilial("ZZF") + _cTpPlan == ZZF->ZZF_FILIAL + ZZF->ZZF_TPLANO

			If( _nIdade >= ZZF->ZZF_IDADEI .And. _nIdade <= ZZF->ZZF_IDADEF )
				_nSoma += ZZF->ZZF_TITULA * ZZF->ZZF_PERFUN / 100
				_nEmpresa += ZZF->ZZF_TITULA * ( ( 100 - ZZF->ZZF_PERFUN ) / 100 )
				Exit
			Else
                ZZF->( dbSkip() )
				Loop
			Endif
			
		EndDo
	EndIf

	For _nCount := 1 To Len( _aDepend )

		_nIdade   := _aDepend[ _nCount, 1 ]
		_cTpPlan  := _aDepend[ _nCount, 2 ]
		_cGrauPar := _aDepend[ _nCount, 3 ]
		
		dbSelectArea("ZZF")
		dbSetOrder(1)
		If( dbSeek( xFilial("ZZF") + _cTpPlan ) ) // Ordena por tipo de plano
			Do While !ZZF->( Eof() ) .And. xFilial("ZZF") + _cTpPlan == ZZF->ZZF_FILIAL + ZZF->ZZF_TPLANO

				If( _nIdade >= ZZF->ZZF_IDADEI .And. _nIdade <= ZZF->ZZF_IDADEF )
					_nSoma += Iif( _cGrauPar != 'O', ZZF->ZZF_DEPEND, ZZF->ZZF_AGREG ) * ( Iif( _cGrauPar != 'O', ZZF->ZZF_PERDEP, ZZF->ZZF_PERAGR ) / 100 )
					_nEmpresa += Iif( _cGrauPar != 'O', ZZF->ZZF_DEPEND, ZZF->ZZF_AGREG ) * ( ( 100 - Iif( _cGrauPar != 'O', ZZF->ZZF_PERDEP, ZZF->ZZF_PERAGR ) ) / 100 )

					Exit
				Else
	                ZZF->( dbSkip() )
					Loop
				Endif
				
			EndDo
		EndIf
		
	Next _nCount
	
	FgeraVerba( '414', Round( _nSoma, 2 ) )
	FgeraVerba( '780', Round( _nEmpresa, 2 ) )
	
Return( _nSoma )