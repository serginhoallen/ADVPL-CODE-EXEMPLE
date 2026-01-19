#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "AP5MAIL.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MNTA4204  º Autor ³ Jose Vergani       º Data ³  10/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada criado para o envio de workflow apos a in-º±±
±±º          ³ clusao ou alteracao de ordens de servico corretivas.       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para empresa Diwibom Ltda.                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MNTA4204()

Local _aAmb     := U_SalvaAmb()
Local _aArea    := GetArea()
Local _aProd    := {}
Local _codOrd   := M->TJ_ORDEM
Local _codCli   := M->TJ_CLIENTE
Local _codBem   := M->TJ_CODBEM
Local _sObs     := M->TJ_OBSERVA

// VERIFICA A OPERACAO QUE ESTA SENDO REALIZADA
If Inclui .Or. Altera


	//20161122 - na alteração da OS
	If Altera
		If STJ->(FieldPos("TJ_DATAALT")) > 0
			Reclock("STJ",.F.)
				STJ->TJ_DATAALT := Date()
			MsUnlock()
		Else
			msgAlert("Criar campo TJ_DATAALT para registrar data de alteração da OS", "Contate administrador")
		Endif
	Endif
	//VERIFICA SE AS VARIAVEIS ESTAO ALIMENTADAS E EXISTE INSUMO PARA A ORDEM DE SERVICO
	If !Empty(_codOrd)
		
		//SELECIONA OS PRODUTOS QUE DEVEM SER SEPARADOS PARA ENVIO
		DbSelectArea("STL")
		DbSetOrder(4) //TL_FILIAL+TL_ORDEM+TL_PLANO+TL_TIPOREG+TL_CODIGO
		DbSeek(xFilial("STL")+_codOrd+"000000"+"P",.T.)
		Do While !EOF() .And. STL->TL_ORDEM == M->TJ_ORDEM .And. STL->TL_TIPOREG == "P"
			if ascan (_aProd, {|x| x[1] == STL->TL_CODIGO}) == 0 //só imprime se não existe
				AADD(_aProd, {STL->TL_CODIGO,fBuscaCpo("SB1",1,xFilial("SB1")+STL->TL_CODIGO,"B1_DESC"),STL->TL_QUANTID} )
			Endif
			
			DbSelectArea("STL")
			DbSkip()
		EndDo
		
	EndIf
	
EndIf

//FUNCAO QUE ENVIA EMAIL
If Len(_aProd) > 0
	U__AlmoxMail(_codCli, _codOrd, _codBem, _sObs, _aProd)
	conout("Envia email")
EndIf

RestArea(_aArea)

U_SalvaAmb(_aAmb)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³_ALMOXMAILºAutor  ³Jose Vergani        º Data ³  17/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Programa que envia mensagem de e-mail para o responsavel do º±±
±±º          ³almoxarifado para separar o material que sera enviado para  º±±
±±º          ³reposicao para a ordem de servico que esta sendo incluida   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para a empresa Diwibom                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function _AlmoxMail(_cCliente, _sNumOs, _sBem, _sObs,_aItens)

_aArea 	:= GetArea()
_cAnexo  := ""
_nX      := 0
oProcess := NIL
oProcess := TWFProcess():New("OS MANUTENCAO", "SEPARACAO DE MATERIAL - O.S." )
oProcess:NewTask("Ordem_Servico", "\FONTES\HTML\OSALMOX.HTM" )

//ajuste do arquivo word
_cAnexo := "\FONTES\MANUTENCAO DE ATIVOS\ARQUIVOS\CHECK_LIST.DOC"

//anexa o arquivo
For nX:=1 To len(_aItens)
   If "COMPRESSOR" $ UPPER(ALLTRIM(_aItens[nX,2]))
      oProcess:AttachFile(_cAnexo)
   EndIf
Next nX

oProcess:cSubject := "Separação de Material para Ordem de Serviço - "+ALLTRIM(_sNumOs)
oHTML := oProcess:oHTML

//CABECALHO
oHtml:ValByName( "xCliente" , _cCliente )  //CODIGO DO CLIENTE

DbSelectArea("SA1")
DbSetOrder(1)
If DbSeek(xFilial("SA1")+_cCliente+"01")
	oHtml:ValByName( "xNome"    , SA1->A1_NOME )  //NOME DO CLIENTE
EndIf

oHtml:ValByName( "xNumOs" , _sNumOs ) //NUMERO DA ORDEM DE SERVICO
oHTML:ValByName( "xBem" , _sBem ) //CODIGO DO BEM

DbSelectArea("ST9")
DbSetOrder(1)
If DbSeek(xFilial("ST9")+_sBem)
	oHtml:ValByName( "xBemDesc" , ST9->T9_NOME ) //DESCRICAO DO BEM
	oHtml:ValByName( "xMarca", ALLTRIM(fBuscaCpo("ST7",1,xFilial("ST7")+ST9->T9_FABRICA, "T7_NOME")) ) //MARCA DO BEM
EndIf

oHtml:ValByName( "xObs" , _sObs ) //OBSERVACOES DA ORDEM DE SERVICO

//ITENS
For _nX:=1 To Len(_aItens)
	AADD((oHtml:ValByName("IT.XCODPROD")) , _aItens[_nX, 1] )  //CODIGO DO PRODUTO
	AADD((oHtml:ValByName("IT.XDESCPRO")) , _aItens[_nX, 2] )  //DESCRICAO DO PRODUTO
	AADD((oHtml:ValByName("IT.XQTDIMP"))  , _aItens[_nX, 3] )  //QUANTIDADE
Next _nX

//oProcess:cTo := "almoxarifado@diwibom.com.br;rudinei.santos@diwibom.com.br"
oProcess:cTo := Alltrim(GetMV("DW_OSALMOX"))
//almoxarifado@diwibom.com.br;rudinei.santos@diwibom.com.br;patrimonial02@diwibom.com.br;patrimonial03@diwibom.com.br

oProcess:Start()

oProcess:Free()

RestArea(_aArea)

Return
