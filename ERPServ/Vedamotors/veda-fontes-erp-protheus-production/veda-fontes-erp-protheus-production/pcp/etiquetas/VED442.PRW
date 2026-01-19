#include "rwmake.ch"
#include "PROTHEUS.ch"
#include "topconn.ch"

Static function fAjusSX1(cPerg)
	*******************************

		U_xPutSx1(cPerg,"01","Etiqueta" ,"","","mv_ch1","N",4,0,1,"C","","","","","mv_par01","Pequena","","","","Media","","","Grande","","","","","","","","",{""},{""})
		U_xPutSx1(cPerg,"02","N๚mero de C๓pias","","","mv_ch2","C",4,0,1,"C","","","","","mv_par02","","","","","","","","","","","","","","","","",{""},{""})
		
		U_xPutSx1(cPerg,"03","Armaz้m","","","mv_ch3","C",02,0,1,"C","","NNR","","","mv_par03","","","","","","","","","","","","","","","","",{""},{""})

		U_xPutSx1(cPerg,"04","Endere็o Inicial","","","mv_ch4","C",15,0,1,"C","","SBE","","","mv_par04","","","","","","","","","","","","","","","","",{""},{""})
		U_xPutSx1(cPerg,"05","Endere็o Final","","","mv_ch5","C",15,0,1,"C","","SBE","","","mv_par05","","","","","","","","","","","","","","","","",{""},{""})
		
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED442 บ Autor ณ Willian Wamser        บ Data ณ  08/10/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Impressao de Etiqueta de codigo de barras especํfica para  บฑฑ
ฑฑบ          ณ os edere็os do WMS.	                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafat                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED442()
	******************************************
	Private cPerg  := ""

	DbSelectArea("Z41")

	cPerg:="VED442"
	fAjusSX1(cPerg)
		
	If(Pergunte(cPerg,.T.))

		If(Empty(mv_par02) .or. mv_par02=='')
			Aviso("Etiqueta Endere็o WMS","Por favor,preencha o n๚mero de c๓pias.",{"Ok"})
			U_VED442()
			Return
		Endif			
		
		If(Empty(mv_par03) .or. mv_par03=='')
			Aviso("Etiqueta Endere็o WMS","Por favor,preencha o armaz้m.",{"Ok"})
			U_VED442()
			Return
		Endif			

		If((Empty(mv_par03) .or. mv_par03=='') .OR. (Empty(mv_par04) .or. mv_par04==''))
			Aviso("Etiqueta Endere็o WMS","Por favor,preencha corretamente os parโmetros de endere็o.",{"Ok"})
			U_VED442()
			Return
		Endif	

		If(mv_par04>mv_par05)
			Aviso("Etiqueta Endere็o WMS","O endere็o inicial nใo pode ser maior que o endere็o final.",{"Ok"})
			U_VED442()
			Return
		endif

		searchSBE(mv_par01,mv_par02,mv_par03,mv_par04,mv_par05)
		U_VED442()

	Else
		Aviso("Etiqueta Endere็o WMS","Opera็ใo abortada.",{"Ok"})
	EndIf
	
Return

/*/{Protheus.doc} nomeStaticFunction
	(long_description)
	@type  Static Function
	@author user
	@since 08/03/2024
	@version version
	@param param_name, param_type, param_descr
	@return return_var, return_type, return_description
	@example
	(examples)
	@see (links_or_references)
/*/
Static Function searchSBE(nEtiqueta,nCopia,cArmazem,cEndIni,cEndFim)
	
	Local cQuery:=""
	Local aCodigos:={}

	cQuery+=" SELECT "
	cQuery+="  BE_LOCALIZ "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlTab("SBE")
	cQuery+=" WHERE "
	cQuery+=" 	"+RetSqlCond("SBE")
	cQuery+="   AND "
	cQuery+="   BE_LOCAL='"+cArmazem+"' "
	cQuery+="   AND "
	cQuery+="   BE_LOCALIZ BETWEEN '"+cEndIni+"' AND '"+cEndFim+"' "
	cQuery+=" ORDER BY "
	cQuery+="  BE_LOCALIZ "

	If Select("QRYSBEIMP") != 0
		QRYSBEIMP->(dbCloseArea())
	End

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYSBEIMP",.T.,.T.)

	If(QRYSBEIMP->(!Eof()))
		While QRYSBEIMP->(!Eof())
		
			aadd(aCodigos,{QRYSBEIMP->BE_LOCALIZ})

			QRYSBEIMP->(DbSkip())

		EndDo
	Else
		Aviso("Etiqueta Endere็o WMS","Nใo foi encontrado nenhum endere็o com os parโmetros selecionados.",{"Ok"})
		Return
	EndIf

	If(nEtiqueta=1)
		fEtPequena(aCodigos)
	ElseIf(nEtiqueta=2)
		fEtMedia(aCodigos)
	ElseIf(nEtiqueta=3)
		fEtGrande(aCodigos)
	EndIf

	Aviso("Etiqueta Endere็o WMS","Etiquetas enviadas para a impressora.",{"Ok"})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED442    บAutor  ณMicrosiga           บ Data ณ  08/10/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fEtPequena(aCodigos)
