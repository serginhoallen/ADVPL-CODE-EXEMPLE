#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#INCLUDE "fwmvcdef.ch"
#DEFINE  cEol  Chr(13)+Chr(10)

/*
###################################################################################
##Programa    # GPEA030         |Autor  | Adilson Silva      |Data | 09/05/2024  ##
###################################################################################
##Desc.       # Ponto de Entrada Para Realizar Replicas do Cadastro de Funções   ##
##            # Os Registros Que Tiverem Algum Tipo de Manutenção Serão          ##
##            # Atualizados em Todas as Empresas                                 ##
##            #                                                                  ##
##            # X3_VLDUSER em RJ_FUNCAO                                          ##
##            # If(FindFunction("U_fSrjValid") .And. Inclui, U_fSrjValid(), .T.) ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
###################################################################################
*/

User Function GPEA030()

Local lProcOk  := .T.
Local oModel   := Nil
Local aHeader  := {}
Local aDados   := {}
Local lRet     := .T.

// Verifica as Variáveis Públicas
lProcOk := fDefVarPb("SRJ")

If lProcOk
   If ParamIxb <> Nil
      oModel := ParamIxb[1]
      If ParamIxb[2] == "FORMPOS"
         If oModel:GetOperation() == MODEL_OPERATION_INSERT  // Inclusão
            lRet := U_fSrjValid(oModel)
         EndIf
      ElseIf ParamIxb[2] == "FORMCOMMITTTSPOS"
         // Processa Alteração ou Inclusão
         If oModel:GetOperation() == MODEL_OPERATION_INSERT  .AND. INCLUI ;  // Inclusão
            //oModel:GetOperation() == MODEL_OPERATION_UPDATE          // Alteração
            fSrjDados(oModel,@aHeader,@aDados)
            ReplicaDados("SRJ",aHeader,aDados,1)
         EndIf
      EndIf
   EndIf
EndIf

Return( lRet )

/*
###################################################################################
##Programa    # fSrjValid       |Autor  | Adilson Silva      |Data | 09/05/2024  ##
###################################################################################
##Desc.       # Verifica na Inclusão se a Função Já Existe nas Demais Empresas   ##
##            #                                                                  ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
################################################################################### */
User Function fSrjValid(oModel)

Local aOldAtu  := GETAREA()
Local aOldTab  := SRJ->(GETAREA())
Local nTabRec  := SRJ->(Recno())
Local cSeek    := ""
Local cAviso   := ""
Local cCodFunc := ""
Local cCpoAtu  := ReadVar()
Local lRet     := .T.
Local nX

// Verifica as Variáveis Públicas
fDefVarPb("SRJ")

// Identifica o Código da Função Sendo Incluída
If oModel <> Nil
   cCodFunc  := oModel:GetValue("RJ_FUNCAO")
ElseIf INCLUI <> Nil
   If PadR("RJ_FUNCAO",10) $ PadR(cCpoAtu,13)
      cCodFunc  := M->RJ_FUNCAO
   EndIf
EndIf

// Verifica se a Função Já Existe em Outra Filial
For nX := 1 To Len(asrFilProc)
    If fProcFilial(asrFilProc[nX], cFilAnt)  //If asrFilProc[nX] <> cFilAnt
       // Verifica Existencia da Função em Outra Filial
       If !Empty(cCodFunc)
          SRJ->(dbSetOrder( 1 ))
          cSeek := asrFilProc[nX] + cCodFunc
          If SRJ->(dbSeek( cSeek ))
             cAviso += "Código Informado Já Existe na Filial " + asrFilProc[nX] + " (" + cCodFunc + "-" + Alltrim(SRJ->RJ_DESC) + ")" + cEol
          EndIf
       EndIf
    EndIf
Next nX
If !Empty(cAviso)
   Aviso("ATENCAO",cAviso,{"Retornar"},2)
   lRet := .F.
EndIf
SRJ->(dbGoTo( nTabRec ))

RESTAREA( aOldTab )
RESTAREA( aOldAtu )

Return( lRet )

/*
###################################################################################
##Programa    # fSrjDados       |Autor  | Adilson Silva      |Data | 09/05/2024  ##
###################################################################################
##Desc.       # Determina as Variáveis para Controle das Réplicas                ##
##            #                                                                  ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
################################################################################### */
Static Function fSrjDados(oModel,aHeader,aDados)

Local aEstrut := {}

// Reinicia as Variáveis
aHeader := {}
aDados  := {}

// Monta a Estrutura da Tabela SRJ
aEstrut := oModel:GetStruct():GetFields()
Aeval(aEstrut,{|x| Aadd(aHeader,x[3])})

// Carrega os Conteúdos dos Campos da SRJ
Aeval(aHeader,{|x| Aadd(aDados,oModel:GetValue(x))})

Return

/*
###################################################################################
##Programa    # fDefVarPb       |Autor  | Adilson Silva      |Data | 09/05/2024  ##
###################################################################################
##Desc.       # Determina as Variáveis para Controle das Réplicas                ##
##            #                                                                  ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
################################################################################### 
*/

Static Function fDefVarPb(cTabProc)

If Type("asrTabControl") == "U"
   Public asrTabControl := "__asrTabControl__"
   Public asrFilProc    := {}
EndIf

If asrTabControl <> cTabProc
   fCargaFiliais( cTabProc, @asrFilProc )
   asrTabControl := cTabProc
EndIf

Return( Len(asrFilProc) > 0 )

