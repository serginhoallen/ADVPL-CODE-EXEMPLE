//{IX} ================================================================================
//{IX} 000023 = User Function GetPesqG(aPostPar,nModelo)
//{IX} 000098 = User Function EstruArq(aPostPar,nModelo)
//{IX} 000722 = Static Function ValidaNFS(aPostPar, cCidadeUF, cGrupo)
//{IX} ================================================================================
///* Rotinas Json
//Este fonte aglutina todas as rotinas de MONTAGEM e DESMONTAGEM dos arquivos Json
//Devido ao TAMANHO dos fontes para ficarem apenas em um prw grande      */
#include "protheus.ch"
#INCLUDE 'RWMAKE.CH'
#Define CRLF Chr(13)+Chr(10)
///* GetPesqG - Função de MONTAGEM do QryString
//Monta o jSon de acordo com o modelo (boleto, remessa, etc... )
//Esta é a função principal da rotina, ela que controla quais os passos da transmissão cada modelo irá fazer
//
//Parâmetros
//aPostPar : Array com os dados que irão virar Json.
//nModelo  : Parâmetro que define o tipo de post que será realizado
//
//Retorno
//cRet  : Retorno com string em formato jSon OU String com erro
//*/
User Function GetPesqG(aPostPar,nModelo)
   Local cPostPar := ''
   Local cErro  := ''
   Local nX  := 0
   Local cRet  := ''
   Local cCidadeUF := ''
   Local cFiltroNF := ''
   Local cGrupo    := ''
   IF nModelo == 51 .or. nModelo = 52 .Or. nModelo = 53 //BOLETOID ou BOLETONR
        ///*Adiciona os dados do boleto ao cPostPar */
        If len(aPostPar) > 0
            cPostPar := ''
            For nX := 1 to len(aPostPar)
               cPostPar += aPostPar[nX]
               If len(aPostPar) > nX
                  cPostPar += ','
               EndIf
            Next
         Else
            cErro := 'ERRO: ITSLF006 Nenhum boleto informado'
         EndIf
   Elseif nModelo == 54 // NFS Consulta
         If Empty(cErro := ValidaNFS(aPostPar, @cCidadeUF, @cGrupo))
            cFiltroNF := "nlote=" + AllTrim(aPostPar[1]) + " And "
            cFiltroNF += "serie=" + AllTrim(aPostPar[2]) + " And "
            cFiltroNF += "nrps=" + AllTrim(aPostPar[3])
            cFiltroNF := FWPercentEncode(cFiltroNF)
            cPostPar := "grupo=" + Alltrim(cGrupo) + "&"
            cPostPar += "cnpj=" + AllTrim(SM0->M0_CGC) + "&"
            cPostPar += "NomeCidade=" + cCidadeUF + "&"
            cPostPar += "filtro=" + cFiltroNF + "&"
            cPostPar += "campos=nnfse,situacao,motivo&"
            cPostPar += "encode=true"
         EndIf
   Elseif nModelo == 55 // Impressao RPS
         If Empty(cErro := ValidaNFS(aPostPar, @cCidadeUF, @cGrupo))
            cPostPar := "grupo=" + Alltrim(cGrupo) + "&"
            cPostPar += "cnpj=" + AllTrim(SM0->M0_CGC) + "&"
            cPostPar += "nomecidade=" + cCidadeUF + "&"
            cPostPar += "NumRPS=" + aPostPar[1] + "&"
            cPostPar += "SerieRPS=" + aPostPar[2] + "&"
            cPostPar += "TipoRPS=" + aPostPar[3] + "&"
            cPostPar += "Url=1"
         EndIf
   Elseif nModelo == 56 // Obter XML
         If Empty(cErro := ValidaNFS(aPostPar, @cCidadeUF, @cGrupo))
            cPostPar := "grupo=" + Alltrim(cGrupo) + "&"
            cPostPar += "cnpj=" + AllTrim(SM0->M0_CGC) + "&"
            cPostPar += "nomecidade=" + cCidadeUF + "&"
            cPostPar += "NumRPS=" + aPostPar[1] + "&"
            cPostPar += "SerieRPS=" + aPostPar[2] + "&"
            cPostPar += "TipoRPS=" + aPostPar[3] + "&"
            cPostPar += "encode=true"
         EndIf
    else
         cRet := 'ERRO: ITSLF007 Favor entrar em contato com Leef Tecnologia'
   Endif
   If Empty(cErro)
      cRet := cPostPar
   Else
      cRet := cErro
   EndIf
