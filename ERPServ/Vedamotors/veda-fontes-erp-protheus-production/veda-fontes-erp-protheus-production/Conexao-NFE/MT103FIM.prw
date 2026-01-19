#Include "Protheus.ch"

/*/{Protheus.doc} MT103FIM
// Ponto de entrada utilizado pelo importador da ConexãoNF-e para geração das ações do ERP, sendo elas
a flag do ERP e manifesto de confirmação ao classificar uma NFe, também atualiza a situação do XML ao 
excluir um documento de entrada já classificado, voltado o XML para pendente de importação.
@author ConexãoNF-e
@since 02/03/2022
@version 1.0
@return Nil, Nulo
@see (https://atendimento.conexaonfe.com.br/kb/)
/*/
User Function MT103FIM()

    Local nOpcao := PARAMIXB[1]   // Opção Escolhida pelo usuario no aRotina 
    Local nConfirma := PARAMIXB[2]   // Se o usuario confirmou a operação de gravação da NFECODIGO DE APLICAÇÃO DO USUARIO

    // Ponto de chamada ConexãoNF-e sempre como primeira instrução
    U_GTPE002()    

    //	Regra existente
    If(nOpcao=4 .OR. nOpcao=3)//Se for classificação OU inserção de uma nova nota.
        If(nConfirma=1)
            DBSelectArea("SF1")
            If(SF1->F1_EST<>'EX') //Se não for nota do exterior
                U_VED400(SF1->F1_FORNECE,SF1->F1_LOJA,SF1->F1_DOC) //Workflow de aviso de provisórios de fornecedor
                U_VED403(SF1->F1_FORNECE,SF1->F1_LOJA,SF1->F1_DOC) //Workflow de aviso de pagamentos antecipados de fornecedor
            EndIf
        EndIf
    EndIf
Return Nil
