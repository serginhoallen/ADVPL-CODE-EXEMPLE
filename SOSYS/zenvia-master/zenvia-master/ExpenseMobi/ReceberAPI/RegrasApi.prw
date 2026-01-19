#Include 'Protheus.ch'
#INCLUDE "TBICONN.CH"


// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: RegrasApi.PRW                                                             ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Rafael / Guilherme Barrtios - Sosys Business Insight            		##
// Data......: 01/09/2020                                                           ##
// Objetivo..: Fonte responsavel pelas regras da natureza , centro de custo         ##
//             item contabil e data de vencimento da integracao                     ##
// 																					##
// ###################################################################################

User Function GetNatureza(cCusto, cCodigoContaContabil,lTag, cNomeDes)

    Local cTipo      := "" // Custo ou Despesa
    Local cNatureza  := "" // Recebe a Natureza
    Local aCusto     := {} // Centros de Custo
    Local aNatC      := {} // Array auxiliar
    Local aNatD      := {} // Array auxiliar
    Local aNatXcc    := {} // Array com a natureza referente ao centro de custo
    Local aNatAgluti := {} // Array com o resultado final da aglutinacao da natureza por CC
    Local aAux       := {} // Array auxiliar
    Local nCont      := 0  // Contador
    Local i          := 0  // Contador

    if VALTYPE(cCusto) == 'C'
        AADD( aCusto, cCusto)
    else
        aCusto := cCusto
    endif

    for i := 1 to len(aCusto) // Codigos que o tipo é Custo, o restante e Despesa
        if (aCusto[i] = '6020') .OR. (aCusto[i] = '6030') .OR. (aCusto[i] = '6160') .OR. (aCusto[i] = '6170') .OR. (aCusto[i] = '6180') .OR. (aCusto[i] = '6190') .OR. (aCusto[i] = '1040')
            cTipo := 'C'
        else
            cTipo := 'D'
        endif

        If lTag
            cNatureza := cCodigoContaContabil
        Else 
            Do Case
                case ('ALIMENTA' $ Upper(cNomeDes)) .OR. ('LANCHES' $ Upper(cNomeDes))
                    cNatureza := IIF(cTipo = 'D','2807','2802')
                case ('COMBUSTI' $ Upper(cNomeDes))
                    cNatureza := IIF(cTipo = 'D','2808','2803')
                case ('CONFRATERNIZA' $ Upper(cNomeDes))
                    cNatureza := IIF(cTipo = 'D','2945','2903')
                Case('CURSOS E TREINAMENTO' $ UPPER(cNomeDes))
                    cNatureza := IIF(cTipo = 'D','2205','2903')
                case ('QUILOMETRAGEM' $ UPPER(cNomeDes)) .OR. ('DESLOCAMENTO' $ Upper(cNomeDes)) 
                    cNatureza := IIF(cTipo = 'D','2809','2804')
                case ('ESTACIONAMENTO' $ Upper(cNomeDes))
                    cNatureza := IIF(cTipo = 'D','2810','2805')
                case ('ESTADIA' $ Upper(cNomeDes))
                    cNatureza := IIF(cTipo = 'D','2813','2801')
                case ('OUTRAS' $ Upper(cNomeDes))
                    cNatureza := IIF(cTipo = 'D','2811','2806')
                case ('PASSAGENS' $ Upper(cNomeDes))
                    cNatureza := IIF(cTipo = 'D','2812','2800')
                case ('REPRESENTA' $ Upper(cNomeDes))
                    cNatureza := IIF(cTipo = 'D','3005','3004')
                Case('QUILOMETRAGEM' $ UPPER(cNomeDes))
                    cNatureza := IIF(cTipo = 'D','2809','2804')
                Case('REEMBOLSO DE LICEN' $ UPPER(cNomeDes))
                    cNatureza := IIF(cTipo = 'D','2809','2804')
                Otherwise
                    aNatAgluti := {}
                    Return aNatAgluti
            endcase
        EndIf 
        AADD( aNatXcc, { cNatureza, aCusto[i],cTipo} )
    next

    for i := 1 to len(aNatXcc) //Parte de aglutinacao das naturezas
        if aNatXcc[i][3] == 'C'
            aadd (aNatC, {aNatXcc[i][1] , aNatXcc[i][2] })
        else
            aadd (aNatD, {aNatXcc[i][1] , aNatXcc[i][2] })
        endif
    next

    if len(aNatD) > 0
        nCont++
        AADD(aNatAgluti,{ aNatD[1][1] , aAux })
        for i := 1 to len(aNatD)
            AADD( aAux, aNatD[i][2] )
        next
        aNatAgluti[nCont][2] := aAux
    endif
    aAux := {}
    if len(aNatC) > 0
        nCont++
        AADD(aNatAgluti,{ aNatC[1][1] , aAux })
        for i := 1 to len(aNatC)
            AADD( aAux, aNatC[i][2] )
        next
        aNatAgluti[nCont][2] := aAux
    endif

