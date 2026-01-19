//------------------------------------------------------------------------
// Rotina | SDK07      | Autor | João Miguel Gonçalves | Data | 18/04/2014
//------------------------------------------------------------------------
// Descr. | Rotina acionada pelo ponto de entrada MNTA7003 na rotina
//        | MNTA700. O objtivo é filtrar os registros cuja a filial de/até 
//        | foi informada nos parâmetros.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
STATIC lMVSDK06 := GetMv( 'MV_SDK06', .T. ) 
STATIC cMVSDK06 := Iif( lMVSDK06, GetMv( 'MV_SDK06', .F. ) ,'' )
STATIC nMVSDK06 := Iif( lMVSDK06, At( '|', cMVSDK06 ) ,0 )
User Function SDK07()
	Local lRet := .T.
	Local cMv_Par01 := ''
	Local cMv_Par02 := ''
	If lMVSDK06
		If nMVSDK06 > 0
			cMv_Par01 := SubStr( cMVSDK06, 1, nMVSDK06-1 )
			cMv_Par02 := SubStr( cMVSDK06, nMVSDK06+1 )
			lRet := (.NOT. (TQP->TQP_BRANCH < &(cMv_Par01) .Or. TQP->TQP_BRANCH > &(cMv_Par02)))
		Endif
	Endif
Return( lRet )