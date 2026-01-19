#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"


Static Function fAjusteSx1(cPerg)
	**********************************
       
    U_XPutSx1(cPerg,"01","Matrํcula Inicial","","","mv_ch1","C",6,0,1,"G","","AE8","","","mv_par01","","","","","","","","","","","","","","","","",{"Matrํcula Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Matrํcula Final"  ,"","","mv_ch2","C",6,0,1,"G","","AE8","","","mv_par02","","","","","","","","","","","","","","","","",{"Matrํcula Final"},{""},{""})
	U_XPutSx1(cPerg,"03","Projeto Inicial","","","mv_ch3","C",8,0,1,"G","","Z15P","","","mv_par03","","","","","","","","","","","","","","","","",{"Projeto Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","Projeto Final"  ,"","","mv_ch4","C",8,0,1,"G","","Z15P","","","mv_par04","","","","","","","","","","","","","","","","",{"Projeto Final"},{""},{""})
    
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED435      บAutor  Willian Wamser    บ Data ณ  09/09/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para transferir projetos e etapas para outro          บฑฑ
ฑฑบDesc.     ณ responsavel.                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED435()
********************
	
	Local aColsProj:={}
	Local aColsProc:={}
	
	Local aHdrProj:= {}
	Local aHdrProc:={}
	
    Private cPerg  := "VED435"
	Private lAutUser:=.F.
	Private oDlg
	Private oMarkProj
    Private oMarkProce
	
	Private lUsAcTotal:=.F. //Variavel utilizada para ver se o usuแrio logado tem permissใo total na tela atrav้s do parโmetro VD_339ACGR.

	If(At(cValToChar(RetCodUsr()),AllTrim(SuperGetMV("VD_339ACGR",.F.,"/C/D/")))<>0)
		lUsAcTotal:=.T.
    Else
        Aviso("Transfer๊ncia entre coordenador/executor","Seu usuแrio nใo tem permissใo para entrar nessa tela, por favor, verifique com o seu superior.",{"Ok"})
        Return
	EndIf
	
	dbSelectArea("Z15")
	dbSelectArea("Z16")
    dbSelectArea("Z17")
	dbSelectArea("Z19")
	dbSelectArea("Z20")
	
	DbSelectArea("Z41")

	fAjusteSx1(cPerg)

	If(Pergunte(cPerg,.T.))
		oMainWnd:ReadClientCoords()
        oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Transfer๊ncia entre coordenador/executor"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
        oDlg:lMaximized := .T.
        oDlg:lEscClose  := .F.
        
        //Pain้is
			oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
			oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT

			oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1000,200,,)
			oPnlCab:Align := CONTROL_ALIGN_TOP

			oPnlCabBt := TPanel():New(nil,nil,,oPnlCab,,.T.,.F.,,,50,18,,)
			oPnlCabBt:Align:= CONTROL_ALIGN_BOTTOM

			oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1,1,,)
			oPnlRodape:Align := CONTROL_ALIGN_ALLCLIENT

			oPnlRdPeBt := TPanel():New(nil,nil,,oPnlRodape,,.T.,.F.,,,50,18,,)
			oPnlRdPeBt:Align:= CONTROL_ALIGN_BOTTOM

        //oPnlCab	
            //Grade Projeto
                aHdrProj := fHeader(0)
                aColsProj:=fgetDadZ15(1)
                
                oMarkProj :=MsNewGetDados():New(100,100,100,100,/*visualizacao*/,"AllwaysTrue","AllwaysTrue",,/*{'Z17_RECURS','Z17_ETAPA'}*/,,5000,,,,oPnlCab,aHdrProj,aColsProj)
                oMarkProj:oBrowse:blDblClick := {|| fDbClkProj()}
                oMarkProj:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
                
                If(Len(oMarkProj:aCols)>1)
                    oMarkProj:nAt:=1
                EndIf
            //oPnlCabBt
                oBotMaDePj:= TButton():New(001,02,"&Marca/Desmarca",oPnlCabBt,{|| fbtnMaDePj()},55,16,,,,.T.)
				oBotPesqPj:= TButton():New(001,59,"&Pesquisar Projeto",oPnlCabBt,{|| MsgRun("Aguarde, pesquisando Projeto...",,{||fPesqProj(0)} )},55,16,,,,.T.)
                oBotAltPPj:= TButton():New(001,116,"Alterar Projeto",oPnlCabBt,{|| fbtnAltPro(0)},55,16,,,,.T.)
                oBotVisPPj:= TButton():New(001,173,"Visualizar Projeto",oPnlCabBt,{|| fbtnVisPro(0)},55,16,,,,.T.)
                oBotTraPro:= TButton():New(001,230,"Transferir Projeto",oPnlCabBt,{|| fbtnTraPro()},55,16,,,,.T.)
                    
        //oPnlRodape
            //oMarkProce
                aHdrProc := fHeader(1)
                aColsProc:=fgetDadZ17(1)
				nPosProj:=gdFieldPos("Z15_CODPRO" ,oMarkProj:aHeader)
                
                If(Len(oMarkProj:aCols)>1)
                    oMarkProj:nAt:=1
                EndIf
                                            
                oMarkProce :=MsNewGetDados():New(100,100,100,100,/*visualizacao*/,"AllwaysTrue","AllwaysTrue",,/*{'Z17_STATUS'}*/,,5000,,,,oPnlRodape,aHdrProc,aColsProc)
                oMarkProce:oBrowse:blDblClick := {|| fDbClkProc() }
                oMarkProce:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

                oBotAtuali:= TButton():New(001,02,"Atualizar",oPnlRdPeBt,{|| MsgRun("Aguarde, atualizando registros da tela..",,{||fBtnAtuali()})},55,16,,,,.T.)
				oBotAtuPar:= TButton():New(001,59,"&At. Parโmetros",oPnlRdPeBt,{|| fBtnAtuPara()},55,16,,,,.T.)
                oBotMaDePc:= TButton():New(001,116,"&Marca/Desmarca",oPnlRdPeBt,{|| fbtnMaDePc()},55,16,,,,.T.)
				oBotPesqPc:= TButton():New(001,173,"&Pesquisar Projeto",oPnlRdPeBt,{|| MsgRun("Aguarde, pesquisando Projeto...",,{||fPesqProj(1)} )},55,16,,,,.T.)
                oBotAltPPc:= TButton():New(001,230,"Alterar Projeto",oPnlRdPeBt,{|| fbtnAltPro(1)},55,16,,,,.T.)
                oBotVisPpc:= TButton():New(001,287,"Visualizar Projeto",oPnlRdPeBt,{|| fbtnVisPro(1)},55,16,,,,.T.)
				oBotTraEta:= TButton():New(001,344,"Transferir Etapa",oPnlRdPeBt,{|| fbtnTraEta()},55,16,,,,.T.)

	EndIf		
	Activate msDialog oDlg Centered 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435    บAutor  Willian Wamser    บ Data ณ  09/09/21   	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se tem algum registro marcado com subprojeto e     บฑฑ
