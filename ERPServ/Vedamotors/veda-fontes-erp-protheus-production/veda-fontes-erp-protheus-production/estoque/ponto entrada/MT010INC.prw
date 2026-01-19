#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  MT010ALT  º Autor ³ AP7 IDE		     º Data ³  24/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao: Ponto de Entrada para complementar a inclusão no cadastro   º±±
±±ºDescricao: do Produto.                                                 º±±
±±ºEm que ponto: Após incluir o Produto,este Ponto de Entrada nem confirmaº±±
±±ºEm que ponto: nem cancela a operação, deve ser utilizado para gravar   º±±
±±ºEm que ponto: arquivos/campos do usuário, complementando a inclusão.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºLocalização: A010Inclui                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MT010INC
********************

/*    Desabilitaado em 08/06/2018 com o compartilhamento da tabela SB1
aArea 	:= GetArea()
nRecNo	:= RECNO()

If cFilant == "01"
	If B1_TIPO $ "PA#PI"
		cMens := OemToAnsi("Confirma gravação deste produto na base de dados da (FILIAL) ")

		If MsgYesNo(cMens,OemToAnsi("ATEN€AO"))
			Processa( { || _mt010proc() }, cCadastro, OemtoAnsi("Replica Produtos...") )
		EndIf
	EndIf
EndIf

RestArea(aArea)
dbSelectArea("SB1")
dbGoTo(nRecno)

       
//**** PERMITE INCLUIR REGISTRO EM SB2 E SB9
if MsgBox ("Deseja Criar SALDOS? " +chr(13)+"","VEDAMOTORS","YESNO")
	CriarSALDOS()   
Endif
//****************************************************
*/

 Local aArea := GetArea()
  
	If(SuperGetMV("MT010PC2UN",.F.,"/C/D/"))

		If(SB5->B5_EAN14MT<>"S") //Se não for EAN14 Multiplo
			If(SB5->B5_EAN141B=='2')
					
				RecLock('SB1', .F.)
					SB1->B1_CONV:=SB5->B5_EAN141
					SB1->B1_TIPCONV:='D'
					SB1->B1_SEGUM:='CX'
				SB1->(MsUnlock())

				ElseIf (SB5->B5_EAN142B=='2')
					
					RecLock('SB1', .F.)
						SB1->B1_CONV:=SB5->B5_EAN142
						SB1->B1_TIPCONV:='D'
						SB1->B1_SEGUM:='CX'
					SB1->(MsUnlock())

				ElseIf (SB5->B5_EAN143B=='2')
					
					RecLock('SB1', .F.)
						SB1->B1_CONV:=SB5->B5_EAN143
						SB1->B1_TIPCONV:='D'
						SB1->B1_SEGUM:='CX'
					SB1->(MsUnlock())

				ElseIf (SB5->B5_EAN144B=='2')
				
					RecLock('SB1', .F.)
						SB1->B1_CONV:=SB5->B5_EAN144
						SB1->B1_TIPCONV:='D'
						SB1->B1_SEGUM:='CX'
					SB1->(MsUnlock())
					
				ElseIf (SB5->B5_EAN145B=='2')
					
					RecLock('SB1', .F.)
						SB1->B1_CONV:=SB5->B5_EAN145
						SB1->B1_TIPCONV:='D'
						SB1->B1_SEGUM:='CX'
					SB1->(MsUnlock())

				ElseIf (SB5->B5_EAN146B=='2')

					RecLock('SB1', .F.)
						SB1->B1_CONV:=SB5->B5_EAN146
						SB1->B1_TIPCONV:='D'
						SB1->B1_SEGUM:='CX'
					SB1->(MsUnlock())

				ElseIf (SB5->B5_EAN147B=='2')
					
					RecLock('SB1', .F.)
						SB1->B1_CONV:=SB5->B5_EAN147
						SB1->B1_TIPCONV:='D'
						SB1->B1_SEGUM:='CX'
					SB1->(MsUnlock())

				ElseIf (SB5->B5_EAN148B=='2')
					
					RecLock('SB1', .F.)
						SB1->B1_CONV:=SB5->B5_EAN148
						SB1->B1_TIPCONV:='D'
						SB1->B1_SEGUM:='CX'
					SB1->(MsUnlock())
					
			EndIf
		ElseIf(SB5->B5_EAN14MT=="S") //Se for EAN14 Multiplo
            RecLock('SB1', .F.)
                SB1->B1_CONV:=1
                SB1->B1_TIPCONV:='D'
                SB1->B1_SEGUM:='UN'
            SB1->(MsUnlock())
        EndIf
		
		RestArea(aArea)

	EndIf

	If(SB5->B5_CODCAT<>'' .and. !Empty(SB5->B5_CODCAT))
		U_inAltACV(SB1->B1_COD,SB5->B5_CODCAT)
	EndIf

Return

Static Function _mt010proc()
*************************
//Devem ser passados no array(s) todos os campos obrigatorios

Local aVetor := {}
_cFilant	:= cFilant
lMsErroAuto := .F.
lMsHelpAuto := .T.

