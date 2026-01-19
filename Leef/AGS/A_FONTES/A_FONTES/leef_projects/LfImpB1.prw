//{IX} ================================================================================
//{IX} 000022 = User Function LfImpB1()
//{IX} 000149 = static function saveb1(nX)
//{IX} 000184 = Static Function ValCp1() //Validação do Codigo
//{IX} 000202 = Static Function ValCp2() //Validação da DESCRICAO
//{IX} 000213 = Static Function ValCp3() //Validação do Do tipo
//{IX} 000229 = Static Function ValCp4() //Validação Local Padrão
//{IX} 000245 = Static Function ValCp5() //Validação do campo 5
//{IX} 000261 = Static Function ValCp6() //Validação do campo 6
//{IX} 000276 = Static Function ValCp7() //Validação do campo 7
//{IX} 000292 = Static Function ValCp8 //Validação do campo 8
//{IX} ================================================================================
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE 'PROTHEUS.CH'
#DEFINE ENTER chr(13) + chr(10)
User Function LfImpB1()
   Local nX
   private aB1dados  := {} //Array que guarda o dado da execauto
   private aTabela  := {} //Array que vai a tabela inteira de produtos
   Private cLFVal  := '' //Texto da validação dos dados
   Private lContinua := .T. //Logico que sai do laço do documento
   PRIVATE cLFValAc  := '' //erros acumulados
   Private nLinha  := 1 //Numero da linha
   PRIVATE cLine   := '' //Texto da linha
   //variáveis referente aos campos das tabelas
   Private cCOD  :='' //Variável que guarda o Codigo
   Private cDESC  :=''    //Variável que guarda o Descrição
   Private cTIPO  :=''    //Variável que guarda o Tipo
   Private cLOCPAD  :=''    //Variável que guarda o Estoque
   Private cGRUPO  :=''    //Variável que guarda o Grupo
   Private nPESOL  :=0     //Variável que guarda o Peso Liquido
   Private nPESOB  :=0     //Variável que guarda o Peso Bruto
   PRIVaTE cUM   :=''    //Variável que guarda o Tipo de unidade
   //Variáveis de Interface
   //PRIVATE cOrigem := 'C:\leef\Cadastro em Lote.csv'//Variável de teste do arquivo
   PRIVATE cTxtOk  := '' //Agrupa os textos com produtos OK
   PRIVATE cTxtErr := '' //Agrupa os textos com produtos com erro
   //Bloco que carrega o arquivo
   cArqImp := cGetFile("Arquivo .CSV |*.CSV","Selecione o Arquivo CSV",0,"",.T.,GETF_LOCALFLOPPY + GETF_LOCALHARD + GETF_NETWORKDRIVE)
   nHandle := FT_FUse(cArqImp)
   if nHandle = -1
      MsgAlert("O arquivo " + cArqImp + " nao pode ser aberto! Verifique os parametros.","Atencao!")
      return .t.
   endif
   // Fim do Bloco que carrega o arquivo
   FT_FGoTop() // Vai pro primeiro registro do arquivo
   FT_FSKIP() // Retira o primeiro registro que é a descricao das colunas
   //Percorre o arquivo
   do While !FT_FEOF() .and. lContinua
      //Vai percorrer esta linha do arquivo
      lContinua  := .T.
      cLine   := FT_FReadLn()
      nLinha++
      //Este bloco é necessário pois se não houver informação em algum dos itens,
      //ele se perde no montar o array e ignora uma das colunas
      //Então se adiciona dos
      do while ";;" $ cline
         cline:=strtran(cline,";;","; ;")
      enddo
      aLinha:=StrToKArr(cLine,";")
      //Coloca os conteúdos nas variáveis que irão receber os valores
      If len(aLinha) >= 6 //Se não tem a quantidade certa de linhas interrompe
         cCOD   :=Upper(alltrim(aLinha[1]))
         cDESC  :=Upper(alltrim(aLinha[2]))
         cTIPO  :=Upper(alltrim(aLinha[3]))
         cLOCPAD:=Upper(alltrim(aLinha[4]))
         cGRUPO :=Upper(alltrim(aLinha[5]))
         cUM    :=Upper(alltrim(aLinha[6]))
         nPESOL :=If(len(aLinha)>=7,alltrim(aLinha[7]),0)
         nPESOB :=If(len(aLinha)>=8,alltrim(aLinha[8]),0)
      Else
         cCOD   :=''
         cDESC  :=''
         cTIPO  :='' //limpa os valores e das variáveis pra não continuar a rotina
         cLOCPAD:=''
         cGRUPO :=''
         nPESOL :=0
         nPESOB :=0
         cUM    :=''
         lcontinua := .F.
      EndIf
      //Bloco de validação
      If lcontinua //Valida o primeiro campo (CODIGO) e depois valida os demais
         if len(cCod)>2
            cLFVal := ValCp1() //Validação do código
         endif
         If Empty(cLFVal) //Se tudo estiver OK com a linha e o codigo do produto não existir na base
            cLFVal += ValCp2()// Validação do Descrição
            cLFVal += ValCp3()// Validação do Tipo
            cLFVal += ValCp4()// Validação do Estoque
            cLFVal += ValCp5()// Validação do Grupo
            cLFVal += ValCp6()// Validação do Peso Liquido
            cLFVal += ValCp7()// Validação do Peso Bruto
            cLFVal += ValCp8()// Validação do Tipo de unidade
         EndIf
      EndIf
      If lContinua
         If empty(cLFVal)
            aadd(aTabela,{cCOD,cDESC,cTIPO,cLOCPAD,cGRUPO,nPESOL,nPESOB,cUM})
         Else
            cLFValAc += cLFVal
         EndIf
      EndIf
      cLFVal:= ''
      FT_FSKIP()
   End
   //Verifica se todos os itens deram certo !
   If Empty(cLFValAc)
      lInclui := .T.
   Else
      msginfo('Os seguintes itens geraram divergencia no arquivo' + ENTER + cLFValAc,'Atenção!')
      lInclui := .F.
   Endif
   //Bloco que realiza a inclusão!
   If lInclui
      If len(aTabela) > 0
         //Chama o MSExecAuto
         For nX :=1 to  len(aTabela)
            saveb1(nX)
         Next
      Else
         Msginfo('Nenhum item pode ser importado ','Atenção!')
      EndIf
   EndIf
   //Erro critico, pois passou pelas validações !
   If !empty(cTxtERR)
      MSGINFO("ATENÇÃO OS SEGUINTES ITENS NÃO FORAM ADICIONADOS, FAVOR VERIFICAR OS MESMOS, NA DÚVIDA ENTRAR EM CONTATO COM O SUPORTE!" + ENTER + cTxtERR ,'!! ATENÇÃO !!!')
   EndIf
   //Tela final com o log(ou não) dos produtos.
   If !Empty(cTxtOk)
      If MsgYesNo('Deseja verificar o log de itens incluídos ?')
         MsgInfo('Os seguintes itens foram incluídos com êxito!' + ENTER + cTxtOk)
      EndIf
   EndIf
