/*
Ponto de Entrada : MA650BUT
Objetivo         : Ponto de entrada para adição de botões no mBrouse da OP.
Retorno          : aRotina
Autor            : Alexsander Martins dos Santos
Data             : 29/08/2007 
Empresa          : Rust Engenharia/Resinar
*/

User Function MA650BUT()

Local aRotina := ParamIXB
Local nPos

Begin Sequence

//  aEval(aRotina, {|x| x[2] := "U_Ma650Begin(), "+x[2]+"('SC2', nRegAnt, ), U_Ma650End()"})

End Sequence

Return(aRotina)


/*
Função    : Ma650Begin
Objetivo  : Customização para inicialização da abertura da ordem de produção.
Parametro : Nil
Retorno   : Nil
Autor     : Alexsander Martins dos Santos
Data      : 29/08/2007
Empresa   : Rust Engenharia/Resinar
*/

User Function Ma650Begin(cAlias, nReg, nOpc)

Begin Sequence

   MsgInfo("Execução do Ma650Begin")

End Sequence

Return(Nil)


/*
Função    : Ma650End
Objetivo  : Customização para finalização da abertura da ordem de produção.
Parametro : Nil
Retorno   : Nil
Autor     : Alexsander Martins dos Santos
Data      : 29/08/2007
Empresa   : Rust Engenharia/Resinar
*/

User Function Ma650End()

Begin Sequence

   MsgInfo("Execução do Ma650End")

End Sequence

Return(Nil)