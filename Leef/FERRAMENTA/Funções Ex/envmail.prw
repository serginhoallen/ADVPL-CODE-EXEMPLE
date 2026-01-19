cUser := "seu_email@gmail.com"
cPass := "sua_senha"
cServer := "smtp.gmail.com"
nPort := 587
cFrom := "seu_email@gmail.com"
cTo := "destinatario@email.com"
cSubject := "Assunto do e-mail"
cMessage := "Corpo do e-mail"

nRet := HB_SendMail(cUser, cPass, cServer, nPort, cFrom, cTo, "", "", "", cSubject, cMessage, .F., .F., .F., .T.)


/*
Explicação dos parâmetros:

user: o seu endereço de e-mail
pass: a sua senha de e-mail
server: o servidor SMTP que você está usando para enviar o e-mail (por exemplo, smtp.gmail.com)
port: a porta do servidor SMTP que você está usando (por exemplo, 587 para o Gmail)
from: o endereço de e-mail do remetente
to: o endereço de e-mail do destinatário
cc: (opcional) endereço de e-mail para enviar uma cópia do e-mail
bcc: (opcional) endereço de e-mail para enviar uma cópia oculta do e-mail
subject: o assunto do e-mail
message: o corpo do e-mail
useTLS: define se a conexão SMTP deve usar TLS (True) ou não (False)
auth: define se a autenticação SMTP deve ser usada (True) ou não (False)
verifySSL: define se o SSL do servidor deve ser verificado (True) ou não (False)
debug: define se o modo de depuração SMTP deve ser ativado (True) ou não (False)
O retorno da função HB_SENDMAIL é um número inteiro que indica o status do envio do e-mail. Se for igual a 0 (zero), significa que o e-mail foi enviado com sucesso. Se for diferente de zero, significa que houve algum problema no envio.

*/
