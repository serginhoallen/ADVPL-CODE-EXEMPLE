/*
  - Exclusão de OP: se excluir a OP terá que excluir os apontamentos. E a tabela ZH6, como excluir?
  - Apontamentos parciais vindo do Syneco: como apontar na ZH6? cada apontamento vai gerar a ZH6 conforme estiver vindo?
  - SH6, precisa carregar mais alguns campos diferente do que foi mapeado?? tipo, % rateio, etc. etc.
  - OP's de retrabalho
  - Lista dos operadores
  - ZH6_TIPO
*/

/*
 *******************************************************************************
 Fonte       : WSRESTSH6.PRW
 Tipo        : WebService
 Criado por  : william.campana 
 Criado em   : 02/12/2024
 Descrição   : WebService para movimentação de produção na rotina MATA681
 *******************************************************************************
*/

#include "totvs.ch"
#include "restFul.ch"
#include "topConn.ch"
#include "tbiConn.ch"

#define __INSERT  3
#define __PROGRAM "WSRESTSH6"


/*/{Protheus.doc} WSRESTSH6
Declaração da classe REST 
@type function
@version  1.0
@author william.campana
@since 02/12/2024
/*/
WSRESTFUL WSRESTSH6 DESCRIPTION "Serviço REST para inclusão de movimentação de produção (tabela SH6)"

   WSMETHOD POST DESCRIPTION "Inserir Movimentação de Produção tabela SH6" WSSYNTAX "/insertSH6" PATH "insertSH6" PRODUCES APPLICATION_JSON

ENDWSRESTFUL


/*/{Protheus.doc} WSRESTSH6
Declaração do método POST da WebService
@type function
@version  1.0
@author william.campana
@since 02/12/2024
/*/
WSMETHOD POST WSRECEIVE WSREST WSRESTSH6
   local   lReturn        as logical
   local   aArea          as array

   private _cJSon         as character
   private _oJSon         as object
   private lMsErroAuto    as logical
   private lAutoErrNoFile as logical   

   lReturn   := .t.
   aArea     := fwGetArea()

   init(self)

   ::setContentType("application/json")

   lReturn := doProccess(self)

   fwRestArea(aArea)
return (lReturn)


/*/{Protheus.doc} init
Função de inicialização das variáveis e objetos privates
@type function
@version  1.0
@author william.campana
@since 02/12/2024
@param oSelf, object, instancia da classe em uso
/*/
static function init(oSelf as object)
   _cJSon         := oSelf:getContent()
   _oJSon         := jSonObject():new()

   lMsErroAuto    := .f.
   lAutoErrNoFile := .t.
return


/*/{Protheus.doc} doProccess
Processamento da rotina de importação dos movimentos de producao
@type function
@version  1.0
@author william.campana
@since 02/12/2024
@param oSelf, object, instancia da classe em uso
/*/
static function doProccess(oSelf as object)
   local aLog       as array
   local aNewSH6    as array
   local aZH6Mat    as array
   local cMessage   as character
   local cJSonResp  as character
   local nSH6Recno  as numeric
   local nX         as numeric

   lReturn   := .t.
   aLog      := {}
   aNewSH6   := {}
   aZH6Mat   := {}
   cMessage  := ""
   cJSonResp := ""
   nX        := 0
   nSH6Recno := 0

   // transforma o texto recebido em objeto JSon
   if (parseError(@cMessage))
      aLog := getLogParse(cMessage)
   else
      // loop no objeto JSon carregado
      for nX := 1 to len(_oJSon["data"])
         aNewSH6    := {}
         cMessage   := ""
         aZH6Mat    := getArrOper(nX)

         // validação da existência da Ordem de Producao na tabela SC2
         if (!existSC2(nX, @cMessage))
            registerLog(nX, cMessage, "E", @aLog)
            loop
         endIf

         // realiza a construção do array de inclusão para tabela SRA
         buildArrSH6(nX, @aNewSH6)
         
         // executa inclusão na tabela SH6
         if (execAutoSH6(aNewSH6, @cMessage, @nSH6Recno))
            insertZH6(nX, nSH6Recno, aZH6Mat)  
            registerLog(nX, cMessage, "S", @aLog)
         else
            registerLog(nX, cMessage, "E", @aLog)
         endIf
      next nX
   endIf

   cJSonResp := getJSonResp(aLog)

   sendResponse(oSelf, cJSonResp)
   saveLog(aLog)
   sendMail(aLog)

   freeObj(_oJSon)
return (lReturn)