ฑฑบ          ณ retorna .T. se tiver e .F. se nใo tiver.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValMarkPj()

	Local nPosFLAG	:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local i:=1
	Local lAchou:=.F.

	While(i<=Len(oMarkProj:aCols) .and. lAchou=.F.)

		If((oMarkProj:aCols[i][nPosFLAG] == "LBOK"))
			lAchou:=.T.
		EndIf
		i+=1

	EndDo

Return lAchou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435    บAutor  Willian Wamser    บ Data ณ  09/09/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se tem algum registro marcado com subprojeto e     บฑฑ
ฑฑบ          ณ retorna .T. se tiver e .F. se nใo tiver.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValMarkPc()

	Local nPosFLAG	:= aScan(oMarkProce:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local i:=1
	Local lAchou:=.F.

	While(i<=Len(oMarkProce:aCols) .and. lAchou=.F.)

		If((oMarkProce:aCols[i][nPosFLAG] == "LBOK"))
			lAchou:=.T.
		EndIf
		i+=1

	EndDo

Return lAchou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435    บAutor  Willian Wamser    บ Data ณ  09/09/21   	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna Etapas selecionadas na grade oMarkProj			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRegMarcPj()

	Local i:=1
	Local aRetorno:={}
	Local nPosFLAG	:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosCodPro:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "Z15_CODPRO"})
	Local nPosRecno:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "RECNO"})
		
	While(i<=len(oMarkProj:Acols))

		If oMarkProj:aCols[i][nPosFLAG] == "LBOK"
			AAdd(aRetorno,{oMarkProj:Acols[i][nPosCodPro],oMarkProj:Acols[i][nPosRecno]})
		EndIf
		i+=1

	EndDo

	/*
	Retorno: 1 - Codigo Projeto, 2 - Recno
	*/

