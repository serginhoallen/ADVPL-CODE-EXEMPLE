#INCLUDE "APWIZARD.CH"


User Function AGCFGA02()

    Local   oWizard

 
    DEFINE WIZARD oWizard ;
        TITLE cXBuildXML+" - Assistente de configuração da Integração WMS Spark ";
        HEADER "Atenção";
        MESSAGE "Siga atentamente os passos para a configuração";
        TEXT aTexto[1] ;
        NEXT {|| .T.} ;
        FINISH {||.T.}

    CREATE PANEL oWizard  ;
        HEADER cXBuildXML+" - Passo 1-Assistente de configuração da Itegração WMS Spark";
        MESSAGE ""	;
        BACK {|| .T.} ;
        NEXT {|| IsMailReady(1,aParam)} ;
        PANEL
    
    ParamBox(aPerg,"Central XML",@aParam,,,,,,oWizard:oMPanel[2],"TESTE",.T.,.T.)


    CREATE PANEL oWizard  ;
        HEADER cXBuildXML+" - Passo 7-Assistente de configuração da Central NF-e";
        MESSAGE "";
        BACK {|| .T.} ;
        FINISH {|| lOk := .T.} ;
        PANEL
   // @ 010,010 GET aTexto[2] MEMO SIZE 270, 115 READONLY PIXEL OF oWizard:oMPanel[7]

    ACTIVATE WIZARD oWizard CENTERED


Return


Static Function sfVldWiz()


Return 
