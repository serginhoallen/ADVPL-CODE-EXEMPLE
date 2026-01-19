#Include "Protheus.ch"
#Include "TOTVS.ch"
#include "jpeg.ch"    
#INCLUDE "topconn.ch"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "rwmake.ch"
#include "topconn.ch"
#include "fileio.ch"
#INCLUDE "TbiConn.ch"

#define SW_HIDE             0 // Escondido
#define SW_SHOWNORMAL       1 // Normal
#define SW_NORMAL           1 // Normal
#define SW_SHOWMINIMIZED    2 // Minimizada
#define SW_SHOWMAXIMIZED    3 // Maximizada
#define SW_MAXIMIZE         3 // Maximizada
#define SW_SHOWNOACTIVATE   4 // Na Ativação
#define SW_SHOW             5 // Mostra na posição mais recente da janela
#define SW_MINIMIZE         6 // Minimizada
#define SW_SHOWMINNOACTIVE  7 // Minimizada
#define SW_SHOWNA           8 // Esconde a barra de tarefas
#define SW_RESTORE          9 // Restaura a posição anterior
#define SW_SHOWDEFAULT      10// Posição padrão da aplicação
#define SW_FORCEMINIMIZE    11// Força minimização independente da aplicação executada
#define SW_MAX              11// Maximizada


