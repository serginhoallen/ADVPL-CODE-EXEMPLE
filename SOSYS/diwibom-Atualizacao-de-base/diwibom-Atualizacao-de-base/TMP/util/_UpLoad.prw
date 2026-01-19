#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "SHELL.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³_UpLoad   ºAutor  ³Jose Vergani        º Data ³  17/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ EXECUTA FTP DE ARQUIVOS NO SISTEMA PARA ATUALIZAR OS ARQUI-º±±
±±º          ³ VOS DOS PAL-TOPS DOS VENDEDORES                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para Divibom                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                    
                                                       
User Function _UpLoad(_sFile, _cVend)

Local sServer   := "ftp.diwibom.com.br"
Local cPass     := "di33wi00"
Local cUser     := "diwibom"  
 
Local nPorta    := 21
Local cFile     := UPPER(_sFile)
Local cFileRem  := _cVend+"REM.ZIP"   
Local aList     := {}
Local nVal      := 0
Local lRet      := .F.
Local _cFim := chr(13)+chr(10)
//Local nType     := 2

//CONECTA AO FTP
/*If !( FTPConnect(sServer, nPorta, cUser, cPass) )
   Aviso( "", "Problemas com a conexão ao servidor FTP. Verifique!", {"OK"} )
   Return
EndIf*/

//DEFINE A FORMA COMO O ARQUIVO EH ENVIADO
//0 - ASCII
//1 - BINARY
//2 - DEFAULT

//ACESSA A PASTA DE ENVIO DO ARQUIVO
/*If !FTPDirChange("remessa/teste")	   
	Aviso("", "Falha ao acessar diretório /REMESSA ", {"OK"})  
EndIf

//PEGA A RELACAO DE ARQUIVOS DO DIRETORIO DE REMESSA DO FTP
aList := FTPDirectory("*.*")

//SE HOUVER ARQUIVO PARA O VENDEDOR APAGA DO FTP
If Len(aList) > 0
   nPos := ASCAN(aList, { |aVal| aVal[1] == cFileRem} )
   If nPos != 0
      FTPErase(cFileRem)
   EndIf
EndIf*/

//GERA ARQUIVO INI PARA ENVIO FTP
If File("\temp\ftp.ini")
	fErase("\temp\ftp.ini")
Endif
nHdl  := fcreate('\temp\ftp.ini')
cLin := "diwibom"  + _cFim
cLin += "di33wi00" + _cFim
cLin += "binary" + _cFim
cLin += "hash" + _cFim    
cLin += "cd remessa" + _cFim    
cLin += "put "+cFile + _cFim 
cLin += "bye"+ _cFim
//cLin += "exit"+ _cFim
/*
cLin := "host ftp.diwibom.com.br"  + _cFim
cLin += "user diwibom" + _cFim
cLin += "pass di33wi00" + _cFim
*/
fwrite(nHdl,cLin,Len(cLin)) 
fclose(nHdl)     

//msgalert("antes executar")                         
//msgalert("ftp -i -s:\\srv-01\TOTVS\ERP\Protheus11\Protheus_Data\temp\ftp.ini ftp.diwibom.com.br")
//WaitRun("ftp -i -s:\\srv-01\TOTVS\ERP\Protheus11\Protheus_Data\temp\ftp.ini ftp.diwibom.com.br", SW_HIDE )        
WaitRun("ftp -i -s:\\srv-01\TOTVS\ERP\Protheus12\Protheus_Data\temp\ftp.ini ftp.diwibom.com.br", SW_HIDE )


//_cArquivo := "X:\ERP\PROTHEUS11\PROTHEUS_DATA"+cFile
//msgalert("executa = " + "ncftpput.exe -R -f \\srv-01\TOTVS\ERP\Protheus11\Protheus_Data\temp\ftp.ini remessa/teste "+_cArquivo )
//WaitRun("ncftpput.exe -R -f \\srv-01\TOTVS\ERP\Protheus11\Protheus_Data\temp\ftp.ini remessa/teste "+_cArquivo , SW_HIDE  )

//C:\Dwt-Backup\ncftpput.exe -R -f <arquivo de conf> <Diretorio do ftp > < diretorio de oreigem>


/* O bloco abaixo faz o upload do arquivo, mas corrompido
//EXECUTA O UPLOAD DO ARQUIVO 
FTPSetPasv := .T.        //altera o servidor FTP para modo ativo
MsgRun("Aguarde... Realizando Upload do arquivo "+cFile,,{||lRet := FTPUpLoad(UPPER(cFile), UPPER(cFileRem))})

If !lRet
	 Aviso("", "Falha ao fazer o upload do arquivo "+cFile, {"OK"})
EndIf


//DESCONEXAO
If !(FTPDisconnect())
	Aviso( "", "Falha ao tentar desconectar", {"OK"})
Endif
*/

Return