return aNatAgluti

User Function GetItemC(cAux) // Funcao que retorna o item contabil conforme regras definidas pela Zenvia
    
    Local cCod := ""

    dbSelectArea("CTD")	// Busca pela Descrição o Item Contabil
    
    /*If Type(cAux) == "N" 
        dbSetOrder(1) // Filial + Numero item
    Else 
	    dbSetOrder(4) // Filial + Descrição
    Endif*/
    dbSetOrder(1)
	If dbSeek( xFilial("CTD") + AllTrim(cAux) )
        cCod := AllTrim(CTD->CTD_ITEM)
    EndIf 

    /*If ExistCPO("CTD", xFilial("CTD") + AllTrim(cAux),1)
        cCod := AllTrim(cAux)
    Endif*/

return cCod
    

User Function GetDataPagamento () //Funcao que retorna o dia do pagamento Regra : Ate terça -> sexta subsequente
    
    Local nSomadia := 0
    
    dHj := Date()
    if Dow(dHj) > 3
        dDatavenc := DataValida(7 + dHj,.T.)
    else
        dDatavenc := DataValida(3 + dHj,.T.)
    endif


    While (Dow(dDatavenc) <> 6)
        dDatavenc := DataValida(dDatavenc+1,.T.)
    End

return dDatavenc


User Function FormataCC(cCentro) //Funcao que formata o centro de custo  EX.: | NEGOCIOS E PROSP - 5090 (33.33%) | => 5090
    Local j
    Local aCentroC := {}
    Local cAux
    if ('100.00%' $ cCentro) //Caso 100 % nao será natureza multipla
        cAux := SubStr( cCentro, AT('-',cCentro)+2, (At('(',cCentro)-1)-(AT('-',cCentro)+2) )//Quebra de string Generica nao importa o tamnho do cc
        aAdd(aCentroC, cAux)
    else
        aCentroC := STRTOKARR ( cCentro, '|')
        for j := 1 to len(aCentroC)
            //aCentroC[j] := SubStr( aCentroC[j], AT('-',aCentroC[j])+2, (At('(',aCentroC[j])-1)-(AT('-',aCentroC[j])+2) )//Quebra de string Generica nao importa o tamnho do cc
            aCentroC[j] := SubStr( aCentroC[j], AT('-',aCentroC[j])+2, 4 )
        next
    endif
return aCentroC

User Function Iguais(aAuxNat,aAuxCC) // Valida se todas as naturezas e centros de custo são iguais

    Local lOkNat := .T. // Naturezas iguais
    Local lOkCC  := .T. // Centro de custo igual
    Local aOK    := {}  // Retorna um array se Natureza e CC são iguais
    Local x := 0 // Length das naturezas

    For x := 1 to len(aAuxNat) // Pela quantidade de naturezas
        If x < len(aAuxNat) 
            If ASCAN( aAuxNat, aAuxNat[x], x+1, 1) == 0 // Busca um termo se está igual ao próximo termo por uma posição
                lOkNat := .F. // Caso algum termo seja diferente retorna falso
            EndIf 
        EndIf 
    Next x 

    For x := 1 to len(aAuxCC) // Pela quantidade de Centros de Custo
        If x < len(aAuxCC) 
            If ASCAN( aAuxCC, aAuxCC[x], x+1, 1) == 0 // Busca se um termo está igual ao próximo termo por uma posição
                lOkCC := .F. // Caso algum termo seja diferente retorna falso
            EndIf 
        EndIf 
    Next x 
    aadd(aOK,{lOkNat,lOkCC})