Return
///*saveb1(nX)
//Função que GRAVA um registro da tabela na SB1
//nX - Parametro que define a linha do array aTABELA
//*/
static function saveb1(nX)
   Local lRet   := .T.  //Retorno logico
   local cCod   := ""
   PRIVATE lMsErroAuto := .F. //Logico que define se deu erro
   //
   if len(aTabela[nX][1])==2
      cCod:=Gatb1pfx(aTabela[nX][1])    // chamado 47740 - machado
   else
      cCod:=aTabela[nX][1]   
   endif   
   //
   //Cria o array e inclui
   aB1dados := {;
   {"B1_FILIAL" ,xFilial("SB1") ,NIL},; //Filial corrente
   {"B1_COD"    ,cCod ,NIL},;
   {"B1_DESC"   ,aTabela[nX][2] ,NIL},;
   {"B1_TIPO"   ,aTabela[nX][3] ,Nil},;
   {"B1_LOCPAD" ,aTabela[nX][4] ,Nil},;
   {"B1_GRUPO"  ,aTabela[nX][5] ,Nil},;
   {"B1_PESO"   ,aTabela[nX][6] ,Nil},;
   {"B1_PESBRU" ,aTabela[nX][7] ,Nil},;
   {"B1_UM"     ,aTabela[nX][8] ,Nil};
   }
   MSExecAuto({|x,y| Mata010(x,y)},aB1dados,3)
   //Valida se deu erro (preparado para isblind)
   If lMsErroAuto
      If Isblind()
         conout(MostraErro())
         conout('não foi possível adicionar o item ' + aTabela[nX][1] + ' - ' + aTabela[nX][2])
         cLFVal += aTabela[nX][1] + ' - ' + aTabela[nX][2] + ENTER //grava codigos com erro
      Else
         MostraErro()
      EndIf
      cTxtErr +=  aTabela[nX][1] + ' - ' + aTabela[nX][2] + ENTER
      lRet := .F.
   Else
      conout('Gravado o produto' + aTabela[nX][1] + ' - ' + aTabela[nX][2])
      cTxtOk +=  aTabela[nX][1] + ' - ' + aTabela[nX][2] + ENTER
      //alert( 'Gravado o produto' + aTabela[nX][1] + ' - ' + aTabela[nX][2])
      lRet := .T.
   Endif
