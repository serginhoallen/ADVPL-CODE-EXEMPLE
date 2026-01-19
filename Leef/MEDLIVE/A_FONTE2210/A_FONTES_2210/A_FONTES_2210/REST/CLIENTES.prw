#Include "TOTVS.CH"
#include "TBICONN.ch"
#include "PROTHEUS.ch"
#Include "RESTFUL.CH"
#Include "RWMAKE.CH"
#Include "TOPCONN.CH"

WSRESTFUL CLIENTES DESCRIPTION "Métodos para gerenciamento de estoque"
    WSMETHOD POST CADCLIENTE DESCRIPTION "Realiza o cadastro de cliente via MATA030" PATH "/cadastrar"
END WSRESTFUL

WSMETHOD POST CADCLIENTE WSSERVICE CLIENTES
   Local lOk		:= .T.
   Local cBody		:= ::GetContent()
   Local aCliente  := {}
   local cErro     :=''

   Private oJson
   Private lMsErroAuto := .F.
   //Private lAutoErrNoFile := .T.

   ::SetContentType("application/json") //Define o tipo de retorno do metodo

   If !FWJsonDeserialize(cBody,@oJson) //Converte a estrutura Json em Objeto
      lOk := .F.
      SetRestFault(99, "Nao foi possivel processar a estrutura Json." )
   Else
      If (oJson:A1_FILIAL <> '0101')
         RpcClearEnv()
         RpcSetType(3)
         RPCSetEnv("01", oJson:A1_FILIAL,"","","FAT","",{"SA1","SUS","CC2"})
      EndIf
      //Verifica se j´existe cadastro para o CNPJ
      DbSelectArea("SA1")
      DbSetOrder(3)
      DbSeek(xFilial("SA1") + oJson:A1_CGC)
      If Found()
         SetRestFault(99, "O Cliente " + SA1->A1_COD + "/" + SA1->A1_LOJA + " possui o mesmo CNPJ" )
         Return .F.
      Endif
      //-----------------------------------------
      // valida existencia de prospect
      // leef - machado - 05/10/22 - ch 62823
      conout(replicate("*",80))
      conout(replicate("*",80))
      conout('PROSPECT PARA CLIENTE')
      conout(replicate("*",80))
      conout(replicate("*",80))
      cBackcli :=  ""
      cBackLoj :=  ""
      DbSelectArea("SUS")
      DbSetOrder(4)  // FILIAL+CNPJ
      DbSeek(xFilial("SUS") + oJson:A1_CGC)
      CONOUT("procurando cgc em SUS : "+oJson:A1_CGC)
      if found()
         cBackcli :=  SUS->US_COD
         cBackLoj :=  SUS->US_LOJA
         conout("Achou SUS "+sus->US_COD)
         RecLock("SUS", .f.)
         DBDELETE(  )
         msunlock()
      endif
      //-----------------------------------------
      //Cadastra Cidade se necessário
      DbSelectArea("CC2")
      DbSetOrder(1)
      DbSeek(xFilial("CC2") + oJson:A1_EST + oJson:A1_COD_MUN)
      If !Found()
         RecLock("CC2", .T.)
         CC2->CC2_EST := oJson:A1_EST
         CC2->CC2_CODMUN := oJson:A1_COD_MUN
         CC2->CC2_MUN := oJson:A1_MUN
         CC2->(DBUnlock())
      EndIf
      //
      aCliente := toArray(oJson)
      MSExecAuto({|x,y| Mata030(x,y)}, aCliente, 3)
      //
      ConfirmSx8()  // FORÇA LIBERAÇÃO DOS NUMEROS - MACHADO 10/06/22
      //
      If lMsErroAuto 
         // leef - machado - 03/10/22
         //cErro:="Erro de Inclusao de Cadastro de Cliente"
         //SetRestFault(400, cErro )
         conout("Erro na inclusao do cliente ")
         cErro:=u_lferro()  
         SetRestFault(400, cErro )
         DisarmTransaction() 
         lOk := .F.
      Else 
         conout("Sucesso da Inclusao do Cliente")
         dbselectarea("SA1")
         dbsetorder(3)  // FILIAL+CGC
         DbSeek(xFilial("SA1") + oJson:A1_CGC)
         if found()
            conout("Achou cliente "+sa1->a1_cod)
            If Alltrim(cBackcli) <> ""
               DbselectArea("SUA")
               Dbsetorder(6)   // FILIAL+CLIENTE+LOJA+EMISSAO
               Dbgotop()
               If Dbseek(xFilial("SUA")+cBackcli+cBackLoj)
                  While !Eof() .And. xFilial("SUA")+cBackcli+cBackLoj == sua->UA_FILIAL+sua->UA_CLIENTE+sua->UA_LOJA
                     reclock("SUA",.f.)
                     sua->ua_cliente:=sa1->a1_cod
                     sua->ua_loja   :=sa1->a1_loja
                     SUA->UA_MVLCURT:=sa1->a1_mdiavlt
                     sua->ua_prospec:=.f.
                     msunlock()                            
                     conout("Cotacao Ajustada "+sua->ua_num)
                     Dbskip()
                  Enddo
               else
                  conout("Sem cotacao pra ajustar")   
               Endif
            endif
            ::SetStatus(200)
            ::SetResponse('{')
            ::SetResponse('"errorCode": "0",' )
            ::SetResponse('"errorMessage": ' + CHR(34) + "Cadastro realizado com sucesso e SUA atualizado." + CHR(34) + "," )
            ::SetResponse('"codigo": ' + CHR(34) + SA1->A1_COD + CHR(34) + ",")
            ::SetResponse('"loja": ' + CHR(34) + SA1->A1_LOJA + CHR(34) + ",")
            ::SetResponse('"recno": ' + cValToChar(SA1->(Recno())))
            ::SetResponse('}')
         Else
            conout("Nao achou CNPJ "+oJson:A1_CGC)
            ::SetStatus(200)
            ::SetResponse('{')
            ::SetResponse('"errorCode": "0",' )
            ::SetResponse('"errorMessage": ' + CHR(34) + "Cadastro Nao deu Erro Mas Nao Achou CNPJ No SA1." + CHR(34) + "," )
            ::SetResponse('"codigo": ' + CHR(34) + SA1->A1_COD + CHR(34) + ",")
            ::SetResponse('"loja": ' + CHR(34) + SA1->A1_LOJA + CHR(34) + ",")
            ::SetResponse('"recno": ' + cValToChar(SA1->(Recno())))
            ::SetResponse('}')
         Endif
      endif   //lMsErroAuto 
   EndIf
