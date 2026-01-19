#Include "Totvs.ch"

/*/{Protheus.doc} InicFin
Função responsável por determinar o portador financeiro baseado na filial logada e no tipo de operação (Contas a Receber ou Contas a Pagar).

@type function
@author Sistema
@since Data de criação
@version 1.0

@return character, Código do portador financeiro selecionado

@example
// Exemplo de uso:
cPortador := InicFin()

@see SuperGetMV, FWCodFil, ProcName

@obs Configurações de portadores por filial:
        Filial 01 ( Linecontrol)
        Contas a Receber - codigo 001
        Contas a Pagar   - codigo 341


        Filial 02 (Policontrol)
        Contas a Receber - 341
        Contas a Pagar   - 341


        Filial 03 (RC)
        Contas a Receber - 001
        contas a Pagar   - 001

/*/
user function InicFin()
    Local aArea    := FWGetArea()
    Local cPortador := ""
    Local cNomeFunc := ""
    Local cFiliLog  := ""

    // Parâmetros para portadores de Contas a Receber por filial
    local cPortR01 := SuperGetMV("PC_FINR1", .F., "001")  // Filial 01 - CONTAS A RECEBER
    local cPortR02 := SuperGetMV("PC_FINR2", .F., "341")  // Filial 02 - CONTAS A RECEBER
    local cPortR03 := SuperGetMV("PC_FINR3", .F., "001")  // Filial 03 - CONTAS A RECEBER

    // Parâmetros para portadores de Contas a Pagar por filial
    local cPortP01 := SuperGetMV("PC_FINP1", .F., "341")  // Filial 01 - CONTAS A PAGAR
    local cPortP02 := SuperGetMV("PC_FINP2", .F., "341")  // Filial 02 - CONTAS A PAGAR
    local cPortP03 := SuperGetMV("PC_FINP3", .F., "001")  // Filial 03 - CONTAS A PAGAR

    // Obtém a filial logada
    cFiliLog := FWCodFil()
    
    // Obtém o nome da função/programa atual
    cNomeFunc := funname()

    // Verifica se é Contas a Receber (FINA740 ou FinA040)
    if cNomeFunc == "FINA740" .or. cNomeFunc == "FINA040"
        // Define portador baseado na filial para Contas a Receber
        Do Case
            Case cFiliLog == "01"
                cPortador := cPortR01
            Case cFiliLog == "02"
                cPortador := cPortR02
            Case cFiliLog == "03"
                cPortador := cPortR03
            Otherwise
                // Filial não mapeada - usa padrão da filial 01
                cPortador := cPortR01
        EndCase
    else
        // Define portador baseado na filial para Contas a Pagar
        Do Case
            Case cFiliLog == "01"
                cPortador := cPortP01
            Case cFiliLog == "02"
                cPortador := cPortP02
            Case cFiliLog == "03"
                cPortador := cPortP03
            Otherwise
                // Filial não mapeada - usa padrão da filial 01
                cPortador := ""
        EndCase
    endif

    // Restaura área de trabalho
    FWRestArea(aArea)
    
return cPortador





