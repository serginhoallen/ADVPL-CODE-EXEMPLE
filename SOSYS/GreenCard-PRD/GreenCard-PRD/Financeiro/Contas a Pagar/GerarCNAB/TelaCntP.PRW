#Include 'Protheus.ch'

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: TelaCntP.PRW                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight							##
// Data......: 19/07/2023                                                           ##
// Objetivo..: Iniciar o processo de geração de boderôs e arquivos CNAB a pagar.    ##
//			   Processo disparado do fonte ponto de entrada F050ROT.                ##
// 																					##
// ###################################################################################

User Function TelaCntP()

    Local cEmail := ''
    Local cDataVen := ''
    Local cNomeArq := ''
    Private oSay
    Private cPerg := PadR("GCSOS01", 10)
    Private aRegs := {}
    PRIVATE aInfoRotina := {}

    // Valida se necessita criar ou atualizar o pergunte
    ValidPerg()
    
    if Pergunte(cPerg,.T.) .AND. MsgYesNo('Tem certeza que deseja gerar os arquivos de pagamento?') 
        if U_ValParam()
            cEmail := MV_PAR03
            cDataVen := DtoC(MV_PAR01) + ' - ' + DtoC(MV_PAR02)
            cNomeArq := DtoS(MV_PAR01) + '_' + DtoS(MV_PAR02)
            FWMsgRun(NIL, {|oSay| U_GeraBor(oSay)}, "Filtrando...", "Filtrando bancos...")
            if Len(aInfoRotina) > 0 
                U_GeraCNAB(aInfoRotina)
                U_Resumo(cEmail, aInfoRotina, cDataVen, cNomeArq)
                MsgInfo('Processo realizado com sucesso.', 'Sucesso.')
            endif 
        else 
            Return
        endif 
    else 
        Return 
    endif 
Return

