#INCLUDE "RWMAKE.CH"                                    
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.ch"
#INCLUDE "TBICONN.CH"

#DEFINE _sEnter  CHR(13)+CHR(10)
/*------------------------------------------------------------------------------*
| Func:  WBRFAT01()                                                      		|
| Autor: Valmor Marchi                                              			|
| Data:  12/01/2021                                                   			|
| Desc:  Função responsável pela geração de Relatório de Pedidos de Venda Por   |
|		 Vendedor em Excel, listando a cidade de entrega.								|
|																				|
| Alterações .:  /                                                            	|
*-------------------------------------------------------------------------------*/

User function WBRFAT01()
	Local _lMenu := .f.

	Private cPerg 	 := "TRCLI     "

	If Select("SX2") <> 0
		_lMenu := .t.
	Endif

	If !_lMenu
		RPCSetType(3)
		PREPARE ENVIRONMENT EMPRESA "03" FILIAL "00" MODULO "SIGAFAT"
	elseif FwCodEmp() <> "03"
		MsgAlert("Relatório Desenvolvido Exclusivamente para Empresa 03 - WB Congelados", "Exclusivo WB COngelados")
		Return
	Endif
	
	//Função que cria as perguntas/filtros que iremos usar no relatório, na SX1
	ValidPerg()

	//Função responsável por chamar a pergunta criada na função ValidaPerg, a variável PRIVATE cPerg, é passada.
	Pergunte(cPerg,.T.)

	Processa({|lEnd| GeraRel(_lMenu)}, 'Gerando Relatorio...')

Return


