//{IX} ================================================================================
//{IX} 000029 = User function ITSPost(aPostPar,nModelo,cCNPJ)
//{IX} 000151 = Static Function ITSPostCf(aPostPar,nModelo,cCNPJ)
//{IX} ================================================================================
#include "protheus.ch"
#INCLUDE 'RWMAKE.CH'
#Include "aarray.ch"
#Include "json.ch"
#Define  CRLF Chr(13)+Chr(10)
///* ITSPost - Integração Speed conexão modelo POST
//Realiza a comunicação com modelo POST
//Esta é a função principal da rotina, ela que controla quais os passos da transmissão cada modelo irá fazer
//
//Parâmetros
//cPostPar *: Arquivo json com os dados do boleto.
//nModelo  *: Parâmetro que define o tipo de post que será realizado
//cCNPJ   : CNPJ para a conexão - Quando necessário
//*obrigatorio
//
//Retorno
//aRet[1]  : Id de integração com a tecnospeed para futuras consultas OU String iniciada com "ERRO"
//aRet[2]  : String inteira do retorno em formato json
//
//Modelos cadastrados até o momento :
//4[Inclusão Boleto]
//5[Inclusão Remessa]
//6[Controle geral na impressão]
//4[Inclusão Boleto com consulta]
////U_ITSPOST({'xFu4vrdlb'},6,'23368068000123')

/*
   'S1'    'SALVO'           
   'S2'    'FALHA'           
   'S3'    'EMITIDO'         
   'S4'    'REJEITADO'       
   'S5'    'REGISTRADO'      
   'S6'    'LIQUIDADO'       
   'S7'    'BAIXADO'         
   'S8'    'PENDENTE'        
   'S9'    'REMESSA'         
   'S10'   'CANCELADO'       
*/

