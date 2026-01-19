#include 'protheus.ch'
#include 'parmtype.ch'
#include 'totvs.ch'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³MT410TOK()º Autor ³ Paulo Machado      º Data ³  19/04/21   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de Entrada para validar                              º±±
±±º          ³ Transportadora, Peso liquido, P bruto, volume 1 e Especie  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Inclusão Pedido de venda                                   º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MT410TOK()
   Local aArea    := GetArea() //abre o consumo de registros da rotina, posiciona em registros, locks etc
   Local nLib    := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="C6_QTDLIB"}) //o sScan localiza no aHeader (coluna) o nome do campo e preenche a variavel
   Local nVtot   := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="C6_VALOR"})
   Local nX        := 0 //contagem para varredura de linhas
   Local ltemlib:= .f. //variável logica para identificação de itens do pedido de venda liberados
   local lRet:= .t. // retorna se falso ou verdadeiro quando identificamos alguma linha com quantidade liberada
   LOCAL nVlrcom:= 0
   local nVlc6t:= 0
      
   For nX:=1 To Len(aCols) //inicia a varredura das linhas (sCols)
      nVlc6t += aCols[nX,nVtot]
   Next //segue para proxima linha

//CAMPOS CRIADOS C5_LCOMATR (COMISSAO ATRIBUIDA PELO USUARIO), C5_VLCOMIS (VALOR CALCULADO DA COMISSAO)
   if !EMPTY(M->C5_LCOMATR).AND.(M->C5_FRTARGO > 0 .OR. M->C5_MONTAG > 0)   //VALIDA SE ESTAO PREENCHIDOS PARA INICIAR O CALCULO
      //nVlrcom := nVlc6t- ((nVlc6t - (M->C5_FRTARGO+M->C5_MONTAG))/1-(M->C5_COMIS1/100)) //CALCULO DO GENIO MATEMATICO
      nVldesc := M->C5_FRTARGO+M->C5_MONTAG //CALCULA O VALOR A DESCONTAR DO TOTAL DOS ITENS
      nPernew := M->C5_LCOMATR ///100 //0,01 //ATRIBUI O PERCENTUAL
      nVlrcom := (((nVlc6t- nVldesc) * nPernew )/100)   //CALCULA O VALOR DA COMISSAO
      M->C5_VLCOMIS := nVlrcom //ATRIBUI O VALOR DE COMISSAO
      M->C5_COMIS1 := (nVlrcom/nVlc6t)*100 //CALCULA O NOVO PERCENTUAL DE COMISSAO NO CAMPO PADRAO
      //alert(cvaltochar(nVlc6t))
      //ALERT(CVALTOCHAR(nVlrcom))
      aLERT("VALOR DA COMISSAO "+ CVALTOCHAR(M->C5_VLCOMIS))
      aLERT("NOVO PERCENTUAL DA COMISSAO "+ CVALTOCHAR(M->C5_COMIS1))
      
   ENDIF

   For nX:=1 To Len(aCols) //inicia a varredura das linhas (sCols)
      c6qtdlib := aCols[nX,nLib] //alimenta a variavel com o conteudo da localização do campo 
      If c6qtdlib>0 //valida se tivemos nessa linha alguma quantidade liberada
         ltemlib:=.t. //verdadeiro para quantidade liberada > 0
         exit
      endif
   Next //segue para proxima linha
  
   if ltemlib //se verdadeira a variavel logica validas compos da memoria do cabeçalho do pedido de vendas

      	cAviso := ''
         cAviso +="ATENÇAO, Deve revisar o cadastro para seguir liberando o Pedido"
         cAviso += chr(13) + chr(10)
         cAviso += chr(13) + chr(10)
         //TRANSPORTADORA
         if empty( M->C5_TRANSP) //se VAZIO empty(variavel) gera o alerta e muda a variavel para FALSO lret:=.f.
            cAviso +="Voce deve preencher a Transportadora para Liberar o pedido"
            lret:=.f.
         else
            cAviso +="Transportadora OK"
            if lret = .t.
               lret:=.t.
            else
               lret:=.f.
            endif
         endif  
			
         //PESO LIQUIDO
         if M->C5_PESOL = 0 //se VAZIO empty(variavel) gera o alerta e muda a variavel para FALSO lret:=.f.
            cAviso += chr(13) + chr(10)
            cAviso +="Voce deve preencher o Peso Liquido para Liberar o pedido"
            lret:=.f.
         else
            cAviso += chr(13) + chr(10)
            cAviso +="Peso Liquido OK"
            if lret = .t.
               lret:=.t.
            else
               lret:=.f.
            endif
         endif  
         
         //PESO BRUTO
         if M->C5_PBRUTO = 0 //se VAZIO empty(variavel) gera o alerta e muda a variavel para FALSO lret:=.f.
            cAviso += chr(13) + chr(10)
            cAviso +="Voce deve preencher o Peso Bruto para Liberar o pedido"
            lret:=.f.
         else
            cAviso += chr(13) + chr(10)
            cAviso +="Peso Bruto OK"
            if lret = .t.
               lret:=.t.
            else
               lret:=.f.
            endif
         endif  
   
         //VOLUME
         if M->C5_VOLUME1 = 0 //se VAZIO empty(variavel) gera o alerta e muda a variavel para FALSO lret:=.f.
            cAviso += chr(13) + chr(10)
            cAviso +="Voce deve preencher o Volume para Liberar o pedido"
            lret:=.f.
         else
            cAviso += chr(13) + chr(10)
            cAviso +="Volume OK"
            if lret = .t.
               lret:=.t.
            else
               lret:=.f.
            endif
         endif  
         
         //ESPECIE
         if empty( M->C5_ESPECI1) //se VAZIO empty(variavel) gera o alerta e muda a variavel para FALSO lret:=.f.
            cAviso += chr(13) + chr(10)
            cAviso +="Voce deve preencher a especie para Liberar o pedido"
            lret:=.f.
         else
            cAviso += chr(13) + chr(10)
            cAviso +="Especie OK"
            if lret = .t.
               lret:=.t.
            else
               lret:=.f.
            endif
         endif  
         
         if lret = .f.
         aviso('Revise o Cadastro',cAviso,{'OK'},2)
         endif

         
   endif

  
  
   RestArea( aArea ) //libera os registros da aArea
Return lRet
