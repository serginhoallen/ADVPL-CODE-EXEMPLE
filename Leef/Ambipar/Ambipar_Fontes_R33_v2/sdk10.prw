//------------------------------------------------------------------------
// Rotina | SDK10      | Autor | João Miguel Gonçalves | Data | 10/05/2014
//------------------------------------------------------------------------
// Descr. | Rotina para criticar usuários ou grupos de usuários quando
//        | incluir título a pagar com tipo igual a PA.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
User Function SDK10()
	Local nI := 0
	Local lRet := .T.
	Local aGrpUsers := {}
	Local cMV_SDK10PE := 'MV_SDK10PE'
	Local cMV_SDK10CO := 'MV_SDK10CO'
	Local cMV_SDK10TT := 'MV_SDK10TT'
	// Capturar o conteúdo do parâmetro.
	cMV_SDK10PE := GetMv( cMV_SDK10PE, .F. )
	// Capturar o conteúdo do parâmetro.
	cMV_SDK10CO := GetMv( cMV_SDK10CO, .F. )
	// Capturar o conteúdo do parâmetro.
	cMV_SDK10TT := GetMv( cMV_SDK10TT, .F. )
	// O tipo do título informado está contido no parâmetro?
	If RTrim( M->E2_TIPO ) $ cMV_SDK10TT
		// Se o perfil a criticar for usuário, ou seja, igual a 1.
		If cMV_SDK10PE == '1'
			// O código do usuário não está contido no parâmnetro?
			If .NOT. (RetCodUsr() $ cMV_SDK10CO )
				lRet := .F.
			Endif
		Endif
		// Se o perfil a criticar for grupos de usuários, ou seja, igual a 2.
		If cMV_SDK10PE == '2'
			lRet := .F.
			// Capturar os grupos que o usuário pertence.
			aGrpUsers := UsrRetGrp( RetCodUsr() )
			// O código do grupo do usuário não está contido no parâmnetro?
			For nI := 1 To Len( aGrpUsers )
				If ( aGrpUsers[ nI ] $ cMV_SDK10CO ) .And. ( .NOT. lRet )
					lRet := .T.
				Endif
			Next nI 
		Endif
		If .NOT. lRet
			MsgAlert('Você não tem permissão para incluir título a pagar com o(s) tipo(s) '+cMV_SDK10TT+;
			', verifique.','SDK10 | Validação por '+Iif(cMV_SDK10PE=='1','código','grupo')+' de usuários.' )
		Endif
	Endif
Return( lRet )
//------------------------------------------------------------------------
// Rotina | SDK10Upd  | Autor | João Miguel Gonçalves | Data | 10/05/2014
//------------------------------------------------------------------------
// Descr. | Rotina de update, seu objetivo é inserir no X3_VLDUSER do 
//        | campo E2_TIPO a instrução de validar o conteúdo do campo.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
User Function SDK10Upd()
	If MsgYesNo('Confirma a execução do update para o X3_VLDUSER do campos E2_TIPO?')
		FWMsgRun(, {|| UpdSDK10() })
	Endif
Return
//------------------------------------------------------------------------
// Rotina | UpdSDK10   | Autor | João Miguel Gonçalves | Data | 10/05/2014
//------------------------------------------------------------------------
// Descr. | Rotina de execução da rotina de update SDK10Upd.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
Static Function UpdSDK10()
	Local cX3_VLDUSER := ''
	Local cMV_SDK10PE := 'MV_SDK10PE'
	Local cMV_SDK10CO := 'MV_SDK10CO'
	Local cMV_SDK10TT := 'MV_SDK10TT'
	SX3->( dbSetOrder( 2 ) )
	SX3->( dbSeek( 'E2_TIPO' ) )
	If .NOT. ( 'SDK10' $ Upper( RTrim( SX3->X3_VLDUSER ) ) )
		If Empty( SX3->X3_VLDUSER )
			cX3_VLDUSER := 'U_SDK10()'
		Else
			cX3_VLDUSER := RTrim( SX3->X3_VLDUSER ) + '.And. U_SDK10()'
		Endif
		SX3->( RecLock( 'SX3', .F. ) )
		SX3->X3_VLDUSER := cX3_VLDUSER
		SX3->( MsUnLock() )
	Endif
	// Verificar se o parâmetro existe.
	If .NOT. GetMv( cMV_SDK10PE, .T. )
		// Criar o parâmetro.
		CriarSX6( cMV_SDK10PE, 'C',;
		'PERFIL PARA A CRITICA O TIPO DO TITULO A PAGAR NA INCLUSAO MANUAL. 1=POR USUARIOS OU 2=POR GRUPOS DE USUARIOS. PARAMETRO ACIONADO PELA ROTINA SDK010.prw', '1')
	Endif
	// Verificar se o parâmetro existe.
	If .NOT. GetMv( cMV_SDK10CO, .T. )
		// Criar o parâmetro.
		CriarSX6( cMV_SDK10CO, 'C',;
		'CODIGOS DOS USUARIOS OU GRUPOS DE USUARIOS PERMITIDOS NA INCLUSAO DE TITULO A PAGAR MANUAL COM OS TIPOS DEFINIDOS. PARAMETRO ACIONADO PELA ROTINA SDK010.prw',;
		'000000|xxxxxx|yyyyyy|zzzzzz')
	Endif
	// Verificar se o parâmetro existe.
	If .NOT. GetMv( cMV_SDK10TT, .T. )
		// Criar o parâmetro.
		CriarSX6( cMV_SDK10TT, 'C', 'TIPOS DE TITULOS A PAGAR QUE DEVERAO SER CRITICADOS. PARAMETRO ACIONADO PELA ROTINA SDK010.prw', 'PA|xx|yy|zz')
	Endif	
	MsgInfo( 'Update executado.' )
Return