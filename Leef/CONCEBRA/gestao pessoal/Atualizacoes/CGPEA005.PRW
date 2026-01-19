// #########################################################################################
// Projeto:
// Modulo :
// Fonte  : CGPEA005.prw
// -----------+-------------------+---------------------------------------------------------
// Data       | Autor             | Descricao
// -----------+-------------------+---------------------------------------------------------
// 13/07/2016 | diego             | Gerado com auxílio do Assistente de Código do TDS.
// -----------+-------------------+---------------------------------------------------------

#include "rwmake.ch"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} CGPEA005
Manutencao de dados em ZPO-PROJECAO PERIODOS DO PONTO.

@author    diego
@version   11.3.1.201605252015
@since     13/07/2016
/*/
//------------------------------------------------------------------------------------------

User Function CGPEA005

Private cCadastro := "Cadastro de projecoes de periodo do ponto"


Private aRotina := { {"Pesquisar","AxPesqui",0,1} ,;
             {"Visualizar","AxVisual",0,2} ,;
             {"Projetar","U_CGPEA05A",0,3} ,;
             {"Excluir","AxDeleta",0,5} }

Private cDelFunc := ".F." // Validacao para a exclusao. Pode-se utilizar ExecBlock

Private cString := "ZPO"

dbSelectArea("ZPO")
dbSetOrder(1)


dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)

Return




User Function CGPEA05A()

local dDtIniPriQuinzena := ''
local dDtFimPriQuinzena := ''
Private cPerg := "CGPEA005  "
	
ValPerg()

if !Pergunte(cPerg,.T.)
	return
endif

DbSelectArea("ZPO")
ZPO->(DbSetOrder(1))

while mv_par01 < mv_par02
	
	dDtIniPriQuinzena := StoD( SubStr(DtoS(mv_par01),1,6) +'15')
	dDtFimPriQuinzena := StoD( SubStr(DtoS(mv_par01 + 30),1,6) +'14') 
	
	if !ZPO->(DbSeek(xFilial("ZPO") + DtoS(dDtIniPriQuinzena) ))
		RecLock("ZPO",.T.)
			ZPO->ZPO_FILIAL := xFilial("ZPO")
			ZPO->ZPO_DATAIN := dDtIniPriQuinzena
			ZPO->ZPO_DATAFI := dDtFimPriQuinzena
		ZPO->(MsUnlock())
	endif
	
	mv_par01+=30 // mes seguinte

end

Return()



Static Function ValPerg()
Local aArea	:= GetArea()
dbSelectArea("SX1")
dbSetOrder(1)

putSx1(     cPerg,"01","Data De         ?","."     ,"."       ,"mv_CH1","D",08,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"02","Data Ate        ?","."     ,"."       ,"mv_CH2","D",08,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","")

RestArea(aArea)
Return( )   