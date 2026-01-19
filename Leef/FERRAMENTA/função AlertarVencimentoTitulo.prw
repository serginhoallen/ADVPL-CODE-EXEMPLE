#include 'protheus.ch'

user function AlertarVencimentoTitulo(cCodTitulo)


    // define a área de trabalho da tabela SD1
    dbSetArea("SD1")

    // busca o registro do título pelo código
    if !Seek(cCodTitulo, "SD1", "CODIGO")
        return "Título não encontrado"
    endif

    // calcula a diferença de dias entre a data de vencimento e a data atual
    nDias := Dias(DtSistema(), SD1->DTVENC)

    // verifica se o título está próximo do vencimento
    if nDias >= 0 .and. nDias <= 7
        // exibe um aviso com a mensagem de alerta
        Aviso("Atenção! O título " + cCodTitulo + " está vencendo em " + cValToChar(nDias) + " dias.")
    endif

    return 
    