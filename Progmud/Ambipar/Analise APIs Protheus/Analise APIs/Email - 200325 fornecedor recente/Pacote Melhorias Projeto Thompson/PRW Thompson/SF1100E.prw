#INCLUDE "TOTVS.CH"


/*/{Protheus.doc} SF1100E
P.E. executado no compras - EXCLUSAO NOTA FISCAL

@type		function
@author		Roberto Velasco
@since		17/11/2021

/*/
User Function SF1100E()
	Local aArea	    		:= GetArea()
	Local lIntegra_Thompson := SuperGetMv("AM_IFISTHO",.F.,.F.) //Parâmetro que indica se, para a filial, haverá integração das informações fiscais com o Thompson

	Private cChamado := SF1->F1_ZZCHAMA
	Private aMensag := {}

	ZLG->(dbSelectArea("ZLG"))
	ZLG->(dbSetOrder(1))
	If ZLG->( dbSeek( xFilial("ZLG") + SF1->F1_CHVNFE ) )
		While !ZLG->( Eof() ) .and. ZLG->ZLG_FILIAL == SF1->F1_FILIAL .and. ZLG->ZLG_CHAVE = SF1->F1_CHVNFE
			If ZLG->(RecLock("ZLG",.F.))
				ZLG->(DbDelete())
				ZLG->(MsUnLock())
			Endif
			ZLG->( dbSkip() )
		Enddo
	Endif

	If lIntegra_Thompson
		//Encerra chamado no thompson
		If U_RESP_AMCHATHO(.F.,__CUSERID)
			If U_ENCER_AMCHATHO()
				If Funname() == "MATA140"
					If SF1->(RecLock("SF1",.F.))
						SF1->F1_ZZCHAMA := CriaVar("F1_ZZCHAMA",.F.)
						MsUnlock()
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	//Atualiza tabela de nota fiscal no Monitor XML
	ZNF->( dbSetOrder(1) )
	If ZNF->( dbSeek( xFilial("ZNF") + SF1->F1_CHVNFE ) )
		If ZNF->(RecLock("ZNF",.F.))
			If Funname() <> "MATA140"
				ZNF->ZNF_DOC       := ''
				ZNF->ZNF_SERIE     := ''
				ZNF->ZNF_ZZSTNF    := ''
			EndIf
			ZNF->ZNF_ZZCHAM	:= CriaVar('ZNF_ZZCHAM',.F.)
			ZNF->( MsUnLock() )
		EndIf
	Endif

	RestArea(aArea)
Return( Nil )



