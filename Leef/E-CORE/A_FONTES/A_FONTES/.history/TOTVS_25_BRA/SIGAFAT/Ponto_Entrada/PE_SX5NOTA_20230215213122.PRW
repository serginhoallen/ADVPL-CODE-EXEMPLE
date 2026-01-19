#Include 'Totvs.ch'
#Include 'rwmake.ch'
#Include 'FWMVCDEF.ch'
#INCLUDE "PROTHEUS.CH"

User Function SX5NOTA()  // valida quais series serão apresentadas como opcao
	Local cFilial  := Paramixb[1]  //Filial
	//Local cTabela  := Paramixb[2]  //Tabela da SX5
	Local cSerie   := Paramixb[3]  //Chave da Tabela na SX5
	Local lRet      := .t.
	//Local _cDescri  := Paramixb[4]  //Conteúdo da Chave indicada
	if cEmpAnt == '01'
		cSerie:=left(cSerie,3)
		if cFilAnt == '0101' .AND. cSerie == "NFS"
			lRet:=.F.
		endif
		if cFilAnt == '0104' .AND. cSerie == "RPS"
			lRet:=.F.
		endif
	endif
Return lRet
