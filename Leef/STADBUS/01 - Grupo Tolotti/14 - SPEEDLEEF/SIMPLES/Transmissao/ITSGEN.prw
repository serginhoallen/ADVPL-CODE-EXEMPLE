//{IX} ================================================================================
//{IX} 000023 = User function JsonToA(cJSon,nModelo)
//{IX} 000056 = static function RetVet(aOrin,nModelo)
//{IX} 000380 = User Function MontaCon(cCnpj, nModel)
//{IX} 000413 = User Function GetFolde(nModelo)
//{IX} 000448 = User Function GetURL(nModelo)
//{IX} 000490 = User function ITSAtuA1(cIdSpeed,cIdSitu,cchave, cMotivoSit)
//{IX} 000538 = User function ITSAtuIp(cIdSpeed,cIdImp)
//{IX} 000575 = User function ITSDow(cIdImp)
//{IX} 000608 = User Function ITSDowNF(cIdImp, cDoc)
//{IX} ================================================================================
#include "protheus.ch"
#INCLUDE 'RWMAKE.CH'
#Define  CRLF Chr(13)+Chr(10)
///* JsonToA
//Transforma o jSon para array
//Parâmetros
//cJSon  *: String com o texto em jSoon.
//nmodelo  *: Modelo da função
//Retorno
//aRet  : Array do jSon
//Obs: Caso erro retornará um array com duas posições ['ERRO']['descricao do erro']
//*/
User function JsonToA(cJSon,nModelo)
   Local oJson    := Nil  //Objeto jsonParser
   Local strJson    := cJSon  //string em json
   Local lenStrJson   := 0  //Tamanho do json
   Local aJsonfields   := {}   //Vetor parseado
   Local nRetParser   := 0  //Quantidade de caracteres lidos
   Local lParser   := .F.  //Retorna se conseguiu ou não realizar o parser
   Local aTemp    := {}  //Array temporario
   Local cCDTECHFIN :=   SuperGetMV("SL_TECHFI", .F., "000001")  // 000001 - Bleto Simples   

   //conout(cJSon)
   // Cria o objeto para fazer o parser do Json
   oJson := tJsonParser():New()
   // Faz o parser do jSon
   lenStrJson := Len(strJson)
   memowrit("C:\temp\strJson.txt",strJson)
   lParser := oJson:Json_Parser(strJson, lenStrJson, @aJsonfields, @nRetParser)
   If lParser
      If upper(valtype(aJsonfields)) == 'A'
         aTemp := aJsonfields
         aRet := RetVet(aTemp,nModelo,cCDTECHFIN)
      Else
         aRet:={{'ERRO:','Retorno incorreto, parser não retornou um array'}}
      EndIf
   Else
      aRet:={{'ERRO:','Retorno incorreto Não foi possível realizar o parser'}}
   EndIf
