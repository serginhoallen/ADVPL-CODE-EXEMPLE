#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

User Function FiltroF3(cTitulo,cQuery,nTamCpo,cAlias,cCpoChave,cTitCampo,cMascara,cRetCpo,nColuna,lIncluir,cFonte,aCamPesq)
	/*
	+------------------+------------------------------------------------------------+
	!Modulo            ! Diversos                                                   !
	+------------------+------------------------------------------------------------+
	!Nome              ! FiltroF3                                                   !
	+------------------+------------------------------------------------------------+
	!Descricao         ! Função usada para criar uma Consulta Padrão  com SQL       !
	!			       !                                                            !
	!			       !                                                            !
	+------------------+------------------------------------------------------------+
	!Autor             ! Rodrigo Lacerda P Araujo                                   !
	+------------------+------------------------------------------------------------+
	!Data de Criacao   ! 03/01/2013                                                 !
	+------------------+-----------+------------------------------------------------+
	!Campo             ! Tipo	   ! Obrigatorio                                    !
	+------------------+-----------+------------------------------------------------+
	!cTitulo           ! Caracter  !                                                !
	!cQuery            ! Caracter  ! X                                              !
	!nTamCpo           ! Numerico  !                                                !
	!cAlias            ! Caracter  ! X                                              !
	!cCodigo           ! Caracter  !                                                !
	!cCpoChave         ! Caracter  ! X                                              !
	!cTitCampo         ! Caracter  ! X                                              !
	!cMascara          ! Caracter  !                                                !
	!cRetCpo           ! Caracter  ! X                                              !
	!nColuna           ! Numerico  !                                                !
	+------------------+-----------+------------------------------------------------+
	!Parametros:                                                                    !
	!                                                                               !
	!          																		!
	!cTitulo = Titulo da janela da consulta                                         !
	!cQuery  = A consulta SQL que vem do parametro cQuery não pode retornar um outro!
	!nome para o campo pesquisado, pois a rotina valida o nome do campo real        !
	!          																		!
	!Exemplo Incorreto                                                              !
	!cQuery := "SELECT A1_NOME 'NOME', A1_CGC 'CGC' FROM SA1010 WHERE D_E_L_E_T_='' !
	!          																			   !
	!Exemplo Certo                                                                  !
	!cQuery := "SELECT A1_NOME, A1_CGC FROM SA1010 WHERE D_E_L_E_T_=''              !
	!          																			   !
	!Deve-se manter o nome do campo apenas.                                         !
	!          																			   !
	!nTamCpo   = Tamanho do campo de pesquisar,se não informado assume 30 caracteres!
	!cAlias    = Alias da tabela, ex: SA1                                           !
	!cCodigo   = Conteudo do campo que chama o filtro                               !
	!cCpoChave = Nome do campo que será utilizado para pesquisa, ex: A1_CODIGO      ! 
	!cTitCampo = Titulo do label do campo                                           !
	!cMascara  = Mascara do campo, ex: "@!"                                         !
	!cRetCpo   = Campo que receberá o retorno do filtro                             !
	!nColuna   = Coluna que será retornada na pesquisa, padrão coluna 1             !
	+--------------------------------------------------------------------------------
	*/

	Local nLista :=0  
	Local cCampos 	:= ""
	Local bCampo		:= {}
	Local nCont		:= 0
	Local bTitulos	:= {}
	Local aCampos 	:= {}
	Local cTabela 
	Local cCSSGet		:= "QLineEdit{ border: 1px solid gray;border-radius: 3px;background-color: #ffffff;selection-background-color: #3366cc;selection-color: #ffffff;padding-left:1px;}"
	Local cCSSButton 	:= "QPushButton{background-repeat: none; margin: 2px;background-color: #ffffff;border-style: outset;border-width: 2px;border: 1px solid #C0C0C0;border-radius: 5px;border-color: #C0C0C0;font: bold 12px Arial;padding: 6px;QPushButton:pressed {background-color: #ffffff;border-style: inset;}"
	Local cCSSButF3	:= "QPushButton {background-color: #ffffff;margin: 2px;border-style: outset;border-width: 2px;border: 1px solid #C0C0C0;border-radius: 3px; border-color: #C0C0C0;font: Normal 10px Arial;padding: 3px;} QPushButton:pressed {background-color: #e6e6f9;border-style: inset;}"
	Local aRetorno:={}
	lOCAL nX:=1

	Private cCombo    := space(1)
    Private cTitulo:= ""
	Private cCodigo 	:= ""
	//Private nTamCpo 	:= 30
	Private _nColuna 	:= 1
	Private cTitCampo	:= RetTitle(cCpoChave)
	Private cMascara	:= PesqPict('"'+cAlias+'"',cCpoChave)

	Private _oLista	:= nil
	Private _oDlg 	:= nil
	Private _oCodigo
	Private cConteudo:="" 	
	Private _aDados 	:= {}
	Private _nColuna	:= 0
	
	_nColuna	:= nColuna

	If Empty(cAlias) .OR. Empty(cCpoChave) .OR. Empty(cRetCpo) .OR. Empty(cQuery)
		MsgStop("Os parametro cQuery, cCpoChave, cRetCpo e cAlias são obrigatórios!","Erro")
		Return
	Endif

	cConteudo := Space(nTamCpo)
	//cConteudo := cCodigo

	/*cTabela:= CriaTrab(Nil,.F.)
	DbUseArea(.T.,"TOPCONN", TCGENQRY(,,cQuery),cTabela, .F., .T.)
     
	(cTabela)->(DbGoTop())
	If (cTabela)->(Eof())
		MsgStop("Não há registros para serem exibidos!","Atenção")
		Return .F.
	Endif
   
	Do While (cTabela)->(!Eof())
		//Cria o array conforme a quantidade de campos existentes na consulta SQL
		cCampos	:= ""
		aCampos 	:= {}
		For nX := 1 TO FCount()
			bCampo := {|nX| Field(nX) }
			If ValType((cTabela)->&(EVAL(bCampo,nX)) ) <> "M" .OR. ValType((cTabela)->&(EVAL(bCampo,nX)) ) <> "U"
				if ValType((cTabela)->&(EVAL(bCampo,nX)) )=="C"
					cCampos += "'" + (cTabela)->&(EVAL(bCampo,nX)) + "',"
				ElseIf ValType((cTabela)->&(EVAL(bCampo,nX)) )=="D"
					cCampos +=  DTOC((cTabela)->&(EVAL(bCampo,nX))) + ","
				Else
					cCampos +=  (cTabela)->&(EVAL(bCampo,nX)) + ","
				Endif
					
				aadd(aCampos,{EVAL(bCampo,nX),Alltrim(RetTitle(EVAL(bCampo,nX))),"LEFT",30})
			Endif
		Next
     
     	If !Empty(cCampos) 
     		cCampos 	:= Substr(cCampos,1,len(cCampos)-1)
     		aAdd( _aDados,&("{"+cCampos+"}"))
     	Endif
     	
		(cTabela)->(DbSkip())     
	Enddo
   
	DbCloseArea(cTabela)*/
	aRetorno:=fAtualiza(cQuery)
	_aDados:=aRetorno[1]
	aCampos:=aRetorno[2]
	
	If Len(_aDados) == 0
		MsgInfo("Não há dados para exibir!","Aviso")
		Return .F.
	Endif
   
	nLista := aScan(_aDados, {|x| alltrim(x[1]) == alltrim(cConteudo)})
     
	iif(nLista = 0,nLista := 1,nLista)
     
	Define MsDialog _oDlg Title "Consulta Padrão" + IIF(!Empty(cTitulo)," - " + cTitulo,"") From 0,0 To 380, 722 Of oMainWnd Pixel
	
    oCombo := TComboBox():New(003,005, bSetGet(cCombo), aCamPesq, 70, 10, _oDlg,,,,,,.T.,,,,,,,,,,"Campo",2)

	oConteudo:= TGet():New( 003, 095,{|u| if(PCount()>0,cConteudo:=u,cConteudo)},_oDlg,205, 008,cMascara,{|| /*Processa({|| FiltroF3P(M->cConteudo)},"Aguarde...")*/ },0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,"",cConteudo,,,,,,,"Conteúdo",2 )
	oConteudo:SetCss(cCSSGet)	
	
    oButton1 := TButton():New(003, 324," &Pesquisar ",_oDlg,{|| Processa({|| FiltroF3P(M->cConteudo,cTitulo) },"Aguarde...") },037,012,,,.F.,.T.,.F.,,.F.,,,.F. )
	oButton1:SetCss(cCSSButton)	
	    
	_oLista:= TCBrowse():New(018,05,355,158,,,,_oDlg,,,,,{|| _oLista:Refresh()},,,,,,,.F.,,.T.,,.F.,,,.f.)
	nCont := 1
        //Para ficar dinâmico a criação das colunas, eu uso macro substituição "&"
	For nX := 1 to len(aCampos)
		cColuna := &('_oLista:AddColumn(TCColumn():New("'+aCampos[nX,2]+'", {|| _aDados[_oLista:nAt,'+StrZero(nCont,2)+']},PesqPict("'+cAlias+'","'+aCampos[nX,1]+'"),,,"'+aCampos[nX,3]+'", '+StrZero(aCampos[nX,4],3)+',.F.,.F.,,{|| .F. },,.F., ) )')
		nCont++
	Next

	_oLista:SetArray(_aDados)
	_oLista:bWhen 		 := { || Len(_aDados) > 0 }
	_oLista:bLDblClick  := { || FiltroF3R(_oLista:nAt, _aDados, cRetCpo,cFonte)  }
	_oLista:Refresh()

	oButton2 := TButton():New(177, 005," OK ",_oDlg,{|| Processa({|| FiltroF3R(_oLista:nAt, _aDados, cRetCpo,cFonte) },"Aguarde...") },037,012,,,.F.,.T.,.F.,,.F.,,,.F. )
	oButton2:SetCss(cCSSButton)	
	oButton3 := TButton():New(177, 044," Cancelar "	,_oDlg,{|| _oDlg:End() },037,012,,,.F.,.T.,.F.,,.F.,,,.F. )
	oButton3:SetCss(cCSSButton)	
    If(lIncluir)
        If(cFonte=="VED338" .or. cFonte=="VED443")
            oBotInclui:= TButton():New(177, 083," Incluir"			,_oDlg,{|| Processa({|| fbtnInclui(cRetCpo,cFonte) },"Aguarde...") },037,012,,,.F.,.T.,.F.,,.F.,,,.F. )
            //oBotVisual:= TButton():New(177, 122," Visualizar"			,_oDlg,{|| Processa({|| U_VED338(,,2) },"Aguarde...") },037,012,,,.F.,.T.,.F.,,.F.,,,.F. )
			
        	oBotInclui:SetCss(cCSSButton)	
		EndIf
        
        //oBotVisual:SetCss(cCSSButton)	
    EndIf

	Activate MSDialog _oDlg Centered	
