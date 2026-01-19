#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CON_ZH    º Autor ³ Jose Vergani       º Data ³  18/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Consulta dos contratos exclusivos de clientes da concorren-º±±
±±º          ³ cia                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para Divibom                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function Con_ZH(_cCodCli, _cLojCli, _sNomCli)

   Local _aAmb  := U_SalvaAmb()
   Local _aArea := GetArea()
   Local _sLabel := "Cliente: "+_cCodCli+"-"+_sNomCli
   
   // Variaveis Private da Funcao
	Private _oDlg
	
	// Variaveis que definem a Acao do Formulario
	Private VISUAL := .F.
	Private INCLUI := .F.
	Private ALTERA := .F.
	Private DELETA := .F.
	
	// Privates das NewGetDados
	Private oGetDados1

	DEFINE MSDIALOG _oDlg TITLE "Consulta Contratos - Clientes Exclusivos da Concorrencia" FROM 198,239 TO 508,868 PIXEL

	// Cria Componentes Padroes do Sistema
	@ 010,009 Say _sLabel Size 210,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 142,271 Button "OK"     Size 037,012 PIXEL OF _oDlg Action(_oDlg:End())

	// Chamadas das GetDados do Sistema
	fGetDados1()

	ACTIVATE MSDIALOG _oDlg CENTERED

   U_SalvaAmb(_aAmb)
   
   RestArea(_aArea)
Return

//Funcao da Get Dados
Static Function fGetDados1()

// Variaveis deste Form
Local nX			:= 0


// Variaveis da MsNewGetDados()

// Vetor responsavel pela montagem da aHeader
                       
Local aCpoGDa       	:= {"ZZ3_CODCLI",; //Codigo do Cliente
                         "ZZ3_NOMCLI",; //Razao Social do Cliente
                         "ZZ3_TMPCON",; //Tempo de contrato
                         "ZZ3_DTINIC",; //Data inicial do contrato
                         "ZZ3_DATFIM",; //Data final do contrato
                         "ZZ3_VLRBON",; //Valor Bonificado
                         "ZZ3_METLIT",; //Meta em Litros/Contrato
                         "ZZ3_CODCON",; //Codigo do concorrente
                         "ZZ3_CODVEN"}  //Codigo do Vendedor

// Vetor com os campos que poderao ser alterados
Local aAlter       	:= {""}
Local nSuperior    	:= 025
Local nEsquerda    	:= 007
Local nInferior    	:= 137
Local nDireita     	:= 310
// Posicao do elemento do vetor aRotina que a MsNewGetDados usara como referencia  
Local nOpc         	:= GD_INSERT+GD_DELETE+GD_UPDATE                                                                            
Local cLinhaOk     	:= "AllwaysTrue"
Local cTudoOk      	:= "AllwaysTrue"
Local cIniCpos     	:= ""
Local _sQuery        := ""
Local nFreeze      	:= 000
Local nMax         	:= 999
Local cCampoOk     	:= "AllwaysTrue"
Local cSuperApagar 	:= ""
Local cApagaOk     	:= "AllwaysTrue"
Local cTmpAlias      := ""
// Objeto no qual a MsNewGetDados sera criada                                      
Local oWnd          	:= _oDlg                                                                                                  
Local aHead        	:= {}
Local aCol         	:= {}
Local aAux           := {}
Local _aAreaQry      := {}
                                                                                                                                
// Carrega aHead                                                                                                                
DbSelectArea("SX3")                                                                                                             
SX3->(DbSetOrder(2)) // Campo                                                                                                   
For nX := 1 to Len(aCpoGDa)                                                                                                     
	If SX3->(DbSeek(aCpoGDa[nX]))                                                                                                 
		Aadd(aHead,{ AllTrim(X3Titulo()),;                                                                                         
			SX3->X3_CAMPO	,;                                                                                                       
			SX3->X3_PICTURE,;                                                                                                       
			SX3->X3_TAMANHO,;                                                                                                       
			SX3->X3_DECIMAL,;                                                                                                       
			SX3->X3_VALID	,;                                                                                                       
			SX3->X3_USADO	,;                                                                                                       
			SX3->X3_TIPO	,;                                                                                                       
			SX3->X3_F3 		,;                                                                                                       
			SX3->X3_CONTEXT,;                                                                                                       
			SX3->X3_CBOX	,;                                                                                                       
			SX3->X3_RELACAO})
	Endif
Next nX

// Carregue aqui a Montagem da sua aCol
aAux       := {}
_aAreaQry := getArea()
cTmpAlias := GetNextAlias()
_sQuery := " SELECT ZZ3.ZZ3_,"
_sQuery += "        ZZ3.ZZ3_,"
_sQuery += "        ZZ3.ZZ3_,"
_sQuery += "        ZZ3.ZZ3_,"
_sQuery += "        ZZ3.ZZ3_,"
_sQuery += "        ZZ3.ZZ3_,"
_sQuery += "        ZZ3.ZZ3_,"
_sQuery += "        ZZ3.ZZ3_"
_sQuery += "   FROM "+RetSQLName("ZZ3")+" ZZ3 "
_sQuery += "  WHERE ZZ3.D_E_L_E_T_ = '' "
_sQuery += "    AND ZZ3.ZZ3_FILIAL = '"+xFilial("ZZ3")+"'"
_sQuery += "    AND ZZ3.ZZ3_CODCLI = '"+_cCodCli+"'"
_sQuery += "    AND ZZ3.ZZ3_LOJCLI = '"+_cLojCli+"'"
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
TCSetField(cTmpAlias, "ZZ3_DATFIM" ,"D")
TCSetField(cTmpAlias, "ZZ3_DATINI" ,"D")
Do While !(cTmpAlias)->(EOF())
   AADD (aAux, Array(len(aHead)+1))
   For _nCampo = 1 To len(aHead)
      If (cTmpAlias)->(FieldPos (aHead [_nCampo, 2])) > 0  // Campo real. Nao testar pelo SX3 por que as vezes estah em branco!
         aAux [Len(aAux), _nCampo] := (cTmpAlias)->(FieldGet (FieldPos (aHead [_nCampo, 2])))
      Else  // Campo virtual
         aAux [Len(aAux), _nCampo] := CriaVar (aHead [_nCampo, 2])
      EndIf
   Next
   aAux [len (aAux), len (aAux [1])] = .F.  // Linha nao deletada
   (cTmpAlias)->(dbSkip ())
EndDo
(cTmpAlias)->(DbCloseArea())
restArea(_aAreaQry)

// SE NAO HOUVEREM CONTRATOS APRESENTA A TELA VAZIA
If len (aAux) == 0
   aAux := {array (len (aHead) + 1)}
   For _nCampo = 1 to len (aHead)
      aAux [1, _nCampo] := CriaVar (aHead [_nCampo, 2])
   Next
   aAux [1, len (aAux [1])] := .F.  // Linha nao deletada
EndIf

aCol := aClone(aAux)
                                                                                    
oGetDados1:= MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOpc,cLinhaOk,cTudoOk,cIniCpos,;
                             aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oWnd,aHead,aCol)
Return Nil