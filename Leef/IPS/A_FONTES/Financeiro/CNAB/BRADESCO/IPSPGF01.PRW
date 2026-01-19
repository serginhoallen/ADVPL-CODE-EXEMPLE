#include "rwmake.ch"      

User Function IPSPGF01()  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("NPESSOA,")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ DMTPGF01 º Autor ³ Cesar Motta Mussi  º Data ³Wed  15/01/01º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Utilizado na rotina do PAGFOR Bradesco                     º±±
±±º          ³ Retorna a posicao 002 a 002 no Registro de Transacao       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Espec¡fico para clientes Microsiga - Porto Alegre/RS TRS057º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºVersao    ³ V4.07 SQL                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
| Posicao Reg. |Campo/Significado|Qtd.Dig.|       Conteudo          | A | N |
| De.  Ate     |                 |        |                         |   |   |
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
|              |Tipo de Inscr. do|        |Obrigatorio - Variavel   |   |   |
| 002 a 002    |Fornecedor       |  001   |Se for 3=outros o campo a|   |   |
|              |1 = CPF          |        |seguir deve ser preenchi-|   | x |
|              |2 = CGC          |        |do com qualquer numero   |   |   |
|              |3 = Outros       |        |diferente de zero e nao  |   |   |
|              |                 |        |sera consistido p/ banco |   |   |
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/


npessoa := "3"

IF Empty(SA2->A2_CGC)
   *****
   *
   * OPS ! Aqui temos problema. Existe um fornecedor sem CGC/CPF
   *       cadastrados. Temos que enviar o codigo 3 para depois
   *       preenchermos o CGC/CPF com 1111111111111, no gatilho
   *       DMTPGF02.prw
   *
   * Importante : Aqui tambem se enquadram os fornecedores que no cadastro 
   *              possuem o campo A2_TIPO = X , estrangeiros
   *
   *****

   npessoa := "3"


ELSE
   *****
   *
   * OK ! CGC/CPF cadastrados
   *
   *****
   DO CASE
      CASE SA2->A2_TIPO == "J"
           *****
           *
           * Pessoa Juridica
           *
           *****

           npessoa := "2"
 
      CASE EMPTY(SA2->A2_TIPO)

           *****
           *
           * Pessoa Juridica
           *
           *****

           npessoa := "2"

      CASE SA2->A2_TIPO == "F"
           *****
           *
           * Pessoa Fisica
           *
           *****

           npessoa := "1"

      OTHERWISE

           npessoa := "3"

   ENDCASE

ENDIF


Return(npessoa)  





