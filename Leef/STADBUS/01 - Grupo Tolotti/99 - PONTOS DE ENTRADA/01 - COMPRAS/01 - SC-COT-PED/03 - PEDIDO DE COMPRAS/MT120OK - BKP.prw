//{IX} ================================================================================31/08/20
//{IX} 000021 = User Function MT120OK()
//{IX} ================================================================================
#include 'totvs.ch'
#Include 'Protheus.ch'
#INCLUDE 'RWMAKE.CH'
///*/{Protheus.doc} MT120OK
//Valida��es Espec�ficas de Usu�rio, na confirma��o do Pedido de Compras
//Utilizado para n�o permitir que produtos espec�ficos de venda na empresa Sevilha, sejam utilizados em outras empresas/filiais
//Utilizado tamb�m para verificar se o Pedido j� foi enviado por e-mail, e alertar o usu�rio sobre o reenvio, caso a op��o selecionada seja 'Reenvia e-mail'
//Utilizado tamb�m para verificar se o Pedido j� foi totalmente aprovado, e nesse caso, se o valor n�o foi alterado, manter a aprova��o.
//@type function
//@author Dario Jr
//@since 15/06/2017
//@version 1.0
//@return ${return}, ${return_description}
//@example
//(examples)
//@see (links_or_references)
///*/
User Function MT120OK()
   Local nPosPrd  := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_PRODUTO'})
   Local nPosiT   := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_ITEM'})
   Local nPosLc   := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_LOCAL'})
   Local nPosAprov:=  aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_APROV'})
   Local nPosCC   :=  aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_CC'})
   Local lValido  := .T.
   Local cCodPrd  := ""
   Local cTipPrd  := ""
   Local cDscPrd  := ""
   Local cMsgInf  := ""
   Local cAprov
   Local cTitMsg  := ""
   Local cEnter   := CHR(13) + CHR(10)
   Local nx       :=0
   Local cCodEmp  := FWCodEmp()
   Local alistacc :={}
   Local alistaGa :={}
   Local alistaLc :={}
   local cquery   :=""
   local alccustos:=""
   local ngrapvatu:=0
   local ngrapvant:=0
   if !INCLUI  // leef - machado - 20/01/2022
      if !u_pedlivre(sc7->c7_num)
         return .f.
      endif   
   endif
   // Tratamento de produtos espec�ficos de venda na empresa Sevilha
   If cFilAnt <> "030100" .Or. cFIlAnt <> "030101"
      For nX = 1 To Len(aCols)
         If (!aCols[nx][Len(aCols[nX])] .And. !Empty(aCols[nX][nPosPrd]))
            cCodPrd := aCols[nX][nPosPrd]
            cTipPrd := Posicione("SB1",1,xFilial("SB1") + aCols[nX][nPosPrd],"B1_TIPO")
            cDscPrd := Posicione("SB1",1,xFilial("SB1") + aCols[nX][nPosPrd],"B1_DESC")
            If cTipPrd = "ME"
               cTitMsg := "PRODUTO INVALIDO - Tipo: Mercadoria"
               cMsgInf := "Aten��o! O Item " + StrZero(nx,3) + ","  + cEnter
               cMsgInf += "c�digo: '" + AllTrim(cCodPrd) + "'" + cEnter
               cMsgInf += "'" + AllTrim(cDscPrd) + "'," + cEnter
               cMsgInf += "N�o pode ser utilizado nesta Empresa/Filial." + cEnter
               cMsgInf += "Se necess�rio, solicite o cadastro de um novo produto."
               MSGINFO(cMsgInf,cTitMsg)
               lValido := .F.
               Exit
            EndIf
         EndIf
      Next nX
   EndIf

   // ---------------------------------------------------------------
   // Objetivo..: Validar grupo de aprovação do pedido
   // Autor.....: LEEF TECNOLOGIA | LEANDRO SANTOS
   // Data......: 11/08/2020
   If lValido
      For nX = 1 To Len(aCols)
         If (!aCols[nx][Len(aCols[nX])] .And. !Empty(aCols[nX][nPosPrd]))
            cCodPrd := aCols[nX][nPosPrd]
            cAprov := aCols[nX][nPosAprov]
            cDscPrd := Posicione("SB1",1,xFilial("SB1") + aCols[nX][nPosPrd],"B1_DESC")
            If Alltrim(cAprov) = ""
               cTitMsg := "GRUPO INVALIDO"
               cMsgInf := "Aten��o! O Item " + StrZero(nx,3) + ","  + cEnter
               cMsgInf += "c�digo: '" + AllTrim(cCodPrd) + "'" + cEnter
               cMsgInf += "'" + AllTrim(cDscPrd) + "'," + cEnter
               cMsgInf += "N�o pode ser informado sem grupo de aprovacao" + cEnter
               MSGINFO(cMsgInf,cTitMsg)
               lValido := .F.
               Exit
            EndIf
         EndIf
      Next nX
   ENdif

   // ---------------------------------------------------------------
   // Objetivo..: Validar centro de custos iguais no pedido (Chamado 48568)
   // Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS
   // Data......: 11/08/2020
   If lValido .and. cCodEmp=='02'  // somente conesul
      // carrega as listas de cc por grupo
      cQuery := "SELECT AL_COD, AL_CCUSTOS, AL_ARMAZ From " + RetSqlname("SAL")
      cQuery += "WHERE AL_FILIAL = '" + xFilial("SAL") + "' "
      cQuery += "   AND D_E_L_E_T_ = ' ' "
      cQuery := ChangeQuery(cQuery)
      dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "XSAL", .F., .T. )
      DBGOTOP()
      DO WHILE !EOF()
         IF !empty(xsal->AL_CCUSTOS) .OR. !empty(xsal->AL_ARMAZ)
            alccustos:=alltrim(xsal->AL_CCUSTOS)
            alarmaz  :=alltrim(xsal->AL_ARMAZ)
            if ascan(alistacc, alccustos)==0
               aadd(alistacc, alccustos)
               aadd(alistaLC, alARMAZ)
               aadd(alistaga, xsal->al_cod)
            endif
         EndIf
         DBSKIP()
      ENDDO
      dbclosearea()
      For nX := 1 To Len(aCols)
         If (!aCols[nx][Len(aCols[nX])] .and. !Empty(aCols[nX][nPosPrd]))
            If Empty(aCols[nX][nPosCC]) .and. Empty(aCols[nX][nPosLC])
               MsgAlert("Nenhum CC ou Armazem est� associado a um Grupo de Aprova��o valido. Por favor Corrija.","ITEM "+aCols[nX][nPosiT])
               ngrapvant:=0
               lValido:=.f.
               exit
            else
               ngrapvatu:=0
               if !Empty(aCols[nX][nPosCC])
                  ngrapvatu:=ascan(alistacc, {|x| left(aCols[nX][nPosCC],4)$x}) // cc na lista de cc
               elseif !Empty(aCols[nX][nPosLC])  
                  ngrapvatu:=ascan(alistalc, {|x| aCols[nX][nPosLC]$x})  // local na lista de armazem
               endif
               If ngrapvant==0
                  ngrapvant:=ngrapvatu
               Else
                  If ngrapvant<>ngrapvatu .or. ngrapvatu==0
                     MsgALERT("Os CC / Armaz�ns devem estar associados ao mesmo grupo de aprova��o."+center+;
                     "Corrija o item "+str(nx,2,0),"CORRIJA/INFORME O CENTRO DE CUSTO/ARMAZEM ")
                     lValido := .F.
                     Exit
                  EndIf
               EndIf
            EndIf
         EndIf
      Next nX
      If ngrapvant==0 .or. !lValido
         Alert("Nenhum CC ou Armazem est� associado a um Grupo de Aprova��o valido. Por favor Corrija.")
         lValido := .F.
      endif
      dbselectarea("SC7")
   EndIf
   // ---------------------------------------------------------------
Return(lValido)
