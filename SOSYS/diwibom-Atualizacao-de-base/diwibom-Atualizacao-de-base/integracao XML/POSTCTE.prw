#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TOTVS.CH"
                  

/*
   =========================================================== 
   = FUNCAO CRIADA PARA VERIFICAR O DIRETORIO E VER SE TEM   =
   = CTE PARA ENVIAR PARA O WEBSERVICE, E JA ENVIA PARA O    =
   = WEBSERVICE                                              =
   ===========================================================
*/
USER FUNCTION POSTCTE()

	LOCAL  	CompToken	:=   	ALLTRIM( GETMV( "DW_CMPTOKE" ) ) //COMPANY TOKEN
    LOCAL 	AppToken	:= 	 	ALLTRIM( GETMV( "DW_APPTOKE" ) ) //APLICATION TOKEN          	
    LOCAL 	sHost		:=   	"http://172.16.1.249:8181"  	 //ENDEREÇO INTEGRACAO
	LOCAL 	i
	LOCAL   cCNPJ		:=		"87831020000192"
	//LOCAL   cLocalPath  :=      "\\172.16.1.249\totvs\ERP\Protheus11_teste\Protheus_Data\integracao\XML\"
	//LOCAL   cLocalImp   :=      "\\172.16.1.249\totvs\ERP\Protheus11_teste\Protheus_Data\integracao\XML_IMPORTADOS\"
	//LOCAL   cLocalRej   :=      "\\172.16.1.249\totvs\ERP\Protheus11_teste\Protheus_Data\integracao\XML_REJEITADOS\"
	//LOCAL   cLocalPath  :=      "C:\xampp\htdocs\Flex\assets\files\XML\"+cCNPJ+"\"
	//LOCAL   cLocalImp   :=      "C:\xampp\htdocs\Flex\assets\files\IMPORTADOS\"+cCNPJ+"\"
	//LOCAL   cLocalRej   :=      "C:\xampp\htdocs\Flex\assets\files\REJEITADAS\"+cCNPJ+"\"
	LOCAL   cLocalPath  :=      "\\172.16.1.249\files\XML\"+cCNPJ+"\"
	LOCAL   cLocalImp   :=      "\\172.16.1.249\files\IMPORTADOS\"+cCNPJ+"\"
	LOCAL   cLocalRej   :=      "\\172.16.1.249\files\REJEITADAS\"+cCNPJ+"\"
    
	PRIVATE	aArqs     	:= 		{}
	PRIVATE aArqDir   	:= 		{}
	//PRIVATE	cServPath   := 		"C:\xampp\htdocs\Flex\assets\files\XML\"+cCNPJ+"\"
	PRIVATE	cServPath   := 		"\\172.16.1.249\files\XML\"+cCNPJ+"\"
	
	aArqDir := DIRECTORY( cServPath + "*.xml")
	

	IF	LEN( aArqDir ) > 0 
		FOR i:=1 TO LEN( aArqDir )
			U_POSTWSDWT( sHost, CompToken, AppToken, cLocalPath + aArqDir[i][1], cLocalImp, cLocalRej )
		NEXT i
    ENDIF
	
	
RETURN (.T.)
      


