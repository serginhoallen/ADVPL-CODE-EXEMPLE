#Include 'Protheus.ch'

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: TelaCntP.PRW                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight							##
// Data......: 21/07/2023                                                           ##
// Objetivo..: Faz a geração dos arquivos CNAB para os borderôs pendentes.          ##
// 																					##
// ###################################################################################


User Function CNABCP()  

    Local cQuery, cBorMin := ''
    Local nTotal := 0
    Local aInfoRotina := {}
    Local cEmail := ''
    Local cDataVen := ''
    Local cNomeArq := ''
    Private cPerg := PadR("GCSOS02", 10)

    ValidPerg()

    if Pergunte(cPerg,.T.)
        If U_ValParam()
            cEmail := MV_PAR03
            cDataVen := DtoC(MV_PAR01) + ' - ' + DtoC(MV_PAR02)
            cNomeArq := DtoS(MV_PAR01) + '_' + DtoS(MV_PAR02)

            IIF( Select('T_SEA') !=0, T_SEA->(DbCLoseArea()),)
            cQuery := "SELECT EE_OPER, EA_NUMBOR, E2_SALDO, EE_CFGPAG, EA_PORTADO, EE_AGENCIA, EE_CONTA, EE_SUBCTA, EE_CNABPG "
            cQuery += "FROM " + RetSqlName('SEA') + " SEA INNER JOIN " + RetSqlName('SEE') + " SEE "
            cQuery += "ON EA_PORTADO = EE_CODIGO AND EA_AGEDEP = EE_AGENCIA AND EA_NUMCON = EE_CONTA AND EA_SUBCTA = EE_SUBCTA "
            cQuery += "INNER JOIN " + RetSqlName('SE2') + " SE2 ON EA_FILIAL = E2_FILIAL AND EA_PREFIXO = E2_PREFIXO AND EA_NUM = E2_NUM and EA_TIPO = E2_TIPO "
            cQuery += "WHERE SEA.D_E_L_E_T_ = '' AND SEE.D_E_L_E_T_ = '' AND SE2.D_E_L_E_T_ = '' AND E2_SALDO > 0 AND "
            cQuery += "EA_TRANSF = 'N' AND EE_CFGPAG <> '' AND EA_PORTADO <> '' AND EE_AGENCIA <> '' AND "
            cQuery += "EE_CONTA <> '' AND EE_SUBCTA <> '' AND EE_CNABPG <> '' AND EA_PREFIXO <> '' AND E2_PREFIXO = EA_PREFIXO AND "
            cQuery += "EA_DATABOR BETWEEN '" + DtoS(MV_PAR01) + "' AND '" + DtoS(MV_PAR02) + "' "
            cQuery += "ORDER BY EA_NUMBOR"
            cQuery := ChangeQuery(cQuery)
            dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"T_SEA",.T.,.T.)

            if T_SEA->(!Eof())
                cBorMin := T_SEA->EA_NUMBOR
                Count To nTotal
                T_SEA->(DbGoTop())

                if nTotal > 0
                    if MsgYesNo('Deseja realmente gerar todos os borderôs pendentes começando do ' + cBorMin + '?')
                        aadd(aInfoRotina, {T_SEA->EE_OPER   ,; // [01] Nome do banco
                                           T_SEA->EA_NUMBOR ,; // [02] Borderô
                                           0                ,; // [03] Valor total do borderô
                                           0                ,; // [04] Quantidade
                                           T_SEA->EE_CFGPAG ,; // [05] Layout banco
                                           T_SEA->EA_PORTADO,; // [06] Banco
                                           T_SEA->EE_AGENCIA,; // [07] Agencia
                                           T_SEA->EE_CONTA  ,; // [08] Conta
                                           T_SEA->EE_SUBCTA ,; // [09] SubConta
                                           T_SEA->EE_CNABPG ,; // [10] Modelo CNAB
                                           MV_PAR04 + T_SEA->EA_PORTADO + '_' + T_SEA->EA_NUMBOR + '_' + FWTimeStamp()}) // [11] Nome do arquivo
                        While T_SEA->(!Eof())
                            if T_SEA->EA_NUMBOR == cBorMin
                                aInfoRotina[Len(aInfoRotina)][3] += T_SEA->E2_SALDO
                                aInfoRotina[Len(aInfoRotina)][4]++
                            else 
                                aadd(aInfoRotina, {T_SEA->EE_OPER   ,; // [01] Nome do banco
                                                   T_SEA->EA_NUMBOR ,; // [02] Borderô
                                                   0                ,; // [03] Valor total do borderô
                                                   0                ,; // [04] Quantidade
                                                   T_SEA->EE_CFGPAG ,; // [05] Layout banco
                                                   T_SEA->EA_PORTADO,; // [06] Banco
                                                   T_SEA->EE_AGENCIA,; // [07] Agencia
                                                   T_SEA->EE_CONTA  ,; // [08] Conta
                                                   T_SEA->EE_SUBCTA ,; // [09] SubConta
                                                   T_SEA->EE_CNABPG ,; // [10] Modelo CNAB
                                                   AllTrim(MV_PAR04) + T_SEA->EA_PORTADO + '_' + T_SEA->EA_NUMBOR + '_' + FWTimeStamp()}) // [11] Nome do arquivo

                                cBorMin := T_SEA->EA_NUMBOR
                                aInfoRotina[Len(aInfoRotina)][3] += T_SEA->E2_SALDO
                                aInfoRotina[Len(aInfoRotina)][4]++
                            endif 
                            T_SEA->(DbSkip())
                        EndDo 
                    else 
                        Return 
                    endif 
                endif
            else 
                MsgInfo('Nenhum borderô pendente de envio.')
            endif 
        endif 
        
        if Len(aInfoRotina) > 0 
            U_GeraCNAB(aInfoRotina)
            U_Resumo(AllTrim(cEmail), aInfoRotina, cDataVen, cNomeArq)
        endif 
    endif 
