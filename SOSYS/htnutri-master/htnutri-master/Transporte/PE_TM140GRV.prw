#INCLUDE "PROTHEUS.CH"
#DEFINE  ENTER CHR(13)+CHR(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TM140GRV ºAutor  ³ Fabiano Pereira    º Data ³ 30/04/2018  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Este Ponto de Entrada, localizado no TMSA140 			  º±±
±±º          ³ (Geração de Viagens Transferência), é executado após       º±±
±±º          ³ Incluir/Alterar/Excluir uma determinada viagem de          º±±   
±±º          ³ Transferência. 					 						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PE utilizado para gerar operacoes nas viagens de retorno	  º±±
±±º          ³                       					 		 		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ HTNUTRI													  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
*********************************************************************
User Function TM140GRV()
*********************************************************************
Local aArea 	:= GetArea()
Local nSeq := 0
Local nOpcx		:=	ParamIxb[01]
Local cViagem 	:=	DTQ->DTQ_VIAGEM
Local cFilOrig	:=	DTQ->DTQ_FILORI
Local cSequenc	:=	'000000'
 
DbSelectArea('DTW');DbSetOrder(1);DbGoTop()
If !DbSeek(xFilial('DTW')+cFilOrig+cViagem, .F.) // DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_SEQUEN

	For nSeq := 1 To 2
	
		cSequenc 	:=	Soma1(cSequenc)
		cAtividade	:=	IIF(nSeq==1, '049', '050')
	
      RecLock('DTW', .T.)
	      DTW->DTW_FILORI	:=	cFilOrig
	      DTW->DTW_VIAGEM	:=	cViagem
	      DTW->DTW_SEQUEN	:=	cSequenc
	      DTW->DTW_TIPOPE	:=	'1'
	      DTW->DTW_DATPRE	:=	dDataBase
	      DTW->DTW_HORPRE	:=	Left(StrTran(Time(), ':',''),04)
	      DTW->DTW_SERVIC	:=	'021'
	      DTW->DTW_TAREFA	:=	'021'
	      DTW->DTW_ATIVID	:=	cAtividade
	      DTW->DTW_SERTMS	:=	'2'
	      DTW->DTW_TIPTRA	:=	'1'
	      DTW->DTW_FILATI	:=	'01'
	      DTW->DTW_STATUS	:=	'1'
	      DTW->DTW_FILATU	:=	'01'
	      DTW->DTW_CATOPE	:=	'1'
      MsUnLock()
    
    Next

EndIf

RestArea(aArea)
Return()