Return cRet
///* EstruArq - Função de MONTAGEM da estrutura do arquivo de envio(jSon, TX2)  modelo POST
//Monta o jSon/txt2 de acordo com o modelo (boleto, remessa, etc... )
//Esta é a função principal da rotina, ela que controla quais os passos da transmissão cada modelo irá fazer
//
//Parâmetros
//aPostPar : Array com os dados.
//nModelo  : Parâmetro que define o tipo de post que será realizado
//
//Retorno
//cRet  : Retorno com string em formato jSon/txt2 OU String com erro
//*/
User Function EstruArq(aPostPar,nModelo)
   Local aArea     := GetArea()
   Local cPostPar := ''
   Local cErro  := ''
      Local cMens1 := '' //Alltrim(GETMV("ITS_LBM1"))
   Local cMens2 := '' //Alltrim(GETMV("ITS_LBM2"))
   Local cMens3 := '' //Alltrim(GETMV("ITS_LBM3"))
   Local cMens4 := '' //Alltrim(GETMV("ITS_LBM4"))
   Local cMens5 := '' //Alltrim(GETMV("ITS_LBM5"))
   Local cMens6 := '' //Alltrim(GETMV("ITS_LBM6"))
   Local cMens7 := '' //Alltrim(GETMV("ITS_LBM7"))
   Local cMens8 := '' //Alltrim(GETMV("ITS_LBM8"))
   Local cMens9 := '' //Alltrim(GETMV("ITS_LBM9"))
Local lMenPad := .t.
   Local nX  := 0
   Local nJ  := 0
   Local cRet  := ''
   Local cCidadeUF := ""
   Local cTx2      := ""
   Local cGrupo    := ""
   Local cCDTECHFIN :=   SuperGetMV("SL_TECHFI", .F., "000001")  // 000001 - Bleto Simples   
  MemoWrite("C:\TOTVS\ITSJSON_ESTRUTURA.TXT",varinfo("aPostPar",aPostPar)) 
   do CASE
      CASE nModelo == 1 //CEDENTE
         cPostPar:='[]'
      CASE nModelo == 2  //CONTA
         cPostPar:='[]'
      CASE nModelo == 3  //CONVENIO
         cPostPar:='[]'
      CASE nModelo == 4  //BOLETO
         ///*Adiciona os dados do boleto ao cPostPar */
	     cPostPar:=GBolApi(aPostPar,cCDTECHFIN,"BOLETO","SPEEDLEEF","ENV")
      CASE nModelo == 5  //REMESSA
	     cPostPar:=GBolApi(aPostPar,cCDTECHFIN,"REMESSA","SPEEDLEEF","ENV")
      CASE nModelo == 6  //IMPRIME
	     cPostPar:=GBolApi(aPostPar,cCDTECHFIN,"IDBOLETO","SPEEDLEEF","RET")
      CASE nModelo == 8   .or. nModelo == 9   //CANCELAMENTO DE BOLETO
	     cPostPar:=GBolApi(aPostPar,cCDTECHFIN,"CANBOLETO","SPEEDLEEF","ALT")
         /*      
      CASE nModelo == 9  //Deleção de boleto
         cPostPar+='['
         for nX := 1 to len(aPostPar)
            cPostPar+='"' + alltrim(aPostPar[nX]) + '"'
            If nX != len(aPostPar)
               cPostPar+=','
            EndIf
         next nX
         cPostPar+=']'
         */
      CASE nModelo == 10 // Nota Fiscal de Serviço
         If Empty(cErro := ValidaNFS(aPostPar, @cCidadeUF, @cGrupo))
            If Len(aPostPar[1][1]) <= 0 .Or. Len(aPostPar[1][2]) <= 0
               cErro := "ERRO: Array vazio para a transmissão NFs"
            EndIf
         EndIf
         If Empty(cErro)
            cTx2 := "formato=tx2" + CRLF
            cTx2 += "padrao=TecnoNFSe" + CRLF
            cTx2 += "NomeCidade=" + cCidadeUF + CRLF + CRLF
            cTx2 += "INCLUIR" + CRLF
            For nX := 1 To Len(aPostPar[1][2])
               cTx2 += aPostPar[1][2][nX][2] + "=" + aPostPar[1][2][nX][1] + CRLF
            Next nX
            cTx2 += "SALVAR" + CRLF + CRLF
            cTx2 += "INCLUIRRPS" + CRLF
            For nX := 1 To Len(aPostPar[1][1])
               cTx2 += Iif(nX > 1, "INCLUIRSERVICO" + CRLF, "")
               For nJ := 1 To Len(aPostPar[1][1][nX])
                  cTx2 += aPostPar[1][1][nX][nJ][2] + "=" + aPostPar[1][1][nX][nJ][1] + CRLF
               Next nJ
               cTx2 += Iif(nX > 1, "SALVARSERVICO" + CRLF, "")
            Next nX
            cTx2 += "SALVARRPS" + CRLF + CRLF
