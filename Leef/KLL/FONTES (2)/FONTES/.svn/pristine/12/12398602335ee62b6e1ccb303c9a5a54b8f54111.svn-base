#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} TMKCBPRO
PE chamado na tela do Atendimento ( Telemarketing, Televendas e Telecobrança) para que botões sejam criados na parte superior da tela.
@type function
@author Jorge Alberto - Solutio
@since 23/11/2020
@param aBtnSup, array, opções padrões para o botão superior
@return array, novas opções customizadas
/*/
User Function TMKCBPRO(aBtnSup)

    // Função TextoProp() em KLLA030.prw
	Aadd(aBtnSup,{"Proposta Comercial"   , {|| U_TextoProp('C', .T.) }, "#Proposta Comercial"  })
	Aadd(aBtnSup,{"Proposta Técnica"     , {|| U_TextoProp('T', .T.) }, "#Proposta Técnica"    })
	Aadd(aBtnSup,{"Histórico Atendimento", {|| U_TelaHistLig()       }, "#Histórico Atendimento"})
    
Return(aBtnSup)
