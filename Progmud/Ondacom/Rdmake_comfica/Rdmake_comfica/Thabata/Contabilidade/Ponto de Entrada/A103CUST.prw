#INCLUDE 'RWMAKE.CH'
//-------------------------------------------------------------------
/*/{Protheus.doc} A103CUST
Ponto de Entrada se encontra no final da função logo apos o calculo 
do custo de entrada. 
O ponto deve ser utilizado para manipular o custo de entrada para 
atender uma determinada necessidade especifica de um cliente.
@type function
@author  Thabata Leite
@since   21/09/2023
/*/
//-------------------------------------------------------------------
User Function A103CUST()
     Local _aArea    := GetARea()
     Local _aSf4Area := SF4->(GetArea())
     Local aRet      := PARAMIXB[1] //recebe os custos calculados pelo Protheus
	 
	 /*LP 651/001 contabiliza o valor liquido ( descontando PIS/COFINS) o correto é ser contabilizado pelo valor bruto
	  Padrão TOTVS: Para nao creditar o PIS/COF no Custo o campo Cred. PIS/COF (F4_PISCRED) precisa esta o com: 2,3,4 ou 5
	  Porem, nós precisamos creditar o PIS/COFINS. Pois se tiver diferente disso a informação do crédito não vai para EFD.*/

     // Conteudo do aRet
     // aRet[1,1] -> Custo de entrada na Moeda 1
     // aRet[1,2] -> Custo de entrada na Moeda 2
     // aRet[1,3] -> Custo de entrada na Moeda 3
     // aRet[1,4] -> Custo de entrada na Moeda 4
     // aRet[1,5] -> Custo de entrada na Moeda 5
       
     IF SF4->F4_PISCRED == "1"
          aRet[1,1] += SD1->D1_VALIMP5
          aRet[1,1] += SD1->D1_VALIMP6
     ENDIF
          
     RestArea(_aSf4Area)
     RestArea(_aArea)
Return aRet // devolve os custos para o Protheus
