#INCLUDE "PROTHEUS.CH"
#INCLUDE "rwmake.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT110TEL  ºAutor  ³henrique Martins    º Data ³  16/08/22   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função responsavel por incluir campos customizados na tela º±±
±±º          ³ de solicitação de compras                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ COMFICA                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT110TEL()

	Local oNewDialog := PARAMIXB[1]
	Local aPosGet    := PARAMIXB[2]
	Local nOpcx      := PARAMIXB[3]
	//Local nReg := PARAMIXB[4]
	Local oGet1
	Local oGet2

	Public cEmail  := IIF(nOpcx == 3,UsrRetMail(RetCodUsr()),SC1->C1_XEMAIL)
	//Public cEmail := IIF(nOpcx == 3,"henrique@remopolimeros.com.br","teste@teste.com")
	Public cTel    := IIF(nOpcx == 3,space(60),SC1->C1_XTEL)
	Public cEndent := IIF(nOpcx == 3,space(120),SC1->C1_XENDENT)
	Public cDescFil :=  Alltrim(Posicione("SM0",1,"01"+cFilAnt,"M0_FILIAL"))

		//aadd(aPosGet[1],0)
		//aadd(aPosGet[1],0)

		@ 65,aPosGet[2,1] Say 'E-mail' Pixel Size 40,9 Of oNewDialog
		@ 66,aPosGet[2,2] MSGET oGet1 Var cEmail Size 092, 011 VALID !Vazio() When .F. Of oNewDialog Colors 0, 16777215 Pixel

		@ 65,aPosGet[1,3] Say 'Telefone.' Pixel Size 40,9 Of oNewDialog
		@ 66,aPosGet[1,4] MSGET oGet2 Var cTel Size 092, 011 VALID !Vazio() Of oNewDialog Colors 0, 16777215 Pixel

		@ 65,aPosGet[1,5] Say 'Endereço Entrega.' Pixel Size 60,9 Of oNewDialog
		@ 66,aPosGet[1,6]-20 MSGET oGet2 Var cEndent Size 120, 011 When .T. Of oNewDialog Colors 0, 16777215 Pixel

Return


User Function MT110GET()

	Local aRet:= PARAMIXB[1]

	aRet[2,1] := 100
	aRet[1,3] := 100

Return(aRet)
