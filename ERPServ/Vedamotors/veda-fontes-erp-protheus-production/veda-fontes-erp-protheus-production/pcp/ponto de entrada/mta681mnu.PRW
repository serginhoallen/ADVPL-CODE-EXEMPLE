#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"
#INCLUDE "PROTHEUS.CH"



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTA681MNU ºAutor  ³Fabricio Cargnin    º Data ³  09/14/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PE para adicionar opções no menu da rotina de apontamento  º±±
±±º          ³  PCP Mod 2                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function MTA681MNU()
*************************

aadd(aRotina, {"Exclui Apt.Portal","U_VDEX681()"  , 0 , 5, 0, .F.})
aadd(aRotina, {"Altera Dados","U_VDAL681()"  , 0 , 5, 0, .F.})
aadd(aRotina, {"Obs. Qualidade *","U_MTA681OQ()"  , 0 , 5, 0, .F.})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTA681MNU ºAutor  ³Fabricio Cargnin    º Data ³  09/14/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza exclusão do apontamento iniciado no portal Ce7      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function VDEX681()
***********************
Local lDelZ06:=	.F.

If Empty(SH6->H6_DTAPONT).and. Empty(SH6->H6_HORAFIN) .and. SH6->H6_QTDPROD==0.and. EMPTY(SH6->H6_TIPO)
   If Aviso("Confirmação","Confirma exclusão?",{"Confirma","Cancela"})==1
      ZH6->(DBSetOrder(2))  /// OP + OPERAÇÃO
      ZH6->(DBSeek(xFilial("ZH6")+SH6->(PADR(H6_OP,13)+H6_OPERAC)))
      While ZH6->(!Eof()) .and.SH6->(PADR(H6_OP,13)+H6_OPERAC)==ZH6->(PADR(ZH6_OP,13)+ZH6_OPERAC)
	    If Empty(ZH6->ZH6_IDENT).and.ZH6->ZH6_RECURS=SH6->H6_RECURSO
		      Reclock("ZH6",.F.)
		      ZH6->(DBDelete())
		      ZH6->(MSUnlock())
		      lDelZ06:=	.T.
	      Endif
	      ZH6->(DBSkip())
      End
      If lDelZ06
	      Reclock("SH6",.F.)
	      SH6->(DBDelete())
	      SH6->(MSUnlock())
      Else
      	Alert("Houve um erro no processamento do estorno. Favor comunicar o departamento de TI. (Erro na exclusão da tabela de matriculas - Z06)")
      Endif
   
   Endif
Else
   Alert("Esta opção deve ser utilizada apenas para excluir registros de Inicio de Produção ou Setup inclusos pelo Porta de Apontamento. Registro não excluído!")
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTA681MNU ºAutor  ³Fabricio Cargnin    º Data ³  09/18/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Alteração de dados do apontamento de produção - Implementadoº±±
±±º          ³para redução do número de estornos de produção por erros    º±±
±±º          ³de horario ou recurso. (MV_SEQ300 HABILITADO)               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/



User Function VDAL681()
***********************
Local dDataFec := MVUlmes()
Private aAlter	:={}
Private aAcho	:={}

If SH6->H6_DTAPONT<=dDataFec
	Help (' ', 1, 'FECHTO')
    Return
Endif

/// Campos da tela
AADD(aAcho,"H6_RECURSO")
AADD(aAcho,"H6_FERRAM")
AADD(aAcho,"H6_DATAINI")
AADD(aAcho,"H6_HORAINI")
AADD(aAcho,"H6_DATAFIN")
AADD(aAcho,"H6_HORAFIN")
AADD(aAcho,"H6_DTAPONT")
AADD(aAcho,"H6_TEMPO")
AADD(aAcho,"H6_OBSERVA")
AADD(aAcho,"H6_OPERADO")
AADD(aAcho,"H6_TPAPON")

/// Campos habilitados para alteração 
AADD(aAlter,"H6_RECURSO")
AADD(aAlter,"H6_FERRAM")
AADD(aAlter,"H6_DATAINI")
AADD(aAlter,"H6_HORAINI")
AADD(aAlter,"H6_DATAFIN")
AADD(aAlter,"H6_HORAFIN")
AADD(aAlter,"H6_TEMPO")
AADD(aAlter,"H6_OBSERVA")
AADD(aAlter,"H6_OPERADO")
AADD(aAlter,"H6_TPAPON")


AxAltera( "SH6", SH6->(Recno()), 4, aAcho, /*<aCpos>*/, /*<nColMens>*/, /*<cMensagem>*/, "U_VD681TOK()"/*<cTudoOk>*/)////, <cTransact>, <cFunc>, <aButtons>, <aParam>, <aAuto>, <lVirtual>, <lMaximized>)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTA681MNU ºAutor  ³Microsiga           º Data ³  09/18/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação e alteração                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function VD681TOK()
************************
Local lRet:=.F.


If SH6->H6_RECURSO<>M->H6_RECURSO .or.SH6->H6_TEMPO<>M->H6_TEMPO .or. SH6->H6_TPAPON<>M->H6_TPAPON
   lRet:=fAltera()
