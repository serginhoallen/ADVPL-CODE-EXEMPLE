#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "fileio.ch"
#INCLUDE "topconn.ch"
#INCLUDE "Totvs.ch"
#INCLUDE 'tbiconn.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB911FAT  ºAutor  ³Claudio H. Ferreira º Data ³  22/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de que gerencia download e Upload de arquivos         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FB911FAT(aDados,nEmpresa)

   Local lOk := .F.
   Private cHardLk  := aDados[1]
   Private cHost    := aDados[2]
   Private nPort    := aDados[3]
   Private cUser    := aDados[4]
   Private cPass    := aDados[5]
   
   Private cFolder   := aDados[6]
   Private cFolderUP := aDados[7]

   //ConOut("##Iniciando processo dedownload e upload de arquivos - FB911FAT")
   //ConOut(cFolderUP)
   //ConOut("Tenta Conectar FTP")

// Tenta conexao ftp                                                     
   if !FTPCONNECT(cHost,nPort,cUser,cPass)
      //ConOut( "Não foi possível se conectar ao FTP." )
   //Return .F.
   endif

   FTPDisconnect()
   Sleep(1000)

// Fiz isso pois as vezes caia a conexão com o FTP pela demora...

   if !FTPCONNECT(cHost,nPort,cUser,cPass)
      //ConOut( "Não foi possível se conectar ao FTP. " )
      Return
   endif

   FTPSetType(1)
   
   //ConOut("Move para o folder de download")                              
   
   if !FTPDirChange(cFolder)
      //ConOut( "Não foi possível encontrar caminho:"+cFolder)
      Return .F.


   endif
   
    U_downFTPDad(nEmpresa)

   Sleep(3000)

   //ConOut("disconect")
   FTPDisconnect()
   
   //ConOut("Sleep")
   Sleep(5000)
   
   //ConOut("FTPconnect") 
// Tenta conexao ftp                                                     
   if !FTPCONNECT(cHost,nPort,cUser,cPass)
      //ConOut( "Não foi possível se conectar ao FTP." )
   //Return .F.
   endif 
   
   //ConOut("SET Type")
   FTPSetType(1)

   //ConOut("Move para o folder de upload")
   if !FTPDirChange(cFolderUP)
      //ConOut( "Não foi possível encontrar caminho:"+cFolderUP)
      Return .F.
   EndIf
   
   U_upFTPDad(nEmpresa)

   Sleep(2000)
   
   FTPDisconnect()