/*/{Protheus.doc} parseError
Efetuar o parser do JSON que está na string e retorna se ocorreu algum erro
@type function
@version 1.0 
@author william.campana
@since 02/12/2024
@param cMessage, character, parâmetro de retorno do erro ocorrido
@return logical, .t., .f.
/*/
static function parseError(cMessage as character)
   local lReturn as logical
   local cError  as character

   lReturn := .f.
   cError  := _oJSon:fromJSon(_cJSon)

   if (!empty(cError))
      cError   := iif(empty(_cJSon), "Body NÃO Informado.", cError)
      cMessage := "Parser JSon Error.
      lReturn  := .t.
   endIf
return (lReturn)


/*/{Protheus.doc} getLogParse
Recuperar o log de erros ocorridos no momento de transformar o texto recebido em objeto JSon
@type function
@version  1.0
@author william.campana
@since 08/12/2024
@param cMessage, character, mensagem de erro
@return array, array contendo os id's recebidos e o erro
/*/
static function getLogParse(cMessage as character)
   local aReturn   as array
   local aData     as array
   local cJSonAux  as character
   local cOP       as character
   local nSSPExpId as numeric
   local nX        as numeric

   nSSPExpId := 0
   cOP       := ""
   cJSonAux  := strTran(_cJSon, '"', "")
   cJSonAux  := allTrim(substr(cJSonAux, at("data:", cJSonAux,), len(cJSonAux)))
   cJSonAux  := allTrim(substr(cJSonAux, at("[", cJSonAux,) + 1, len(cJSonAux)))
   cJSonAux  := strTran(cJSonAux, "{", "")
   cJSonAux  := strTran(cJSonAux, "}", "")
   cJSonAux  := strTran(cJSonAux, "]", "")
   aReturn   := {}
   aData     := strTokArr2(cJSonAux, ",")

   for nX := 1 to len(aData)
      if ("sspExportProdId:" $ aData[nX])
         nSSPExpId := val(allTrim(subStr(aData[nX], at(":", aData[nX]) + 1, len(aData[nX]))))
      endIf

      if ("op:" $ aData[nX])
         cOP := allTrim(subStr(aData[nX], at(":", aData[nX]) + 1, len(aData[nX])))
      endIf

      if ((nSSPExpId > 0) .and. (!empty(cOP)))
         registerLog(@aReturn, cMessage, "E")

         nSSPExpId := 0
         cOp       := ""
      endIf
   next nX
return (aReturn)


/*/{Protheus.doc} registerLog
Registrar o log de erros e sucessos 
@type function
@version  1.0
@author william.campana
@since 11/12/2024
@param nPos, numeric, indice do array de leitura do json
@param cMessage, character, mensagem de erro/sucesso
@param cStatus, character, status E=Erro  S=Sucesso
@param aLog, array, array de retorno log
/*/
static function registerLog(nPos as numeric, cMessage as character, cStatus as character, aLog as array)
   default aLog := {}

   aadd(aLog, {cStatus, _oJSon["data"][nPos]:getJSonObject("op"), ;
                        _oJSon["data"][nPos]:getJSonObject("sspExportProdId"), ;
                        cMessage, _oJSon["data"][nPos]:toJSon()})
return


/*/{Protheus.doc} getArrOper
Recuperar a lista de operadores do jSon
@type function
@version  1.0
@author william.campana
@since 16/12/2024
@param nPos, numeric, indice do array de leitura do json
@return array, array contendo os operadores
/*/
static function getArrOper(nPos as numeric)
   local aReturn     as array
   local aOperadores as array
   local nX          as numeric

   aReturn := {}

   if (_oJSon["data"][nPos]:hasProperty("operadores"))
      aOperadores := _oJSon["data"][nPos]:getJSonObject("operadores")

      for nX := 1 to len(aOperadores)
         aadd(aReturn, strZero(val(aOperadores[nX]["codigo"]), 6))
      next nX
   else
      aadd(aReturn, strZero(val(_oJSon["data"][nPos]:getJSonObject("operador")), 6))
   endIf
return (aReturn)



/*/{Protheus.doc} execAutoSH6
Executar gravação da movimentacao producao
@type function
@version 1.0 
@author william.campana
@since 07/12/2024
@param aData, array, array com dados para inclusão via execAuto
@param cMessage, character, retorno da mensagem de log
@param nSH6Recno, numeric, retorno do recno inserido
@return logical, .t., .f.
/*/
static function execAutoSH6(aData as array, cMessage as character, nSH6Recno as numeric)
   local lReturn as logical

   default nSH6Recno := 0

   lReturn           := .t.
   cMessage          := ""
   lMsErroAuto       := .f.
   lAutoErrNoFile    := .t.

   begin transaction
      msExecAuto({|x| mata681(x)}, aData, __INSERT)

      if (lMsErroAuto)
         lReturn := .f.

         aEval(getAutoGRLog(), {|x| cMessage += x + CRLF})
         disarmTransaction()
      else
         nSH6Recno := SH6->(recno())
         cMessage  := "Movimento de Produção INCLUIDO com Sucesso."
      endIf
   end transaction
