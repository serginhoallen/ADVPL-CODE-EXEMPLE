#include "rwmake.ch"
#include "tbiconn.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED994   º												   ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Envio de pesquisa a clientes                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function VED994()
******************** 

LOCAL i1, oProcess, oHTML, cNum, cCond := ""

if pergunte("VED994",.T.)
   Processa({|| EnviaP() },"Envio de Pesquisa de Satisfacao...")
end if

Return

Static Function EnviaP

DbSelectArea("SA1")
DbSetOrder(1)
DbGotop()
DbSeek(xFilial("SA1")+MV_PAR01,.T.)
nTotR := 0
While !Eof().and.(SA1->A1_COD <= MV_PAR02)
	nTotR += 1
	DbSelectArea("SA1")
	DbSkip()
Enddo

ProcRegua(nTotR)
DbSelectArea("SA1")
DbSetOrder(1)
DbGotop()
DbSeek(xFilial("SA1")+MV_PAR01,.T.)

While !Eof().and.(SA1->A1_COD <= MV_PAR02)
	    Incproc("Processando Cliente --> " + SA1->A1_NOME)
        //VERIFICANDO MV_PAR03
	    if upper(MV_PAR03) == "NAU" .and. A1_LNAUT <> "S"
	       DbSelectArea("SA1")
	       DbSkip()
	       Loop
	    end if

	    if upper(MV_PAR03) = "MNA" .and. A1_LMOTNA <> "S"
	       DbSelectArea("SA1")
	       DbSkip()
	       Loop
	    end if

	    if upper(MV_PAR03) = "MIM" .and. A1_LMOIMP <> "S"
	       DbSelectArea("SA1")
	       DbSkip()
	       Loop
	    end if
	    
	    if upper(MV_PAR03) = "MOF" .and. A1_LMOOFF <> "S"
	       DbSelectArea("SA1")
	       DbSkip()
	       Loop
	    end if

	    if upper(MV_PAR03) = "JAR" .and. A1_LJARDIM <> "S"
	       DbSelectArea("SA1")
	       DbSkip()
	       Loop
	    end if

	    if upper(MV_PAR03) = "KAR" .and. A1_LKART <> "S"
	       DbSelectArea("SA1")
	       DbSkip()
	       Loop
	    end if	    
	    
	    if MV_PAR04 >= A1_ULTCOM
	       DbSelectArea("SA1")
	       DbSkip()
	       Loop
	    end if		    
		// Cria um novo processo...
		cProcess := "105005"
		cStatus  := "105005"
		oProcess := TWFProcess():New(cProcess,OemToAnsi("Pesquisa de Satisfacao"))
		
		//Abre o HTML criado
		oProcess:NewTask(cStatus,"\WORKFLOW\pesquisa.htm")
		
		// Cria LOG de rastreamento do WF
 		RastreiaWF(oProcess:fProcessID+"."+oProcess:fTaskID,cProcess,cStatus,"Iniciando Processo Pesquisa...",Substr(cUsuario,7,14))
		oProcess:cSubject := "Pesquisa de Satisfacao" 
		//oProcess:bReturn  := "U_MT130WFRET(1)"
		//oProcess:bTimeOut := {{"U_MT130WFRET(2)",0,5,0}}
		oHTML := oProcess:oHTML
				
		cEnd := ""                                                 
		cEnd += "<a href='http://vedaonline.vedamotors.com.br/vedaonline/pesquisa/pesquisa.asp?cod="
		cEnd += Alltrim(SA1->A1_COD)+"&loja="+SA1->A1_LOJA+"&lista="+MV_PAR05+"'>Pesquisa de Satisfacao</a>"
		oHtml:ValByName("WFEND",cEnd)	
		oProcess:cTo := SA1->A1_EMAIL //Coloque aqui o destinatario do Email.
		Conout("Enviado para o e-mail: " + SA1->A1_EMAIL)
		oProcess:Start()
		oProcess:Finish()

		U_VDGRAVLG("PESQUISACLIENTE",SA1->A1_EMAIL, "Pesquisa de Satisfacao" +SA1->A1_NOME ,"","I")

		DbSelectArea("SA1")
		DbSkip()
		//WFSendMail()
Enddo

MsgBox("Processo Finalizado com Sucesso...","AP6","INFO")

Return .T.