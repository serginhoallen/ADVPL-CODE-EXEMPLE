#Include 'Protheus.ch'

/**
     * 
     * @author      Daniel Scheeren
     * @copyright   DWT 
     * @name        DWPCOM01
     * @param       Nenhum
     * @return           @Bolean
     * @date        13/05/2016
     * @modulo      @COMPRAS
     * @description 
     * Programa que baixa resumos, manifesta e efetua download das NFe do Sefaz
     * 
     **@atualizacoes  
     ****@authorAtt      
     ****@dateAtt        
     ****@descriptionAtt 
     */
     
User Function DWPCOM01()
	
	Local sHost		:=  "http://172.16.1.249:8181"  	  //ENDEREÇO
	Local aCNPJ := {"87831020000192"}	//Diwibom
	
	if	IsBlind()
		RpcSetType( 3 )
		RPCSetEnv("01","00",,,"COM",,)
	Endif
	
	GETDEST(sHost, aCNPJ)	//Baixa resumos
	
	MANIFEST(sHost, aCNPJ) //Manifesta notas
	
	DOWNLOAD(sHost, aCNPJ)	//Download das notas
	
	If isBlind()
		RpcClearEnv()
	Endif
	
Return


//DOWNLOAD RESUMOS
Static Function GETDEST(sHost, aCNPJ)
	
	PRIVATE   aHeader  :=  {}
	PRIVATE  _RetHTTP
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â MONTA CABEÇALHO DO GET  Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	AADD(aHeader,"Content-Type:application/json" )
	AADD(aHeader,"Cache-Control:no-cache")
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â INICIALIZANDO A CLASSE REST      Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	oRClient  :=  FWRest():New( sHost )
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â SETA O CAMINHO DO GET        Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	oRClient:setPath("/Flex/assets/libs-ext/NFePHP/vendor/nfephp-org/"+aCNPJ[1]+"/scripts/GET_DEST_NFe.php")
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â REALIZA O GET           Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	
	IF oRClient:Get(aHeader)
		_RetHTTP := oRClient:GetResult()
		Conout("Resumo")
		Conout("Entrou: "+_RetHTTP)
	Else
		_RetHTTP := oRClient:GetLastError()
		Conout("Erro: "+_RetHTTP)
	EndIf
	
Return

//MANIFESTA
Static Function MANIFEST(sHost, aCNPJ)
	
	PRIVATE   aHeader  :=  {}
	PRIVATE  _RetHTTP
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â MONTA CABEÇALHO DO GET  Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	AADD(aHeader,"Content-Type:application/json" )
	AADD(aHeader,"Cache-Control:no-cache")
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â INICIALIZANDO A CLASSE REST      Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	oRClient  :=  FWRest():New( sHost )
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â SETA O CAMINHO DO GET        Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	oRClient:setPath("/Flex/assets/libs-ext/NFePHP/vendor/nfephp-org/"+aCNPJ[1]+"/scripts/ManifestaAut.php")
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â REALIZA O GET           Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	
	IF oRClient:Get(aHeader)
		_RetHTTP := oRClient:GetResult()
		Conout("Manifestou")
		Conout("Entrou "+_RetHTTP)
	Else
		_RetHTTP := oRClient:GetLastError()
		Conout("Erro "+_RetHTTP)
	EndIf
	
Return

//DOWNLOAD
Static Function DOWNLOAD(sHost, aCNPJ)
	
	PRIVATE   aHeader  :=  {}
	PRIVATE  _RetHTTP
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â MONTA CABEÇALHO DO GET  Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	AADD(aHeader,"Content-Type:application/json" )
	AADD(aHeader,"Cache-Control:no-cache")
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â INICIALIZANDO A CLASSE REST      Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	oRClient  :=  FWRest():New( sHost )
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â SETA O CAMINHO DO GET        Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	oRClient:setPath("/Flex/assets/libs-ext/NFePHP/vendor/nfephp-org/"+aCNPJ[1]+"/scripts/D_AUT_NFe.php")
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â REALIZA O GET           Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	
	IF oRClient:Get(aHeader)
		_RetHTTP := oRClient:GetResult()
		Conout("Download")
		Conout("Entrou "+_RetHTTP)
	Else
		_RetHTTP := oRClient:GetLastError()
		Conout("Erro "+_RetHTTP)
	EndIf
	
Return