//            cTexto1 := STRTRAN(cTx2, '93966828000180', '23368068000123')
//            cTx2:= cTexto1
            cPostPar := "grupo=" + Alltrim(cGrupo) + CRLF
            cPostPar += "cnpj=" + AllTrim(SM0->M0_CGC)   + CRLF
            cPostPar += "nomecidade=" + cCidadeUF + CRLF
            cPostPar += "arquivo=" + FWPercentEncode(cTx2) + CRLF
            cPostPar += "encode=true" + CRLF
            cPostPar := EncodeUTF8(cPostPar)
            MemoWrite("C:\TEMP\ITSJSON_10_NFSe.TXT",cPostPar) 
      EndIf
      CASE nModelo == 11
         If Empty(cErro := ValidaNFS(aPostPar, @cCidadeUF, @cGrupo))
            cPostPar := "grupo=" + Alltrim(cGrupo) + CRLF
            cPostPar += "cnpj=" + AllTrim(SM0->M0_CGC) + CRLF
            cPostPar += "nomecidade=" + cCidadeUF + CRLF
            cPostPar += "NumRPS=" + aPostPar[1] + CRLF
            cPostPar += "SerieRPS=" + aPostPar[2] + CRLF
            cPostPar += "TipoRPS=" + aPostPar[3] + CRLF
            cPostPar += "encode=true" + CRLF
            cPostPar := EncodeUTF8(cPostPar)
         EndIf
      CASE nModelo == 12
         If Empty(cErro := ValidaNFS(aPostPar, @cCidadeUF, @cGrupo))
            cPostPar := "grupo=" + Alltrim(cGrupo) + CRLF
            cPostPar += "cnpj=" + AllTrim(SM0->M0_CGC) + CRLF
            cPostPar += "nomecidade=" + cCidadeUF + CRLF
            cPostPar += "NumRPS=" + aPostPar[1] + CRLF
            cPostPar += "SerieRPS=" + aPostPar[2] + CRLF
            cPostPar += "TipoRPS=" + aPostPar[3] + CRLF
            cPostPar += "CodigoCancelamento=2" + CRLF
            cPostPar += "encode=true" + CRLF
            cPostPar := EncodeUTF8(cPostPar)
         EndIf
         OtherWise
         cPostPar := 'ERRO: '
   EndCase
   If Empty(cErro)
      cRet := cPostPar
   Else
      cRet := Iif(nModelo == 4, "ERRO: " + cErro, cErro)
   EndIf
   RestArea(aArea)