// Busca os títulos e gera os borderôs para cada banco
User Function GeraBor(oSay)

    Local cQuery := ''
    Local cNumBor := ''
    Local cFilBor := ''
    Local lGerou, lNenhum := .F.
    Local nI, nJ, nK, nL, nM, nTotal := 0
    Local oBancos := FWHashMap():New()
    Local oModelos := FWHashMap():New()
    Local oTipoPag := FWHashMap():New()

    // Recebo as configurações dos bancos modelos e tipos
    IIF( Select('T_SEE') !=0, T_SEE->(DbCLoseArea()),)
    cQuery := "SELECT EE_CODIGO, EE_AGENCIA, EE_CONTA, EE_SUBCTA, EE_PREFIXO, EE_MODELO, EE_TIPOPAG, EE_OPER, EE_CFGPAG, EE_CNABPG "
    cQuery += "FROM " + RetSqlName('SEE') + " WHERE D_E_L_E_T_ = '' AND "
    cQuery += "EE_PREFIXO <> '' AND EE_MODELO <> '' AND EE_TIPOPAG <> '' AND EE_CFGPAG <> '' AND EE_RETAUT = '2' "
    cQuery += "ORDER BY EE_CODIGO"
    cQuery := ChangeQuery(cQuery)
    dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"T_SEE",.T.,.T.)

    nI := 1
    While T_SEE->(!Eof())
        oBancos:Put(nI ,{T_SEE->EE_CODIGO, T_SEE->EE_AGENCIA, T_SEE->EE_CONTA, T_SEE->EE_SUBCTA, T_SEE->EE_OPER, AllTrim(T_SEE->EE_CFGPAG), T_SEE->EE_CNABPG, StrToKarr2(T_SEE->EE_PREFIXO, ';', .T.)})
        oModelos:Put(nI,StrToKarr2(T_SEE->EE_MODELO , ';', .T.))
        oTipoPag:Put(nI,StrToKarr2(T_SEE->EE_TIPOPAG, ';', .T.))
        nI++
        T_SEE->(DbSkip())
    EndDo 
    T_SEE->(DbCloseArea())

    if nI-1 == 0
        MsgInfo('Nenhum banco cadastrado para geração de arquivo CNAB.')
        oBancos:Destroy()
        oModelos:Destroy()
        oTipoPag:Destroy()
        Return 
    endif 

    // Passo por todos os bancos e pra cada modelo/tipo de cada banco
    For nJ := 1 to nI-1
        For nK := 1 to Len(oModelos:Get(nJ))
            IIF( Select('T_SE2') !=0, T_SE2->(DbCLoseArea()),)
            cQuery := "SELECT R_E_C_N_O_ as RECNO "
            cQuery += "FROM " + RetSqlName('SE2') + " WHERE D_E_L_E_T_ = '' AND "
            cQuery += "E2_PREFIXO IN ("

            for nM := 1 to Len(oBancos:Get(nJ)[8])
                if nM > 1
                    cQuery += ", "
                endif 
                cQuery += "'" + AllTrim(oBancos:Get(nJ)[8][nM]) + "'"
            next nM

            //cQuery += "E2_PREFIXO BETWEEN '" + AllTrim(oBancos:Get(nJ)[8]) + "' AND '" + AllTrim(oBancos:Get(nJ)[8]) + "' AND "
            cQuery += ") AND E2_VENCREA BETWEEN '" + DtoS(MV_PAR01) + "' AND '" + DtoS(MV_PAR02) + "' AND "
            cQuery += "E2_NUMBOR = '' AND E2_SALDO > 0 AND " 

            if AllTrim(oModelos:Get(nJ)[nK]) $ SuperGetMv('MV_XMODBI', .F., '01')//'01'
                cQuery += "E2_PORTADO = '" + oBancos:Get(nJ)[1] + "' AND E2_FORBCO = '" + oBancos:Get(nJ)[1] + "'"
            elseif AllTrim(oModelos:Get(nJ)[nK]) $ SuperGetMv('MV_XMODBD', .F., '41')// '41'
                cQuery += "E2_PORTADO = '" + oBancos:Get(nJ)[1] + "' AND E2_FORBCO <> '" + oBancos:Get(nJ)[1] + "'"
            endif 

            cQuery := ChangeQuery(cQuery)
            dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"T_SE2",.T.,.T.)
            
            Count To nTotal
            T_SE2->(DbGoTop())
            nValor := 0
            nL := 0
            lGerou := .F.
            
            if T_SE2->(!Eof())
                cNumBor := Soma1(GetMV("MV_NUMBORP"),6)
                cFilBor	:= SX6->X6_FIL
                While !MayIUseCode("E2_NUMBOR" + cFilBor + cNumBor)  //verifica se esta na memoria, sendo usado busca o proximo numero disponivel
		        	cNumBor := Soma1(cNumBor)
		        Enddo
            endif 

            // Crio o borderô com cada título retornado
            While T_SE2->(!Eof())
                lNenhum := .T.
                nL++
                oSay:SetText("Gerando borderôs para os títulos: " + cValToChar(nL) + " de " + cValToChar(nTotal) + "...")
                ProcessMessages()
                
                DbSelectArea('SE2')
                DbGoTo(T_SE2->RECNO)

                nValor += SE2->E2_SALDO
                
                // Grava o título no borderô (SEA)
			    DbSelectArea('SEA')
                DbSetOrder(1) // EA_FILIAL + EA_NUMBOR + EA_PREFIXO + EA_NUM + EA_PARCELA + EA_TIPO + EA_FORNECE + EA_LOJA
                if !DbSeek(SE2->E2_FILIAL + cNumBor + SE2->E2_PREFIXO + SE2->E2_NUM + SE2->E2_PARCELA + SE2->E2_TIPO)
                    RecLock("SEA",.T.)
			            SEA->EA_FILIAL  := SE2->E2_FILIAL
			            SEA->EA_PREFIXO := SE2->E2_PREFIXO
			            SEA->EA_NUM 	:= SE2->E2_NUM
			            SEA->EA_PARCELA := SE2->E2_PARCELA
			            SEA->EA_PORTADO := oBancos:Get(nJ)[1]
			            SEA->EA_AGEDEP  := oBancos:Get(nJ)[2]
			            SEA->EA_NUMBOR  := cNumBor
			            SEA->EA_DATABOR := dDataBase
			            SEA->EA_TIPO	:= SE2->E2_TIPO
			            SEA->EA_CART	:= 'P'
			            SEA->EA_FORNECE := SE2->E2_FORNECE
			            SEA->EA_LOJA	:= SE2->E2_LOJA
			            SEA->EA_NUMCON  := oBancos:Get(nJ)[3]
			            SEA->EA_MODELO  := AllTrim(oModelos:Get(nJ)[nK])
			            SEA->EA_TIPOPAG := AllTrim(oTipoPag:Get(nJ)[nK])
                        SEA->EA_TRANSF  := 'N'
			            SEA->EA_FILORIG := SE2->E2_FILIAL
                        SEA->EA_ORIGEM  := 'SOSYS01'
                        SEA->EA_VERSAO  := '0001'
                        SEA->EA_BORAPI  := 'N'
                        SEA->EA_SUBCTA  := oBancos:Get(nJ)[4]
			        MsUnlock()

			        RecLock("SE2",.F.)
                        if oBancos:Get(nJ)[1] == '104' .AND. Empty(SE2->E2_XIDCNAB)
                            SE2->E2_XIDCNAB := U_GetMVNum( "GR_XIDCNAB", 6 )
                        endif 
			            SE2->E2_NUMBOR  := cNumBor
			            SE2->E2_DTBORDE := dDataBase
			            SE2->E2_MOVIMEN := dDataBase
			        MsUnlock()
                    lGerou := .T.
                else 
                    ConOut('Ja existe um titulo para esse bordero na SEA: ' + SE2->E2_FILIAL + cNumBor + SE2->E2_PREFIXO + SE2->E2_NUM + SE2->E2_PARCELA + SE2->E2_TIPO)
                endif 
                T_SE2->(DbSkip())
            EndDo 
            T_SE2->(DbCloseArea())
            
            if lGerou
                aadd(aInfoRotina, {oBancos:Get(nJ)[5],; // [01] Nome do banco
                                   cNumBor           ,; // [02] Borderô
                                   nValor            ,; // [03] Valor total do borderô
                                   nL                ,; // [04] Quantidade
                                   oBancos:Get(nJ)[6],; // [05] Layout banco
                                   oBancos:Get(nJ)[1],; // [06] Banco
                                   oBancos:Get(nJ)[2],; // [07] Agencia
                                   oBancos:Get(nJ)[3],; // [08] Conta
                                   oBancos:Get(nJ)[4],; // [09] SubConta
                                   oBancos:Get(nJ)[7],; // [10] Modelo CNAB
                                   AllTrim(MV_PAR04) + oBancos:Get(nJ)[1] + '_' + cNumBor + '_' + FWTimeStamp()}) // [11] Nome do arquivo
                PutMv("MV_NUMBORP",cNumBor)
            endif  
        next nK
    Next nJ
    
    if !lNenhum
        MsgInfo('Nenhum título foi encontrado para os parâmetros inseridos em nenhum banco.', 'Aviso')
        lOk := .F.
    else 
        ConOut('Borderos gerados com sucesso.')
        lOk := .T.
    endif 
    oBancos:Destroy()
    oModelos:Destroy()
    oTipoPag:Destroy()