return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³dowFTPDad ºAutor  ³Claudio H. Ferreira º Data ³  05/08/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina que faz download dos arquivos via FTP                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FB911FAT                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function downFTPDad(nEmpresa)
   Local aFiles := {}
   Local cFil := ""
   LOcal _x:=0
   cPesq := "_"
   
   // -- verifica qual empresa esta solicitando download dos arquivos
   // -- 1 = Fidelize
   // -- 2 = Tudo Farma

   if nEmpresa == 1
 
      aFiles := FTPDirectory("*.PED","S")

   elseif nEmpresa == 2

      aFiles := FTPDirectory("*.TXT","S")

   endif
   
   //u_showArray(aFiles)
   
   ProcRegua(len(aFiles))

   // Baixa arquivos dentro da pasta 
   //ConOut("Comecou download")
   for _x := 1 to len(aFiles)
      if nEmpresa == 1
         _cPedido:= SUBSTR(aFiles[_x][1],AT( cPesq, aFiles[_x][1] ) + 1 ,10)
      elseif nEmpresa == 2
         // -- regra de pedido tudofarma:
         _xAux   := strTokArr(aFiles[_x][1],'_')
         _cPedido:= subStr(_xAux[len(_xAux)],1,10)
         
      endif

      RecLock("SZH",.T.)
      
   
      //ConOut("Baixando arquivo:" + aFiles[_x][1])
      
      if !FTPdownload("Integracao\Download\" + aFiles[_x][1],aFiles[_x][1])
         //ConOut( "Erro na abertura do arquivo:" + aFiles[_x][1])
         SZH->ZH_PEDFIDL := _cPedido
         SZH->ZH_DATA := ddatabase
         SZH->ZH_HORA := Time()
         SZH->ZH_STATUS := "13"
         Return .F.
      else

         fRenameEx("Integracao\Download\" + aFiles[_x][1],upper("Integracao\Download\" + aFiles[_x][1]))
         SZH->ZH_PEDFIDL := _cPedido
         SZH->ZH_DATA := ddatabase
         SZH->ZH_HORA := Time()
         SZH->ZH_STATUS := "01"
      endif
      SZH->(MsUnlock())
      
      FTPERASE(aFiles[_x][1])
   next
   //ConOut("Terminou download")
   
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³upFTPDad ºAutor  ³Claudio H. Ferreira º Data ³  05/08/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina que faz upload dos arquivos via FTP                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FB911FAT                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function upFTPDad(nEmpresa)
   Local aAux  := {}
   Local cPathArq := "Integracao\Upload\*.*"
   Local i :=0
   //ConOut(cHost)
   //ConOut(nPort)
   //ConOut(cUser)
   //ConOut(cPass)

   //ConOut(cFolder)   
   //ConOut(cFolderUP)

   aArqDir := DIRECTORY(cPathArq, "")
   
   //ConOut(cValToChar(Len(aArqDir)))
   //ConOut("Comecou upload" + " -> "+ DTOC(Date()) +" "+ Time() )
   
   For i := 1 to Len(aArqDir)
      
      //ConOut("Fazendo Upload ..."+aArqDir[i][1])
      
      if nEmpresa == 1
         
         if "RETORNO" $ UPPER(aArqDir[i][1]) .OR. "NOTA" $ UPPER(aArqDir[i][1]) .OR. "CANCELAMENTO" $ UPPER(aArqDir[i][1])
            //ConOut('foi para fidelize')
            
            if !FTPUPLOAD("\Integracao\Upload\" + aArqDir[i][1],upper(aArqDir[i][1]))
               //ConOut( "Erro no UPload do arquivo:" + aArqDir[i][1]+ " -> "+ DTOC(Date()) +" "+ Time() )
               Return .F.
            else
               if _CopyFile( "\Integracao\Upload\"+ aArqDir[i][1],  "\Integracao\Upload\Processados\"+ aArqDir[i][1])
                  fRenameEx("\Integracao\Upload\Processados\"+ aArqDir[i][1],upper("\Integracao\Upload\Processados\"+ aArqDir[i][1]))
                  FErase("\Integracao\Upload\" + aArqDir[i][1])
                  
               endif
            endif
      
         EndIf
      elseif nEmpresa == 2
         if "RETTDF" $ UPPER(aArqDir[i][1]) .OR. "NOTTDF" $ UPPER(aArqDir[i][1])
            //ConOut('foi para tudo farma')

            if !FTPUPLOAD("\Integracao\Upload\" + aArqDir[i][1],upper(aArqDir[i][1]))
               //ConOut( "Erro no UPload do arquivo:" + aArqDir[i][1]+ " -> "+ DTOC(Date()) +" "+ Time() )
               Return .F.
            else
               if _CopyFile( "\Integracao\Upload\"+ aArqDir[i][1],  "\Integracao\Upload\Processados\"+ aArqDir[i][1])
                  fRenameEx("\Integracao\Upload\Processados\"+ aArqDir[i][1],upper("\Integracao\Upload\Processados\"+ aArqDir[i][1]))
                  FErase("\Integracao\Upload\" + aArqDir[i][1])
                  
               endif
            endif
      
         EndIf
      endif
      
   Next i
   
   //ConOut("Terminou upload"+ " -> "+ DTOC(Date()) +" "+ Time() )
   
return .t.


//if !FTPUPLOAD("\Integracao\Upload\" + aArqDir[i][1], cFolderUP + upper(aArqDir[i][1]))
