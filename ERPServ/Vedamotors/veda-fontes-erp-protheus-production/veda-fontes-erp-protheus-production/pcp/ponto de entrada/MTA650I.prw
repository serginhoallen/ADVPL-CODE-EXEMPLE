#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.ch"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMTA650I    บ Autor ณ Adriano           บ Data ณ  30/03/2005ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Envia Workflow qdo H4_VIDAACU > H4_VIDAUTI                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA650                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function MTA650I                           
/*	//// PE desabilitado em 14/08/2018 em reuniใo com Ademir, Thagor e Nina.
******************************************************************************
	Private cProduto := SC2->C2_PRODUTO
	Private cNum     := SC2->C2_NUM
	
	// Revisa prioridade de Ordens de Produ;'ao conforme produto (SB1->B1_PRIOR)
	U_A650PRIO()
	
	//Verificando a existencia de ferramentas para o produto
	cQry := ""
	cqry += "SELECT G2_FERRAM FROM SG2010 "
	cQry += "WHERE D_E_L_E_T_ <> '*' AND G2_PRODUTO = '" + cProduto + "' AND G2_FERRAM <> '' "

	If Select("QRY") <> 0
		dbSelectArea("QRY")
		dbCloseArea("QRY")
	Endif	
	
	TCQUERY cQry NEW ALIAS "QRY"
	
	DbGotop()
	
	While !EOF()
	    acuatu   := 0
	    vidauti    := 0
	    qtdprod  := 0
		DbSelectArea("SH4")
		DbSetOrder(1)
		
		if DbSeek(xFilial("SH4")+QRY->G2_FERRAM)  
			acuatu := SH4->H4_VIDAACU
			vidauti := SH4->H4_VIDAUTI
			nomef := QRY->G2_FERRAM + "-" + SH4->H4_DESCRI

			//Guardando Quantidade da OP
			qtdprod := SC2->C2_QUANT	
			//Verificando se o Produto ้ UN OU ML
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial("SB1")+SC2->C2_PRODUTO)
			if SB1->B1_UM == "ML"
				qtdprod := qtdprod * 1000		
			endif	
			RECLOCK("SH4",.F.)
			SH4->H4_VIDAACU := SH4->H4_VIDAACU + 	qtdprod
			SH4->(MSUnlock())
		endif	
		acuatu := acuatu + qtdprod	
		if (acuatu) > vidauti .AND. (vidauti > 0)  .and. cFilant=="01"
			enviaWF(cNum,nomef,acuatu,vidauti)
		endif
		DbSelectArea("QRY")
	    DbSkip()
	End
	DbCloseArea("QRY")
*/

Return  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMTA650I   บAutor  ณMicrosiga           บ Data ณ  08/14/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function EnviaWF(op,ferramenta,acumulado,vidautil)

LOCAL i1, oProcess, oHTML, cNum, cCond := ""
                  
	
  	// Cria um novo processo...
		cProcess := "110001"
		cStatus  := "110001"
		oProcess := TWFProcess():New(cProcess,OemToAnsi("WF - Producao"))
		
		//Abre o HTML criado
		oProcess:NewTask(cStatus,"\WORKFLOW\WFMANF.htm")
		
		// Cria LOG de rastreamento do WF
 		RastreiaWF(oProcess:fProcessID+"."+oProcess:fTaskID,cProcess,cStatus,"Iniciando Processo WF PRODUCAO",Substr(cUsuario,7,14))
		oProcess:cSubject := "Controle de Ferramentas" 
		oProcess:bReturn  := ""
		//oProcess:bTimeOut := {{"U_MT130WFRET(2)",0,5,0}}
		oHTML := oProcess:oHTML
		  
		// Preenchimento do cabe็alho da solicita็ใo
		oHtml:ValByName("dataatual",DTOC(dDatabase))
		oHtml:ValByName("OP" ,op)
		oHtml:ValByName("ferramenta" ,ferramenta)
		oHtml:ValByName("acuatu"  ,acumulado)
		oHtml:ValByName("vidauti"  ,vidautil)

		cEmail := "producao@vedamotors.com.br"
		oProcess:cTo := cEmail //Coloque aqui o destinatario do Email.
		Conout("Enviado para o e-mail: " + cEmail)
		oProcess:Start()  
		
		U_VDGRAVLG("PCPFERRAMENTA",cEmail,"Controle de Ferramentas "+ferramenta ,"","I")

		//WFSendMail()
Return