Return aRet
///*RetVet
//Controla a transforçaõa do array de retorno
//Parâmetros
//aOrin  *: Array do 'jason'.
//nmodelo  *: Modelo da função
//Retorno
//aRet  : Array de retorno
//*/
static function RetVet(aOrin,nModelo,cCDTECHFIN)
   Local aTemp1 := {} // Temporario 1
   local aTemp2 := {} // Temporario 2
   local aTemp3 := {} // Temporario 3
   Local aSucess := {} // Array de sucessos
   Local aFalha := {} // Array de falhas
   Local aRet     := {} // array de retorno
   Local nQtdBol := 0 // Quantidade de boletos
   Local nX   := 0
   Local nZ  := 0
   //Local cErros := ''
   Local cErroMsg := ''
   Local lGravaE1 := .T.
   Local lOk  := .T.
   Local cMotSitua := ""
   //MemoWrite("C:\TOTVS\arr.html",varinfo("PASS",aOrin))
   //Alert(STR(nModelo))
   do CASE
         
      CASE nModelo == 1 //CEDENTE ///*Caso que trata o modelo quando requisitado a inclusão de um cedente*/
         aadd(aRet,{'Error','Vazio',''})
      CASE nModelo == 2 //CONTA  ///*Caso que trata o modelo quando requisitado a inclusão de uma conta*/
         aadd(aRet,{'Error','Vazio',''})
      CASE nModelo == 4 //BOLETO ///*Caso que trata o modelo quando requisitado a inclusão de um boleto*/
         memowrit("C:\temp\retorno_env.txt",varinfo("aOrin",aOrin))
         CritBol(aOrin,cCDTECHFIN,@aRet)
      CASE nModelo == 6 //BOLETO ///*Caso que trata o modelo quando requisitado a inclusão de um boleto*/
         memowrit("C:\temp\retorno_envM6.txt",varinfo("aOrin",aOrin))
         CritBol(aOrin,cCDTECHFIN,@aRet)
	    CASE nModelo == 5 //REMESSA
         If aOrin[1][2][1][2] == 'sucesso'
            aTemp1 := aOrin[1][2][3][2]  // Limpa array para aTemp1
            //Remessa com sucesso
            If aTemp1[1][1] == '_sucesso' .And. Len(aTemp1[1][2]) > 0    // Verifica os boletos que foram ACEITOS pela tecno speed
               aTemp2 := aTemp1[1][2][1][2][10][2]  // limpa array para aTemp2
               nQtdBol := len(aTemp2)   // Verifica quantos Boletos tem no array
               for nX := 1 to nQtdBol   // Percorre array de boletos
                  aTemp3 := aTemp2[nX][2] // descarta dados inúteis de objeto
                  ///*Bloco que trata as variáveis e grava o array de retorno*/
                  //    aTemp3[1][1]->c 'IDINTEGRACAO' {'IDINTEGRACAO','ASDC@Q'}
                  cIdIntegra := aTemp3[1][2] //Adicionais Id Integração
                  //acha o Ndocumento
                  DbSelectArea("YA1")
                  DbSetOrder(2)
                  lOk := .T.
                  If DBSEEK(cIdIntegra)   //ID INTEGRA
                     cNumeroDoc :=  YA1->YA1_NRDOC
                  Else
                     lOk := .F.
                     cIdIntegra := "ERRO: NAO ENCONTRADO O NUMERO DO DOCUMENTO"
                  EndIf
                  ///*Bloco que grava ID da tecnospeed E situação do boleto*/
                  cSituacao  := 'S9'
                  If lOk
                     cErroMsg := U_ITSAtuA1(cIdIntegra,cSituacao,cNumeroDoc,cSituacao,'')
                     lGravaE1 := .T.
                     if !Empty(cErroMsg)
                        lGravaE1 := .F.
                        If !(IsBlind())
                           MsgInfo('Não foi possível atualizar YA1 ' +cErroMsg,'Atenção')
                        EndIf
                     EndIf
                  EndIf
                  ///*Fim do bloco que grava ID da tecnospeed E situação do boleto*/
                  If lOk .And. lGravaE1
                     aadd(aSucess,{cNumeroDoc,cIdIntegra,cSituacao,lOk,lGravaE1,cErroMsg})
                  EndIf
                  ///*Fim do bloco que trata as variáveis e grava o array de retorno*/
               next nX
            EndIf
            If Len(aTemp1[2]) > 0 .And. aTemp1[2][1] == "_falha"
               aTemp2   := aTemp1[2][2]
               nQtdBol   := Len(aTemp2)
               lOk       := .F.
               lGravaE1  := .F.
               cErroMsg  := ""
               cSituacao := ""
               For nX := 1 to nQtdBol
                  aTemp3    := aTemp2[nX]
                  cIdIntegra := aTemp3[2][1][2]
                  DbSelectArea("YA1")
                  DbSetOrder(2)
                  If DBSEEK(cIdIntegra)
                     cNumeroDoc := YA1->YA1_NRDOC
                     cIdIntegra := "ERRO: " + aTemp3[2][2][2]
                  Else
                     cIdIntegra := "ERRO: NAO ENCONTRADO O NUMERO DO DOCUMENTO"
                     cNumeroDoc := ""
                  EndIf
                  Aadd(aFalha,{cNumeroDoc,cIdIntegra,cSituacao,lOk,lGravaE1,cErroMsg})
               Next nX
            EndIf
            If len(aRet) = 0
               If len(aSucess) > 0
                  For nZ:=1 to len(aSucess)
                     aadd(aRet, {aSucess[nZ][1],aSucess[nZ][2],aSucess[nZ][3],aSucess[nZ][4],aSucess[nZ][5],aSucess[nZ][6]})
                  Next nZ
               endIf
               If len(aFalha) > 0
                  For nZ:=1 to len(aFalha)
                     aadd(aRet, {aFalha[nZ][1],aFalha[nZ][2],aFalha[nZ][3],aFalha[nZ][4],aFalha[nZ][5],aFalha[nZ][6]})
                  Next nZ
               EndIf
               If len(aSucess) = 0 .AND. len(aFalha) = 0
                  aadd(aRet,{'ERRO: ', aOrin,''})
               EndIf
            EndIf
         EndIf
      CASE nModelo == 16 //SOLICITACAO DE IMPRESSAO
         If aOrin[1][2][1][2] == 'sucesso'
            If Len(aOrin[1][2][3]) < 2
               If ValType(aOrin[1][2][4][2]) == "A"
                  aTemp1 := aOrin[1][2][4][2]    // Limpa array para aTemp1
                  aTemp1 := aTemp1      // limpa array para aTemp1
                  aadd(aRet,aTemp1[2,2])
               EndIf
            EndIf
         EndIf
         If len(aRet) = 0
            aadd(aRet,'')
         EndIf
      CASE nModelo == 8 //SOLICITACAO DE CANCELAMENTO
         If ValType(aOrin) == "A"
            If Len(aOrin[1][2][2]) > 1
               aTemp1 := aOrin[1][2][4][2][1]
               If AllTrim(Upper(aTemp1[2])) == "PROCESSANDO"
                  aadd(aRet, {aTemp1[2], 'Título Cancelado'})
               EndIf
            EndIf
         EndIf
         If Len(aRet) == 0
            aadd(aRet, {'ERRO:', 'Problema na estrutura do Array de retorno'})
         EndIf
      CASE nModelo == 9 //SOLICITACAO DE DELECAO
         If ValType(aOrin) == "A"
            If Len(aOrin[1][2][3][2][1][2]) > 0
               aTemp1 := aOrin[1][2][3][2][1][2]
               aadd(aRet, {aTemp1[1][2][1][2], 'Título Deletado'})
            EndIf
         EndIf
         If Len(aRet) == 0
            Aadd(aRet, {'ERRO:', 'Problema na estrutura do Array de retorno'})
         EndIf
         ///* Caso que trata a CONSULTA do boleto */
      CASE nModelo == 51 .or. nModelo == 52 .or. nModelo == 53//BOLETOID
         If aOrin[1][2][1][2] == 'sucesso'   // Verifica se houve sucesso na hora de consultar os boletos
            aTemp1 := aOrin[1][2][2][2]   // limpa array para aTemp1
            nQtdBol := len(aTemp1)     // Verifica quantos Boletos tem no array
            If ValType(aTemp1) == 'C'     // Verifica se retornou algum erro, não retornando nenhum boleto.
               aadd(aSucess,{'' ,'ERRO: ' + aTemp1, '' , .F., .F., ''})
            Else
               for nX := 1 to nQtdBol    // Percorre array de boletos
                  aTemp2 := aTemp1[nX][2]  // descarta dados inúteis de objeto
                  ///*Bloco que trata as variáveis*/
                  cNumeroDoc := aTemp2[36][2] //Titulo numero documento
                  cSituacao := aTemp2[55][2] //Situação
                  cIdIntegra := aTemp2[1][2] //Adicionais Id Integração
                  cNossoNum := aTemp2[35][2] //Adicionais Nosso Num
                  cMotSitua   :=  aTemp2[57][2]
                  If Empty(cMotSitua) .And. Len(aTemp2[31][2]) > 1
                     cMotSitua := aTemp2[31][2][2][2][2][2]
                  EndIf
                  If !(cSituacao$'SALVO|FALHA|EMITIDO|REJEITADO|REGISTRADO|LIQUIDADO|BAIXADO')
                     cSituacao := ''
                  EndIf
                  Do case
                     Case  alltrim(cSituacao) == 'SALVO';  cSituacao := 'S1'
                     Case  alltrim(cSituacao) == 'FALHA';  cSituacao := 'S2'
                     Case  alltrim(cSituacao) == 'EMITIDO';  cSituacao := 'S3'
                     Case  alltrim(cSituacao) == 'REJEITADO'; cSituacao := 'S4'
                     Case  alltrim(cSituacao) == 'REGISTRADO'; cSituacao := 'S5'
                     Case  alltrim(cSituacao) == 'LIQUIDADO'; cSituacao := 'S6'
                     Case  alltrim(cSituacao) == 'BAIXADO';  cSituacao := 'S10' // Baixado Boleto Speed Leef
                     Case  alltrim(cSituacao) == 'TRANSMITINDO'; cSituacao := 'S8'
                     Case  alltrim(cSituacao) == 'REMESSA'     ; cSituacao := 'S9'
                        OtherWise
                        cSituacao := ''
                  EndCase
                  ///*Fim do Bloco que trata as variáveis */
                  ///*Bloco que grava ID da tecnospeed E situação do boleto*/
                  cErroMsg:=U_ITSAtuA1(cIdIntegra,cSituacao,cNumeroDoc, cMotSitua,'')
                  lGravaE1:= .T.
                  if !Empty(cErroMsg)
                     lGravaE1 := .F.
                     If !(IsBlind())
                        MsgInfo('Não foi possível atualizar SE1 ' +cErroMsg,'Atenção')
                     EndIf
                  EndIf
                  ///*Fim do bloco que grava ID da tecnospeed E situação do boleto*/
                  ///*Bloco que grava o array de retorno*/
                  If lGravaE1
                     aadd(aSucess, {cNumeroDoc,cIdIntegra,cSituacao,.T.,lGravaE1,cErroMsg})
                  EndIf
                  ///*Fim do bloco que trata as variáveis e grava o array de retorno*/
               next nX
            EndIf
         EndIf
         If len(aRet) = 0
            If len(aSucess) > 0
               For nZ:=1 to len(aSucess)
                  aadd(aRet, {aSucess[nZ][1],aSucess[nZ][2],aSucess[nZ][3],aSucess[nZ][4],aSucess[nZ][5],aSucess[nZ][6]})
               Next nZ
            Else
               aadd(aRet,{'ERRO: ', aOrin})
            EndIf
         EndIf
         OtherWise
         aadd(aRet, {'ERRO: ','Vazio'})
   EndCase
