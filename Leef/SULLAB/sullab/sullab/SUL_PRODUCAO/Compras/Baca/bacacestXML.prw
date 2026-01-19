#INCLUDE "PROTHEUS.CH"
#include "RWMAKE.ch"
#include "Colors.ch"
#include "Font.ch"
#Include "HBUTTON.CH"
#include "Topconn.ch"
#INCLUDE "AP5MAIL.CH"
#DEFINE CRLF Chr( 13)+Chr( 10)

User Function BacaCest
Static aFiles := {} // O array receberá os nomes dos arquivos e do diretório
Static aSizes := {} // O array receberá os tamanhos dos arquivos e do diretorio
Static wnX
Static nCount 
Static lFim
//ADir("G:\XML\*.XML", aFiles, aSizes)
aFiles := Directory("G:\XML\*.XML", "D",nil,.F.,2)
//  For nX := 1 to nCount 
//      ConOut('Arquivo: ' + aFiles[nX,1] + ' - Size: ' + AllTrim(Str(aFiles[nX,2])) )
//  Next nX
 
nCount := Len( aFiles )
wnX := 1
lFim = .F.
MsAguarde({|lFim| XMLCEST(@lFim)},"Processamento","Aguarde a finalização do processamento...",.T.)
Return


Static Function XMLCEST
  Local nX
  While (wnX<=nCount)
    if (lFim)
		Cconteudo:= "Encerrado pelo usuario no XML ->"+cFile+ " wnX = " + str(wnX,5)
		_geralog("xmlCEST_erro",Cconteudo,"_abretxt")				
       Return
    endif
	cFile := "G:\XML\"+aFiles[wnX,1]
    MsProcTxt("Abrindo XML "+ cFile)
	Private nHdl    := fOpen(cFile,0)
	If nHdl == -1
