
#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ?FB215FAT ?Autor ?Mauricio Cemin Dani         ?Data ?09/07/18  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ?TRS                                   ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ?Ponto de entrada no final da inclusão/alteração ou exclusão       ³±?
//±±?         ?      de uma reserva.                                             ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?Especifico para cliente Medilar                                   ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ? Data  ?Manutencao Efetuada                                      ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±?         ? /  /  ?                                                         ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
// MACHADO 05/05/21
User Function M430TOK
   Local aArea := GetArea()
   Local lRet  := .T.
   Local oModelActive := FWModelActive()         //Seleciona o Modelo Ativo
   Local oGrid        := oModelActive:GetModel("SC0GRID")
   Local _nCount      := oGrid:Length() //Corresponde ao tamanho de linhas do Grid
   Local _cNum        := oModelActive:GetValue('MASTER', 'C0_NUM' ) //Captura o valor do campo C0_NUM da linha
   Local _cSolicit    := oModelActive:GetValue("MASTER", "C0_SOLICIT")   
   Local _cProd
   Local _cLocal
   Local _nQtFim
   Local _nQtIni
   Local filSA3:=xFilial("SA3")
   Local _nAt   :=0
	Local _nX   :=0
   //-------------------------------
   // Leef - Machado - 25/03/20 - Chamado 047569
   // solicitado por Eduardo
   // apenas o proprietario pode alterar
   // apenas administradores do CCN podem alterr validade.
   //------------------------------  
   Local CodUsu    :=retcodusr()
   Local NomUsr    :=PswChave(CodUsu)
   local ehadmin   :=.f.
   local adminccn  :=.f.
   local a3nreduz  :=""
   local tamc0soli :=0
	Local _cPara:=" "
	Local aX3Trig:={'C0_PRODUTO','C0_LOCAL','C0_QUANT'}
	Local  _cCc:=" "
	Local cValor 
	Local _cBCC:=" "
	Local _cTitulo:=" "
	Local _aAnexo:={}
	Local _cMsg:=" "
	Local  _lAudit :=.F.
   local aSaveLines:=fwsaverows(oModelActive)
   dbselectarea("SC0")
   tamc0soli:=len(sc0->c0_solicit)
   // verifica se é administrador do CCN
   dbselectarea("Z04")
   dbgotop()
   do while !eof()
      if CodUsu==z04->z04_codprt
         adminccn:=.t.
         exit
      endif
      dbskip()
   enddo
   // ---------------------------
   // chamado 47659 - 06/04/2020 - machado
   // fernando/eduardo orienta não limitar alteração da validade aos acmins do CCN.
   // utilizarão os perfil do usuário e o FB215FAT.
   ehadmin:=.t.  // fixo em .t., se um dia quiserem voltar é só excluir esta linha.
   // --------------------------- 
   // verifica se eh vendedor e obtem o nome de vendedor
   dbselectarea("SA3")
   DBSETORDER(7) // a3_filial+a3_codusr
   dbseek(filSA3+CodUsu)
   if !found() .and. !ehadmin
      alert("Acesso apenas para Vendedores ou Administradores do CCN !","Atenção")
      FWRestRows( aSaveLines )     
      RestArea(aArea)
      return .f.
   endif
   a3nreduz:=padr(sa3->a3_NREDUZ,tamc0soli)
   //nome de usuario protheus
   nomusr  :=padr(nomusr, tamc0soli)
   c0tipo  :=oModelActive:GetModel():GetValue("MASTER","C0_TIPO") 
   c0DocRes:=oModelActive:GetModel():GetValue("MASTER","C0_DOCRES") 
   c0obs   :=oGrid:GetValue("C0_OBS"    ,1)  // pega aprimeira como modelo
   if c0tipo=="CL" 
      if empty(c0obs)
         alert("Informe Pelo menos a primeira observação.")
         FWRestRows( aSaveLines )     
         RestArea(aArea)
         return .f.
      endif
      if empty(posicione("SA1",1,xFilial("SA1")+left(c0docres,6),"A1_NOME"))
         alert("Informe um CLIENTE VALIDO .")
         FWRestRows( aSaveLines )     
         RestArea(aArea)
         return .f.
      endif
   else
      if !adminccn
         alert("Equipe de Vendas So pode Incluir Reservas Para CLIENTES.")
         FWRestRows( aSaveLines )     
         RestArea(aArea)
         return .f.
      endif
   endif


	if altera
	FOR _nAt := 1 TO oGrid:Length()
		oGrid:GoLine(_nAt)
		IF !oGrid:IsDeleted() // Linha não deletada
			For _nX:=1 to Len(aX3Trig)
				cValor := oGrid:GetValue(aX3Trig[_nX]) // Pegar um valor do GRID
				oGrid:SetValue(aX3Trig[_nX], cValor) // Grava um valor no GRID
					/*If ExistTrigger(aX3Trig) // verifica se existe trigger para este campo
					RunTrigger(2,_nAt,nil,,aX3Trig[_nX])
					Endif*/
			next _nX
		ENDIF
	NEXT _nAt
      For _nAt := 1 to _nCount
         _cProd   := oGrid:GetValue("C0_PRODUTO",_nAt)
         _cLocal  := oGrid:GetValue("C0_LOCAL"  ,_nAt)
         _dVigen  := oGrid:GetValue("C0_VALIDA" ,_nAt)
         _cObs    := oGrid:GetValue("C0_OBS"    ,_nAt)
         SC0->(DbSetOrder(1))
         If SC0->(MsSeek(xFilial("SC0")+_cNum+_cProd+_cLocal))
            if _cSolicit==nomusr .or. _cSolicit==a3nreduz .or. ehadmin
               if _dVigen<>sc0->c0_valida .and. !ehadmin
                  alert("Apenas Admin do CCN pode alterar validade !")
                  lRet:=.f.
						return .f.
						//exit 07/04/2022
               endif
            else
               alert("Apenas o Proprietario da reserva ou Admin do CCN podem alterar.")
               lRet:=.f.
					return .f.
					//exit 07/04/2022
            endif
         endif
		next _nAt
      if !lRet
         alert("Alteração nao permitida")
         FWRestRows( aSaveLines )     
         RestArea(aArea)
         Return .f.
      endif
      FWRestRows( aSaveLines )
   endif
   //---------------------------------
   pC0Obs:= ascan(oGrid:aHeader,{|x| x[2]=="C0_OBS"})
	If UPPER(AllTrim(_cSolicit)) $ 'CMACHADO|PAZAMBUJA'
		_cCc:=UsrRetMail("cmachado@medlive.com.br;pazambuja@medlive.com.br")
	EndIf
	_cPara:=UsrRetMail(__cUserID)
	_cBCC:="ti@medlive.com.br"
	_cTitulo:="LOG  DE RESERVA " + _cNum

	_cMsg:="<html><body>"
	_cMsg+="<table><tr><td>"
	_cMsg+="#################################################################################### </br></br>"
	_cMsg+="</tr></td>"
	_cMsg+="<tr><td>"
	_cMsg+="#                                ATEREÇÃO DE RESERVA                               # </br></br>"
	_cMsg+="</tr></td>"
	_cMsg+="<tr><td>"
	_cMsg+="#################################################################################### </br></br> "
	_cMsg+="</tr></td>"
	_cMsg+="<tr><td>"
	_cMsg+="RESERVA Nº " + _cNum
	_cMsg+="</tr></td>"
   For _nAt := 1 to _nCount
		_cMsg+="<tr><td>"
		_cMsg+="------------------------------------------------------------------------------------- </br></br>"
		_cMsg+="</tr></td>"
      oGrid:GoLine(_nAt)
      _cProd  :=  oGrid:GetValue("C0_PRODUTO")
      _cLocal  := oGrid:GetValue("C0_LOCAL"  )
      _dVigen  := oGrid:GetValue("C0_VALIDA" )
      _cObs    := oGrid:GetValue("C0_OBS"    )
      if empty(_cObs)
         oGrid:aCols[_nAt][pC0Obs]:=c0obs
      ENDIF
      If Inclui .OR. Altera
         _nQtFim  := oGrid:GetValue("C0_QUANT")
      Else
         _nQtFim  := 0
      EndIf
      _nQtIni  := 0
      SC0->(DbSetOrder(1))
      If SC0->(MsSeek(xFilial("SC0")+_cNum+_cProd+_cLocal))
         _nQtIni :=  SC0->C0_QUANT
      EndIf
		DbSelectArea("SB2")
		SB2->(DbSetOrder(1))
		If SB2->(MsSeek(xFilial("SB2")+_cProd+_cLocal))
			_cMsg+="<tr><td>"
			_cMsg+="PRODUTO : "  + _cProd
			_cMsg+="</tr></td>"
			_cMsg+="<tr><td>"
			_cMsg+="LOCAL : "  + _cLocal
			_cMsg+="</tr></td>"
			_cMsg+="<tr><td>"
			_cMsg+="SALDO DISPONIVEL: "  + cValtoChar(SaldoSB2())
			_cMsg+="</tr></td>"
			_cMsg+="<tr><td>"
			_cMsg+="QUANTIDADE ATUAL ESTOQUE: "  + cValtoChar(SB2->B2_QATU)
			_cMsg+="</tr></td>"
			_cMsg+="<tr><td>"
			_cMsg+="RESERVA ATUAL: "  + cValtoChar(SB2->B2_RESERVA)
			_cMsg+="</tr></td>"
			_cMsg+="<tr><td>"
			_cMsg+="BLOQUEIO DE LOTES: "  + cValtoChar(SB2->B2_QEMP)
			_cMsg+="</tr></td>"
			If SB2->B2_RESERVA>SB2->B2_QATU
				_cCc:=UsrRetMail("cmachado@medlive.com.br;pazambuja@medlive.com.br")
			EndIf

			IF oGrid:IsDeleted()