// #######################################################
// Função que gera o XML das notas fiscais selecionadas ##
// #######################################################
User Function GERAXMLNFSE(cDoc, cSerie, lWs )

   Local nContar     := 0
   Local lTemMarcado := .F.
   Local cCaminho    := ""
   Local cString     := ""
   Local kChave      := ""    
   Local cComnado    := ""
   Local nTimeOut    := 0
   Local aHeadOut    := {}
   Local cHeadRet    := ""
   Local sPostRet    := Nil
   Local cUrl        := ""
   Local nTentativas := 0
   Local cSTIM       := 15000000   
   Local cFileName   := ""
   
   //DEFAULT cDoc:=""
   //DEFAULT cSerie:=""
   //DEFAULT lWs:=.F.

   /*
   For nContar = 1 to Len(aLista)
       If aLista[nContar,01] == .T.
          lTemMarcado := .T.
          Exit
       Endif
   Next nContar*/       
                               
   // ###############################################################################################
   // Verifica se existe a pasta TAXADOLAR no equipamento do usuário. Caso não exista, será criada ##
   // ###############################################################################################
   If !ExistDir( "\workflow\wsfatura\xml" )
   	  MAKEDIR('\workflow')
	  MAKEDIR('\workflow\wsfatura')
	  MAKEDIR('\workflow\wsfatura\xml')
      //nRet := MakeDir( "C:\RETASSTERCA" )
   Endif

   // ###############################################
   // Prepara a Chave da Entidade a ser pesquisada ##
   // ###############################################
   /*
   Do Case
      Case cEmpAnt == "01" .And. Alltrim(cFilAnt) == "01"
           kChave := "000001"
      Case cEmpAnt == "01" .And. Alltrim(cFilAnt) == "02"
           kChave := "000002"
      Case cEmpAnt == "01" .And. Alltrim(cFilAnt) == "03"
           kChave := "000003"
      Case cEmpAnt == "01" .And. Alltrim(cFilAnt) == "05"
           kChave := "000011"
      Case cEmpAnt == "01" .And. Alltrim(cFilAnt) == "06"
           kChave := "000010"
      Case cEmpAnt == "02" .And. cFilAnt == "01"
           kChave := "000004"
      Case cEmpAnt == "03" .And. cFilAnt == "01"
           kChave := "000009"
      Case cEmpAnt == "04" .And. cFilAnt == "01"
           kChave := "000013"
   EndCase */          

   // ############################################
   // Gera o XML das notas fiscais selecionadas ##
   // ############################################
   //For nContar = 1 to Len(aLista)
 
       // ###################################################################
       // Captura os dados para elaboração do XML do documento selecionado ##
       // ###################################################################
       If Select("T_GERAXML") > 0
          T_GERAXML->( dbCloseArea() )
       EndIf

       /*cSql := ""
       cSql := "SELECT DISTINCT F2_DOC,"                                                   + CHR(13)
       cSql += "       F2_SERIE  , "                                                       + CHR(13)
       cSql += "       F2_FILIAL , "                                                       + CHR(13)
       cSql += "       F2_CLIENTE, "                                                       + CHR(13)
       cSql += "       F2_LOJA   , "                                                       + CHR(13)
       cSql += "       F2_EMISSAO, "                                                       + CHR(13)
       cSql += "       F2_VALBRUT, "                                                       + CHR(13)
       cSql += "       F2_HORA   , "                                                       + CHR(13)
       cSql += "       A1_EMAIL  , "                                                       + CHR(13)
       cSql += "       SPED.R_E_C_N_O_ AS REG_XML,"                                        + CHR(13)
       cSql += "       CONVERT(VARCHAR(8000),CONVERT(BINARY(8000),XML_ERP)) as XML_ERP"  + CHR(13)
       cSql += "   FROM " + RetSqlName("SF2") + " AS SF2,"                                 + CHR(13)

       cSql += "        ZENTSS..SPED051 AS SPED, "                               + CHR(13)

       cSql += "        " + RetSqlName("SC5") + " AS SC5,"                                 + CHR(13)
       cSql += "        " + RetSqlName("SA1") + " AS SA1 "                                 + CHR(13)
       //cSql += " WHERE F2_CHVNFE        <> '' "                                            + CHR(13)
       //cSql += "   AND F2_TIPO           = 'N'"                                            + CHR(13) 
       cSql += "   WHERE F2_TIPO           = 'N'"                                            + CHR(13)
       cSql += "   AND F2_NFELETR = NFSE "                                         + CHR(13)
       cSql += "   AND F2_FILIAL         = C5_FILIAL "                                     + CHR(13)
       cSql += "   AND F2_DOC            = C5_NOTA   "                                     + CHR(13)
       cSql += "   AND F2_SERIE          = C5_SERIE  "                                     + CHR(13)
       cSql += "   AND A1_COD            = F2_CLIENTE"                                     + CHR(13)
       cSql += "   AND A1_LOJA           = F2_LOJA   "                                     + CHR(13)
       cSql += "   AND NFSE_PROT         <> '' "                                            + CHR(13)
       cSql += "   AND F2_DOC            = '" + Alltrim(cDoc) + "'"          + CHR(13)
       cSql += "   AND F2_SERIE          = '" + Alltrim(cSerie) + "'"          + CHR(13)
       cSql += "   AND F2_FILIAL         = '" + xFilial("SF2")            + "'"          + CHR(13)
       cSql += "   AND SF2.D_E_L_E_T_   <> '*'"                                            + CHR(13)
       cSql += "   AND SPED.D_E_L_E_T_  <> '*'"                                            + CHR(13)
       cSql += "   AND SPED.ID_ENT       = '000005'"          + CHR(13)
       cSql += "   AND SC5.D_E_L_E_T_   <> '*'"                                            + CHR(13)
       cSql += "   AND SA1.D_E_L_E_T_   <> '*'"                                            + CHR(13)
       cSql += "   ORDER BY F2_EMISSAO DESC   "                                            + CHR(13)*/
       cSql := "SELECT CONVERT(VARCHAR(8000),CONVERT(BINARY(8000),XML_ERP)) as XML_ERP "
       cSql += "FROM ZENTSS..SPED051 AS SPED WHERE NFSE_PROT <> '' "
       cSql += "AND SPED.NFSE_ID = '"+AllTrim(cSerie)+Alltrim(cDoc)+"' "
       cSql += "AND SPED.D_E_L_E_T_  = ' ' "
       cSql += "AND SPED.ID_ENT       = '000005'"
	
       cSql := ChangeQuery( cSql )
       dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_GERAXML", .T., .T. )
                                                
       // ######################################
       // Cria o XML do Documento selecionado ##
       // ######################################
       cFileName := "XML_" + Alltrim(cDoc) + "_" + Alltrim(cSerie) + "_" + Alltrim(xFilial("SF2"))
       cCaminho := "\workflow\wsfatura\xml\XML_" + Alltrim(cDoc) + "_" + Alltrim(cSerie) + "_" + Alltrim(xFilial("SF2")) + ".XML"
		IF FILE(cCaminho)
			If FERASE(cCaminho) == -1
				conout('arquivo existia mas não conseguiu ser apagado: '+cFilename)
			Else
			    conout('Arquivo deletado com sucesso: '+cFilename)
			Endif
		EndIf
       cString := ""
       //cString := cString + '<?xml version="1.0" encoding="UTF-8"?>'
       //cString := cString + '<nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" versao="3.10">'
       //cString := cString + kAssinatura
       cString := cString + Alltrim(T_GERAXML->XML_ERP)
       //cString := cString + '</nfeProc>'

       // #################################################
       // Salva o arquivo XML da nota fisdcal pesquisada ##
       // ################################################# 
       nHdl := fCreate(cCaminho)
       fWrite (nHdl, cString ) 
       fClose(nHdl)
       
   //Next nContar    
       
   // ############################################
   // Atualiza o grid da tela para visualização ##
   // ############################################
   //xPdqNFTicket()
   If lWs
   	Return cFileName 
   EndIf

Return (.T.)