return (lReturn)



/*/{Protheus.doc} insertZH6
Inserir registro tabela customizada SH6
@type function
@version  1.0
@author william.campana
@since 11/12/2024
@param nPos, numeric, indice do array de leitura do json
@param nSH6Recno, numeric, numero do recno posicionado da SH6
@param aZH6Mat, array, arry de codigo dos operadores
/*/
static function insertZH6(nPos as numeric, nSH6Recno as numeric, aZH6Mat as array)
   local nX     as numeric
   local lSH6OK as logical
   local cH6HoraFin as character

   nX     := 0
   lSH6OK := .t.
   cH6HoraFin    := getHoraFin(nPos)

   dbSelectArea("SH6")
   SH6->(dbGoTo(nSH6Recno))
   lSH6OK := (allTrim(SH6->H6_OP)      == allTrim(_oJSon["data"][nPos]:getJSonObject("op"))      .and. ;
              allTrim(SH6->H6_OPERAC)  == allTrim(_oJSon["data"][nPos]:getJSonObject("oper"))    .and. ;
              allTrim(SH6->H6_PRODUTO) == allTrim(_oJSon["data"][nPos]:getJSonObject("codPeca")) .and. ;
              allTrim(SH6->H6_RECURSO) == allTrim(_oJSon["data"][nPos]:getJSonObject("maq"))     .and. ;
              SH6->H6_DATAINI          == cToD(_oJSon["data"][nPos]:getJSonObject("dataIni"))    .and. ;
              SH6->H6_DATAFIN          == cToD(_oJSon["data"][nPos]:getJSonObject("dataFim"))    .and. ;
              SH6->H6_HORAINI          == left(_oJSon["data"][nPos]:getJSonObject("horaIni"), 5) .and. ;
              SH6->H6_HORAFIN          == left(cH6HoraFin, 5))
       
   if (!lSH6OK)
      nSH6Recno := getSHRecno(nPos)
      
      SH6->(dbGoTo(nSH6Recno))      
   endIf

   dbSelectArea("ZH6")

   for nX := 1 to len(aZH6Mat)   
      ZH6->(recLock("ZH6", .t.))
         ZH6->ZH6_FILIAL := fwXFilial("ZH6")
         ZH6->ZH6_OP     := SH6->H6_OP
         ZH6->ZH6_OPERAC := SH6->H6_OPERAC
         ZH6->ZH6_MAT    := aZH6Mat[nX]
         ZH6->ZH6_PERCEN := (1 / len(aZH6Mat))
         ZH6->ZH6_RECURS := SH6->H6_RECURSO
         ZH6->ZH6_TIPO   := "A"
         ZH6->ZH6_IDENT  := SH6->H6_IDENT
      ZH6->(msUnLock())
   next nX
return


/*/{Protheus.doc} getSHRecno
Recuperar o recno do registro da tabela SH6
@type function
@version  1.0
@author william.campana
@since 12/12/2024
@param nPos, numeric, indice do array de leitura do json
@return numeric, recno do registro da tabela SH6
/*/
static function getSHRecno(nPos as numeric)
   local nReturn as numeric
   local cAlias  as character
   local cH6HoraFin as character

   cAlias := getNextAlias()
   cH6HoraFin := getHoraFin(nPos)

   beginSQL alias cAlias
      SELECT R_E_C_N_O_ as SH6_RECNO
      FROM   %table:SH6%
      WHERE  1                 = 1
      AND    RTRIM(H6_OP)      = %exp:allTrim(_oJSon["data"][nPos]:getJSonObject("op"))%
      AND    RTRIM(H6_OPERAC)  = %exp:allTrim(_oJSon["data"][nPos]:getJSonObject("oper"))%
      AND    RTRIM(H6_PRODUTO) = %exp:allTrim(_oJSon["data"][nPos]:getJSonObject("codPeca"))%
      AND    RTRIM(H6_RECURSO) = %exp:allTrim(_oJSon["data"][nPos]:getJSonObject("maq"))%
      AND    H6_DATAINI        = %exp:cToD(_oJSon["data"][nPos]:getJSonObject("dataIni"))%
      AND    H6_DATAFIN        = %exp:cToD(_oJSon["data"][nPos]:getJSonObject("dataFim"))%
      AND    H6_HORAINI        = %exp:left(_oJSon["data"][nPos]:getJSonObject("horaIni"), 5)%
      AND    H6_HORAFIN        = %exp:left(cH6HoraFin, 5)%
   endSQL

   dbSelectArea(cAlias)
   (cAlias)->(dbGoTop())
   
   nReturn := iif(!(cAlias)->(eof()), (cAlias)->(SH6_RECNO), 0)

   (cAlias)->(dbCloseArea())
