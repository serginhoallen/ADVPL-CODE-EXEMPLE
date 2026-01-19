#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

#DEFINE  ENTER CHR(13)+CHR(10)

//-------------------------------------------------------------------
/*/{Protheus.doc} MA030TOK
Na TudOK (validação da digitação) na inclusão e alteração de clientes.

@author Rafael Scheibler
@since 22/09/2021
@version P12.1.25
/*/
//-------------------------------------------------------------------
User Function MA030TOK()

Local lRet  := .t.
Local aReg  := {}
Local i

//Revalida B1_EMAIL
if lRet
    lRet := U_xA1Email()
endif

if lRet .AND. M->A1_PESSOA == "F" .AND. INCLUI
    lRet := IIF(xA1CPFU(M->A1_CGC) == 0,.T.,.F.)
    if !lRet
        MsgStop("CPF já cadastrado no sistema. Não é possível repetir o registro", "ERRO")
    ENDIF
ELSEIF lRet .AND. M->A1_PESSOA == "J" .AND. INCLUI
    _cRaiz := SubStr(M->A1_CGC, 1, 8)
    aReg := xA1CGCU(_cRaiz)

    if len(aReg) == 0
        lRet := .t.
    else
        _cSubtiTulo := "Raiz CNPJ " + SubStr(_cRaiz, 1, 2)+"."+SubStr(_cRaiz, 3, 3)+"."+SubStr(_cRaiz, 6, 3)+"/"
        cMsg := "Use uma das opções abaixo: " + ENTER

        //Se só houver um cadastro ...
        if len(aReg) == 1
            _cNovoCOD := aReg[1,1]
            _cNovaLOJ := SOMA1(aReg[1,2])

            IF M->A1_COD <> _cNovoCOD 
                Aviso("CADASTROS", cMsg, {"OK"}, 3, _cSubtiTulo, , "BR_AZUL")
                lRet := .f.
            ELSE
                lRet := .t. //Já ajustou pro certo
                RollBackSX8()
            ENDIF
        else
            
            nPos := AScan(aReg, {|x| AllTrim(x[1]) == M->A1_COD})

            IF nPos == 0
                For i:=1 to len(aReg)
                    cMsg += "Código "+aReg[i,1]+" - Loja "+Soma1(aReg[i,2])+"" + ENTER
                Next i  

                Aviso("CADASTROS", cMsg, {"OK"}, 3, _cSubtiTulo, , "BR_AZUL")

                lRet := .f.
            ELSE
                lRet := .t. //Já ajustou pro certo
                RollBackSX8()
            ENDIF

        ENDIF
    endif

ENDIF
Return lRet


//Rotina que retorna quantidade cadastros de CPF
Static Function xA1CPFU(cCPFSA1)

Local nRet := 0
Local cQuery := ""

cQuery += "SELECT DISTINCT A1_CGC,COUNT(*) QTDE "
cQuery += "FROM "+RetSqlName("SA1")+" "
cQuery += "WHERE A1_CGC IN ('"+cCPFSA1+"')  AND D_E_L_E_T_ <> '*' "
cQuery += "GROUP BY A1_CGC "
DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), "NRO", .F., .F. )

NRO->(DBGotop())
nRet := NRO->QTDE
NRO->(DBCloseArea())

Return nRet


//Rotina que retorna quantidade cadastros de CGC
Static Function xA1CGCU(cRaizPJ)

Local aRet := {}
Local cQuery := ""

cQuery += "SELECT DISTINCT A1_COD,A1_LOJA,A1_CGC "
cQuery += "FROM "+RetSqlName("SA1")+" "
cQuery += "WHERE A1_CGC LIKE ('"+cRaizPJ+"%') AND D_E_L_E_T_ <> '*' AND A1_MSBLQL <> '1' "
cQuery += "ORDER BY A1_COD,A1_LOJA "
DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), "NRO", .F., .F. )

DBSelectArea("NRO")
NRO->(DBGotop())

While NRO->(!eof())
    aadd(aRet,{NRO->A1_COD,NRO->A1_LOJA,NRO->A1_CGC})
    NRO->(DBSkip())
EndDo

NRO->(DBCloseArea())

Return aRet
