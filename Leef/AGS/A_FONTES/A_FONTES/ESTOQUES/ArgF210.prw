#Include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³ARGF210   ºAutor  ³Marcelo Tarasconi   º Data ³  25/02/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Funcao para validar o CC informado pois a tabela CTT foi comº±±
±±º          ³partilhada para atender a necessidade pois os CC para as    º±±
±±º          ³empresas do grupo sao 95% iguais                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ArgF210(cCC)

Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaCTT := CTT->(GetArea())

if alltrim(cCC) == ''

   //Alert('Centro de custo não informado!' )
   lRet := .T.
else 

	dbSelectArea('CTT')
	dbSetOrder(1)
	dbSeek(xFilial('CTT')+cCC,.f.)  
	 
	If !Empty(CTT->CTT_VLDEMP) .and. !SubStr(cFilant,1,2) $ CTT->CTT_VLDEMP 

	   Alert('Este Centro de Custo não pode ser usado para esta empresa. Somente para empresas => ' + Alltrim(CTT->CTT_VLDEMP) )
	   lRet := .F.
   EndIf
EndIf

restarea(aArea)  
restarea(aAreaCTT)  
Return(lRet)