Return

// Valida se deve criar o pergunte da rotina.
Static Function ValidPerg()

    Local aRegs   := {}

    // X1_GRUPO/X1_ORDEM/X1_PERGUNT/X1_PERSPA/X1_PERENG/X1_VARIAVL/X1_TIPO/X1_TAMANHO/X1_DECIMAL/X1_PRESEL/X1_GSC/X1_VALID/X1_VAR01/X1_DEF01/X1_DEFSPA1/X1_DEFENG1/X1_CNT01/X1_VAR02/X1_DEF02/X1_DEFSPA2/X1_DEFENG2/X1_CNT02/X1_VAR03/X1_DEF03/X1_DEFSPA3/X1_DEFENG3/X1_CNT03/X1_VAR04/X1_DEF04/X1_DEFSPA4/X1_DEFENG4/X1_CNT04/X1_VAR05/X1_DEF05/X1_DEFSPA5/X1_DEFENG5/X1_CNT05/X1_F3/X1_PYME/X1_GRPSXG/X1_HELP/X1_PICTURE/X1_IDFIL/D_E_L_E_T_/R_E_C_N_O_/R_E_C_D_E_L_
    aAdd(aRegs,{cPerg,"01","Periodo De ?" ,"","","MV_CH1","D",08,0,0,"G","NaoVazio()","MV_PAR01","","","","","","","","","","","","","","",""})
    aAdd(aRegs,{cPerg,"02","Periodo Até ?","","","MV_CH2","D",08,0,0,"G","NaoVazio()","MV_PAR02","","","","","","","","","","","","","","",""})
    aAdd(aRegs,{cPerg,"03","E-mail REE ?" ,"","","MV_CH3","C",99,0,0,"C",''          ,"MV_PAR03","","","","","","","","","","","","","","",""})
    aAdd(aRegs,{cPerg,"04","Diretório ?"  ,"","","MV_CH4","C",99,0,0,"C",'NaoVazio()',"MV_PAR04","","","","","","","","","","","","","","",""})
    U_VSVLDPERG( cPerg, aRegs )
