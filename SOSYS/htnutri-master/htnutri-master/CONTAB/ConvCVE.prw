//{HT} ================================================================================
//{HT} 000024 = User Function ConvCVE()
//{HT} 000106 = Static function CriaSx1(cPerg)       //Cria Pergunta no SX1
//{HT} ================================================================================
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³ ConvCVE  ³ Autor ³ Mateus M. Ramos    ³ Data ³11/05/2015   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Converte arquivo SPED em .cve                           ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Clientes Leef Tecnologia                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³            ³        ³      ³                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
#include "rwmake.ch"
#include "protheus.ch"
#include "topconn.ch"
#DEFINE _OPC_cGETFILE ( GETF_RETDIRECTORY + GETF_LOCALHARD )
User Function ConvCVE()
   Local cTitulo1 := 'Selecione o arquivo'
   Local cExtens := 'Arquivo SPED'
   Local aLinhas := {}
   Local aArquiv := {}
   Local aQuebra := {}
   Local nLine  := 1
   Local cPerg:= Padr("CONVCVE",10) //Nome da pergunta
   CriaSX1(cPerg)     //Cria pergunta
   Pergunte(cPerg,.T.)    //Chama a pergunta
   //Primeira linha do arquivo .cve (nome das colunas da tabela CVN)
   AAdd(aArquiv,'CVN_FILIAL;CVN_CODPLA;CVN_DSCPLA;CVN_DTVIGI;CVN_DTVIGF;CVN_ENTREF;CVN_LINHA;CVN_CLASSE;CVN_CTASUP;CVN_NATCTA;CVN_TPUTIL;CVN_CTAREF;CVN_DSCCTA')
   cFileOpen := mv_par01  //Guarda caminho do arquivo L100
   FT_FUSE(cFileOpen)         //ABRIR
   FT_FGOTOP()                 //PONTO NO TOPO
   ProcRegua(FT_FLASTREC())    //QTOS REGISTROS LER
   FT_FSKIP()                  //Pula primeira linha do arquivo L100 (contem o nome das colunas no formato do software da receita)
   While !FT_FEOF()  //Enquanto não acabar o arquivo...
      IncProc()
      cBuffer := FT_FREADLN() //Lê a linha do arquivo
      cBuffer := strTran(cBuffer,'||','| |')     //Substitui || por | |, para não dar erro na função StrToKarr()
      aQuebra := StrToKarr(cBuffer,'|')   //Divide linha a cada | , guardando item no array aQuebra ex: StrToKarr('a|b|c','|') retorna ('a','b','c')
      AAdd(aLinhas,cBuffer)
      aLine := '  ;100;Plano Referencial  PJ em Geral          ;'              //Parte idêntica em todas as linhas
      aLine += SUBSTR(aQuebra[3],5,4)+SUBSTR(aQuebra[3],3,2)+SUBSTR(aQuebra[3],1,2) + ';'  //Data de Vigência Inicial
      aLine += IIF(Empty(aQuebra[4]),'',SUBSTR(aQuebra[4],5,4)+SUBSTR(aQuebra[4],3,2)+SUBSTR(aQuebra[4],1,2)) + ';' //Data Vigência Final
      aLine += '10;'                              //Código Identidade
      aLine += cValToChar(nLine) + ';'            //Linha do arquivo
      aLine += aQuebra[6] + ';' //Classe
      aLine += cValToChar(aQuebra[7]) + ';'  //Conta Sup
      aLine += cValToChar(aQuebra[9]) + ';'  //Natureza
      // aLine += aQuebra[6] + ';'      //Assintetico/sintetico
      aLine += 'A;'
      aLine += cValToChar(aQuebra[1]) + ';'   //Conta Ref
      aLine += aQuebra[2]       //Descrição
      AAdd(aArquiv,aLine)    //Adiciona linhas no array aArquiv
      FT_FSKIP()             //Pula linha do arquivo
      nLine++                //Pula contador de linhas
   EndDo
   cFileOpen2 := mv_par02     //Caminho do arquivo L300
   FT_FUSE(cFileOpen2)        //ABRIR
   FT_FGOTOP()                //PONTO NO TOPO
   ProcRegua(FT_FLASTREC())   //QTOS REGISTROS LER
   FT_FSKIP()
   While !FT_FEOF()
      IncProc()
      cBuffer := FT_FREADLN()
      cBuffer := strTran(cBuffer,'||','| |')
      aQuebra := StrToKarr(cBuffer,'|')
      AAdd(aLinhas,cBuffer)
      aLine := '  ;100;Plano Referencial  PJ em Geral          ;'              //Parte idêntica em todas as linhas
      aLine += SUBSTR(aQuebra[3],5,4)+SUBSTR(aQuebra[3],3,2)+SUBSTR(aQuebra[3],1,2) + ';'  //Data de Vigência Inicial
      aLine += IIF(Empty(aQuebra[4]),'',SUBSTR(aQuebra[4],5,4)+SUBSTR(aQuebra[4],3,2)+SUBSTR(aQuebra[4],1,2)) + ';' //Data Vigência Final
      aLine += '10;'                              //Código Identidade
      aLine += cValToChar(nLine) + ';'            //Linha do arquivo
      aLine += IIF(aQuebra[6]=='S','1','2') + ';' //Classe CORRIGIR !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
      aLine += cValToChar(aQuebra[7]) + ';'  //Conta Sup
      aLine += cValToChar(aQuebra[9]) + ';'  //Natureza
      aLine += aQuebra[6] + ';'      //Assintetico/sintetico
      aLine += cValToChar(aQuebra[1]) + ';'   //Conta Ref
      aLine += aQuebra[2]       //Descrição
      AAdd(aArquiv,aLine)
      FT_FSKIP()
      nLine++
   EndDo
   //Abre janela para escolher diretório onde arquivo será salvo
   cFile  := cGetFile('Arquivo CVE|*.cve','Escolha onde salvar',0,'C:\',.F.,GETF_LOCALFLOPPY+GETF_LOCALHARD,.F.)
   if !('.cve' $ cFile) //Assegura que o arquivo terá terminação .cve
      cFile += '.cve'
   endif
   nHandle := FCreate(cFile)
   If nHandle < 0
      msgalert("Erro durante criação do arquivo.")
   Else
      For nCont = 1 to len(aArquiv)
         FWrite(nHandle, aArquiv[nCont] + CRLF)      //Passa o array aArquiv para o arquivo cve
      Next
      FClose(nHandle)
      msgalert('Arquivo gerado em: ' + cFile)
   EndIf
Return
Static function CriaSx1(cPerg)       //Cria Pergunta no SX1
   local aHelp  := {}
   //            Texto do help em português        , inglês    , espanhol
   AAdd(aHelp, {{"Caminho do Arq. L100"   }, {"L100 File"}, {""}})
   AAdd(aHelp, {{"Caminho do Arq. L300"           }, {"L300 FIle"}, {""}})
   //Cria perguntas
   PutSX1(cPerg,"01","Arquivo L100" ,"","","mv_ch1","C", 80,0,0,"G","FILE(mv_par01)","","","","mv_par01","","","","","","","","","","","","","","","","",aHelp[1,1],aHelp[1,2],aHelp[1,3],"","","","","","","")
   PutSX1(cPerg,"02","Arquivo L300" ,"","","mv_ch2","C", 80,0,0,"G","FILE(mv_par02)","","","","mv_par02","","","","","","","","","","","","","","","","",aHelp[2,1],aHelp[2,2],aHelp[2,3],"","","","","","","")
Return