aVetor:= {     	{"B1_FILIAL"  ,"02"				,Nil},;
				{"B1_COD"     ,B1_COD	    	,Nil},;
 				{"B1_CODITE"  ,B1_CODITE        ,Nil},;
 				{"B1_DESC"    ,B1_DESC          ,Nil},;
				{"B1_TIPO"    ,B1_TIPO          ,Nil},; 
				{"B1_UM"      ,B1_UM            ,Nil},; 
				{"B1_LOCPAD"  ,"01"             ,Nil},; 
				{"B1_GRUPO"   ,B1_GRUPO         ,Nil},; 
				{"B1_TE"      ,"150"            ,Nil},; 
				{"B1_TS"      ,B1_TS            ,Nil},; 
				{"B1_CONTA"   ,B1_CONTA     ,Nil},; 
				{"B1_IMPORT"  ,"N"              ,Nil},; 
				{"B1_ANUENTE" ,"2"              ,Nil},; 
				{"B1_ORIGEM"  ,"0"              ,Nil},; 
				{"B1_PICM"    ,0                ,Nil},; 
				{"B1_IPI"     ,B1_IPI            ,Nil},; 
				{"B1_POSIPI"  ,B1_POSIPI        ,Nil},; 
				{"B1_PRV1"    ,0                ,Nil},; 
				{"B1_TIPOCQ"  ,B1_TIPOCQ        ,Nil},; 
				{"B1_CONTRAT" ,B1_CONTRAT       ,Nil},; 
				{"B1_LOCALIZ" ,B1_LOCALIZ       ,Nil},; 
				{"B1_CODBAR"  ,B1_COD           ,Nil},; 
				{"B1_IRRF"    ,B1_IRRF          ,Nil},; 
				{"B1_CONTSOC" ,B1_CONTSOC       ,Nil},; 
				{"B1_CLIENTE" ,B1_CLIENTE       ,Nil},; 
				{"B1_LISTA"   ,B1_LISTA         ,Nil},; 
				{"B1_PROC"    ,"R00013"         ,Nil},; 
				{"B1_LOJPROC" ,"01"             ,Nil},; 
				{"B1_LOCFIS"  ," "              ,Nil},; 
				{"B1_QE"      ,B1_QE            ,Nil},; 
				{"B1_EMIN"    ,0                ,Nil},; 
				{"B1_LE"      ,0                ,Nil},; 
				{"B1_LM"      ,0                ,Nil},; 
				{"B1_PE"      ,90               ,Nil},; 
				{"B1_TIPE"    ,"D"              ,Nil},; 
				{"B1_LISTA"   ,B1_LISTA         ,Nil},; 
				{"B1_DESENV"  ,"TRANSF. AUTO"   ,Nil},; 
				{"B1_DESC_P"  ,B1_DESC_P        ,Nil},; 
				{"B1_DESC_GI" ,B1_DESC_GI       ,Nil},; 
				{"B1_DESC_I"  ,B1_DESC_I        ,Nil},; 
				{"B1_CUSTD"     ,B1_CUSTD      ,Nil},;
				{"B1_UPRC"     ,B1_UPRC         ,Nil},;
				{"B1_MRP"     ,B1_MRP           ,Nil}} 				
cFilant	:= "02"				
MSExecAuto({|x,y| Mata010(x,y)},aVetor,3) //Inclusao

If lMsErroAuto
//	Alert("Erro ao gravar o produto na filai..... VERIFIQUE......")
	MostraErro()
	DisarmTransaction()
	Break
Endif
cFilant	:= _cFilant

Return 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT010INC  ºAutor  ³Microsiga           º Data ³  09/30/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static Function CriarSALDOS()
*****************************

CriaSB2(SB1->B1_COD,SB1->B1_LOCPAD)  /// Alterado por Fabricio em 30/09/16 para uso de função padrão

/*
	//GRAVANDO EM SB2
	RecLock("SB2",.T.)
	SB2->B2_FILIAL		:= xFilial("SB1")
	SB2->B2_COD 			:= SB1->B1_COD
	SB2->B2_LOCAL		:= SB1->B1_LOCPAD
	SB2->B2_USAI			:= dDatabase
	SB2->B2_DINVENT	:= dDatabase
	dbUnlock()
	MsUnlock()


	//GRAVANDO EM SB9
	RecLock("SB9",.T.)
	SB9->B9_FILIAL	:= xFilial("SB1")
	SB9->B9_COD 		:= SB1->B1_COD
	SB9->B9_LOCAL	:= SB1->B1_LOCPAD
///	SB9->B9_DATA 	:= dDatabase
	dbUnlock()
	MsUnlock()	
*/
	
Return

/*/{Protheus.doc} inAltACV
(Função criada para criar ou alterar o registro dentro da tabela ACV. )
@type user function
@author Willian Wamser
@since 29/02/2024
@version version
@param cProduto, String, Código do produto
@param cCategoria, String, Código da categoria
/*/
User Function inAltACV(cProduto,cCategoria)

	dbSelectArea("ACV")
	dbSetOrder(5)
	If(!dbSeek(xFilial("ACV")+cProduto))

		If(Reclock("ACV" , .T.))
			ACV->ACV_FILIAL:=xFilial("ACV")
			ACV->ACV_CODPRO:=cProduto
			ACV->ACV_CATEGO:=cCategoria
			ACV->ACV_SEQPRD:='1'
			ACV->(MSUnlock())
		EndIf

	Else

		Reclock("ACV" , .F.)
			ACV->ACV_CATEGO:=cCategoria
		ACV->(MSUnlock())
	EndIf

Return
