User Function MT241GRV()
Local _Vt_PR2:=PARAMIXB[2] 
/*-- Atualização de arquivo ou campo do usuário
EM QUE PONTO : Após a gravação dos dados (aCols) no SD3, e tem a finalidade de atualizar algum arquivo ou campo.
Envia vetor com os parâmetros:
PARAMIXB[1] = Número do Documento
PARAMIXB[2] = Vetor bidimensional com nome campo/valor do campo (somente será enviado se o Ponto de Entrada MT241CAB for utilizado).
*/
Varinfo("",_Vt_PR2)
Return Nil
