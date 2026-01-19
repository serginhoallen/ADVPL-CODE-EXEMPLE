#include "rwmake.ch"       


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED176    ºAutor  ³Microsiga           º Data ³  07/04/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED176()     
**********************

	aRotina    := {{OemToAnsi("Pesquisar")  			,'AxPesqui'					,0			,1},;
    	           	{OemToAnsi("Visual.")    			,'AxVisual'			,0			,2},;
            	   	{OemToAnsi("Inclusao")    			,'U_VED176M(3)'		,0			,2},;
            	   	{OemToAnsi("Alteracao")    			,'U_VED176M(4)'		,0			,2},;
               		{OemToAnsi("Excluir")    			,'AxExclui'		,0			,5} }

DbSelectArea("ZT2")
DbSetOrder(1)
mBrowse(06, 01, 22, 75, "ZT2")


Return


User Function VED176M(nOpc)     
***************************

Local _ni,i,c
SetPrvt("NOPCX,NUSADO,AHEADER,SCAMPO,SPREF,SNUMDUPL")
SetPrvt("ACOLS,_NI,NLINGETD,CTITULO,AC,AR")
SetPrvt("ACGD,CLINHAOK,CTUDOOK,LRETMOD2,")


//Ú==============================================================¿
//³ Opcao de acesso para o Modelo 2                              ³
//À==============================================================Ù
// 3,4 Permitem alterar getdados e incluir linhas
// 6 So permite alterar getdados e nao incluir linhas
// Qualquer outro numero so visualiza

nOpcx:=3
//Ú==============================================================¿
//³ Montando aHeader                                             ³
//À==============================================================Ù
nUsado:=0
dbSelectArea("SX3")
dbSeek("ZT2")
aHeader:={}
While !Eof().And.(x3_arquivo=="ZT2")
	If X3USO(x3_usado).And.cNivel>=x3_nivel.AND.X3_CONTEXT<>"V"
              nUsado:=nUsado+1
              Aadd(aHeader,{X3_TITULO, x3_campo, x3_picture,;
                    x3_tamanho, x3_decimal,x3_valid,;
                    x3_usado, x3_tipo, x3_arquivo, x3_context } )
	Endif
    dbSkip()
End

nUsado:=nUsado+1
Aadd(aHeader,{"REG", "REG","9999999999" ,10, 0,".F."," ", "N", "", "" } )


//Ú==============================================================¿
//³ Montando aCols                                               ³
//À==============================================================Ù

aCols:={}

If nOpc==3

      AADD(aCols,Array(nUsado+1))
      For _ni:=1 to nUsado-1
          aCols[len(aCols)][_ni]:=Criavar(aHeader[_ni,2],.t.)
      Next
      aCols[Len(aCols),nUsado]:=0
      aCols[Len(aCols),nUsado+1]:=.F.


Else
	dbSelectArea("ZT2")
	
	ZT2->(dbSetOrder(1))
	ZT2->(dbseek(xfilial("ZT2") + DTOS(ZT2->ZT2_DATA)))
	dData:=ZT2->ZT2_DATA
	
	While ZT2->(!Eof()) .And. xfilial("ZT2") + ZT2->ZT2_FILIAL.and. ZT2->ZT2_DATA ==dData
	      AADD(aCols,Array(nUsado+1))
	      For _ni:=1 to nUsado-1
	          aCols[len(aCols)][_ni]:=&(aHeader[_ni,2])
	      Next
	      aCols[Len(aCols),nUsado]:=ZT2->(Recno())
	      aCols[Len(aCols),nUsado+1]:=.F.
	      dbSkip()
	EndDo
	

Endif


//Ú==============================================================¿
//³ Variaveis do Rodape do Modelo 2                              ³
//À==============================================================Ù
nLinGetD:=0

//Ú==============================================================¿
//³ Titulo da Janela                                             ³
//À==============================================================Ù
cTitulo:="Lançamentos Contabeis Veda"

//Ú==============================================================¿
//³ Array com descricao dos campos do Cabecalho do Modelo 2      ³
//À==============================================================Ù
aC:={}

//Ú==============================================================¿
//³ Array com descricao dos campos do Rodape do Modelo 2         ³
//À==============================================================Ù
aR:={}
//Ú==============================================================¿
//³ Array com coordenadas da GetDados no modelo2                 ³
//À==============================================================Ù
aCGD:={20,5,130,315}

//Ú==============================================================¿
//³ Validacoes na GetDados da Modelo 2                           ³
//À==============================================================Ù
lRetMod2:=Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk)

If lRetMod2
	For c:=1 to len(aCols)
		If !aCols[c][len(aHeader)+1]
			If aCols[c][len(aHeader)]==0
				Reclock("ZT2",.T.)
				ZT2->ZT2_FILIAL:=xFilial("ZT2")
			Else  
				ZT2->(DBGoto(aCols[c][len(aHeader)]))
				Reclock("ZT2",.F.)
			Endif
			For i:=1 to len(aHeader)-1
				&("ZT2->"+aHeader[i][2]):=aCols[c][i]
			Next i
			ZT2->(MSUnlock())       
		Else
		  	If aCols[c][len(aHeader)]<>0
				ZT2->(DBGoto(aCols[c][len(aHeader)]))
				Reclock("ZT2",.F.)
				ZT2->(DBDelete())
				ZT2->(MSUnlock())
		    Endif
		Endif
	Next c

Endif

DBSelectArea("ZT2")

Return