Return 

Static Function ValidPerg()

    Local aRegs   := {}

    // X1_GRUPO/X1_ORDEM/X1_PERGUNT/X1_PERSPA/X1_PERENG/X1_VARIAVL/X1_TIPO/X1_TAMANHO/X1_DECIMAL/X1_PRESEL/X1_GSC/X1_VALID/X1_VAR01/X1_DEF01/X1_DEFSPA1/X1_DEFENG1/X1_CNT01/X1_VAR02/X1_DEF02/X1_DEFSPA2/X1_DEFENG2/X1_CNT02/X1_VAR03/X1_DEF03/X1_DEFSPA3/X1_DEFENG3/X1_CNT03/X1_VAR04/X1_DEF04/X1_DEFSPA4/X1_DEFENG4/X1_CNT04/X1_VAR05/X1_DEF05/X1_DEFSPA5/X1_DEFENG5/X1_CNT05/X1_F3/X1_PYME/X1_GRPSXG/X1_HELP/X1_PICTURE/X1_IDFIL/D_E_L_E_T_/R_E_C_N_O_/R_E_C_D_E_L_
    aAdd(aRegs,{cPerg,"01","Periodo De ?" ,"","","MV_CH1","D",08,0,0,"G","NaoVazio()","MV_PAR01","","","","","","","","","","","","","","",""})
    aAdd(aRegs,{cPerg,"02","Periodo Até ?","","","MV_CH2","D",08,0,0,"G","NaoVazio()","MV_PAR02","","","","","","","","","","","","","","",""})
    aAdd(aRegs,{cPerg,"03","E-mail REE ?" ,"","","MV_CH3","C",99,0,0,"C",''          ,"MV_PAR03","","","","","","","","","","","","","","",""})
    aAdd(aRegs,{cPerg,"04","Diretório ?"  ,"","","MV_CH4","C",99,0,0,"C",'NaoVazio()',"MV_PAR04","","","","","","","","","","","","","","",""})
    U_VSVLDPERG( cPerg, aRegs )
Return

// Valida os parâmetros de e-mail e diretório
User Function ValParam()

    Local lOk := .T.

    if !('@' $ AllTrim(MV_PAR03)) .OR. (' ' $ AllTrim(MV_PAR03) ) .OR. Len(AllTrim(MV_PAR03)) < 2
        lOk := .F.
        MsgAlert('E-mail inválido, sem @ ou com espaço.', 'E-mail inválido')
        return lOk
    endif 

    if ExistDir(AllTrim(MV_PAR04),,.T.)
        if SubStr(AllTrim(MV_PAR04), Len(AllTrim(MV_PAR04)), 1) <> '\' .AND. '\' $ MV_PAR04
            MV_PAR04 := AllTrim(MV_PAR04) + '\'
        elseif SubStr(AllTrim(MV_PAR04), Len(AllTrim(MV_PAR04)), 1) <> '/' .AND. '/' $ MV_PAR04
            MV_PAR04 := AllTrim(MV_PAR04) + '/'
        endif 
    else 
        lOk := .F.
        MsgAlert('Diretório final do arquivo não existe. Tente alguma pasta do Protheus: \nexxera\', 'Diretório inválido')
        MV_PAR04 := Alltrim(cGetFile("Arquivo (*.SOSYS) | *.SOSYS | ","Escolha o caminho do Arquivo"))
        if ExistDir(AllTrim(MV_PAR04))
            lOk := .T.
            if SubStr(AllTrim(MV_PAR04), Len(AllTrim(MV_PAR04)), 1) <> '\' .AND. '\' $ MV_PAR04
                MV_PAR04 := AllTrim(MV_PAR04) + '\'
            elseif SubStr(AllTrim(MV_PAR04), Len(AllTrim(MV_PAR04)), 1) <> '/' .AND. '/' $ MV_PAR04
                MV_PAR04 := AllTrim(MV_PAR04) + '/'
            endif 
        else 
            lOk := .F.
        endif 
    endif 
Return lOk 