return aRet
///* MontaCon
//Função que monta o aheader para conexão com o post do boleto
//Parâmetros
//cCnpj  : String com CNPJ de CEDENTE
//Retorno
//aRet  : Array com os dados da conexão
//*/
User Function MontaCon(cCnpj, nModel)
	Local aRet    := {}
	Local lEhNFs  := (nModel==10 .Or. nModel==54 .Or. nModel==11 .Or. nModel==55 .Or. nModel==12 .Or. nModel==56)
   Local cPRHMBL := SuperGetMV("SL_PRHMBL", .F., "2")  // 1-Producao/2-Homologação
   Local cPRHMNF := SuperGetMV("SL_PRHMNF", .F., "2")  // 1-Producao/2-Homologação
   Local cCDTECHFIN :=   SuperGetMV("SL_TECHFI", .F., "000001")  // 000001 - Boleto Simples   
   Local cCDTECHNFS :=   SuperGetMV("SL_TECNFS", .F., "000002")  // 000002 - TechnoSpeed
   if lEhNFs
      cCDTECHFIN:=cCDTECHNFS
      cPRHMBL:=cPRHMNF
   endif
	Default cCnpj := ''
   If lEhNFs // ## Nfs (Transmissão / Consulta / Retransmissão / Impressao RPS / Obter XML)
      DbSelectArea("YA0")
      DbSetOrder(1)
      If DbSeek( xFilial('YA0') + "NFS" )
         If nModel < 50
            aAdd(aRet, "Content-Type: "  + alltrim(YA0->YA0_TYPE))
         EndIf
         aAdd(aRet, "Authorization: Basic " + alltrim(YA0->YA0_HASH))
         // aAdd(aRet, "Token : a0ec0582d759702ef766961f60bfe856")
      EndIf
   else
	   dbSelectArea("YA3")
      dbSetOrder(1)
      YA3->(dbSeek(xFilial("YA3")+ cCDTECHFIN )) 
	   While !(YA3->(EOF())) .AND.  YA3->(YA3_TECHFI) = cCDTECHFIN
         aAdd(aRet,alltrim(YA3->YA3_KEY)+' : '+alltrim(YA3->YA3_VALUE))
	      YA3->(dbSkip())
	   enddo
   endif
Return aRet
///* GetFolde
//Função que monta a PASTA para gerar o arquivo do boleto
//
//Parâmetros
//cFuncao  : string com o dado que será buscado na YA0: CEDENTE,CONTA,CONVENIO,BOLETO,REMESSA
//
//Retorno
//cRet  : Caminho da pasta
//*/
User Function GetFolde(nModelo)
   Local cRet := ''
   Local cCDTECHFIN :=   SuperGetMV("SL_TECHFI", .F., "000001")  // 000001 - Bleto Simples 
   do CASE
      CASE nModelo == 1; cFuncao := 'CEDENTE'
      CASE nModelo == 2; cFuncao := 'CONTA'
      CASE nModelo == 3; cFuncao := 'CONVENIO'
      CASE nModelo == 4; cFuncao := 'BOLETO'
      CASE nModelo == 5; cFuncao := 'REMESSA'
      CASE nModelo == 6; cFuncao := 'IMPRIME'
      CASE nModelo == 8; cFuncao := 'CANBOLETO'
      CASE nModelo == 9; cFuncao := 'DELBOLETO'
      CASE nModelo == 51; cFuncao := 'IDBOLETO'// 'BOLETONRDC'
      CASE nModelo == 52; cFuncao := 'IDBOLETO' // 'BOLETONR'
      CASE nModelo == 53; cFuncao := 'IDBOLETO'
         OtherWise
         cRet:= ''
         Return aRet
   EndCase
   //conout('Get folder ' + cFuncao)
   DbSelectArea("YA0")
   DbSetOrder(1)
   ///* Busca pasta da URL */
   If (DbSeek( xFilial('YA0') + cCDTECHFIN + UPPER(cFuncao) ))
      cRet += alltrim(YA0->YA0_FOLDER)
   Else
      cRet := 'Erro'
   EndIf