//*/
User function ITSPost(aPostPar,nModelo,cCNPJ)
   Local n1     := 0
   Local aRet    := {}
   Local aTemp    := {}
   Local aConsulta   := {}
   Local nX    := 0
   Local lLigaAlrt     := .T.
   PRIVATE cHeadRet  := ""
   PRIVATE cPostRet  := ""
   PRIVATE lAbort   := .F.
   PRIVATE cPostPar  := ''        //Variável com o jSon eviado para a tecnospeed
   PRIVATE nTimeOut  := GetNewPar(Iif(nModelo == 10, "ITS_NFTIME", "ITS_TMOUT"), 120)  //Parâmetro de tempo de time-out de espera de resposta da tecnospeed
   PRIVATE oRestClient  AS object
   PRIVATE cDestino  := AllTrim(GetNewPar("ITS_FDLOGS", "C:\TOTVS\PDF\")) //Parâmetro de DESTINO dos logs e dos parâmetros
   Default cCNPJ   := ''
   // Caso o modelo, controla quais os passos serão realizados em cada requisição do "nível protheus"
   do CASE
      CASE nModelo == 1 // CEDENTE
         //aRet:= ITSPostCf(aPostPar,nModelo,cCNPJ)
      CASE nModelo == 2 // CONTA
         //aRet:= ITSPostCf(aPostPar,nModelo,cCNPJ)
      CASE nModelo == 3 // CONVENIO
         //aRet:= ITSPostCf(aPostPar,nModelo,cCNPJ)
      CASE nModelo == 4 
      //  .or. nModelo ==6 //Inclui Boleto
         aRet:= ITSPostCf(aPostPar,nModelo,cCNPJ)
      CASE nModelo == 5  //Inclui remessa
         aRet:= ITSPostCf(aPostPar,5,cCNPJ)
/*    Case nModelo == 6 // Inclusão / Impressão do boleto
         If ValType(aPostPar) != 'A' .Or. Len(aPostPar) <= 0
            aadd(aRet, {'ERRO:', 'Informações incorretas para boleto.', ''})
            Return aRet
         EndIf
         if lLigaAlrt
            // Alert("Vai ir no ITSGET ")
         endif
         aRet:= ITSPostCf(aPostPar,6,cCNPJ) */
      CASE nModelo == 7 //Inclui Boleto COM consulta em sequencia
         aRet:= ITSPostCf(aPostPar,4,cCNPJ)
         aPostPar := {}
         For nX := 1 to len(aRet)
            If !("ERRO:" $ aRet[nX,1]) .And. !("ERRO:" $ aRet[nX,2])
               If (aRet[nX,4])
                  aadd(aPostPar,aRet[nX,2])
               EndIf
            EndIf
         Next nX
         If len(aPostPar)>0
            aPostPar:=U_ITSGet(aPostPar,51,cCNPJ)
         EndIf
      CASE nModelo == 8 //Realiza o 'cancelamento' do boleto, informa ao banco que já foi realizada a 'baixa'
         aRet:= ITSPostCf(aPostPar,8,cCNPJ)
      CASE nModelo == 9 //Realiza a 'deleção' do boleto, Deleta registro da tecnospeed
         aRet:= ITSPostCf(aPostPar,9, cCNPJ)
      CASE nModelo == 10
         aRet:= ITSPostCf(aPostPar,10,cCNPJ)
      CASE nModelo == 11
         aRet:= ITSPostCf(aPostPar,11,cCNPJ)
      CASE nModelo == 12
         aRet:= ITSPostCf(aPostPar,12,cCNPJ)
      OtherWise
         lAbort := .T.
         aadd(aRet, {'ERRO:','ERRO: Modelo não encontrado.', ''})
         return aRet
   EndCase
Return aRet



///*Função DA COMUNICACAO*/
Static Function ITSPostCf(aPostPar,nModelo,cCNPJ)
   Local aRet      := {}
   // Local acPostRet := {}
   Local cCDTECHFIN :=   SuperGetMV("SL_TECHFI", .F., "000001")  // 000001 - Bleto Simples   
   Local cReqS :=''
   Local lEhNFs    := (nModelo == 10 .Or. nModelo == 11 .Or. nModelo == 12)

   if !(nModelo=6 .or. nModelo=8 .or. nModelo=9)
      cPostPar := U_EstruArq(aPostPar,nModelo)
   else    
   endif
   If AT("ERRO:", cPostPar) > 0
      aadd(aRet, {'ERRO:', cPostPar, ''})
      Return aRet
   EndIf
   aUrl:= U_GetURL(nModelo) //Monta URL PASTA E CONEXÃO
   cUrl := ''
   AEval( aUrl, { | x | cUrl += x } )
   if Empty(cUrl)
      MsgBox("Não foi encontrada uma URL de Conexão cadastrada. Favor entrar em contato com Leef Tecnologia!", "SPeed Leef", "ALERT")
      aadd(aRet, {'ERRO:', 'ERRO: URL de Conexão', ''})
      Return aRet
   EndIf
   aHeaderStr := U_MontaCon(cCNPJ, nModelo)
   If Len(aHeaderStr) == 0
      MsgBox("Não foi possível criar Header para inclusão. Favor entrar em contato com Leef Tecnologia!", "SPeed Leef", "ALERT")
      aadd(aRet, {'ERRO:', 'ERRO: Criação Header', ''})
      Return aRet
   EndIf
   cTXTHEAD:=''
   for ll:=1 to len(aHeaderStr)
       cTXTHEAD+=aHeaderStr[ll] + iif(ll=Len(aHeaderStr),'',CRLF) 
   next
   Memowrit("C:\temp\envioNFS.txt", cTXTHEAD + CRLF + cPostPar )
   if nModelo = 6 
      cURL:=alltrim(cURL)+alltrim(aPostPar[1])
      Memowrit("C:\temp\Consulta_ID_.txt",cURL+ CRLF + varinfo("aHeaderStr",aHeaderStr) + CRLF + cPostPar )
      cPostRet := HttpSGet(cURL, "",'','','', nTimeOut, aHeaderStr, @cHeadRet)
      cReqS:="GET"
   elseif (nModelo = 8 .or.  nModelo = 9)
      cURL:=alltrim(strtran( cURL,'%ID%',alltrim(aPostPar[1])))
      Memowrit("C:\temp\Cancela _ID_.txt",cURL+ CRLF + varinfo("aHeaderStr",aHeaderStr) + CRLF + cPostPar )
      // cPostRet:=U_RESTPUT(aUrl,aHeaderStr,@cHeadRet)
      cPostRet := HTTPQuote(cURL, "PUT",,'',120,aHeaderStr,@cHeadRet)
¬      Memowrit("C:\temp\retorno_cancela_id.txt",cPostRet)
      //cPostRet := HttpSGet(cURL, "",'','','', nTimeOut, aHeaderStr, @cHeadRet)
      cReqS:="PUT"
   else
      cPostRet := HttpPost(cURL,"",cPostPar,nTimeOut,aHeaderStr,@cHeadRet)
      cReqS:='POST'
   endif
   Memowrit("C:\temp\retorno_Cru.txt",cPostRet)
//   acPostRet:=U_lfJsAr(cPostRet)
   if !Empty(cHeadRet)
      memowrit("C:\temp\cHeadRet_ITSPOST"+FWTimeStamp()+".txt",cHeadRet)
   endif   
   If !Empty(cPostRet)
    If lEhNFs
         aadd(aRet, StrTokArr(DecodeUtf8(cPostRet), ","))
      Else
    //   aRet := U_JsonToA(DecodeUtf8(cPostRet), nModelo)
         aRet := U_CritBS(cPostRet,cCDTECHFIN,cHeadRet,cReqS)
      EndIf
   else
      taRet:=U_ChKHead(cHeadRet,cCDTECHFIN,cReqS)  // Função está no SPEEDFUN
      // aRetHead,{aCdRtHead[nx,4],aCdRtHead[nx,1]+' '+aCdRtHead[nx,2],aCdRtHead[nx,3]})
      // aadd(aCdRtHead,{'204','OK','A chamada foi bem sucedida.',.T.})
      if taRet[1,1]
         if cReqS="PUT"  .and. taRet[1,2]='204' .and. (nModelo = 8 .or.  nModelo = 9)
            cID:=  alltrim(aPostPar[1])
            aYA1OK:=U_SpeedID(cID)  // Função está no SPEEDFUN
            if !(aYA1OK[1])
               Aadd(aRet, {"SUCESSO:",'Canacelamento Enviado com sucesso', ''})
            else
               Aadd(aRet, {aYA1OK[3],"Cancelamento Enviado com sucesso: "+cID+', mas não atualizou a SE1','S10'})
            endif
         else
            Aadd(aRet, {"ERRO:",taRet[1,2]+' '+taRet[1,4], ""})
         endif
      else   
         If !(isblind())
            MsgBox("Falha na conexão com Web Service. Favor entrar em contato com Leef Tecnologia!", "SPeed Leef", "ALERT")
         EndIf
         Aadd(aRet, {"ERRO:", "ERRO: Sem Resposta do Servidor Web Service", ""})
      endif
   endif

/*   If !Empty(cPostRet)
      aRet := U_JsonToA(DecodeUtf8(cPostRet), nModelo)   // No fonte ITSGEN 
      Memowrit("C:\temp\retorno_aret_varinfo.txt",varinfo("aRet",aret) )
   Else
      If !(isblind())
         MsgBox("Falha na conexão com Web Service. Favor entrar em contato com Leef Tecnologia!", "SPeed Leef", "ALERT")
      EndIf
      Aadd(aRet, {"ERRO:", "ERRO: Sem Resposta do Servidor Web Service", ""})
   EndIf
 */  
Return aRet



static Function Arr2Tex(acPostRet,cEspaco)
Local x 
Local ctMemo := ''
local _aatt
   For x:=1 to len(acPostRet)
       _aatt:= acPostRet[x]
       if len(_aatt)>1
          if valtype(_aatt[2]) == 'A'
             ctMemo += cEspaco + Arr2Tex(_aatt[2],'  '+cEspaco) +  CRLF
          else
             ctMemo += cEspaco + _aatt[1] + '=' + cValtochar(_aatt[2]) + CRLF
         endif
       endif
   Next x 
Return(ctMemo)
