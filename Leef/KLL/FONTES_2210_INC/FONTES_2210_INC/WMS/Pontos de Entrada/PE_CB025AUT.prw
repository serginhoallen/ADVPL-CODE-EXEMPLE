#include "protheus.ch"

/*/{Protheus.doc} CB025AUT
Ponto de Entrada para alteração do Nro do Lote (LOTECTL)
http://tdn.totvs.com/pages/releaseview.action?pageId=6090993

@type function
@author Desconhecido
@since 20/11/2012
@version P12.1.17

@param PARAMIXB

@return aPEAux

/*/

User Function CB025AUT()

aPEAux    :=PARAMIXB[1]
cOP       :=PARAMIXB[2]
cOperacao :=PARAMIXB[3]
cTransac  :=PARAMIXB[4]
cProduto  :=PARAMIXB[5]
cRecurso  :=PARAMIXB[6]
cOperador :=PARAMIXB[7]
cTipAtu   :=PARAMIXB[8]
nQtd      :=PARAMIXB[9]
dDtIni    :=PARAMIXB[10]
cHrIni    :=PARAMIXB[11]
dDtFim    :=PARAMIXB[12]
cHrFim    :=PARAMIXB[13]
cLote     :=PARAMIXB[14]
dValid    :=PARAMIXB[15]

DBSelectArea("SB1")
DBSetOrder(1)
DBSeek(xFilial("SB1")+cProduto)

cLote := SUBSTR(cOP,2,10)
M->H6_LOTECTL := cLote

nPosLote	:= aScan( aPEAux, {|x| x[1] == 'H6_LOTECTL' } )
nPosLocal	:= aScan( aPEAux, {|x| x[1] == 'H6_LOCAL' } )

IF M->H6_LOCAL <> SB1->B1_LOCPAD .and. nPosLocal <> 0
	aPEAux[ nPosLocal, 2 ]	:= SB1->B1_LOCPAD
ENDIF

//ALTERA O LOTE PARA O NRO DA OP SUPRIMINDO O ZERO INICIAL
if nPosLote <> 0
	aPEAux[ nPosLote, 2 ]	:= SubStr( cOP, 2, 10 )
endif

Return ( aPEAux )