Return cRet
///* GetURL
//Função que monta a URL para conexão
//Parâmetros
//cFuncao : string com o dado que será buscado na YA0: CEDENTE,CONTA,CONVENIO,BOLETO,REMESSA
//Retorno
//cRet : URL de conexão.
//*/
User Function GetURL(nModelo)
   Local cRet  := ''
   Local aRet  := {}
   Local cRaiz  := 'CONEX'
   Local cPRHMBL := SuperGetMV("SL_PRHMBL", .F., "2")  // 1-Producao/2-Homologação
   Local cPRHMNF := SuperGetMV("SL_PRHMNF", .F., "2")  // 1-Producao/2-Homologação
   Local cCDTECHFIN :=   SuperGetMV("SL_TECHFI", .F., "000001")  // 000001 - Boleto Simples   
   Local cCDTECHNFS :=   SuperGetMV("SL_TECNFS", .F., "000002")  // 000002 - TechnoSpeed
	Local lEhNFs  := (nModelo==10 .Or. nModelo==54 .OrØ. nModelo==11 .Or. nModelo==55 .Or. nModelo==12 .Or. nModelo==56)
   Local lLigaAlrt := .F.
   if lEhNFs
      cCDTECHFIN:=cCDTECHNFS
      cPRHMBL:=cPRHMNF
   endif
   Do CASE
      CASE nModelo == 1; cFuncao := 'CEDENTE'
      CASE nModelo == 2; cFuncao := 'CONTA'
      CASE nModelo == 3; cFuncao := 'CONVENIO'
      CASE nModelo == 4; cFuncao := 'BOLETO'
      CASE nModelo == 5; cFuncao := 'REMESSA'
      CASE nModelo == 6 .or. nModelo == 53 .or. nModelo == 52; cFuncao := 'IDBOLETO'
      CASE nModelo == 8 .or.  nModelo == 9 ; cFuncao := 'CANBOLETO'
      CASE nModelo == 10; cFuncao := 'NFSENVIA'  ; cRaiz := 'NFS'
      CASE nModelo == 11; cFuncao := 'NFSDESC'   ; cRaiz := 'NFS'
      CASE nModelo == 12; cFuncao := 'NFSCANC'   ; cRaiz := 'NFS'
      CASE nModelo == 51; cFuncao := 'BOLETONRDC'
      CASE nModelo == 54; cFuncao := 'NFSCONS'   ; cRaiz := 'NFS'
      CASE nModelo == 55; cFuncao := 'NFSRPS'    ; cRaiz := 'NFS'
      CASE nModelo == 56; cFuncao := 'NFSXML'    ; cRaiz := 'NFS'
/*
      aAdd(aItens, {cCodF   , 'NFSENVIA'  , ''         ,  ''             , ''                                  ,                 ''                            ,  '/envia'                                                       ,''                                             , '000002'    ,'' })
      aAdd(aItens, {cCodF   , 'NFSCONS'   , ''         ,  ''             , ''                                  ,                 ''                            ,  '/consulta?'                                                   ,''                                             , '000002'    ,'' })
      aAdd(aItens, {cCodF   , 'NFSDESC'   , ''         ,  ''             , ''                                  ,                 ''                            ,  '/descarta'                                                    ,''                                             , '000002'    ,'' })
      aAdd(aItens, {cCodF   , 'NFSRPS'    , ''         ,  ''             , ''                                  ,                 ''                            ,  '/imprime?'                                                    ,''                                             , '000002'    ,'' })
      aAdd(aItens, {cCodF   , 'NFSCANC'   , ''         ,  ''             , ''                                  ,                 ''                            ,  '/cancela'                                                     ,''                                             , '000002'    ,'' })
      aAdd(aItens, {cCodF   , 'NFSXML'    , ''         ,  ''             , ''                                  ,                 ''                            ,  '/xml?'                                                        ,''                                             , '000002'    ,'' })
*/


      OtherWise
      Return cRet
   EndCase
   DbSelectArea("YA0")
   DbSetOrder(2)
   if lLigaAlrt
      Alert("GETURL " + CRLF + "cFuncao = " + cFuncao + CRLF + " cPRHMBL = " + cPRHMBL)
      Alert("Procurando = " + xFilial('YA0') + cCDTECHFIN + cRaiz)
   endif   
   If ( DbSeek( xFilial('YA0') + cCDTECHFIN + cRaiz )) /* Busca URL base do  boleto */
      cRet := alltrim( iif(cPRHMBL='1',YA0->YA0_URL,YA0->YA0_URLHML ))
      aadd(aRet,alltrim( iif(cPRHMBL='1',YA0->YA0_URL,YA0->YA0_URLHML )))
   EndIf
   If ( DbSeek( xFilial('YA0') + cCDTECHFIN + upper(cFuncao) )) /* Busca final da URL */
       cRet += alltrim(YA0->YA0_URL)
       aadd(aRet,alltrim(YA0->YA0_URL))
   EndIf
   Conout("NOVO GETURL = "+cRet)
Return aRet
///* ITSAtuA1
//Função que atualiza a YA1 com IDSPEED e SITUAÇÂO
//Parâmetros
//cIdSpeed : IDSpeed que irá gravar
//cIdSitu  : Situacao que será gravada
//cchave  : Chave (numero documento) para achar a YA1 correta
//Retorno
//cErro : string com erro, se gravou corretamente retorna vazio.
//*/
User function ITSAtuA1(cIdSpeed,cIdSitu,cchave, cMotivoSit,CurlBol,cPdfBol)
   Local cErro  := ''
   Local aAlias := GetArea()
   Default cMotivoSit := ""
   Default CurlBol  := ''
   Default cPdfBol  := ''
   If Empty(cIdSpeed) .AND. Empty(cIdSitu) /*Validação do retorno*/
      cErro := 'Retorno Incorreto: ID e situação em branco'
   Else
      If Empty(cIdSpeed)
         cErro := 'Retorno Incorreto: ID em branco'
      EndIf
      If Empty(cIdSitu)
         cErro := 'Retorno Incorreto: situação em branco'
      EndIf
   EndIf
   If Empty(cErro)// Aqui TEM o TEste de Atualização do ID.
      DbSelectArea("YA1")
      DbSetOrder(3)
      If DBSEEK(xFilial("YA1")+cChave)   //ID INTEGRA
         If RecLock("YA1", .F.)
            YA1->YA1_SPEED := Alltrim(cIdSpeed)
            YA1->YA1_URLBOL := alltrim(CurlBol)
            YA1->YA1_PDFBOL := alltrim(cPdfBol)
            // ## Se Já enviou remessa, não atualiza para uma situação anterior (SALVO|EMITIDO)
            If !((AllTrim(YA1->YA1_ITSSIT) == "S9") .And. (Alltrim(cIdSitu) $ "S1|S3"))
               YA1->YA1_ITSSIT := AllTrim(cIdSitu)
               YA1->YA1_MOTIVO := AllTrim(cMotivoSit)

               If cIdSitu == "S9"
                  YA1->YA1_DTREM := dDataBase
                  YA1->YA1_HRREM  := Time()
               EndIf
            EndIf
            MsUnlock()
            dbCommit()
         Else
            cErro := 'Não foi possível atualizar a situação do titulo pois o registro está bloqueado '
         EndIf
      Else
         cErro := 'Não foi possível encontrar o título: ' + cIdSpeed
      EndIf
      DbCloseArea()  //  de onde saiu isso ... 010521 2007
   EndIf
   RestArea(aAlias)
