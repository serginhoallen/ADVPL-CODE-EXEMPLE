#Include "Protheus.ch"
 
/*/{Protheus.doc} xindPres
Função para retornar uma lista de opções em um campo combo
confome boletim TOTVS

A TAG indPres pode ter os conteúdos abaixo:
 

0=Não se aplica (por exemplo, Nota Fiscal complementar ou de ajuste);
1=Operação presencial;
2=Operação não presencial, pela Internet;
3=Operação não presencial, Teleatendimento;
4=NFC-e em operação com entrega a domicílio;
5=Operação presencial, fora do estabelecimento;
9=Operação não presencial, outros. 

@author Rafael Scheibler
@since 25/06/2021
@version 1.0
@type function
/*/
 
User Function xindPres()

Local aArea   := GetArea()
Local cOpcoes := ""
 
//Montando as opções de retorno
cOpcoes += "0=Não se aplica;"
cOpcoes += "1=Operação presencial;"
cOpcoes += "2=Operação não presencial, pela Internet;"
cOpcoes += "3=Operação não presencial, Teleatendimento;"
cOpcoes += "4=NFC-e em operação com entrega a domicílio;"
cOpcoes += "5=Operação presencial, fora do estabelecimento;"
cOpcoes += "9=Operação não presencial, outros."
 
RestArea(aArea)
Return cOpcoes
