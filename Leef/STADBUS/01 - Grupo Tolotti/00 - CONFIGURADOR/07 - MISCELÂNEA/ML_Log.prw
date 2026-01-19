// Programa...: ML_LOG
// Autor......: Robert Koch
// Data.......: 16/08/2006
// Descricao..: Gravacao de log de eventos (customizados) do sistema
// 
// Historico de alteracoes:
// 12/04/2007 - Robert - Criados campos ZZL_IDE e ZZL_COMPOR e ZZL_COMPNO
// 11/12/2007 - Robert - Criado campo ZZL_MATRIC.
//

#include "rwmake.ch"

// --------------------------------------------------------------------------

/*/{Protheus.doc} ML_Log
(long_description)  
@author Stadtbus
@since 16/11/2005 
@version 1.0
@param _sTexto, -, -
@param _sNF, -, -
@param _sProduto, -, -
@param _sOP, -, -
@param _sTipo, -, -
@param _sPedVend, -, -
@param _sPedComp, -, -
@param _sIDEEng, -, -
@param _sCompOri, -, -
@param _sCompNov, -, -
@param _sMatric, -, -
/*/user function ML_Log (_sTexto, _sNF, _sProduto, _sOP, _sTipo, _sPedVend, _sPedComp, _sIDEEng, _sCompOri, _sCompNov, _sMatric)
   local _aArea    := U_ML_SRArea ()
   local _sTextoZL := ""

   _sTexto   := iif (_sTexto   == NIL, "", _sTexto)
   _sNF      := iif (_sNF      == NIL, "", _sNF)
   _sProduto := iif (_sProduto == NIL, "", _sProduto)
   _sOP      := iif (_sOP      == NIL, "", _sOP)
   _sTipo    := iif (_sTipo    == NIL, "", _sTipo)
   _sPedVend := iif (_sPedVend == NIL, "", _sPedVend)
   _sPedComp := iif (_sPedVend == NIL, "", _sPedComp)
   _sIDEEng  := iif (_sIDEEng  == NIL, "", _sIDEEng )
   _sCompOri := iif (_sCompOri == NIL, "", _sCompOri)
   _sCompNov := iif (_sCompNov == NIL, "", _sCompNov)
   _sMatric  := iif (_sMatric  == NIL, "", _sMatric )

   if empty (_sTexto)
      _sTexto = Tabela ("77", _sTipo)
   endif

   // Remove quebras de linha do texto, se tiver, para gravar no ZZL. No Memo fica normal.
   _sTextoZL = _sTexto
   _sTextoZL = strtran (_sTextoZL, chr (13), " ")
   _sTextoZL = strtran (_sTextoZL, chr (10), " ")

   reclock ("ZZL", .T.)
   ZZL -> ZZL_filial = xfilial ("ZZL")
   ZZL -> ZZL_data   = date ()
   ZZL -> ZZL_hora   = time ()
   ZZL -> ZZL_usuari = cUserName
   ZZL -> ZZL_estaca = getcomputername ()
   ZZL -> ZZL_nf     = _sNF
   ZZL -> ZZL_rotina = procname (1)
   ZZL -> ZZL_descri = _sTextoZL
   ZZL -> ZZL_produt = _sProduto
   ZZL -> ZZL_op     = _sOP
   ZZL -> ZZL_Tipo   = _sTipo
   ZZL -> ZZL_pedven = _sPedVend
   ZZL -> ZZL_pedCom = _sPedComp
   ZZL -> ZZL_IDE    = _sIDEEng
   ZZL -> ZZL_CompOr = _sCompOri
   ZZL -> ZZL_CompNo = _sCompNov
   ZZL -> ZZL_Matric = _sMatric
   msunlock ("ZZL")

   // Grava campo memo referente a este registro apenas se o texto for grande demais ou tiver quebras de linha.
   if len (alltrim (_sTexto)) > tamsx3 ("ZZL_DESCRI")[1] .or. chr (13) $ _sTexto
      msmm (,,, _sTexto, 1,,, "ZZL", "ZZL_CODMEM")
   endif

   //restarea (_aArea)
   U_ML_SRArea (_aArea)
