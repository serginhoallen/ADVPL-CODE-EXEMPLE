*******************************************************************************
*+---------------------------------------------------------------------------+*
*|Fonte       | AUTVLNFSE | Autor |    SOSYS  BUSINESS INSIGHT	             |*
*+------------+--------------------------------------------------------------+*
*|Data	      | 19/04/2022	                        		  				 |*
*+------------+--------------------------------------------------------------+*
*|Descricao   |   Validação de Transmissão das Notas Fiscais de Serviço via  |*
*|                emissão automatica	                                     |*
*|              		                                                     |*	
*+------------+--------------------------------------------------------------+*
*|Solicitante | ZENVIA                                                       |*
*+------------+--------------------------------------------------------------+*
*|Arquivos    |	                                                             |*
*+------------+--------------------------------------------------------------+*
*|	ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL   		                 |*
*+---------------------------------------------------------------------------+*
*| Programador	          |	Data	    |		Funcao e Descricao           |*
*+-------------------+-------------+-----------------------------------------+*
*| Eduardo Vasconcelos    | 19/04/2022  |      Criação do fonte e validacao  |*
*|                                       para nao fazer transmissoes com     |*
*|                                                      mais de 10 dias      |*
*+-------------------+-------------+-----------------------------------------+*

#Include 'Protheus.ch'
#INCLUDE "TBICONN.CH"
#Include "TopConn.ch"
#INCLUDE "TOTVS.CH"   

//Fonte compilado no ambiente NFSE

User Function AUTVLNFSE()	

Local lTran		:=.T.
Local dDataEmis :=  CTOD(SUBSTR(PARAMIXB[3],7,2)+"/"+SUBSTR(PARAMIXB[3],5,2)+"/"+SUBSTR(PARAMIXB[3],1,4))
Local cNota		:= PARAMIXB[4]
Local nDif      := 0


nDif := Date() - dDataEmis

    If nDif >= 10 
        Conout("Notas de numero : "+ cNota + " transmitidas depois do prazo de emissão da nota que é de 10 dias corridos")
        lTran		:=.F.
    Endif
        

Return  lTran
