//{IX} ================================================================================
//{IX} 000026 = User Function FA104WS(cCgc,cCod,cLoja)
//{IX} ================================================================================
#Include "Protheus.ch"
#INclude "TopConn.ch"
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ FA104ws  ³ Autor ³ Alisson R. Teles            ³ Data ³ 10/06/15  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ³ TRS              ³Contato ³ alisson.teles@totvs.com.br            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ programa de cadastro de prospects                                 ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³  /  /  ³                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FA104WS(cCgc,cCod,cLoja)
   Local cError  := ""
   Local cWarning := ""
   Local oObj := Nil
   Local   aVetor:={{"US_FILIAL" ,xFilial("SUS") ,Nil},; //Filial
      {"US_LOJA"   ,"01" ,Nil},;       //Loja
      {"US_NOME"   ,"Inc. Automatica",Nil},;    //Nome do Prospect
      {"US_CGC"    ,"",Nil},;       //CNPJ
      {"US_END"    ,"Inc. Automatica",Nil},;    //Logradouro
      {"US_TIPO"   ,"R" ,Nil},;       //Tipo de Prospect
      {"US_MUN"    ,"Inc. Automatica",Nil},;    //Municipio
      {"US_EST"    ,"RS",Nil},;       //Estado
      {"US_NREDUZ" ,"" ,Nil};       //Nome Fantasia
   }

   PRIVATE lMsErroAuto := .F.
   dbSelectArea("SUS")
   dbSetOrder(4)
   // -- tratamento de cgc
   cCGC := strTran(cCGC,".","")
   cCGC := strTran(cCGC,"/","")
   cCGC := strTran(cCGC,"-","")
   // -- inicia objeto para web service
   //u_lfconout("Busca Cadastro Cliente "+cCGC)
   oObj := WSApoioBeanService():New()
   // -- preenchimento de parametros para requisitar dados
   oObj:clogin     := alltrim(SZ9->Z9_USUARIO)
   oObj:cpassword  := alltrim(SZ9->Z9_SENHA)
   oObj:coperation := "WMG"
   oObj:cparameters:= "LAYOUT=WM;CNPJ=" + cCgc + ";ISO=1"
   //Procura se existe um prospect com os parâmetros recebidos
   If oObj:request() == .T. .and. !SUS->(DBSeek(xFilial("SUS") + cCGC ))
      aParamWS := strTokArr(oObj:creturn,";")
      aParamWS := strTokArr(oObj:creturn,";")
      cStatus  := aParamWS[1]
      cData   := aParamWS[2]
      // -- verifica qual o status da consulta
      Do Case
         Case val(cStatus) < 0
            // -- envia workflow com erro
            cMsg     := aParamWS[3]
            //u_lfconout("Erro")
         Case val(cStatus) == 0
            // -- nao existe registro com os parametros informados
            cMsg := "não existe cotação dentro dos parâmetros informados"
            //u_lfconout(cMsg)
         Case val(cStatus) > 0
            // -- gera arquivo xml e envia para importador xml
            cMsg     := aParamWS[3]
            _cXml     := EncodeUTF8(cMsg)
            // -- faz parse no xml recebido
            oXml := XmlParser(_cXml, "_", @cError, @cWarning )
            // -- se houver um xml valido comecar a capturar informacoes
            if oXml != Nil
               oProspect := oXML:_Empresas:_Empresa
               if oProspect != Nil
                  if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_NOME"})) != 0
                     aVetor[nPos,2] := substr(oProspect:_Razao_Social:TEXT,1,TAMSX3("US_NOME")[1])
                  endIf
                  if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_END"})) != 0
                     aVetor[nPos,2] := substr(oProspect:_Logradouro:TEXT,1,TAMSX3("US_END")[1])
                  endIf
                  if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_MUN"})) != 0
                     aVetor[nPos,2] := substr(oProspect:_Cidade:TEXT,1,TAMSX3("US_MUN")[1])
                  endIf
                  if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_EST"})) != 0
                     aVetor[nPos,2] :=  substr(oProspect:_Estado_Sigla:TEXT,1,TAMSX3("US_EST")[1])
                     //u_lfconout("UF : "+aVetor[nPos,2])
                  endIf
                  if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_NREDUZ"})) != 0
                     aVetor[nPos,2] :=  substr(oProspect:_Nome_Fantasia:TEXT,1,TAMSX3("US_NREDUZ")[1])
                  endIf
                  if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_INSCR"})) != 0
                     aVetor[nPos,2] :=  upper(substr(oProspect:_Inscricao_Estadual:TEXT,1,TAMSX3("US_INSCR")[1]))
                  endIf
                  if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_CEP"})) != 0
                     aVetor[nPos,2] :=  strTran(substr(oProspect:_CEP:TEXT,1,TAMSX3("US_CEP")[1]),"-","")
                  endIf
                  if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_PAIS"})) != 0
                     aVetor[nPos,2] :=  substr(oProspect:_Pais_Sigla:TEXT,1,TAMSX3("US_PAIS")[1])
                  endIf
                  if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_TEL"})) != 0
                     aVetor[nPos,2] :=  substr(oProspect:_Telefone:TEXT,1,TAMSX3("US_TEL")[1])
                  endIf
                  if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_FAX"})) != 0
                     aVetor[nPos,2] :=  substr(oProspect:_Fax:TEXT,1,TAMSX3("US_FAX")[1])
                  endIf
                  if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_EMAIL"})) != 0
                     aVetor[nPos,2] :=  substr(oProspect:_Email:TEXT,1,TAMSX3("US_EMAIL")[1])
                  endIf
               endIf
            endif
      EndCase
      if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_CGC"})) != 0
         aVetor[nPos,2] := cCgc
      endIf
      BEGIN TRANSACTION
         //Ordena Vetor conforme a ordem da Tabela
         aVetor :=     aClone(U_OrdAuto(aVetor))


        // MemoWrite("C:\temp\ApoioSUS.txt", VarInfo("aSeuArray", aVetor, , .F.))

         MSExecAuto({|x,y| TMKA260(x,y)},aVetor, 3) //3- Inclusão, 4- Alteração, 5- Exclusão
         //
         ConfirmSx8()  // FORÇA LIBERAÇÃO DOS NUMEROS - MACHADO 10/06/22
         //
         If lMsErroAuto
            if !isblind()
               MostraErro()
            endif   
            disarmTransaction()
            //u_lfconout("Erro no ExecAuto TMKA260")
         Endif
      END TRANSACTION
   EndIf
   cCod := SUS->US_COD
   cLoja:= SUS->US_LOJA
   //u_lfconout("SUS->US_COD := "+cCod)
Return !lMsErroAuto
