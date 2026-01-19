//Bibliotecas
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
 
//Variáveis Estáticas
Static cTitulo := "Relação Sites x C.Custos"
 
/*/{Protheus.doc} CADZA9
Função para relacionamento dos Sites x C.Custos
@author Nelson Pascoal
@since 22/05/2024
@version 1.0
    @return Nil, Função não tem retorno
    @example
    u_CADZA9()
/*/
 
User Function CADZA9()

   Local aArea      := FWGetArea()
   Local cDelOk   := ".T."
   Local cFunTOk  := ".T." // Pode ser colocado como "u_zVldTst()"

   //Chamando a tela de cadastros
   AxCadastro('ZA9', cTitulo, cDelOk, cFunTOk)

   FWRestArea(aArea)

Return
