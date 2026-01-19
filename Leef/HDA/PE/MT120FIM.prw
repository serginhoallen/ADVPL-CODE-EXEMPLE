#include 'totvs.ch'

/*/{Protheus.doc} MT120FIM
LOCALIZAÇÃO: O ponto se encontra no final da função A120PEDIDO
EM QUE PONTO: Após a restauração do filtro da FilBrowse depois de fechar a
operação realizada no pedido de compras, é a ultima instrução da função A120Pedido.
@type function
@author Bruno Silva
@since 16/01/2017
@version 1.0
@return Nil, Nulo
@see http://tdn.totvs.com/display/public/PROT/MT120FIM
/*/User Function MT120FIM

	Local nOpcao := PARAMIXB[1]   // Opção Escolhida pelo usuario
	Local cNumPC := PARAMIXB[2]   // Numero do Pedido de Compras
	Local nOpcA  := PARAMIXB[3]   // Indica se a ação foi Cancelada = 0  ou Confirmada = 1
	
	Local aAreaSC7 := SC7->(GetArea())
	
	SC7->(dbSetOrder(1))
	If nOpcA == 1 // Confirmou
		If SC7->(MsSeek( xFilial("SC7") + cNumPC))
			If Empty(SC7->C7_HWFENVI)		
				While !SC7->(EoF()) .AND. SC7->(C7_FILIAL + C7_NUM) == xFilial("SC7") + cNumPC				
					RecLock("SC7",.F.)
					SC7->C7_HENVMAI := ""
					SC7->C7_HWFENVI := 'N' // Campo não usado no CFG, isso pq na copia, esse campo ja vem preenchido, então nao tinha como saber se o email havia ou nao sido emviado.								
					MSUNLOCK()					
					SC7->(dbSkip())
				EndDo		
			EndIf	
		EndIf		
	EndIf

	RestArea(aAreaSC7)
	
Return