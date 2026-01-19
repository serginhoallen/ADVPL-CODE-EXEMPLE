#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_ISF    º Autor ³ Jose Vergani       º Data ³  13/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina automatica que gera os descontos de sorvete nos lan-º±±
±±º          ³ camentos mensais do funcionario.                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para Empresa Diwibom                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ML_ISF()

Local cCadastro := "Importacao - Notas de Sorvete para Funcionários"
Local aSays     := {}
Local aButtons  := {}
Local nOpca     := 0
Local lPerg     := .T.
Private cPerg   := "ML_ISF"

_ValidPerg() //cria as perguntas

AADD(aSays,"Este programa tem como objetivo gerar os lancamentos para desconto refe-   ")
AADD(aSays,"rente as compras de sorvete pelos funcionarios.                            ")

AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca := If((lPerg), 1, 2 ), If(nOpca == 1, FechaBatch(), Nil ) }})
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa( { |lEnd| _CalcFun() } )
Endif

Return

//Funcao Processamento
Static Function _CalcFun()

Local _aArea     := GetArea()
Local _aAreaTmp  := {}
Local _aFunc     := {}
Local cAliasTmp  := ""
Local _sQuery    := ""
Local _nVal      := 0.00
Local _nSeq      := 0.00
Private oGetDados1
	
	//MONTA A TELA PARA APRESENTAR AO USUARIO
	DEFINE MSDIALOG _oDlg TITLE "Notais Fiscais de Funcionarios" FROM 285,364 TO 655,1013 PIXEL
	// Cria Componentes Padroes do Sistema
	@ 168,280 Button "OK" Size 037,012 PIXEL OF _oDlg Action(_oDlg:End())
	// Chamadas das GetDados do Sistema
	fGetDados1(@_aFunc)
	ACTIVATE MSDIALOG _oDlg CENTERED
	
	//CASO O PARAMETRO "ATUALIZA MOVIMENTO" FOR SIM, GRAVA AS INFORMACOES DOS FUNCIONARIOS
	If mv_par07 == 1
	   _aArea := GetArea()
	   
	   //GRAVA NA TABELA SRC OS VALORES
	   For _nX = 1 To Len(_aFunc)
	      DbSelectArea("SRA")
	      DbSetOrder(1)
	      If DbSeek(xFilial("SRA")+_aFunc[_nX, 1])
	         
	         //VERIFICA A SITUACAO DO FUNCIONARIO
	         If !(SRA->RA_SITFOLH $ mv_par03)
	            DbSelectArea("SRA")
	            DbSkip()
	            Loop
	         EndIf
	         
	         //VERIFICA A CATEGORIA DO FUNCIONARIO
	         If !(ALLTRIM(SRA->RA_CATFUNC) $ mv_par04)
	            DbSelectArea("SRA")
	            DbSkip()
	            Loop
	         EndIf
	         
	         //VERIFICA SE O FUNCIONARIO É O SELECIONADO
	         //If SRA->RA_
	         
	         //EndIf
	         
	         _nVal := _aFunc[_nX,3]
	         
	         //GRAVA NA TABELA SRC O VALOR DO DESCONTO
	         If _nVal > 0
	            
	            DbSelectArea("SRC")
		         DbSetOrder(1)
		         DbSeek(xFilial("SRC")+_aFunc[_nX,1],.T.)
		         Do While !(EOF()) .And. SRC->RC_FILIAL == xFilial("SRC") .And. SRA->RA_MAT == _aFunc[_nX,1]
		            _nSeq++
		            DbSelectArea("SRC")
		            DbSkip()
		         EndDo
		         
		         _nSeq++ //INCREMENTA A SEQUENCIA PARA GRAVAR O NOVO REGISTRO
	            
	            If _nSeq >= 0
			         DbSelectArea("SRC")
			         DbSetOrder(3)
			         If !(DbSeek(xFilial("SRC")+"422"+_aFunc[_nX, 1],.T.))
			            RecLock("SRC",.T.)
			            xFilial("SRC")
			            SRC->RC_FILIAL := xFilial("422")
			            SRC->RC_PD     := "422"
			            SRC->RC_MAT    := _aFunc[_nX, 1]
			            SRC->RC_TIPO1  := "V"
			            SRC->RC_VALOR  := _nVal
			            SRC->RC_TIPO2  := "I"
			            SRC->RC_SEQ    := _nSeq
			            MsUnlock("SRC")
			         Else
			            RecLock("SRC",.F.)
			            SRC->RC_VALOR  := _nVal
			            MsUnlock("SRC")
			         EndIf
			      EndIf
			      
		      EndIf
	      EndIf
	   Next _nX
	   
	   RestArea(_aArea)
	EndIf

