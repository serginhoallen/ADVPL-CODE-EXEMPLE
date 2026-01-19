// Programa:  Qry2Trb
// Autor:     Robert Koch
// Data:      21/03/2006
// Cliente:   Generico
// Descricao: Gera arquivo de trabalho a partir de uma query
//
// Historico de alteracoes:
// 05/04/2006 - Robert - Tinha um alias 'chumbado' no programa.
//


// --------------------------------------------------------------------------

/*/{Protheus.doc} Qry2Trb
Gera arquivo de trabalho a partir de uma query
@author Stadtbus
@since  21/03/2006
@version 1.0
@param _sQuery, String, Query
@param _sAlias, String, Alias
@param _aIndices,Array, Indices
@param _aArqTrb, Array, Aqruivo da TRB
/*/user function Qry2Trb (_sQuery, _sAlias, _aIndices, _aArqTrb)
   local   _aCampos   := {}
   local   _nRecCount := 0
   local   _aAreaAnt  := U_ML_SRArea ()
   private _sAliasQ   := ""
   private _aAreaQry  := {}

   _aIndices := iif (_aIndices == NIL, {}, _aIndices)

   // Executa a query para saber quais os campos retornados.
   procregua (10)
   incproc ("Buscando dados...")
   _sAliasQ = GetNextAlias ()
   DbUseArea(.t., 'TOPCONN', TcGenQry (,, _sQuery), _sAliasQ, .f., .t.)
   count to _nRecCount

   // Altera tipo de campos data cfe. dicionario de dados.
   incproc ("Ajustando campos...")
   sx3 -> (dbsetorder (2))
   for _nCampo = 1 to (_sAliasQ) -> (fcount ())
      if sx3 -> (dbseek (padr (alltrim ((_sAliasQ) -> (FieldName (_nCampo))), 10, " "), .F.))
         if sx3 -> x3_tipo $ "ND"  // Numerico ou data
            TCSetField (_sAliasQ, sx3 -> x3_campo, sx3 -> x3_tipo, sx3 -> x3_tamanho, sx3 -> x3_decimal)
         endif
      endif
   next

   //u_showarray ((_sAliasQ) -> (dbstruct ()))

   // Cria arquivo de trabalho com a estrutura da query
   U_ArqTrb ("Cria", _sAlias, (_sAliasQ) -> (dbstruct ()), _aIndices, @_aArqTrb)

   // Passa dados para o arquivo de trabalho
   procregua (_nRecCount)
   incproc ("Alimentando arquivo de trabalho...")
   (_sAliasQ) -> (dbgotop ())
   do while ! (_sAliasQ) -> (eof ())
      incproc ()
      reclock (_sAlias, .T.)
      for _nCampo = 1 to (_sAliasQ) -> (fcount ())
         (_sAlias) -> (fieldput (_nCampo, (_sAliasQ) -> (fieldget (_nCampo))))
      next
      msunlock (_sAlias)
      (_sAliasQ) -> (dbskip ())
   enddo
   (_sAliasQ) -> (dbclosearea ())
   (_sAlias) -> (dbgotop ())

   U_ML_SRArea (_aAreaAnt)
return