return



// --------------------------------------------------------------------------
// Consulta do log
user function ml_LogC (_dDataIni, _dDataFim, _sNF, _sProduto, _sOP, _sTipoIni, _sTipoFim, _sPedVenda, _sPedComp)
   local _aAreaAnt := U_ML_SRArea ()
   local _aAmbAnt  := U_SalvaAmb ()
   local _sFiltro  := ""
   local _aArqTrb  := {}  // Necessario para arquivo(s) de trabalho.
   local _sAliasT  := ""
   local _oDlg     := NIL
   local _oBrw     := NIL
   local _aCpos      := {}
   local _aEstrut    := {}
   local _nCampo     := 0
   local _sQuery   := ""
   private aRotina    := {{"BlaBlaBla", "allwaystrue ()", 0, 1}, ;
                          {"BlaBlaBla", "allwaystrue ()", 0, 2}, ;
                          {"BlaBlaBla", "allwaystrue ()", 0, 3}, ;
                          {"BlaBlaBla", "allwaystrue ()", 0, 4}}  // aRotina eh exigido pela MSGetDados!!!
   
   // Como algumas consultas sao mais comuns, trato-as separadamente para melhor performance.
   if ! empty (_sProduto) .or. ! empty (_sOP) .or. ! empty (_sNF)
      aHeader := aclone (U_GeraHead ("ZZL", .F., {}))
      if ! empty (_sProduto)
         aCols := aclone (U_GeraCols ("ZZL", ;  // Alias
                                      2, ;  // Indice
                                      xfilial ("ZZL") + _sProduto, ;  // Seek inicial
                                      "ZZL -> ZZL_filial == '" + xfilial ("ZZL") + "' .and. ZZL -> ZZL_produto == '" + _sProduto + "'", ;  // While
                                      aHeader, ;
                                      .F., ;  // Nao executar gatilhos
                                      .F.))  // Nao quero linha vazia caso nao encontre dados.
      elseif ! empty (_sOP)
         aCols := aclone (U_GeraCols ("ZZL", ;  // Alias
                                      3, ;  // Indice
                                      xfilial ("ZZL") + _sOP, ;  // Seek inicial
                                      "ZZL -> ZZL_filial == '" + xfilial ("ZZL") + "' .and. ZZL -> ZZL_op == '" + _sOP + "'", ;  // While
                                      aHeader, ;
                                      .F., ;  // Nao executar gatilhos
                                      .F.))  // Nao quero linha vazia caso nao encontre dados.
      elseif ! empty (_sNF)
         aCols := aclone (U_GeraCols ("ZZL", ;  // Alias
                                      4, ;  // Indice
                                      xfilial ("ZZL") + _sNF, ;  // Seek inicial
                                      "ZZL -> ZZL_filial == '" + xfilial ("ZZL") + "' .and. ZZL -> ZZL_nf == '" + _sNF + "'", ;  // While
                                      aHeader, ;
                                      .F., ;  // Nao executar gatilhos
                                      .F.))  // Nao quero linha vazia caso nao encontre dados.
      endif
      N := 1
      if len (aCols) == 0
         msgalert ("Nao ha eventos a mostrar.")
      else
         define MSDialog _oDlg from 0,0 to oMainWnd:nClientHeight - 70 , oMainWnd:nClientwidth - 50 of oMainWnd pixel title "Consulta de eventos"
            _oMulti := MSGETDADOS ():New (5, ;                             // Limite superior
	                                      5, ;                             // Limite esquerdo
	                                      _oDlg:nClientHeight / 2 - 40, ;  // Limite inferior
	                                      _oDlg:nClientWidth / 2 - 5, ;    // Limite direito
	                                      4, ;                             // opcao do mbrowse, caso tivesse (alterar)
	                                      "allwaystrue ()", ;              // Linha ok
	                                      "allwaystrue ()", ;              // Tudo ok
	                                      , ;                              // Campos com incremento automatico
	                                      .T., ;                           // Permite deletar linhas
	                                      , ;                              // Vetor de campos que podem ser alterados
	                                      , ;                              // Reservado
	                                      .F., ;                           // Se .T., a primeira coluna nunca pode ficar vazia
	                                      999, ;                           // Maximo de linhas permitido
	                                      "allwaystrue ()", ;              // Executada na validacao de campos, mesmo os que nao estao na MSGetDados
	                                      "AllwaysTrue ()", ;              // Funcao executada quando pressionadas as teclas <Ctrl>+<Delete>.
	                                      , ;                              // Reservado
	                                      "allwaystrue ()", ;              // Funcao executada para validar a exclusao ou reinclusao de uma linha do aCols.
	                                      _oDlg)                           // Objeto no qual a MsGetDados serah criada.
            SButton():New (_oDlg:nClientHeight / 2 - 35, _oDlg:nClientWidth / 2 - 50,  1, {|| _oDlg:End ()},, .T.)
         activate msdialog _oDlg centered
      endif

   else

   // Monta query conforme parametros recebidos
   _sQuery := ""
   _sQuery += " select * "
   _sQuery += " from " + RetSQLName ("ZZL")
   _sQuery += " where D_E_L_E_T_ != '*' and "
   if ! empty (_dDataIni)
      _sQuery += " ZZL_DATA >= '" + dtos (_dDataIni) + "' and "
   endif
   if ! empty (_dDataFim)
      _sQuery += " ZZL_DATA <= '" + dtos (_dDataFim) + "' and "
   endif
   if ! empty (_sNF)
      _sQuery += " ZZL_NF = '" + _sNF + "' and "
   endif
   if ! empty (_sProduto)
      _sQuery += " ZZL_PRODUT = '" + _sProduto + "' and "
   endif
   if ! empty (_sOP)
      _sQuery += " ZZL_OP = '" + alltrim (_sOP) + "' and "
   endif
   if ! empty (_sTipoIni)
      _sQuery += " ZZL_TIPO >= '" + _sTipoIni + "' and "
   endif
   if ! empty (_sTipoFim)
      _sQuery += " ZZL_TIPO <= '" + _sTipoFim + "' and "
   endif
   if ! empty (_sPedVenda)
      _sQuery += " ZZL_PEDVEN = '" + _sPedVenda + "' and "
   endif
   if ! empty (_sPedCompr)
      _sQuery += " ZZL_PEDCOM = '" + _sPedCompr + "' and "
   endif
   _sQuery += " ZZL_FILIAL = '" + xfilial ("ZZL") + "'"

   // Gera arq. de trabalho para facilitar visualizacao
   _sAliasT = GetNextAlias ()
   U_Qry2Trb (_sQuery, _sAliasT, {}, @_aArqTrb)
   (_sAliasT) -> (dbgotop ())
   if (_sAliasT) -> (eof ())
      msgalert ("Nao ha eventos a mostrar.")
   else

      // Monta lista de campos a visualizar
      _aEstrut = (_sAliasT) -> (dbstruct ())
      for _nCampo = 1 to len (_aEstrut)
         aadd (_aCpos, {_aEstrut [_nCampo, 1], RetTitle (_aEstrut [_nCampo, 1])})
      next

      define MSDialog _oDlg from 0,0 to oMainWnd:nClientHeight - 150 , oMainWnd:nClientwidth - 100 of oMainWnd pixel title "Eventos"
         _oBrw := IW_Browse (0, 0, (_oDlg:nClientHeight / 2 - 40), (_oDlg:nClientWidth / 2), _sAliasT, "", "", _aCpos)
         SButton():New (_oDlg:nClientHeight / 2 - 35, _oDlg:nClientWidth / 2 - 50,  1, {|| _oDlg:End ()},, .T.)
      activate msdialog _oDlg centered
   endif

   u_ArqTrb ("FechaTodos",,,, @_aArqTrb)
   U_ML_SRArea (_aAreaAnt)

   endif

   U_SalvaAmb (_aAmbAnt)
   U_ML_SRArea (_aAreaAnt)
return
