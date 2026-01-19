#Include 'Protheus.ch'

/**
     * 
     * @author      Daniel Scheeren
     * @copyright   DWT 
     * @name        DWPCOM02
     * @param       Nenhum
     * @return           @Bolean
     * @date        13/05/2016
     * @modulo      @COMPRAS
     * @description 
     * Programa que envia XML baixados para WebService e envia do WebService para o Protheus
     * 
     **@atualizacoes  
     ****@authorAtt      
     ****@dateAtt        
     ****@descriptionAtt 
     */

User Function DWPCOM02()
	
	RpcSetType( 3 )
	RPCSetEnv("01","00",,,"COM",,)
	
	
	U_POSTCTE()		//Envia xml para banco de dados do WebService
	
	U_GETXML()		//Importa xml do banco de dados do WebService para tabelas auxiliares do Protheus ()
	
	
	RpcClearEnv()
	
Return

