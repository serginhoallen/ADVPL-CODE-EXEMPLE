#Include 'Protheus.ch'

Static __nnLock   := -1
Static __ccArq    := ''
Static __ccArqUsr := ''

/*/{Protheus.doc} LockFunc
(Funcao trava funcionamento da funcao que ja esta em uso)
@type function
@author Jan Ravier
@since 15/05/2015
@param cKey, character, (Nome da funcao para validacao)
@param nTentativas, numérico, (Numero de tentativas)
@return ${return}, ${return_description}
/*/
User Function LockFunc(cKey,nTentativas)

	Local nHdlUsr

	__ccArq    := cKey + '.LCK'
	__ccArqUsr := cKey + 'USR.LCK'

	nCont := 1

	While (__nnLock := fcreate(__ccArq)) == -1

		If KillApp()
			conout('LockFunc abort on ' + procname(1))
			__nnLock := -1
		Endif

		nCont++

		If nCont > nTentativas
			Exit
		Endif

		sleep(1000)

	Enddo

	// Grava arquivo para identificar o usuario
	If __nnLock <> -1

		nHdlUsr := fcreate(__ccArqUsr)
		fWrite( nHdlUsr , UsrRetName(RetCodUsr()) )
		fClose( nHdlUsr )

	Endif

Return ( __nnLock <> -1 )

/*/{Protheus.doc} UnLockFunc
(Funcao destrava funcionamento da funcao que ja esta em uso)
@type function
@author Jan Ravier
@since 15/05/2015
@return ${return}, ${return_description}
/*/
User Function UnLockFunc

    If __nnLock != -1

        fclose(__nnLock)
        ferase(__ccArq)
        ferase(__ccArqUsr)

    Endif

Return .T.
