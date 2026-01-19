#INCLUDE "RWMAKE.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QUEBRATXT º Autor ³ Jose Vergani       º Data ³  12/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna o texto passado separado em linhas, conforme tama- º±±
±±º          ³ nho maximo da linha informado, separando as palavras, se   º±±
±±ºD         ³ possivel                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para Divibom                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function _QuebraTxt(_sTexto, _nTamLin)
   
   Local _aLinhas := {}
   Local _nPos    := 0
   Local _nChar   := 0
   Local _sLinha  := ""
   
   Do While LEN(_sTexto)>0
      
      // Encontra o ultimo espaco dentro do tamanho da linha
      _nPos = rat (" ", left (_sTexto, _nTamLin))
      // Pega ultima palavra do texto.
      If _nPos == 0 .or. (_nPos <= LEN(_sTexto) .and. LEN(_sTexto) <= _nTamLin)
         _nPos = _nTamLin
      EndIf

      // Cria uma linha para esta parte do texto
      _sLinha = left (_sTexto, _nPos)

      // Como a linha pode ter CR pode ser necessario fazer a quebra de linhas.
      // Para isso, vou ter que varrer toda a linha.
      _lTemEnter = .F.
      _nChar = 1
      Do While _nChar <= len (_sLinha)
         If Substr(_sLinha, _nChar, 1) == chr (13)
            aadd (_aLinhas, left (_sLinha, _nChar - 1))
            _sLinha = substr (_sLinha, _nChar + 2)  // Para 'pular' o chr(13) e o chr(10)
            _lTemEnter = .T.
            Exit
         // Se chegou ateh aqui eh por que leu toda a linha e nao achou ENTER.
         ElseIf _nChar >= len (_sLinha)
            aadd (_aLinhas, _sLinha)
         EndIf
         _nChar ++
      EndDo

      // Remove do texto a parte inserida na linha
      _sTexto = stuff (_sTexto, 1, _nPos, "")

      // Se fiz uma quebra de linha, vou jogar o restante da linha de volta para
      // o texto original para comecar tudo novamente.
      If _lTemEnter
         _sTexto = _sLinha + _sTexto
      EndIf
   EndDo

Return _aLinhas