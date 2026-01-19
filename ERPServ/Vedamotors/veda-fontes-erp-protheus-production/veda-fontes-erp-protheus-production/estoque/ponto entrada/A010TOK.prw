#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"


//LOCALIZAวรO : Function A010TudoOK - Fun็ใo de Valida็ใo para inclusใo ou altera็ใo do Produto.
//EM QUE PONTO: No inํcio das valida็๕es ap๓s a confirma็ใo da inclusใo ou altera็ใo, antes da grava็ใo do Produto; deve ser utilizado para valida็๕es adicionais para a INCLUSรO ou ALTERAวรO do Produto.

/*/{Protheus.doc} A010TOK
Chamada principal da fun็ใo
Codigo gerado pelo AP6 IDE.  
@type function
@version 1.0  
@author AP6 IDE
@since 15/04/2005

@history 09/07/2024, william.campana, inclusใo da verifica็ใo da pilha de execu็ใo.
                                      se for via MILE, nใo passa pelo ponto de entrada (fwIsInCallStack)
/*/
User Function A010TOK()

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Declaracao de Variaveis                                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	Local aDadosProd:={}
    Local cCampoEAN:= ""
	Local i:=1
	Local nQtdeEan:=0
	Local lErro:=.F.
	Local cMsgCampos:=""

	Private cString := ""
	
    if (fwIsInCallStack("FWMILEIMPORT"))
	   return
	endIf

	If(M->B5_EAN14MT=='N') //Se nใo for EAN14 Multiplo

		While(i<=8 .AND. lErro=.F.)
			cCampoEAN:="B5_EAN14"+cValToChar(i)+"B"
			if( M->&(cCampoEAN)=='2')
				nQtdeEan+=1
			EndIf
			If(nQtdeEan>1)
				lErro:=.T.
			EndIf
			i+=1
		EndDo

		If(lErro)
		
			Help('',1,'EAN14',,"Existe mais de uma op็ใo de EAN 14 nใo bloqueada em 'Dados Adicionais do Produto' na aba 'ACD'.",1,0,.F.,,,,.T.,{"Em 'Dados Adicionais do Produto' na aba 'ACD' deixe apenas uma op็ใo de EAN 14 como nใo bloqueada."})
			Return .F.
		
		EndIf	

	EndIf	

	IF M->B1_IMPORT=="S" .AND. EMPTY(M->B1_PROC)
		APMSGALERT("DEVE-SE INFORMAR O FORNECEDOR PADRรO PARA PRODUTOS IMPORTADOS")
		Return .F.
	ENDIF

	If(AllTrim(M->B1_YCODEAN)<>'')
		If(U_fCsCdBar(M->B1_COD, M->B1_YCODEAN))
			Return .F.
		EndIf
	EndIf
	
	If(M->B1_TIPO=='ME' .OR. M->B1_TIPO=='PA')

		If(SuperGetMV("MT010VLDTC",.F.,"/C/D/"))
			If(AllTRim(M->B1_TIPCONV)<>'M') 
				Help('',1,'TIPCONV',,"O campo 'Tipo de Conv' estแ preenchido como 'D - Dividor' ou estแ vazio.",1,0,.F.,,,,.T.,{"Preencha o campo 'Tipo de Conv' na aba 'Cadastrais' com a op็ใo 'M - Multiplicador'."})
				Return .F.
			EndIf		
		EndIf		

		If(AllTRim(M->B5_UMDIPI)=='' .OR. Empty(M->B5_UMDIPI)) 
			Help('',1,'UMDIPI',,"O campo 'UM DIPI' estแ vazio.",1,0,.F.,,,,.T.,{"Preencha o campo 'UM DIPI' em 'Dados Adicionais do Produto' na aba 'Cadastrais.'"})
			Return .F.
		EndIf	
		
		If(AllTRim(M->B5_UMDIPI)=='KG')
			If(M->B5_CONVDIP<>M->B1_PESO)
					Help('',1,'CONVDIP',,"O campo 'Conv. DIPI' estแ com um valor invแlido.",1,0,.F.,,,,.T.,{"Preencha o campo 'Conv. DIPI' com o mesmo valor do campo 'Peso Liq. 1' em 'Dados Adicionais do Produto' na aba 'Cadastrais'."})
				Return .F.
			EndIf
		EndIf	

		If(AllTRim(M->B5_UMDIPI)=='UN') 
			If(M->B5_CONVDIP<>1)
				Help('',1,'CONVDIP',,"O campo 'Conv. DIPI' estแ com um valor invแlido.",1,0,.F.,,,,.T.,{"Preencha o campo 'Conv. DIPI' com o valor 1 em 'Dados Adicionais do Produto' na aba 'Cadastrais'."})
				Return .F.
			EndIf
		EndIf	

		If((AllTrim(M->B1_GRVENDA)=='').OR.Empty(M->B1_GRVENDA))
			Help('',1,'GRVENDA',,"O campo 'Grupo venda' nใo pode estar vazio",1,0,.F.,,,,.T.,{"Preencha o campo 'Grupo venda' na aba 'Cadastrais'."})
			Return .F.
		EndIf

		If(M->B1_PESO<=0)
			Help('',1,'PESO',,"O campo 'Peso' nใo pode ter valor zero ou menor que zero.",1,0,.F.,,,,.T.,{"Preencha o campo 'Peso' com um valor positivo na aba 'Cadastrais'."})
			Return .F.
		EndIf

		If(AllTrim(M->B5_MARCA)==''.OR.Empty(M->B5_MARCA)) 
			Help('',1,'MARCA',,"O campo 'Marca' estแ vazio.",1,0,.F.,,,,.T.,{"Preencha o campo 'Marca' em 'Dados Adicionais do Produto' na aba 'Cadastrais'."})
			Return .F.
		EndIf	

		If((AllTrim(M->B5_CODCAT)=='').OR.Empty(M->B5_CODCAT))
			Help('',1,'CODCAT',,"O campo 'Cat. Produto' nใo pode estar vazio quando o produto ้ do tipo 'ME' ou 'PA'.",1,0,.F.,,,,.T.,{"Preencha o campo 'Cat. Produto' em 'Dados Adicionais do Produto' na aba 'Catแlogo'."})
			Return .F.
		EndIf	

		If((AllTrim(M->B5_SEGPROD)=='').OR.Empty(M->B5_SEGPROD))
			Help('',1,'SEGPROD',,"O campo 'Seg. Produto' nใo pode estar vazio.",1,0,.F.,,,,.T.,{"Preencha o campo 'Seg. Produto' em 'Dados Adicionais do Produto' na aba 'Catalogo'."})
			Return .F.
		EndIf
		
	ElseIf(M->B1_TIPO=='SV')

		If((AllTrim(M->B1_CODISS)=='').OR.Empty(M->B1_CODISS))
			Help('',1,'CODISSSV',,"O campo 'Cod.Serv.ISS' nใo pode estar vazio quando o produto ้ do tipo servi็o (SV).",1,0,.F.,,,,.T.,{"Preencha o campo 'Cod.Serv.ISS' com um c๓digo vแlido em 'Descri็ใo gen้rica do produto' na aba 'Impostos'."})
			Return .F.
		EndIf

	EndIf
	
	If((AllTRim(M->B1_TIPO)=='PA' .or. AllTRim(M->B1_TIPO)=='ME') .and. AllTRim(M->B5_CODOEM)<>'' .and. !Empty(AllTRim(M->B5_CODOEM))) 
		Help('',1,'CODOEM',,"Quando o produto ้ do tipo PA ou ME o campo 'C๓digo OEM' nใo pode estar preenchido.",1,0,.F.,,,,.T.,{"Deixe o campo 'C๓digo OEM' em 'Dados Adicionais do Produto' na aba 'Outros' como vazio."})
		Return .F.
	EndIf

	If(M->B5_EAN141<>SB5->B5_EAN141)
		cMsgCampos+="Qtd 1 EAN14 (Quantidade EAN14 1)"+Chr(13)+Chr(10)
	EndIf
	If(M->B5_EAN141B<>SB5->B5_EAN141B)
		cMsgCampos+="BLQ EAN141 (Bloquear EAN14 1)"+Chr(13)+Chr(10)
	EndIf

	If(M->B5_EAN142<>SB5->B5_EAN142)
		cMsgCampos+="Qtd 2 EAN14 (Quantidade EAN14 2)"+Chr(13)+Chr(10)
	EndIf
	If(M->B5_EAN142B<>SB5->B5_EAN142B)
		cMsgCampos+="BLQ EAN142 (Bloquear EAN14 2)"+Chr(13)+Chr(10)
	EndIf
	
	If(M->B5_EAN143<>SB5->B5_EAN143)
		cMsgCampos+="Qtd 3 EAN14 (Quantidade EAN14 3)"+Chr(13)+Chr(10)
	EndIf
	If(M->B5_EAN143B<>SB5->B5_EAN143B)
		cMsgCampos+="BLQ EAN143 (Bloquear EAN14 3)"+Chr(13)+Chr(10)
	EndIf
		
	If(M->B5_EAN144<>SB5->B5_EAN144)
		cMsgCampos+="Qtd 4 EAN14 (Quantidade EAN14 4)"+Chr(13)+Chr(10)
	EndIf
	If(M->B5_EAN144B<>SB5->B5_EAN144B)
		cMsgCampos+="BLQ EAN144 (Bloquear EAN14 4)"+Chr(13)+Chr(10)
	EndIf
	
	If(M->B5_EAN145<>SB5->B5_EAN145)
		cMsgCampos+="Qtd 5 EAN14 (Quantidade EAN14 5)"+Chr(13)+Chr(10)
	EndIf
	If(M->B5_EAN145B<>SB5->B5_EAN145B)
		cMsgCampos+="BLQ EAN145 (Bloquear EAN14 5)"+Chr(13)+Chr(10)
	EndIf	
	
	If(M->B5_EAN146<>SB5->B5_EAN146)
		cMsgCampos+="Qtd 6 EAN14 (Quantidade EAN14 6)"+Chr(13)+Chr(10)
	EndIf
	If(M->B5_EAN146B<>SB5->B5_EAN146B)
		cMsgCampos+="BLQ EAN146 (Bloquear EAN14 6)"+Chr(13)+Chr(10)
	EndIf
	
	If(M->B5_EAN147<>SB5->B5_EAN147)		
		cMsgCampos+="Qtd 7 EAN14 (Quantidade EAN14 7)"+Chr(13)+Chr(10)
	EndIf
	If(M->B5_EAN147B<>SB5->B5_EAN147B)
		cMsgCampos+="BLQ EAN147 (Bloquear EAN14 7)"+Chr(13)+Chr(10)
	EndIf

	If(M->B5_EAN148<>SB5->B5_EAN148)
		cMsgCampos+="Qtd 8 EAN14 (Quantidade EAN14 8)"+Chr(13)+Chr(10)
	EndIf
	If(M->B5_EAN148B<>SB5->B5_EAN148B)
		cMsgCampos+="BLQ EAN148 (Bloquear EAN14 8)"+Chr(13)+Chr(10)
	EndIf
	
	If(M->B1_SEGUM<>SB1->B1_SEGUM)
		cMsgCampos+="Seg.Un.Medi. (Segunda unidade de medida)"+Chr(13)+Chr(10)
	EndIf

	If(M->B1_CONV<>SB1->B1_CONV)		
		cMsgCampos+="Fator Conv. (Fator de conversใo)"+Chr(13)+Chr(10)
	EndIf
	
	If(M->B1_TIPCONV<>SB1->B1_TIPCONV)		
		cMsgCampos+="Tipo de Conv (Tipo de conversใo)"+Chr(13)+Chr(10)
	EndIf

	If(cMsgCampos<>'')

		If(Aviso("Altera็ใo de campos","Alguns campos de alto impacto foram alterados. Campo(s): "+Chr(13)+Chr(10)+Chr(13)+Chr(10);
		+cMsgCampos+Chr(13)+Chr(10)+Chr(13)+Chr(10);
		+"Deverแ ser analisado se este produto tem ordens de produ็ใo, pedidos de venda, pedidos de compra e saldo de estoque para nใo haver problemas futuros."+Chr(13)+Chr(10)+Chr(13)+Chr(10);
		+"Deseja realmente alterar o valor deste(s) campo(s)?",{"Sim","Nใo"})==2)

			Help('',1,'AVABORTA',,"Opera็ใo abortada.",1,0,.F.,,,,.T.,{"Verifique os campos alterados."})

			Return .F.
		EndIF
	EndIf
	
	If(((AllTrim(M->B5_CODCAT)<>'').and. !Empty(M->B5_CODCAT)) .and. ctTemFilho(AllTrim(M->B5_CODCAT)))
		Help('',1,'CODCATINV',,"O campo 'Cat. Produto' deve ser um registro de ๚ltimo nํvel.",1,0,.F.,,,,.T.,{"Preencha o campo 'Cat. Produto' em 'Dados Adicionais do Produto' na aba 'Catแlogo' com um registro vแlido."})
		Return .F.
	EndIf
	
	//Sempre deixar esse bloco de c๓digo por ๚ltimo.
	If(INCLUI .or. lCopia)
		M->B5_DTHRAL:=U_DataHora()
	Else

		aDadosProd:=fConsProd(M->B1_COD)
		
		If(aDadosProd[1]<>M->B1_PESBRU)
				M->B5_DTHRAL:=U_DataHora()
			ElseIf(aDadosProd[2]<>M->B1_POSIPI)
				M->B5_DTHRAL:=U_DataHora()
			ElseIf(aDadosProd[3]<>M->B1_UM)
				M->B5_DTHRAL:=U_DataHora()
			ElseIf(aDadosProd[4]<>M->B1_QE)
				M->B5_DTHRAL:=U_DataHora()
		EndIf
	EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  A010TOK     บAutor  Willian Wamser    บ Data ณ  15/04/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna dados do produto parametro.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConsProd(cProduto)

	Local cQuery:=""
	Local aRetorno:={}

	cQuery+=" SELECT "
	cQuery+=" 	B1_PESBRU, "
    cQuery+="   B1_POSIPI, "
    cQuery+="   B1_UM, "
    cQuery+="   B1_QE "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("SB1")+" "
	cQuery+=" WHERE  "
	cQuery+="  D_E_L_E_T_ <> '*' "
	cQuery+="  AND "
	cQuery+="  B1_FILIAL='"+xFilial("SB1")+"' "
	cQuery+="  AND "
	cQuery+="  B1_COD='"+cProduto+"' "

	If Select("QRYSB1") <> 0
		QRYSB1->(dbCloseArea())
	End

	//cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSB1"

	IF (QRYSB1->(!Eof()))
		AAdd(aRetorno,QRYSB1->B1_PESBRU)
		AAdd(aRetorno,QRYSB1->B1_POSIPI)
		AAdd(aRetorno,QRYSB1->B1_UM)
		AAdd(aRetorno,QRYSB1->B1_QE)
	EndIf

Return aRetorno

/*/{Protheus.doc} ctTemFilho
	(Fun็ใo que vแlida se a categoria repassada no parโmetro ้ pai de outra categoria.)
	@type  Static Function
	@author Willian Wamser
	@since 29/02/2024
	@version 1.0.0
	@param cCategoria, String, C๓digo da categoria a ser validada.
	@return lRetorno, l๓gico, .T. tem categorias filhas, .F. nใo tem categorias filhas.
/*/
Static Function ctTemFilho(cCategoria)
	
	Local lRetorno:=.F.

	dbSelectArea("ACU")
	dbSetOrder(2)
	lRetorno:=Dbseek(xFilial("ACU")+cCategoria)

Return lRetorno
