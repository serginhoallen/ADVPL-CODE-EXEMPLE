#Include "PROTHEUS.CH"
user function FK72FKF
	Local cFilPrc := xfilial("SF1")  // usada para o SEEK na FKF (no deletedos )
	local lTESTE := .F.
	if U_LEEFER()  // função interna para verificar se é um colaborador da Leef
		SET DELETE OFF
		FKF->(Dbsetorder(1))
		FK7->(Dbsetorder(1))
		FK7->(DbGotop())
		do while !(FK7->(eof()))
			if !(FK7->(deleted()))
				cIdDoc:= FK7->FK7_IdDoc
				if !(FKF->(DbSeek(xfilial("FKF")+cIdDoc)))
					if FKF->(DbSeek(cFilPrc+cIdDoc))
						if FKF->(deleted())
							if !(lTESTE)
								if RecLock("FKF", .F.)
    								Conout("Registro status "  + iif(FKF->(deleted()), " DELETADO !","NORMAL ") + " FKF -> " + cvaltochar(FKF->(recno())) + " idDoc = "+cIdDoc +  " Filial "+ FKF->FKF_FILIAL )
									FKF->(dbRecall())
									FKF->FKF_FILIAL := xfilial("FKF")
									FKF->( MsUnLock() )
    								Conout("Registro status "  + iif(FKF->(deleted()), " DELETADO !","NORMAL ") + " FKF -> " + cvaltochar(FKF->(recno())) + " idDoc = "+cIdDoc +  " Filial "+ FKF->FKF_FILIAL )
								endif
							else
								Conout("TESTE - Registro deletado na FKF -> " + cvaltochar(FKF->(recno())) + " idDoc = "+cIdDoc)
							endif
						endif
					endif
				endif
			endif
			FK7->(DbSkip())
		enddo
		SET DELETE ON
	endif

return