Return cRet

/*
   Local cMens1 := '' //Alltrim(GETMV("ITS_LBM1"))
   Local cMens2 := '' //Alltrim(GETMV("ITS_LBM2"))
   Local cMens3 := '' //Alltrim(GETMV("ITS_LBM3"))
   Local cMens4 := '' //Alltrim(GETMV("ITS_LBM4"))
   Local cMens5 := '' //Alltrim(GETMV("ITS_LBM5"))
   Local cMens6 := '' //Alltrim(GETMV("ITS_LBM6"))
   Local cMens7 := '' //Alltrim(GETMV("ITS_LBM7"))
   Local cMens8 := '' //Alltrim(GETMV("ITS_LBM8"))
   Local cMens9 := '' //Alltrim(GETMV("ITS_LBM9"))
   Local lMenPad := .t.
*/

Static Function GBolApi(aPostPar,cCDTECHFIN,cTIPOOP,cORIGEN,cTIPOT)
Local cRet :="{}"
Local nx := 0
Local cMetodo   := PadR("POST", TamSX3("YA4_METOD")[01])
Default cORIGEN := "SPEEDLEEF"
if cTIPOOP = "CANBOLETO"
   cMetodo := PadR("PUT", TamSX3("YA4_METOD")[01])
   cTIPOT  := "ALT"
endif
if cTIPOT="ENV"
   DbSelectArea("YA0")
   DbSetOrder(2)
   If DbSeek( xFilial('YA0') + cCDTECHFIN + cTIPOOP )
      cFunTec:=alltrim(YA0->YA0_FOLDER)
      a_aCab:={}
      a_aLin:={}
      //  Pega SomenteCabeçalho 
      DbSelectArea("YA4")
      DbSetOrder(1)
      DbSeek( xFilial('YA4') + cCDTECHFIN + cMetodo + alltrim(YA0->YA0_URL))
      Do while (!(YA4->(eof()))) .and. xFilial('YA4') = YA4->(YA4_FILIAL) .and. YA4->(YA4_TECHFI) = cCDTECHFIN .and. alltrim(YA4->YA4_METOD) = "POST" .and. alltrim(YA4->YA4_FUNTEC) =alltrim(YA0->YA0_URL)
         if YA4->(YA4_ORIGEN)<> cORIGEN  .or. len(alltrim(YA4->(YA4_DADOS)))=0
            YA4->(DbSklip())
            loop
         endif   
         aadd(a_aCab,alltrim(YA4->(YA4_PARAM)))
         YA4->(DbSkip())
      Enddo   
      // 8 ou 9 
      for nx:=1 to  len(aPostPar)
         DbSelectArea("YA4")
         DbSetOrder(1)
         DbSeek( xFilial('YA4') + cCDTECHFIN + cMetodo +alltrim(YA0->YA0_URL))
         c_aLIn:={}
         Do while (!(YA4->(eof()))) .and. xFilial('YA4') = YA4->(YA4_FILIAL) .and. YA4->(YA4_TECHFI) = cCDTECHFIN .and. alltrim(YA4->YA4_METOD) = "POST" .and. alltrim(YA4->YA4_FUNTEC) = alltrim(YA0->YA0_URL)
            if YA4->(YA4_ORIGEN)<> cORIGEN .or. len(alltrim(YA4->(YA4_DADOS)))=0
               YA4->(DbSklip())
               loop
            endif   
            if !('['$alltrim(YA4->(YA4_DADOS)))
               cConteudo:=alltrim(YA4->(YA4_DADOS))
            else
               ccCampo:='aPostPar['+alltrim(str(nx))+']'+alltrim(YA4->(YA4_DADOS))
               cConteudo:=&ccCampo
            endif
            aadd(c_aLIn,cConteudo)
            YA4->(DbSkip())
         Enddo   
         AADD(a_aLin,c_aLIn)
      Next nx
      cRet    := U_JSON( { cFunTec , a_aCab, a_aLin} )
   endif   
