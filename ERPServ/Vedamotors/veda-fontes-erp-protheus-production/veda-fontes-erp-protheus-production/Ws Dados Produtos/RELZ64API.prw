#Include 'TOTVS.ch'

/*/{Protheus.doc} RELZ64API
Imprime o relatorio das consultas de API
@type function
@version  
@author caiomgarcia
@since 25/07/2024
@return variant, return_description
/*/
User Function RELZ64API()
    Local aParambox := {}
    Local aPar      := {}
    Local aOK   := {"S=Sim", "N=Não", "A=Ambos"}
    Local cCodDe := Space(TamSX3("Z64_COD")[1])
    Local cCodAte := Space(TamSX3("Z64_COD")[1])
    Local cWSName := Space(TamSX3("Z64_WSNAME")[1])
    Local dDataDe :=  StoD('//')
    Local dDataAte :=  StoD('//')
    Local cOk := ' '
    Local cWhere := ''

    aadd(aParamBox, {1, "Codigo De",   cCodDe, "@!", "", "", "",  60, .F.}) 
    aadd(aParamBox, {1, "Codigo Ate",  cCodAte, "@!", "", "", "",  60, .T.})
    aadd(aParamBox, {1, "DT Consulta De", dDataDe, "@D", "", "",    "",  60, .T.})
    aadd(aParamBox, {1, "DT Consulta De", dDataAte, "@D", "", "",    "",  60, .T.})
    aadd(aParamBox, {1, "Nome da API",  cWSName, "@!", "", "", "",  60, .F.})
    aAdd(aParambox, {2,"Consulta OK?",cOk,aOk,60,"",.T.})
    
    If ParamBox(aParamBox, "Consulta API - VedaMotors",@aPar,,,,,,,,.T.,.T.)

        cWhere := "%"
        cWhere += " Z64_COD BETWEEN '"+aPar[1]+"' AND '"+aPar[2]+"' "
        cWhere += " AND Z64_DATA BETWEEN '"+DtoS( aPar[3] )+"' AND '"+DtoS( aPar[4] )+"' "
        If !Empty( Alltrim(cWSName) )
            cWhere += " AND Z64_WSNAME = '"+aPar[5]+"' "
        EndIf    
        If aPar[6] <> 'A'
            cWhere += " AND Z64_OK = '"+aPar[6]+"' "
        EndIf
        cWhere += "%"
     
	    FwMsgRun(, {|| RelZ64( cWhere )}, "Aguarde","Gerando Planilha das Consultas")
	EndIf

Return

