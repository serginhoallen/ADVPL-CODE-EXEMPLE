#Include 'Protheus.ch'
#INCLUDE "TOPCONN.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fSCRCont  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/11/13	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para verificar se o contrato foi totalmente aprovado  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/



user Function fSCRCont(gwFilial,gwNumDoc,gwTpDoc)  
	Local aArea  := GetArea()
	Local cQuery := ""
	Local nBlq := 0
	local lRet := .T.
	
	Default gwFilial := ""
	Default gwNumDoc := ""
	Default gwTpDoc:= ""

	cQuery := "	SELECT CR_FILIAL,CR_NUM,CR_STATUS  FROM "+RetSQLName("SCR")+" SCR "
	cQuery += "	WHERE SCR.D_E_L_E_T_ <> '*' AND CR_FILIAL = '"+gwFilial+"'  "
	cQuery += iif(Empty(gwTpDoc),"","		AND CR_TIPO = '" + gwTpDoc + "'")+" AND CR_NUM = '"+gwNumDoc+"'  "
	
	MemoWrite("C:\temp\fSCRCont.txt",cQuery)

	cQuery := ChangeQuery(cQuery)


	if Select("XSCR") > 0
		XSCR->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSCR" 

	if !XSCR->(EoF())
		while(!XSCR->(EoF()))
			if !(XSCR->CR_STATUS $ '03'.OR. XSCR->CR_STATUS $ '05')
				nBlq += 1
			endif
			XSCR->(DbSkip())
		enddo
		else
		AVISO("SCR nao encontrada(fSCRCont)","Contrato nao possui tabela de aprovacao e o tipo de contrato exige aprovacao por favor verificar controle de alcada do contrato.",{"Fechar"},1)
		lRet := .F.
	endif
	
	if nBlq > 0
		AVISO("Documento nao aprovado (fSCRCont)","Esse contrato possui aprovacoes pendentes por favor verificar pendencias na aprovacao.",{"Fechar"},1)
		lRet := .F.
	endif
	restArea(aArea)
return lRet