elseif cTIPOT = "RET"
   DbSelectArea("YA0")
   DbSetOrder(2)
   If DbSeek( xFilial('YA0') + cCDTECHFIN + cTIPOOP )
      cFunTec:=alltrim(YA0->YA0_FOLDER)
      a_aCab:={}
      a_aLin:={}
      //  Pega SomenteCabeçalho 
      DbSelectArea("YA4")
      DbSetOrder(1)
      DbSeek( xFilial('YA4') + cCDTECHFIN + PadR("GET", TamSX3("YA4_METOD")[01])+alltrim(YA0->YA0_URL))
      Do while (!(YA4->(eof()))) .and. xFilial('YA4') = YA4->(YA4_FILIAL) .and. YA4->(YA4_TECHFI) = cCDTECHFIN .and. alltrim(YA4->YA4_METOD) = "GET" .and. alltrim(YA4->YA4_FUNTEC) =alltrim(YA0->YA0_URL)
         if YA4->(YA4_ORIGEN)<> cORIGEN  .or. len(alltrim(YA4->(YA4_DADOS)))=0
            YA4->(DbSklip())
            loop
         endif   
         aadd(a_aCab,alltrim(YA4->(YA4_PARAM)))
         YA4->(DbSkip())
      Enddo   
      for nx:=1 to  len(aPostPar)
         DbSelectArea("YA4")
         DbSetOrder(1)
         DbSeek( xFilial('YA4') + cCDTECHFIN + PadR("GET", TamSX3("YA4_METOD")[01])+alltrim(YA0->YA0_URL))
         c_aLIn:={}
         Do while (!(YA4->(eof()))) .and. xFilial('YA4') = YA4->(YA4_FILIAL) .and. YA4->(YA4_TECHFI) = cCDTECHFIN .and. alltrim(YA4->YA4_METOD) = "GET" .and. alltrim(YA4->YA4_FUNTEC) = alltrim(YA0->YA0_URL)
            if YA4->(YA4_ORIGEN)<> cORIGEN .or. len(alltrim(YA4->(YA4_DADOS)))=0
               YA4->(DbSklip())
               loop
            endif   
            if !('['$alltrim(YA4->(YA4_DADOS)))
               cConteudo:=alltrim(YA4->(YA4_DADOS))
            else
               ccCampo:='aPostPar['+alltrim(str(nx))+']'+alltrim(YA4->(YA4_DADOS))
               cConteudo:=&ccCampo
            endif
            aadd(c_aLIn,cConteudo)
            YA4->(DbSkip())
         Enddo   
         AADD(a_aLin,c_aLIn)
      Next nx
   endif   
