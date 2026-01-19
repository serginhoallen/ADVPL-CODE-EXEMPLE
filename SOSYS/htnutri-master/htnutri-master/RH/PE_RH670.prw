#include 'protheus.ch'
#Include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³GP670CPO  ºAutor  ³Fábio A. Gomes      º Data ³  07/08/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³PE para tratamento integracao entre RC1 e SE2               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 10                                                      º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function GP670CPO()
   //=====================================================//
   //NOMEAR: PE_GP6~1.PRW
   //NOMEFU: GP670CPO()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//

   Local aArea     := GetArea()
   Local aAreaSE2  := SE2->(GetArea())
   Local aAreaRC1  := RC1->(GetArea())
    
	u_ponto("GP670CPO")

   If RC1->RC1_CODTIT $ GetMv('ES_CODRES') //Se for rescisao
      RecLock('SE2',.F.)
      SE2->E2_HIST := 'RESCISAO' + '-'+Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_NOME")
      SE2->E2_FORNECE := Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_FORNECE")
      SE2->E2_NOMFOR := Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_NOME")
      SE2->(MsUnlock())
   ElseIf RC1->RC1_CODTIT $ GetMv('ES_CODRPA') //Se for Liquido Autonomos - RPA
      RecLock('SE2',.F.)
      SE2->E2_HIST := 'RPA' + '-'+Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_NOME")
      SE2->E2_FORNECE := Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_FORNECE")
      SE2->E2_NOMFOR := Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_NOME")
      SE2->(MsUnlock())
   ElseIf RC1->RC1_CODTIT $ GetMv('ES_CODGRR') //Se for GRRF eletr.
      RecLock('SE2',.F.)
      SE2->E2_HIST := 'GRRF' + '-'+Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_NOME")
      SE2->(MsUnlock())
   ElseIf RC1->RC1_CODTIT $ GetMv('ES_CODPEN') //Se for Pensao Alimenticia
      RecLock('SE2',.F.)
      SE2->E2_FORNECE := Posicione('SRQ',1,xFilial('SRQ')+RC1->RC1_MAT,"RQ_FORNECE")
      SE2->E2_HIST    := 'PENSAO' + '-' +RC1->RC1_MAT +'-'+Posicione('SRQ',1,RC1->RC1_MAT,"RQ_NOME")
      SE2->E2_NOMFOR := Posicione('SRQ',1,xFilial('SRQ')+RC1->RC1_MAT,"RQ_NOME")
      SE2->(MsUnlock())
   ElseIf RC1->RC1_CODTIT $ GetMv('ES_CODSIN') //Se for Contribuicoes de Sindicatos
      RecLock('SE2',.F.)
      SE2->E2_HIST := RC1->RC1_DESCRI
      SE2->(MsUnlock())
   ElseIf RC1->RC1_CODTIT $ GetMv('ES_CODADT') //Se for Adiantamento Quinzenal
      RecLock('SE2',.F.)
      SE2->E2_HIST := 'ADTO QUINZ' + '-'+Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_NOME")
      SE2->E2_FORNECE := Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_FORNECE")
      SE2->E2_NOMFOR := Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_NOME")
      SE2->(MsUnlock())
   ElseIf RC1->RC1_CODTIT $ GetMv('ES_CODFOL') //Se for Folha de Pagamento
      RecLock('SE2',.F.)
      SE2->E2_HIST := 'FOLHA' + '-'+Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_NOME")
      SE2->E2_FORNECE := Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_FORNECE")
      SE2->E2_NOMFOR := Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_NOME")
      SE2->(MsUnlock())
   ElseIf RC1->RC1_CODTIT $ GetMv('ES_CODFUT') //Se Lancamentos Futuros
      RecLock('SE2',.F.)
      SE2->E2_HIST := 'EMPRESTIMO' + '-'+Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_NOME")
      SE2->E2_FORNECE := Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_FORNECE")
      SE2->E2_NOMFOR := Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_NOME")
      SE2->(MsUnlock())
   ElseIf RC1->RC1_CODTIT $ GetMv('ES_COD131') //Se for 1a Parcela 13o
      RecLock('SE2',.F.)
      SE2->E2_HIST := '1a PARC 13O' + '-'+Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_NOME")
      SE2->E2_FORNECE := Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_FORNECE")
      SE2->E2_NOMFOR := Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_NOME")
      SE2->(MsUnlock())
   ElseIf RC1->RC1_CODTIT $ GetMv('ES_COD132') //Se for 2a Parcela 13o
      RecLock('SE2',.F.)
      SE2->E2_HIST := '2a PARC 13O' + '-'+Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_NOME")
      SE2->E2_FORNECE := Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_FORNECE")
      SE2->E2_NOMFOR := Posicione('SRA',1,xFilial('SRA')+RC1->RC1_MAT,"RA_NOME")
      SE2->(MsUnlock())
   ElseIf RC1->RC1_CODTIT $ GetMv('ES_CODIRF') //Se for IR
      RecLock('SE2',.F.)
      SE2->E2_CODRET := '0561'
      SE2->E2_DIRF   := '1'
      SE2->E2_HIST   := 'IR'
      SE2->(MsUnlock())
   EndIf

   //Campo comum em todas as gravacoes
   //RecLock('SE2',.F.)
   //SE2->E2_CODFUNC := RC1->RC1_MAT
   //SE2->(MsUnlock())



   //DEVIDO A PROBLEMAS PARA FAZER A VALIDACAO NO EXECAUTO DO FINA050 VIDE PE_F050INC QUE DA MENSAGEM DE CONTROLE DE TRANSACAO...ALTEREI A LOGICA
   //PARA DEPOIS DE GRAVAR O SE2, ENTAO VALIDAR E CASO FOR DUPLO EXCLUIR O QUE ACABOU DE SER INCLUIDO
   //Depois de gravar o titulo, entao vou deletá-lo...se for DUPLO
   cQuery := "Select *"
   cQuery += " From " + RetSqlName( 'SE2' ) + " SE2"
   cQuery += " Where E2_FILIAL = '" + xFilial( 'SE2' ) + "'"
   cQuery += " and E2_FORNECE = '" + RC1->RC1_FORNEC + "'"
   cQuery += " and E2_LOJA = '" + RC1->RC1_LOJA + "'"
   cQuery += " and E2_VENCREA = '" + dtos(RC1->RC1_VENREA) + "'"
   //cQuery += " and E2_CODFUNC = '" + RC1->RC1_MAT + "'"
   cQuery += " and E2_VALOR = " + Str(RC1->RC1_VALOR) + " "
   cQuery += " and SE2.D_E_L_E_T_ = ' '"
   cQuery += " Order By R_E_C_N_O_ "

   dbUseArea( .t., 'TOPCONN', TCGenQry(,,cQuery), 'TMP', .f., .t. )

   TMP->( dbGoTop() )

   Count To nNum
   If nNum > 1

      Define MsDialog oDlg1 Title 'Integracao Financeiro-GP670CPO' From 00,00 To 130,630 Of oMainWnd Pixel
      Define Font oFont Name 'Arial' Size 0,-12 Bold
      @ 014,004 To 059,312 Of oDlg1 Pixel
      @ 020,008 Say 'Já existe titulo com o mesmo fornecedor.:  ' + RC1->RC1_FORNEC+'-'+RC1->RC1_LOJA                  Of oDlg1 Pixel Size 200,10
      @ 030,008 Say 'Funcionário.:  ' + RC1->RC1_MAT + "-" + Posicione("SRA",1,xFilial("SRA")+RC1->RC1_MAT,"RA_NOME")  Of oDlg1 Pixel Size 200,10
      @ 040,008 Say 'Data de pagamento (vencimento real)....:  ' + dtoc(RC1->RC1_VENREA)                         Of oDlg1 Pixel Size 200,10
      @ 050,008 Say 'O mesmo não será lançado !!!'                                                             Of oDlg1 Pixel Size 200,10

      Activate Dialog oDlg1 Centered On Init EnchoiceBar( oDlg1, { || oDlg1:End(), Nil  }, { || /*oDlg1:End()*/ },, )

      SE2->( RecLock( 'SE2', .f. ) )
      SE2->( dbDelete() )
      SE2->( MsUnlock() )

      //JA ESTA LOCKADO
      //RC1->RC1_INTEGR := '2' //Flag Inconsistente - NAO ADIANTA MUDAR AQUI PORQUE DEPOIS ELE REGRAVA COM 1
      //RC1->RC1_NUMTIT := '      ' NAO POSSO FAZER ISSO PORQUE SENAO NAO APARECE NO BROWSE
      RC1->RC1_VALOR := 0

   EndIf

   TMP->(dbCloseArea())

   RestArea(aAreaRC1)
   RestArea(aAreaSE2)
   RestArea(aArea)
Return()