Return( lOk )
//*******************************************************
user function lferro
    local cLinha := ""
    local lVai   := .f.
    local cRet   := ""
    mostraerro("\logs\", "errokeep.txt")
    oFile := FWFileReader():New('\logs\errokeep.txt')
    if (oFile:Open())
        do while (oFile:hasLine())
            cLinha:=oFile:GetLine()
            cLinha:=alltrim(cLinha)
            if lVai
               cRet:=cRet+" "+cLinha
               lVai:=.f.
            endif
            if "AJUDA"$cLinha
               // marca que a proxima linha lida deve ir no retorno
               lVai:=.t.
            endif
            if "Invalido"$cLinha
               cRet:=cRet+";"+cLinha
            endif
        enddo
    endif
    oFile:Close()
    FREEOBJ( oFile )
    cRet:=strtran(cRet,"   "," ")
    cRet:=strtran(cRet,"   "," ")
    cRet:=strtran(cRet,"  "," ")
    cRet:=Alltrim(cRet)
    cRet:=AllTrim(EnCodeUtf8(NoAcento(cRet)))
return cRet
//*******************************************************
Static Function validar(oJson)
    Local lRet := .T.
    
    If Type("oJson:A1_FILIAL")
        SetRestFault(10, "Campo A1_FILIAL Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_LOJA")
        SetRestFault(10, "Campo A1_LOJA Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_NOME")
        SetRestFault(10, "Campo A1_NOME Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_CGC")
        SetRestFault(10, "Campo A1_CGC Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_PESSOA")
        SetRestFault(10, "Campo A1_PESSOA Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_INSCR")
        SetRestFault(10, "Campo A1_INSCR Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_NREDUZ")
        SetRestFault(10, "Campo A1_NREDUZ Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_END")
        SetRestFault(10, "Campo A1_END Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_BAIRRO")
        SetRestFault(10, "Campo A1_BAIRRO Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_MUN")
        SetRestFault(10, "Campo A1_MUN Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_CEP")
        SetRestFault(10, "Campo A1_CEP Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_EST")
        SetRestFault(10, "Campo A1_EST Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_CODPAIS")
        SetRestFault(10, "Campo A1_CODPAIS Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_PAIS")
        SetRestFault(10, "Campo A1_PAIS Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_HPAGE")
        SetRestFault(10, "Campo A1_HPAGE Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_CONTATO")
        SetRestFault(10, "Campo A1_CONTATO Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_DDD")
        SetRestFault(10, "Campo A1_DDD Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_TEL")
        SetRestFault(10, "Campo A1_TEL Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_EMAIL")
        SetRestFault(10, "Campo A1_EMAIL Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_MMAILCO")
        SetRestFault(10, "Campo A1_MMAILCO Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_GRPTRIB")
        SetRestFault(10, "Campo A1_GRPTRIB Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_CONTRIB")
        SetRestFault(10, "Campo A1_CONTRIB Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_NATUREZ")
        SetRestFault(10, "Campo A1_NATUREZ Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_ABATIMP")
        SetRestFault(10, "Campo A1_ABATIMP Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_MLTOTAL")
        SetRestFault(10, "Campo A1_MLTOTAL Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_MLSUS")
        SetRestFault(10, "Campo A1_MLSUS Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_MLCONV")
        SetRestFault(10, "Campo A1_MLCONV Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_MLPART")
        SetRestFault(10, "Campo A1_MLPART Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_VEND")
        SetRestFault(10, "Campo A1_VEND Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_VEND2")
        SetRestFault(10, "Campo A1_VEND2 Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_SATIV1")
        SetRestFault(10, "Campo  Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_SATIV2")
        SetRestFault(10, "Campo A1_SATIV1 Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_MBIONEX")
        SetRestFault(10, "Campo A1_MBIONEX Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_LC")
        SetRestFault(10, "Campo A1_LC Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_COD_MUN")
        SetRestFault(10, "Campo A1_COD_MUN Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_TIPO")
        SetRestFault(10, "Campo A1_TIPO Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_CONTA")
        SetRestFault(10, "Campo A1_CONTA Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_RISCO")
        SetRestFault(10, "Campo A1_RISCO Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_CLASVEN")
        SetRestFault(10, "Campo A1_CLASVEN Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_PRCANV")
        SetRestFault(10, "Campo A1_PRCANV Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_MUMFAT")
        SetRestFault(10, "Campo A1_MUMFAT Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_BCO1")
        SetRestFault(10, "Campo A1_BCO1 Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_MJUSBCO")
        SetRestFault(10, "Campo A1_MJUSBCO Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_MAGENCI")
        SetRestFault(10, "Campo A1_MAGENCI Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_MCONTA")
        SetRestFault(10, "Campo A1_MCONTA Obrigatório")
        lRet := .F.
    ElseIf Type("oJson:A1_DTNASC")
        SetRestFault(10, "Campo A1_DTNASC Obrigatório")
        lRet := .F.
    EndIf
Return lRet

Static Function toArray(oCliente)
	Local aRet := {}
    Local cQry := ""
    Local cLoja := ""
    Local lValid := .T.

    //Valida Raiz CNPJ

    If (Len(oCliente:A1_CGC) == 14)
        cQry := " SELECT A1_COD, A1_LOJA FROM SA1010 WHERE D_E_L_E_T_ <> '*' AND SUBSTRING(A1_CGC, 1, 8) = '" + SUBSTR(oCliente:A1_CGC, 1, 8) + "'"
        dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"QRY",.T.,.F.)

        cLoja := SUBSTR(oCliente:A1_CGC, 11, 2)

        If !Eof()

            AAdd(aRet, {"A1_COD", QRY->A1_COD,    nil})
            cLoja := SUBSTR(oCliente:A1_CGC, 11, 2)
            lValid := .F.
            
            DbSelectArea("SA1")
            DbSetOrder(1)
            While !lValid
                DbSeek(xFilial("SA1") + QRY->A1_COD + PadR(cLoja, TamSx3('A1_LOJA')[1]))
                If Found()
                    cLoja := Soma1(cLoja)
                Else
                    lValid := .T.
                Endif 
            End
            
        EndIf
        AAdd(aRet, {"A1_PESSOA", "J", nil}) 
        QRY->(DbCloseArea())
    Else

        cLoja := "01"
        AAdd(aRet, {"A1_PESSOA", "F", nil}) 
    EndIf

    AAdd(aRet, {"A1_LOJA",      cLoja,                                  nil})
	AAdd(aRet, {"A1_FILIAL",    oCliente:A1_FILIAL,                     nil})      
    AAdd(aRet, {"A1_NOME",      oCliente:A1_NOME,                       nil})    
    AAdd(aRet, {"A1_CGC",       oCliente:A1_CGC,                        nil})     
    AAdd(aRet, {"A1_NREDUZ",    oCliente:A1_NREDUZ,                     nil})  
    AAdd(aRet, {"A1_END",       oCliente:A1_END,                        nil}) 
    AAdd(aRet, {"A1_BAIRRO",    oCliente:A1_BAIRRO,                     nil})  
    AAdd(aRet, {"A1_MUN",       oCliente:A1_MUN,                        nil}) 
    AAdd(aRet, {"A1_CEP",       oCliente:A1_CEP,                        nil}) 
    AAdd(aRet, {"A1_EST",       oCliente:A1_EST,                        nil}) 
    AAdd(aRet, {"A1_INSCR",     oCliente:A1_INSCR,                      nil}) 
    AAdd(aRet, {"A1_CODPAIS",   oCliente:A1_CODPAIS,                    nil}) 
    AAdd(aRet, {"A1_PAIS",      oCliente:A1_PAIS,                       nil})    
    AAdd(aRet, {"A1_HPAGE",     oCliente:A1_HPAGE,                      nil})   
    AAdd(aRet, {"A1_CONTATO",   oCliente:A1_CONTATO,                    nil}) 
    AAdd(aRet, {"A1_DDD",       SUBSTR(oCliente:A1_TEL, 1, 2),          nil}) 
    AAdd(aRet, {"A1_TEL",       SUBSTR(oCliente:A1_TEL, 3, 30),         nil}) 
    AAdd(aRet, {"A1_MTELCOB",   SUBSTR(oCliente:A1_MTELCOB, 3, 30),     nil})
    AAdd(aRet, {"A1_EMAIL",     oCliente:A1_EMAIL,                      nil})   
    AAdd(aRet, {"A1_MMAILCO",   oCliente:A1_MMAILCO,                    nil}) 
    AAdd(aRet, {"A1_GRPTRIB",   oCliente:A1_GRPTRIB,                    nil}) 
    AAdd(aRet, {"A1_CONTRIB",   oCliente:A1_CONTRIB,                    nil}) 
    AAdd(aRet, {"A1_NATUREZ",   oCliente:A1_NATUREZ,                    nil}) 
    AAdd(aRet, {"A1_ABATIMP",   oCliente:A1_ABATIMP,                    nil}) 
    AAdd(aRet, {"A1_MLTOTAL",   oCliente:A1_MLTOTAL,                    nil}) 
    AAdd(aRet, {"A1_MLSUS",     oCliente:A1_MLSUS,                      nil})   
    AAdd(aRet, {"A1_MLCONV",    oCliente:A1_MLCONV,                     nil})  
    AAdd(aRet, {"A1_MLPART",    oCliente:A1_MLPART,                     nil})  
    AAdd(aRet, {"A1_VEND",      oCliente:A1_VEND,                       nil})    
    AAdd(aRet, {"A1_VEND2",     oCliente:A1_VEND2,                      nil})   
    AAdd(aRet, {"A1_SATIV1",    oCliente:A1_SATIV1,                     nil})  
    AAdd(aRet, {"A1_SATIV2",    oCliente:A1_SATIV2,                     nil})  
    AAdd(aRet, {"A1_MBIONEX",   oCliente:A1_MBIONEX,                    nil}) 
    AAdd(aRet, {"A1_LC",        oCliente:A1_LC,                         nil})
    AAdd(aRet, {"A1_COD_MUN",   oCliente:A1_COD_MUN,                    nil})
    AAdd(aRet, {"A1_TIPO",      oCliente:A1_TIPO,                       nil})
    AAdd(aRet, {"A1_CONTA",     oCliente:A1_CONTA,                      nil})
    AAdd(aRet, {"A1_RISCO",     oCliente:A1_RISCO,                      nil})
    AAdd(aRet, {"A1_CLASVEN",   oCliente:A1_CLASVEN,                    nil})
    AAdd(aRet, {"A1_PRCANV",    oCliente:A1_PRCANV,                     nil})
    AAdd(aRet, {"A1_MUMFAT",    oCliente:A1_MUMFAT,                     nil})
    AAdd(aRet, {"A1_BCO1",      oCliente:A1_BCO1,                       nil})
    AAdd(aRet, {"A1_MJUSBCO",   oCliente:A1_MJUSBCO,                    nil})
    AAdd(aRet, {"A1_MAGENCI",   oCliente:A1_MAGENCI,                    nil})
    AAdd(aRet, {"A1_MCONTA",    oCliente:A1_MCONTA,                     nil})
    AAdd(aRet, {"A1_DTNASC",    CtoD(oCliente:A1_DTNASC),               nil})
    AAdd(aRet, {"A1_VENCLC",    CtoD(oCliente:A1_VENCLC),               nil})

Return aRet
//*******************************************************