Return

//FUNCAO QUE CRIA O MSNEWGETDADOS E APRESENTA NA TELA
//CONFORME A SELECAO DOS PARAMETROS DO USUARIO
Static Function fGetDados1(_aFunc)

// Variaveis deste Form
Local nX			:= 0
Local _aArea   := {}

// Vetor responsavel pela montagem da aHeader
Local aCpoGDa       	:= {"RA_MAT","RA_NOME","F2_VALFAT"}
// Vetor com os campos que poderao ser alterados
Local aAlter       	:= {""}
Local nSuperior    	:= 003           // Distancia entre a MsNewGetDados e a extremidade superior do objeto que a contem
Local nEsquerda    	:= 003           // Distancia entre a MsNewGetDados e a extremidade esquerda do objeto que a contem
Local nInferior    	:= 165           // Distancia entre a MsNewGetDados e a extremidade inferior do objeto que a contem
Local nDireita     	:= 318           // Distancia entre a MsNewGetDados e a extremidade direita  do objeto que a contem
// Posicao do elemento do vetor aRotina que a MsNewGetDados usara como referencia
Local nOpc         	:= GD_INSERT+GD_DELETE+GD_UPDATE
Local cLinhaOk     	:= "AllwaysTrue"    // Funcao executada para validar o contexto da linha atual do aCols
Local cTudoOk      	:= "AllwaysTrue"    // Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)
Local cIniCpos     	:= ""               // Nome dos campos do tipo caracter que utilizarao incremento automatico.
                                         // Este parametro deve ser no formato "+<nome do primeiro campo>+<nome do
                                         // segundo campo>+..."
Local nFreeze      	:= 000              // Campos estaticos na GetDados.
Local nMax         	:= 999              // Numero maximo de linhas permitidas. Valor padrao 99
Local cCampoOk     	:= "AllwaysTrue"    // Funcao executada na validacao do campo
Local cSuperApagar 	:= ""               // Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
Local cApagaOk     	:= "AllwaysTrue"    // Funcao executada para validar a exclusao de uma linha do aCols
															
Local oWnd          	:= _oDlg            // Objeto no qual a MsNewGetDados sera criada
Local aHead        	:= {}               // Array a ser tratado internamente na MsNewGetDados como aHeader
Local aAux           := {}
Local aCol         	:= {}               // Array a ser tratado internamente na MsNewGetDados como aCols
                                                                                                                                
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

