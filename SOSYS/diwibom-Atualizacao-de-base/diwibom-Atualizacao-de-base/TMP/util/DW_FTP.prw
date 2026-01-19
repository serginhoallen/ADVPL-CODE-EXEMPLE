
#include 'totvs.ch'


//Classe para conectar e transferir arquivos em todos ftps da Diwibom

CLASS DW_FTP
	
	DATA oFTPHandle
	DATA sServer
	DATA cPass
	DATA cUser
	DATA cPasta
	DATA cPorta
	
	METHOD New() CONSTRUCTOR
	METHOD Envia ()
	METHOD Recebe()
	METHOD ListaArq()
	METHOD Deleta()
	
	
ENDCLASS

//-----------------------------------------------------------------
METHOD New(cSite) CLASS DW_FTP
	
	
	
	If cSite == 'FS' //Aplicativo Full Soft
		::sServer   := "ftp.diwibom.com.br"
		::cPass     := "di33wi00"
		::cUser     := "diwibom"
		::cPorta    := 21
	ElseIf cSite = 'MB' //aplicativo Mobileit
		
	Endif
	
	
	
Return

//-----------------------------------------------------------------
METHOD Envia(cArquivo, cPasta, cArqDest) CLASS DW_FTP
	
	
	If !Empty(cArquivo)
		::oFTPHandle := tFtpClient():New()
		::oFTPHandle:bFireWallMode := .T. //f = ativo , t = passivo
		//::oFTPHandle:nTransferMode := 1 //2 = compressed
		//::oFTPHandle:nTransferType := 1 //0 = ascii 1 = image
		
		nRet := ::oFTPHandle:FTPConnect(::sServer, ::cPorta, ::cUser, ::cPass )
		If (nRet != 0)
			Return .F.
		EndIf
		
		
		
		aCaminho := Separa(cPasta,"\",.F.)
		sRet := ""
					
		For nx := 1 to Len(aCaminho)
			//troca a pasta
			nRet := ::oFTPHandle:ChDir(aCaminho[nx])
			::oFTPHandle:GetCurDir(sRet)
			sRet :=  ::oFTPHandle:GetLastResponse()
			//msgalert(sRet)
		Next
		
	
		If (nRet == 0)
		
		
			nRet := ::oFTPHandle:Quote("PASV") //PASV - enter passive mode
			  varinfo("PASV ret",nRet)
			  sRet := ::oFTPHandle:GetLastResponse()
			  //msgalert(sRet)
			  
			  nRet := ::oFTPHandle:Quote("TYPE I")
			  varinfo("TYPE I ret",nRet)
			  sRet := ::oFTPHandle:GetLastResponse()
			//  msgalert(sRet)
			

			
			nRetSend := ::oFTPHandle:SendFile(cArquivo, cArqDest)
			varinfo("SendFile ret",nRetSend)
			sRet := ::oFTPHandle:GetLastResponse()
			//msgalert(sRet)
			
		Endif
		
		::oFTPHandle:Close()
	Endif
	
Return nRetSend == 0 //sucesso na transferencia


//-----------------------------------------------------------------
METHOD Recebe(cPasta, cPastaDest, cArquivo) CLASS DW_FTP
	
	Local nRetRec := 1
	
	If !Empty(cPasta)
		::oFTPHandle := tFtpClient():New()
		::oFTPHandle:bFireWallMode := .T. //f = ativo , t = passivo
	
		nRet := ::oFTPHandle:FTPConnect(::sServer, ::cPorta, ::cUser, ::cPass )
		If (nRet != 0)
			Return .F.
		EndIf
		
		//troca a pasta
		sRet := ""
		nRet := ::oFTPHandle:ChDir(cPasta)
		::oFTPHandle:GetCurDir(sRet)
		sRet :=  ::oFTPHandle:GetLastResponse()
		Conout("Pasta atual FTP - "+ sRet)
		
		If (nRet == 0)
		
			nRet := ::oFTPHandle:Quote("PASV") //PASV - enter passive mode
			varinfo("PASV ret",nRet)
			sRet := ::oFTPHandle:GetLastResponse()
						  
			
			nRet := ::oFTPHandle:Quote("TYPE I") //PASV - enter passive mode
			 varinfo("TYPE I ret",nRet)
			 sRet := ::oFTPHandle:GetLastResponse()
			
			
			 //baixa 
			 nRetRec := ::oFTPHandle:ReceiveFile(cArquivo,cPastaDest+cArquivo)
			 varinfo("Receive ret",nRet)
			 sRet := ::oFTPHandle:GetLastResponse()
			 Conout("Conexao FTP - "+sRet)
		
			 
		Endif
		
		::oFTPHandle:Close()
	Endif
	
Return nRetRec == 0 //sucesso na transferencia



//-----------------------------------------------------------------
METHOD ListaArq(cPasta) CLASS DW_FTP
	
	Local aRetLista := {}
	
	If !Empty(cPasta)
		::oFTPHandle := tFtpClient():New()
		::oFTPHandle:bFireWallMode := .T. //f = ativo , t = passivo

		
		nRet := ::oFTPHandle:FTPConnect(::sServer, ::cPorta, ::cUser, ::cPass )
		If (nRet != 0)
			Return .F.
		EndIf
		
	
			
		//troca a pasta
		sRet := ""
		nRet := ::oFTPHandle:ChDir(cPasta)
		::oFTPHandle:GetCurDir(sRet)
		sRet :=  ::oFTPHandle:GetLastResponse()
		Conout( sRet)
		
		If (nRet == 0)
		
			nRet := ::oFTPHandle:Quote("PASV") //PASV - enter passive mode
			varinfo("PASV ret",nRet)
			sRet := ::oFTPHandle:GetLastResponse()
						  
			
			nRet := ::oFTPHandle:Quote("TYPE I") //PASV - enter passive mode
			 varinfo("TYPE I ret",nRet)
			 sRet := ::oFTPHandle:GetLastResponse()
			
			
			 //baixa 
			 aRetLista := ::oFTPHandle:Directory('*.ZIP',.T.)
			  
			  Conout("Lista de arquvos  - "+str(len(aRetLista)))
		
			 
		Endif
		
		::oFTPHandle:Close()
	Endif
	
Return aRetLista 


//-----------------------------------------------------------------
METHOD Deleta(cPasta, cArquivo) CLASS DW_FTP
	
	Local nRetDel := 1
	
	If !Empty(cPasta)
		::oFTPHandle := tFtpClient():New()
		::oFTPHandle:bFireWallMode := .T. //f = ativo , t = passivo

		
		nRet := ::oFTPHandle:FTPConnect(::sServer, ::cPorta, ::cUser, ::cPass )
		If (nRet != 0)
			Return .F.
		EndIf
		
		sRet := ""
		nRet := ::oFTPHandle:ChDir(cPasta)
		::oFTPHandle:GetCurDir(sRet)
		sRet :=  ::oFTPHandle:GetLastResponse()
		Conout("Pasta atual FTP - "+ sRet)
		
	
		If (nRet == 0)
		
			nRet := ::oFTPHandle:Quote("PASV") //PASV - enter passive mode
			varinfo("PASV ret",nRet)
			sRet := ::oFTPHandle:GetLastResponse()
						  
			
			nRet := ::oFTPHandle:Quote("TYPE I") //PASV - enter passive mode
			varinfo("TYPE I ret",nRet)
			sRet := ::oFTPHandle:GetLastResponse()
			
			nRetDel := ::oFTPHandle:DeleteFile(cArquivo)
			varinfo("DeleteFile ret",nRet)
			sRet := ::oFTPHandle:GetLastResponse()
			Conout(sRet)
						 
		Endif*/
		
		::oFTPHandle:Close()
	Endif
	
Return nRetDel == 0