/*
###################################################################################
##Programa    # fCargaFiliais   |Autor  | Adilson Silva      |Data | 09/05/2024  ##
###################################################################################
##Desc.       # Carrega as Filiais Ativas na Empresa                             ##
##            #                                                                  ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
################################################################################### 
*/

Static Function fCargaFiliais( cTabela, aFilProc )

Local aOldAtu  := GETAREA()
Local aFiliais := {}
Local lExclEmp := .F.
Local lExclFil := .F.
Local nTamFil  := FWSizeFilial()
Local nX

// Reinicia o Array do Retorno
aFilProc := {}

If nTamFil > 0
   aFiliais := fGetSM0(.T.)
   lExclEmp := FWModeAccess( cTabela , 1, FWGRPCompany() ) == "E"
   lExclFil := FWModeAccess( cTabela , 3, FWGRPCompany() ) == "E"

   If lExclEmp .Or. lExclFil
      For nX := 1 To Len(aFiliais)
          If lExclEmp .And. lExclFil
             Aadd(aFilProc,PadR(aFiliais[nX,2],nTamFil))
          ElseIf lExclEmp .And. !lExclFil
             If Ascan(aFilProc,{|x| x==PadR(aFiliais[nX,3],nTamFil)}) <= 0
                Aadd(aFilProc,PadR(aFiliais[nX,3],nTamFil))
             EndIf
          EndIf
      Next nX
   EndIf
EndIf

RESTAREA( aOldAtu )

Return()

/*
###################################################################################
##Programa    # ReplicaDados    |Autor  | Adilson Silva      |Data | 09/05/2024  ##
###################################################################################
##Desc.       # Grava os Registros nas Tabelas Processadas                       ##
##            #                                                                  ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
###################################################################################
*/

Static Function ReplicaDados(cTabela,aHeader,aDados,nOrdem)

Local aOldAtu   := GETAREA()
Local aOldTab   := &(cTabela)->(GETAREA())
Local nSvRecno  := &(cTabela)->(Recno())
Local lReplSal  := GETMV("NG_RSALFUN",,"N") == "S"    // Parâmetro Para Indicar se Irá Replicar o Campo RJ_SALARIO
Local lAdd      := .F.
Local aPesq     := {}
Local cSeek     := ""
Local cSeekNF   := ""
Local cAviso    := ""
Local cConMemo  := MSMM(SRJ->RJ_DESCREQ,,,,3)
Local nPos      := 0
Local nX, nY

DEFAULT cTabela := ""
DEFAULT aHeader := {}
DEFAULT aDados  := {}
DEFAULT nOrdem  := 1

// Compoe a Chave de Pesquisa Primaria Sem a Filial
dbSelectArea( cTabela )
dbSetOrder( nOrdem )
aPesq  := StrToArray(&(cTabela)->(IndexKey()),"+")
For nX := 1 To Len(aPesq)
    If !( "_FILIAL" $ aPesq[nX] )
       If ( nPos := Ascan(aHeader,{|x| PadR(x,10)==PadR(aPesq[nX],10)}) ) > 0
          cSeekNF += aDados[nPos]
       EndIf
    EndIf
Next nX

// Grava os Dados nas Filiais Relacionadas
For nX := 1 To Len(asrFilProc)
    If fProcFilial(asrFilProc[nX], cFilAnt)
       cSeek := asrFilProc[nX] + cSeekNF
       lAdd := If(dbSeek( cSeek ), .F., .T.)

       RecLock(cTabela,lAdd)
        cCampo := PrefixoCpo(cTabela) + "_FILIAL"
        FieldPut(FieldPos(cCampo),asrFilProc[nX])
        For nY := 1 To Len(aHeader)
            cCampo := Alltrim(aHeader[nY])
            If !( "_FILIAL" $ PadR(aHeader[nY],10) )
               If aHeader[nY] <> "RJ_SALARIO" .Or. ( aHeader[nY] == "RJ_SALARIO" .And. lReplSal )
                  FieldPut(FieldPos(cCampo),aDados[nY])
               EndIf
            EndIf
         Next nY
         // Grava o Campo Memo dos Requisitos da Função
         MSMM(RJ_DESCREQ,,,cConMemo,1,,,"SRJ","RJ_DESCREQ")
        MsUnlock()
    EndIf
Next nX

// Restaura a Posição do Registro Editado
&(cTabela)->(dbGoTo( nSvRecno ))

// Aviso de Processamento Concluído
cAviso := "O registro foi processado e replicado corretamente para todas as filiais!" + cEol
Aviso("ATENCAO",cAviso,{"Ok"},2)

RESTAREA( aOldTab )
RESTAREA( aOldAtu )

Return

/*
###################################################################################
##Programa    # fProcFilial     |Autor  | Adilson Silva      |Data | 09/05/2024  ##
###################################################################################
##Desc.       # Compara a Filial a Gravar com a Filial da Edição. Se For a Mesma ##
##            # Ignora o Processamento (Será Gravado Pela Própria Edição)        ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
################################################################################### 
*/

Static Function fProcFilial( cFilProc, cFilEdit )

Local nLenFil := 0
Local lRet    := .T.

// Verifica o Tamanho do Conteúdo do Campo Filial para Comparação na Pesquisa
nLenFil := Len(Alltrim(cFilProc))
lRet    := Alltrim(cFilProc) <> Left(cFilEdit,nLenFil)

Return( lRet )