Return	aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435    บAutor  Willian Wamser    บ Data ณ  09/09/21   	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna Etapas selecionadas na grade oMarkProce			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRegMarcPc()

	Local i:=1
	Local aRetorno:={}
	Local nPosFLAG	:= aScan(oMarkProce:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosIdeEta:= aScan(oMarkProce:aHeader,{|x| AllTrim(x[2]) == "Z17_IDENTI"})
	Local nPosRecno:= aScan(oMarkProce:aHeader,{|x| AllTrim(x[2]) == "RECNO"})
		
	While(i<=len(oMarkProce:Acols))

		If oMarkProce:aCols[i][nPosFLAG] == "LBOK"
			AAdd(aRetorno,{oMarkProce:Acols[i][nPosIdeEta],oMarkProce:Acols[i][nPosRecno]})
		EndIf
		i+=1

	EndDo

	/*
	Retorno: 1 - Identificador Etapa, 2 - Recno
	*/

Return	aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED435      บAutor  Willian Wamser    บ Data ณ  09/09/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evendo onClick do componente       บฑฑ
ฑฑบDesc.     ณ oBotTraPro.												  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnTraPro()
	If(fValMarkPj())
		fTlAltRec(0)
	Else
		Aviso("Transferir Projeto","Por favor, selecione pelo menos um projeto para transferir.",{"Ok"})
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED435      บAutor  Willian Wamser    บ Data ณ  09/09/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evendo onClick do componente       บฑฑ
ฑฑบDesc.     ณ oBotTraEta.												  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnTraEta()
	
	If(fValMarkPc())
		fTlAltRec(1)
	Else
		Aviso("Transferir Etapa","Por favor, selecione pelo menos uma etapa para transferir.",{"Ok"})
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435  บAutor  ณWillian Wamser    บ Data ณ  09/09/21       บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotMarDes   ฑฑ
ฑฑบDesc.     ณreferente a tela de anexo.								   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnMaDePj()

	Local i:=1
	Local nPosFLAG	:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "OK"})

	While i<=Len(oMarkProj:aCols)

		If(oMarkProj:aCols[i][nPosFLAG]="LBOK")
			oMarkProj:aCols[i][nPosFLAG]:="LBNO"
		ElseIf(oMarkProj:aCols[i][nPosFLAG]="LBNO")
			oMarkProj:aCols[i][nPosFLAG]:="LBOK"
		EndIf
		i+=1
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435  บAutor  ณWillian Wamser    บ Data ณ  09/09/21        บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotMarDes   ฑฑ
ฑฑบDesc.     ณreferente a tela de anexo.								   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnMaDePc()

	Local i:=1
	Local nPosFLAG	:= aScan(oMarkProce:aHeader,{|x| AllTrim(x[2]) == "OK"})

	While i<=Len(oMarkProce:aCols)

		If(oMarkProce:aCols[i][nPosFLAG]="LBOK")
			oMarkProce:aCols[i][nPosFLAG]:="LBNO"
		ElseIf(oMarkProce:aCols[i][nPosFLAG]="LBNO")
			oMarkProce:aCols[i][nPosFLAG]:="LBOK"
		EndIf
		i+=1
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435    บAutor  Willian Wamser    บ Data ณ  09/09/21   	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evento do componente oBotAtuali.			  	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnAtuali()

	fgetDadZ15(0)
	fgetDadZ17(0)	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435    บAutor  Willian Wamser    บ Data ณ  09/09/21   	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evento do componente oBotAtuali.			  	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnAtuPara()

	fgetDadZ15(2)
	fgetDadZ17(2)	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED435     บAutor  Willian Wamser    บ Data ณ  09/09/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do oBotAltPro.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnAltPro(nOpc)
	
	Local nPosRecno:=0
	Local nPosCodPro:=0

	If(nOpc=0)
		
		nPosRecno:=aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "RECNO"})
		nPosCodPro:=aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "Z15_CODPRO"})
		
		If(oMarkProj:nAt>0)
			If(U_339CsCoo(oMarkProj:aCols[oMarkProj:nAt][nPosCodPro]) .or. (lUsAcTotal))

				U_VED338(,oMarkProj:aCols[oMarkProj:nAt][nPosRecno],4)
				fBtnAtuali()
			
			Else
				Alert("O recurso do seu usuแrio nใo ้ o coordenador deste projeto, entre em contato com o coordenador do projeto para realizar as altera็๕es que voc๊ necessita.")		
			EndIf
		Else
			Alert("Por favor, selecione uma linha da grade de projeto para poder editar um projeto.")
		EndIf
	
	ElseIf(nOpc=1)
		
		nPosRecno:=aScan(oMarkProce:aHeader,{|x| AllTrim(x[2]) == "Z152_RECNO"})
		nPosCodPro:=aScan(oMarkProce:aHeader,{|x| AllTrim(x[2]) == "Z17_CODPRO"})
		
		If(oMarkProce:nAt>0)
			If(U_339CsCoo(oMarkProce:aCols[oMarkProce:nAt][nPosCodPro]) .or. (lUsAcTotal))

				U_VED338(,oMarkProce:aCols[oMarkProce:nAt][nPosRecno],4)
				fBtnAtuali()
			
			Else
				Alert("O recurso do seu usuแrio nใo ้ o coordenador deste projeto, entre em contato com o coordenador do projeto para realizar as altera็๕es que voc๊ necessita.")		
			EndIf
		Else
			Alert("Por favor, selecione uma linha da grade de etapa para poder editar um projeto.")
		EndIf

	EndIf
	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED435     บAutor  Willian Wamser    บ Data ณ  09/09/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do oBotVisPro.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnVisPro(nOpc)
	
	Local nPosRecno:=0
	If(nOpc=0)
	 	nPosRecno:=aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "RECNO"})
		If(oMarkProj:nAt>0)
		
				U_VED338(,oMarkProj:aCols[oMarkProj:nAt][nPosRecno],2)
				fBtnAtuali()			
			
		Else
			Alert("Por favor, selecione uma linha da grade de projeto para poder visualizar um projeto.")
		EndIf
	ElseIf(nOpc=1)
		nPosRecno:=aScan(oMarkProce:aHeader,{|x| AllTrim(x[2]) == "Z152_RECNO"})
		If(oMarkProce:nAt>0)
		
				U_VED338(,oMarkProce:aCols[oMarkProce:nAt][nPosRecno],2)
				fBtnAtuali()			
			
		Else
			Alert("Por favor, selecione uma linha da grade de etapa para poder visualizar um projeto.")
		EndIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435    บAutor  ณWillian Wamser    บ Data ณ  09/09/21      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa projeto na grade na grade do componente oMarkProj. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPesqProj(nOpc)
**************************
    Local cPesquisa := Space(200)    
	Local cCombo    := space(1)
    Local nPos		:=0

	Local nPosPed 	:=0  
	Local aOpc 		:= {} 
    
	If(nOpc=0)

		nPosPed:=gdFieldPos("Z15_CODPRO" , oMarkProj:aHeader)
		aOpc:={"2 - C๓d. Projeto","3 - Descri็ใo"}

		oMainWnd:ReadClientCoords()

		oJanPesq:= msDialog():New(0,0,057,365,"Conte๚do",,,.F.,,,,,oMainWnd,.T.,,,.F.)

		oCombo := TComboBox():New(10,010, bSetGet(cCombo), aOpc, 70, 20, oJanPesq,,,,,,.T.,,,)
		oPesquisa := TGet():New(10,85,bSetGet(cPesquisa),oJanPesq,60,14,,,,,,,,.T.,,,{||.T.})

		oBotao := TButton():New(10,150,"&Pesquisar",oJanPesq,{|| oJanPesq:End()},30,16 ,,,,.T.)

		Activate msDialog oJanPesq Centered
		cTmp := AllTrim(substr(cCombo , 1 , At("-",cCombo)-1))

		If cPesquisa != " "
			If(cTmp=="2")

				nPos := aScan(oMarkProj:aCols , {|x| Upper(AllTrim(x[nPosPed])) == Upper(AllTrim(cPesquisa)) })
			
			ElseIf(cTmp=="3")
				
				nPos:=U_PsqArray(oMarkProj:aCols,VAL(cTmp),AllTrim(cPesquisa))

			EndIf
			
			If nPos<>0
				oMarkProj:oBrowse:nAt:=nPos
				oMarkProj:oBrowse:refresh()
			Else
				Aviso("Pesquisa","Nใo foi encontrado nenhum registro com o conte๚do pesquisado, por favor, verifique.",{"Ok"})
			Endif
		EndIf

	ElseIf(nOpc=1)
		
		nPosPed:=gdFieldPos("Z17_CODPRO" , oMarkProce:aHeader)
		aOpc:={"4 - C๓d. Projeto"}

		oMainWnd:ReadClientCoords()

		oJanPesq:= msDialog():New(0,0,057,365,"Conte๚do",,,.F.,,,,,oMainWnd,.T.,,,.F.)

		oCombo := TComboBox():New(10,010, bSetGet(cCombo), aOpc, 70, 20, oJanPesq,,,,,,.T.,,,)
		oPesquisa := TGet():New(10,85,bSetGet(cPesquisa),oJanPesq,60,14,,,,,,,,.T.,,,{||.T.})

		oBotao := TButton():New(10,150,"&Pesquisar",oJanPesq,{|| oJanPesq:End()},30,16 ,,,,.T.)

		Activate msDialog oJanPesq Centered
		cTmp := AllTrim(substr(cCombo , 1 , At("-",cCombo)-1))

		If cPesquisa != " "
			If(cTmp=="4")

				nPos := aScan(oMarkProce:aCols , {|x| Upper(AllTrim(x[nPosPed])) == Upper(AllTrim(cPesquisa)) })

			EndIf
			
			If nPos<>0
				oMarkProce:oBrowse:nAt:=nPos
				oMarkProce:oBrowse:refresh()
			Else
				Aviso("Pesquisa","Nใo foi encontrado nenhum registro com o conte๚do pesquisado, por favor, verifique.",{"Ok"})
			Endif
		EndIf

	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435    บAutor  Willian Wamser    บ Data ณ  09/09/21   	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que faz o evento Double Click do componente		  บฑฑ
