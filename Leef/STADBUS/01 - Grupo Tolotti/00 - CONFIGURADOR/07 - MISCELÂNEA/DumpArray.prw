// Programa:  DumpArray
// Autor:     Robert Koch
// Data:      19/05/2002
// Cliente:   Generico
// Descricao: Recebe como parametro uma array bidimensional e uma string com uma mensagem
//            qualquer. Exporta a array e a string em arquivo texto.
//            Usado geralmente para depuracao de programas.
//
// Historico de alteracoes:
//

#include "rwmake.ch"

// --------------------------------------------------------------------------

/*/{Protheus.doc} DumpArray
Recebe como parametro uma array bidimensional e uma string com uma mensagemqualquer. 
Exporta a array e a string em arquivo texto.Usado geralmente para depuracao de programas.
@author Stadtbus
@since 27/03/2017
@version 1.0
@param _aMatriz, Array, Array com os Parametros
@param _sNomeArq, String, Nome do Arquivo
@param _sMensagem, String, Mensagens
/*/user function DumpArray (_aMatriz, _sNomeArq, _sMensagem)
   local _nLin   := 0
   local _nCol   := 0
   local _sDado  := ""
   local _nHdl   := 0

   _sMensagem = iif (_sMensagem == NIL, "", _sMensagem) + chr (13) + chr (10)
   if valtype (_aMatriz) != "A"
      _sMensagem += procname () + ": nao recebi uma array"
   else
      for _nLin = 1 to len (_aMatriz)
         if valtype (_aMatriz [_nLin]) != "A"
            _sMensagem += "Linha " + cValToChar (_nLin) + " nao eh array. Contem o seguinte dado: " + cValToChar (_aMatriz [_nLin])
         else
            if len (_aMatriz [_nLin]) == 0
               _sMensagem += "Linha " + cValToChar (_nLin) + " eh array, mas nao tem nenhum elemento."
            else
               for _nCol = 1 to len (_aMatriz [_nLin])
                  do case
                  case valtype (_aMatriz [_nLin, _nCol]) == "N"
                     _sDado = str (_aMatriz [_nLin, _nCol], 18, 6) + " | "
                  case valtype (_aMatriz [_nLin, _nCol]) == "D"
                     _sDado = dtoc (_aMatriz [_nLin, _nCol]) + " | "
                  case valtype (_aMatriz [_nLin, _nCol]) == "L"
                     _sDado = iif (_aMatriz [_nLin, _nCol], ".T.", ".F.") + " | "
                  case valtype (_aMatriz [_nLin, _nCol]) == "M"
                     _sDado = "*MEMO* | "
                  case valtype (_aMatriz [_nLin, _nCol]) == "A"
                     _sDado = "*ARRAY [" + alltrim (str (len (_aMatriz [_nLin, _nCol]))) + "] | "
                  case _aMatriz [_nLin, _nCol] == NIL
                     _sDado = "*NIL*" + " | "
                  case valtype (_aMatriz [_nLin, _nCol]) == "U"
                     _sDado = "*INDEF*" + " | "
                  case valtype (_aMatriz [_nLin, _nCol]) == "O"
                     _sDado = "*OBJETO*" + " | "
                  case valtype (_aMatriz [_nLin, _nCol]) == "C"
                     _sDado = _aMatriz [_nLin, _nCol] + " | "
                     if empty (_sDado)
                        _sDado = "*STRING VAZIA*"
                     endif
                  otherwise
                     if valtype (_aMatriz [_nLin, _nCol]) != "C"
                        _sMensagem += "Peguei valtype = " + valtype (_aMatriz [_nLin, _nCol])
                     endif
                  endcase
                  _sMensagem += _sDado
               next
            endif
         endif
         _sMensagem += chr (13) + chr (10)
      next
   endif

   if file (_sNomeArq)
      _nHdl = fopen(_sNomeArq, 1)
   else
      _nHdl = fcreate(_sNomeArq, 0)
   endif
   fseek (_nHdl, 0, 2)  // Encontra final do arquivo
   fwrite (_nHdl, chr (13) + chr (10) + _sMensagem + chr (13) + chr (10))
   fclose (_nHdl)
return

