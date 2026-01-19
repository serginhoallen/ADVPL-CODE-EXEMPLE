//{IX} ================================================================================
//{IX} 000009 = User Function GeraHead ( xAlias, lNew, aCposNao, aCposSim, lOrdem )
//{IX} 000063 = user function GeraCols (_sAlias, _nOrdem, _sSeekIni, _sWhile, aHeader, _lGatilh, _lVazia, _lLock, _sCond)
//{IX} 000131 = user function ObrCols (_nLinha, _sMsg)
//{IX} 000158 = user function LinVazia (aHeader)
//{IX} 000192 = user function GrvACols (_sAlias, _nLinha, _aCpos)
//{IX} ================================================================================
#Include "Totvs.ch"
User Function GeraHead ( xAlias, lNew, aCposNao, aCposSim, lOrdem )
   Local aArea := GetArea()
   Local aHeader := {}
   Local nI := 0
   Default lNew := .F.
   Default aCposNao := {}
   Default aCposSim := {}
   Default lOrdem := .F.
   For nI := 1 To Len ( aCposNao )
      aCposNao[nI] := Upper( Padr( aCposNao[nI], 10, "" ) )
   Next nI
   For nI := 1 To Len ( aCposSim )
      aCposSim[nI] := Upper( Padr( aCposSim[nI], 10, "" ) )
   Next nI
   If lOrdem
      If Len( aCposSim ) > 0
         aHeader := Array( Len( aCposSim ) )
      Else
         lOrdem := .F.
      Endif
   Endif
   SX3->( dbSetOrder( 1 ) )
   SX3->( MsSeek( xAlias ) )
   While !SX3->( EoF() ) .AND. SX3->X3_ARQUIVO == xAlias
      If aScan( aCposNao, SX3->X3_CAMPO ) == 0
         If aScan( aCposSim, SX3->X3_CAMPO ) > 0 .OR. ( Len( aCposSim ) == 0 .AND. X3USO( SX3->X3_USADO ) .AND. cNivel >= SX3->X3_NIVEL )
            If lNew
               If lOrdem
                  aHeader[aScan( aCposSim, SX3->X3_CAMPO )] := { TRIM( SX3->X3_TITULO ) /*1*/, SX3->X3_CAMPO /*2*/, SX3->X3_PICTURE /*3*/,;
                  SX3->X3_TAMANHO /*4*/, SX3->X3_DECIMAL /*5*/, SX3->X3_VALID /*6*/, SX3->X3_USADO /*7*/, SX3->X3_TIPO /*8*/,;
                  SX3->X3_F3 /*9*/, SX3->X3_CONTEXT /*10*/, SX3->X3_CBOX /*11*/, SX3->X3_RELACAO /*12*/, SX3->X3_WHEN /*13*/,;
                  SX3->X3_VISUAL /*14*/, SX3->X3_VLDUSER /*15*/, SX3->X3_PICTVAR/*16*/, SX3->X3_OBRIGAT /*17*/ }
               Else
                  AADD( aHeader, { TRIM( SX3->X3_TITULO ) /*1*/, SX3->X3_CAMPO /*2*/, SX3->X3_PICTURE /*3*/, SX3->X3_TAMANHO /*4*/, SX3->X3_DECIMAL /*5*/,;
                  SX3->X3_VALID /*6*/, SX3->X3_USADO /*7*/, SX3->X3_TIPO /*8*/, SX3->X3_F3 /*9*/, SX3->X3_CONTEXT /*10*/, SX3->X3_CBOX /*11*/,;
                  SX3->X3_RELACAO /*12*/, SX3->X3_WHEN /*13*/, SX3->X3_VISUAL /*14*/, SX3->X3_VLDUSER /*15*/, SX3->X3_PICTVAR/*16*/, SX3->X3_OBRIGAT /*17*/} )
               Endif
            Else
               If lOrdem
                  aHeader[aScan( aCposSim, SX3->X3_CAMPO )] := { TRIM( SX3->X3_TITULO ), SX3->X3_CAMPO, SX3->X3_PICTURE, SX3->X3_TAMANHO,;
                  SX3->X3_DECIMAL, "", SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT }
               Else
                  AADD( aHeader, { TRIM( SX3->X3_TITULO ), SX3->X3_CAMPO, SX3->X3_PICTURE, SX3->X3_TAMANHO,;
                  SX3->X3_DECIMAL, "", SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT } )
               Endif
            Endif
         Endif
      Endif
      SX3->( dbSkip() )
   End
   RestArea( aArea )