Return cErro
///* ITSAtuIp
//Função que grava o ID de impressão na YA1
//Parâmetros
//cIdSpeed : IDSPEED para achar a correta YA1
//cIdImp  : IDImpressao
//Retorno
//cErro : string com erro, se gravou corretamente retorna vazio.
//*/
User function ITSAtuIp(cIdSpeed,cIdImp)
   Local cErro := ''
   ///*Validação do retorno*/
   If Empty(cIdSpeed) .AND. Empty(cIdImp)
      cErro := 'Retorno Incorreto: ID e idImpressao em branco'
   Else
      If Empty(cIdSpeed)
         cErro := 'Retorno Incorreto: ID em branco'
      EndIf
      If Empty(cIdImp)
         cErro := 'Retorno Incorreto: idImpressao em branco'
      EndIf
   EndIf
   If Empty(cErro)
      DbSelectArea("YA1")
      DbSetOrder(2)
      If DBSEEK(cIdSpeed)
         If RecLock("YA1", .F.)
            If !Empty(cIdImp)
               YA1->YA1_IDIMP := Alltrim(cIdImp)
            EndIf
            MsUnlock()
         Else
            cErro := 'Não foi possível atualizar a situação do titulo pois o registro está bloqueado '
         EndIf
      Else
         cErro:='Não foi possível encontrar o título: ' + cIdSpeed
      EndIf
   EndIf
Return cErro
///* ITSDow
//Função que grava o ID de impressão na YA1
//Parâmetros
//cIdImp  : IDImpressao, para busca na SPEED
//Retorno
//cRet : String com o caminho gerado OU com o erro.
//*/
User function ITSDow(cIdImp)
   Local aHeaderStr  := {}                                             // CABEÇALHO DE INFORMAÇÕ?ES DA REQUISIÇÃO
   Local oRest     := NIL                                           // CLIENTE PARA CONSUMO
   Local nHandle   := 00                                            // CÓDIGO DE SUPORTE AO ARQUIVO
   Local cDestino  := alltrim(GETMV("ITS_FDLOGS"))     // "C:\TOTVS\PDF\"
   local cRet   := ''
   Local nomeArquivo := cIdImp
   Local cUrl   :=  "https://cobrancabancaria.tecnospeed.com.br"
   Local cPatch  := "/api/v1/boletos/impressao/lote/"
   //conout("realiza download da impressao")
   //conout("Download do arquivo " + nomeArquivo + '.PDF na pasta ' + cDestino)
   // INSTANCIA O CLIENTE REST
   oRest := FwRest():New(cUrl)
   // INFORMA O RECURSO E O BODY
   oRest:SetPath(cPatch+nomeArquivo)
   // ENVIA A REQUISIÇÃO E VALIDA O RESULTADO
   If (oRest:Get(aHeaderStr))
      // CRIA O NOME DO ARQUIVO (FUNÇÕES UTILIZADAS PARA EVITAR CONFLITO DE NOME)
      nHandle := FCreate(cDestino + nomeArquivo+'.PDF')
      FWrite(nHandle, oRest:GetResult())
      FClose(nHandle)
      // VERIFICA SE O ARQUIVO FOI CRIADO CORRETAMENTE
      If (!File(cDestino + nomeArquivo + '.PDF'))
         //ConOut("Não foi possível gerar o arquivo PDF")
         cRet := 'ERRO: Não foi possível realizar o download do PDF'
      Else
         cRet := cDestino + nomeArquivo + '.PDF'
      EndIf
   Else
      //ConOut("Não foi possivel executar a api")
      cRet := 'ERRO: Não foi possível realizar o download '
   EndIf
