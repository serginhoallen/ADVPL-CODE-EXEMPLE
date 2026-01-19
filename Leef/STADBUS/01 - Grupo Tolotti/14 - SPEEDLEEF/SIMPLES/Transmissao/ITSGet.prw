//{IX} ================================================================================
//{IX} 000024 = User function ITSGet(aPostPar,nModelo,cCNPJ)
//{IX} 000059 = Static Function ITSGetCf(aPostPar, nModelo, cCNPJ)
//{IX} ================================================================================
#include "protheus.ch"
#INCLUDE 'RWMAKE.CH'
///* ITSPost - Integração Speed conexão modelo POST
//Realiza a comunicação com modelo POST
//
//Parâmetros
//cPostPar   *: Arquivo json com os dados do boleto.
//nModelo   *: Parâmetro que define o tipo de post que será realizado - 1[Cedente],2[Conta],3[Convenio],4[Boleto],5[Remessa]
//cCNPJ     : CNPJ para a conexão - Quando necessário
//*obrigatorio
//
//Retorno
//aRet[1]  : Id de integração com a tecnospeed para futuras consultas OU String iniciada com "ERRO"
//aRet[2]  : String inteira do retorno em formato json
//*/
///*
//Esta é a função principal da rotina, ela que controla quais os passos da transmissão cada modelo irá fazer
//*/
//U_ITSGET({'14zbzi9g_','Prn6YHcRp','nnVNSCYR0'},51,'23368068000123')
User function ITSGet(aPostPar,nModelo,cCNPJ)
   PRIVATE cHeadRet  := ""
   PRIVATE cPostRet  := ""
   PRIVATE cIdEntrega  := ""
   PRIVATE aRet   := {}
   PRIVATE lAbort   := .F.
   PRIVATE cPostPar  := ''        // Variável com o jSon eviado para a tecnospeed
   PRIVATE nTimeOut  := GetNewPar(Iif(nModelo == 54, "ITS_NFTIME", "ITS_TMOUT"), 120)  //Parâmetro de tempo de time-out de espera de resposta da tecnospeed
   PRIVATE oRestClient  AS object
   PRIVATE cDestino  := AllTrim(GetNewPar("ITS_FDLOGS", "C:\TOTVS\PDF\")) //Parâmetro de DESTINO dos logs e dos parâmetros
   Default cCNPJ  := ''
   // Caso o modelo, controla quais os passos serão realizados em cada requisição do "nível protheus"
   do CASE
      CASE nModelo == 51//TituloNumeroDocumento // Apenas simples
         aRet:= ITSGetCf(aPostPar,51,cCNPJ)
      CASE nModelo == 52//TituloNossoNumero  // Apenas simples
         aRet:= ITSGetCf(aPostPar,52,cCNPJ)
      CASE nModelo == 53//IdIntegracao   // Simples e Multiplo
         aRet:= ITSGetCf(aPostPar,53,cCNPJ)
      CASE nModelo == 54 //Consulta NF de Serviço
         aRet:= ITSGetCf(aPostPar,54,cCNPJ)
      CASE nModelo == 55 // Impressao RPS
         aRet:= ITSGetCf(aPostPar,55,cCNPJ)
      CASE nModelo == 56
         aRet:= ITSGetCf(aPostPar,56,cCNPJ)
      OtherWise
         lAbort := .T.
         MsgBox("Modelo não encontrado.", "SPeed Leef", "ALERT")
         aadd(aRet, {'ERRO:', 'ERRO: Modelo não encontrado.', ''})
         return aRet
   EndCase
Return aRet
///*
//Função que realiza conexão
//*/
Static Function ITSGetCf(aPostPar, nModelo, cCNPJ)
   Local aRet  := {}
   Local cPesq  := ''
   Local cUrl   := ''
   Local cCDTECHFIN :=   SuperGetMV("SL_TECHFI", .F., "000001")  // 000001 - Boleto Simples   
   Local cCDTECHNFS :=   SuperGetMV("SL_TECNFS", .F., "000002")  // 000002 - TechnoSpeed
   Local lEhNFs    := (nModelo == 54 .Or. nModelo == 55 .Or. nModelo == 56)
   aUrl:= U_GetURL(nModelo) //Monta URL PASTA E CONEXÃO
   cUrl := ''
   AEval( aUrl, { | x | cUrl += x } )
   If Empty(cUrl)
      MsgBox("Não foi encontrada uma URL de Conexão cadastrada. Favor entrar em contato com Leef Tecnologia!", "SPeed Leef", "ALERT")
      aadd(aRet, {'ERRO:', 'ERRO: URL de Conexão', ''})
      Return aRet
   EndIf
   cPesq := U_GetPesqG(aPostPar, nModelo) //Monta a query string da URL - ** ESTA NO ITSJSON.PRW
   If (Alltrim(Substr(cPesq, 1, 5))) $ ('ERRO:')
      aadd(aRet, {"ERRO:", cPesq, ""})
      Return aRet
   EndIf
   cURL       := Alltrim(cUrl) + Alltrim(cPesq)
   aHeaderStr := U_MontaCon(cCNPJ, nModelo) //Monta aHeader da conexão ** ESTA NO ITSGEN.PRW
   If Len(aHeaderStr) == 0
      MsgBox("Não foi possível criar Header para consulta. Favor entrar em contato com Leef Tecnologia!", "SPeed Leef", "ALERT")
      aadd(aRet, {'ERRO:', 'ERRO: Criação Header', ''})
      Return aRet
   EndIf
   cPostRet := HttpGet(cURL, "", nTimeOut, aHeaderStr, @cHeadRet)
   if !Empty(cHeadRet)
      memowrit("C:\temp\cHeadRet_ITSGET"+FWTimeStamp()+".txt",cHeadRet)
   endif
   If !Empty(cPostRet)
      If !lEhNFs
         aRet := U_JsonToA(DecodeUtf8(cPostRet), nModelo)
      Else
         // acPostRet:=U_lfJsAr(cPostRet)
         if nModelo<50
            aRet := U_CritBS(cPostRet,cCDTECHFIN,cHeadRet,'GET')
         else
            cPostRet := DecodeUtf8(cPostRet)
            If AT(",", cPostRet) > 0
               aadd(aRet, StrTokArr(cPostRet, ","))
            Else
               aRet := cPostRet
            EndIf
         endif
      EndIf
   Else
      If !(isblind())
         MsgBox("Falha na conexão com Web Service. Favor entrar em contato com Leef Tecnologia!", "SPeed Leef", "ALERT")
      EndIf
      If !lEhNFs
         Aadd(aRet, {"ERRO:", "ERRO: Sem Resposta do Servidor Web Service", ""})
      Else
         Aadd(aRet, {"", "", ""})
      EndIf
   Endif
Return aRet
