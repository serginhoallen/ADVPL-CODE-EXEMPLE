//Bibliotecas
#Include "Protheus.ch"
  
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ MT120TEL  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/06/02	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@gmail.com									  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦LOCALIZAÇÃO :Function A120PEDIDO - Função do Pedido de Compras         ¦¦¦
¦¦¦responsavel pela inclusao, alteracao, exclusao e copia dos PCs.        ¦¦¦                                         ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦EM QUE PONTO : Se encontra dentro da rotina que monta a dialog do      ¦¦¦
¦¦¦pedido de compras antes  da montagem dos folders e da chamada da       ¦¦¦
¦¦¦getdados.                                                              ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function MT120TEL()
    Local aArea     := GetArea()
    Local oDlg      := PARAMIXB[1] 
    Local aPosGet   := PARAMIXB[2]
    Local nOpcx     := PARAMIXB[4]
    Local lEdit     := IIF(nOpcx == 3 .Or. nOpcx == 4 .Or. nOpcx ==  9, .T., .F.) //Somente será editável, na Inclusão, Alteração e Cópia

    public nRecPC :=  PARAMIXB[5]

    
     AAdd( aTitles, 'Envio Fornecedor' )

    
    RestArea(aArea)
Return