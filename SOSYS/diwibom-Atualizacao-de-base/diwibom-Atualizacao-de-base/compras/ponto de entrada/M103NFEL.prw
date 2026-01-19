#INCLUDE 'Rwmake.ch'
#INCLUDE 'Colors.ch'
#INCLUDE 'Topconn.ch'
#INCLUDE 'Protheus.ch'
#INCLUDE 'Totvs.ch'

User Function L()

Local cCampoVld := Paramixb[1]
Local cUF := Paramixb[2]
Local aNfEletr := Paramixb[3]
Local aDanfe := Paramixb[4]
Local aInfAdic := Paramixb[5]

// Customizacao dos arrays de cada aba

IF CTIPO = 'D'

   aDanfe[14] := "R-Por Conta Remetente"

   aInfAdic[16] := "0 - Não Aplica"
   aInfAdic[17] := ""

ENDIF

Return {aNfEletr,aDanfe,aInfAdic}
