#INCLUDE "TOTVS.CH"
#Define ENTER        Chr(13)+Chr(10)

User Function MontaCarga()

	Local aCab		:= {}
	Local aItem		:= {} 
	Local cQuery	:= ""
	Local cRota		:= ""
	Local cAliasTMP	:= GetNextAlias() 

    Local cCarga := "444379"
	Private lMsHelpAuto := .T.
	Private lMsErroAuto := .F.  

	cQuery := " SELECT C5_NUM, A1_VEND, C5_CLIENTE, C5_LOJACLI, A1_NOME, A1_BAIRRO, A1_MUN, A1_EST, C5_WAYSITU, SC5.R_E_C_N_O_ RECNO, C5_CODMOT,  C5_VEICULO " + ENTER
	cQuery += " FROM" + RetSQLTab("SC5") + "LEFT JOIN" + RetSQLTab("SA1") + "ON A1_COD = C5_CLIENT  " + ENTER
	cQuery += " 									 AND A1_LOJA = C5_LOJACLI AND SA1.D_E_L_E_T_ = ''" + ENTER
	cQuery += " WHERE SC5.D_E_L_E_T_ = '' " + ENTER
	cQuery += "   AND C5_WAYSITU = 'L' " + ENTER 
	cQuery += "   AND C5_WAYCARG = '" + cCarga + "' "
    //20230706 - Ordenação que vem da way
    cQuery += "   ORDER BY C5_WAYORDE, C5_NUM "

	DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTMP, .F., .T. )

	If !(cAliasTMP)->(EOF())

        cCaminh	:= AllTrim((cAliasTMP)->(C5_VEICULO))
        cMotori := AllTrim((cAliasTMP)->(C5_CODMOT))

        If !Empty( cCaminh )

            cRota	:= (cAliasTMP)->A1_VEND
            aCab	:= {;   
            {"DAK_FILIAL", xFilial("DAK"),             Nil},;
            {"DAK_COD"   , GETSX8NUM("DAK","DAK_COD"), Nil},; //Campo com inicializador padrão para pegar GESX8NUM
            {"DAK_SEQCAR", "01",                       Nil},;
            {"DAK_ROTEIR", cRota,				       Nil},;
            {"DAK_CAMINH", cCaminh,                    Nil},;
            {"DAK_MOTORI", cMotori,		               Nil},;
            {"DAK_PESO"  , 0,                          Nil},; // Calculado pelo OMSA200
            {"DAK_DATA"  , DATE(),                     Nil},;
            {"DAK_HORA"  , TIME(),                     Nil},;
            {"DAK_JUNTOU", "Manual",                   Nil},;
            {"DAK_ACECAR", "2",                        Nil},;
            {"DAK_ACEVAS", "2",                        Nil},;
            {"DAK_ACEFIN", "2",                        Nil},;
            {"DAK_FLGUNI", "2",                        Nil},; //Campo com inicializador padrão  - 2
            {"DAK_TRANSP", "",                    	   Nil};
            }	

            cLog := "Pedidos "

            While !(cAliasTMP)->(EOF())
                cLog += (cAliasTMP)->C5_NUM + ", "

                Aadd(aItem, {;
                aCab[2,2],; // 01 - Código da carga
                cRota,; //"999999" ,; // 02 - Código da Rota - 999999 (Genérica)
                "999999" ,; // 03 - Código da Zona - 999999 (Genérica)
                "999999" ,; // 04-  Código do Setor - 999999 (Genérico)
                (cAliasTMP)->C5_NUM   ,; // 05 - Código do Pedido Venda
                (cAliasTMP)->C5_CLIENTE   ,; // 06 - Código do Cliente
                (cAliasTMP)->C5_LOJACLI   ,; // 07 - Loja do Cliente
                (cAliasTMP)->A1_NOME  ,; // 08 - Nome do Cliente
                (cAliasTMP)->A1_BAIRRO,; // 09 - Bairro do Cliente
                (cAliasTMP)->A1_MUN   ,; // 10 - Município do Cliente
                (cAliasTMP)->A1_EST   ,; // 11 - Estado do Cliente
                xFilial("SC5"),; // 12 - Filial do Pedido Venda
                xFilial("SA1"),; // 13 - Filial do Cliente
                0             ,; // 14 - Peso Total dos Itens
                0             ,; // 15 - Volume Total dos Itens	
                "08:00"       ,; // 16 - Hora Chegada
                "0001:00"     ,; // 17 - Time Service
                Nil           ,; // 18 - Não Usado
                dDatabase     ,; // 19 - Data Chegada
                dDatabase     ,; // 20 - Data Saída
                Nil           ,; // 21 - Não Usado
                Nil           ,; // 22 - Não Usado
                0             ,; // 23 - Valor do Frete
                0             ,; // 24- Frete Autonomo
                0             ,; // 25 - Valor Total dos Itens
                0             }) // 26 - Quantidade Total dos Itens

                (cAliasTMP)->(DbSkip())	
            EndDo

            //SetFunName("OMSA200")

            MSExecAuto( { |x, y, z| OMSA200(x, y, z) }, aCab, aItem, 3 )
            If lMsErroAuto
                cLog += " com problema na geração da carga. Verificar! "
                RollbackSx8()
                //Alert("Erro no ExecAuto do OMSA200")
                MostraErro()
                DisarmTransaction()
                //Alert(cMsgErro)
            Else
                cLog += " vinculados com sucesso na carga " + DAK->DAK_COD + "! "
                ConfirmSx8()		
                (cAliasTMP)->(DbGoTop())
                Do While !(cAliasTMP)->(Eof())
                    DbSelectArea("SC5")
                    DbGoTo((cAliasTMP)->RECNO)
                    If (cAliasTMP)->C5_WAYSITU == "L" 
                        If Reclock("SC5", .F.)
                            SC5->C5_WAYSITU := "R"
                            DbSelectArea("SC5")  //20190510
                            MsUnlock()//20190510
                        EndIf
                    EndIf
                    (cAliasTMP)->(DbSkip())
                End

                DbSelectArea("DAK")
                DbSeek(xFilial("DAK")+DAK->DAK_COD)
                If Reclock("DAK", .F.)
                    DAK->DAK_CAMINH := cCaminh            
                    DAK->DAK_MOTORI := cMotori            
                    DAK->DAK_AJUDA1 := Posicione("DA4",1,xFilial("DA4")+cMotori,"DA4_AJUDA1") //20190129
                    MsUnlock("DAK")			
                EndIf		

                MsgInfo("Carga " + DAK->DAK_COD + " gerada com sucesso! ")
            EndIf
            (cAliasTMP)->(DbSkip())
            _Log(cLog)		
        EndIf
    EndIf
	(cAliasTMP)->(DbCloseArea())	