return (nReturn)


/*/{Protheus.doc} getJSonResp
Recuperar string JSon de retorno para Syneco com base nos dados do log
@type function
@version  1.0
@author william.campana
@since 09/12/2024
@param aLog, array, array contendo dados do log
@return character, string do json formatado
/*/
static function getJSonResp(aLog as array)
   local cReturn    as character
   local nX         as numeric
   local aJSon      as array
   local oJSon      as object
   local oJSonResp  as object

   cReturn   := ""
   nX        := 0
   aJSon     := {}
   oJSon     := nil
   oJSonResp := nil

   for nX := 1 to len(aLog)
      oJSon             := jSonObject():new()

      oJSon["id"]       := aLog[nX][3]
      oJSon["validate"] := iif(aLog[nX][1] == "E", 0, 1)
      oJSon["message"]  := subStr(allTrim(aLog[nX][4]), 1, 200)

      aadd(aJSon, oJSon)
   next nX

   if (!empty(aJSon))
      oJSonResp     := jSonObject():new()
      oJSonResp[""] := aJSon

      cReturn       := oJSonResp:toJSon()
      cReturn       := substr(cReturn, at("[", cReturn), len(cReturn))
      cReturn       := substr(cReturn, 1,                at("]", cReturn))
      cReturn       := fwNoAccent(cReturn)
   endIf

   freeObj(oJSonResp)
   freeObj(oJSon)
return (cReturn)


/*/{Protheus.doc} sendResponse
Realiza o retorno das processo executado
@type function
@version  1.0
@author william.campana
@since 09/12/2024
@param oSelf, object, instancia da classe em uso
@param cJSon, character, json de retorno para Syneco
/*/
static function sendResponse(oSelf as object, cJSon as character)
   oSelf:setResponse(cJSon)
return


/*/{Protheus.doc} saveLog
Salvar o log da integração
@type function
@version  1.0
@author william.campana
@since 09/12/2024
@param aLog, array, array contendo o log da integração
/*/
static function saveLog(aLog as array)
   local oJSonLog  as object
   local nX        as numeric
  
   for nX := 1 to len(aLog)
      oJSonLog                := jSonObject():new()
      oJSonLog["company"]     := fwXFilial("ZZ1")
      oJSonLog["id"]          := ""
      oJSonLog["numOP"]       := aLog[nX][2]
      oJSonLog["dateLog"]     := date()
      oJSonLog["program"]     := __PROGRAM
      oJSonLog["description"] := iif(aLog[nX][1] == "E", "Erro ", "Sucesso ") + "no Recebimento da Ordem Produção"
      oJSonLog["message"]     := aLog[nX][4]
      oJSonLog["json"]        := aLog[nX][5]
      oJSonLog["status"]      := aLog[nX][1]
      oJSonLog["type"]        := "R"

      U_EPCP0002(oJSonLog)

      freeObj(oJSonLog)
   next nX
return


/*/{Protheus.doc} existSC2
Validar se existe numero da ordem de producao
@type function
@version  1.0
@author william.campana
@since 07/12/2024
@param nPos, numeric, indice do array de leitura do json
@param cMessage, character, retorno da mensagem de log
@return logical, .t., .f.
/*/
static function existSC2(nPos as numeric, cMessage as character)
   local lReturn as logical

   lReturn := .t.

   dbSelectArea("SC2")
   SC2->(dbSetOrder(1))
   if (!SC2->(msSeek(fwXFilial("SC2") + _oJSon["data"][nPos]:getJSonObject("op"))))
      lReturn := .f.
      cMessage := "Ordem de Produção NÃO Encontrada."
   endIf
return (lReturn)