//		If !Empty(cFile)
//			MsgAlert("O arquivo de nome "+cFile+" nao pode ser aberto! Verifique os parametros.","Atencao!")
//		Endif
		Cconteudo:= "NF PROBLEMA ->"+cFile+ " wnX = " + str(wnX,5)
		_geralog("xmlCEST_erro",Cconteudo,"_abretxt")				
	    MsProcTxt(" Problema com "+ trim(cFile))
		wnX++
        MsProcTxt("ERRO AO Abrir XML "+ cFile)
		loop
	Endif
	nTamFile := fSeek(nHdl,0,2)
	fSeek(nHdl,0,0)
	cBuffer  := Space(nTamFile)                // Variavel para criacao da linha do registro para leitura
	nBtLidos := fRead(nHdl,@cBuffer,nTamFile)  // Leitura  do arquivo XML
	fClose(nHdl)
	cAviso := ""
	cErro  := "" 
    cTipoXML := ""
	cBuffer := StrTran(cBuffer,"nm:","") //retira o 'nm:' do cbuffer. variavel que armazena a leitura do xml - david j g paiva 01/02/16
	oNfe := XmlParser(cBuffer,"_",@cAviso,@cErro)
    MsProcTxt("XML->"+ cFile + " aberto, Iniciando ...")
    If &("Type('oNFe:_procEventoNFe')<> 'U'")
        cTipoXML:=oNFe:_procEventoNFe:_evento:_InfEvento:_tpEvento:TEXT
        if alltrim(cTipoXML) = "110110"
           cTipoXML+= " Carta de Correção" 
        endif                   
        if alltrim(cTipoXML) = "110111"
           cTipoXML+= " - Cancelamento " 
        endif                   
		Cconteudo:= "Estrutura do XML  - NF PROBLEMA ->"+cFile+ " wnX = " + str(wnX,5)
		_geralog("xmlCEST_erro",Cconteudo,"_abretxt")				
		wnX++
        MsProcTxt("XML->"+ cFile + " ERRO ESTRUTURA" + CRLF + cTipoXML)
		loop
	endif
	Private oNF
	Private oNFChv
	If &("Type('oNFe:_NfeProc')<> 'U'")
		oNF := oNFe:_NFeProc:_NFe
	Else
		If &("Type('oNF := oNFe:_NFe')<>'U'")
			oNF := oNFe:_NFe
		else
			Cconteudo:= "BUGADO NEM PARECE  XML  - NF PROBLEMA ->"+cFile+ " wnX = " + str(wnX,5)
			_geralog("xmlCEST_erro",Cconteudo,"_abretxt")				
			wnX++
    	    MsProcTxt("XML->"+ cFile + " BUGADO ")
			loop
		endif
    Endif
	oNFChv := oNFe:_NFeProc:_protNFe
	Private oEmitente  := oNF:_InfNfe:_Emit
	Private oIdent     := oNF:_InfNfe:_IDE
	Private oDestino   := oNF:_InfNfe:_Dest
	Private oTotal     := oNF:_InfNfe:_Total
	Private oTransp    := oNF:_InfNfe:_Transp
	Private oDet       := oNF:_InfNfe:_Det
	Private cChvNfe    := oNFChv:_INFPROT:_CHNFE:TEXT
	Private oICM	   := nil
	Private oMed       := nil
	Private oFatura    := IIf(&("Type('oNF:_InfNfe:_Cobr')=='U'"),Nil,oNF:_InfNfe:_Cobr)
	Private Chkproc    := .F.
	Private cEdit1	   := Space(15)
	Private _DESCdigit := space(55)
	Private _NCMdigit  := space(8)
	Private _CEST      := space(9)
	If &("Type('oNF:_InfNfe:_ICMS')<> 'U'")
		oICM := oNF:_InfNfe:_ICMS
	Endif
	oDet := IIf( &("ValType(oDet)=='O'"),{oDet},oDet)
	cCgc := AllTrim(IIf(&("Type('oEmitente:_CPF')=='U'"),oEmitente:_CNPJ:TEXT,oEmitente:_CPF:TEXT))
	aCabec := {}
	aItens := {}
	if &("Type('OIdent:_dhEmi')<> 'U'")
		cData:=Alltrim(OIdent:_dhEmi:TEXT)
		dData:=CTOD(Substr(cData,9,2)+'/'+Substr(cData,6,2)+'/'+left(cData,4))
		dHora:=Substr(cData,12,8)
	elseif &("Type('OIdent:_dEmi')<> 'U'")
		cData:=Alltrim(OIdent:_dEmi:TEXT)
		dData:=CTOD(Substr(cData,9,2)+'/'+Substr(cData,6,2)+'/'+left(cData,4))
		dHora:="08:00:00"
	endif
	_NNOTA:=Right("000000000"+Alltrim(OIdent:_nNF:TEXT),9)
	If !SA2->(dbSetOrder(3), dbSeek(xFilial("SA2")+cCgc))
		MsgAlert("CNPJ Origem N„o Localizado - Verifique  " + cCgc + " Da Nota "+ _NNOTA )
        MsProcTxt("XML->"+ cFile + " ERRO CNPJ NAO LOCALIZADO " + CRLF + "CNPJ->" + cCgc + " Da Nota "+ _NNOTA)
		wnX++
		loop
	Endif
	cProds := ''
	aPedIte:={}
	
	For nX := 1 To Len(oDet)
		cEdit1 := Space(15)
		_DESCdigit :=space(55)
		_NCMdigit  :=space(8)
	    cProdBar   := space(13)
			cProduto:=PadR(AllTrim(oDet[nX]:_Prod:_cProd:TEXT),TamSx3("A5_CODPRF")[1])
			xProduto:=cProduto
     		If &("Type('oDet[' + alltrim(str(nX,3)) + ']:_Prod:_cEAN')<> 'U'")
               cProdBar := AllTrim(oDet[nX]:_Prod:_cEAN:TEXT)
            endif
			cNCM :=IIF(&("Type('oDet[' + alltrim(str(nX,3)) +']:_Prod:_NCM')=='U'"),space(12),oDet[nX]:_Prod:_NCM:TEXT)
			cCEST:=IIF(&("Type('oDet[' + alltrim(str(nX,3)) +']:_Prod:_CEST')=='U'"),space(9),oDet[nX]:_Prod:_CEST:TEXT)
      	Do Case
	    	Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS00')<> 'U'")
		  		oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS00
	    	Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS10')<> 'U'")
    	    	oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS10
      		Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS20')<> 'U'")
        		oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS20
      		Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS30')<> 'U'")
	    		oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS30
     		Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS40')<> 'U'")
     			oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS40
       		Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS51')<> 'U'")
     			oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS51
      		Case &("Type('oDet[' + alltrim(str(nX,3)) + ']:_Imposto:_ICMS:_ICMS60')<> 'U'")
       			oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS60
       		Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS70')<> 'U'")
      			oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS70
      		Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS90')<> 'U'")
      			oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS90
       	EndCase
		
			if cCEST <> space(9)
				MsProcTxt("XML->"+ cFile + " LENDO Nota:"+ _NNOTA + " Prd:"+trim(cProduto)+" Forn:"+SA2->A2_NOME)
				SA5->(DbOrderNickName("FORPROD"))   // FILIAL + FORNECEDOR + LOJA + CODIGO PRODUTO NO FORNECEDOR
				If !SA5->(dbSeek(xFilial("SA5")+SA2->A2_COD+SA2->A2_LOJA+cProduto))
					cEdit1 := cProduto
					DEFINE MSDIALOG _oDlg TITLE "Dig.Cod.Substituicao" FROM C(177),C(192) TO C(509),C(659) PIXEL
					@ C(002),C(003) TO C(071),C(186) LABEL "Dig.Cod.Substituicao " PIXEL OF _oDlg
					@ C(012),C(027) Say "Produto: "+cProduto+" - NCM: "+cNCM Size C(150),C(008) COLOR CLR_HBLUE PIXEL OF _oDlg
					@ C(020),C(027) Say "Descricao: "+oDet[nX]:_Prod:_xProd:TEXT Size C(150),C(008) COLOR CLR_HBLUE PIXEL OF _oDlg
					@ C(028),C(070) MsGet oEdit1 Var cEdit1 F3 "SB1" Valid(ValProd()) Size C(060),C(009) COLOR CLR_HBLUE PIXEL OF _oDlg
					@ C(040),C(027) Say "Produto digitado: "+cEdit1+" - NCM: "+_NCMdigit Size C(150),C(008) COLOR CLR_HBLUE PIXEL OF _oDlg
					@ C(048),C(027) Say "Descricao: "+_DESCdigit Size C(150),C(008) COLOR CLR_HBLUE PIXEL OF _oDlg
					@ C(004),C(194) Button "Processar" Size C(037),C(012) PIXEL OF _oDlg Action(Troca())
					@ C(025),C(194) Button "Cancelar" Size C(037),C(012) PIXEL OF _oDlg Action(_oDlg:End())
					oEdit1:SetFocus()
					ACTIVATE MSDIALOG _oDlg CENTERED
					If Chkproc!=.T.
						MsProcTxt("XML->"+ cFile + " ERRO PRODUTO EOF ->" + cProduto + " Da Nota "+ _NNOTA)
						MsgAlert("Produto Cod.: "+xProduto+" / "+cProduto+" Nao Encontrado. Indo para o Proximo")
						wnX++
						nX :=Len(oDet)
						loop
					Else
						If SA5->(dbSetOrder(1), dbSeek(xFilial("SA5")+SA2->A2_COD+SA2->A2_LOJA+cEdit1))
							RecLock("SA5",.f.)
						Else
							Reclock("SA5",.t.)
						Endif
						SA5->A5_FILIAL := xFilial("SA5")
						SA5->A5_FORNECE := SA2->A2_COD
						SA5->A5_LOJA 	:= SA2->A2_LOJA
						SA5->A5_NOMEFOR := SA2->A2_NOME
						SA5->A5_PRODUTO := cEdit1 //SB1->B1_COD
						SA5->A5_NOMPROD := oDet[nX]:_Prod:_xProd:TEXT
						SA5->A5_CODBAR  := cProdBar
						SA5->A5_CODPRF  := xProduto
						SA5->(MsUnlock())
						SB1->(dbSetOrder(1), dbSeek(xFilial("SB1")+SA5->A5_PRODUTO))
					EndIf
				endif
				SB1->(dbSetOrder(1), dbSeek(xFilial("SB1")+SA5->A5_PRODUTO))
				RecLock("SB1",.F.)
				if (cCEST <> space(9)) .and.  (SB1->B1_CEST <> cCEST)
						SB1->B1_CEST := cCEST
						Cconteudo:= SA5->A5_PRODUTO+" - CEST->" +cCEST+ " DO NCM -> "+alltrim(cNCM)+ " : da Nota: " + _NNOTA + "/"+SA2->A2_COD+"-"+SA2->A2_NREDUZ
						_geralog("xmlCEST",Cconteudo,"_abretxt")				
				endif
				MSUnLock()
			  	If &("Type('oICM:_vICMSST:TEXT')<> 'U'")
		  		   if Val(oICM:_vICMSST:TEXT) >0
		  		      if alltrim(SB1->B1_GRTRIB) <> "003"
				         _TexMsg := ''
		                 If &("Type('oICM:_pMVAST:TEXT')<> 'U'")
		                    _TexMsg := " O MVA que está no XML é : " + oICM:_pMVAST:TEXT
		                 endif
						Cconteudo:= SA5->A5_PRODUTO+" Com CEST->" +cCEST+ " e ST.(#003 - "+_TexMsg+") da Nota: " + _NNOTA + "/"+SA2->A2_COD+"-"+SA2->A2_NREDUZ
						_geralog("xmlCEST",Cconteudo,"_abretxt")				
		  		      endif
  				   endif
		  		endif

			endif
	Next nX
	wnX++