Return aHeader
// --------------------------------------------------------------------------
// Gera aCols do arquivo especificado.
user function GeraCols (_sAlias, _nOrdem, _sSeekIni, _sWhile, aHeader, _lGatilh, _lVazia, _lLock, _sCond)
   local _nCampo := 0
   local aCols   := {}
   local _nLinha
   local _nCol
   local _aAreaAnt := GetArea()  // Salva todas as areas de trabalho
   _lGatilh := iif (_lGatilh == NIL, .F., _lGatilh)
   _lVazia  := iif (_lVazia  == NIL, .T., _lVazia)
   _lLock   := iif (_lLock   == NIL, .F., _lLock)
   _sCond   := iif (_sCond   == NIL, ".T.", _sCond)
   // Tento ler os registros do arquivo.
   (_sAlias) -> (dbsetorder (_nOrdem))
   (_sAlias) -> (dbgotop ())
   (_sAlias) -> (dbSeek (_sSeekIni, .t.))
   do while ! (_sAlias) -> (eof ()) .and. &_sWhile
      if _lLock .and. ! SoftLock (_sAlias)
         exit
      endif
      // Testa a condição do registro
      if !(&_sCond)
         (_sAlias) -> (dbSkip ())
         loop
      endif
      AADD (aCols, Array (len (aHeader) + 1))
      For _nCampo = 1 to len (aHeader)
         if (_sAlias) -> (FieldPos (aHeader [_nCampo, 2])) > 0  // Campo real. Nao testar pelo SX3 por que as vezes estah em branco!
            aCols [Len (aCols), _nCampo] := (_sAlias) -> (FieldGet (FieldPos (aHeader [_nCampo, 2])))
         else  // Campo virtual
            aCols [Len (aCols), _nCampo] := CriaVar (aHeader [_nCampo, 2],.T.)
         endif
      Next
      aCols [len (aCols), len (aCols [1])] = .F.  // Linha nao deletada
      (_sAlias) -> (dbSkip ())
   End
   // Se aCols estiver vazio, tenho que inicializar com uma linha em branco
   if len (aCols) == 0 .and. _lVazia
      aCols := {array (len (aHeader) + 1)}
      sx3 -> (DbSetOrder (2))
      For _nCampo = 1 to len (aHeader)
         IF sx3->(MsSeek((aHeader[_nCampo, 2])))
            aCols [1, _nCampo] := CriaVar (aHeader [_nCampo, 2],.F.)
         elseif aHeader[_nCampo, 8] == "N"
            aCols [1, _nCampo] := 0
         elseif aHeader[_nCampo, 8] == "C"
            aCols [1, _nCampo] := ""
         elseif aHeader[_nCampo, 8] == "L"
            aCols [1, _nCampo] := .F.
         elseif aHeader[_nCampo, 8] == "D"
            aCols [1, _nCampo] := CtoD("")
         elseif aHeader[_nCampo, 8] == "M"
            aCols [1, _nCampo] := ""
         endif
      Next
      aCols [1, len (aCols [1])] := .F.  // Linha nao deletada
   endif
   // Percorre todas as linhas de aCols executando gatilhos
   if _lGatilh
      for _nLinha = 1 to len (aCols)
         private N := _nLinha  // Algum gatilho pode estar usando N.
         // Percorre todos os campos da linha atual
         for _nCol = 1 to len (aHeader)
            // Se tem gatilho no campo atual, executa-o.
            RunTrigger (2, _nLinha, , , aHeader [_nCol, 2])
         next
      next
   endif
   RestArea (_aAreaAnt)
