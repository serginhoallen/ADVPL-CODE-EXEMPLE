#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NWLSELPED ºAutor  ³Microsiga           º Data ³  05/12/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User function NWLSELPV()
*************************
	Local _stru:={}
	Local aCpoBro := {}
	Local oDlg
	Local aCores := {}
	
	Local bProcessa := {|| Processa({||fIntegra(oDlg)},"Integração","Integrando Pedidos, aguarde...")}
	Local bCancel   := {|| TTRB->(dbGoTop()),oDlg:End()}
	
	Private lInverte := .F.
	Private cMark   := GetMark()
	Private oMark
	Private cPerg     := "NWLSELPV"
	
	////Cria o Botao de Imprimir
	aButtons := {}
		
	fAjusSX1()
	If !Pergunte(cPerg,.T.)
		Return
	EndIf
	
	//Cria um arquivo de Apoio
	AADD(_stru,{"OK"    	 ,"C"	,2		,0		})
	AADD(_stru,{"FILIAL"	 ,TAMSX3("C6_FILIAL")[3]	,TAMSX3("C6_FILIAL")[1]		,TAMSX3("C6_FILIAL")[2]		})
	AADD(_stru,{"PEDIDO"	 ,TAMSX3("C6_NUM")[3]		,TAMSX3("C6_NUM")[1]		,TAMSX3("C6_NUM")[2]		})
	AADD(_stru,{"EMISSAO"    ,TAMSX3("C5_EMISSAO")[3]	,TAMSX3("C5_EMISSAO")[1]	,TAMSX3("C5_EMISSAO")[2]	})
	AADD(_stru,{"CLIENTE" 	 ,TAMSX3("C6_CLI")[3]		,TAMSX3("C6_CLI")[1]		,TAMSX3("C6_CLI")[2]	})
	AADD(_stru,{"LOJA"       ,TAMSX3("C6_LOJA")[3]	,TAMSX3("C6_LOJA")[1]	,TAMSX3("C6_LOJA")[2]		})
	AADD(_stru,{"STATUS"	 ,"C"	,2		,0		})
	
	cArq:=Criatrab(_stru,.T.)
	DBUSEAREA(.t.,,carq,"TTRB")

	//Alimenta o arquivo de apoio com os registros do cadastro de clientes (SA1)
	cQuery := ""
	cQuery += " SELECT C6_FILIAL FILIAL, C6_NUM PEDIDO, C5_EMISSAO EMISSAO, C6_CLI CLIENTE, C6_LOJA LOJA " + CRLF
	cQuery += " FROM " + RetSqlName("SC6") + " SC6 " + CRLF
	cQuery += " LEFT JOIN  " + RetSqlName("SC5") + " SC5 ON C5_FILIAL=C6_FILIAL AND C6_NUM=C5_NUM" + CRLF
	cQuery += " WHERE " + CRLF
	cQuery += " SC6.D_E_L_E_T_ = '' AND " + CRLF
	//cQuery += " (SC7.C7_QUJE < SC7.C7_QUANT) AND SC7.C7_RESIDUO = ' ' AND" + CRLF
	cQuery += " SC6.C6_FILIAL = '" + xFilial("SC6") + "' AND" + CRLF
	cQuery += " C6_CLI between '" +mv_par01+ "' and '" +mv_par03+ "' AND" + CRLF  
	cQuery += " C5_EMISSAO BETWEEN '" +DtoS(mv_par05)+ "' AND '" +DtoS(mv_par06)+ "'" + CRLF
	cQuery += " GROUP BY C6_FILIAL, C6_NUM, C5_EMISSAO, C6_CLI, C6_LOJA " + CRLF 	
	
	cAliasZ0 := GetNextAlias()
	If Select(cAliasZ0) <> 0
		(cAliasZ0)->(dbCloseArea())
	EndIf
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasZ0,.T.,.T.)
	TcSetField(cAliasZ0,"EMISSAO",TamSx3("C5_EMISSAO")[3],TamSx3("C5_EMISSAO")[1],TamSx3("C5_EMISSAO")[2]) 

	(cAliasZ0)->(dbGoTop())
	While !(cAliasZ0)->(EOF())

		DbSelectArea("TTRB")
		RecLock("TTRB",.T.)
		TTRB->FILIAL     :=  (cAliasZ0)->FILIAL
		TTRB->PEDIDO     :=  (cAliasZ0)->PEDIDO	
		TTRB->EMISSAO    :=  (cAliasZ0)->EMISSAO	
		TTRB->CLIENTE    :=  (cAliasZ0)->CLIENTE
		TTRB->LOJA	     :=  (cAliasZ0)->LOJA	
  		TTRB->STATUS	 := "0" //Verde	
		MsunLock()

		(cAliasZ0)->(dbSkip())
	EndDo
	(cAliasZ0)->(DbCloseArea())

	//Define as cores dos itens de legenda.
	aCores := {}
	
	//Define quais colunas (campos da TTRB) serao exibidas na MsSelect
	aCpoBro	:= {{ "OK"			,, "Mark"           ,"@!"},;
				{ "FILIAL"		,, "Filial"         ,"@!"},;
				{ "PEDIDO"		,, "Pedido"         ,"@!"},;
				{ "EMISSAO"		,, "Emissao"        ,"@!"},;
				{ "CLIENTE"		,, "Cliente"        ,"@!"},;
				{ "LOJA"    	,, "Loja"           ,"@1!"}}
