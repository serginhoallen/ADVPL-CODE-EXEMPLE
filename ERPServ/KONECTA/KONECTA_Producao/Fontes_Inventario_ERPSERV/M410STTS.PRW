/*
 *****************************************************************************************
 Fonte       : M410STTS.PRW
 Tipo        : Ponto de Entrada
 Criado por  : 
 Criado em   : 
 Descricao   : Desenvolvimento inicial.
               Executado após todas as alterações no arquivo de pedidos terem sido feitas.

 Alterado por: William Campana
 Alterado em : 05/11/2024
 Descricao   : Inclusão da validação do tipo de pedido quando a rotina for gravar o 
                 valor SC6->C6_VALOR.
               Correção dos msUnlock(), estava executando recLock na SC6 e msUnlock na SC5.
               Na gravação do CC e Valor, validar se está branco ou zero.
  *****************************************************************************************
*/

#include "protheus.ch"


/*/{Protheus.doc} M410STTS
Chamada principal da função
@type function
@version  1.0
@author xxx
@since 08/2023

@history 05/11/2024, william.campana, inclusão da validação do tipo de pedido quando a rotina for gravar o valor SC6->C6_VALOR.
@history 05/11/2024, william.campana, correção dos msUnlock()
@history 05/11/2024, william.campana, na gravação do CC e Valor, validar se está branco ou zero. 
/*/
User Function M410STTS()
    Local aArea    := GetArea()
    Local aAreaC5  := SC5->(GetArea())
    Local aAreaC6  := SC6->(GetArea())
    Local aAreaC9  := SC9->(GetArea())
    /*  atu_(1)
    
        RecLock('SC5', .F.)
            SC5->C5_XTOT := atu_(2)
        SC5->(MsUnlock())
    */

    if !(SC6->C6_CC==SC5->C5_XCCUSTO)
         RecLock('SC6', .F.)
            SC6->C6_CC := iif(!empty(SC5->C5_XCCUSTO), SC5->C5_XCCUSTO, SC6->C6_CC)
        SC6->(MsUnlock())
    endif

    if (SC5->C5_TIPO == "N")
       if SC5->C5_PARC1<>SC6->C6_VALOR
          RecLock('SC6', .F.)
             SC6->C6_VALOR := iif(SC5->C5_PARC1 == 0, SC6->C6_VALOR, SC5->C5_PARC1)
          SC6->(MsUnlock())
        endIf
    endif  

    RestArea(aAreaC9)
    RestArea(aAreaC6)
    RestArea(aAreaC5)
    RestArea(aArea)
Return



static function atu_(opcao_)

Local n:=0
local cQuery:=""
Local nValor:=0
Local nValAux:=0
if opcao_=1
    n:= TCSQLEXEC( "UPDATE "+retsqlname("SC5")+" SET C5_XTOT =(SELECT SUM(C6_VALOR) FROM "+retsqlname('SC6')+" SC6 WHERE C5_FILIAL=C6_FILIAL AND C5_NUM=C6_NUM AND  SC6.D_E_L_E_T_<>'*') WHERE D_E_L_E_T_<>'*'")
else
    cQuery+="SELECT SUM(C6_VALOR) as TOT FROM "+retsqlname("SC6")+" SC6 WHERE C6_FILIAL='"+SC5->C5_FILIAL+"' AND C6_NUM='"+SC5->C5_NUM+"' AND  SC6.D_E_L_E_T_<>'*'"

    if select("_tol")>0
        _tol->(dbclosearea())
    endif 

    dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),"_tol",.F.,.T.)

    While _tol->(!eof())

        nValAux:= _tol->TOT
        EXIT
    EndDo

    return nValor:=nValAux

endif 

return 
