//{HT} ================================================================================
//{HT} 000005 = User Function F440aBas
//{HT} 000031 = User Function F430COMP
//{HT} ================================================================================
User Function F440aBas
   //=====================================================//
   //NOMEAR: PE_F44~1.PRW
   //NOMEFU: F440ABAS
   //INICIO: 00/00/00
   //APL001: ALTERA A BASE DE CALCULO DA COMISSAo PARA DESCONTAR O FRETE INCLUIDO
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local aInfo  := {}
   u_ponto("F440ABAS")
   aRetorno := ParamIXB
   if len(aRetorno)>0
      //if aRetorno[1][1]='000002' .and. cFilAnt='01'   lima mandou remover este filtro . 21/03/16
      // // não desconta frete incluido a pedido do lima - MACHADO - 15/05/14
      //else
      For _i := 1 to len(aRetorno)
         aRetorno[_i,4] := aRetorno[_i,4] - SE1->E1_FRTINC
         aRetorno[_i,6] := (aRetorno[_i,7]/100) * aRetorno[_i,4]
      Next _i
      //endif
   endif

   if se1->e1_descont+se1->e1_descon1+se1->e1_descon2+se1->e1_descon3+se1->e1_descfin+se1->e1_decresc<>0
   	//pedido por walter 28/12/17
   	aadd(aInfo, 'Aviso de Titulo baixado com desconto:')
   	aadd(aInfo, 'Filial.: '+se1->e1_filial+' Numero: '+se1->e1_num+' Valor: '+transform(se1->e1_valor,"@E 999,999,999.99"))
   	aadd(aInfo, 'Cliente: '+posicione("SA1",1,se1->e1_filial+se1->e1_cliente,"A1_NOME"))
   	aadd(aInfo, 'Valores descontados em:')
   	aadd(aInfo, '  E1_DESCON1: '+transform(se1->e1_descon1,"@E 999,999,999.99"))
   	aadd(aInfo, '  E1_DESCON2: '+transform(se1->e1_descon2,"@E 999,999,999.99"))
   	aadd(aInfo, '  E1_DESCON3: '+transform(se1->e1_descon3,"@E 999,999,999.99"))
   	aadd(aInfo, '  E1_DESCONT: '+transform(se1->e1_descont,"@E 999,999,999.99"))
   	aadd(aInfo, '  E1_DESCFIN: '+transform(se1->e1_descfin,"@E 999,999,999.99"))
   	aadd(aInfo, '  E1_DECRESC: '+transform(se1->e1_decresc,"@E 999,999,999.99"))
      MEnviaMail("905",aInfo)  // ENVIA MENSAGEM POR EMAIL
   endif
Return(aRetorno)
//*************************************************     
USER Function MMENS905
   Local cMens := ""
   Local aInfo := PARAMIXB
   For m:=1 to Len(aInfo[1])
      cMens += aInfo[1][m]+CHR(13)+CHR(10)
   Next     
   memowrite("c:\temp\BxComDesc.TXT",cMens)
Return cMens
//*************************************************     