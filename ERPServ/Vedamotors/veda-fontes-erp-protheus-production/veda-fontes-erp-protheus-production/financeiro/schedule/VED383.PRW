/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  VED383    ºAutor  Willian Wamser    º Data ³  15/01/21  	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para criar workflow de aviso de dos provisórios 	  º±±
±±ºDesc.     ³ gerados pelo finaneciro.									  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

User Function VED383(aLinhaWf,aIgnorar,cCodUsuari,aGeraImp,aDFolhaWf)
	
	Local cEmails:=""
    Local i:=1
	
	cEmails:=AllTrim(SuperGetMV("VD383EMAIL",.F.,"/C/D/"))
    cProcess := "WFVD383"
	cStatus  := "WFVD383"

	If(Len(aLinhaWf)>0 .OR. Len(aDFolhaWf)>0)
		oProcess := TWFProcess():New("WFVD383",OemToAnsi("Provisorios gerados"))
		oProcess:NewTask("WFVD383","\WORKFLOW\WFVD383.HTM")
		oProcess:cSubject := "Recalculo de Provisorios - Novos provisorios gerados"
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML
		
		oHtml:ValByName("usuario",UsrRetName(cCodUsuari))
		oHtml:ValByName("emissao",DTOC(Date()))

		oHtml:ValByName("grpis",Iif(aGeraImp[1]=1,'Sim','Não'))
		oHtml:ValByName("grcofins",Iif(aGeraImp[2]=1,'Sim','Não'))
		oHtml:ValByName("gripi",Iif(aGeraImp[3]=1,'Sim','Não'))
		oHtml:ValByName("gricms",Iif(aGeraImp[4]=1,'Sim','Não'))
		oHtml:ValByName("gricmdif",Iif(aGeraImp[5]=1,'Sim','Não'))
		oHtml:ValByName("gricmcon",Iif(aGeraImp[6]=1,'Sim','Não'))
		oHtml:ValByName("grcsll",Iif(aGeraImp[7]=1,'Sim','Não'))
		oHtml:ValByName("grirpj",Iif(aGeraImp[8]=1,'Sim','Não'))
		oHtml:ValByName("grcomiss",Iif(aGeraImp[9]=1,'Sim','Não'))
		oHtml:ValByName("grflpag",Iif(aGeraImp[10]=1,'Sim','Não'))
		oHtml:ValByName("grfgts",Iif(aGeraImp[11]=1,'Sim','Não'))
		oHtml:ValByName("grinss",Iif(aGeraImp[12]=1,'Sim','Não'))
		oHtml:ValByName("grirrf",Iif(aGeraImp[13]=1,'Sim','Não'))

		//array aIgnorar
            //1 - Ig. PIS Mês Atual       
            //2 - Ig. COFINS Mês Atual
            //3 - Ig. IPI Mês Atual     
            //4 - Ig. ICMS Mês Atual      
            //5 - Ig. ICMS DIFAL Mês Atual
            //6 - Ig. ICMS CONT. Mês Atual
            //7 - Ig. CSLL Mês Atual      
            //8 - Ig. IRPJ Mês Atual      
            //9 - Ig. Comissao Mês Atual
            //10 - Ig. Fol. Pag. Mês Atual
            //11 - Ig. FGTS Mês Atual  
            //12 - Ig. INSS Mês Atual      
            //13 - Ig. IRRF Mês Atual

		oHtml:ValByName("igmspis",Iif(aIgnorar[1]=1,'Sim','Não'))
		oHtml:ValByName("igmscofins",Iif(aIgnorar[2]=1,'Sim','Não'))
		oHtml:ValByName("igmsipi",Iif(aIgnorar[3]=1,'Sim','Não'))
		oHtml:ValByName("igmsicms",Iif(aIgnorar[4]=1,'Sim','Não'))
		oHtml:ValByName("igmsicmdif",Iif(aIgnorar[5]=1,'Sim','Não'))
		oHtml:ValByName("igmsicmcon",Iif(aIgnorar[6]=1,'Sim','Não'))
		oHtml:ValByName("igmscsll",Iif(aIgnorar[7]=1,'Sim','Não'))
		oHtml:ValByName("igmsirpj",Iif(aIgnorar[8]=1,'Sim','Não'))
		oHtml:ValByName("igmscomiss",Iif(aIgnorar[9]=1,'Sim','Não'))
		oHtml:ValByName("igmsflpag",Iif(aIgnorar[10]=1,'Sim','Não'))
		oHtml:ValByName("igmsfgts",Iif(aIgnorar[11]=1,'Sim','Não'))
		oHtml:ValByName("igmsinss",Iif(aIgnorar[12]=1,'Sim','Não'))
		oHtml:ValByName("igmsirrf",Iif(aIgnorar[13]=1,'Sim','Não'))
			
		oProcess:cTo := cEmails

		While (i<=Len(aLinhaWf))

			AAdd(oHtml:ValByName("it.base"),Round(aLinhaWf[i][1],2))
			AAdd(oHtml:ValByName("it.pis"),Round(aLinhaWf[i][2],2))
			AAdd(oHtml:ValByName("it.cofins"),Round(aLinhaWf[i][3],2))
			AAdd(oHtml:ValByName("it.ipi"),Round(aLinhaWf[i][4],2))
			AAdd(oHtml:ValByName("it.icms"),Round(aLinhaWf[i][5],2))
			AAdd(oHtml:ValByName("it.icmsdf"),Round(aLinhaWf[i][6],2))
            AAdd(oHtml:ValByName("it.icmsctb"),Round(aLinhaWf[i][7],2))
            AAdd(oHtml:ValByName("it.csll"),Round(aLinhaWf[i][8],2))
            AAdd(oHtml:ValByName("it.irpj"),Round(aLinhaWf[i][9],2))
            AAdd(oHtml:ValByName("it.comiss"),Round(aLinhaWf[i][10],2))
            AAdd(oHtml:ValByName("it.periodo"),DTOC(aLinhaWf[i][11]))
			
			i+=1
		
		EndDo	
		i:=1
		If(Len(aDFolhaWf)>0)

			While (i<=Len(aDFolhaWf))

				AAdd(oHtml:ValByName("it2.dtfl"),DTOC(aDFolhaWf[i][1]))
				AAdd(oHtml:ValByName("it2.tpfl"),aDFolhaWf[i][2])
				AAdd(oHtml:ValByName("it2.vlfl"),Round(aDFolhaWf[i][3],2))
										
				i+=1
			
			EndDo
		EndIf

		oProcess:Start()
		oProcess:Finish()

	EndIf	 

Return