//SELECAO DOS DADOS
_aArea := GetArea()
cAliasTmp := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT SA1.A1_KIBNMAT RA_MAT, "
_sQuery += "        SA1.A1_NOME RA_NOME, "
_sQuery += "        SUM(SF2.F2_VALFAT) F2_VALFAT "
_sQuery += "   FROM "+RetSqlName("SA1")+" SA1, "
_sQuery += "        "+RetSqlName("SF2")+" SF2 "
_sQuery += "  WHERE SF2.F2_CLIENTE  = SA1.A1_COD "
_sQuery += "    AND SF2.F2_LOJA     = SA1.A1_LOJA"
_sQuery += "    AND SF2.F2_EMISSAO  BETWEEN '"+DTOS(mv_par05)+"' AND '"+DTOS(mv_par06)+"' "
_sQuery += "    AND SA1.A1_KIBNMAT  BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += "    AND SA1.A1_KIBNMAT  <> '' "
_sQuery += "    AND SA1.A1_FILIAL   = '"+xFilial("SA1")+"' "
_sQuery += "    AND SF2.F2_FILIAL   = '"+xFilial("SF2")+"' "
_sQuery += "    AND SA1.D_E_L_E_T_  = '' "
_sQuery += "    AND SF2.D_E_L_E_T_  = '' "
_sQuery += " GROUP BY SA1.A1_KIBNMAT, "
_sQuery += "          SA1.A1_NOME "
_sQuery += " ORDER BY SA1.A1_KIBNMAT "
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp,.F.,.F.)
Do While !(cAliasTmp)->(Eof())
   AADD (aAux, Array (len (aHead) + 1))
   For _nCampo = 1 to len(aHead)
      If (cAliasTmp)->(FieldPos (aHead [_nCampo, 2])) >= 0  // Campo real. Nao testar pelo SX3 por que as vezes estah em branco!
         aAux [Len (aAux), _nCampo] := (cAliasTmp)->(FieldGet (FieldPos (aHead [_nCampo, 2])))
      Else  // Campo virtual
         aAux [Len (aAux), _nCampo] := CriaVar (aHead [_nCampo, 2])
      EndIf
   Next _nCampo
   aAux [len (aAux), len (aAux [1])] = .F.  // Linha nao deletada
   (cAliasTmp)->(DbSkip())
EndDo
(cAliasTmp)->(DbCloseArea())
RestArea(_aArea)

// SE NAO HOUVEREM NOTAS DE SAIDA CARREGA A GETDADOS VAZIA
If len (aAux) == 0
   aAux := {array (len (aHead) + 1)}
   For _nCampo = 1 to len (aHead)
      aAux [1, _nCampo] := CriaVar (aHead [_nCampo, 2])
   Next
   aAux [1, len (aAux [1])] := .F.  // Linha nao deletada
EndIf

aCol   := aClone(aAux)
_aFunc := aClone(aAux)

oGetDados1:= MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOpc,cLinhaOk,cTudoOk,cIniCpos,;
                             aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oWnd,aHead,aCol)
Return

//Cria Perguntas no SX1
Static Function _ValidPerg()
   local _aArea  := GetArea()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID            VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05   F3    PYME GRPSXG  HELP  PICTURE
   AADD(_aRegs,{cPerg, "01", "Matricula De                 ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",              "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SRA", "",   "",    "",   ""})
   AADD(_aRegs,{cPerg, "02", "Matricula Ate                ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",              "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SRA", "",   "",    "",   ""})
   AADD(_aRegs,{cPerg, "03", "Situacoes a Imprimir         ?", "",    "",    "mv_ch3", "C", 05, 0,  0,     "G", "fSituacao" ,    "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "S",  "",    "",   ""})
   AADD(_aRegs,{cPerg, "04", "Categorias a Imprimir        ?", "",    "",    "mv_ch4", "C", 12, 0,  0,     "G", "fCategoria",    "mv_par04", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "S",  "",    "",   ""})
   AADD(_aRegs,{cPerg, "05", "Data de Faturamento De       ?", "",    "",    "mv_ch5", "D", 08, 0,  0,     "G", "",              "mv_par05", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "",   "",    "",   ""})
   AADD(_aRegs,{cPerg, "06", "Data de Faturamento Ate      ?", "",    "",    "mv_ch6", "D", 08, 0,  0,     "G", "",              "mv_par06", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "",   "",    "",   ""})
   AADD(_aRegs,{cPerg, "07", "Atualiza Movimentos          ?", "",    "",    "mv_ch7", "N", 01, 0,  0,     "C", "",              "mv_par07", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "",   "",    "",   ""})

   DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len(_aRegs)
      If !DbSeek(cPerg + _aRegs [_i, 2])
         RecLock ("SX1",.T.)
      Else
         RecLock ("SX1",.F.)
      EndIf
      For _j := 1 to FCount()
         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock()
   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   Do while !EOF() .And. x1_grupo == cPerg
      If ascan(_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      EndIf
      DbSkip()
   EndDo
   
   restarea(_aArea)
Return