Return(bRet)

Static Function fbtnInclui(cRetCpo,cFonte)
	 
	Local cCodigo:=""
		
	cCodigo:=U_VED338(,0,3)
	
	If(cFonte<>"VED443")
		&(cRetCpo) := cCodigo //Uso desta forma para campos como tGet por exemplo.
    Else
		cIptCodigo:=cCodigo
	EndIf

	bRet := .T.
	_oDlg:End()    

Return

Static Function FiltroF3R(nLinha,aDados,cRetCpo,cFonte)
	cCodigo := aDados[nLinha,_nColuna]
		   
	If(cFonte<>"VED443")
		&(cRetCpo) := cCodigo //Uso desta forma para campos como tGet por exemplo.
    Else
		cIptCodigo:=cCodigo
	EndIf

	bRet := .T.
	_oDlg:End()    
Return 

Static Function FiltroF3P(cConteudo,cTitulo)
	
	Local nPosItem:=0

	If(SubStr(cCombo,1,1)=="1")
		nPosItem:=aScan(_aDados, {|x| alltrim(x[1]) == alltrim(cConteudo)})
		If(nPosItem>0)
			_oLista:GoPosition(nPosItem)
		Else
			Aviso("Pesquisa de "+cTitulo,"Não foi encontrado nenhum registro com o conteúdo pesquisado.",{"Ok"})
		EndIf
	ElseIf(SubStr(cCombo,1,1)=="2")
		
		nPosItem:=U_PsqArray(_aDados,VAL(SubStr(cCombo,1,1)),cConteudo)
		If(nPosItem>0)
			_oLista:GoPosition(nPosItem)
		Else
			Aviso("Pesquisa de "+cTitulo,"Não foi encontrado nenhum registro com o conteúdo pesquisado.",{"Ok"})
		EndIf
	
	EndIf