return lRet
///*Validação do campo 1*/
Static Function ValCp1() //Validação do Codigo
   Local cLFVal1 := ''
   Local nX
   If valtype(cCOD) = 'C' .and. lContinua
      dbselectarea("SB1");dbsetorder(1)
      If  dbseek(xfilial('SB1')+PadR(cCod, TamSX3("B1_COD")[01]),.T.)
         cLFVal1 += '   Produto já existente ' + cCOD + ENTER
      EndIf
   else
      cLFVal1 += '   Tipo de dado incorreto na tabela. Registro na linha ' + cvaltochar(nLinha) + ' do arquivo'
   EndIf
   for nX:=1 to len(aTabela)
      if alltrim(cCOD) == alltrim(aTabela[nX][1])
         cLFVal1 := '  O produto ' + cCOD + ' está duplicado dentro do arquivo, na linha ' + cValtochar(nLinha)
         exit
      EndIf
   Next nX
Return cLFVal1
///*Validação do campo 2*/
Static Function ValCp2() //Validação da DESCRICAO
   Local cLFVal2 := ''
   If valtype(cDESC) = 'C'
      If Empty(cDesc)
         cLFVal2 += '   Descrição do item ' + cCOD + ' está em branco' + ENTER
      EndIf
   else
      cLFVal2 += '   Tipo de dado incorreto na tabela. Item ' + cCOD + " campo descrição."+ ENTER
   EndIf
Return cLFVal2
///*Validação do campo 3*/
Static Function ValCp3() //Validação do Do tipo
   Local cLFVal3:= ''
   If valtype(cTIPO) = 'C'
      If Empty(cTIPO)
         cLFVal3 += '   O campo tipo do item ' + cCOD + ' está em branco' + ENTER
      Else
         dbselectarea("SX5");dbsetorder(1)
         If  !dbseek(xfilial('SX5')+'02'+PadR(cTipo, TamSX3("B1_TIPO")[01]),.T.)
            cLFVal3 += '   Tipo ' + cTIPO + ' do item ' + cCOD + ' é inválido ' + ENTER
         EndIf
      EndIf
   else
      cLFVal3 += '   Tipo de dado incorreto na tabela. Item ' + cCOD + ' Campo TIPO' +  ENTER
   EndIf