/*/{Protheus.doc} buildArrSH6
Construir array de inclusão com dados do movimento produção
@type function
@version  1.0
@author william.campana
@since 07/12/2024
@param nPos, numeric, indice do array de leitura do json
@param aData, array, retorno do array de dados
/*/
static function buildArrSH6(nPos as numeric, aData as array)
   local aDataSC2   as array
   local aFieldSC2  as array
   local cKeySC2    as character
   local cH6HoraFin as character
   local cH6Operado as character
   local nIndex     as numeric

   default aData := {}

   nIndex        := 1
   cH6HoraFin    := getHoraFin(nPos)
   cH6Operado    := getOperado(nPos)
   cKeySC2       := fwXFilial("SC2") + _oJSon["data"][nPos]:getJSonObject("op")
   aFieldSC2     := {"C2_LOCAL", "C2_TIPOOP"}
   aDataSC2      := getAdvFVal("SC2", aFieldSC2, cKeySC2, nIndex, {"", ""})

   aadd(aData, {"H6_FILIAL",  fwXFilial("SH6"),                                           nil})
   aadd(aData, {"H6_OP",      _oJSon["data"][nPos]:getJSonObject("op"),                   nil})
   aadd(aData, {"H6_OPERAC",  _oJSon["data"][nPos]:getJSonObject("oper"),                 nil})
   aadd(aData, {"H6_PRODUTO", _oJSon["data"][nPos]:getJSonObject("codPeca"),              nil})
   aadd(aData, {"H6_RECURSO", _oJSon["data"][nPos]:getJSonObject("maq"),                  nil})
   //aadd(aData, {"H6_CCUSTO",  _oJSon["data"][nPos]:getJSonObject("centroCusto"), nil})
   aadd(aData, {"H6_OPERADO", cH6Operado,                                                 nil})  
   aadd(aData, {"H6_LOCAL",   aDataSC2[1],                                                nil})
   aadd(aData, {"H6_DTAPONT", dDataBase,                                                  nil})
   aadd(aData, {"H6_RATEIO",  100,                                                        nil})
   aadd(aData, {"H6_RETRABA", iif(aDataSC2[2] == "T", "S", "N"),                          nil})
   aadd(aData, {"H6_DATAINI", cToD(_oJSon["data"][nPos]:getJSonObject("dataIni")),        nil})
   aadd(aData, {"H6_HORAINI", left(_oJSon["data"][nPos]:getJSonObject("horaIni"), 5),     nil})
   aadd(aData, {"H6_DATAFIN", cToD(_oJSon["data"][nPos]:getJSonObject("dataFim")),        nil})
   aadd(aData, {"H6_HORAFIN", cH6HoraFin,                                                 nil})
   //aadd(aData, {"H6_TEMPO",   _oJSon["data"][nPos]:getJSonObject("tmLiqProd"),   nil})
   aadd(aData, {"H6_QTDPROD", _oJSon["data"][nPos]:getJSonObject("quant"),                nil})
   aadd(aData, {"H6_QTDPERD", _oJSon["data"][nPos]:getJSonObject("rej"),                  nil})


   // aadd(aData, {"H6_HREINI",  "", nil})
   // aadd(aData, {"H6_HREFIM",  "", nil})
   // aadd(aData, {"H6_DIFREAL", "", nil})
   // aadd(aData, {"H6_HRIINI",  "", nil})
   // aadd(aData, {"H6_HRIFIM",  "", nil})
return


/*/{Protheus.doc} getHoraFin
Recuperar a hora final do processo.
Caso seja enviado a hora inicial e final igual, então estou somando +1 na hora final (validação SH6)
@type function
@version  1.0
@author william.campana
@since 08/01/2025
@param nPos, numeric, indice do array de leitura do json
@return character, hora formatada
/*/
static function getHoraFin(nPos as numeric)
   local cReturn as character
   local cHRIni  as character
   local cHRFin  as character
   local dDTIni  as date
   local dDTFin  as date

   cReturn := left(_oJSon["data"][nPos]:getJSonObject("horaFim"), 5)
   cHRIni  := _oJSon["data"][nPos]:getJSonObject("horaIni")
   cHRFin  := _oJSon["data"][nPos]:getJSonObject("horaFim")
   dDTIni  := cToD(_oJSon["data"][nPos]:getJSonObject("dataIni"))
   dDTFin  := cToD(_oJSon["data"][nPos]:getJSonObject("dataFim"))
   
   if (dDTIni == dDTFin)
      cReturn := iif(left(cHRIni, 5) == left(cHRFin, 5), incTime(cHRFin, 0, 1, 0), cReturn)
   endIf
return (cReturn)


/*/{Protheus.doc} getOperado
Recuperar o operador 
Caso seja enviado em formato character, transformo para numeric e depois converto com zeros, senão somente converto com zeros
@type function
@version  1.0
@author william.campana
@since 08/01/2025
@param nPos, numeric, indice do array de leitura do json
@return character, operador formatado
/*/
static function getOperado(nPos as numeric)
   local cReturn as character
   local cType   as character
   
   cType   := valType(_oJSon["data"][nPos]:getJSonObject("operador"))
   cReturn := iif(cType == "C", strZero(val(_oJSon["data"][nPos]:getJSonObject("operador")), 6), strZero(_oJSon["data"][nPos]:getJSonObject("operador"), 6))