elseif cTIPOT = "ALT"
   DbSelectArea("YA0")
   DbSetOrder(2)
   If DbSeek( xFilial('YA0') + cCDTECHFIN + cTIPOOP )
      cFunTec:=alltrim(YA0->YA0_FOLDER)
      a_aCab:={}
      a_aLin:={}
      //  Pega SomenteCabeçalho 
      DbSelectArea("YA4")
      DbSetOrder(1)
      DbSeek( xFilial('YA4') + cCDTECHFIN + PadR("PUT", TamSX3("YA4_METOD")[01])+alltrim(YA0->YA0_URL))
      Do while (!(YA4->(eof()))) .and. xFilial('YA4') = YA4->(YA4_FILIAL) .and. YA4->(YA4_TECHFI) = cCDTECHFIN .and. alltrim(YA4->YA4_METOD) = "GET" .and. alltrim(YA4->YA4_FUNTEC) =alltrim(YA0->YA0_URL)
         if YA4->(YA4_ORIGEN)<> cORIGEN  .or. len(alltrim(YA4->(YA4_DADOS)))=0
            YA4->(DbSklip())
            loop
         endif   
         aadd(a_aCab,alltrim(YA4->(YA4_PARAM)))
         YA4->(DbSkip())
      Enddo   
      for nx:=1 to  len(aPostPar)
         DbSelectArea("YA4")
         DbSetOrder(1)
         DbSeek( xFilial('YA4') + cCDTECHFIN + PadR("GET", TamSX3("YA4_METOD")[01])+alltrim(YA0->YA0_URL))
         c_aLIn:={}
         Do while (!(YA4->(eof()))) .and. xFilial('YA4') = YA4->(YA4_FILIAL) .and. YA4->(YA4_TECHFI) = cCDTECHFIN .and. alltrim(YA4->YA4_METOD) = "GET" .and. alltrim(YA4->YA4_FUNTEC) = alltrim(YA0->YA0_URL)
            if YA4->(YA4_ORIGEN)<> cORIGEN .or. len(alltrim(YA4->(YA4_DADOS)))=0
               YA4->(DbSklip())
               loop
            endif   
            if !('['$alltrim(YA4->(YA4_DADOS)))
               cConteudo:=alltrim(YA4->(YA4_DADOS))
            else
               ccCampo:='aPostPar['+alltrim(str(nx))+']'+alltrim(YA4->(YA4_DADOS))
               cConteudo:=&ccCampo
            endif
            aadd(c_aLIn,cConteudo)
            YA4->(DbSkip())
         Enddo   
         AADD(a_aLin,c_aLIn)
      Next nx
   endif   
   cRet := U_JSON( { cFunTec , a_aCab, a_aLin} )
endif
Return(cRet)

/*
'{"bank_billet":{"amount":12.34
 "expire_at": "2021-11-15"
 "description": "Prestação de Serviço"
 "customer_person_name": "Nome do Cliente"
 "customer_cnpj_cpf": "125.812.717-28"
 "customer_zipcode": "12312123"
 "customer_address": "Rua quinhentos"
 "customer_city_name": "Rio de Janeiro"
 "customer_state": "RJ"
 "customer_neighborhood": "bairro"}}' \


*/
Static Function ValidaNFS(aPostPar, cCidadeUF, cGrupo)
   Local aAlias  := GetArea()
   Local cErro   := ""
   If Len(aPostPar) <= 0
      cErro := "ERRO: Array vazio para Nota Fiscal de Serviço"
   EndIf
   If Empty(cErro)
      DbSelectArea("YA0")
      DbSetOrder(1)
      If !DbSeek( xFilial('YA0') + "NFS" )
         cErro := "ERRO: Não há registro para Nfs na tabela de conexões"
      Else
         cGrupo := YA0->YA0_GRUPO
      EndIf
   EndIf
   If Empty(cErro) .And. Empty(cCidadeUF := Upper(StrTran(AllTrim(FwNoAccent(SM0->M0_CIDENT)), " ", "") + AllTrim(SM0->M0_ESTENT)))
      cErro := "ERRO: Favor informar os campos 'Cidade Fiscal' e 'Estado Fiscal' no cadastro da filial"
   EndIf
   RestArea(aAlias)
Return cErro







