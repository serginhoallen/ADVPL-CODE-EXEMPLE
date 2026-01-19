//Bibliotecas
#Include "Protheus.ch"
#Include "TopConn.ch"

//Constantes
#Define STR_PULA    Chr(13)+Chr(10)

/*/{Protheus.doc} FB603FAT
Função que cria um exemplo de FWMsExcel
@author Paulo Soares
@since 06/02/2022
@version 1.0
    @example
    FB603FAT()
/*/

User Function FB603FAT()

	iF Pergunte("FB602FAT",.T.)

		RptStatus({|| fAguarde()}, "Aguarde...", "Executando rotina...")

	EndIf
Return

Static Function fAguarde()
	Local aArea        := GetArea()
	Local cQuery2        := ""
	Local oFWMsExcel
	Local oExcel
	Local cArquivo    := GetTempPath()+'zTstExc1.xml'
	Local cPlan1:='Notas'
	Local cTab:="Relatorio"
	STATIC aCampos:={}
	Local nX:=0
	Local nAtual := 0
	Local nTotal := 0
	Local cValor
	Local aTotal :={}
	Local  nPos:=0


	AADD(aCampos, {"SF2","F2_EMISSAO",1,0})
	AADD(aCampos, {"SF2","F2_CARGA",2,0})
	AADD(aCampos, {"DA3","DA3_PLACA",3,0})
	AADD(aCampos, {"SF2","F2_DOC",4,0})
	AADD(aCampos, {"SF2","F2_VOLUME1",4,0})
	AADD(aCampos, {"SF2","F2_PLIQUI",5,0})
	AADD(aCampos, {"SF2","F2_PBRUTO",6,0})
	AADD(aCampos, {"SF2","F2_FRETE",6,0})
	AADD(aCampos, {"SF2","F2_VALBRUT",6,0})


	AADD(aCampos, {"DA4","DA4_NOME",7,0})
	If SELECT("QRYPRO")>0
		dbselectarea("QRYPRO")
		QRYPRO->(DbCloseArea())
	Endif
	cQuery2:="SELECT DISTINCT SF2.F2_EMISSAO,SF2.F2_CARGA, SF2.F2_MDTCARG, SF2.F2_MHRCARG, SF2.F2_TRANSP, SF2.F2_CARGATR, SA4.A4_NOME, SA4.A4_CGC, SA4.A4_DDD, SA4.A4_TEL,
	cQuery2+=" SF2.F2_CLIENTE, SF2.F2_LOJA, SA1.A1_NOME, SA1.A1_CGC, SA1.A1_END, SA1.A1_BAIRRO, SA1.A1_MUN, SA1.A1_EST,"
	cQuery2+=" SF2.F2_DOC, SF2.F2_SERIE, SF2.F2_VEND1, SA3.A3_NOME, SF2.F2_VOLUME1, SF2.F2_PBRUTO, SF2.F2_PLIQUI, SF2.F2_FRETE,  SF2.F2_VALBRUT , DA3.DA3_PLACA,DA4.DA4_NOME "
	cQuery2+=" FROM " + RetSqlName("SF2") + "(NOLOCK) SF2 LEFT JOIN " + RetSqlName("SA4") + "(NOLOCK) SA4 ON SA4.D_E_L_E_T_ = ' ' AND LEFT(SA4.A4_FILIAL,2) = LEFT(SF2.F2_FILIAL,2) AND SA4.A4_COD = SF2.F2_TRANSP "
	cQuery2+=" LEFT JOIN " + RetSqlName("SA1") + "(NOLOCK) SA1 ON SA1.D_E_L_E_T_ = ' ' AND LEFT(SA1.A1_FILIAL,2) = LEFT(SF2.F2_FILIAL,2) AND SA1.A1_COD = SF2.F2_CLIENTE AND SA1.A1_LOJA = SF2.F2_LOJA"
	cQuery2+=" LEFT JOIN " + RetSqlName("SA3") + " (NOLOCK) SA3 ON SA3.D_E_L_E_T_ = ' ' AND LEFT(SA3.A3_FILIAL,2) = LEFT(SF2.F2_FILIAL,2) AND SA3.A3_COD = SF2.F2_VEND1"
	cQuery2+=" LEFT JOIN " + RetSqlName("DA3") + " (NOLOCK) DA3 ON DA3.D_E_L_E_T_ = ' ' AND (DA3.DA3_FILIAL) = (SF2.F2_FILIAL) AND DA3.DA3_COD = SF2.F2_VEICUL1"
	cQuery2+=" LEFT JOIN " + RetSqlName("DA4") + " (NOLOCK) DA4 ON DA4.D_E_L_E_T_ = ' ' AND (DA4.DA4_FILIAL) = (DA3.DA3_FILIAL) AND DA4.DA4_COD=DA3.DA3_MOTORI "


	cQuery2+=" WHERE SF2.D_E_L_E_T_ = ' '"

	cQuery2+= " AND SF2.F2_FILIAL='"+ xFilial("SF2")+ "'"
	If Empty(mv_par01).AND.Empty(mv_par02).AND.Empty(mv_par03).AND.Empty(mv_par04)
		FWAlertInfo("Não foi informado os parametros ", "Atenção FB602FAT")
		cQuery2+=" AND SF2.F2_CARGA ='XXXXXXX'"