Return

Static Function fAtualiza(cQuery)

	Local aRetorno:={}
	Local _aDados:={}
	Local aCampos:={}
	Local nX:=1

	cTabela:= CriaTrab(Nil,.F.)
	DbUseArea(.T.,"TOPCONN", TCGENQRY(,,cQuery),cTabela, .F., .T.)
     
	(cTabela)->(DbGoTop())
	If (cTabela)->(Eof())
		MsgStop("Não há registros para serem exibidos!","Atenção")
		Return .F.
	Endif
   
	Do While (cTabela)->(!Eof())
		/*Cria o array conforme a quantidade de campos existentes na consulta SQL*/
		cCampos	:= ""
		aCampos 	:= {}
		For nX := 1 TO FCount()
			bCampo := {|nX| Field(nX) }
			If ValType((cTabela)->&(EVAL(bCampo,nX)) ) <> "M" .OR. ValType((cTabela)->&(EVAL(bCampo,nX)) ) <> "U"
				if ValType((cTabela)->&(EVAL(bCampo,nX)) )=="C"
					cCampos += "'" + (cTabela)->&(EVAL(bCampo,nX)) + "',"
				ElseIf ValType((cTabela)->&(EVAL(bCampo,nX)) )=="D"
					cCampos +=  DTOC((cTabela)->&(EVAL(bCampo,nX))) + ","
				Else
					cCampos +=  (cTabela)->&(EVAL(bCampo,nX)) + ","
				Endif
					
				aadd(aCampos,{EVAL(bCampo,nX),Alltrim(RetTitle(EVAL(bCampo,nX))),"LEFT",30})
			Endif
		Next
     
     	If !Empty(cCampos) 
     		cCampos 	:= Substr(cCampos,1,len(cCampos)-1)
     		aAdd( _aDados,&("{"+cCampos+"}"))
     	Endif
     	
		(cTabela)->(DbSkip())     
	Enddo
   
	DbCloseArea(cTabela)

	aadd(aRetorno,_aDados)
	aadd(aRetorno,aCampos)

Return aRetorno