//-------------------------------------------------------------------
/*/{Protheus.doc} Json
Converte o arquivo para JSON
 
@Param String com Nome da Tabela
@Param Array com o nome dos campos
@Param Array com os itens do Array
 
@Return String
@author David Moraes
@since 22/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
User function JSON(aGeraXML)
Local cJSON  := ""                   
Local cTable := aGeraXML[1]                    
Local aCab   := aGeraXML[2]  
Local aLin   := aGeraXML[3]  
Local C      := 0
Local L      := 0 
cJSON += '{"'+cTable+'": ' 
FOR L:= 1 TO LEN( aLin )
    cJSON += '{'
    for C:= 1 to Len( aCab ) 
        IF VALTYPE(aLin[L][C]) = "C"  
           cConteudo := '"'+aLin[L][C]+'" '
        ELSEIF VALTYPE(aLin[L][C]) = "N"
            cConteudo := ALLTRIM(STR(aLin[L][C]))
        ELSEIF VALTYPE(aLin[L][C]) = "D"
            cConteudo := '"'+DTOC(aLin[L][C])+'"'
        ELSEIF VALTYPE(aLin[L][C]) = "L"
            cConteudo := IF(aLin[L][C], '"true"' , '"false"') 
        ELSE
            cConteudo := '"'+aLin[L][C]+'"'
        ENDIF               
        cJSON += '"'+aCab[C]+'":' + cConteudo
        IF C < LEN(aCab)
           cJSON += ','
        ENDIF
    Next
    cJSON += '}'
    IF L < LEN(aLin)
       cJSON += ','
    ENDIF
Next
cJSON += '}'
Return cJSON


User function lfJsAr(cTXTJon)
  local oJson
  local ret
  Local aLfRet := {}
  oJson := JsonObject():new()
  ret := oJson:FromJson(cTXTJon)
  if ValType(ret) == "U"
  //  Alert("JsonObject populado com sucesso")
    aLfRet:=U_NewObjJS(oJson)
  else
//    Alert("Falha ao popular JsonObject. Erro: " + ret)
  endif
  Memowrit("C:\temp\retorno_LfJsAr.txt",varinfo("aLfRet",aLfRet))
  if valtype(oJson['id']) <> 'U'
     // Alert("no ITSJSON.PRW - função - LfJsAR - o id é "+ cValToChar(oJson['id']) )
   else
  //   Alert("no ITSJSON.PRW - função - LfJsAR - NAO ACHO o ID " )
  endif
  FreeObj(oJson)
  // Faz_crit(aLfRet)
Return(aLfRet)

//Static Function Faz_crit
//return 


User Function NewObjJS(_o_oJson)
  local i, j
  local names
  local lenJson
  local item
  Local aRrTrb := {}
  Local aRrTrb2 := {}
  lenJson := len(_o_oJson)
  if lenJson > 0
    for i := 1 to lenJson
      aRrTrb:=u_NewObjJS(_o_oJson[i])
    next
  else
    names := _o_oJson:GetNames()
    for i := 1 to len(names)
      item := _o_oJson[names[i]]
      if ValType(item) == "C" .or.  ValType(item) == "N"
        AADD(aRrTrb,{names[i],item})
      else
        if ValType(item) == "A"
          aRrTrb2:={}
          // Alert(names[i] + ' eh Array e tem ' + str(len(item)))
          if len(item) = 1 
              if ValType(item[1]) == "J"
//                   AADD(aRrTrb2,{names[i],u_NewObjJS(item[1] ) } )   // 00:13
                   aRrTrb2:=u_NewObjJS(item[1] ) 
              else
                   AADD(aRrTrb2,{names[i],item[1]})
              endif
          else
            for j := 1 to len(item)
              if ValType(item[j]) == "J"
                AADD(aRrTrb2,{names[i],u_NewObjJS(item[j] ) } ) 
              else
                AADD(aRrTrb2,{names[i],item[j]})
              endif
            next j
          endif
          if len(aRrTrb2) = 0
              AADD(aRrTrb,{names[i],''})
          else    
              // AADD(aRrTrb,aRrTrb2)  // 00:13
              AADD(aRrTrb,{names[i],aRrTrb2})
          endif
        elseif  ValType(item) == "J"
         AADD(aRrTrb,{names[i],u_NewObjJS(item)})
        endif
      endif
    next i
  endif
Return(aRrTrb)
