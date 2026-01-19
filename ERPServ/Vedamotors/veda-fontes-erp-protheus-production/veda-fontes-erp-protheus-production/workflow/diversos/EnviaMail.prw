#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"
#INCLUDE "tbiconn.ch"
                                         
User Function EnviaMail()

Prepare Environment Empresa "01" Filial "01" 

oProcess := TWFProcess():New( '000001', 'MENSAGEM E-MAIL' )
oProcess:NewTask( "ENVIO", "\WORKFLOW\MSGMAIL.HTM" )
oProcess:cTo    := 'informatica@vedamotors.com.br'
oProcess:cSubject := 'Notificacao - Processo Interno '
oProcess:bReturn := "U_Retorno()"
//oProcess:bTimeOut := {{"U_TimeOut",0, 0, 5 }}
//oProcess:cTo    := 'Gabriela'
oProcess:cCC    := 'tonied@bol.com.br'
//oProcess:cBCC   := 'vinicius.silva@microsiga.com.br'
Aadd(oProcess:oHtml:ValByName("HISTO.LINHA"),'Teste')
Aadd(oProcess:oHtml:ValByName("HISTO.LINHA"),' Isso é um teste.')

oProcess:Start()
Conout("Fim do Envio")

U_VDGRAVLG("NOTIFICAINT",'informatica@vedamotors.com.br','Notificacao - Processo Interno ',"","I")
//oProcess:Finish()
      
Return

User Function TimeOut( oProcess )
  ConOut("Funcao de TIMEOUT executada")
  oProcess:Finish()  //Finalizo o Processo
Return 

User Function Retorno( oProcess )
  ConOut("Função de Retorno")
Return

  
