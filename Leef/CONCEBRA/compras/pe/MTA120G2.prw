//Bibliotecas
#Include "Protheus.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ MTA120G2  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/06/02	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@gmail.com									  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦LOCALIZAÇÃO :Function A120GRAVA - Função responsável pela gravação do  ¦¦¦
¦¦¦Pedido de Compras e Autorização de Entrega.                            ¦¦¦                                         ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦EM QUE PONTO :Na função A120GRAVA executado após a gravação de cada    ¦¦¦
¦¦¦item do pedido de compras recebe como parametro o Array manipulado pelo¦¦¦
¦¦¦ponto de entrada MTA120G1 e pode ser usado para gravar as informações  ¦¦¦
¦¦¦deste array no item do pedido posicionado.                             ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
User Function MTA120G2()
    Local aArea := GetArea()
    //Atualiza a descrição, com a variável pública criada no ponto de entrada MT120TEL
    IF TYPE("cXObs") == "C" .and. TYPE("cRespCarg") == "C"
        SC7->C7_XOBS := cXObs
        SC7->C7_XRCARG := cRespCarg
    endif
    RestArea(aArea)
Return