****************************************

	Local _cPorta := "LPT1:9600,n,8,1"
	Local i:=1
	Local j:=1
	
	While(j<=Val(mv_par02))
		While(i<=Len(aCodigos))

			MSCBPRINTER("ARGOX",_cPorta,Nil,) //Seta tipo de impressora
			MSCBCHKSTATUS(.F.)
			MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta

			MSCBSAY(005,018,transform(AllTrim(aCodigos[i][1]), "@R AA99.99.99.99"),"N","2","001,004")	//transform(AllTrim(aCodigos[i]), "@E 9,999,999.99")
			MSCBSAYBAR(030,005,AllTrim(aCodigos[i][1]),"N","MB02",20,.F.,.T.,,,6,2,.F.) 
			MSCBSAY(047,002,DTOC(Date())+" | "+Time(),"N","2","001,001")											
					
			cResult := MSCBEND()
			MemoWrit('VED442BC',cResult)
		
			i+=1

		EndDo
		i:=1
		j+=1
	EndDo
		
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED442    บAutor  ณMicrosiga           บ Data ณ  08/10/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fEtMedia(aCodigos)
	****************************************

	Local _cPorta := "LPT1:9600,n,8,1"
	Local i:=1
	Local j:=1

	While(i<=Len(aCodigos))
		
			MSCBPRINTER("ARGOX",_cPorta,Nil,) //Seta tipo de impressora
			MSCBCHKSTATUS(.F.)
			MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta

			//1ช ETIQUETA
			MSCBSAY(090,078,transform(AllTrim(aCodigos[i][1]), "@R AA99.99.99.99"),"R","3","003,003")	
			MSCBSAYBAR(065, 078,AllTrim(aCodigos[i][1]),"R","MB02",20,.F.,.T.,,,6,4,.F.) 
			MSCBSAY(058,035,DTOC(Date())+" | "+Time(),"R","2","001,001")											
			i+=1

			If(i>Len(aCodigos).and.j<Val(mv_par02))
				i:=1
				j+=1
			EndIf
						
			If(i<=Len(aCodigos))
				//2ช ETIQUETA
				MSCBSAY(035,078,transform(AllTrim(aCodigos[i][1]), "@R AA99.99.99.99"),"R","3","003,003")
				MSCBSAYBAR(010, 078,AllTrim(aCodigos[i][1]),"R","MB02",20,.F.,.T.,,,6,4,.F.) 
				MSCBSAY(04,035,DTOC(Date())+" | "+Time(),"R","2","001,001")											
				
			EndIf		
			i+=1
			
			If(i>Len(aCodigos).and.j<Val(mv_par02))
				i:=1
				j+=1
			EndIf

			cResult := MSCBEND()
			MemoWrit('VED442BC',cResult)
		
	EndDo
			
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED442    บAutor  ณMicrosiga           บ Data ณ  08/10/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fEtGrande(aCodigos)
	****************************************

	Local _cPorta := "LPT1:9600,n,8,1"
	Local i:=1
	Local j:=1
	
	While(j<=Val(mv_par02))
		While(i<=Len(aCodigos))
						
			MSCBPRINTER("ARGOX",_cPorta,Nil,) //Seta tipo de impressora

			MSCBCHKSTATUS(.F.)

			MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta

			//1ช ETIQUETA
			MSCBSAY(042,187,transform(AllTrim(aCodigos[i][1]), "@R AA99.99.99.99"),"R","6","003,007")	
			MSCBSAYBAR(07,126,AllTrim(aCodigos[i][1]),"R","MB02",25,.F.,.T.,,,6,4,.F.) 
			MSCBSAY(007,040,DTOC(Date())+" | "+Time(),"R","2","001,001")											
			
			cResult := MSCBEND()
			MemoWrit('VED442BC',cResult)
			
			i+=1
		
		EndDo
		i:=1
		j+=1
	EndDo

Return
