#include "rwmake.ch"     

User Function IPSPGF02() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("NCGCCPF,")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ DMTPGF02 º Autor ³ Cesar Motta Mussi  º Data ³Wed  15/01/01º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Utilizado na rotina do PAGFOR Bradesco                     º±±
±±º          ³ Retorna a posicao 003 a 017 no Registro de Transacao       º±±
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
|              |                 |        |Obrigatorio - Variavel p/|   |   |
| 003 a 011    |CNPJ/CPF Fnc.    |  009   |todas as modalidades     |   | x |
| 012 a 015    |CNPJ Filial      |  004   |Para a modalidade 1-Credi|   | x |
| 016 a 017    |CNPJ/CPF Controle|  002   |to em C/C o CGC/CPF pode-|   | x |
|              |                 |        |ra ser validado contra o |   |   |
|              |                 |        |arquivo de cadastro de   |   |   |
|              |                 |        |clientes do banco ou se  |   |   |
|              |                 |        |divergente podera ser re-|   |   |
|              |                 |        |jeitado e utilizado o do |   |   |
|              |                 |        |banco, de acordo com o   |   |   |
|              |                 |        |contrato no convenio.    |   |   |
|              |                 |        |Para a modalidade 30- ti-|   |   |
|              |                 |        |tulos em cobranca brades-|   |   |
|              |                 |        |co, sera fornecido pelo  |   |   |
|              |                 |        |banco no arquivo de ras- |   |   |
|              |                 |        |treamento.               |   |   |
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

ncgccpf := "111111111111111"     // 15 posicoes diferentes de 0 (zero)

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

   ncgccpf := "111111111111111"     // 15 posicoes diferentes de 0 (zero)


ELSE
   *****
   *
   * OK ! CGC/CPF cadastrados
   *
   *****
   DO CASE
      CASE EMPTY(SA2->A2_TIPO) .OR. SA2->A2_TIPO == "J"
           *****
           *
           * Pessoa Juridica
           *
           *****
           ncgccpf := "0" + SA2->A2_CGC
           
      CASE SA2->A2_TIPO == "F"
           *****
           *
           * Pessoa Fisica
           *
           *****

        ncgccpf := SUBSTR(ALLTRIM(SA2->A2_CGC),01,9)+"0000"+;
                      SUBSTR(ALLTRIM(SA2->A2_CGC),10,2)
       
   ENDCASE
    

ENDIF


Return(ncgccpf)  





