/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  TK272QNC    ºAutor  Willian Wamser    º Data ³  25/08/21  	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada que substitui a chamada da integração     º±±
±±ºDesc.     ³ entre o telemarketing e o controle de não conformidade.    °±±
±±ºFonte: TMKA272A.PRW													  °±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
OBSERVAÇÃo: No fonte TMKA272A aonde se encontra esse ponto de entrada,
o sistema já valida se o item da SUD010 (Item do atendimento) já tem FNC,
caso não tiver ele chama o pondo de entrada para criar.
*/

User Function TK272QNC()

    Local aCampos:={}
    Local aRetorno:={}
    Local nOpcao := 1
    Local cFNC:=""
    Local aArea:={}
    Local cNomeProd:=""
    
    If(INCLUI .or. ALTERA)
        
        aCampos:=aClone(PARAMIXB[1])

        aAdd(aCampos,{"QI2_CONPRE",SUD->UD_DTPRENT})
        aAdd(aCampos,{"QI2_MATRES",U_usrMat(SUD->UD_OPERADO)})
        aAdd(aCampos,{"QI2_MAT",U_usrMat(RetCodUsr())})
        aAdd(aCampos,{"QI2_CODPRO",SUD->UD_PRODUTO})
        aAdd(aCampos,{"QI2_VENDA",SUD->UD_VENDA})
        aAdd(aCampos,{"QI2_ITEMVD",SUD->UD_ITEMVDA})
        aAdd(aCampos,{"QI2_SUPERV",SUD->UD_SUPERVI})
        aAdd(aCampos,{"QI2_GARINC",SUD->UD_GARINCO})
        aAdd(aCampos,{"QI2_QTDPRO",cValToChar(SUD->UD_QUANTID)})
        aAdd(aCampos,{"QI2_DTPROD",SUD->UD_DTPRODU})
        aAdd(aCampos,{"QI2_STSAPO","0"})
        aAdd(aCampos,{"QI2_TOTTEM","00:00:00"})
        aAdd(aCampos,{"QI2_TVLAPO",0})
        
        aAdd(aCampos,{"QI2_DTCADA",Date()})
        aAdd(aCampos,{"QI2_HRCADA",Time()})
        aAdd(aCampos,{"QI2_NUSUCA",UsrRetName(RetCodUsr())})

        aAdd(aCampos,{"QI2_DTALTE",Date()})
        aAdd(aCampos,{"QI2_HRALTE",Time()})
        aAdd(aCampos,{"QI2_NUSUAL",UsrRetName(RetCodUsr())})
       
        aRetorno := QNCGERA(nOpcao,aCampos)
        cFNC+=AllTrim(aRetorno[2])
                
        aArea:=SaveArea1({"SUD"})
        DbSelectArea("SB1")
        DbSetOrder(1)
        DbSeek(xFilial("SB1")+SUD->UD_PRODUTO)
        cNomeProd:=SB1->B1_DESC
        RestArea1(aArea)

        /*Aviso("Cadastro da FNC","A FNC referente ao produto "+Alltrim(SUD->UD_PRODUTO)+" - "+Alltrim(cNomeProd)+" é: "+cFNC,{"Ok"})

        If(Aviso("Cadastro da FNC - Anexo","Deseja adicionar algum anexo referente ao produto "+Alltrim(SUD->UD_PRODUTO)+" - "+Alltrim(cNomeProd)+" da FNC "+cFNC+"?",{"Sim","Nao"})=1)
            //U_VED441(cFNC,ProcName())
        EndIf*/
    
        fUpdSUDFNC(cFNC)
        
    EndIf

Return aCampos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  TK272QNC    ºAutor  Willian Wamser    º Data ³  05/10/21  	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função criada para preencher a FNC no campo UD_CODFNC na   º±±
±±ºDesc.     ³ tabela SUD do registro posicionado.                        °±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fUpdSUDFNC(cFNC)

    DbSelectArea("SUD")
      
    RecLock("SUD", .F.)		
        SUD->UD_CODFNC:=cFNC
    MsUnLock() 
    
Return
