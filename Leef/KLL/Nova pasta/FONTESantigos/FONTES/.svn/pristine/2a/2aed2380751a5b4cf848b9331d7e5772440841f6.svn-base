#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLA080
Rotina para excusão dos registros CBH de Início incorretos.

@type function
@author Rafael Scheibler
@since 10/12/2020
@version P12.1.25

@return null
/*/

User Function KLLA080()

Local aParamBox := {}
Private cOP       := Space(TamSX3('CBH_OP')[01])
Private cOperador := Space(TamSX3('CBH_OPERAD')[01])
Private cOperacao := Space(TamSX3('CBH_OPERAC')[01])

//Alimenta as perguntas
aAdd(aParamBox, {1, "Ordem de Prod: "   ,  cOP       ,  "", ".T.", "SC2A", ".T.", 80,  .F.})
aAdd(aParamBox, {1, "Operador: "        ,  cOperador ,  "", ".T.", "CB1" , ".T.", 80,  .F.})
aAdd(aParamBox, {1, "Operação: "        ,  cOperacao ,  "", "U_xValOper()", "" , ".T.", 80,  .F.})

If ParamBox(aParamBox, "Informe os parâmetros")
    DelDados(MV_PAR01,MV_PAR02,MV_PAR03)
EndIf
	
Return


Static Function DelDados(_cOP,_cOperador,_cOperacao)

    DBSelectArea("CBH")
    DBSetOrder(5) //CBH_FILIAL+CBH_OP+CBH_OPERAC+CBH_OPERAD+CBH_DTINV+CBH_HRINV
    if dbSeek(xFilial("CBH")+_cOP+_cOperacao+_cOperador)

        While CBH->(!eof()) .AND. CBH->CBH_OP == _cOP .AND. CBH->CBH_OPERAC == _cOperacao .AND. CBH->CBH_OPERAD == _cOperador

            IF CBH->CBH_TRANSA == "01" .AND. CBH->CBH_QTD == 0 .AND. EMPTY(CBH->CBH_DTFIM)

                 IF MSGYESNO("Deseja realmente apagar o registro de Inicio de Talão da OP " + _cOp + " do Operador " + _cOperador + " ?")

                    RecLock("CBH",.f.)
                        CBH->(dbDelete())
                    MsUnlock()

                    MsgInfo("Registro apagado com sucesso!","I N F O")

                 ENDIF

            ENDIF

            CBH->(DBSkip())
        Enddo

    else
        MsgAlert("Dados não localizados para exclusão!","A T E N Ç Ã O")
    endif

Return


User Function xValOper()

Local lRet := .f.

if &__READVAR $ "05/10/15/20/25/30/35/40/45/50/55/60/65/70/75/80/85/90/95" .AND. !EMPTY(&__READVAR)
    lRet := .t.
else
    MsgAlert("Operacao não aceita!","E R R O")
endif

Return lRet
