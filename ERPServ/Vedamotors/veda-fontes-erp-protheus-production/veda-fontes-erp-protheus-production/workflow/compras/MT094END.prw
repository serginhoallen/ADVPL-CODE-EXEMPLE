#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO4     º Autor ³ AP6 IDE            º Data ³  05/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MT094END()
************************
Local cPedido    :=  PARAMIXB[1] // Numero do Pedido
Local cTipo      :=  PARAMIXB[2] // tipo do pedido
Local nOper      :=  PARAMIXB[3] // codigo de operação
Local cFil       :=  PARAMIXB[4] // Filial 
 
If nOper == 1   .and. Alltrim(cTipo) == 'PC' 
	U_MTapro(cPedido, cFil)
EndIf 

Return               
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO4     º Autor ³ AP6 IDE            º Data ³  05/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


User Function MTapro(cPedido, cFil)
***********************************
    Local aEmail	:= {}
    Local aSave:=SC7->(GetArea())
    Local cQuery:=""
    Local k
    
    SC7->(DBSetorder(1))
    SC7->(DBSeek(cFil+Subs(cPedido,1,tamsx3("C7_NUM")[1])))
    
	cQuery += "SELECT CR_USER "
	cQuery += "FROM "+RetSqlName("SCR")+" "
	cQuery += "WHERE "                                      
	cQuery += " CR_FILIAL = '"+cFil+"' "
	cQuery += " AND CR_NUM = '"+alltrim(cPedido)+"' "
	cQuery += " AND CR_DATALIB = ' ' "
	cquery += " AND CR_TIPO = 'PC' "
	cquery += " AND D_E_L_E_T_ <> '*'  "

	cQuery += "GROUP BY CR_USER " 
	
	If Select("TRB1") > 0
	     dbSelectARea("TRB1")
	     dbCloseArea()
	Endif
	
	TCQUERY cQuery NEW ALIAS "TRB1" //&cAlias

	While TRB1->(!eof())
		PSWOrder(1)
        If PSWSeek(TRB1->CR_USER ,.T.)
	        _aRet := PSWRet(1)
        	If Len(_aRet) <> 0                                 
		        aAdd(aEmail,Alltrim(_aRet[1][14]))
        	Endif
        EndIf
		TRB1->(dbSkip())
	End

	//-------------- QUERY RESUMO PEDIDO - TONI ------------------
	
	cQuery1 := ''
	cQuery1 += "SELECT C7_FORNECE, C7_LOJA, SUM(((C7_QUANT-C7_QUJE)*C7_PRECO)+C7_VALIPI) AS TOTAL "
	cQuery1 += "FROM "+RetSqlName("SC7")+" "
	cQuery1 += "WHERE  "                                      
	cQuery1 += " C7_FILIAL = '"+cFil+"' "
	cQuery1 += " AND C7_NUM = '"+alltrim(cPedido)+"' "
	cQuery1 += " AND D_E_L_E_T_ <> '*' "
	cQuery1 += " GROUP BY C7_FORNECE, C7_LOJA "    

	If Select("TRB2") > 0
	     dbSelectARea("TRB2")
	     dbCloseArea()
	Endif

	TCQUERY cQuery1 NEW ALIAS "TRB2" //&cAlias

	dbSelectArea("TRB2")

	While TRB2->(!eof())
		nTOTAL   := TRB2->TOTAL 
		cCodF    := TRB2->C7_FORNECE
		cLojaF   := TRB2->C7_LOJA
		TRB2->(dbSkip())
	EndDo
	
	dbSelectArea("SA2")
    SA2->(DBSetorder(1))
    SA2->(dbSeek(xFilial("SA2")+cCodF+cLojaF))
	cNOMEFOR := SA2->A2_NOME

	//----------------------------------------------------------------


	If len(aEmail)>0
		For k:=1 to len(aEmail)
		// Cria um novo processo...
			cProcess := OemToAnsi("001010")
			cStatus  := OemToAnsi("001011")
			oProcess := TWFProcess():New(cProcess,OemToAnsi("Aprovação de Pedido de Compras"))   
			//Abre o HTML criado
			oProcess:NewTask(cStatus,"\WORKFLOW\wfAprova.HTML")
			oProcess:cSubject := " Pedido de Compras Pendente de Aprovação"
			oProcess:bReturn  := ""
			oHTML    := oProcess:oHTML 
			dbSelectArea("SC7")		            
			oHtml:ValByName("emissao",SC7->C7_EMISSAO)
			oHtml:ValByName("fornecedor",SC7->C7_FORNECE)
			oHtml:ValByName("pedido",SC7->C7_NUM)
			oHtml:ValByName("ntotal",nTOTAL)
			oHtml:ValByName("nomeforn",cNOMEFOR)

			oProcess:cTo := aEmail[k]
			oHtml:ValByName("data",DTOC(Date()))
			oHtml:ValByName("hora",Time())          
			                
			oProcess:Start()
			oProcess:Finish()
	
			U_VDGRAVLG("PENDCOMPRA",aEmail[k]," Pedido de Compras Pendente de Aprovação"+SC7->C7_NUM,"","I")

		Next
	Else
		_xEmail	:="" 
		// Cria um novo processo...
		cProcess := OemToAnsi("001010")
		cStatus  := OemToAnsi("001011")
		oProcess := TWFProcess():New(cProcess,OemToAnsi("Pedido de Compras Aprovado"))   
		//Abre o HTML criado
		oProcess:NewTask(cStatus,"\WORKFLOW\wfAprovS.HTML")
		oProcess:cSubject := "  Pedido de Compras Aprovado "
		oProcess:bReturn  := ""
		oHTML    := oProcess:oHTML 
		dbSelectArea("SC7")		            
		oHtml:ValByName("emissao",SC7->C7_EMISSAO)
		oHtml:ValByName("fornecedor",SC7->C7_FORNECE)
		oHtml:ValByName("pedido",SC7->C7_NUM) 
		oHtml:ValByName("ntotal",nTOTAL)
		oHtml:ValByName("nomeforn",cNOMEFOR)
		
		PSWOrder(1)
        If PSWSeek(SC7->C7_USER,.T.)
	        _aRet := PSWRet(1)
        	If Len(_aRet) <> 0                                 
		        _xEmail	:= Alltrim(_aRet[1][14])
        	Endif
        EndIf
	                
		oProcess:cTo := _xEmail
		oHtml:ValByName("data",DTOC(Date()))
		oHtml:ValByName("hora",Time())          
		                
		oProcess:Start()
		oProcess:Finish()
		
		U_VDGRAVLG("APROVACOMPRA",_xEmail,"  Pedido de Compras Aprovado "+SC7->C7_NUM,"","I")
	
	EndIf
	
	RestArea(aSave)
	
Return