Return cRet
User Function ITSDowNF(cIdImp, cDoc)
   Local aHeaderStr  := {}
   Local oRest       := NIL
   Local nHandle     := 00
   local cRet        := 'ERRO: Não foi possível realizar o download do PDF'
   Local cUrl        := ""
   Local cPatch      := ""
   Local nPosBr      := 0
   Local cDestino    := AllTrim(GetNewPar("ITS_FDLOGS", "C:\TOTVS\PDF\")) + cDoc + '.PDF'
   If (nPosBr := AT(".BR", Upper(cIdImp))) > 0
      cUrl   := SubStr(cIdImp, 1, nPosBr)
      cPatch := SubStr(cIdImp, nPosBr+1, Len(cIdImp))
      oRest := FwRest():New(cUrl)
      oRest:SetPath(cPatch)
      If oRest:Get(aHeaderStr)
         nHandle := FCreate(cDestino)
         FWrite(nHandle, oRest:GetResult())
         FClose(nHandle)
         If File(cDestino)
            cRet   := ""
            cIdImp := cDestino
         EndIf
      EndIf
   EndIf
Return cRet


/*
customer_person_name			Sim	String	120	Nome ou Razão Social do Pagador
customer_nickname				Não	String	255	Apelido ou Nome Fantasia do Pagador
customer_cnpj_cpf				Sim	String	20	CNPJ ou CPF do Pagador
customer_zipcode				Sim	String	8	CEP (formato 99999999)
customer_email					Não	String	80	E-mail do Pagador
customer_email_cc				Não	String	80	E-mail alternativo do Pagador
customer_address				Sim	String	255	Endereço
customer_city_name				Sim	String	60	Cidade(Nome deve estar correto e completo)
customer_state					Sim	String	2	Estado
customer_neighborhood			Sim	String	80	Bairro
customer_address_number			Não	String	10	Número
customer_address_complement		Não	String	60	Complemento
customer_phone_number			Não	String	11	Telefone (com DDD)
customer_person_type			N/A	String	10	Tipo de pagador (possíveis valores)
                                                individual	Pessoa Física
                                                juridical	Pessoa Jurídica
customer_mobile_local_code		Não	String	2	DDD do Celular
customer_mobile_number			Não	String	9	Celular
customer_notes					Não	Text	 	Anotações do Pagador
*/



Static Function CritBol(a_aOrin,c_cCDTECHFIN,aRet)
Local lTEmId   :=.F.
Local aRetRem:={}
if valtype(a_aOrin[1][2][1])='A' 
   aID:=a_aOrin[1][2][1]   
   if aID[1]='id'
      lTEmId:=.T.
      cStatus    := a_aOrin[1][2][5][2]   //Situação
      cNumeroDoc := strzero(val(a_aOrin[1][2][104][2]),10) //  Control_number
      cIdCliente := a_aO$rin[1][2][103][2]
      cURLBOLETO := a_aOrin[1][2][6][2]    // URL BOLETO 
      if Valtype(a_aOrin[1][2][129][2][1][2][2][2]) <> "U"
         //Alert("Tipo do aOrin[1][2][129][2][1][2][2][2] = " + ValType(a_aOrin[1][2][129][2][1][2][2][2]))
         //Alert("Tem o codigo de ocorrencia  ->" + cValToChar(a_aOrin[1][2][129][2][1][2][2][2]) )
         aRetRem    :=  a_aOrin[1][2][129][2][1][2][2]
      else  
         //Alert(" No CritBol deu U no teste de remessa , linha 588")
      endif
      cIdIntegra := cValToChar(aID[2]) //Adicionais Id Integração
      cSituacao  := a_aOrin[1][2][5][2]
      If !(cSituacao$"generating|opened|canceled|paid|overdue|generation_failed|validation_failed")
          cSituacao := ''
      EndIf
      Do case
         Case  alltrim(cSituacao) == 'generating'
            cSituacao := 'S1'
         Case  alltrim(cSituacao) == 'generation_failed'
            cSituacao := 'S2'
         Case  alltrim(cSituacao) == 'EMITIDO'
            cSituacao := 'S3'
         Case  alltrim(cSituacao) == 'validation_failed'
            cSituacao := 'S2'
         Case  alltrim(cSituacao) == 'opened'
            cSituacao := 'S5'
         Case  alltrim(cSituacao) == 'paid'
            cSituacao := 'S6'
         Case  alltrim(cSituacao) == 'canceled'
            cSituacao := 'S10' // Baixado boleto da Speed Leef
         Case  alltrim(cSituacao) == 'generating'
            cSituacao := 'S8'
            OtherWise
            cSituacao := ''
      EndCase
      c_c_ret := ''
      if  len(aRetRem)>0  .and. !(cSituacao$"S6|S10|S2|S4")
         c_c_ret := TBSSCR(aRetRem) 
         if c_c_ret == 'Entrada de título'
            cSituacao = 'S5'
         endif  
         //Alert('c_c_ret = ' + c_c_ret )
     endif


      // Bloco que grava ID da tecnospeed E situação do boleto
      cErroMsg:=U_ITSAtuA1(cIdIntegra,cSituacao,cNumeroDoc)
      lGravaE1:= .T.
      if !Empty(cErroMsg)
         lGravaE1 := .F.
         If !(IsBlind())
            MsgInfo('Não foi possível atualizar tabela de integração. ' + cErroMsg, 'Atenção')
         EndIf
      EndIf
      //Fim do bloco que grava ID da tecnospeed E situação do boleto
      If lGravaE1
         aadd(aRet,{cNumeroDoc,cIdIntegra,cSituacao,.T.,lGravaE1,cErroMsg,cURLBOLETO})
      EndIf
      //Fim do bloco que trata as variáveis e grava o array de retorno
   elseif aID[1]='errors'
      aError:=a_aOrin[1][2][2]
      Descript:=DecodeUtf8(aError[2][1][1])
      Descript1:=DecodeUtf8(aError[2][1][2][1])
      aadd(aRet,{'ERRO:',Descript + chr(13) + chr(10) +  Descript1,''})
   else
      aadd(aRet,{'ERRO:','Vazio',''})
   /*   TRATAMENTO DOS ERROS 
                                 aOrin[1][2][2][2][1][1] -> C (    9) [expire_at]

                              aOrin[1][2][2][2][1][2] -> ARRAY (    1) [...]
                                   aOrin[1][2][2][2][1][2][1] -> C (   23) [não pode ser no passado]
   */
  EndIf
endif  
// MSGINFO(varinfo("aRet",aRet),"SAIDA DO CRITBOL - aRet")
Return

Static Function TBSSCR(a_aRetRem)
Local aOcrScrd:={}
Local x :=0 
Local cRetorno := ''
Local XConteudo:=''
AADD(aOcrScrd,{'1001','Entrada de título'}) 
AADD(aOcrScrd,{'1002','Pedido de baixa'})
AADD(aOcrScrd,{'1003','Alteração de vencimento'})
if a_aRetRem[1] = 'our_code'
   XConteudo:=cValToChar(a_aRetRem[2] )
endif
For x:=1 to  len(aOcrScrd)
    if XConteudo == aOcrScrd[x,1]
        cRetorno:=aOcrScrd[x,2]
    endif
Next
Return(cRetorno)

User Function ChKHead(cHeadRet,c_cCDTECHFIN,cReqS) // Função Statica para Checar o Header de Retorno da TechFin.
Local nLines := 0
Local aRetHead := {}
Local nx
Local cRetHead
Local aCdRtHead:={}
aadd(aCdRtHead,{'200','OK','A chamada foi bem sucedida.',.T.})
aadd(aCdRtHead,{'201','OK','Criado,foi bem sucedida.',.T.})
aadd(aCdRtHead,{'204','OK','A chamada foi bem sucedida.',.T.})
aadd(aCdRtHead,{'400','Bad Request','A requisição é inválida, em geral conteúdo mal formado.',.F.})
aadd(aCdRtHead,{'401','Unauthorized','O usuário e senha ou token de acesso são inválidos. Leia mais.',.F.})
aadd(aCdRtHead,{'403','Forbidden','O acesso à API está bloqueado ou o usuário está bloqueado.',.F.})
aadd(aCdRtHead,{'404','Not Found','O endereço acessado não existe.',.F.})
aadd(aCdRtHead,{'422','Unprocessable Entity','A requisição é válida, mas os dados passados não são válidos.',.F.})
aadd(aCdRtHead,{'429','Too Many Requests','O usuário atingiu o limite de requisições.',.F.})
aadd(aCdRtHead,{'500','Internal Server Error','Houve um erro interno do servidor ao processar a requisição. Consulte o status dos servidores.',.F.})
if len(alltrim(cHeadRet))>0 
   nLines := MLCount( cHeadRet )
   cRetHead := MemoLine( cHeadRet, , 1 )
   For nX := 1 To Len(aCdRtHead)
        if aCdRtHead[nx,1] $ cRetHead
           aadd(aRetHead,{aCdRtHead[nx,4],aCdRtHead[nx,1]+' '+aCdRtHead[nx,2],aCdRtHead[nx,3]})
        endif   
   Next nX
   /*
   Fazer teste para validar o 429 (numero de requisições por Hora) 
   For nX := 2 To nLines
      MsgAlert( MemoLine( cHeadRet, , nX ) )
   Next nX
   */
else
   aadd(aRetHead,{.F.,'999-Erro nao Identificado',''})
endif   
Return(aRetHead)

User Function CBRSLA1(cCli,cLoj)
Local aAlias:=getarea()
Local cSLGERA :=''
DbSelectArea("SA1")
DbSetOrder(1)
If DbSeek(xfilial("SA1")+cCli+cLoj)
   cSLGERA:=SA1->A1_SLGERA
endif   
restarea(aAlias)
return(cSLGERA)



static Function rSVeRR(aJsonErr,nCntRsv)
Local xTexto := ''
Local J := 0 
Default nCntRsv := 1 
if  ValType(aJsonErr) = "A"
      for j := 1 to len(aJsonErr)
         cTipoErr:= ValType(aJsonErr[J])
         if  cTipoErr = 'A'
            // Alert("Tamanho do (aJsonErr[J,2]) =  " + str(len(aJsonErr[J,2])) + " Tipo = " + Valtype(aJsonErr[J,2]))
            if  Valtype(aJsonErr[J,2][1]) = 'A'
               //   Alert("Tamanho do (aJsonErr[J,2][1]) =  " + str(len(aJsonErr[J,2][1])) + " Tipo = " + Valtype(aJsonErr[J,2][1]))
               //  xTexto += cValToChar(aJsonErr[J,2][1]) + "->" + cValToChar(aJsonErr[J,2][1][2]) + CRLF
               xTexto += rSVeRR(aJsonErr[J,2][1],@nCntRsv)
            else            
               xTexto += cValToChar(aJsonErr[J,1]) + "->" + cValToChar(aJsonErr[J,2][1]) + CRLF
             endif
         else
            xTexto += aJsonErr[J,1] + "->" + cValToChar(aJsonErr[J,2]) + CRLF
         endif
      next j
 elseif ValType(aJsonErr) $"CN"
    xTexto += "  Final -> " + cValToChar(aJsonErr) + CRLF
 else
    xTexto += "  INDEFINIDO  -> " + cValToChar(aJsonErr) + CRLF
 endif     
  nCntRsv++
Return(xTexto)

User Function CritBS(cTXTJon,c_cCDTECHFIN,cHeadRet,cReqS)   // Critica Json Direto do Boleto Simples
Local lTEmId   :=.F.
Local aRet :={}
Local cDtBaixa :=''
Local oJson
Local oJsonN1 
Local ret  
Local aErro
Local aRetHead:={} 
aRetHead:=U_ChKHead(cHeadRet,c_cCDTECHFIN,cReqS)
// MSGINFO(varinfo("aRetHead",aRetHead),"SAIDA DO CRITBS - HEADER ")
//if !(aRetHead[1][1])
//   Aadd(aRet, {"ERRO:", aRetHead[1][2] + CRLF + aRetHead[1][3] , ""})
//   Return(aRet)
//endif
oJson := JsonObject():new()
ret := oJson:FromJson(cTXTJon)
if ValType(ret) == "U"
   if valtype(oJson['error']) <> 'U'
      cStatus  := iif(ValType(oJson['status']) $ 'CN',oJson['status'],"Indefinido")  //status
      // AADD( aRet, {"ERRO:", "Status :"+cValToChar(cStatus), ""} )
      cRetorno:=''
      cRetorno += "Status :"+cValToChar(cStatus) + CRLF
      if ValType(oJson['error']) == "J"
         ItemRet:=oJson['error']
        // Alert("Deu erro e é Json o Retorno do error")
      endif
      Aadd(aRet, {"ERRO:", cRetorno, ""})
   elseif valtype(oJson['errors']) <> 'U'
      U_LFJERRO(oJson)   
      oJsonN1 := oJson['errors']
      aErro:=U_LFJERRO(oJsonN1)   
      memowrit("C:\temp\retorno_Critica_erros.txt",varinfo("aErro",aErro))
      memowrit("C:\temp\retorno_Critica_errosJsonPuro.txt",cTXTJon)
      cRetorno:=''
      AEval( aErro, { | X | cRetorno+= X[1] + '->' + decodeutf8(X[2]) + CRLF })
      //  aErro[1][2][1][1]+"->"+aErro[1][2][1][2]
      // rSVeRR(aErro,@nCntRsv)
      Aadd(aRet, {"ERRO:", cRetorno, ""})
   else
      if valtype(oJson['id']) <> 'U'
         lTEmId:=.T.
         cStatus    := cValToChar(oJson['status'])   //status
         cNumeroDoc := cValToChar(oJson['control_number']) //  Control_number
         cIdCliente := cValToChar(oJson['customer_id'])  // customer_id
         cPDFBOLETO := cValToChar(oJson['formats','pdf'])
         cURLBOLETO := cValToChar(oJson['url'])     // shorten_url - URL
         cIdIntegra := cValToChar(oJson['id']) //Adicionais Id Integração
         cDtBaixa   := cValToChar(oJson["paid_at"])  // FORMATO "2020-12-02"
         dDtBaixa   := ctod(right(cDtBaixa,2)+"/"+SubStr(cDtBaixa,6,2)+"/"+left(cDtBaixa,4))
         nVlBaixa   := oJson["paid_amount"]
         cSituacao  := cStatus
         If !(cSituacao$"generating|opened|canceled|paid|overdue|generation_failed|validation_failed")
             cSituacao := ''
         EndIf
         Do case
               Case  alltrim(cSituacao) == 'opened'
                  cSituacao := 'S3'
               Case  alltrim(cSituacao) == 'generation_failed'
                  cSituacao := 'S4'
               Case  alltrim(cSituacao) == 'EMITIDO'
                  cSituacao := 'S3'
               Case  alltrim(cSituacao) == 'validation_failed'
                  cSituacao := 'S2'
               Case  alltrim(cSituacao) == 'REGISTRADO'
                  cSituacao := 'S5'
               Case  alltrim(cSituacao) == 'paid'
                  cSituacao := 'S6'
               Case  alltrim(cSituacao) == 'canceled'
                  cSituacao := 'S10' // Baixado boleto da Speed Leef
               Case  alltrim(cSituacao) == 'generating'
                  cSituacao := 'S8'
                  OtherWise
                  cSituacao := ''
         EndCase
         // Bloco que grava ID da tecnospeed E situação do boleto
         cErroMsg:=U_ITSAtuA1(cIdIntegra,cSituacao,cNumeroDoc,cStatus,cURLBOLETO,cPDFBOLETO)
         lGravaE1:= .T.
         if !Empty(cErroMsg)
            lGravaE1 := .F.
            If !(IsBlind())
               MsgInfo('Não foi possível atualizar tabela de integração. ' + cErroMsg, 'Atenção')
            EndIf
         EndIf
         //Fim do bloco que grava ID da tecnospeed E situação do boleto
         If lGravaE1
            aadd(aRet, {cNumeroDoc,cIdIntegra,cSituacao,.T.,lGravaE1,cErroMsg,cURLBOLETO} )
         else
            Aadd(aRet, {"ERRO:", "ERRO: Nao atualizou a SE1 ", ""})
         EndIf
         /*c_c_ret := ''
         if !(cSituacao$"S6|S10|S2|S4")
            c_c_ret := TBSSCR(aRetRem) 
            if c_c_ret == 'Entrada de título'
               cSituacao = 'S5'
            endif  
            Alert('c_c_ret = ' + c_c_ret )
         endif
         */
      endif
   endif
else
   Aadd(aRet, {"ERRO:", "ERRO: Falha ao Gerar o JsonObject", ""})
endif
FreeObj(oJson)
Return(aRet)



User Function LFJERRO(oLfJson)
Local jNames 
Local i :=0
Local cItem
Local aRrTrb :={}
jNames := oLfJson:GetNames()
 for i := 1 to len(jNames)
      cItem := oLfJson[jNames[i]]
      if ValType(cItem) == "C" .or.  ValType(cItem) == "N" .or. ValType(cItem) == "A"
        AADD(aRrTrb,{jNames[i],iif((ValType(cItem) == "A"),cItem[1],cItem)})
      elseif  ValType(citem) == "J"
         AADD(aRrTrb,{jNames[i],U_LFJERRO(cItem)})
      endif
    next i
return(aRrTrb)


/*
    "id": 346429,
    "expire_at": "2021-11-16",
    "paid_at": null,
    "description": "Prestação de Serviço",
    "status": "generating",
    "shorten_url": "https://sandbox.bole.to/3/lkyqnl",
    "customer_person_name": "Nome do Cliente",
    "customer_cnpj_cpf": "125.812.717-28",
    "customer_address": "Rua quinhentos",
    "customer_state": "RJ",
    "customer_neighborhood": "bairro",
    "customer_zipcode": "12312123",
    "customer_address_number": null,
    "customer_address_complement": null,
    "customer_phone_number": null,
    "customer_email": null,
    "customer_email_cc": null,
    "customer_ignore_email": null,
    "customer_mobile_local_code": null,
    "customer_mobile_number": null,
    "customer_nickname": null,
    "customer_notes": null,
    "created_via_api": true,
    "customer_city_name": "Rio de Janeiro",
    "paid_amount": 0.0,
    "amount": 3.07,
    "url": "https://sandbox.bole.to/3/lkyqnl",
    "formats": {
        "default": "https://sandbox.bole.to/3/lkyqnl",
        "png": "https://sandbox.bole.to/3/lkyqnl.png?r=1603318762",
        "pdf": "https://sandbox.bole.to/3/lkyqnl.pdf?r=1603318762",
        "barcode": "https://sandbox.bole.to/3/lkyqnl/barcode",
        "envelope": "https://sandbox.bole.to/3/lkyqnl/envelope",
        "letter": "https://sandbox.bole.to/3/lkyqnl/letter",
        "line": "https://sandbox.bole.to/3/lkyqnl/line",
        "recibo": "https://sandbox.bole.to/3/lkyqnl/recibo"
    },
    "meta": null,
    "fine_for_delay": null,
    "fine_type": 0,
    "fine_percentage": null,
    "fine_value": null,
    "days_for_fine": null,
    "late_payment_interest": null,
    "interest_type": 0,
    "interest_daily_value": null,
    "interest_daily_percentage": null,
    "interest_monthly_percentage": null,
    "days_for_interest": null,
    "discount_type": 0,
    "discount_limit_date": null,
    "discount_value": null,
    "discount_percentage": null,
    "days_for_revoke": null,
    "notes": null,
    "payment_count": 1,
    "bank_billet_account_id": 3209,
    "beneficiary_name": "Daniel Ferreira Assis",
    "beneficiary_cnpj_cpf": "05.583.210/0001-73",
    "beneficiary_address": "Rua Cel. Feijo , 111",
    "beneficiary_assignor_code": "0001.04.00232",
    "guarantor_name": null,
    "guarantor_cnpj_cpf": null,
    "payment_place": "Pagável em qualquer banco até a data de vencimento.",
    "instructions": null,
    "document_date": null,
    "document_type": "02",
    "document_number": null,
    "acceptance": "N",
    "processed_our_number": "20/300004-5",
    "processed_our_number_raw": "203000045",
    "bank_contract_slug": "sicredi-bs-a3",
    "agency_number": "0001",
    "agency_digit": "1",
    "account_number": "00001",
    "account_digit": "9",
    "extra1": "00232",
    "extra1_digit": null,
    "extra2": "043",
    "extra2_digit": null,
    "line": "74891.12032 00004.500013 04002.321083 1 88060000000307",
    "our_number": "00004",
    "customer_subscription_id": null,
    "installment_number": null,
    "installment_id": null,
    "carne_url": null,
    "bank_billet_layout_id": null,
    "remittance_id": null,
    "created_at": "2020-10-21T19:19:22-03:00",
    "updated_at": "2020-10-21T19:19:22-03:00",
    "tags": [],
    "tag_list": "",
    "document_type_label": "DM",
    "addons": null,
    "ignore_email": false,
    "sue_code": null,
    "revoke_code": null,
    "first_instruction": null,
    "second_instruction": null,
    "guarantor_address_number": null,
    "guarantor_neighborhood": null,
    "guarantor_phone_number": null,
    "guarantor_city_name": null,
    "guarantor_state": null,
    "guarantor_zipcode": null,
    "guarantor_address": null,
    "guarantor_address_complement": null,
    "barcode": "74891880600000003071120300004500010400232108",
    "registered_at": null,
    "prevent_registration": false,
    "customer_id": 73805,
    "control_number": null,
    "divergent_payment_type": null,
    "divergent_payment_value_type": null,
    "divergent_payment_maximum_value": null,
    "divergent_payment_minimum_value": null,
    "divergent_payment_maximum_percentage": null,
    "divergent_payment_minimum_percentage": null,
    "divergent_payment_limit": null,
    "days_for_discount": null,
    "days_for_second_discount": null,
    "second_discount_percentage": null,
    "second_discount_value": null,
    "days_for_third_discount": null,
    "third_discount_percentage": null,
    "third_discount_value": null,
    "days_for_sue": null,
    "interest_percentage": null,
    "interest_value": null,
    "interest_days_type": 0,
    "customer_contact_person": null,
    "custom_attachment_name": null,
    "split_payment": false,
    "dispatch_type": 1,
    "charge_type": 1,
    "bank_billet_discharges": [],
    "bank_billet_remittances": [],
    "bank_billet_payments": [],
    "bank_billet_registrations": [],
    "bank_billet_split_accounts": []
}
*/


/*
STATUS
{generating	 Gerando
{opened	    Aberto
{canceled	    Cancelado
{paid	       Pago
{overdue	    Vencido
{generation_failed	Falha ao gerar
{validation_failed	Inválido

*/
