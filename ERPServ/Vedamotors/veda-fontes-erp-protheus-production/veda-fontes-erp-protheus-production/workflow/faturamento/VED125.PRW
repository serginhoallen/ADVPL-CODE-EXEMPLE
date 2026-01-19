#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED125       บAutor                 บ Data ณ  02/05/07       ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Workflow de Entrada de Pedido de Venda no Sistema          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED125A(_xPed)

	fEnviaWFPedido(_xPed, "")

Return       

User Function VED125P(_xPed, _xEmail)

	fEnviaWFPedido(_xPed, _xEmail)

Return

User Function VED125()

Local odlg,oSay1,oNum,oGrp3,oSBtn4,oSBtn5
Local aCond:={}, cCond := ""

cPedido := space(06)                        
nRadio  := 1
cEmail  := ""
lpri	:= .T.

GeraMarca()
                                                                              
Return

//*********************************************************************************
Static Function GeraMarca()

public aCampos := {}

aAdd(aCampos,{ "NUM"    ,"C", 06  , 0})
aAdd(aCampos,{ "EMISSAO","D", 08  , 0})
aAdd(aCampos,{ "CLIENTE","C", 25  , 0})
aAdd(aCampos,{ "ENVIAR","C", 01  , 0})
aAdd(aCampos,{ "OK"     ,"C", 02  , 0})

cTrab := CriaTrab(aCampos)
If (Select("TRB") <> 0)
	dbSelectArea("TRB")
	dbCloseArea("TRB")
End
dbUseArea(.T.,,cTrab,"TRB",nil,.F.)
dbSelectArea("TRB")

cQry := ""
cQry += " SELECT C5_NUM, C5_CLIENTE, C5_LOJACLI, C5_EMISSAO, C5_WF, A1_NOME "
cQry += " FROM " + RetSqlName("SC5") + " SC5, " + RetSQLName("SA1") + " SA1 "
cQry += " WHERE SC5.C5_FILIAL = '" + xFilial("SC5") + "'"
cQry += " AND SA1.A1_FILIAL = '" + xFilial("SA1") + "'"
cQry += " AND SC5.C5_CLIENTE = SA1.A1_COD "
cQry += " AND SC5.C5_LOJACLI = SA1.A1_LOJA "
cQry += " AND SC5.D_E_L_E_T_<> '*' AND C5_WF <> '0' "
cQry += " AND SA1.D_E_L_E_T_<> '*' "
cQry += " ORDER BY C5_NUM "
If Select("QRY") <> 0
	dbSelectArea("QRY")
	dbCloseArea("QRY")
Endif
TCQUERY cQry NEW ALIAS "QRY"
DbSelectArea("QRY")
DbGotop()
nTotOrc := QRY->(RECCOUNT())
While !EOF()
	RecLock("TRB",.T.)
	TRB->NUM     := QRY->C5_NUM
	TRB->EMISSAO := STod(QRY->C5_EMISSAO)
	TRB->CLIENTE := QRY->A1_NOME
	TRB->ENVIAR	 := "S"
	MsUnlock("TRB")
	DbSelectArea("QRY")
	DbSkip()
Enddo

aCampos := {}
aAdd(aCampos,{ "OK"     ,""," "})
aadd(aCampos,{ "NUM"    ,"","Pedido"})
aadd(aCampos,{ "EMISSAO","","Emissao"})
aadd(aCampos,{ "CLIENTE","","Cliente"})
aadd(aCampos,{ "ENVIAR","","Enviar"})    

DbSelectArea("TRB")
DbGotop()

if lpri
	PRIVATE cMarca
	PRIVATE cCadastro := OemToAnsi("Workflow de Entrada de Pedido de Venda")
	aRotina := {{"Enviar","U_ProcRee", 0 , 2}}

	cMarca := GetMark()
	MarkBrow("TRB","OK",,aCampos,,cMarca)
endif

Return

//****************************************************************************
User Function ProcRee()

@ 0,0 TO 250,350 DIALOG oDlg1 TITLE "Workflow de Entrada de Pedido de Venda"
@ 040,010 SAY "Para continuar clique em ok."
@ 110,100 BMPBUTTON TYPE 1 ACTION fOk()
@ 110,130 BMPBUTTON TYPE 2 ACTION Close(oDlg1)
ACTIVATE DIALOG oDlg1 CENTER


Return

//****************************************************************************
Static Function fOK()
	Processa({|| ConPed() },"Envio de Confirma de Pedido de Venda...")
	Close(oDlg1)
	GeraMarca()
Return