return (cReturn)


/*/{Protheus.doc} sendMail
Enviar e-mail para os responsável do(s) erro(s) ocorrido(s) no execAuto
@type function
@version  1.0
@author william.campana
@since 07/12/2024
@param aLog, array, arry com log de processamento
/*/
static function sendMail(aLog as array)
   local cBody    as character
   local cHTML    as character
   local cTo      as character
   local cSubject as character
   local lBodyOK  as logical
   local oEMail   as object

   lBodyOK  := .f.
   cBody    := getBody(aLog, @lBodyOK)
   cTo      := getMV("ES_XMAILPR", .f., "")
   cSubject := "Erros de Integração Syneco"
   oEMail   := nil

   if ((lBodyOK) .and. (!empty(cTo)))
      cHTML  := U_EGER0001()
      cHTML  := strTran(cHTML, "#CONTEUDO_SUBSTITUIR#", cBody)
      cHTML  := strTran(cHTML, "#MODULO_SUBSTITUIR#",   "PCP")
      cHTML  := strTran(cHTML, "#TITULO_SUBSTITUIR#",   "Integração Syneco")

      oEMail := tcEMail():new()
      oEMail:setTo(allTrim(cTo))
      oEMail:setSubject(allTrim(cSubject))
      oEMail:setBody(allTrim(cHTML))

      oEMail:send()
      oEMail:destroy(oEMail)
   endIf
return


/*/{Protheus.doc} getBody
Recuperar corpo do e-mail contendo os erros
@type function
@version  1.0
@author william.campana
@since 07/12/2024
@param aLog, array, arry com log de processamento
@param lBodyOK, logical, identifica se o body retornará com dados
/*/
static function getBody(aLog as array, lBodyOK as logical)
   local cReturn  as character
   local cText    as character
   local cC2OP    as character
   local nIDSyne  as numeric
   local nX       as numeric

   default lBodyOK := .f.
  
   cReturn  := ''
   cReturn  += CRLF + '<table align="center">'
   cReturn  += CRLF + '   <thead>'
   cReturn  += CRLF + '      <tr>'
   cReturn  += CRLF + '         <th class="alinhaCentro">NR. Ordem Produção</th>'
   cReturn  += CRLF + '         <th class="alinhaCentro">ID. Processo Syneco</th>'
   cReturn  += CRLF + '         <th class="alinhaCentro">Descrição do Erro</th>'
   cReturn  += CRLF + '      </tr>'
   cReturn  += CRLF + '   </thead>'
   cReturn  += CRLF + '   <tbody>'

   for nX := 1 to len(aLog)
      if (aLog[nX][1] == "E")
         lBodyOK := .t.
         cText   := strTran(aLog[nX][4], CRLF, "<br/>")
         cC2OP   := aLog[nX][2]
         nIDSyne := aLog[nX][3]

         cReturn += CRLF + '   <tr>'
         cReturn += CRLF + '      <td class="alinhaDireita">'  + allTrim(cC2OP)      + '</td>'
         cReturn += CRLF + '      <td class="alinhaDireita">'  + cValToChar(nIDSyne) + '</td>'
         cReturn += CRLF + '      <td class="alinhaEsquerda">' + allTrim(cText)      + '</td>'
         cReturn += CRLF + '   </tr>'
      endIf
   next nX

   cReturn  += CRLF + '   </tbody>'
   cReturn  += CRLF + '</table>'
return (cReturn)