Return

Static Function BuscaMotori(cCod)

	Local cQuery	:= ""
	Local cAliasTMP	:= GetNextAlias()

	/*cQuery := " SELECT TOP 1 DA4_COD " + ENTER
	cQuery += " FROM" + RetSQLTab("SRA") + "LEFT JOIN" + RetSQLTab("DA4") + "ON DA4_FILIAL = RA_FILIAL " + ENTER
	cQuery += " 									AND DA4_MAT = RA_MAT " + ENTER
	cQuery += " WHERE SRA.D_E_L_E_T_ = '' AND DA4.D_E_L_E_T_ = '' " + ENTER
	cQuery += "   AND RA_MAT LIKE '%" + CValToChar(cCod) + "' " + ENTER 
	cQuery += " ORDER BY DA4_COD DESC "*/

	
	//20190129 - Alterado para buscar o vendedor que está vinculado ao veículo
	cQuery := " SELECT DA3_MOTORI " + ENTER
	cQuery += " FROM" + RetSQLTab("DA3") + " " + ENTER
	cQuery += " WHERE D_E_L_E_T_ = '' " + ENTER
	cQuery += "   AND DA3_COD = '" + cCaminh + "' " + ENTER

	/*//20190613 - Ajuste para buscar a partir da matricula
	cQuery := " SELECT TOP 1 DA4_COD " + ENTER
	cQuery += " FROM" + RetSQLTab("DA4") + " WHERE D_E_L_E_T_ = '' " + ENTER
	cQuery += "   AND DA4_MAT LIKE '%" + CValToChar(cCod) + "' "*/ 

	DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTMP, .F., .T. )

	cLog := "Motorista com o código " + (cAliasTMP)->DA3_MOTORI //20190613
	//cLog := "Motorista com o código " + CValToChar(cCod)

	If !(cAliasTMP)->(EOF())
		cLog += " encontrado " 
		cMotori := (cAliasTMP)->DA3_MOTORI //20190613
		//cMotori := (cAliasTMP)->DA4_COD
	Else
		cLog += " não encontrado, verificar! "
	EndIf
	_Log(cLog)
	(cAliasTMP)->(DbCloseArea())	

	/*//20190618
	DbSelectArea("DA3")
	If DbSeek(xFilial("DA3") + cCaminh)
		Reclock("DA3", .F.)
		DA3->DA3_MOTORI := cMotori
		MsUnlock()
	EndIf*/

Return cMotori

Static Function BuscaCaminh(cCod)

	Local cQuery	:= ""
	Local cAliasTMP	:= GetNextAlias()

	cQuery := " SELECT DA3_COD " + ENTER
	cQuery += " FROM" + RetSQLTab("DA3") + " " + ENTER
	cQuery += " WHERE D_E_L_E_T_ = '' " + ENTER
	cQuery += "   AND DA3_PLACA LIKE '%" + CValToChar(cCod) + "%' " + ENTER 

	DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTMP, .F., .T. )

	cLog := "Caminhão com a placa " + CValToChar(cCod)

	If !(cAliasTMP)->(EOF())
		cLog += " encontrado "
		cCaminh := (cAliasTMP)->DA3_COD
	Else
		cLog += " não encontrado, verificar! "
	EndIf
	_Log(cLog)
	(cAliasTMP)->(DbCloseArea())	

Return cCaminh

