// Programa...: ArqTrb
// Autor......: Robert Koch
// Data.......: 19/09/2002
// Cliente....: Generico
// Descricao..: Cria ou deleta arquivos de trabalho e seus indices.
// Parametros: operacao -> "CRIA" = cria novo arquivo de trabalho c/ o alias especificado
//                         "FECHA" = fecha o arq. trab. com o alias especificado
//                         "FECHATODOS" = fecha todos os arq. trab. criados por esta rotina.
//                         "DEIXAABERTO" = Elimina este arq. de trabalho da lista interna sem fecha-lo.
//             alias    -> Alias pelo qual o arq. trabalho vai ser acessado
//             campos   -> Array com estrutura de campos no modelo dbstruct()
//             indices  -> Array de strings com as expressoes para indices. Se nao informada,
//                         nao sera criado nenhum indice.
//             arqlist  -> Array local do programa chamador onde serao guardados os nomes fisicos dos
//                         de arquivos de dados e indices criados. Deve ser passada pelo programa
//                         chamador por referencia (com @ no inicio).
// 
// Historico de alteracoes:
// 02/04/2003 - Robert - Possibilita a criacao de mais de um indice
// 28/05/2003 - Robert - Aceita a chamada sem o vetor de indices
// 17/09/2003 - Robert - Criado parametro 'DeixaAberto'
// 25/02/2004 - Robert - Passado de static para user function
// 05/04/2004 - Robert - Criado parametro para passar por referencia a array de arquivos
// 30/05/2006 - Robert - Ao fechar um arq. de trabalho, deixava sem alias. Passa a retornar a area
//                       de trabalho existente antes da criacao de cada arquivo de trabalho.
// 

#include "rwmake.ch"

// --------------------------------------------------------------------------
user function ArqTrb (_sOperacao, _sAlias, _aCampos, _aIndices, _aArqList)
   local _nArq     := 0   // Contador de arquivos
   local _sArqInd  := ""  // Nome do arquivo de indice a ser criado
   local _sArqDBF  := ""  // Nome do arquivo DBF a ser criado
   local _nIndice  := 0   // Contador de indices
   local _aArqInd  := {}  // Arquivos de indices criados para o arquivo atual
   local _aAreaAnt := {}  // Area de trabalho existente antes de criar um arquivo de trabalho.

   if _aIndices == NIL
      _aIndices := {}
   endif
   if valtype (_aArqList) != "A"
      //msgalert (procname () + ": Variavel para lista de arquivos nao informada ou nao eh do tipo ARRAY. Verifique programa chamador: " + procname (1))
      return
   endif

   do case
   case upper (_sOperacao) == "CRIA"
      if ascan (_aArqList, {|_aVal| _aVal [1] == _sAlias}) > 0
         msgbox (procname () + ": Alias " + _sAlias + " ja existe. Verifique programa chamador: " + procname (1))
         return .F.
      endif
      _aAreaAnt = getarea ()
      _sArqDBF = criatrab (_aCampos, .T.)
      //dbusearea (.T.,, _sArqDBF, _sAlias, .F., .F.)
      dbusearea (.T.,, _sArqDBF, _sAlias, .F., .F.)
      
      // Cria um arquivo para cada indice
      for _nIndice = 1 to len (_aIndices)
         _sArqInd = criatrab ("", .F.)
         index on &(_aIndices [_nIndice]) to (_sArqInd)
         aadd (_aArqInd, _sArqInd)
      next

      // Fecha o ultimo indice criado e reabre todos
      set index to
      for _nIndice = 1 to len (_aArqInd)
         dbsetindex (_aArqInd [_nIndice])  // Abre indices
      next

      // Guarda o arq. criado e seus indices na lista geral de arq. criados.
      aadd (_aArqList, {_sAlias, _sArqDBF, aclone (_aArqInd), aclone (_aAreaAnt)})


   // Fecha o alias informado juntamente com seus indices e restaura area existente
   // no momento da criacao do arquivo.
   case upper (_sOperacao) == "FECHA"
      _nArq = ascan (_aArqList, {|_aVal| _aVal [1] == _sAlias})
      if _nArq != 0
         (_sAlias) -> (dbclosearea ())
         ferase (_aArqList [_nArq, 2] + ".dbf")
         for _nIndice = 1 to len (_aArqList [_nArq, 3])
            ferase (_aArqList [_nArq, 3, _nIndice] + OrdBagExt ())
         next
         _aAreaAnt = aclone (_aArqList [_nArq, 4])
         if select (_aAreaAnt [1]) != 0  // Arquivo pode nao estar mais aberto.
            restarea (_aAreaAnt)
         endif
         afill (_aArqList [_nArq], "")
      endif


   // Fecha todos os arq. criados e seus indices
   case upper (_sOperacao) == "FECHATODOS"
      for _nArq = len (_aArqList) to 1 step -1
         if ! empty (_aArqList [_nArq, 1])
            // Chama a propria funcao para fechar cada arquivo
            U_ArqTrb ("Fecha", _aArqList [_nArq, 1], {}, {}, @_aArqList)
         endif
      next
      _aArqList = {}


   // 'Esquece' este arquivo de trabalho. Elimina-o da lista, deixando-o aberto.
   // Isto eh util para casos em que a rotina chamadora vai terminar e deixar o
   // arquivo aberto para outra rotina, por exemplo.
   case upper (_sOperacao) == "DEIXAABERTO"
      _nArq = ascan (_aArqList, {|_aVal| _aVal [1] == _sAlias})
      if _nArq != 0
         afill (_aArqList [_nArq], "")
      endif


   endcase
return .T.


//*******************************************************
user function DtToSd(pdt)
   // ------------------------------------------------
   // Paulo Machado - 13/12/18
   // converte um string datetime em system time windows.
   // parametro : pdt ("dd/mm/yyyy hh:mm:ss")
   // retorno   : float
   // ------------------------------------------------
   local dini :=ctod("30/12/1899")
   local ddata:=ctod(substr(pdt,1,10))
   local ndias:=ddata-dini
   Local fator:=0.000011574074074
   local hor  :=val(substr(pdt,12,2))*(fator*3600)
   local min  :=val(substr(pdt,15,2))*(fator*  60)
   local seg  :=val(substr(pdt,18,2))*(fator)
return round(ndias+hor+min+seg,5)