Static Function GeraRel(_lMenu)
	Local aArea        := GetArea()
    Local _sQuery        := ""
    Local oFWMsExcel
    Local oExcel
    Local cArquivo    := "C:\temp\WBrelPedXVendXCidade.xml"	
	Local _nTotal := 0
	Local _nAtual := 0
	Local _lOK := .T.
    Local _nStatPed := 0

	_nStatPed := MV_PAR07
	
	//Pegando os dados
   	_sQuery := "SELECT C5_NUM                " + _sEnter
	_sQuery += "     , C5_EMISSAO            " + _sEnter
	_sQuery += "     , C5_CLIENTE            " + _sEnter
	_sQuery += "  	 , C5_NOMCLI             " + _sEnter
	_sQuery += "  	 , C5_VEND1              " + _sEnter
	_sQuery += "  	 , A3_NOME    			 " + _sEnter
	_sQuery += "  	 , A1_MUN       		 " + _sEnter
	_sQuery += ",CASE WHEN (C5_LIBEROK = ''  AND C5_NOTA = '') THEN 'ABERTO'     " + _sEnter
	_sQuery += "      WHEN (C5_LIBEROK = 'S'  AND C5_NOTA = '') THEN 'LIBERADO'  " + _sEnter
	_sQuery += "  	  WHEN (C5_NOTA <> '') THEN 'ENCERRADO' END AS STATUS        " + _sEnter
	_sQuery += "  FROM SC5030 SC5            " + _sEnter
	_sQuery += "	 , SA3030 SA3            " + _sEnter
	_sQuery += "	 , SA1030 SA1            " + _sEnter
	_sQuery += "  WHERE SC5.D_E_L_E_T_ = ''  " + _sEnter
	_sQuery += "	AND SA3.D_E_L_E_T_ = ''  " + _sEnter
	_sQuery += "	AND SA1.D_E_L_E_T_ = ''  " + _sEnter
	_sQuery += "	AND A1_COD = C5_CLIENTE  " + _sEnter
	_sQuery += "	AND A3_COD = C5_VEND1    " + _sEnter
	
	If !Empty(mv_par01) .And. !Empty(mv_par02)
		_sQuery += "	AND C5_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' " + _sEnter
	EndIf

	Do Case
	Case _nStatPed == 2 //Abertos
		_sQuery += "	AND C5_LIBEROK = ''  " + _sEnter
		_sQuery += "	AND C5_NOTA = ''      " + _sEnter
	Case _nStatPed == 3 //Liberados
		_sQuery += "	AND C5_LIBEROK = 'S'  " + _sEnter
		_sQuery += "	AND C5_NOTA = ''      " + _sEnter
	Case _nStatPed == 4 //Encerrados 
		_sQuery += "	AND C5_NOTA <> ''      " + _sEnter
	EndCase

	_sQuery += "	AND C5_NUM BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' " + _sEnter
	_sQuery += "	AND A3_COD BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' " + _sEnter
	_sQuery += "	ORDER BY C5_VEND1, C5_NUM" + _sEnter
    TCQuery _sQuery New Alias "QRYPRO"
    
	Count to _nTotal
	ProcRegua(_nTotal)
	QRYPRO->(DbGoTop())

    //Criando o objeto que irá gerar o conteúdo do Excel
    oFWMsExcel := FWMSExcel():New()
     
	 /*
    //Aba 01 - Teste
    oFWMsExcel:AddworkSheet("Aba 1 Teste") //Não utilizar número junto com sinal de menos. Ex.: 1-
        //Criando a Tabela
        oFWMsExcel:AddTable("Aba 1 Teste","Titulo Tabela")
        //Criando Colunas
        oFWMsExcel:AddColumn("Aba 1 Teste","Titulo Tabela","Col1",1,1) //1 = Modo Texto
        oFWMsExcel:AddColumn("Aba 1 Teste","Titulo Tabela","Col2",2,2) //2 = Valor sem R$
        oFWMsExcel:AddColumn("Aba 1 Teste","Titulo Tabela","Col3",3,3) //3 = Valor com R$
        oFWMsExcel:AddColumn("Aba 1 Teste","Titulo Tabela","Col4",1,1)
        //Criando as Linhas
        oFWMsExcel:AddRow("Aba 1 Teste","Titulo Tabela",{11,12,13,sToD('20140317')})
        oFWMsExcel:AddRow("Aba 1 Teste","Titulo Tabela",{21,22,23,sToD('20140217')})
        oFWMsExcel:AddRow("Aba 1 Teste","Titulo Tabela",{31,32,33,sToD('20140117')})
        oFWMsExcel:AddRow("Aba 1 Teste","Titulo Tabela",{41,42,43,sToD('20131217')})
     
     */
    //Aba 02 - Pedidos
    oFWMsExcel:AddworkSheet("Pedidos")
        //Criando a Tabela
        oFWMsExcel:AddTable("Pedidos","Pedidos")
		oFWMsExcel:AddColumn("Pedidos","Pedidos","Emissão",1)
        oFWMsExcel:AddColumn("Pedidos","Pedidos","Pedido",1)
        oFWMsExcel:AddColumn("Pedidos","Pedidos","Cód. Cliente",1)
        oFWMsExcel:AddColumn("Pedidos","Pedidos","Nome Cliente",1)
        oFWMsExcel:AddColumn("Pedidos","Pedidos","Cód. Vendedor",1)
        oFWMsExcel:AddColumn("Pedidos","Pedidos","Nome vendedor",1)
        oFWMsExcel:AddColumn("Pedidos","Pedidos","Cidade",1)
		oFWMsExcel:AddColumn("Pedidos","Pedidos","Status",1)
        //Criando as Linhas... Enquanto não for fim da query
        While !(QRYPRO->(EoF()))
			
			_nAtual++
        	IncProc("Processando registro " + cValToChar(_nAtual) + " de " + cValToChar(_nTotal) + "...")

            oFWMsExcel:AddRow("Pedidos","Pedidos",{;
													DTOC(STOD(QRYPRO->C5_EMISSAO)),;
													QRYPRO->C5_NUM,;
													QRYPRO->C5_CLIENTE,;
													QRYPRO->C5_NOMCLI,;
													QRYPRO->C5_VEND1,;
													QRYPRO->A3_NOME,;
													QRYPRO->A1_MUN,;
													QRYPRO->STATUS;
            })
         
            //Pulando Registro
            QRYPRO->(DbSkip())
        EndDo
     

	//Caso o arquivo já exista, tenta excluir primeiro
	If File(cArquivo)
		If FERASE(cArquivo) == -1
			MsgStop('Falha na deleção do Arquivo. Tente excluir manualmente o arquivo em '+cArquivo+" e refaça o processo.")
			_lOK := .F.
		EndIf
	EndIf

	If _lOK
		
		//Ativando o arquivo e gerando o xml
		oFWMsExcel:Activate()
		oFWMsExcel:GetXMLFile(cArquivo)

		//Valida se o Excel se está instalado no computador
		If !ApOleClient("MSExcel")
			MsgAlert("Microsoft Excel não instalado! Arquivo não poderá ser exibido.")
		Return

		EndIf     
		//Abrindo o excel e abrindo o arquivo xml
		oExcel := MsExcel():New()             //Abre uma nova conexão com Excel
		oExcel:WorkBooks:Open(cArquivo)       //Abre uma planilha
		oExcel:SetVisible(.T.)                //Visualiza a planilha
		oExcel:Destroy()                      //Encerra o processo do gerenciador de tarefas
		
		QRYPRO->(DbCloseArea())
		RestArea(aArea)
	Endif

	If !_lMenu
		RESET ENVIRONMENT
	Endif
Return



Static Function ValidPerg()
	Local aArea  := SX1->(GetArea())
	Local aRegs := {}
	Local i,j

	AADD(aRegs,{cPerg,"01","Data de          ?","Data de            ?","Data de            ?","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"02","Data ate         ?","Data ate           ?","Data ate           ?","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"03","Pedido de        ?","Pedido de          ?","Pedido de          ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SC5",""})
	AADD(aRegs,{cPerg,"04","Pedido ate       ?","Pedido ate         ?","Pedido ate         ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SC5",""})
	AADD(aRegs,{cPerg,"05","Vendedor de      ?","Vendedor de        ?","Vendedor de        ?","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(aRegs,{cPerg,"06","Vendedor ate     ?","Vendedor ate       ?","Vendedor ate       ?","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})	
	AADD(aRegs,{cPerg,"07","Status           ?","Status             ?","Status             ?","mv_ch7","C",01,0,0,"C","","mv_par07","Todos","","","","","Abertos","","","","","Liberados","","","","","Encerrados","","","","","","","","","",""})

	DbselectArea('SX1')
	SX1->(DBSETORDER(1))
	For i:= 1 To Len(aRegs)
		If ! SX1->(DBSEEK( AvKey(cPerg,"X1_GRUPO") +aRegs[i,2]) )
			Reclock('SX1', .T.)
			FOR j:= 1 to SX1->( FCOUNT() )
				IF j <= Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				ENDIF
			Next j
			SX1->(MsUnlock())
		Endif
	Next i 
	RestArea(aArea) 
Return(cPerg)