Enddo
return

static Function _geralog(_C_tipo,_Cconteudo,_lvarret)
Local _Dec_Grv 	:= Upper(alltrim(IIf(ValType(_C_tipo)=="U","Ixml_G",_C_tipo)) + ".TXT")
Local _Dir_Grv  := "C:\TEMP"
Local _Arq_Grv  := _Dir_Grv + "\" + _Dec_Grv
if valtype(_Cconteudo) == "U"
   MsgInfo( "Falta parametro com conteudo para Gravar no log" )
   Return
elseif len(alltrim(_Cconteudo))<=0
   MsgInfo( "Falta Dados no conteudo para Gravar no log" )
   Return
endif
If File(_Arq_Grv)
   hdl := FOpen(_Arq_Grv, 1)
   FSeek(hdl,0,2)
Else
	if ! ExistDir(_Dir_Grv)  
       nRet := MakeDir( _Dir_Grv)
       if nRet != 0
          MsgInfo( "Não foi possível criar o diretório "+_Dir_Grv+" . Erro: " + cValToChar( FError() ) )
          Return
       endif
   	endif     
    hdl := FCreate(_Arq_Grv, 0)
Endif
FWrite(hdl,_Cconteudo+CRLF)
FClose(hdl)
if valtype(_lvarret) <> "U"
	&_lvarret := .T.
endif	
Return

Static Function Troca()
IF SB1->(dbSetOrder(1), dbSeek(xFilial("SB1")+cEdit1))
	Chkproc=.T.
endif	
cProduto=cEdit1
_oDlg:End()
Return

Static Function ValProd()
_DESCdigit=Alltrim(GetAdvFVal("SB1","B1_DESC",XFilial("SB1")+cEdit1,1,""))
_NCMdigit=GetAdvFVal("SB1","B1_POSIPI",XFilial("SB1")+cEdit1,1,"")
Return(.T.)