USER FUNCTION POSTWSDWT( sHost, CompToken, AppToken, cArqName, cLocalImp, cLocalRej )

	LOCAL	aHeader 	:=  {}
	LOCAL	RetHTTP	       
	LOCAL   sXml  		:= ""
			nCodResult  := 0   
			oRetorno    := {}        
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ	
	//Â	MONTA CABEÇALHO DO POST	 				Â 
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	AADD(aHeader,"CompanyToken:" + CompToken ) 
	AADD(aHeader,"ApplicationToken:" + AppToken )
	AADD(aHeader,"Content-Type:application/json" ) 	
	AADD(aHeader,"Cache-Control:no-cache")
	
	                                          
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â PEGA O CONTEUDO DO XML					Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	IF FILE( cArqName )
		
		/*If !ExistDir("C:/temp/xml/")
			MakeDir("C:/temp/xml/")
		EndIf
		
		If !CpyS2T(cArqName, "C:/temp/xml/", .T.)
			AvCpyFile(cArqName, "C:/temp/xml/")
		EndIf
		
		If File("C:/temp/xml/"+ SubStr(cArqName, LEN( cArqName )-48))*/
			
		bArq = FOPEN( cArqName, 1 )//"C:/temp/xml/"+ SubStr(cArqName, LEN( cArqName )-48) , 1)     //Abre arquivo - apenas gravação
		FREAD( bArq,   sXml  ,  614400 )   //Lê arquivo salvando dados lidos na variavel, define bytes a serem lidos
        FCLOSE( bArq )
	    /*Else
	    	Return
	    EndIf*/
	ENDIF
	
	
	//TIRA AS ASPAS DO XML 
	sXml   := StrTran( sXml , '"', "'")  
	sXml   := StrTran( sXml , Chr(13) + Chr(10)  ,  ""  )
	sJson  := '{"Str_XML":"'+sXml+'"}'   
	
    //ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
    //Â INICIALIZANDO A CLASSE REST 		   Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ                          
 	oRClient 	:= FWRest():New( sHost )
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ                           
    //Â SETA O CAMINHO DO POST 				   Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ    	    
	oRClient:setPath("/wsdwt/")
	oRClient:SetPostParams( sJson )
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
    //Â REALIZA O POST 				 		   Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ 
	  
	IF oRClient:Post(aHeader)
		//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	    //Â SECESSO						 		   Â
		//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ    
		
		//Pega código do resultado da importação
		_RetHTTP := oRClient:GetResult()
		
		//Conout(_RetHTTP)
		
		//Lê código de erro para ser tratado
		IF FWJsonDeserialize(  _RetHTTP  ,@oRetorno )
			nCodResult := oRetorno:COD_RETURN

			/*
			Códigos de erro
			101 = A string enviada nao e uma string de NFe ou CTe Valida!
			102 = Versao de NFe/Cte nao suportada pelo webservice!
			103 = Chave ja cadastrada! (CTe)
			104 = Empresa nao encontrada!
			105 = Falha ao cadastrar cabecalho da NFe/CTe!
			106 = NFe/CTe cadastrada com sucesso!
			107 = Falha ao cadastrar produtos da NFe!/servicos da CTe!
			108 = NFe ja cadastrada!
			109 = A string enviada nao e uma string de NFe ou CTe Valida!
			
			*/
			
			//Trata arquivo conforme código de retorno
			IF nCodResult == '106'                
				//Copia arquivo para pasta Importadas            
				sString   := 	SUBSTR( cArqName, LEN( cArqName )-35, LEN( cArqName ) )
				IF __CopyFile( cArqName,  cLocalImp  + STRTRAN( strtran( sString, ".","") + strtran( time(), ":",""), "\","")  + ".xml"   ) 
					//Apaga arquivo da pasta de origem
			     	FERASE( cArqName )
		   		ENDIF
		   	ELSEIF nCodResult == '108'
		   		//Somente apaga arquivo
		   		FERASE( cArqName )
		   	ELSE
		   		//Rejeições  
		   		sString   := 	SUBSTR( cArqName, LEN( cArqName )-35, LEN( cArqName ) )
				__CopyFile( cArqName,  cLocalRej  + STRTRAN( strtran( sString, ".","") + strtran( time(), ":",""), "\","")  + ".xml"   ) 
				FERASE( cArqName )
			ENDIF
			
		ELSE
			//Não deserializa json - Rejeições
			Conout("Não deserializou")
			sString   := 	SUBSTR( cArqName, LEN( cArqName )-35, LEN( cArqName ) )
			__CopyFile( cArqName,  cLocalRej  + STRTRAN( strtran( sString, ".","") + strtran( time(), ":",""), "\","")  + ".xml"   ) 
			FERASE( cArqName )
			
		ENDIF
	ELSE
		//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	    //Â ERROR					 	 		   Â
		//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ    
		_RetHTTP := oRClient:GetLastError()
		Conout("Erro: "+_RetHTTP)
		
		//Move arquivo para rejeitadas
		sString   := 	SUBSTR( cArqName, LEN( cArqName )-35, LEN( cArqName ) )
   		__CopyFile( cArqName,  cLocalRej  + STRTRAN( strtran( sString, ".","") + strtran( time(), ":",""), "\","")  + ".xml"   ) 
   		
		FERASE( cArqName )
		
	ENDIF 
	
RETURN

