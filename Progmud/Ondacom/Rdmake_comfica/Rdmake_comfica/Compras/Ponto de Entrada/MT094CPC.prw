/*
Ponto de Entrada : MT094CPC
Objetivo         : O Ponto de Entrada MT094CPC tem como funcionalidade exibir informações de outros campos reais do pedido de compra.
Retorno          : aRotina
Autor            : Alexsander Martins dos Santos
Data             : 29/12/2022 
Empresa          : Comfica
*/

User Function MT094CPC()

Local cCampos := "C7_USER|C7_XCLASSE|C7_XEMAIL|C7_XNOMEUS" //  A separação dos campos devem ser feitos com uma barra vertical ( | ), igual é demonstrado no exemplo. 

Return (cCampos)
