#include 'protheus.ch'
#include 'parmtype.ch'
/*/{Protheus.doc} SF2460I
Ponto de Entrada para atualizar campos da SC5.
@author mbarros
@since 27/08/21
@version P12 R01
@type function
/*/
User function SF2460I

Local aAreaAtu     := GetArea()
Local aAreaSC5     := SC5->(GetArea())
Local aAreaSD2     := SD2->(GetArea())

SC5->(DbSetOrder(1))
SD2->(DbSetOrder(3))    

If SD2->(DbSeek(SF2->(F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA),.F.) )
   If SC5->(dbSeek(xFilial('SC5')+SD2->D2_PEDIDO,.F.))
		RecLock("SF2",.F.)
		SF2->F2_XCOMPE := SC5->C5_XCOMPE
		SF2->(MsUnlock())
	ENDIF
ENDIF
                    
RestArea(aAreaSD2)	
RestArea(aAreaSC5)	
RestArea(aAreaAtu)	
Return