//*********************************************************************************
Static Function ConPed

lpri	:= .F.
ProcRegua(nTotOrc)

DbSelectArea("TRB")
DbGotop()

While !EOF()
	Incproc("Processando Pedido Nr. --> " + TRB->NUM)
	if !Marked("OK")
		TRB->(DbSkip())
		Loop
	Endif

	fEnviaWFPedido(TRB->NUM, "")	

	DbSelectArea("TRB")
	DbSkip()

Enddo 
      
Return

//-------------------------------------------------------------------------
Static Function fEnviaWFPedido(cPed, cEmPrt)

	DbSelectArea("SC5")
	DbSetOrder(1)
	DbSeek(xFilial("SC5")+cPed)
	
	cTitulo := ""
	If SC5->C5_WF == "1"
		cTitulo := "Confirma็ใo do Pedido "
	EndIf

	If SC5->C5_WF == "2"
		cTitulo := "Altera็ใo do Pedido "
	EndIf

	if SC5->C5_TIPO = 'N'
		DbSelectArea("SC5")
		cPedido  := SC5->C5_NUM
		cRepres  := SC5->C5_VEND1
		cCli     := SC5->C5_CLIENTE
 		cLoja    := SC5->C5_LOJACLI
 		nFrete   := SC5->C5_FRETE
		DbSelectArea("SA1")
		DbSetOrder(1)
		cEmailcli    := ""
		cEmailRepres := ""
		if DbSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI,.T.)  
			cEmailcli := SA1->A1_EMAIL
		end if  
		if !Empty(cEmPrt)
			cEmailcli:=cEmPrt
		EndIf

  
		DbSelectArea("SA3")
		DbSetOrder(1)
		DbSeek(xFilial("SA3")+cRepres,.T.)
		cEmailRepres := SA3->A3_EMAIL
		if !empty(cEmailRepres) .OR. !empty(cEmailcli)

			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI,.T.)
	  
    
		    cProcess := "105003"
			cStatus  := "105003"
			oProcess := TWFProcess():New(cProcess,OemToAnsi("Confirmacao de Pedido"))
			oProcess:NewTask(cStatus,"\WORKFLOW\CONFIRMAPED.HTM")   
	
			RastreiaWF(oProcess:fProcessID+"."+oProcess:fTaskID,cProcess,cStatus,"Iniciando Processo de Importacao de Orcamento","WorkFlow")
			oProcess:cSubject := "Confirmacao de Pedido"
			oProcess:bReturn  := ""
			oHTML := oProcess:oHTML	 
			//Topo do Pedido                 
			oHtml:ValByName("TITULO",cTitulo)
			oHtml:ValByName("TOPPED",cPedido) 
	                    
			//Preenchendo cabe็alho da Confirma็ใo
			//oHtml:ValByName("PEDIDO",cPedido)
			oHtml:ValByName("CLIENTE",SA1->A1_COD+"/"+SA1->A1_LOJA+" - " +SA1->A1_NOME)
			oHtml:ValByName("END",SA1->A1_END)
			oHtml:ValByName("CIDADE",SA1->A1_MUN+" / " + SA1->A1_EST)
			oHtml:ValByName("CNPJ",SA1->A1_CGC)
			oHtml:ValByName("EMISSAO",SC5->C5_EMISSAO)
			DbSelectArea("SE4")
			DbSetOrder(1)
			DbSeek(xFilial("SE4")+SC5->C5_CONDPAG,.T.)
			oHtml:ValByName("CONDICAO",SE4->E4_DESCRI)
			DbSelectArea("SA4")
			DbSetOrder(1)
			if DbSeek(xFilial("SA4")+SC5->C5_TRANSP,.T.)
		    	oHtml:ValByName("TRANSPORTADORA",SA4->A4_NOME) 
		      else
        		oHtml:ValByName("TRANSPORTADORA","")	
		    end if		
			//Preenchendo itens
			DbSelectArea("SC6")
			DbSetOrder(1)
			DbSeek(xFilial("SC6")+cPedido,.T.)	
			//variแveis de totalizacao
			nAcres  := 0
			nIPI    := 0
			nSeguro	:= 0
			nDesp   := 0
			nMerc   := 0
			nTotg   := 0	
			While SC6->C6_NUM = cPedido
				if (SC6->C6_QTDVEN-SC6->C6_QTDENT) > 0 .AND. (SC6->C6_BLQ <> "R") // verificacao de quantidade entregue ou eliminado residuo
					DbSelectArea("SB1")
					DbSetOrder(1)
					DbSeek(xFilial("SB1")+SC6->C6_PRODUTO)           
					nAliIPI := SB1->B1_IPI/100
					AAdd((oHtml:ValByName("IT.ITEM")) ,SC6->C6_ITEM)
				    AAdd((oHtml:ValByName("IT.CODIGO" )),ALLTRIM(SC6->C6_PRODUTO))
					AAdd((oHtml:ValByName("IT.DESCRICAO" )) ,ALLTRIM(SB1->B1_DESC))
					AAdd((oHtml:ValByName("IT.UM" )) ,SC6->C6_UM)
				    AAdd((oHtml:ValByName("IT.QTDE" )) ,TRANSFORM(SC6->C6_QTDVEN,"@E 999,999.99"))
				    AAdd((oHtml:ValByName("IT.VLRUNIT" )) ,TRANSFORM(SC6->C6_PRCVEN,"@E 999,999.9999"))
					AAdd((oHtml:ValByName("IT.TOTAL" )) ,TRANSFORM(SC6->C6_QTDVEN * Round(SC6->C6_PRCVEN,4),"@E 99,999,999.99"))
					AAdd((oHtml:ValByName("IT.PEDCLI" )) ,SC6->C6_PEDCLI)
					AAdd((oHtml:ValByName("IT.ENTREGA" )) ,SC6->C6_ENTREG)
					//tratamento para buscar IPI
					nITipi := 0
					DbSelectArea("SF4")
					DbSetOrder(1)		
					if DbSeek(xFilial("SF4")+SC6->C6_TES,.T.)
						if SF4->F4_IPI = "S"
						   nITipi := (SC6->C6_QTDVEN * Round(SC6->C6_PRCVEN,4)) * nAliIPI
						end if
					end if		                                                         
					//fim tratamento IPI		
					nIpi     += nITipi
					nMerc    += Round(SC6->C6_PRCVEN * SC6->C6_QTDVEN,2)
			   	    //nTotg    += ROUND(SC6->C6_PRCVEN,4) * SC6->C6_QTDVEN
				endif // verificacao de quantidade entregue ou eliminado residuo
				DbSelectArea("SC6")
				DbSkip()	 
			End                   
			//IPI FRETE
			if nFrete > 0
	   			nIpi := nIpi + (((nFrete / nMerc) * (nIpi / nMerc)) * nMerc)
			end if
			//
			DbSelectArea("SC5")
			oHtml:ValByName("TOTMERCADORIA",TRANSFORM(nMerc,"@E 99,999,999.99"))
			oHtml:ValByName("FRETE",TRANSFORM(SC5->C5_FRETE,"@E 99,999,999.99"))
			oHtml:ValByName("SEGURO",TRANSFORM(SC5->C5_SEGURO,"@E 99,999,999.99"))
			oHtml:ValByName("DESPESAS",TRANSFORM(SC5->C5_DESPESA,"@E 99,999,999.99"))
			oHtml:ValByName("IPI",TRANSFORM(nIpi,"@E 99,999,999.99"))
			oHtml:ValByName("ICM",TRANSFORM(SC5->C5_ICMRET,"@E 99,999,999.99"))
			oHtml:ValByName("TOTALGERAL",TRANSFORM(nMerc+SC5->C5_FRETE+SC5->C5_SEGURO+SC5->C5_DESPESA+nIpi+SC5->C5_ICMRET,"@E 99,999,999.99"))
			//Posicionando no Representante
			cEmail := ""
			if !empty(cEmailRepres) .AND. !empty(cEmailcli)
	   			cEmail := alltrim(cEmailRepres) + ";" + alltrim(cEmailcli)
			 else
       			if !empty(cEmailRepres)
			       cEmail := alltrim(cEmailRepres)
         		  else
            		cEmail := alltrim(cEmailcli)
       			end if
    		end if
			oProcess:cTo := cEmail
			//Conout("Enviado email de Confirmacao de Pedido.")
			//RastreiaWF(oProcess:fProcessID+'.'+oProcess:fTaskID,oProcess:fProcCode,'101000','Processo de Importacao de Orcamento!')
			oProcess:Start()	
			
			U_VDGRAVLG("VED125",cEmail,"Confirmacao de Pedido "+SC5->C5_NUM ,"","I")


		endif  //email representante
	endif //tipo = n

	DbSelectArea("SC5")
	DbSetOrder(1)
	if DbSeek(xFilial("SC5")+cPed)
		RecLock("SC5",.F.)
		SC5->C5_WF   := "0"
		MsUnlock("SC5")
	endif

Return   


