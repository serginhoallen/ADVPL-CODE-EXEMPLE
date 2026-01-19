#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'                                  
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : PEDIQVIA                                                    ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Importação de pedido IQVIA                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/    
User Function FTPUPLOAD(cArquivo)
Local cEndereco :=  "ftp.imse-commerce.com" 
Local cUsr      :=  "Medilar_OL"
Local cPass     :=  "ME&dL@ar1P"
Local cFTPDest  :=  "Entrada"
Local nRet
Local sRet
Private oFTPHandle
   
oFTPHandle := tFtpClient():New()
nRet := oFTPHandle:FTPConnect(cEndereco,,cUsr,cPass)
sRet := oFTPHandle:GetLastResponse()
   
If (nRet != 0)
    Conout( "Falha ao conectar" )
    Return .F.
EndIf

If oFTPHandle:ChDir(cFTPDest) == 0
    //Tenta fazer o upload da Protheus Data para o destino no FTP
    If !oFTPHandle:SendFile("/FTPIQVIA/Retorno/" + cArquivo, cArquivo) == 0
        //MsgStop("Falha ao copiar o arquivo para o FTP!", "Atenção")
    EndIf
Endif

Return