// Item deletado
			Else
			If  (_nQtFim)  > (SaldoSB2()+_nQtIni).OR.SaldoSB2()<0 // Passando .T., irá trazer a quantidade Disponível e não Saldo Atual.
				Help(NIL, NIL, "M430TOK", NIL, "Item  sem saldo ", 1, 0, NIL, NIL, NIL, NIL, NIL, {"O Produto " + _cProd +" não tem saldo para atender a solictação, saldo atual R$ " + CvaltoChar(SaldoSB2()+_nQtIni) })
				return .f.
			EndIf
		EndIf
		EndIf
      If lRet
         ZA5->(dbSetOrder(1))
         Reclock("ZA5",.T.)
         ZA5->ZA5_FILIAL := xFilial("ZA5")
         ZA5->ZA5_NUM    := _cNum
         ZA5->ZA5_PRODUT := _cProd
         ZA5->ZA5_LOCAL  := _cLocal
         ZA5->ZA5_DATA   := Date()
         ZA5->ZA5_HORA   := Time()
         If Altera

				_cMsg+="<tr><td>"
				_cMsg+="OPERAÇÃO: ALTERAÇÃO"
				_cMsg+="</tr></td>"
            ZA5->ZA5_TIPO := 'A'
         ElseIf Inclui

				_cMsg+="<tr><td>"
				_cMsg+="OPERAÇÃO:  INCLUSÃO"
				_cMsg+="</tr></td>"
            ZA5->ZA5_TIPO := 'I'
         Else

				_cMsg+="<tr><td>"
            ZA5->ZA5_TIPO := 'E'
				_cMsg+="OPERAÇÃO:  EXCLUSÃO"
				_cMsg+="</tr></td>"
         EndIf

			_cMsg+="<tr><td>"
			_cMsg+="SALDO RESERVA ATUAL: "  + cValtoChar(_nQtIni)
			_cMsg+="</tr></td>"
			_cMsg+="<tr><td>"
			_cMsg+="SALDO RESERVA NOVO VALOR: "  + cValtoChar(_nQtFim)
			_cMsg+="</tr></td>"

         ZA5->ZA5_USER   := cUserName
         ZA5->ZA5_VIGENC := _dVigen
         ZA5->ZA5_QTDINI := _nQtIni
         ZA5->ZA5_QTDFIM := _nQtFim
         //ZA5->ZA5_AMBIEN := GetEnvServer()
         MsUnlock()
      EndIf      
		_cMsg+="<tr><td>"
		_cMsg+="-------------------------------------------------------------------------------------"
		_cMsg+="</tr></td>"
   Next _nAt
	_cMsg+='</table>'
	_cMsg+='</body>'
	_cMsg+='</html>'
	U_FBEMAIL(_cPara, _cCc, _cBCC, _cTitulo, _aAnexo, _cMsg, _lAudit)
   RestArea(aArea)
Return lRet
//******************************************************
user function EhMulti // valida se ?multiplo da embalagem
   local lRet:=.t.
   // leef - Machado - 08/05/19
   // chamado 38492
   // valid no campo SC0->C0_QUANT
   // -------------------------
   If FWIsInCallStack( "U_T5A" )
      Return .T.             // J[A FOI VALIDADO PELO T11
   Endif
   If M->C0_QUANT % SB1->B1_QE <> 0
      qtsug:=int(M->C0_QUANT/SB1->B1_QE)+1
      qtsug:=qtsug*SB1->B1_QE
      MsgStop( "Quantidade digitada não ?multiplo de B1_QE = " + cValToChar( SB1->B1_QE ) + "!" + CRLF + "Quantidades sugeridas " + alltrim(str(qtsug)), "Atenção!!![M430TOK]" )
      lRet:= .F.
   endif
return lRet
//******************************************************