/*/{Protheus.doc} RelZ64
Gera os dados do relatorio
@type function
@version  
@author caiomgarcia
@since 25/07/2024
@param cWhere, character, param_description
@return variant, return_description
/*/
Static Function RelZ64(cWhere)
    Local cArq 	    := "RelZ64_"+DtoS(date())+StrTran(Time(),":","")
	Local cWrkSht   := "CONSULTAS" 
	Local cTblTit	:= "RELATÓRIO DE CONSULTAS DE APIS"
    Local cQryIni   := GetNextAlias()
    Local aLinha    := {}
    Local cPasta    := ""
    
    Private	oFWMSEx := FwMsExcel():New()
	Private oExcel

    oFWMSEx:AddWorkSheet(cWrkSht)
	oFWMSEx:AddTable(cWrkSht ,cTblTit 	)
	oFWMSEx:AddColumn(cWrkSht,cTblTit,"CODIGO" , 2 , 1 )
	oFWMSEx:AddColumn(cWrkSht,cTblTit,"OK" , 2 , 1 )
    oFWMSEx:AddColumn(cWrkSht,cTblTit,"DATA" , 2 , 4 )
    oFWMSEx:AddColumn(cWrkSht,cTblTit,"HORA" , 2 , 1 )
    oFWMSEx:AddColumn(cWrkSht,cTblTit,"DATA RETORNO" , 2 , 4 )
    oFWMSEx:AddColumn(cWrkSht,cTblTit,"HORA RETORNO" , 2 , 1 )
    oFWMSEx:AddColumn(cWrkSht,cTblTit,"JSON ENTRADA" , 2 , 1 )
    oFWMSEx:AddColumn(cWrkSht,cTblTit,"JSON RETORNO" , 2 , 1 )
	oFWMSEx:AddColumn(cWrkSht,cTblTit,"COD.USR" , 2 , 1 )
	oFWMSEx:AddColumn(cWrkSht,cTblTit,"NOME.USR" , 2 , 1 )
    oFWMSEx:AddColumn(cWrkSht,cTblTit,"QUERY" , 2 , 1 )
    oFWMSEx:AddColumn(cWrkSht,cTblTit,"NOME WS" , 2 , 1 )

    //Atributos do Título
    oFWMSEx:SetTitleFont("Arial Nova")
    oFWMSEx:SetTitleSizeFont(15)
    oFWMSEx:SetTitleBold(.T.)
    oFWMSEx:SetTitleFrColor("#1C1C1C")
    oFWMSEx:SetTitleBgColor("#D2691E")

    //Atributos do Cabeçalho
    oFWMSEx:SetHeaderFont("Arial Nova")
    oFWMSEx:SetHeaderSizeFont(11)
    oFWMSEx:SetHeaderBold(.T.)
    oFWMSEx:SetFrColorHeader("#4F4F4F")
    oFWMSEx:SetBgColorHeader("#F4A460")

    //Atributos da Linha 01
    oFWMSEx:SetLineFont("Arial Nova")
    oFWMSEx:SetLineSizeFont(11)
    oFWMSEx:SetLineFrColor("#000000")
    oFWMSEx:SetLineBgColor("#FFFFF0")

    //Atributos da Linha 02
    oFWMSEx:Set2LineFont("Arial Nova")
    oFWMSEx:Set2LineSizeFont(11)
    oFWMSEx:Set2LineFrColor("#000000")
    oFWMSEx:Set2LineBgColor("#FFF8DC")

    BeginSql Alias cQryIni
        SELECT Z64_COD,
            Z64_OK,
            Z64_DATA,
            Z64_HORA,
            Z64_DATARE,
            Z64_HORARE,
            ISNULL(CAST(CAST(Z64_JSONE AS VARBINARY(8000)) AS VARCHAR(8000)),'') Z64_JSONE,
            ISNULL(CAST(CAST(Z64_JSONS AS VARBINARY(8000)) AS VARCHAR(8000)),'') Z64_JSONS,
            Z64_CODUSR,
            Z64_USRNOM,
            ISNULL(CAST(CAST(Z64_QUERY AS VARBINARY(8000)) AS VARCHAR(8000)),'') Z64_QUERY,
            Z64_WSNAME       
        FROM
            %table:Z64% Z64 
        WHERE
            Z64.%NotDel%  
            AND %Exp:cWhere%
	EndSql
    
    While !(cQryIni)->( Eof() )
            
        aLinha      := {}

        AAdd(aLinha, (cQryIni)->Z64_COD  )
        AAdd(aLinha, (cQryIni)->Z64_OK  )
        AAdd(aLinha, StoD( (cQryIni)->Z64_DATA  ) )
        AAdd(aLinha, (cQryIni)->Z64_HORA    )
        AAdd(aLinha, StoD((cQryIni)->Z64_DATARE  ) )
        AAdd(aLinha, (cQryIni)->Z64_HORARE  )
        AAdd(aLinha, (cQryIni)->Z64_JSONE  )
        AAdd(aLinha, (cQryIni)->Z64_JSONS  )
        AAdd(aLinha, (cQryIni)->Z64_CODUSR    )
        AAdd(aLinha, (cQryIni)->Z64_USRNOM     )
        AAdd(aLinha, (cQryIni)->Z64_QUERY  )
        AAdd(aLinha, (cQryIni)->Z64_WSNAME   )
        
        oFWMSEx:AddRow(cWrkSht, cTblTit, aLinha)

		(cQryIni)->(DbSkip())

	Enddo
	//---| Fechando area de trabalho Corrente. |---\\
	(cQryIni)->(dbcloseArea())

    If Len(aLinha) > 0

        //Solicita caminho onde gravar o arquivo em Excel.
        oFWMSEx:Activate()
        cPasta := cGetFile("", "Salvar arquivo Excel em", 1, "C:\", .T., GETF_LOCALHARD+GETF_NETWORKDRIVE+GETF_RETDIRECTORY)

        //Caso tenha gravado o arquivo corretamente, abre o arquivo gerado no Excel automaticamente.
        If !Empty(cPasta)
            oFWMSEx:GetXMLFile(cPasta+cArq+".XML")
            oExcel:=MsExcel():New()
            oExcel:WorkBooks:Open(cPasta+cArq+".XML")
            oExcel:SetVisible(.T.)
            oExcel:Destroy()    //Encerra o processo do gerenciador de tarefas

            If !ApOleClient('MsExcel')
                FWAlertError("Excel não esta instalado neste computador.", "AmPm")
            EndIf

            oExcel := nil
            FreeObj( oExcel )
        Endif

        oFWMSEx:DeActivate()
        oFWMSEx := nil
        FreeObj( oFWMSEx )
    Else
        FWAlertWarning("Não foram encontrados registros para estes parâmetros", "Relatorio de Consultas")
    EndIf        

Return
