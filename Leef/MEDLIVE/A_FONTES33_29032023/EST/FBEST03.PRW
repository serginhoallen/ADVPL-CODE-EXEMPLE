//Bibliotecas
#Include "Protheus.ch"
#Include "TopConn.ch"

//Constantes
#Define STR_PULA    Chr(13)+Chr(10)

/*/{Protheus.doc} FB603FAT
Fun√ß√£o que cria um exemplo de FWMsExcel
@author Paulo Soares
@since 06/02/2022
@version 1.0
    @example
    FB603FAT()
/*/

User Function FBEST03()


fSldSpark()
	//RptStatus({|| fAguarde()}, "Aguarde...", "Executando rotina...")


Return

Static Function fAguarde()
	Local aArea        := GetArea()
	Local cQuery2        := ""
	Local oFWMsExcel
	Local oExcel
	Local cArquivo    := GetTempPath()+'FBEST03.xml'
	Local cPlan1:='Produtos x Spark'
	Local cTab:="Relatorio"
	STATIC aCampos:={}
	Local nX:=0
	Local nAtual := 0
	Local nTotal := 0
	Local cValor
	Local aTotal :={}
	Local  nPos:=0
	Local aProd:={}
    	Local aValores:={}
	AADD(aCampos, {"SB1","B1_COD",1,0})
	AADD(aCampos, {"SB1","B1_DESC",2,0})
	AADD(aCampos, {"SB2","B2_QATU",3,0})
	AADD(aCampos, {"SB2","B2_QATU",4,0})
	AADD(aCampos, {"SBF","BF_LOCALIZ",5,0})
	AADD(aCampos, {"SB8","B8_LOTECTL",6,0})

	If SELECT("QRYPRO")>0
		dbselectarea("QRYPRO")
		QRYPRO->(DbCloseArea())
	Endif

	cQuery2:="SELECT B1_COD ,B1_DESC , B2_QATU, FROM  " +  RetSqlName("SB1") + " SB1 ," + RetSqlName("SB2") + " SB2 WHERE SB1.B1_FILIAL =SB2.B2_FILIAL AND SB1.B1_LOCPAD =SB2.B2_LOCAL"
	cQuery2+=" AND SB1.B1_COD=SB2.B2_COD AND SB1.D_E_L_E_T_ =' ' AND SB2.D_E_L_E_T_ =' ' AND B1_FILIAL ='0101' AND B1_LOCPAD ='01' AND B1_MSBLQL =2"


	TCQuery cQuery2 New Alias "QRYPRO"
	Count To nTotal
	SetRegua(nTotal)

	//Percorre todos os registros da query
	QRYPRO->(DbGoTop())
	While !(QRYPRO->(EoF()))
		AADD(aProd, {QRYPRO-> B1_COD, QRYPRO->B1_DESC,QRYPRO->B2_QATU})
		QRYPRO->(DbSkip())
	EndDo


	//Criando o objeto que ir√° gerar o conte√∫do do Excel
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


	//Ativando o arquivo e gerando o xml
	oFWMsExcel:Activate()
	oFWMsExcel:GetXMLFile(cArquivo)

	//Abrindo o excel e abrindo o arquivo xml
	oExcel := MsExcel():New()             //Abre uma nova conex√£o com Excel
	oExcel:WorkBooks:Open(cArquivo)     //Abre uma planilha
	oExcel:SetVisible(.T.)                 //Visualiza a planilha
	oExcel:Destroy()                        //Encerra o processo do gerenciador de tarefas
	QRYPRO->(DbCloseArea())
    If nAtual=0

		FWAlertInfo("N√£o encontramos registros para o filtro informado ", "Aten√ß√£o FB602FAT")
	EndIf
	RestArea(aArea)
Return



Static Function fSldSpark()
   // Recupera handler da conex„o atual com o DBAccess
  // Esta conex„o foi feita pelo Framework do AdvPL, usando TCLink()
  Local nHndERP := AdvConnection()
  Local cDBOra  := "POSTGRES/SPARK_PROD"
  Local cSrvOra := "192.168.1.247"
  Local nHndOra := -1
  Local cQuery2:=" "
  Local cQuery  := ''
  Local nTotal:=0
  Local aValores:={}
   Local aVet:={}
  Local nPort:=7890
   

If Upper(cEnvServer) $ "MEDILAR/TI/COMPILA/VALIDA"
        cDBOra := "POSTGRES/SPARK_PROD"
           ElseIf Upper(cEnvServer) $ "TOTVS_25"
        cDBOra := "POSTGRES/SPARK_TESTES"
    Else 
        Return 
    EndIf
//ConOut( "ERP conectado - Handler = " + str( nHndERP, 4 ) )
   
  // Cria uma conex„o com um outro banco, outro DBAcces
  nHndOra := TcLink( cDbOra, cSrvOra, nPort )
  If nHndOra < 0
    UserException( "Falha ao conectar com " + cDbOra + " em " + cSrvOra )
  Endif
If SELECT("QRYSPK")>0
		dbselectarea("QRYSPK")
		QRYSPK->(DbCloseArea())
	Endif
                cQuery2:= " SELECT mi.item_nr,"
				cQuery2+= " ml.name AS lote,"
				cQuery2+= " ml.bestbeforeend AS validade,"
				cQuery2+= " '01'::text AS armazem,"
				cQuery2+= " ms.entity_lock as bloqueio,"
				cQuery2+= " sum("
				cQuery2+= 	" CASE ls.name::text !~~ 'DE0%'::text"
				cQuery2+= 	" WHEN true THEN ms.amount"
				cQuery2+= 	" ELSE 0::numeric"
				cQuery2+=	" END) AS disponivel,"
			    cQuery2+=	" sum("
				cQuery2+=	" CASE ls.name::text ~~ 'DE0%'::text"
				cQuery2+=		" WHEN true THEN ms.amount"
				cQuery2+=	" ELSE 0::numeric"
				cQuery2+=" END) AS aenderecar"
			    cQuery2+= " FROM mywms_itemdata mi"
			    cQuery2+=	" JOIN mywms_stockunit ms ON ms.itemdata_id = mi.id"
			    cQuery2+=	" JOIN mywms_lot ml ON ml.id = ms.lot_id"
				cQuery2+= " JOIN mywms_unitload mu ON mu.id = ms.unitload_id"
				cQuery2+= " JOIN los_storloc ls ON ls.id = mu.storagelocation_id"
				cQuery2+=" JOIN mywms_area ma ON ma.id = ls.area_id"
			    cQuery2+=" WHERE ms.entity_lock in (0,1) "
		        cQuery2+=	" GROUP BY mi.item_nr, ml.name, ml.bestbeforeend, ms.entity_lock"
	 TCQuery cQuery2 New Alias "QRYSPK"
	Count To nTotal
	SetRegua(nTotal)
	//Percorre todos os registros da query
	QRYSPK->(DbGoTop())
While !(QRYSPK->(EoF()))

    AADD(aVet, {QRYSPK-> item_nr, QRYSPK->lote,QRYSPK->disponivel,0})
QRYSPK->(DbSkip())
EndDo
  
  //ConOut( "Oracle conectado - Handler = " + str( nHndOra, 4 ) )
  //ConOut( "Banco = " + TcGetDB() )
  // Volta para conex„o ERP
  tcSetConn( nHndERP )
  //ConOut( "Banco = " + TcGetDB() )  
  // Fecha a conex„o com o Oracle
  TcUnlink( nHndOra )
  //ConOut( "Oracle desconectado" )
  // Mostra a conex„o ativa
  //ConOut( "Banco = " + TcGetDB() )
Return aVet
