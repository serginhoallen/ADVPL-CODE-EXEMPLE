#Include 'Protheus.ch' 		

//Maurício C. Dani - TRS - 26/12/2016 

//F200ABAT - Tratamento de abatimento e desconto

//Foi utilizado esse PE para alterar as variaveis privates cBanco/cAgencia e cConta
//Conforme informado no TDN(abaixo), isso não deveria ser possível, mas foi a única solução encontrada.
/*
Variáveis
Nome			Tipo			    Escopo			Pode Alterar			descrição	
cBanco			Caracter			Privado			Não				
cAgencia		Caracter			Global			Não				
cConta			Caracter			Global			Não				
cHist070		Caracter			Global			Não				
nAcresc			Numérico			Global			Não				
nDecresc		Numérico			Global			Não		
*/

//Everson não Compilar, até aprovação. Para testes deverá ser usado 11/05/2016
User Function F200ABAT()

 // Se for o banco banrisul e a situação com codigo '3', deverá considerar o banco informado nos parametros
  If AllTrim(cBanco) == '041'.and. AllTrim(SE1->E1_SITUACA) == '3' 
	cBanco  := mv_par06
	cAgencia:= mv_par07
	cConta  := mv_par08		
  Else
	cBanco  := SE1->E1_PORTADO
	cAgencia:= SE1->E1_AGEDEP
	cConta  := SE1->E1_CONTA
  Endif


Return