Return

// Cria o pergunte na SX1 caso não exista ou atualiza.
User Function VSVLDPERG( cPerg, aRegs )

    Local aArea := getArea()
    Local i,j

    If Len(aRegs) > 0
    	For i:=1 to Len(aRegs)
    		If !SX1->(MSSeek(cPerg+aRegs[i,2]))
    			RecLock("SX1",.T.)
    			For j:=1 to FCount()
    				If j <= Len(aRegs[i])
    					FieldPut(j,aRegs[i,j])
    				EndIf
    			Next
    			MsUnLock()
    		else
    			RecLock("SX1",.F.)
    			For j:=1 to FCount()
    				If j <= Len(aRegs[i])
    					if j <> 17
                            FieldPut(j,aRegs[i,j])
                        endif 
    				EndIf
    			Next
    			MsUnLock()
    		endIf
    	Next i
        
        While SX1->(MSSeek(cPerg+StrZero(i,2)))
            RecLock("SX1",.F.)
                DBDelete()
            MsUnLock()
            i++
        EndDo 
    EndIf
    Pergunte( cPerg, .F. )
    RestArea(aArea)
Return

// Gera o arquivo CANB para cada banco dos borderôs criados
User Function GeraCNAB(aInfoRotina)
    
    Local aPergunte := {}
    Local nI := 0

    For nI := 1 to Len(aInfoRotina)
        Pergunte("AFI420    ",.F.)
        aPergunte := {}

        aadd(aPergunte,aInfoRotina[nI][02]     ) // Do Bordero
        aadd(aPergunte,aInfoRotina[nI][02]     ) // Ate Bordero
        aadd(aPergunte,aInfoRotina[nI][05]     ) // Arq.Configuracao
        aadd(aPergunte,aInfoRotina[nI][11]     ) // Arq. Saida Encontrar o diretório final
        aadd(aPergunte,aInfoRotina[nI][06]     ) // Banco
        aadd(aPergunte,aInfoRotina[nI][07]     ) // Agencia
        aadd(aPergunte,aInfoRotina[nI][08]     ) // Conta
        aadd(aPergunte,aInfoRotina[nI][09]     ) // Sub-Conta
        aadd(aPergunte,Val(aInfoRotina[nI][10])) // Modelo 1, Modelo 2
        aadd(aPergunte,1                       ) // Cons.Filiais Abaixo
        aadd(aPergunte,'  '                    ) // Filial de
        aadd(aPergunte,'ZZ'                    ) // Filial Ate
        aadd(aPergunte,0.00                    ) // Receita Bruta Acumulada
        aadd(aPergunte,1                       ) // Seleciona Filiais ? Testar se precisa

        U_F420(3, aPergunte)
    Next nI
    MsgInfo('Arquivo(s) gerado(s) com sucesso.', 'Processo finalizado')
Return 
