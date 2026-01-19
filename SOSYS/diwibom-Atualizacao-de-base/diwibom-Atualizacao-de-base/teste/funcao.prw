  Local aRet
  Local nCount
  // Para retornar a origem da função: FULL, USER, PARTNER, PATCH, TEMPLATE ou NONE
  Local aType
  // Para retornar o nome do arquivo onde foi declarada a função
  Local aFile
  // Para retornar o número da linha no arquivo onde foi declarada a função
  Local aLine
  // Para retornar a data da última modificação do código fonte compilado
  Local aDate
  // Para retornar a hora da última modificação do código fonte compilado
  Local aTime
   
  // Buscar informações de todas as funções contidas no APO
  // tal que tenham a substring 'test' em algum lugar de seu nome
  aRet := GetFuncArray('U_TEST*', aType, aFile, aLine, aDate,aTime)
  for nCount := 1 To Len(aRet)
    conout("Funcao " + cValtoChar(nCount) + "= " + aRet[nCount])
    conout("Arquivo " + cValtoChar(nCount) + "= " + aFile[nCount])
    conout("Linha " + cValtoChar(nCount) + "= " + aLine[nCount])
    conout("Tipo " + cValtoChar(nCount) + "= " + aType[nCount])
    conout("Data " + cValtoChar(nCount) + "= " + DtoC(aDate[nCount]))
    conout("Hora " + cValtoChar(nCount) + "= " + aTime[nCount])
  Next
Return


User Function zExe027()
    Local aArea     := FWGetArea()
    Local aArqui1   := {}
    Local aArqui2   := {}
  
    //Busca arquivos via aDir
    aDir("C:\spool\*.*", aArqui1)
  
    //Busca arquivos via Directory
    aArqui2 := Directory("C:\spool\*.*")
  
    FWAlertInfo("Tamanho do aArqui1: " + cValToChar(Len(aArqui1)) + ", aArqui2: " + cValToChar(Len(aArqui2)), "Atenção")
  
    FWRestArea(aArea)
Return


