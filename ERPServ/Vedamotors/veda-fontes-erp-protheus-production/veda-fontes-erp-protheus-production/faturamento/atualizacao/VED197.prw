#include "rwmake.ch"       


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED176    ºAutor  ³Fabricio Cargnin    º Data ³  04/06/19   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cadastro de amarração Vendedor x Tabela de Preços           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED197()     
************************

	aRotina    := {{OemToAnsi("Pesquisar")  			,'AxPesqui'					,0			,1},;
            	   	{OemToAnsi("Inclusao")    			,'U_VD197(3)'		,0			,2},;
            	   	{OemToAnsi("Alteracao")    			,'U_VD197(4)'		,0			,2},;
               		{OemToAnsi("Excluir")    			,'AxExclui'		,0			,5} }

DbSelectArea("SZJ")
DbSetOrder(1)

mBrowse(06, 01, 22, 75, "SZJ")


Return


User Function VD197(nOpc)     
***************************
Local aGestD:={}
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
//³ Array com descricao dos campos do Cabecalho do Modelo 2      ³
//À==============================================================Ù
aC:={}
//¦ Variaveis do Cabecalho do Modelo 2           ¦//+----------------------------------------------+
cVend:=Space(6)
AADD(aC,{"cVend" ,{015,010} ,"Vendedor","@!",'ExistCpo("SA3")',"SA3",})

//Ú==============================================================¿
//³ Montando aHeader                                             ³
//À==============================================================Ù

nUsado:=0
dbSelectArea("SX3")
SX3->(DBSetOrder(1))
dbSeek("SZJ")
aHeader:={}
While !Eof().And.(x3_arquivo=="SZJ")
	If !Alltrim(X3_CAMPO)$"ZJ_VEND"
		If X3USO(x3_usado).And.cNivel>=x3_nivel.AND.X3_CONTEXT<>"V"
	              nUsado:=nUsado+1
	              Aadd(aHeader,{X3_TITULO, x3_campo, x3_picture,;
	                    x3_tamanho, x3_decimal,x3_valid,;
	                    x3_usado, x3_tipo, x3_arquivo, x3_context } )
	    Endif
    Endif
    dbSkip()
End

nUsado:=nUsado+1
Aadd(aHeader,{"REG", "REG","9999999999" ,10, 0,".F."," ", "N", "", "" } )


//Ú==============================================================¿
//³ Montando aCols                                               ³
//À==============================================================Ù

aCols:={}

aGestD:={"ZJ_CODTAB"}

If nOpc==3              

      AADD(aCols,Array(nUsado+1))
      For _ni:=1 to nUsado-1
          aCols[len(aCols)][_ni]:=Criavar(aHeader[_ni,2],.t.)
      Next
      aCols[Len(aCols),nUsado]:=0
      aCols[Len(aCols),nUsado+1]:=.F.


Else
	dbSelectArea("SZJ")
	
	SZJ->(dbSetOrder(1))
	SZJ->(dbseek(xfilial("SZJ") + SZJ->ZJ_VEND))
	cVend:=SZJ->ZJ_VEND
	
	While SZJ->(!Eof()) .And. xfilial("SZJ") == SZJ->ZJ_FILIAL .and. SZJ->ZJ_VEND==cVend
	      AADD(aCols,Array(nUsado+1))
	      For _ni:=1 to nUsado-1
	          aCols[len(aCols)][_ni]:=&(aHeader[_ni,2])
	      Next
	      aCols[Len(aCols),nUsado]:=SZJ->(Recno())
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
cTitulo:="Amarracao Vendedor x Tab.Preços"

//Ú==============================================================¿
//³ Array com descricao dos campos do Rodape do Modelo 2         ³
//À==============================================================Ù
aR:={}
//Ú==============================================================¿
//³ Array com coordenadas da GetDados no modelo2                 ³
//À==============================================================Ù
///aCGD:={20,5,200,450}
///aCGD:={20,5,130,315}
aCGD:={052,40,130,287}
//Ú==============================================================¿
//³ Validacoes na GetDados da Modelo 2                           ³
//À==============================================================Ù
lRetMod2:=	Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk,aGestD)

If lRetMod2
	For c:=1 to len(aCols)
		If !aCols[c][len(aHeader)+1]
			If aCols[c][len(aHeader)]==0
				Reclock("SZJ",.T.)
				SZJ->ZJ_FILIAL:=xFilial("SZJ")
				SZJ->ZJ_VEND:=cVend
			Else  
				SZJ->(DBGoto(aCols[c][len(aHeader)]))
				Reclock("SZJ",.F.)
			Endif
			For i:=1 to len(aHeader)-1
				&("SZJ->"+aHeader[i][2]):=aCols[c][i]
			Next i
			SZJ->(MSUnlock())       
		Else
		  	If aCols[c][len(aHeader)]<>0
				SZJ->(DBGoto(aCols[c][len(aHeader)]))
				Reclock("SZJ",.F.)
				SZJ->(DBDelete())
				SZJ->(MSUnlock())
		    Endif
		Endif
	Next c

Endif

DBSelectArea("SZJ")
DBSeek(xFilial("SZJ")+cVend)

Return