Endif


Return lRet

Static Function fAltera()
*************************
Local cProdMod:=""
Local lRet:=.T.
Local nTime:=0
SH1->(DBSetOrder(1))
SD3->(DBOrderNickName('SD3VED001'))  ///D3_FILIAL+D3_OP+D3_IDENT+D3_COD   

If SH1->(DBSeek(xFilial("SH1")+SH6->H6_RECURSO))
   cProdMod:=Padr("MOD"+SH1->H1_CCUSTO,15)
Endif

If SD3->(DBSeek(xFilial("SD3")+SH6->H6_OP+SH6->H6_IDENT+cProdMod))
	Begin Transaction 
	If SH6->H6_RECURSO<>M->H6_RECURSO
		If SH1->(DBSeek(xFilial("SH1")+M->H6_RECURSO))
		   cProdMod:=Padr("MOD"+SH1->H1_CCUSTO,15)    
		   If SD3->D3_COD<>cProdMod
			   Reclock("SD3",.F.)
			   SD3->D3_COD:=cProdMod
			   SD3->(MSUnlock())
		   Endif
		Else
		   DisarmTransaction()
		   Alert("Não foi possivel realizar a alteração: Novo recurso invalido!")    
		   lRet:=.F.
		Endif
	Endif    
	
	If lRet.and. SH6->H6_TEMPO<>M->H6_TEMPO
	   nTime:=A680QtMod()
	   If nTime<>0
		   Reclock("SD3",.F.)
		   SD3->D3_QUANT:=nTime
		   SD3->(MSUnlock())
	   Else
		   DisarmTransaction()
		   Alert("Não foi possivel realizar a alteração: Tempo Invalido!")    
		   lRet:=.F.
	   Endif
	Endif    
	End Transaction 
Else
   Alert("Não foi possivel realizar a alteração: Movimento de registro da MOD não localizado na tabela SD3")
Endif

Return lRet

Static Function A680QtMod()
***************************
Local nHora:=0,nMinutos:=0,nTime:=0
Local nPos:=AT(":",M->H6_TEMPO)

If nPos == 0
	nPos:=AT(":",PesqPict("SH6","H6_TEMPO"))
EndIf

If mv_par03 == 1
	nHora := Val(Substr(SH6->H6_TEMPO,1,nPos-1)+"."+Substr(M->H6_TEMPO,nPos+1,2))
	nMinutos := (((nHora-Int(nHORA))*100)/60)
	If nMinutos < 0  // Case seja negativo, o prg. subtrai 1 hora do tempo e soma nos minutos
		nTime --
		nMinutos := 1 + nMinutos
	EndIf
	nTime := (nTime+Int(nHORA))+nMinutos
Else
	// Caso nao achou ":", procura por "."
	If nPos == 0
		nPos:=AT(".",M->H6_TEMPO)
		If nPos > 0
			nTime := Val(M->H6_TEMPO)
		EndIf
	Else
		nTime := Val(Substr(M->H6_TEMPO,1,nPos-1)+"."+Substr(M->H6_TEMPO,nPos+1,2))
	EndIf
EndIf

Return nTime

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  VED412    ºAutor  Willian Wamser    º Data ³  04/05/21  	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função que monta a tela de movimentação de endereço.		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MTA681OQ()

	//Private oDlgObs

	Private cMemObs:=""
	Private lCkxCoord:=.F.

	oDlgObs := MsDialog():New(1,1,255/*altura */,600/*largura */,OemToAnsi("Observações da qualidade"),,,.F.,/*DS_MODALFRAME*//*remove BOTÃO X*/,,,,oMainWnd,.T.,,,.F.)
	oDlgObs:lMaximized := .F.
	oDlgObs:lEscClose  := .F.

	//Painéis
	oPnlTot := TPanel():New(nil,nil,,oDlgObs,,.T.,.F.,,,600/*Largura */,400/*Altura */,,)
	//oPnlTot:Align :=

	oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,380,,)
	oPnlCab:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,20,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM
	
	//Campos
	oMemoObs := tMultiget():new(05,05,bSetGet(cMemObs),oPnlCab,292,92,,,,,,.T.,,,,,,.F.,,,,,,'Observação',1)

	//Botões
	oBotGravar   := TButton():New(106,242,"&Gravar",oPnlCab,{|| fBtnGravar() },55,16,,,,.T.)

	Activate msDialog oDlgObs Centered

Return

Static Function fBtnGravar()
	fAlteraSH6()
	Aviso("Observações da qualidade","Observação salva com sucesso.",{"Ok"})
	Close(oDlgObs)
return

Static Function fAlteraSH6()

	DbSelectArea("SH6")

	RecLock("SH6", .F.)		
		SH6->H6_OBSQUAL:= SH6->H6_OBSQUAL+Chr(13)+Chr(10)+cMemObs+" ("+UsrRetName(RetCodUsr())+" - "+DTOC(Date())+" | "+Time()+")" 
	MsUnLock() //Confirma e finaliza a operação

Return