User Function zRecurDir(cPasta, cMascara, dAPartir)
    Local aArea      := GetArea()
    Local cTempoIni  := Time()
    Local cTempoFim  := ""
    Local aArquivos  := {}
    Local aPastas    := {}
    Local aTemp      := {}
    Local aArqOrig   := {}
    Local nAtual     := 0
    Local nAux       := 0
    Local nTamanho   := 0
    Local nTamAux    := 0
    Default cPasta   := "E:\TOTVS\ERP\Protheus12\fontes\diwibom"
    Default cMascara := ""
    Default dAPartir := sToD("")
     
    //Se tiver pasta e máscara
    If ! Empty(cPasta) .And. ! Empty(cMascara)         
        //Percorre todas as pastas do Array (Conforme ele for sendo atualizado, volta pro laço)
        For nAtual := 1 To Len(aPastas)
             
            //Se não tiver ponto no nome, e for do tipo D (Diretório)
            If ! "." $ Alltrim(aPastas[nAtual][1]) .And. aPastas[nAtual][5] == "D"
                 
                //Se não tiver a pasta raíz no nome, adiciona, por exemplo, "SubPasta" -> "C:\TOTVS\SubPasta"
                If ! cPasta $ aPastas[nAtual][1]
                    aPastas[nAtual][1] := cPasta + aPastas[nAtual][1]
                EndIf
                 
                //Caso não tenha "\" no fim adiciona, por exemplo, "C:\TOTVS" -> "C:\TOTVS\"
                aPastas[nAtual][1] += Iif(SubStr(aPastas[nAtual][1], Len(aPastas[nAtual][1]), 1) != "\", "\", "")
                 
                //Pega todas as pastas dentro dessa
                aTemp := Directory(aPastas[nAtual][1] + "*.*", "D")
                 
                //Percorre as subpastas dentro, e adiciona o texto a esquerda, por exemplo, "PastaX" -> "C:\TOTVS\SubPasta\PastaX"
                For nAux := 1 To Len(aTemp)
                    aTemp[nAux][1] := aPastas[nAtual][1] + aTemp[nAux][1]
                Next
                 
                //Pega o tamanho das subpastas, e o tamanho atual das pastas
                nTamanho := Len(aTemp)
                nTamAux  := Len(aPastas)
                 
                //Redimensiona o array das pastas, aumentando conforme o tamanho das subpastas
                aSize(aPastas, Len(aPastas) + nTamanho)
                 
                //Copia as subpastas para dentro da pasta a partir da última posição
                aCopy(aTemp, aPastas, , , nTamAux + 1)
            EndIf
        Next
         
        //Pega o tamanho das pastas
        nTamanho := Len(aPastas)
         
        //Percorre todas as pastas
        For nAtual := 1 To nTamanho
             
            //Se tiver pasta a ser validada
            If nAtual <= Len(aPastas)
             
                //Se tiver ponto no nome, ou for diferente de D (Diretório)
                If "." $ Alltrim(aPastas[nAtual][1]) .Or. aPastas[nAtual][5] != "D"
                     
                    //Exclui aposição atual do Array
                    aDel(aPastas, nAtual)
                     
                    //Redimensiona o Array, diminuindo 1 posição
                    aSize(aPastas, Len(aPastas) - 1)
                     
                    //Altera variáveis de controle, diminuindo elas
                    nTamanho--
                    nAtual--
                EndIf
            EndIf
        Next
         
        //Ordena o Array por ordem alfabética
        aSort(aPastas)
         
        //Pega os arquivos da pasta raíz
        aArquivos := Directory(cPasta + cMascara)
         
        //Percorre todos os arquivos
        For nAtual := 1 To Len(aArquivos)
             
            //Se a pasta não tiver no nome do arquivo, adiciona, por exemplo, "arquivo.xml" -> "C:\TOTVS\arquivo.xml"
            If ! cPasta $ aArquivos[nAtual][1]
                aArquivos[nAtual][1] := cPasta + aArquivos[nAtual][1]
            EndIf
        Next
         
        //Percorre todas as pastas / subpastas encontradas
        For nAtual := 1 To Len(aPastas)
            //Se a pasta realmente existe
            If ExistDir(aPastas[nAtual][1])
             
                //Caso não tenha "\" no fim adiciona, por exemplo, "C:\TOTVS" -> "C:\TOTVS\"
                aPastas[nAtual][1] += Iif(SubStr(aPastas[nAtual][1], Len(aPastas[nAtual][1]), 1) != "\", "\", "")
                 
                //Pega todos os arquivos dessa subpasta filtrando a máscara
                aTemp := Directory(aPastas[nAtual][1] + cMascara)
                 
                //Percorre todos os arquivos encontrados
                For nAux := 1 To Len(aTemp)
                     
                    //Adiciona o caminho completo da subpasta, por exemplo, "arquivo2.xml" -> "C:\TOTVS\SubPasta\arquivo2.xml"
                    aTemp[nAux][1] := aPastas[nAtual][1] + aTemp[nAux][1]
                Next
                 
                //Pega o tamanho do array dos arquivos encontrados, e o tamanho do array de arquivos que serão retornados
                nTamanho := Len(aTemp)
                nTamAux  := Len(aArquivos)
                 
                //Aumento o tamanho do array de Arquivos, com o tamanho dos encontrados
                aSize(aArquivos, Len(aArquivos) + nTamanho)
                 
                //Copia o conteúdo dos enontrados para dentro do array de Arquivos
                aCopy(aTemp, aArquivos, , , nTamAux + 1)
            EndIf
        Next
         
        //Copia para um novo array de backup
        aArqOrig := aClone(aArquivos)
         
        //Se tiver data de filtragem
        If ! Empty(dAPartir)
             
            //Enquanto houver arquivos
            nAtual := 0
            While nAtual <= Len(aArquivos)
                nAtual++
                 
                //Se existir arquivos válidos a serem processados
                If Len(aArquivos) >= nAtual
                     
                    //Se na pasta atual, a data do arquivo NÃO for maior que a data de corte
                    If ! aArquivos[nAtual][3] >= dAPartir
                         
                        //Deleta a posição atual o array de Arquivos
                        aDel(aArquivos, nAtual)
                         
                        //Redimensiona o Array, diminuindo uma posição
                        aSize(aArquivos, Len(aArquivos) - 1)
                         
                        nAtual--
                    EndIf
                EndIf
            EndDo
        EndIf
    EndIf
     
    //Finaliza o tempo, e mostra uma saída no console.log
    cTempoFim := Time()
    ConOut("zRecurDir:" + CRLF +;
        "Buscando arquivos '" + cMascara + "', " +;
        "Dentro da pasta '" + cPasta + "', " +;
        "Considerando a partir de '" + dToC(dAPartir) + "'!" + CRLF + CRLF +;
        "Inicio: " + cTempoIni + CRLF +;
        "Término: " + cTempoFim + CRLF +;
        "Diferença: " + ElapTime(cTempoIni, cTempoFim) + CRLF +;
        "Arquivos encontrados: " + cValToChar(Len(aArqOrig)) + CRLF +;
        "Arquivos filtrados: " + cValToChar(Len(aArquivos)))
     
    RestArea(aArea)
Return aArquivos