Return cLFVal3
///*Validação do campo 4*/
Static Function ValCp4() //Validação Local Padrão
   Local cLFVal4:= ''
   If valtype(cLOCPAD) = 'C'
      If Empty(cLOCPAD)
         cLFVal4 += '   Armazem do item ' + cCOD + ' está em branco' + ENTER
      Else
         dbselectarea('NNR');dbsetorder(1)
         If  !dbseek(xfilial('NNR')+PadR(cLOCPAD, TamSX3("B1_LOCPAD")[01]),.T.)
            cLFVal4 += '   Armazem ' + cLOCPAD + ' do item ' + cCOD + ' é inválido ' + ENTER
         EndIf
      EndIf
   else
      cLFVal4 += '   Tipo de dado incorreto na tabela. Item ' + cCOD + ' Campo Armazem' +  ENTER
   EndIf
Return cLFVal4
///*Validação do campo 5*/
Static Function ValCp5() //Validação do campo 5
   Local cLFVal5:= ''
   If valtype(cGRUPO) = 'C'
      If Empty(cGRUPO)
         cLFVal5 += '   Grupo do item ' + cCOD + ' está em branco' + ENTER
      Else
         dbselectarea("SBM");dbsetorder(1)
         If  !dbseek(xfilial('SBM')+PadR(cGrupo, TamSX3("B1_GRUPO")[01]),.T.)
            cLFVal5 += '   Grupo ' + cGrupo + ' do item ' + cCOD + ' é inválido ' + ENTER
         EndIf
      EndIf
   else
      cLFVal5 += '   Tipo de dado incorreto na tabela. Item ' + cCOD + " campo grupo" + ENTER
   EndIf
Return cLFVal5
///*Validação do campo 6*/
Static Function ValCp6() //Validação do campo 6
   Local cLFVal6:= ''
   If valtype(nPESOL) = 'C'
      nPESOL:=strtran(nPESOL,",",".")
      nPESOL:= val(nPESOL)
   EndIf
   If valtype(nPESOL) = 'N'
      If nPESOL < 0
         cLFVal6 += '   Peso líquido do item ' + cCOD + ' inválido' + ENTER
      EndIf
   else
      cLFVal6 += '   Tipo de dado incorreto na tabela. Item ' + cCOD + " campo Pelo liquido" +  ENTER
   EndIf
Return cLFVal6
///*Validação do campo 7*/
Static Function ValCp7() //Validação do campo 7
   Local cLFVal7:= ''
   //Valida campo 7 peso bruto
   If valtype(nPESOB) = 'C'
      nPESOB:=strtran(nPESOB,",",".")
      nPESOB:= val(nPESOB)
   EndIf
   If valtype(nPESOB) = 'N'
      If nPESOB < 0
         cLFVal7 += '   Peso Bruto do item ' + cCOD + ' inválido' + " campo Pelo Brutp" + ENTER
      EndIf
   else
      cLFVal7 += '   Tipo de dado incorreto na tabela. Item ' + cCOD + ENTER
   EndIf
Return cLFVal7
///*Validação do campo 8*/
Static Function ValCp8 //Validação do campo 8
   Local cLFVal8:= ''
   If valtype(cUM) = 'C'
      If Empty(cUM)
         cLFVal8 += '   Unidade de Medida do item "' + cCOD + '" está em branco' + ENTER
      Else
         dbselectarea("SAH");dbsetorder(1)
         If  !dbseek(xfilial('SAH')+PadR(cUM, TamSX3("B1_UM")[01]),.T.)
            cLFVal8 += '   Unidade de medida ' + cUM + ' do item ' + cCOD + ' é inválido ' + ENTER
         EndIf
      EndIf
   else
      cLFVal8 += '   Tipo de dado incorreto na tabela. Item ' + cCOD + " campo UM" +ENTER
   EndIf
Return cLFVal8
