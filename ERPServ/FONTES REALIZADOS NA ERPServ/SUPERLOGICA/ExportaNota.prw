#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³         ³ Autor ³                       ³ Data ³           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function exportanota()

    Static lCamp    := .F.
    Static lBaur    := .F.
    Static cNotaDe  := Space(20)
    Static cNotaAte := Space(20)
    Static dEmiDe   := Space(10)
    Static dEmiAte  := Space(10)

SetPrvt("oDlg1","oSay1","oSay2","oSay3","oSay4","oBtn1","oBtn2","oGet1","oGet2","oCBox1","oCBox2","oGet3")

oDlg1      := MSDialog():New( 179,514,476,938,"Exportador de Notas",,,.F.,,,,,,.T.,,,.T. )

oSay1      := TSay():New( 016,037,{||"Nota De:"}    ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,024,008)
oSay2      := TSay():New( 037,037,{||"Nota Até:"}   ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,023,008)
oSay4      := TSay():New( 054,037,{||"Emissão De:"} ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
oSay3      := TSay():New( 070,037,{||"Emissão Até:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,034,008)

oGet1      := TGet():New( 012,076,{|u| If(PCount()>0,cNotaDe:=u,cNotaDe)}  ,oDlg1,068,010,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cNotaDe" ,,)
oGet2      := TGet():New( 032,076,{|u| If(PCount()>0,cNotaAte:=u,cNotaAte)},oDlg1,068,010,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cNotaAte",,)
oGet3      := TGet():New( 052,076,{|u| If(PCount()>0,dEmiDe:=u,dEmiDe)}    ,oDlg1,068,008,'@R 99/99/9999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dEmiDe"  ,,)
oGet4      := TGet():New( 068,076,{|u| If(PCount()>0,dEmiAte:=u,dEmiAte)}  ,oDlg1,068,008,'@R 99/99/9999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dEmiAte" ,,)

oCBox1     := TCheckBox():New( 092,052,"Campinas",{|u| If(PCount()>0,lcamp:=u,lcamp)},oDlg1,048,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
oCBox2     := TCheckBox():New( 092,128,"Baueri"  ,{|u| If(PCount()>0,lBaur:=u,lBaur)},oDlg1,048,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )

oBtn1      := TButton():New( 120,156,"Ok"      ,oDlg1,{ || identmuni(lcamp,lBaur,cNotaDe, cNotaAte,  dEmiDe,  DEmiAte) },037,012,,,,.T.,,"",,,,.F. )
oBtn2      := TButton():New( 120,112,"Cancelar",oDlg1,{ ||oDlg1:End() },037,012,,,,.T.,,"",,,,.F. )

oDlg1:Activate(,,,.T.)

Return
Static Function identmuni(lcamp,lBaur,cNotaDe, cNotaAte, dEmiDe, dEmiAte)

    Local cQuery    := ""
    Local cAliasnew := GetNextAlias()

    if lBaur .AND.  !lcamp .AND. !Empty(cNotaDe) .AND. !Empty(cNotaAte) .AND. !Empty(dEmiDe) .AND. !Empty(dEmiAte)
        txtbaueri(cNotaDe, cNotaAte, dEmiDe, dEmiAte)
    endif 

    if lcamp .AND. !lBaur .AND. !Empty(cNotaDe) .AND. !Empty(cNotaAte) .AND. !Empty(dEmiDe) .AND. !Empty(dEmiAte)
        txtcampinas(cNotaDe, cNotaAte, dEmiDe, dEmiAte)
    endif 


    if lcamp .AND. lBaur
        fwalertwarning("Selecione apenas um municipio!","Alerta!")
        Return .F.
    endif 


    if !lcamp .AND. !lBaur
       fwalertwarning("Selecione um municipio!","Alerta!")
       Return .F.
    endif 


    if !lcamp .AND. !lBaur
       fwalertwarning("Selecione um municipio!","Alerta!")
       Return .F.
    endif 


    if Empty(alltrim(cNotaDe)) .OR. Empty(alltrim(cNotaAte)) .OR. Empty(alltrim(dEmiDe)) .OR. Empty(alltrim(dEmiAte))
        fwalertwarning("Preencha todos os campos!","Alerta!")
        Return .F.
    endif 

Return


Static Function txtbaueri(cNotaDe, cNotaAte, dEmiDe, dEmiAte)
    Local cPasta   := ""
    Local cArquivo := ""
    Local cQuery    := ""
    Local cAliasnew := GetNextAlias()

    cQuery := " SELECT * "+CRLF
    cQuery += " FROM "+RetSQLName("SF1")+ " F1 "+CRLF
    cQuery += " INNER JOIN "+RetSQLName("SD1")+ " ON (D1_DOC = F1_DOC AND D1_SERIE = F1_SERIE AND D1_FORNECE = F1_FORNECE AND D1_LOJA = F1_LOJA) "+CRLF
    cQuery += " WHERE   F1_DOC <= '"+cNotaDe+ "'"+CRLF
    cQuery += " AND F1_DOC >= '"+cNotaAte+ "'" +CRLF
    cQuery += " AND F1_EMISSAO >= '"+dEmiDe+ "'" +CRLF
    cQuery += " AND F1_EMISSAO <= '"+dEmiAte+ "'" +CRLF
    cQuery += " AND F1_SERIE = 'RPS'" +CRLF
    DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query 
    Do While !(cAliasnew)->( Eof() )


    cPasta   := GetTempPath()
    cArquivo := Alltrim((cAliasnew)->F1_DOC)+".txt"
     
    //Chama a criação da classe
    oFWriter := FWFileWriter():New(cPasta + cArquivo, .T.)
     
    //Se houve falha ao criar, mostra a mensagem
    If ! oFWriter:Create()
        MsgStop("Houve um erro ao gerar o arquivo: " + CRLF + oFWriter:Error():Message, "Atenção")
         
    //Senão, continua com o processamento
    Else
         
        //Escreve uma frase qualquer no arquivo
        oFWriter:Write('Hello World' + CRLF)
         
        //Encerra o arquivo
        oFWriter:Close()
         
        //Pergunta se deseja abrir o arquivo
        If MsgYesNo("Arquivo gerado com sucesso (" + cPasta + cArquivo + ")!" + CRLF + "Deseja abrir?", "Atenção")
            ShellExecute("OPEN", cArquivo, "", cPasta, 1 )
        EndIf
    EndIf

    EndDo



Return .T.


Static Function txtcampinas(cNotaDe, cNotaAte, dEmiDe, dEmiAte)

    Local cQuery    := ""
    Local cAliasnew := GetNextAlias()

    cQuery := " SELECT * "+CRLF
    cQuery += " FROM "+RetSQLName("SF1")+ " F1 "+CRLF
    cQuery += " INNER JOIN "+RetSQLName("SD1")+ " ON (D1_DOC = F1_DOC AND D1_SERIE = F1_SERIE AND D1_FORNECE = F1_FORNECE AND D1_LOJA = F1_LOJA) "+CRLF
    cQuery += " WHERE   F1_DOC <= '"+cNotaDe+ "'"+CRLF
    cQuery += " AND F1_DOC >= '"+cNotaAte+ "'" +CRLF
    cQuery += " AND F1_EMISSAO >= '"+dEmiDe+ "'" +CRLF
    cQuery += " AND F1_EMISSAO <= '"+dEmiAte+ "'" +CRLF
    cQuery += " AND F1_SERIE = 'RPS'" +CRLF
    DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query 
    Do While !(cAliasnew)->( Eof() )

    cPasta   := GetTempPath()
    cArquivo := Alltrim((cAliasnew)->F1_DOC)+".txt"
     
    //Chama a criação da classe
    oFWriter := FWFileWriter():New(cPasta + cArquivo, .T.)
     
    //Se houve falha ao criar, mostra a mensagem
    If ! oFWriter:Create()
        MsgStop("Houve um erro ao gerar o arquivo: " + CRLF + oFWriter:Error():Message, "Atenção")
         
    //Senão, continua com o processamento
    Else
         
        //Escreve uma frase qualquer no arquivo
        oFWriter:Write('Hello World' + CRLF)
         
        //Encerra o arquivo
        oFWriter:Close()
         
        //Pergunta se deseja abrir o arquivo
        If MsgYesNo("Arquivo gerado com sucesso (" + cPasta + cArquivo + ")!" + CRLF + "Deseja abrir?", "Atenção")
            ShellExecute("OPEN", cArquivo, "", cPasta, 1 )
        EndIf
    EndIf


    EndDo


Return .T.