/*
 exemplo de jSon de retorno

{
  "validate": true,
  "message": "",
  "data": [
    {
      "sspExportProdId": 200,
      "op": "62999701001",
      "oper": "",
      "seqOper": " ",
      "descOper": " ",
      "codPeca": "VE05090000002Z",
      "descPeca": "GUARNICAO CORPO INJECAO HDA CG 160                                                                  ",
      "maq": "000115",
      "centroCusto": "Elastômeros",
      "operador": 73,
      "dataIni": "05/12/2024",
      "horaIni": "21:14:22",
      "dataFim": "05/12/2024",
      "horaFim": "21:14:57",
      "tmLiqProd": 35.0,
      "tmIntProd": 0.0,
      "turno": 0,
      "quant": 0,
      "rej": 0,
      "unid": "Segundos",
      "encerr": false,
      "repDate": "06/12/2024 14:12:37"
    },
    {
      "sspExportProdId": 201,
      "op": "62987901001",
      "oper": "",
      "seqOper": " ",
      "descOper": " ",
      "codPeca": "VE05008001056Z",
      "descPeca": "GUARNICAO SENSOR POSICAO BORBOLETA HDA CG 160                                                       ",
      "maq": "000115",
      "centroCusto": "Elastômeros",
      "operador": 124,
      "dataIni": "05/12/2024",
      "horaIni": "21:48:49",
      "dataFim": "05/12/2024",
      "horaFim": "21:50:28",
      "tmLiqProd": 99.0,
      "tmIntProd": 0.0,
      "turno": 0,
      "quant": 0,
      "rej": 0,
      "unid": "Segundos",
      "encerr": false,
      "repDate": "06/12/2024 14:12:37"
    },
    {
      "sspExportProdId": 202,
      "op": "62987701001",
      "oper": "",
      "seqOper": " ",
      "descOper": "  ",
      "codPeca": "VE05090000001Z",
      "descPeca": "GUARNICAO SENSOR MARCHA LENTA HDA CG 160                                                            ",
      "maq": "000115",
      "centroCusto": "Elastômeros",
      "operador": 124,
      "dataIni": "05/12/2024",
      "horaIni": "21:48:49",
      "dataFim": "05/12/2024",
      "horaFim": "21:50:28",
      "tmLiqProd": 99.0,
      "tmIntProd": 0.0,
      "turno": 0,
      "quant": 0,
      "rej": 0,
      "unid": "Segundos",
      "encerr": false,
      "repDate": "06/12/2024 14:12:37"
    },
    {
      "sspExportProdId": 203,
      "op": "62999701001",
      "oper": "",
      "seqOper": " ",
      "descOper": " ",
      "codPeca": "VE05090000002Z",
      "descPeca": "GUARNICAO CORPO INJECAO HDA CG 160                                                                  ",
      "maq": "000115",
      "centroCusto": "Elastômeros",
      "operador": 124,
      "dataIni": "05/12/2024",
      "horaIni": "21:48:49",
      "dataFim": "05/12/2024",
      "horaFim": "21:50:28",
      "tmLiqProd": 99.0,
      "tmIntProd": 0.0,
      "turno": 0,
      "quant": 0,
      "rej": 0,
      "unid": "Segundos",
      "encerr": false,
      "repDate": "06/12/2024 14:12:37"
    },
    {
      "sspExportProdId": 204,
      "op": "62987901001",
      "oper": "",
      "seqOper": " ",
      "descOper": " ",
      "codPeca": "VE05008001056Z",
      "descPeca": "GUARNICAO SENSOR POSICAO BORBOLETA HDA CG 160                                                       ",
      "maq": "000115",
      "centroCusto": "Elastômeros",
      "operador": 124,
      "dataIni": "05/12/2024",
      "horaIni": "21:50:28",
      "dataFim": "05/12/2024",
      "horaFim": "21:50:40",
      "tmLiqProd": 12.0,
      "tmIntProd": 0.0,
      "turno": 0,
      "quant": 0,
      "rej": 0,
      "unid": "Segundos",
      "encerr": false,
      "repDate": "06/12/2024 14:12:37"
    },
    {
      "sspExportProdId": 205,
      "op": "62987701001",
      "oper": "",
      "seqOper": " ",
      "descOper": "  ",
      "codPeca": "VE05090000001Z",
      "descPeca": "GUARNICAO SENSOR MARCHA LENTA HDA CG 160                                                            ",
      "maq": "000115",
      "centroCusto": "Elastômeros",
      "operador": 124,
      "dataIni": "05/12/2024",
      "horaIni": "21:50:28",
      "dataFim": "05/12/2024",
      "horaFim": "21:50:40",
      "tmLiqProd": 12.0,
      "tmIntProd": 0.0,
      "turno": 0,
      "quant": 0,
      "rej": 0,
      "unid": "Segundos",
      "encerr": false,
      "repDate": "06/12/2024 14:12:37"
    },
    {
      "sspExportProdId": 206,
      "op": "62999701001",
      "oper": "",
      "seqOper": " ",
      "descOper": " ",
      "codPeca": "VE05090000002Z",
      "descPeca": "GUARNICAO CORPO INJECAO HDA CG 160                                                                  ",
      "maq": "000115",
      "centroCusto": "Elastômeros",
      "operador": 124,
      "dataIni": "05/12/2024",
      "horaIni": "21:50:28",
      "dataFim": "05/12/2024",
      "horaFim": "21:50:40",
      "tmLiqProd": 12.0,
      "tmIntProd": 0.0,
      "turno": 0,
      "quant": 0,
      "rej": 0,
      "unid": "Segundos",
      "encerr": false,
      "repDate": "06/12/2024 14:12:37"
    },
    {
      "sspExportProdId": 207,
      "op": "62987901001",
      "oper": "",
      "seqOper": " ",
      "descOper": " ",
      "codPeca": "VE05008001056Z",
      "descPeca": "GUARNICAO SENSOR POSICAO BORBOLETA HDA CG 160                                                       ",
      "maq": "000115",
      "centroCusto": "Elastômeros",
      "operador": 124,
      "dataIni": "05/12/2024",
      "horaIni": "21:50:40",
      "dataFim": "05/12/2024",
      "horaFim": "21:50:57",
      "tmLiqProd": 17.0,
      "tmIntProd": 0.0,
      "turno": 0,
      "quant": 0,
      "rej": 0,
      "unid": "Segundos",
      "encerr": false,
      "repDate": "06/12/2024 14:12:37"
    },
    {
      "sspExportProdId": 208,
      "op": "62987701001",
      "oper": "",
      "seqOper": " ",
      "descOper": "  ",
      "codPeca": "VE05090000001Z",
      "descPeca": "GUARNICAO SENSOR MARCHA LENTA HDA CG 160                                                            ",
      "maq": "000115",
      "centroCusto": "Elastômeros",
      "operador": 124,
      "dataIni": "05/12/2024",
      "horaIni": "21:50:40",
      "dataFim": "05/12/2024",
      "horaFim": "21:50:57",
      "tmLiqProd": 17.0,
      "tmIntProd": 0.0,
      "turno": 0,
      "quant": 0,
      "rej": 0,
      "unid": "Segundos",
      "encerr": false,
      "repDate": "06/12/2024 14:12:37"
    },
    {
      "sspExportProdId": 209,
      "op": "62999701001",
      "oper": "",
      "seqOper": " ",
      "descOper": " ",
      "codPeca": "VE05090000002Z",
      "descPeca": "GUARNICAO CORPO INJECAO HDA CG 160                                                                  ",
      "maq": "000115",
      "centroCusto": "Elastômeros",
      "operador": 124,
      "dataIni": "05/12/2024",
      "horaIni": "21:50:40",
      "dataFim": "05/12/2024",
      "horaFim": "21:50:57",
      "tmLiqProd": 17.0,
      "tmIntProd": 0.0,
      "turno": 0,
      "quant": 0,
      "rej": 0,
      "unid": "Segundos",
      "encerr": false,
      "repDate": "06/12/2024 14:12:37"
    },
    {
      "sspExportProdId": 210,
      "op": "62987901001",
      "oper": "",
      "seqOper": " ",
      "descOper": " ",
      "codPeca": "VE05008001056Z",
      "descPeca": "GUARNICAO SENSOR POSICAO BORBOLETA HDA CG 160                                                       ",
      "maq": "000115",
      "centroCusto": "Elastômeros",
      "operador": 124,
      "dataIni": "05/12/2024",
      "horaIni": "21:50:57",
      "dataFim": "06/12/2024",
      "horaFim": "06:50:58",
      "tmLiqProd": 5628.40039,
      "tmIntProd": 26772.6,
      "turno": 0,
      "quant": 108,
      "rej": 0,
      "unid": "Segundos",
      "encerr": false,
      "repDate": "06/12/2024 14:12:37"
    },
    {
      "sspExportProdId": 211,
      "op": "62987701001",
      "oper": "",
      "seqOper": " ",
      "descOper": "  ",
      "codPeca": "VE05090000001Z",
      "descPeca": "GUARNICAO SENSOR MARCHA LENTA HDA CG 160                                                            ",
      "maq": "000115",
      "centroCusto": "Elastômeros",
      "operador": 124,
      "dataIni": "05/12/2024",
      "horaIni": "21:50:57",
      "dataFim": "06/12/2024",
      "horaFim": "06:50:58",
      "tmLiqProd": 5628.40039,
      "tmIntProd": 26772.6,
      "turno": 0,
      "quant": 108,
      "rej": 0,
      "unid": "Segundos",
      "encerr": false,
      "repDate": "06/12/2024 14:12:37"
    },
    {
      "sspExportProdId": 212,
      "op": "62999701001",
      "oper": "",
      "seqOper": " ",
      "descOper": " ",
      "codPeca": "VE05090000002Z",
      "descPeca": "GUARNICAO CORPO INJECAO HDA CG 160                                                                  ",
      "maq": "000115",
      "centroCusto": "Elastômeros",
      "operador": 124,
      "dataIni": "05/12/2024",
      "horaIni": "21:50:57",
      "dataFim": "06/12/2024",
      "horaFim": "06:50:58",
      "tmLiqProd": 5628.40039,
      "tmIntProd": 26772.6,
      "turno": 0,
      "quant": 81,
      "rej": 0,
      "unid": "Segundos",
      "encerr": false,
      "repDate": "06/12/2024 14:12:37"
    }
  ]
}
*/