return aCols
// --------------------------------------------------------------------------
// Verifica se ha campos obrigatorios nao preenchidos no aCols
user function ObrCols (_nLinha, _sMsg)
   local _nCampo := 0
   local _aAreaAnt := {}
   local _aAreaSX3 := {}
   local _lRet := .T.
   _nLinha := iif (_nLinha == NIL, N, _nLinha)
   if ! GDDeleted (_nLinha)
      _aAreaAnt := getarea ()
      _aAreaSX3 := sx3 -> (getarea ())
      sx3 -> (dbsetorder (2))  // Por nome de campo
      for _nCampo = 1 to len (aHeader)
         if empty (aCols [_nLinha, _nCampo])
            if sx3 -> (dbseek (aHeader [_nCampo, 2], .F.))
               if (x3uso(SX3->X3_USADO) .and. ((SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x") .or. VerByte(SX3->x3_reserv,7)))
                  msgalert (iif (_sMsg == NIL, "", _sMsg + chr (13) + chr (10)) + "Campo " + alltrim (aHeader [_nCampo, 1]) + " deve ser informado", aHeader [_nCampo, 2])
                  _lRet = .F.
                  exit
               endif
            endif
         endif
      next
      sx3 -> (restarea (_aAreaSX3))
      restarea (_aAreaAnt)
   endif
return _lRet
// --------------------------------------------------------------------------
// Gera linha vazia para aCols.
user function LinVazia (aHeader)
   local _nCampo   := 0
   local _aLinha   := {}
   local _xCampo   := NIL
   local _sTipo    := ""
   local _aAreaAnt := GetArea()  // Salva todas as areas de trabalho
   sx3 -> (dbsetorder (2))
   for _nCampo = 1 to len (aHeader)
      if sx3 -> (dbseek (aHeader [_nCampo, 2], .F.))  // Campo do dic. de dados
         _xCampo = CriaVar (aHeader [_nCampo, 2],.F.)
      else  // Campo generico
         _sTipo = aHeader [_nCampo, 8]
         do case
            case _sTipo $ "C/M"
               _xCampo = space (aHeader [_nCampo, 4])
            case _sTipo == "N"
               _xCampo = 0
            case _sTipo == "D"
               _xCampo = ctod ("")
            case _sTipo == "L"
               _xCampo = .F.
         endcase
      endif
      aadd (_aLinha, _xCampo)
   next
   aadd (_aLinha, .F.)  // Linha nao deletada
   RestArea (_aAreaAnt)
return _aLinha
// --------------------------------------------------------------------------
// Grava em arquivo os campos do aCols.
// Parametros: - Alias do arquivo onde gravar
//             - Numero da linha do aCols a ser gravada
//             - se .T. cria novo registro no arquivo; se .F. regrava registro posicionado
//             - Array com campos adicionais a gravar (que nao estao no aCols), no formato {<nome_do_campo>, <conteudo>}
user function GrvACols (_sAlias, _nLinha, _aCpos)
   local _nCampo  := 0
   local _sCampo  := ""
   local _nposCpo := 0
   for _nCampo = 1 to len (aHeader)
      _sCampo = aHeader [_nCampo, 2]
      _nPosCpo = (_sAlias) -> (fieldpos (_sCampo))
      if _nPosCpo > 0
         (_sAlias) -> (fieldput (_nPosCpo, aCols [_nLinha, _nCampo]))
      endif
   next
   // Grava campos que nao esta no aCols
   for _nCampo = 1 to len (_aCpos)
      (_sAlias) -> &(_aCpos [_nCampo, 1]) = _aCpos [_nCampo, 2]
   next
return