ฑฑบDesc.     ณ oMarkProj.                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkProj()
			
	Local nPosStatus:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "STATUS"})
	If(Len(oMarkProj:aCols)>0)
		If oMarkProj:oBrowse:nColPos == nPosStatus
			VD339LG1()
		Else
			fMrkItemPj()
		EndIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435    บAutor  Willian Wamser    บ Data ณ  09/09/21   	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que faz a marca็ใo dos itens do componente oMarkCaixa.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMrkItemPj()

	Local nPosFLAG	:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosStatus:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "STATUS"})
	
	If(oMarkProj:oBrowse:nColPos<>nPosStatus)

		If oMarkProj:aCols[oMarkProj:nAt][nPosFLAG] == "LBNO"
			oMarkProj:aCols[oMarkProj:nAt][nPosFLAG]:= "LBOK" // MARCADO
		Else
			oMarkProj:aCols[oMarkProj:nAt][nPosFLAG]:= "LBNO"
		EndIf

	/*ElseIf(oMarkProj:oBrowse:nColPos=nPosPesoL)

		oMarkProj:EditCell(nPosPesoL)*/

	EndIf

	oMarkProj:oBrowse:Refresh()
	oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435   บAutor  Willian Wamser    บ Data ณ  09/09/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que faz a marca็ใo dos itens do componente oMarkCaixa.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMrkItemPc()

	Local nPosFLAG	:= aScan(oMarkProce:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosStatus:= aScan(oMarkProce:aHeader,{|x| AllTrim(x[2]) == "STATUS"})
	
	If(oMarkProce:oBrowse:nColPos<>nPosStatus)

		If oMarkProce:aCols[oMarkProce:nAt][nPosFLAG] == "LBNO"
			oMarkProce:aCols[oMarkProce:nAt][nPosFLAG]:= "LBOK" // MARCADO
		Else
			oMarkProce:aCols[oMarkProce:nAt][nPosFLAG]:= "LBNO"
		EndIf

	/*ElseIf(oMarkProj:oBrowse:nColPos=nPosPesoL)

		oMarkProj:EditCell(nPosPesoL)*/

	EndIf

	oMarkProce:oBrowse:Refresh()
	oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435    บAutor  Willian Wamser    บ Data ณ  09/09/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que faz o evento Double Click do componente		  บฑฑ
ฑฑบDesc.     ณ oMarkProce.                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkProc()
			
	Local nPosStatus:= aScan(oMarkProce:aHeader,{|x| AllTrim(x[2]) == "STATUS"})
	If(Len(oMarkProce:aCols)>0)
		If oMarkProce:oBrowse:nColPos == nPosStatus
			VD339LG2()
		Else
			fMrkItemPc()
		EndIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435    บAutor  Willian Wamser    บ Data ณ  09/09/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda dos dos projetos da grade primแria.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD339LG1()
	//Essa fun็ใo de deverแ sempre seguir a legenda da tela VED339.
	Local aSituacoes := {}

	/*0 - Nใo Iniciado.
	1 - Em Andamento.
	2 - Pausado.
	3 - Parado.*/

	aAdd(aSituacoes,{"BR_CINZA"   	,OemToAnsi("Nใo Iniciado.")})
	aAdd(aSituacoes,{"BR_VERDE"		,OemToAnsi("Em Andamento.")})
	aAdd(aSituacoes,{"BR_AMARELO"  	,OemToAnsi("Pausado.")})
	aAdd(aSituacoes,{"BR_VERMELHO" 	,OemToAnsi("Parado.")})

	BrwLegenda("Projeto","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435    บAutor  Willian Wamser    บ Data ณ  09/09/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda dos processos da grade secundแria.                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD339LG2()
	//Essa fun็ใo de deverแ sempre seguir a legenda da tela VED339.
	Local aSituacoes := {}

	/*0 - Nใo Iniciado.
	1 - Iniciado.
	2 - Pausado.
	3 - Encerrado.
	4 - Rejeitado.
	5 - Cancelado.*/

	aAdd(aSituacoes,{"BR_CINZA"   	,OemToAnsi("Nใo iniciado.")})
	aAdd(aSituacoes,{"BR_AZUL"   	,OemToAnsi("Nใo iniciado mas pronto a ser executado.")})
	aAdd(aSituacoes,{"BR_VERDE"		,OemToAnsi("Iniciado.")})
	aAdd(aSituacoes,{"BR_AMARELO"  	,OemToAnsi("Pausado.")})
	aAdd(aSituacoes,{"BR_VERMELHO" 	,OemToAnsi("Finalizado.")})
	aAdd(aSituacoes,{"BR_CANCEL" 	,OemToAnsi("Rejeitado.")})
	aAdd(aSituacoes,{"BR_VIOLETA"	,OemToAnsi("Rejeitado mas pronto a ser executado.")})

	aAdd(aSituacoes,{"BR_LARANJA"	,OemToAnsi("Cancelado.")}) //Adicionado apenas esta legenda a mais por que na VED339 nใo aparece essa situa็ใo.
	
	BrwLegenda("Processos do projeto","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED435     บAutor  Willian Wamser    บ Data ณ  09/09/21 	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHdrProj para o componente บฑฑ
ฑฑบ          ณ grade.		                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader(nOpcao)
*************************
	Local aHdr := {}

	//SX3->(DbSetOrder(2))

	If(nOpcao=0)

        Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","","","","",""})

		Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","","","","",""})
		
		/*
		SX3->(dbSeek("Z15_CODPRO"))
		Aadd(aHdr,{" C๓d. Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z15_CODPRO",4,"C๓d. Projeto")

		/*
		SX3->(dbSeek("Z15_DESCRI"))
		Aadd(aHdr,{"Desc. Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , 100  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z15_DESCRI",4,"Desc. Projeto")
		
		/*
		SX3->(dbSeek("Z15_DTINI"))
		Aadd(aHdr,{"Data Ini." , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z15_DTINI",4,"Data Ini.")
		
		Aadd(aHdr,{"Status","Z15_STATUS", "" , 12 , 0,"",.F.,"","","","" ,"","","",""})

		/*
		SX3->(dbSeek("Z15_COORDE"))
		Aadd(aHdr,{"C๓d. Coordenador" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z15_COORDE",4,"C๓d. Coordenador")

        /*
		SX3->(dbSeek("AE8_DESCRI"))
		Aadd(aHdr,{"Nome Coordenador" , "NOME_COORDE" , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"AE8_DESCRI",4,"Nome Coordenador")
        
		/*
		SX3->(dbSeek("Z15_TIPO"))
		Aadd(aHdr,{"Tipo" ,  SX3->X3_CAMPO , SX3->X3_PICTURE , 40  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z15_TIPO",4,"Tipo")
		
		Aadd(aHdr,{"Registro","RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

	ElseIf(nOpcao=1)

        Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","","","","",""})
	
		Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","","","","",""})
		
		/*
		SX3->(dbSeek("Z17_SEQUEN"))
		Aadd(aHdr,{"Seq." , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_SEQUEN",4,"Seq.")

		/*
		SX3->(dbSeek("Z17_CODPRO"))
		Aadd(aHdr,{" Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_CODPRO",4,"Projeto")

		/*
		SX3->(dbSeek("Z17_ETAPA"))
		Aadd(aHdr,{" C๓d. Etapa" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_ETAPA",4,"C๓d. Etapa")

		/*
		SX3->(dbSeek("Z16_DESCRI"))
		Aadd(aHdr,{"Desc. Etapa" , SX3->X3_CAMPO , SX3->X3_PICTURE , 80  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z16_DESCRI",4,"Desc. Etapa")
		
		Aadd(aHdr,{"Status","Z17_STATUS", "" , 12 , 0,"",.F.,"","","","" ,"","","",""})

		/*
		SX3->(dbSeek("Z17_RECURS"))
		Aadd(aHdr,{"Recurso" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_RECURS",4,"Recurso")
		
		/*
		SX3->(dbSeek("AE8_DESCRI"))
		Aadd(aHdr,{"Nome Recurso" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"AE8_DESCRI",4,"Nome Recurso")
		
		/*
		SX3->(dbSeek("Z17_COSUPR"))
		Aadd(aHdr,{"Sub. Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_COSUPR",4,"Sub. Projeto")

		/*
		SX3->(dbSeek("Z15_DESCRI"))
		Aadd(aHdr,{"Desc. Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , 80  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,"","",.F.})
		*/
		U_SX3RETRG(aHdr,"Z15_DESCRI",4,"Desc. Projeto")

		/*
		SX3->(dbSeek("Z17_DTPREN"))
		Aadd(aHdr,{"Prev. Entrega" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_DTPREN",4,"Prev. Entrega")
		
		/*
		SX3->(dbSeek("Z17_IDENTI"))
		Aadd(aHdr,{"Identificador" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_IDENTI",4,"Identificador")
		
		Aadd(aHdr,{"Registro","RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})
		
		Aadd(aHdr,{" Projeto Registro","Z152_RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})
	
	EndIf

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435      บAutor  Willian Wamser    บ Data ณ  09/09/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alterar os dados na Z15010 para     บฑฑ
ฑฑบDesc.     ณ o componente oMarkProj.									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ15(nOpcao)

	Local cQuery:=""
	Local cLegenda:=""
	Local aItens:={}
	Local nStatusPro:=0
	Local cDscStatus:=""
	Local cTipo:=""

	If nOpcao<>1   /// Refresh da tela
		If nOpcao==2
			Pergunte("VED435",.T.)
		Else
			Pergunte("VED435",.F.)
		EndIf
		oMarkProj:aCols:={}
	Endif

	cQuery+=" SELECT "
	cQuery+="   Z15.Z15_CODPRO, "
    cQuery+="   Z15.Z15_DESCRI, "
    cQuery+="   Z15.Z15_DTINI, "
    cQuery+="   Z15.Z15_COORDE, "
    cQuery+="   AE8.AE8_DESCRI NOME_COORDE, "
    cQuery+="   Z15.R_E_C_N_O_ RECNO, "
	cQuery+="   Z15.Z15_TIPO, "
	cQuery+="   Z15.Z15_STATUS, "
	
	cQuery+="   (SELECT "
	cQuery+="   COUNT(Z18_CODPRO)  "
	cQuery+="   FROM "
	cQuery+="   "+RetSqlName("Z18")+" "
	cQuery+="   WHERE "
	cQuery+="   Z18_CODPRO = Z15.Z15_CODPRO "
	cQuery+="   AND "
	cQuery+="   Z18_FILIAL='"+xFilial("Z18")+"' "
	cQuery+="   AND "
	cQuery+="   D_E_L_E_T_<>'*' ) AS ANEXOS,"

	cQuery+="   (SELECT "
 	cQuery+="   	X5_DESCRI "
	cQuery+="   FROM "
 	cQuery+="   	"+RetSqlName("SX5")+" "
	cQuery+="   WHERE "
 	cQuery+="   	D_E_L_E_T_<>'*' "
 	cQuery+="   	AND "
 	cQuery+="   	X5_FILIAL='"+xFilial("SX5")+"' "
 	cQuery+="   	AND "
 	cQuery+="   	X5_TABELA='ZP' "
 	cQuery+="   	AND "
 	cQuery+="   	X5_CHAVE= Z15.Z15_GRPTIP) DESC_GRUTIP, "
	
	cQuery+="   	(SELECT "
	cQuery+="   		Z21.Z21_DESCRI "
	cQuery+="   	FROM "
	cQuery+="   	"+RetSqlName("Z21")+" Z21 "
	cQuery+="   	WHERE "
	cQuery+="   	Z21.Z21_CODIGO = Z15.Z15_TIPO "
	cQuery+="   	AND "
	cQuery+="   	Z21.D_E_L_E_T_<>'*' "
	cQuery+="   	AND "
	cQuery+="   	Z21.Z21_FILIAL='"+xFilial("Z21")+"') DESC_TIPO"

	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z15")+" Z15 " 

	cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE8 ON "
	cQuery+=" 		AE8.AE8_RECURS=Z15.Z15_COORDE AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "
	
	cQuery+=" WHERE "
	cQuery+="   Z15.D_E_L_E_T_<>'*' "
	cQuery+="   AND Z15.Z15_MODELO=0 "
	cQuery+="   AND Z15.Z15_STATUS=0 "
	cQuery+="   AND Z15.Z15_FILIAL='"+xFilial("Z15")+"' "
    cQuery+="   AND Z15.Z15_COORDE BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
	cQuery+="   AND Z15.Z15_CODPRO BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "

	If Select("QRYZ15") <> 0
		QRYZ15->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYZ15"

	If(QRYZ15->(!Eof()))
		While QRYZ15->(!Eof())

			nStatusPro:=U_339Z15ST(QRYZ15->Z15_CODPRO)

			If(nStatusPro=1)
				cLegenda:="BR_VERDE"
			ElseIf(nStatusPro=2)
				cLegenda:="BR_AMARELO"
			ElseIf(nStatusPro=3)
				cLegenda:="BR_VERMELHO"
			ElseIf(nStatusPro=0)
				cLegenda:="BR_CINZA"
			EndIf

			If(QRYZ15->Z15_STATUS=0)
				cDscStatus:="Aberto"
			ElseIF(QRYZ15->Z15_STATUS=1)
				cDscStatus:="Encerrado"
			ElseIF(QRYZ15->Z15_STATUS=2)
				cDscStatus:="Cancelado"
			EndIf
			
			If( !Empty(AllTrim(QRYZ15->DESC_GRUTIP)))
				If(!Empty(AllTrim(QRYZ15->DESC_TIPO)).and.AllTrim(QRYZ15->DESC_TIPO)<>"")
					cTipo:= AllTrim(QRYZ15->DESC_GRUTIP)+" > "+AllTrim(QRYZ15->DESC_TIPO)
				Else
					cTipo:= AllTrim(QRYZ15->DESC_GRUTIP)
				EndIf
			EndIf

			/*0 - Aberto
			1 - Encerrado
			2 - Cancelado*/

			aadd(aItens,{"LBNO",cLegenda,QRYZ15->Z15_CODPRO,QRYZ15->Z15_DESCRI,STOD(QRYZ15->Z15_DTINI),cDscStatus,QRYZ15->Z15_COORDE,QRYZ15->NOME_COORDE,cTipo,QRYZ15->RECNO,.F.})	
			
			QRYZ15->(Dbskip())
		EndDo
	Else
		aadd(aItens,{"LBNO",,,,,,,,,,.F.})	
	EndIf
	
    If nOpcao<>1   /// Refresh da tela
	
		oMarkProj:aCols:=aItens
		oMarkProj:oBrowse:Refresh()
	
	Endif

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435      บAutor  Willian Wamser    บ Data ณ  09/09/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados pra grade oMarkProce.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ17(nOpcao)

	Local cQuery:=""
	Local aItens:={}
	Local cLegenda:=""
	Local cDscStatus:=""

	cQuery+=" SELECT "
	cQuery+=" 	Z17.Z17_SEQUEN, "
	cQuery+=" 	Z17.Z17_ETAPA, "
	cQuery+=" 	Z17.Z17_RECURS, "
	cQuery+="	Z16_DESCRI, "
	cQuery+="	AE8_DESCRI, "
	cQuery+="	Z17_IDENTI, "
	cQuery+=" 	Z17.Z17_COSUPR, "
	cQuery+=" 	Z15.Z15_DESCRI, "
	cQuery+=" 	Z17.Z17_STATUS, "
	cQuery+=" 	Z17.Z17_DTPREN, "
	cQuery+=" 	Z17_CODPRO, "
	cQuery+=" 	CAST (Z17_STATUS AS VARCHAR(1)), "
	cQuery+=" 	Z17.R_E_C_N_O_ RECNO, "
	cQuery+=" 	Z152.R_E_C_N_O_ Z152_RECNO, "

	cQuery+=" 	( "
	cQuery+=" 	SELECT TOP 1 "
	cQuery+=" 		R_E_C_N_O_ "
	cQuery+=" 	FROM "
	cQuery+=" 		"+RetSqlName("Z19")+" "
	cQuery+=" 	WHERE  "
	cQuery+=" 		Z19_IDEETA= Z17.Z17_IDENTI "
	cQuery+=" 		AND "
	cQuery+=" 		D_E_L_E_T_<>'*' "
	cQuery+=" 		AND "
	cQuery+=" 		Z19_FILIAL = '"+xFilial("Z19")+"' "
	cQuery+=" 	ORDER BY R_E_C_N_O_ DESC "
	cQuery+=" 	) Z19_RECNO, "

	cQuery+=" 	( "
	cQuery+=" 	SELECT TOP 1 "
	cQuery+=" 		Z19_RECURS "
	cQuery+=" 	FROM "
	cQuery+=" 		"+RetSqlName("Z19")+" "
	cQuery+=" 	WHERE  "
	cQuery+=" 		Z19_IDEETA= Z17.Z17_IDENTI "
	cQuery+=" 		AND "
	cQuery+=" 		D_E_L_E_T_<>'*' "
	cQuery+=" 		AND "
	cQuery+=" 		Z19_FILIAL = '"+xFilial("Z19")+"' "
	cQuery+=" 	ORDER BY R_E_C_N_O_ DESC "
	cQuery+=" 	) Z19_RECURS, "
	
	cQuery+="   (SELECT "
	cQuery+="   COUNT(Z18_CODPRO)  "
	cQuery+="   FROM "
	cQuery+="   "+RetSqlName("Z18")+" "
	cQuery+="   WHERE "
	cQuery+="   Z18_IDEETA = Z17.Z17_IDENTI "
	cQuery+="   AND "
	cQuery+="   Z18_CODPRO = Z17.Z17_CODPRO "
	cQuery+="   AND "
	cQuery+="   Z18_FILIAL='"+xFilial("Z18")+"' "
	cQuery+="   AND "
	cQuery+="   D_E_L_E_T_<>'*' ) AS ANEXOS"

	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z17")+" Z17 " 

	cQuery+=" 	INNER JOIN "+RetSqlName("Z16")+" Z16 ON "
	cQuery+=" 		Z16.Z16_CODIGO=Z17.Z17_ETAPA AND Z16.Z16_FILIAL = '"+xFilial("Z16")+"' AND Z16.D_E_L_E_T_<>'*' "

	cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE8 ON "
	cQuery+=" 		AE8.AE8_RECURS=Z17.Z17_RECURS AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "
	
	cQuery+=" 	INNER JOIN "+RetSqlName("Z15")+" Z152 ON "
	cQuery+=" 		Z152.Z15_CODPRO=Z17.Z17_CODPRO AND Z152.Z15_FILIAL = '"+xFilial("Z15")+"' AND Z152.D_E_L_E_T_<>'*' AND Z152.Z15_MODELO = 0	"

	cQuery+=" 	LEFT JOIN "+RetSqlName("Z15")+" Z15 ON "
	cQuery+=" 		Z15.Z15_CODPRO=Z17.Z17_COSUPR AND Z15.Z15_FILIAL = '"+xFilial("Z15")+"' AND Z15.D_E_L_E_T_<>'*'	"
	
	cQuery+=" WHERE "

	cQuery+="   Z17.Z17_STATUS IN (0,1,2,4) "
    cQuery+="   AND Z17.Z17_RECURS BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
	cQuery+="   AND Z17.Z17_CODPRO BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
			
	cQuery+=" 	AND "
	cQuery+=" 	Z17.D_E_L_E_T_<>'*' "
	cQuery+=" ORDER BY Z17_CODPRO, CAST (Z17.Z17_SEQUEN AS INT) "
		
	If Select("QRYZ17") <> 0
		QRYZ17->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYZ17"
	If(QRYZ17->(!Eof()))
		While QRYZ17->(!Eof())
		
			/*
			0 - Nใo Iniciado.
			1 - Iniciado.
			2 - Pausado.
			3 - Encerrado.
			4 - Rejeitado.
			5 - Cancelado
			*/

			If(QRYZ17->Z17_STATUS=0)
				cLegenda:="BR_CINZA"
				cDscStatus:="Nใo Iniciado"
			ElseIf(QRYZ17->Z17_STATUS=1)
				cLegenda:="BR_VERDE"
				cDscStatus:="Iniciado"
			ElseIf(QRYZ17->Z17_STATUS=2)
				cLegenda:="BR_AMARELO"
				cDscStatus:="Pausado"
			ElseIf(QRYZ17->Z17_STATUS=3)
				cLegenda:="BR_VERMELHO"
				cDscStatus:="Encerrado"
			ElseIf(QRYZ17->Z17_STATUS=4)
				cLegenda:="BR_CANCEL"
				cDscStatus:="Rejeitado"
			ElseIf(QRYZ17->Z17_STATUS=5)
				cLegenda:="BR_LARANJA"
				cDscStatus:="Cancelado"
			EndIf	

			aadd(aItens,{"LBNO",cLegenda,QRYZ17->Z17_SEQUEN,QRYZ17->Z17_CODPRO,QRYZ17->Z17_ETAPA,QRYZ17->Z16_DESCRI,cDscStatus,QRYZ17->Z17_RECURS,QRYZ17->AE8_DESCRI,QRYZ17->Z17_COSUPR,QRYZ17->Z15_DESCRI,STOD(QRYZ17->Z17_DTPREN),QRYZ17->Z17_IDENTI,QRYZ17->RECNO,QRYZ17->Z152_RECNO,.F.})	
			
			QRYZ17->(Dbskip())
		
		EndDo
	Else
		aadd(aItens,{"LBNO",,,,,,,,,,,,,,,.F.})
	EndIf
	
	If nOpcao<>1   /// Refresh da tela
		If(Len(aItens)>0)
			oMarkProce:aCols:=aItens
			oMarkProce:oBrowse:Refresh()
		EndIf
	Endif	

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED435      บAutor  Willian Wamser    บ Data ณ  09/09/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pela tela de altera็ใo do recurso da	  บฑฑ
ฑฑบDesc.     ณ tabela Z15 ou Z17.										  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTlAltRec (nOpc)

	Private oDlgVDExp
	Private lConfirma:=.F.
	Private cIptCoord:=Space(6)
	Private cIptDsCoor:=Space(30)
	Private cTitulo:=""
	Private cDescCampo:=""

	If (nOpc=0)
		cTitulo:="coordenador do projeto"
		cDescCampo:="Coordenador"
	ElseIF(nOpc=1)
		cTitulo:="executor do processo"
		cDescCampo:="Executor"
	EndIf

	oMainWnd:ReadClientCoords()
	oDlgAltRec:= MsDialog():New(1,1,100,500,OemToAnsi("Altera็ใo de "+cTitulo),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlgAltRec:lMaximized := .F.
	oDlgAltRec:lEscClose  := .F.

	oPnlSitSt := TPanel():New(nil,nil,,oDlgAltRec,,.T.,.F.,,,1,1,,)
	oPnlSitSt:Align := CONTROL_ALIGN_ALLCLIENT
	
	oIptCoord:= TGet():New(09,05,bSetGet(cIptCoord),oPnlSitSt,40,14,,,,,,,,.T.,,,{||.T.},,,{|| fCngCoorde(cIptCoord)},.F.,,"AE8",,,,,.T.,,,cDescCampo,1)
	oIptDcCoor:= TGet():New(09,45,bSetGet(cIptDsCoor),oPnlSitSt,100,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Nome '+cDescCampo,1)
	
	oBotSvAtSt := TButton():New(15,147,"&Salvar",oPnlSitSt,{|| MsgRun("Aguarde, alterando os registros..",,{||fbtnAltRec(nOpc)} )}	,55,16,,,,.T.)

	ACTIVATE DIALOG oDlgAltRec CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435    บAutor  Willian Wamser    บ Data ณ  09/09/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo OnClick do componente oBotSvAtSt.   				  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnAltRec(nOpc)

	Local aRegistros:={}
	Local i:=1

	If(cIptCoord<>'' .and. !Empty(cIptCoord))
		
		If(Aviso("Altera็ใo de "+cTitulo,"Voc๊ deseja realmente alterar o "+lower(cDescCampo)+" deste registro?",{"Sim","Nใo"})=1)

			If(nOpc=0)
				aRegistros:=fRegMarcPj()
				While(i<=Len(aRegistros))	
					fUpdateZ15(aRegistros[i][2],cIptCoord)
					i+=1
				EndDo
			ElseIf(nOpc=1)
				aRegistros:=fRegMarcPc()
				While(i<=Len(aRegistros))
					fUpdateZ17(aRegistros[i][2],cIptCoord)
					i+=1
				EndDo
			EndIf
			Aviso("Altera็ใo de "+cTitulo,"Altera็ใo realizada com sucesso!",{"Ok"})
			fBtnAtuali()
			Close(oDlgAltRec)
		Else
			Aviso("Altera็ใo de "+cTitulo,"Opera็ใo abortada.",{"Ok"})
		EndIf
			
	Else
		Aviso("Altera็ใo de "+cTitulo,"Por favor, preencha o campo "+cDescCampo+".",{"Ok"})
		oIptCoord:SetFocus()
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435    บAutor  Willian Wamser    บ Data ณ  09/09/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que atualiza o coordenador na Z15010.  			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fUpdateZ15(cRecno,cRecurso)

	Local cUpdateZ15:=""
	Local nStatusDel:=0

	cUpdateZ15+=" UPDATE "
	cUpdateZ15+=" "+RetSqlName("Z15")+" "
	cUpdateZ15+=" SET "
	cUpdateZ15+=" Z15_COORDE= '"+cRecurso+"', "
	cUpdateZ15+=" Z15_DTALTE ='"+DTOS(Date())+"', "
	cUpdateZ15+=" Z15_HRALTE='"+Time()+"', "
	cUpdateZ15+=" Z15_NUSUAL='"+UsrRetName(RetCodUsr())+"' "
	cUpdateZ15+=" WHERE "
	cUpdateZ15+=" R_E_C_N_O_ = "+cValToChar(cRecno)+" "
	cUpdateZ15+=" AND "
	cUpdateZ15+=" D_E_L_E_T_<>'*' "
	cUpdateZ15+=" AND "
	cUpdateZ15+=" Z15_FILIAL='"+xFilial("Z15")+"' "

	nStatusDel := TCSqlExec(cUpdateZ15)

	if (nStatusDel < 0)
		lErro:=.T.
		FWLogMsg("INFO", /*cTransactionId*/, "VED435", /*cCategory*/, /*cStep*/, /*cMsgId*/, "fUpdateZ15: TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		//conout("fUpdateZ15: TCSQLError() " + TCSQLError())
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED435    บAutor  Willian Wamser    บ Data ณ  09/09/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que atualiza o recurso na Z17010.					  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fUpdateZ17(cRecno,cRecurso)

	Local cUpdateZ17:=""
	Local nStatusDel:=0

	cUpdateZ17+=" UPDATE "
	cUpdateZ17+=" "+RetSqlName("Z17")+" "
	cUpdateZ17+=" SET "
	cUpdateZ17+=" Z17_RECURS= '"+cRecurso+"', "
	cUpdateZ17+=" Z17_DTALTE ='"+DTOS(Date())+"', "
	cUpdateZ17+=" Z17_HRALTE='"+Time()+"', "
	cUpdateZ17+=" Z17_NUSUAL='"+UsrRetName(RetCodUsr())+"' "
	cUpdateZ17+=" WHERE "
	cUpdateZ17+=" R_E_C_N_O_ = "+cValToChar(cRecno)+" "
	cUpdateZ17+=" AND "
	cUpdateZ17+=" D_E_L_E_T_<>'*' "
	cUpdateZ17+=" AND "
	cUpdateZ17+=" Z17_FILIAL='"+xFilial("Z17")+"' "

	nStatusDel := TCSqlExec(cUpdateZ17)

	if (nStatusDel < 0)
		lErro:=.T.
		FWLogMsg("INFO", /*cTransactionId*/, "VED435", /*cCategory*/, /*cStep*/, /*cMsgId*/, "fUpdateZ17: TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		//conout("fUpdateZ17: TCSQLError() " + TCSQLError())
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  09/09/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo OnChange do campo oIptCoord        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fCngCoorde(cCodCoorde)

	DBSelectArea("AE8")
	DbSetOrder(1)
	DBSeek(xFilial("AE8")+cCodCoorde)
	cIptDsCoor:= AE8->AE8_DESCRI
	DBCloseArea("AE8")

Return
