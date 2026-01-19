#Include 'totvs.Ch'
#Include 'Ap5Mail.Ch'
/*/{Protheus.doc} UNENVMAIL
Envio de E-mail Notificação de Cadastros
@author Mauricio de Barros
@since 10/10/2007
@version undefined
@type function
/*/
User Function UNENVMAIL(cCadastro)

Local aAreaAtu := (cCadastro)->(GetArea())
Local aDestino := {}
Local cMsgErr  := ""
Local lEnvMail := .t.
Local cNomeCad := IIF(cCadastro=="SA1","Cliente",IIF(cCadastro=="SA2","Fornecedor","Produto"))
Local cBody    := ""
Local cArqHtml := "\formcad\form_cadastros.html"
Local cIdEnt   := ""
Local cDescEnt := ""

IF cCadastro == "SA1"
    aDestino := StrTokArr(GetNewPar("UN_MAILCLI","mbarros@totvs.com.br"),";")
    cIdEnt   := SA1->A1_COD
    cDescEnt := SA1->A1_NOME  
    cNomeEntidade:= "RAZÃO SOCIAL"
    // Bloqueia Entidade
    RecLock("SA1",.F.)
    SA1->A1_MSBLQL := "1"
    SA1->(MsUnLock()) 
ELSEIF cCadastro == "SA2"
    aDestino := StrTokArr(GetNewPar("UN_MAILFOR","mbarros@totvs.com.br"),";")
    cIdEnt   := SA2->A2_COD
    cDescEnt := SA2->A2_NOME  
    cNomeEntidade:= "RAZÃO SOCIAL"
    RecLock("SA2",.F.)
    SA2->A2_MSBLQL := "1"
    SA2->(MsUnLock()) 
ELSE  // cCadastro == "SB1"
    aDestino := StrTokArr(GetNewPar("UN_MAILPRO","mbarros@totvs.com.br"),";")
    cIdEnt   := SB1->B1_COD
    cDescEnt := SB1->B1_DESC  
    cNomeEntidade:= "DESCRIÇÃO DO PRODUTO"
    RecLock("SB1",.F.)
    SB1->B1_MSBLQL := "1"
    SB1->(MsUnLock()) 
ENDIF    
 
IF ! File(cArqHtml)  // se não encontrar modelo da Uranet/Konecta envia modelo padrão
    cBody := ""
    cBody := "<Table Border=1>"
    cBody += "<TR>"
    cBody += "<TH><Font Face=Arial Color=Red>"+cNomeCad+"</Font></TH>"
    cBody += "<TH><Font Face=Arial Color=Red>"+IIF(cCadastro=="SB1","Descrição Produto","Razão Social")+"</Font></TH>" 
    cBody += "</TR>"
    cBody += "<TR>"
    cBody += "<TD><Font Face=Arial Size=-2 Color=Green>"+cIdEnt+"</Font></TD>"
    cBody += "<TD><Font Face=Arial Size=-2 Color=Green>"+cDescEnt+"</Font></TD>"  
    cBody += "</TR>"
    cBody += "</Table>"
    cBody += "</Br>"
ELSE
    cBody := MemoRead(cArqHtml)
    cBody := Strtran(cBody,"%entidade%",cNomeCad)
    cBody := Strtran(cBody,"%id_entidade%",cIdEnt)
    cBody := Strtran(cBody,"%descricao%",cDescEnt)
    cBody := Strtran(cBody,"%ambiente%",GetEnvServer())
    cBody := Strtran(cBody,"%user_name%",UsrFullName(RetCodUsr()))
    cBody := Strtran(cBody,"%nomeentidade%",cNomeEntidade)
    cBody := Strtran(cBody,"%data_inclusao%",DTOC(dDataBase))
ENDIF


lEnvMail := TMSMail(aDestino,,"ATENÇÃO – Cadastro Protheus bloqueado",cBody,.F.,"3",@cMsgErr,.T.,/*cAnexo*/) // Segundo parametro vai em branco pq a funcao busca pelo codigo do usuario Protheus

IF ! lEnvMail
   AVISO("Atencao","Não foi possível enviar notificação de e-mail de cadastro, Erro: "+cMsgErr,{"Retornar"},3,"E-Mail "+cNomeCad)
Endif

RestArea(aAreaAtu)
Return .T.