Return aOK

User Function AgluCC(aAuxCC)

    Local x    := 0
    Local aRet := {}
    Local cAux := ""

    For x := 1 to len(aAuxCC) // Pela quantidade de Naturezas com os Centros de Custo
        cAux := aAuxCC[x] // Adiciona o CC na sequência
        If ASCAN( aRet, cAux ) == 0 // Se não encontrar
            aadd(aRet,cAux) // Adiciona no array de retorno
        EndIf 
    Next x
Return aRet // Retorno os CC diferentes

User Function AgluNat(aAuxNat) // Recebo um array com naturezas e seus CC e devolvo algutinado pronto para criar EV e EZ sem dividir os valores ainda
// Eu preciso devolver um array com naturezas no mesmo nível e seus CC aglutinados e o valor de cada natureza, basicamente o array recebido, mas aglutinado
// Juntar as Naturezas = Separar por linha array [natureza,valor da natureza/n de Naturezas]
// Juntar naturezas iguais e cc iguais da mesma natureza

    Local x,y,z := 0
    Local nAux  := 0
    Local aRet  := {} 
    Local aNat  := {}
    Local aVal  := Nil 
    Local aCC   := Nil 

    For x := 1 to len(aAuxNat)                                  // Pela quantidade de despesas
        For y := 1 to len(aAuxNat[x][1])                        // Pela quantidade de Naturezas dentro de cada despesa
            aVal := U_ValEVEZ(aAuxNat[x][2],len(aAuxNat[x][1])) // Calcular o valor da despesa individualmente com o valor total pelo número de Naturezas
            aCC := Array(len(aAuxNat[x][1][y][2]))              // Cria um array para os CC 
            For z := 1 to len(aAuxNat[x][1][y][2])              // Pela quantidade de CC da Natureza individual
                aCC[z] := aAuxNat[x][1][y][2][z]                // Recebe o CC
            Next z 
            aadd(aNat,{ aAuxNat[x][1][y][1], aVal[y], aCC })    // Separar por linha Natureza, valor individual e CC
        Next y 
    Next x   

    For x := 1 to len(aNat)                                     // Pela quantidade de Naturezas
        For z := 1 to len(aRet)
            nAux := aScan(aRet[z],aNat[x][1])                   // Busca no array de retorno se a Natureza já foi adicionada
            If nAux > 0
                Exit 
            EndIf 
        Next z
        If nAux == 0                                            // Caso não tenha sido adicionada
            aadd(aRet,aNat[x])                                  // Recebe o array com Natureza, Valor e CC
        Else                                                    // Caso encontre
            aRet[nAux][2] := aRet[nAux][2]+aNat[x][2]           // Soma o valor das Naturezas
            For y := 1 to len(aNat[x][3])                       // Pela quantidade de CC do Retorno dessa Natureza
                If aScan(aRet[nAux][3],aNat[x][3][y]) == 0      // Caso não encontre o CC
                    aadd(aRet[nAux][3],aNat[x][3][y])           // Adciona o CC novo no Array de CC dessa Natureza
                EndIf 
            Next y 
        EndIf 
    Next x 
Return aRet // Retorno os CC diferentes

User Function ValEVEZ(nOri,nLen) // Divide o valor entre Naturezas e Centros de Custos

    Local aRet := Array(nLen) 
    Local nAux := 0
    Local nTot := 0
    Local x    := 0

    nAux := (Round(nOri/nLen,2)) * nLen

    If nAux == nOri
        For x := 1 to nLen
            aRet[x] := Round(nOri/nLen,2)
        Next x 
    Else
        For x := 1 to nLen
            If x < nLen 
                aRet[x] := Round(nOri/nLen,2)
                nTot := nTot+aRet[x]
            Else 
                aRet[x] := nOri-nTot
            EndIf 
        Next x 
    EndIf
Return aRet