// Criado regra para impedir de executar consulta sem parametros e evitar de travar o banco 
	else
		If !Empty(mv_par01)
			cQuery2+=" AND SF2.F2_CARGA ='" +mv_par01 +"'"
		EndIf
		If !Empty(mv_par02)
			cQuery2+=" AND SF2.F2_EMISSAO >='" +DTOS( MV_PAR02 ) + "'"
		EndIf
		If !Empty(mv_par03)
			cQuery2+=" AND SF2.F2_EMISSAO <= '" +DTOS( MV_PAR03 ) + "'"
		EndIf
		If !Empty(mv_par04)
			cQuery2+=" AND SF2.F2_VEICUL1 ='" +mv_par04 +"'"
		EndIf

	EndIf
	cQuery2+=" ORDER BY SF2.F2_EMISSAO,SF2.F2_CARGA, SF2.F2_CLIENTE, SF2.F2_LOJA, SF2.F2_DOC, SF2.F2_SERIE"
	TCQuery cQuery2 New Alias "QRYPRO"
	Count To nTotal
	SetRegua(nTotal)

	//Percorre todos os registros da query
	QRYPRO->(DbGoTop())
	//Criando o objeto que irá gerar o conteúdo do Excel
	oFWMsExcel := FWMSExcel():New()
	oFWMsExcel:AddworkSheet(cPlan1)
	oFWMsExcel:AddTable(cPlan1,cTab)
	//Criando a Tabela

	  /* oFWMsExcel:AddColumn("Aba 1 Teste","Titulo Tabela","Col1",1,1) //1 = Modo Texto
        oFWMsExcel:AddColumn("Aba 1 Teste","Titulo Tabela","Col2",2,2) //2 = Valor sem R$
        oFWMsExcel:AddColumn("Aba 1 Teste","Titulo Tabela","Col3",3,3) //3 = Valor com R$*/
For nX =1 to Len(aCampos)
If GetSx3Cache(AllTrim(aCampos[nx][2]),"X3_TIPO")=='D'
oFWMsExcel:AddColumn(cPlan1,cTab,FWX3Titulo( aCampos[nX][2])	,1,1)
ElseIf GetSx3Cache(AllTrim(aCampos[nx][2]),"X3_TIPO")=='N'
oFWMsExcel:AddColumn(cPlan1,cTab,FWX3Titulo( aCampos[nX][2])	,2,2)
ELSE
oFWMsExcel:AddColumn(cPlan1,cTab,FWX3Titulo( aCampos[nX][2])	,1,1)
EndIf
Next Nx
	//Criando as Linhas... Enquanto não for fim da query
	While !(QRYPRO->(EoF()))
	 //Incrementa a mensagem na régua
        nAtual++
        IncRegua()
      aValores:={}
		For nX =1 to Len(aCampos)
		If GetSx3Cache(AllTrim(aCampos[nx][2]),"X3_TIPO")=='D'
		cValor:=STOD(&("QRYPRO->"+aCampos[nx][2]))
         ElseIf GetSx3Cache(AllTrim(aCampos[nx][2]),"X3_TIPO")=='N'
       cValor:=&("QRYPRO->"+aCampos[nx][2])
          aCampos[nx][4]:=aCampos[nx][4]+cValor
		else
		cValor:=&("QRYPRO->"+aCampos[nx][2])
		EndIf	
      		AADD(aValores, cValor)
		Next Nx
		oFWMsExcel:AddRow(cPlan1,cTab,aValores)
		//Pulando Registro
		QRYPRO->(DbSkip())
	EndDo


	//###################################################################################//
	//Criar linha em branco
	//###################################################################################//
	aValores:={}
    For nX =1 to Len(aCampos)
       AADD(aValores, ' ')
	Next Nx
	oFWMsExcel:AddRow(cPlan1,cTab,aValores)


	//###################################################################################//
	//Criar total //
	//###################################################################################//
	aValores:={}
	For nX =1 to Len(aCampos)
	If GetSx3Cache(AllTrim(aCampos[nx][2]),"X3_TIPO")=='N'
 AADD(aValores, aCampos[nx][4])
	Else
       AADD(aValores, ' ')
	   EndIf
	Next Nx
	oFWMsExcel:AddRow(cPlan1,cTab,aValores)






	//Ativando o arquivo e gerando o xml
	oFWMsExcel:Activate()
	oFWMsExcel:GetXMLFile(cArquivo)

	//Abrindo o excel e abrindo o arquivo xml
	oExcel := MsExcel():New()             //Abre uma nova conexão com Excel
	oExcel:WorkBooks:Open(cArquivo)     //Abre uma planilha
	oExcel:SetVisible(.T.)                 //Visualiza a planilha
	oExcel:Destroy()                        //Encerra o processo do gerenciador de tarefas
		


	QRYPRO->(DbCloseArea())
    If nAtual=0

		FWAlertInfo("Não encontramos registros para o filtro informado ", "Atenção FB602FAT")
	EndIf
	RestArea(aArea)
Return
