#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} A010TOK
Função utilizada em gatilhos do campo D1_COD para preenchimento 
automático do serviço e endereço WMS no documento de entrada - EXCLUSIVO KLL

Gatilho Personalizado

@type function
@author Rafael Scheibler
@since 20/10/2021
@version P12.1.25

@return null
/*/

User Function KLLGatS()

Local aAreaAnt := GetArea()
Local aAreaSB1 := SB1->(GetArea())
Local aAreaSB5 := SB5->(GetArea())

Local cRet     := ""

	If IntWMS(M->D1_COD) .And. !IsInCallStack("MATA140")

        DBSelectArea("SB1")
        DBSetOrder(1)
        DBSeek(xFilial("SB1")+M->D1_COD)

		SB5->(DbSetOrder(1)) // B5_FILIAL+B5_COD
		If SB5->(DbSeek(xFilial("SB5")+M->D1_COD)) .AND. SB1->B1_TIPOCQ == "Q"
			cRet := "800"
        Else
            cRet := SB5->B5_SERVENT
		EndIf
	EndIf

RestArea(aAreaSB5)
RestArea(aAreaSB1)
RestArea(aAreaAnt)

Return cRet