//				{ "PO_NUM"		,, "PO_Num"         ,"@!"}}			
	
	//Cria uma Dialog
	DEFINE MSDIALOG oDlg TITLE "Integrar Pedidos de Venda" From 9,0 To 345,800 PIXEL
	DbSelectArea("TTRB")
	DbGotop()
	
	//Cria a MsSelect
	oMark := MsSelect():New("TTRB","OK","",aCpoBro,@lInverte,@cMark,{17,1,150,400},,,,,aCores)
	oMark:bMark := {| | Disp()}
	//Exibe a Dialog
	//ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| oDlg:End()},{|| oDlg:End()})
	Activate MSDialog oDlg          On Init EnchoiceBar(oDlg, bProcessa,bCancel,,aButtons) Centered
	
	
	//Fecha a Area e elimina os arquivos de apoio criados em disco.
	TTRB->(DbCloseArea())
	Iif(File(cArq + GetDBExtension()),FErase(cArq  + GetDBExtension()) ,Nil)
Return

//Funcao executada ao Marcar/Desmarcar um registro.
Static Function Disp()
	RecLock("TTRB",.F.)
	If Marked("OK")	
		TTRB->OK := cMark
	Else
		TTRB->OK := ""
	Endif
	MSUNLOCK()
	oMark:oBrowse:Refresh()
Return()

Static Function fIntegra(oDlg)
******************************
Local aDados := {}
Local aPedidos := {} 
Local cRetorno := ""
Local cFuncao := "integrar"

Begin Transaction

TTRB->(DbGotop())	
While TTRB->(!Eof())	
	If !Empty(TTRB->OK)
		AADD(aPedidos,TTRB->PEDIDO)
	EndIf
	TTRB->(DbSkip())
EndDo

If Len(aPedidos) > 0                          
	ASort(aPedidos)
	cRetorno := Processa( { || U_NWL010(cFuncao, aPedidos) },"Integrando pedido !!")
EndIf

End Transaction

oDlg:End()

Return

Static Function fAjusSX1()
//**************************
Local aTam
Local aHelpPor := {}

	cValid   := ""
	cF3      := ""
	cPicture := ""
	cDef01   := ""
	cDef02   := ""
	cDef03   := ""
	cDef04   := ""
	cDef05   := ""
	
	aTam	:= TamSX3("A1_COD")
	//u_zPutSX1(cPerg, "01", "Filial de:",        "MV_PAR01", "MV_CH0", "C", 02						, 0, "G", cValid,       "SM0", cPicture,        cDef01,  cDef02,        cDef03,        cDef04,    cDef05, "Informe a filial inicial")
	u_zPutSX1(cPerg, "01", "Cliente De?",        "MV_PAR01", "MV_CH1", aTam[3],aTam[1],aTam[2], "G", cValid,       "SA1", cPicture,        cDef01,  cDef02,        cDef03,        cDef04,    cDef05, "Informe o fornecedor inicial")
	aTam	:= TamSX3("A1_LOJA")
	u_zPutSX1(cPerg, "02", "Loja De?",      		"MV_PAR02", "MV_CH2", aTam[3],aTam[1],aTam[2], "G", cValid,       "SA1", cPicture,        cDef01,  cDef02,        cDef03,        cDef04,    cDef05, "Informe a loja inicial")
	aTam	:= TamSX3("A1_COD")
	u_zPutSX1(cPerg, "03", "Cliente Ate?",       "MV_PAR03", "MV_CH3", aTam[3],aTam[1],aTam[2], "G", cValid,       "SA1", cPicture,        cDef01,  cDef02,        cDef03,        cDef04,    cDef05, "Informe o fornecedor inicial")
	aTam	:= TamSX3("A1_LOJA")
	u_zPutSX1(cPerg, "04", "Loja Ate?",        		"MV_PAR04", "MV_CH4", aTam[3],aTam[1],aTam[2], "G", cValid,       "SA1", cPicture,        cDef01,  cDef02,        cDef03,        cDef04,    cDef05, "Informe a loja inicial")
	aTam	:= TamSX3("F2_EMISSAO")
	u_zPutSX1(cPerg, "05", "Data Emissao de?",      "MV_PAR05", "MV_CH5", aTam[3],aTam[1],aTam[2], "G", cValid,       "", cPicture,        cDef01,  cDef02,        cDef03,        cDef04,    cDef05, "Informe o data inicial")
	u_zPutSX1(cPerg, "06", "Data Emissao até ?",    "MV_PAR06", "MV_CH6", aTam[3],aTam[1],aTam[2], "G", cValid,       "", cPicture,        cDef01,  cDef02,        cDef03,        cDef04,    cDef05, "Informe a data final")
	
//       u_zPutSX1(cPerg,"01",OemToAnsi("Fornecedor De?"),"","","mv_ch1",aTam[3],aTam[1],aTam[2],0,"G","","SA2","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,{},{})
 //      u_zPutSX1(cPerg,"02",OemToAnsi("Loja De?"),"","","mv_ch2",aTam[3],aTam[1],aTam[2],0,"G","","SA2","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,{},{})
 //      u_zPutSX1(cPerg,"03",OemToAnsi("Fornecedor Ate?"),"","","mv_ch3",aTam[3],aTam[1],aTam[2],0,"G","","SA2","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,{},{})
//      u_zPutSX1(cPerg,"04",OemToAnsi("Loja Ate?"),"","","mv_ch4",aTam[3],aTam[1],aTam[2],0,"G","","SA2","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,{},{})
       //u_zPutSX1(cPerg, "05","Data Emissao de ? : ","","","mv_ch5",aTam[3],aTam[1],aTam[2],0,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,{},{})
       //u_zPutSX1(cPerg, "06","Data Emissao até ? : ","","","mv_ch6",aTam[3],aTam[1],aTam[2],0,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,{},{})

Return