#Include 'Protheus.ch'
#INCLUDE "TOPCONN.CH"
#INCLUDE "MATXALC.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fLibSCR  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/11/13	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para liberar pedido para contratos fixos com controle ¦¦¦
¦¦¦de alcada   															  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fLibSCR(gwFilial,gwTpDoc,gwNum)
	local lGCSCR := GetMv("MV_XGCSCR",,.F.) //Habilita a liberacao automatica de SCR para contratos ja aprovados
	local lRet := .T.
	local aArea := GetArea()
	local lLiberou := .T.

	Local gwContra := CND->CND_CONTRA
	Local gwRevisao:= CND->CND_REVISAO
	Local gwGrpApr := CNE->CNE_XAPROV

	Local aNiveis := {}

	Local cEoL  := chr(13) + chr(10)
	Local cQuery := ""
	
	Local xCount := 1
	
	if !U_fAprCont(gwContra,gwRevisao,gwGrpApr)[1]
		restArea(aArea)
		return .T.
	endif

	cQuery := "	SELECT * " + cEoL 
	cQuery += "FROM "+RetSQLName("SCR") + " SCR " + cEoL
	cQuery += "	WHERE SCR.D_E_L_E_T_ <> '*' AND CR_FILIAL = '"+gwFilial+"'  " + cEoL
	cQuery += "		AND CR_TIPO = '" + gwTpDoc + "' AND CR_NUM = '"+gwNum+"'  " + cEoL
	cQuery += "		AND ( CR_STATUS = '01' OR CR_STATUS = '02' OR CR_STATUS = '04' ) " + cEoL
	cQuery += "ORDER BY CR_NIVEL" + cEoL
	//Bloqueado p/ sistema(aguardando outros niveis), 
	//Aguardando Liberacao do usuario ou 		

	MemoWrite("C:\temp\fLibSCR.txt",cQuery)
	//Pedido Bloqueado pelo usuario
	cQuery := ChangeQuery(cQuery)

	if Select("XSCR") > 0
		XSCR->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSCR" 

	DbSelectArea("XSCR")
	XSCR ->(DbGoTop())

	While !XSCR->(EoF())
		aAdd(aNiveis,{XSCR->CR_NUM,XSCR->CR_TIPO,XSCR->CR_TOTAL,XSCR->CR_APROV,XSCR->CR_USER,XSCR->CR_NIVEL}) 
		XSCR->(DbSkip())
	EndDo
	
	DbSelectArea("SCR")
	SCR->(DbSetOrder(1))
	
	Begin Transaction
		for xCount := 1 to len(aNiveis)
			//CR_FILIAL, CR_TIPO, CR_NUM, CR_NIVEL, R_E_C_N_O_, D_E_L_E_T_
			SCR->(MsSeek(xFilial("SCR") + aNiveis[xCount][2] + aNiveis[xCount][1] + aNiveis[xCount][6]))
			lLiberou := u_xMaAlcDoc({aNiveis[xCount][1],aNiveis[xCount][2],aNiveis[xCount][3],aNiveis[xCount][4],aNiveis[xCount][5],,,,,,"Liberado"+" por Contrato ja aprovado."},dDatabase,4)
			if !lLiberou
				AVISO( "Pedido nao aprovado(fLibSCR)", "Ocorreu um problema na liberacao automatica do pedido(MaAlcDoc), por favor liberar ele manualmente.", {"Fechar"}, 1 )
				lRet := .F.
				DisarmTransaction()
			endif
		next xCount
	End Transaction

	//DbSelectArea("SCR")
	//SCR->(DbSetOrder(1))//CR_FILIAL, CR_TIPO, CR_NUM, CR_NIVEL, R_E_C_N_O_, D_E_L_E_T_
	/*
	Begin Transaction
	if u_fSCRCont(gwFilial,gwContra,"") //Contrato liberado
	if SCR->(DbSeek(gwFilial + gwTpDoc + gwNum))
	while !(SCR->(EoF())) .AND. alltrim(SCR->(CR_FILIAL+CR_TIPO+CR_NUM)) == alltrim(gwFilial + gwTpDoc + gwNum) 
	if !alltrim(SCR->CR_STATUS) $ "03/05"
	lLiberou := MaAlcDoc({SCR->CR_NUM,SCR->CR_TIPO,SCR->CR_TOTAL,SCR->CR_APROV,SCR->CR_USER,SC7->C7_APROV,,,,,"Liberado"+" por Contrato ja aprovado."},dDatabase,4)
	if !lLiberou
	AVISO( "Pedido nao aprovado(fLibSCR)", "Ocorreu um problema na liberacao automatica do pedido(MaAlcDoc), por favor liberar ele manualmente.", {"Fechar"}, 1 )
	lRet := .F.
	DisarmTransaction()
	endif
	endif
	SCR->(DbSkip())
	enddo
	endif
	else
	lRet := .F.
	DisarmTransaction()
	endif
	*/
	Begin Transaction
		If lLiberou .and. lRet
			if u_fTudoLiberado(gwFilial, gwNum, gwTpDoc)

				While ! SC7->(Eof()) .And. SC7->(C7_FILIAL+C7_NUM) == gwFilial+gwNum

					Reclock("SC7",.F.)
					SC7->C7_CONAPRO := "L"
					MsUnlock()            

					If ExistBlock("MT097APR")
						ExecBlock("MT097APR",.F.,.F.)      
					EndIf

					SC7->(dbSkip())
				EndDo
			else
				AVISO( "Pedido nao aprovado(fLibSCR)", "Ocorreu um problema na liberacao automatica do pedido: o pedido nao esta completamente aprovado, por favor liberar ele manualmente.", {"Fechar"}, 1 ) 
				lRet := .F.
				DisarmTransaction()
			endif
		endif
	End Transaction



	restArea(aArea)
return lRet

