#Include 'Protheus.ch'

/**
     * 
     * @author      Daniel Scheeren
     * @copyright   DWT 
     * @name        DWPCOM03
     * @param       Nenhumadmin	
     * @return           @Bolean
     * @date        19/05/2016
     * @modulo      @COMPRAS
     * @description 
     * Roda todos os programas de atualização de Integração(Download xml Sefaz - envio para o protheus) por Menu
     * 
     **@atualizacoes  
     ****@authorAtt      
     ****@dateAtt        
     ****@descriptionAtt 
     */
     
User Function DWPCOM03()

	
	U_DWPCOM01()	//Baixa Resumos, manifesta e baixa XML's
	
	U_RECMAIL()		//Baixa CTe's do E-mail
	
	U_POSTCTE()	//Envia XML's para WebService
	
	U_GETXML()		//Envia XML para o Protheus
	
	MsgAlert("Atualização finalizada!")

Return

