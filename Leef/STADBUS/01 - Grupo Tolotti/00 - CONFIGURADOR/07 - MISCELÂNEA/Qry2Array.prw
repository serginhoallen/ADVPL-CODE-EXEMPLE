// Programa:  Qry2Array
// Autor:     Robert Koch
// Data:      24/10/2006
// Cliente:   Generico
// Descricao: Gera array multidimensional a partir de uma query (util para gerar multiline, por exemplo)
//
// Historico de alteracoes:
//

// --------------------------------------------------------------------------

/*/{Protheus.doc} Qry2Array
 Gera array multidimensional a partir de uma query (util para gerar multiline, por exemplo)
@author Stadtbus
@since  24/10/2006
@version 1.0
@param _sQuery, String, String com query para gerar o array
@return _aArray, array com o resultado da query 
/*/user function Qry2Array (_sQuery)
   local   _aLinha    := {}
   local   _aArray    := {}
   local   _aCampos   := {}
   local   _nRecCount := 0
   local   _aAreaAnt  := U_ML_SRArea ()
   private _sAliasQ   := ""
   private _aAreaQry  := {}

   // Executa a query para saber quais os campos retornados.
//   procregua (10)
//   incproc ("Buscando dados...")
   _sAliasQ = GetNextAlias ()
   DbUseArea(.t., 'TOPCONN', TcGenQry (,, _sQuery), _sAliasQ, .f., .t.)
   count to _nRecCount

   // Altera tipo de campos data cfe. dicionario de dados.
//   incproc ("Ajustando campos...")
   sx3 -> (dbsetorder (2))
   for _nCampo = 1 to (_sAliasQ) -> (fcount ())
      if sx3 -> (dbseek (padr (alltrim ((_sAliasQ) -> (FieldName (_nCampo))), 10, " "), .F.))
         if sx3 -> x3_tipo $ "ND"  // Numerico ou data
            TCSetField (_sAliasQ, sx3 -> x3_campo, sx3 -> x3_tipo, sx3 -> x3_tamanho, sx3 -> x3_decimal)
         endif
      endif
   next

   // Passa dados para a array
//   procregua (_nRecCount)
//   incproc ("Alimentando array...")
   _aArray = {}
   (_sAliasQ) -> (dbgotop ())
   do while ! (_sAliasQ) -> (eof ())
//      incproc ()
      _aLinha = {}
      for _nCampo = 1 to (_sAliasQ) -> (fcount ())
         aadd (_aLinha, (_sAliasQ) -> (fieldget (_nCampo)))
      next
      aadd (_aArray, aclone (_aLinha))
      (_sAliasQ) -> (dbskip ())
   enddo
   (_sAliasQ) -> (dbclosearea ())

   U_ML_SRArea (_aAreaAnt)
return _aArray
