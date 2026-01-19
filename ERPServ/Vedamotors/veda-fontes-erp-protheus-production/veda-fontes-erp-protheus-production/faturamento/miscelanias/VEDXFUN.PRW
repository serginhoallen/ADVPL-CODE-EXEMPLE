#include "protheus.ch"
#include "topconn.ch"
#Include "ap5mail.ch"
#include "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  02/08/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotinas genericas VedaMotors                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHasGroup  บAutor  ณFabricio Cargnin    บ Data ณ  02/08/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna true ou false se o usuแrio pertence ao grupo        บฑฑ
ฑฑบ          ณinformado                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function hasGroup(cGrupo,lAdmin,cVDUserName)
**************************************************
Local i
Local aGrupos
///Default cVDUser		:=__cUserId
Default cVDUserName	:=cUserName

aGrupos  	:= UsrRetGrp ( cVDUserName  )

nPos := aScan(aGrupos,cGrupo)

If lAdmin.and.nPos==0             /// Quando usuแrio estแ no grupo de Administradores  retorna .T.
	nPos := aScan(aGrupos,"000000")
Endif

If lAdmin.and.__cUSERID=="000000" /// Quando usuแrio Admin retorna .T.
	nPos:=1
Endif

Return nPos <> 0


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  08/05/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a quantidade a SUBTRAIR do saldo disponivel do sis- บฑฑ
ฑฑบ          ณtema na anแlise de saldo disponivel na libera็ใo de estoque บฑฑ
ฑฑบ          ณdo pedido de vendas. (Usado PE MTA440L)                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function AvlSldPCP()
*************************
Local nSaldo	:=0
Local cQuery    :=""

If SC6->C6_VDLIBES<>"Z"  /// Analise de um item que passou pelo processo de libera็ใo de estoque anteriormente desconsiderando o saldo
	If U_fVDProdI(SC6->C6_PRODUTO)	/// Produto ้ importado
		nSaldo:=-99999999
	Endif
Endif

Return nSaldo



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVDEnvMail บAutor  ณFabricio Cargnin    บ Data ณ  08/17/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para envio de e-mail simples                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*/{Protheus.doc} VDEnvMail
//TODO Descri็ใo auto-gerada.
@author Geison
@since 13/01/2020
@version 1.0
@return ${return}, ${return_description}
@param cMensagem, characters, descricao
@param cTitulo, characters, descricao
@param cDestinat, characters, descricao
@param cArquivo, characters, descricao
@param cAccount, characters, descricao
@param cProcIdent, characters, descricao
@type function
/*/
/*/{Protheus.doc} VDEnvMail
//TODO Descri็ใo auto-gerada.
@author Geison
@since 13/01/2020
@version 1.0
@return ${return}, ${return_description}
@param cMensagem, characters, descricao
@param cTitulo, characters, descricao
@param cDestinat, characters, descricao
@param cArquivo, characters, descricao
@param cAccount, characters, descricao
@param cProcIdent, characters, descricao
@type function
/*/
/*/{Protheus.doc} VDEnvMail
//TODO Descri็ใo auto-gerada.
@author Geison
@since 13/01/2020
@version 1.0
@return ${return}, ${return_description}
@param cMensagem, characters, descricao
@param cTitulo, characters, descricao
@param cDestinat, characters, descricao
@param cArquivo, characters, descricao
@param cAccount, characters, descricao
@param cProcIdent, characters, descricao
@type function
/*/
/*/{Protheus.doc} VDEnvMail
//TODO Descri็ใo auto-gerada.
@author Geison
@since 13/01/2020
@version 1.0
@return ${return}, ${return_description}
@param cMensagem, characters, descricao
@param cTitulo, characters, descricao
@param cDestinat, characters, descricao
@param cArquivo, characters, descricao
@param cAccount, characters, descricao
@param cProcIdent, characters, descricao
@type function
/*/
/*/{Protheus.doc} VDEnvMail
//TODO Descri็ใo auto-gerada.
@author Geison
@since 13/01/2020
@version 1.0
@return ${return}, ${return_description}
@param cMensagem, characters, descricao
@param cTitulo, characters, descricao
@param cDestinat, characters, descricao
@param cArquivo, characters, descricao
@param cAccount, characters, descricao
@param cProcIdent, characters, descricao
@type function
/*/
User Function VDEnvMail(cMensagem,cTitulo,cDestinat,cArquivo,cAccount,cProcIdent)
********************************************************************************

Local cServer    := AllTrim(GetMV("MV_RELSERV"))
Local cPassword  := AllTrim(GetMV("MV_RELPSW"))

Default cAccount := AllTrim(GetMV("MV_RELACNT"))
Default cProcIdent:="INDEFINIDO"

cMensagem := If(cMensagem == Nil,"Envio automแtico.",cMensagem)
cTitulo   := If(cTitulo   == Nil,"Enviado automaticamente",cTitulo)
cArquivo  := If(cArquivo  == Nil,"",cArquivo)

Connect SMTP Server cServer Account cAccount Password cPassword Result lConectou

MailAuth(cAccount, cPassword)

Send Mail From cAccount To cDestinat Subject cTitulo Body cMensagem Attachment cArquivo Result lEnviado

cMensagem := "Sem comunica็ใo com o servidor SMTP, cheque os parametros do sistema referente a SMTP!"

Get Mail Error cMensagem
ConOut(cMensagem)

Disconnect SMTP Server Result lDisConectou

If !lEnviado
	Alert("Falha no envio do email: " +cTitulo +" para "+cDestinat)
Endif

U_VDGRAVLG(cProcIdent,cDestinat,cTitulo,cMensagem,If(lEnviado,"E","F"))

Return lEnviado


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfVDProdI  บAutor  ณFabricio Cargnin    บ Data ณ  08/18/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se produto ้ importado conforme conceitos do PCP   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fVDProdI(cProduto)
********************************
Local lRet:=.F.
Local aSave1:=SB1->(GetArea())
Local cGrpLibEs :=SuperGetMV("VD_GRPLBES",.F.,"/C/D/")

SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+cProduto))

///If SB1->B1_TIPO=="PA"       //// Retirado regra pois existem diversos produtos tipo ME e MP que sใo tratados como importados comprados direto

If Subs(SB1->B1_GRUPO,1,1)$cGrpLibEs   /// REGRA 01 - Produtos do grupo de importados que quando nใo existe estoque nใo sใo considerados na anแlise
	lRet:=.T.  //// Rever TESTE
Else
	//// Regra 02 - Verifico se existe OP suspensa para o item em aberto-- Produtos que passam apenas pelo processo de embalagem/etiquetagem e que tamb้m devem ser liberados
	
	cQuery:= " SELECT TOP 1 C2_PRODUTO FROM "+RetSqlTab("SC2")
	cQuery+= " WHERE "+RetSqlFil("SC2")
	cQuery+= "    AND C2_PRODUTO='"+cProduto+"'"
	cQuery+= " 	  AND C2_DATRF=' ' AND C2_SIT='U' "
	cQuery+= " 	  AND "+RetSqlDel("SC2")
	
	If Select("QRYPCP1") <> 0
		dbSelectArea("QRYPCP1")
		dbCloseArea("QRYPCP1")
	Endif
	
	TCQUERY cQuery NEW ALIAS "QRYPCP1"
	
	If QRYPCP1->(!Eof())
		lRet:=.T.  //// Rever TESTE
	Endif
	
	dbCloseArea("QRYPCP1")
	
Endif

///Endif

RestArea(aSave1)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  09/20/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna saldo separado de produtos (Z06) de pedidos que     บฑฑ
ฑฑบ          ณsofreram altera็ใo e tiveram seu saldo em estoque bloqueado บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function AvlSldSep(cPedido, cProduto)
******************************************
Local nSeparado
Local cQuery:=""
/*
cQuery:= "  SELECT ISNULL(SUM(Z06_QTPED),0)  QTPED FROM  "
cQuery+= " ( SELECT  DISTINCT Z06_PEDIDO, Z06_PRODUT, Z06_QTPED FROM "+RetSqlTab("Z06")
cQuery+="		LEFT JOIN "+RetSqlTab("SC9")+" ON "+RetSqlFil("SC9")+ " AND 	C9_PEDIDO=Z06_PEDIDO AND 	C9_PRODUTO=Z06_PRODUT AND "+RetSqlDel("SC9")
cQuery+= " 	WHERE "
cQuery+= " 		"+RetSqlFil("Z06")+ " AND "
cQuery+= " 		Z06_PRODUT='"+cProduto+"' AND "
cQuery+= " 		Z06_NF=' ' AND "
cQuery+= " 		Z06_PEDIDO<>'"+cPedido+"' AND "
cQuery+= " 	 	ISNULL(C9_NFISCAL,' ')=' ' AND "
cQuery+= " 	 	ISNULL(C9_BLEST,'02')<>' ' AND "
cQuery+= " 	 	ISNULL(C9_BLEST,'02')<>'10' AND "
cQuery+= " 		"+RetSqlDel("Z06")+ "  "
cQuery+= ") AS TAB "
*/

cQuery:= "  SELECT ISNULL(SUM(Z06_QTPED),0)  QTPED FROM  "
cQuery+= " ( SELECT  DISTINCT Z06_PEDIDO, Z06_PRODUT, Z06_QTPED FROM "+RetSqlTab("Z06")+","+RetSqlTab("SC9")
cQuery+= " WHERE "
cQuery+= " 		"+RetSqlFil("Z06")+ " AND "
cQuery+= " 		Z06_PRODUT='"+cProduto+"' AND "
cQuery+= " 		Z06_NF=' ' AND "
cQuery+= " 		Z06_PEDIDO<>'"+cPedido+"' AND "
cQuery+= " 		"+RetSqlFil("SC9")+ " AND "
cQuery+= " 		C9_PEDIDO=Z06_PEDIDO AND "
cQuery+= " 		C9_PRODUTO=Z06_PRODUT AND "
cQuery+= " 		C9_NFISCAL=' ' AND C9_BLEST<>' ' AND C9_BLEST<>'10' AND  "
cQuery+= " 		"+RetSqlDel("Z06")+ " AND "
cQuery+= " 		"+RetSqlDel("SC9")
cQuery+= "UNION ALL "
cQuery+= " SELECT DISTINCT Z06_PEDIDO, Z06_PRODUT, Z06_QTPED FROM "+RetSqlTab("Z06")
cQuery+= " WHERE "+RetSqlFil("Z06")+ " AND "
cQuery+= " 		Z06_PRODUT='"+cProduto+"' AND "
cQuery+= " 		Z06_NF=' ' AND "
cQuery+= " 		Z06_PEDIDO<>'"+cPedido+"' AND "
cQuery+= " 	NOT EXISTS (SELECT C9_PEDIDO FROM "+RetSqlTab("SC9")
cQuery+= "		   WHERE 	"+RetSqlFil("SC9")+" AND "
cQuery+= " 						C9_PEDIDO=Z06_PEDIDO AND "
cQuery+= " 						C9_PRODUTO=Z06_PRODUT AND "
cQuery+= " 		"+RetSqlDel("SC9")+ ") AND "
cQuery+= " 		"+RetSqlDel("Z06")+ " "
cQuery+= ") AS TAB "

If Select("TMP2") <> 0
	TMP2->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP2",.T.,.F.)

nSeparado:=	TMP2->QTPED

If Select("TMP2") <> 0
	TMP2->(dbCloseArea())
End


Return nSeparado


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  10/14/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna array com itens pendentes de libera็ใo de estoque  บฑฑ
ฑฑบ          ณ do pedido de bendas                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fVerPend(cNumPed)
*******************************
Local aItensPend:={}
Local cQuery:=""

cQuery:= " SELECT C9_PRODUTO, C9_QTDLIB FROM  "+RetSqlTab("SC9")
cQuery+= " WHERE "+RetSqlFil("SC9") +" AND C9_PEDIDO = '"+cNumPed+"'  AND C9_NFISCAL = ' ' AND C9_BLCRED = ' ' AND C9_BLEST= ' ' AND " +RetSqlDel("SC9")

If Select("TMPSC9") <> 0
	TMPSC9->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMPSC9",.T.,.F.)

If TMPSC9->(!Eof())
	
	cQuery:= " SELECT C9_PRODUTO, C9_QTDLIB FROM  "+RetSqlTab("SC9")
	cQuery+= " WHERE "+RetSqlFil("SC9") +" AND C9_PEDIDO = '"+cNumPed+"'  AND C9_NFISCAL = ' '  AND C9_BLCRED = ' ' AND C9_BLEST<>' ' AND " +RetSqlDel("SC9")
	
	TMPSC9->(dbCloseArea())
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMPSC9",.T.,.F.)
	
	While TMPSC9->(!Eof())
		aadd(aItensPend,{TMPSC9->C9_PRODUTO, TMPSC9->C9_QTDLIB})
		TMPSC9->(DBSkip())
	End
	
	TMPSC9->(dbCloseArea())
	
Endif

Return aItensPend

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  10/14/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o saldo de pedidos nใo liberados mas com reserva   บฑฑ
ฑฑบ          ณ de saldo pela rotina VED170                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function AvlSldRes(cPedido, cProduto)
******************************************
Local nReservado:=0
Local cQuery:=""

cQuery:= " SELECT SUM(C9_QTDLIB) RESERVADO FROM  "+RetSqlTab("SC9")
cQuery+= " WHERE "+RetSqlFil("SC9") +" AND C9_PRODUTO='"+cProduto+"'  AND C9_NFISCAL = ' '  AND C9_BLCRED = ' ' AND C9_BLEST<>' ' AND C9_PEDIDO <> '"+cPedido+"' AND C9_VDLIBES IN ('R','T') AND " +RetSqlDel("SC9")

If Select("TMPSC9") <> 0
	TMPSC9->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMPSC9",.T.,.F. )

nReservado:=TMPSC9->RESERVADO

TMPSC9->(dbCloseArea())

Return nReservado


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCpoRunAll บAutor  ณ Fabricio Cargnin   บ Data ณ  19/07/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para simular a digita็ใo de um campo.               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function CpoRunAll(nTipo, nLinha, cMacro, cCampo, lRunVld, lRunGat, uRetorno,aArray,aCabec)
************************************************************************************************
Local aArea     := GetArea()
Local aAreaSX3  := SX3->(GetArea())
Local lValido
Local cBkpRead  := __ReadVar

Default cMacro  := ""
Default lRunVld := .T.
Default lRunGat := .T.
Default aArray	:= "aCols"
Default aCabec	:= "aHeader"
cCampo := Padr(cCampo, 10)

SX3->(dbSetOrder(2))
If SX3->(dbSeek(cCampo))
	
	dbSelectArea(SX3->X3_Arquivo)
	
	If nTipo == 1
		
		__ReadVar := "M->" + cCampo
		
		lValido := .T.
		
		If lRunVld
			If lValido .And. !Empty(SX3->X3_Valid)
				lValido := &(SX3->X3_Valid)
			End
			
			If lValido .And. !Empty(SX3->X3_VldUser)
				lValido := &(SX3->X3_VldUser)
			End
		End
		
		If lRunGat
			If lValido
				RunTrigger(1,,cMacro,,cCampo)
			End
		End
		
	ElseIf nTipo == 2
		
		__ReadVar := "M->" + cCampo
		
		lValido := .T.
		
		If lRunVld
			&(__ReadVar) := &(aArray)[nLinha,gdFieldPos(cCampo)]
			///			&(__ReadVar) := &(aArray)[nLinha,gdFieldPos(cCampo,&(aCabec))]
			
			If lValido .And. !Empty(SX3->X3_Valid)
				lValido := &(SX3->X3_Valid)
			End
			
			If lValido .And. !Empty(SX3->X3_VldUser)
				lValido := &(SX3->X3_VldUser)
			End
		End
		
		If lRunGat
			If lValido
				RunTrigger(2, nLinha, cMacro,,cCampo)
			End
		End
	End
End

__ReadVar := cBkpRead

RestArea(aAreaSX3)
RestArea(aArea)

Return uRetorno



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  09/20/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna saldo separado de produtos (Z06) de pedidos que     บฑฑ
ฑฑบ          ณsofreram altera็ใo e tiveram seu saldo em estoque bloqueado บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function AvSepPed(cPedido, cProduto)
******************************************
Local lSeparado
Local cQuery:=""

cQuery:= " SELECT  DISTINCT Z06_PEDIDO, Z06_PRODUT, Z06_QTPED, C6_QTDVEN FROM "+RetSqlTab("Z06")+","+RetSqlTab("SC6")
cQuery+= " WHERE "
cQuery+= " 		"+RetSqlFil("Z06")+ " AND "
cQuery+= " 		Z06_PEDIDO='"+cPedido+"' AND "
cQuery+= " 		Z06_PRODUT='"+cProduto+"' AND "
cQuery+= " 		Z06_NF=' ' AND "
cQuery+= " 		"+RetSqlFil("SC6")+ " AND "
cQuery+= " 		C6_NUM=Z06_PEDIDO AND "
cQuery+= " 		C6_PRODUTO=Z06_PRODUT AND "
///cQuery+= " 		C9_NFISCAL=' ' AND C9_BLEST<>' ' AND C9_BLEST<>'10' AND  "
cQuery+= " 		"+RetSqlDel("Z06")+ "  "
cQuery+= " 		AND "+RetSqlDel("SC6")

If Select("TMP2") <> 0
	TMP2->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP2",.T.,.F.)

lSeparado:=(TMP2->Z06_QTPED==TMP2->C6_QTDVEN)   .and. TMP2->(!Eof())

If Select("TMP2") <> 0
	TMP2->(dbCloseArea())
End


Return lSeparado


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  08/07/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica diverg๊ncias entre separado e liberado            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fVerDiv(cNum,cSeq,lFat)
*************************************
Local cProdutos:=""
Local cQuerySC9:=""
Local lRet:=.F.
Default cSeq:=""
Default lFat:=.F.

cQuerySC9:=" SELECT C9_PRODUTO , C9_QTDLIB , C9_VDLIBES , C9_BLEST, C9_VEDSEQ, "
cQuerySC9+=" 	ISNULL( (SELECT SUM(Z06_QTLIB) FROM "+RetSqlName("Z06")+" Z06 WHERE Z06_FILIAL=C9_FILIAL AND Z06_PEDIDO=C9_PEDIDO AND C9_PRODUTO=Z06_PRODUT AND Z06.D_E_L_E_T_<>'*' AND Z06_NF=' '),0) AS Z06_QTLIB "
cQuerySC9+=" FROM "+RetSqlName("SC9")+" SC9,"+RetSqlName("SC6")+" SC6,"+RetSqlName("SF4")+" SF4 WHERE C9_FILIAL='"+xFilial("SC9")+"' AND C9_PEDIDO='"+cNum+"' AND C9_NFISCAL=' ' AND SC9.D_E_L_E_T_<>'*' "
cQuerySC9+=" 		 AND C6_FILIAL='"+xFilial("SC6")+"' AND C6_NUM=C9_PEDIDO AND C6_ITEM=C9_ITEM AND SC6.D_E_L_E_T_<>'*' "
cQuerySC9+=" 		 AND F4_FILIAL='"+xFilial("SF4")+"' AND F4_CODIGO=C6_TES AND F4_ESTOQUE='S'  AND SF4.D_E_L_E_T_<>'*' "

If lFat
	cQuerySC9+=" AND C9_VDLIBES='S' "
Endif

If !Empty(cSeq)
	cQuerySC9+=" AND C9_VEDSEQ='"+cSeq+"'    "
Endif

If Select("QRYDIV") <> 0
	QRYDIV->(dbCloseArea())
Endif

TCQUERY cQuerySC9 NEW ALIAS "QRYDIV"

While QRYDIV->(!Eof())
	If  QRYDIV->C9_QTDLIB<>QRYDIV->Z06_QTLIB
		cProdutos+=Alltrim(QRYDIV->C9_PRODUTO)+","
	Endif
	QRYDIV->(DBSkip())
End

If len(cProdutos)<>0
	U_fMsgBlq3("Itens com PROBLEMAS","Os seguintes itens apresentam diverg๊ncias entre separa็ใo","e libera็ใo de FATURAMENTO. Verifique c/o PCP! "," Itens: "+cProdutos)
Else
	cQuerySC9:=" SELECT DISTINCT Z06_PRODUT "
	cQuerySC9+=" FROM "+RetSqlName("Z06")+" Z06 WHERE Z06_FILIAL='"+xFilial("Z06")+"' AND Z06_PEDIDO='"+cNum+"'  AND Z06.D_E_L_E_T_<>'*' AND Z06_NF=' ' AND   "
	cQuerySC9+=" 	NOT EXISTS (SELECT C9_PRODUTO FROM "+RetSqlName("SC9")+" SC9 WHERE C9_FILIAL='"+xFilial("SC9")+"' AND C9_PEDIDO='"+cNum+"' AND C9_NFISCAL=' ' AND C9_BLEST=' ' AND C9_PRODUTO=Z06_PRODUT AND SC9.D_E_L_E_T_<>'*'  ) "
	
	If Select("QRYDIV") <> 0
		QRYDIV->(dbCloseArea())
	Endif
	
	TCQUERY cQuerySC9 NEW ALIAS "QRYDIV"
	
	While QRYDIV->(!Eof())
		cProdutos+=Alltrim(QRYDIV->Z06_PRODUT)+","
		QRYDIV->(DBSkip())
	End
	
	If len(cProdutos)<>0
		U_fMsgBlq3("Itens com PROBLEMAS","Os seguintes itens apresentam diverg๊ncias entre separa็ใo","e libera็ใo de FATURAMENTO. Verifique c/o PCP! "," Itens: "+cProdutos)
	Else
		lRet:=.T.
	Endif
	
Endif

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  08/04/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณUsado no fonte DANFEIII quando chamado pelo programa        บฑฑ
ฑฑบ          ณVED172 para imprimir apenas as notas geradas pelo usuแrio   บฑฑ
ฑฑบ          ณna DATABASE atual                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function fVerUser(aNotas,aXML)
***********************************
Local aValidNF	:={}
Local aValidXML	:={}
Local aArea
Local i:=1
///Local cVedUser:=PSWRet()[1][2]
Local cVedUser:=cUserName
Local aDeleta:={}
Local aSequen:=If(Type("a_172_Seq")=="U",{},a_172_Seq)  //// Chamada da tela de monitor de processos para impressใo de um processo especifico
Local lSeq:=len(aSequen)>0

If FunName()=="VED172"
	
	aArea:=SF2->(GetArea())
	SF2->(DBSetOrder(1))
	While i<=len(aNotas)
		If SF2->(DBSeek(xFilial("SF2")+PADR(aNotas[i][5],TamSx3("F2_DOC")[1])+Padr(aNotas[i][4],TamSx3("F2_SERIE")[1])))
			If !lSeq
				If Alltrim(SF2->F2_VDUSER)==Alltrim(cVedUser) .and. SF2->F2_EMISSAO==DDATABASE .and. SF2->F2_FIMP == "T"
					aadd(aValidNF,aNotas[i])
					aadd(aValidXML,aXML[i])
				Endif
			Else
				SC9->(DBSetOrder(6)) ///Serie NF + NF
				If SC9->(DBSeek(xFilial("SC9")+Padr(aNotas[i][4],TamSx3("C9_SERIENF")[1])+PADR(aNotas[i][5],TamSx3("C9_NFISCAL")[1]))).and.;
					Ascan(aSequen,SC9->C9_SEQFAT)>0
					aadd(aValidNF,aNotas[i])
					aadd(aValidXML,aXML[i])
				Endif
			Endif
		Endif
		i++
	End
	RestArea(aArea)
ElseIf FunName()=="VED177"   /// Impressใo de notas da Filial ---> Apenas notas de transfer๊ncias
	aArea:=SF2->(GetArea())
	SF2->(DBSetOrder(1))
	While i<=len(aNotas)
		If SF2->(DBSeek(xFilial("SF2")+PADR(aNotas[i][5],TamSx3("F2_DOC")[1])+Padr(aNotas[i][4],TamSx3("F2_SERIE")[1])))
			If Alltrim(SF2->F2_VDUSER)==Alltrim(cVedUser) .and. SF2->F2_CLIENTE=="22111 " .and. (SF2->F2_FIMP=="T".or. !l177News)
				aadd(aValidNF,aNotas[i])
				aadd(aValidXML,aXML[i])
			Endif
		Endif
		i++
	End
Else
	aValidNF:=aNotas
	aValidXML:=aXML
Endif

Return {aValidNF,aValidXML}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  05/05/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMensagem de erro com saida apenas pelo mouse (clicando em   บฑฑ
ฑฑบ          ณfechar da janela X)                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fMsgBlq3(cCabec,cMsn1,cMsn2,cMsn3)
**************************************************
Default cCabec:=" "
Default cMsn1:=" "
Default cMsn2:=" "
Default cMsn3:=" "

oDlgMsn := MSDialog():New(100,100,180,400,cCabec,,,,,CLR_BLACK,CLR_WHITE,,,.T.)

oSay1 := TSay():New( 10,005,{||cMsn1 },oDlgMsn,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE)
oSay2 := TSay():New( 18,005,{||cMsn2 },oDlgMsn,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE)
oSay3 := TSay():New( 26,005,{||cMsn3 },oDlgMsn,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE)

Activate MSDialog oDlgMsn Centered

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVDVerSC9 บAutor  ณFabricio Cargnin    บ Data ณ  08/25/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo especํfica para abastecimento do campo C5_VDLIBOK   บฑฑ
ฑฑบ          ณ utilizado em filtros do browse dos usuแrios.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VDVerSC9(cPedido,lGrava)
**************************************
Local lRet	:=.T.
Local cQuery:=""
Local cStatus:=""
Local aAreaSC5:=SC5->(GetArea())
Default lGrava:=.T.
Default cPedido:=SC5->C5_NUM

cQuery+=" SELECT SUM(ITEMC6) ITEMC6, SUM(ITEMC9) ITEMC9 FROM ( "
cQuery+=" SELECT  1 AS ITEMC6, CASE WHEN ISNULL(C9_QTDLIB, 0)=0 THEN 0 ELSE 1 END AS ITEMC9 "
cQuery+=" FROM "+RetSqlName("SC6")+" SC6 "
cQuery+=" LEFT JOIN "+RetSqlName("SC9")+" SC9 ON C9_FILIAL=C6_FILIAL AND C9_PEDIDO=C6_NUM AND C9_ITEM=C6_ITEM AND SC9.D_E_L_E_T_<>'*'  "
cQuery+=" WHERE "
cQuery+=" C6_FILIAL='"+xFilial("SC6")+"' AND "
cQuery+=" C6_NUM='"+cPedido+"' AND "
cQuery+=" SC6.D_E_L_E_T_<>'*' ) AS TAB "

If Select("QRYSC91") <> 0
	dbSelectArea("QRYSC91")
	dbCloseArea("QRYSC91")
Endif

TCQUERY cQuery NEW ALIAS "QRYSC91"

If QRYSC91->ITEMC6==QRYSC91->ITEMC9 /// Libera็ใo total da SC9
	cStatus:="T"
ElseIf QRYSC91->ITEMC9<>0/// Libera็ใo Parcial da SC9
	cStatus:="P"
Else
	cStatus:=" "
Endif

dbCloseArea("QRYSC91")

If lGrava
	SC5->(DBSetOrder(1))
	If SC5->(DBSeek(xFilial("SC5")+cPedido))
		Reclock("SC5",.F.)
		SC5->C5_VDLIBOK:=cStatus
		SC5->(MSUnlock())
	Endif
Endif
RestArea(aAreaSC5)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFRECALC6  บAutor  ณFabricio Cargnin    บ Data ณ  09/13/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa para recแlculo dos totalizadores  do pedido       บฑฑ
ฑฑบ          ณ  de vendas                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function fRecalC6()
************************
Local nAtu:=N
Local aArea:=GetArea()
Local aAreaSX7:=SX7->(GetArea())

	If !l410auto .and. !isblind()
		
		MsgRun("Aguarde, recalculando itens do pedido...",,{|| fProcSC6QT()} )
		
		SetFocus(oGetDad:oBrowse:hWnd)
		GETDREFRESH()
		oGetDad:refresh()
	Else
		fProcSC6QT()
	Endif

N:=nAtu

RestArea(aAreaSX7)
RestArea(aArea)

Return .T.


Static Function fProcSC6QT()
*****************************
Local i

For i:=1 to len(aCols)
	N:=i
	
	U_CpoRunAll(2,N,,"C6_QTDVEN")
	
Next i

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFRECALC6  บAutor  ณFabricio Cargnin    บ Data ณ  09/13/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa para recแlculo dos totalizadores  do pedido       บฑฑ
ฑฑบ          ณ  de vendas                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function fVDReplC6(xConteudo,cCampo)
*****************************************
Local aRet
Local aArea		:=GetArea()
Local aAreaSX7	:=SX7->(GetArea())

If !l410auto .and. !isblind()
	
	MsgRun("Aguarde, recalculando itens do pedido...",,{|| aRet:=fProcSC6(xConteudo,cCampo)} )
	
	If !l410auto .and. !isblind().and.len(aRet)>0
		
		SetFocus(oGetDad:oBrowse:hWnd)
		GETDREFRESH()
		oGetDad:refresh()
		
		oDlg410VD:= GetWndDefault()
		Eval(oDlg410VD:Cargo,aRet[1],aRet[2],aRet[3],aRet[4])
	Endif
	
Else
	fProcSC6(xConteudo,cCampo)
Endif

RestArea(aAreaSX7)
RestArea(aArea)

Return

Static Function fProcSC6(xConteudo,cCampo)
******************************************
Local nAtu		:=N
Local nPosCpo	:=GdFieldPos(cCampo)
Local nPosPrc	:=GdFieldPos("C6_PRCVEN")
Local nPosQtd	:=GdFieldPos("C6_QTDVEN")
Local nPosPrcL	:=GdFieldPos("C6_PRUNIT")
Local nPosDescG	:=GdFieldPos("C6_VDDESGR")
Local cNomeCli  :=Posicione("SA1",1,xFilial("SA1")+M->C5_CLIENTE+M->C5_LOJACLI,"A1_NOME")
Local nTotPed:=0
Local nTotDes:=0
Local nTotFim:=0
Local nTamTOT:=TamSx3("C6_VALOR")[2]
Local aRet:={}

If aCols[1][nPosPrc]<>0.or.len(aCols)>1
	
	For N:=1 to len(aCols)
		If cCampo=="C6_DESCONT"
			aCols[N][nPosCpo]:= (1 - ( (1 - (xConteudo/100)) * (1- (aCols[N][nPosDescG]/100)) ) ) *100
		Else
			aCols[N][nPosCpo]:=xConteudo
		Endif
		U_CpoRunAll(2,N,,cCampo)
		
		U_CpoRunAll(2,N,,"C6_QTDVEN")    /// Abastece campos especํficos de totalizadores de impostos
		
		nTotPed+=Round(aCols[N][nPosQtd]*aCols[N][nPosPrcL],nTamTOT)
		nTotFim+=Round(aCols[N][nPosQtd]*aCols[N][nPosPrc],nTamTOT)
	Next N
	
	nTotDes:=nTotPed-nTotFim
	
	N:=nAtu
	
	aRet:={cNomeCli,nTotPed,nTotDes,nTotFim}
	
Endif

Return aRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  10/18/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para adi็ใo de perguntas (PutSx1 descontinuado V12)  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function XPutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,;
cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,;
cF3, cGrpSxg,cPyme,;
cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,;
cDef02,cDefSpa2,cDefEng2,;
cDef03,cDefSpa3,cDefEng3,;
cDef04,cDefSpa4,cDefEng4,;
cDef05,cDefSpa5,cDefEng5,;
aHelpPor,aHelpEng,aHelpSpa,cHelp)

LOCAL aArea := GetArea()
Local cKey
Local lPort := .f.
Local lSpa := .f.
Local lIngl := .f.

Default cHelp:="."+ AllTrim( cGrupo ) + AllTrim( cOrdem )  +"."

cKey := "P" + AllTrim( cGrupo ) + AllTrim( cOrdem )

cPyme    := Iif( cPyme           == Nil, " ", cPyme          )
cF3      := Iif( cF3           == NIl, " ", cF3          )
cGrpSxg := Iif( cGrpSxg     == Nil, " ", cGrpSxg     )
cCnt01   := Iif( cCnt01          == Nil, "" , cCnt01      )
cHelp      := Iif( cHelp          == Nil, "" , cHelp          )

dbSelectArea( "SX1" )
dbSetOrder( 1 )

// Ajusta o tamanho do grupo. Ajuste emergencial para valida็ใo dos fontes.
// RFC - 15/03/2007
cGrupo := PadR( cGrupo , Len( SX1->X1_GRUPO ) , " " )

If !( DbSeek( cGrupo + cOrdem ))
	
	cPergunt:= If(! "?" $ cPergunt .And. ! Empty(cPergunt),Alltrim(cPergunt)+" ?",cPergunt)
	cPerSpa     := If(! "?" $ cPerSpa .And. ! Empty(cPerSpa) ,Alltrim(cPerSpa) +" ?",cPerSpa)
	cPerEng     := If(! "?" $ cPerEng .And. ! Empty(cPerEng) ,Alltrim(cPerEng) +" ?",cPerEng)
	
	Reclock( "SX1" , .T. )
	
	Replace X1_GRUPO   With cGrupo
	Replace X1_ORDEM   With cOrdem
	Replace X1_PERGUNT With cPergunt
	Replace X1_PERSPA With cPerSpa
	Replace X1_PERENG With cPerEng
	Replace X1_VARIAVL With cVar
	Replace X1_TIPO    With cTipo
	Replace X1_TAMANHO With nTamanho
	Replace X1_DECIMAL With nDecimal
	Replace X1_PRESEL With nPresel
	Replace X1_GSC     With cGSC
	Replace X1_VALID   With cValid
	
	Replace X1_VAR01   With cVar01
	
	Replace X1_F3      With cF3
	Replace X1_GRPSXG With cGrpSxg
	
	If Fieldpos("X1_PYME") > 0
		If cPyme != Nil
			Replace X1_PYME With cPyme
		Endif
	Endif VALPEL
	
	Replace X1_CNT01   With cCnt01
	If cGSC == "C"               // Mult Escolha
		Replace X1_DEF01   With cDef01
		Replace X1_DEFSPA1 With cDefSpa1
		Replace X1_DEFENG1 With cDefEng1
		
		Replace X1_DEF02   With cDef02
		Replace X1_DEFSPA2 With cDefSpa2
		Replace X1_DEFENG2 With cDefEng2
		
		Replace X1_DEF03   With cDef03
		Replace X1_DEFSPA3 With cDefSpa3
		Replace X1_DEFENG3 With cDefEng3
		
		Replace X1_DEF04   With cDef04
		Replace X1_DEFSPA4 With cDefSpa4
		Replace X1_DEFENG4 With cDefEng4
		
		Replace X1_DEF05   With cDef05
		Replace X1_DEFSPA5 With cDefSpa5
		Replace X1_DEFENG5 With cDefEng5
	Endif
	
	Replace X1_HELP With cHelp
	
	PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
	MsUnlock()
Endif

RestArea( aArea )

Return


User function VDVldQtV(cProduto, nQuant, cRetorno)
**************************************************
Local xRet
Local aSave:=SB1->(GetArea())
Default cRetorno:="L"   /// Logico

SB1->(DBSetOrder(1))
If SB1->(DBSeek(xFilial("SB1")+cProduto))
	If SB1->B1_QE<>0
		If MOD(nQuant, SB1->B1_QE)==0
			xRet:=If(cRetorno=="L",.T.,nQuant)
		Else
			///Aviso("Quantidade Invalida","Produto "+cProduto+" somente pode ser lan็ado com quantidades m๚ltiplas de "+Str(SB1->B1_QE,2)+"!",{"OK"})
			xRet:=If(cRetorno=="L",.F.,0)
		Endif
	Else
	Endif
Else
	Aviso("Produto Invalido","Produto "+cProduto+" nใo localizado no cadastro de produtos!",{"OK"})
	xRet:=If(cRetorno=="L",.F.,0)
Endif

Return xRet

RestArea(aSave)
Return xRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  02/09/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a quantidade produzida especifica para pedidos      บฑฑ
ฑฑบ          ณpara descontar do saldo em estoque                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function fAvSLOP(cPedido,cProduto)
***************************************
Local nSaldoOP:=0
Local cQuery:=""
Local lIntFil	:= SuperGetMV("VD_INTPCPF",.F.,.F.)  /// Define se a integra็ใo entre filiais estแ ou nใo ligada
//Local cFilsFabr	:= Alltrim(SuperGetMV("VD_FILPCP2",.F.,"03"))
Local cFilsFabr	:= If(cFilAnt=="01","03","01")
Default cPedido:=""

cQuery+=" SELECT SUM(C2_QUJE) C2_QUJE FROM  ("

cQuery+=" SELECT ISNULL(SUM((CASE WHEN C2_QUJE>C6_QTDVEN THEN C6_QTDVEN ELSE C2_QUJE END)),0) C2_QUJE "
cQuery+=" FROM "+RetSqlTab("SC6")"
cQuery+=" 	INNER JOIN "+RetSqlTab("SC2")+" ON 	C2_FILIAL='"+xFilial("SC2")+"' AND C2_PRODUTO='"+cProduto+"' AND C2_QUJE>0  AND C2_NUM=C6_NUMOP AND C2_ITEM=C6_ITEMOP AND SC2.D_E_L_E_T_<>'*' "
cQuery+=" 	LEFT JOIN  "+RetSqlTab("SC9")+" ON 	C9_FILIAL='"+xFilial("SC9")+"' AND C9_PEDIDO=C6_NUM AND C9_ITEM=C6_ITEM   AND SC9.D_E_L_E_T_<>'*' "
cQuery+=" WHERE "
cQuery+=" 	C6_FILIAL='"+xFilial("SC6")+"' AND C6_PRODUTO='"+cProduto+"' AND C6_NOTA=' ' AND C6_NUMOP<>' ' AND SC6.D_E_L_E_T_<>'*'  AND "
cQuery+=" 	C6_BLQ<>'R' AND C6_QTDENT<C6_QTDVEN AND ISNULL(C9_NFISCAL,' ')=' ' AND ISNULL(C9_BLEST,'X') <>' '  "
If !Empty(cPedido)
	cQuery+=" 	AND C6_NUM<>'"+cPedido+"'"
Endif

If lIntFil
	cQuery+=" UNION ALL "
	cQuery+=" SELECT ISNULL(SUM((CASE WHEN C2_QUJE>C6_QTDVEN THEN C6_QTDVEN ELSE C2_QUJE END)),0) C2_QUJE "
	cQuery+=" FROM "+RetSqlTab("SC6")"
	cQuery+=" 	INNER JOIN "+RetSqlTab("Z08")+" ON 	Z08_FILIAL='"+xFilial("Z08")+"' AND Z08_COD='"+cProduto+"' AND Z08.D_E_L_E_T_<>'*' 	AND Z08_PVGERA<>' '  AND Z08_PVGERA<>'"+cPedido+"'"
	cQuery+=" 	INNER JOIN "+RetSqlTab("SC2")+" ON 	C2_FILIAL='"+cFilsFabr+"' AND C2_PRODUTO='"+cProduto+"' AND C2_QUJE>0  AND C2_NUM=SUBSTRING(Z08_OPDEST,1,6) AND C2_ITEM=SUBSTRING(Z08_OPDEST,7,2) AND C2_SEQUEN=SUBSTRING(Z08_OPDEST,9,3) AND SC2.D_E_L_E_T_<>'*' "
	cQuery+=" WHERE "
	cQuery+=" 	C6_FILIAL='"+xFilial("SC6")+"' AND C6_PRODUTO='"+cProduto+"' AND C6_NOTA=' ' AND C6_NUM=Z08_PVGERA AND SC6.D_E_L_E_T_<>'*'  AND "
	cQuery+=" 	C6_BLQ<>'R' AND C6_QTDENT<C6_QTDVEN  "
	If !Empty(cPedido)
		cQuery+=" 	AND C6_NUM<>'"+cPedido+"'"
	Endif
	
	
Endif

cQuery+=" 	) AS TAB "

If Select("QSC6C2") <> 0
	dbSelectArea("QSC6C2")
	dbCloseArea("QSC6C2")
Endif

TCQUERY cQuery NEW ALIAS "QSC6C2"

nSaldoOP:=QSC6C2->C2_QUJE

Return nSaldoOP


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  03/08/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida NF reservada (Tabela Z09)                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VDVldNF(cSerie,cCliente,cLoja)
********************************************
Local cNota
Local lRet:=.T.
Local cQuery
Local nCont
Local i

DBSelectArea("SX5")
SX5->(DBSetOrder(1))

If SX5->(DBSeek(xFilial("SX5")+"01"+cSerie))
	
	cNota:=Padr(Alltrim(SX5->X5_DESCRI),TamSX3("F2_DOC")[1])   /// Pr๓xima NF
	cSerie:=Padr(cSerie,TamSX3("F2_SERIE")[1])
	
	DBSelectArea("Z09")
	Z09->(DBSetOrder(1))
	
	If Z09->(DBSeek(xFilial("Z09")+cNota+cSerie))  //// Verifico se a pr๓xima NF estแ reservada
		If Z09->(Z09_CLIENT+Z09_LOJA)<>cCliente+cLoja
			SA1->(DBSetOrder(1))
			SA1->(DBSeek(xFilial("SA1")+Z09->(Z09_CLIENT+Z09_LOJA)))
			Aviso("NF Reservada","A pr๓xima NF ("+Z09->Z09_DOC+") para gera็ใo estแ reservada para o cliente "+Alltrim(SA1->A1_NOME)+". Verifique a reserva e realize o faturamento da NF antes de prosseguir.",{"Voltar"})
			lRet:=.F.
		Endif
	Else
		
		cQuery:=" SELECT COUNT(DISTINCT C9_SEQFAT) CONTADOR FROM "+RetSqlTab("SC9") +" WHERE "+RetSqlFil("SC9")+" AND C9_NFISCAL=' ' AND C9_SEQFAT<>' ' AND D_E_L_E_T_<>'*' "
		
		If Select("QRYC9NF") <> 0
			dbSelectArea("QRYC9NF")
			dbCloseArea("QRYC9NF")
		Endif
		
		DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QRYC9NF",.T.,.F.)
		
		
		Z09->(DBSetOrder(1))
		
		nCont:=QRYC9NF->CONTADOR
		i:=1
		
		While i<=nCont.and.lRet
			
			cNota:=(Padr(Soma1(Alltrim(cNota)),TamSX3("F2_DOC")[1]))
			
			If Z09->(DBSeek(xFilial("Z09")+cNota+cSerie))
				If Z09->(Z09_CLIENT+Z09_LOJA)<>cCliente+cLoja
					SA1->(DBSetOrder(1))
					SA1->(DBSeek(xFilial("SA1")+Z09->(Z09_CLIENT+Z09_LOJA)))
					Aviso("NF Reservada","A pr๓xima NF ("+Z09->Z09_DOC+") para gera็ใo estแ reservada para o cliente "+Alltrim(SA1->A1_NOME)+". Verifique a reserva e realize o faturamento da NF antes de prosseguir.",{"Voltar"})
					lRet:=.F.
				Endif
			Endif
			
			i++
		End
		
		dbCloseArea("QRYC9NF")
		
	Endif
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  03/08/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ AxCadastro de reservas de NFs do faturamento               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VDResNF()
***********************

Local cVldAlt := ".T." // Validacao para alteracao.
Local cVldExc := ".T." // Validacao para exclusao.
Private cString := "Z09"

dbSelectArea("Z09")
dbSetOrder(1)

AxCadastro(cString,"Reservas de NFs",cVldAlt,cVldExc)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA650CCF   บAutor  ณFabricio Cargnin    บ Data ณ  11/22/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna em qual unidade o produto serแ fabricado           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fVerOPUn(cProd,cAcao)
***********************************
Local aSaveSG2:=SG2->(GetArea())
Local aSaveSB1:=SB1->(GetArea())
Local aSaveSH1:=SH1->(GetArea())
Local cRotOper
///Local cFilsFabr	:= Alltrim(SuperGetMV("VD_FILPCP2",.F.,"03"))
Local cFilsFabr	:= If(cFilAnt=="01","03","01")

Default cAcao:="F"

SB1->(DBSetOrder(1))
SG2->(DBSetOrder(1))
SH1->(DBSetOrder(1))
If SB1->(DBSeek(xFilial("SB1")+cProd))
	cRotOpe:=If(Empty(SB1->B1_OPERPAD),"01",SB1->B1_OPERPAD)
	If SG2->(DBSeek(xFilial("SG2")+cProd+cRotOpe))
		If SH1->(DBSeek(xFilial("SH1")+SG2->G2_RECURSO))
			If !Empty(SH1->H1_VDFILPR).and.SH1->H1_VDFILPR<>cFilAnt
				cAcao:="C" /// Comprar -> Fabricar na outra unidade
			Endif
		Endif
	Endif
Endif
RestArea(aSaveSG2)
RestArea(aSaveSB1)
RestArea(aSaveSH1)

Return cAcao

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA650CCF   บAutor  ณFabricio CArgnin    บ Data ณ  07/26/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera็ใo da necessidade de produ็ใo na filial destino        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function fVerZ08(cProd,nQuant,lCalcNes,lPorPedido,lNecesOP,lEmin,lConsest,cEmpDes)
***************************************************************************************
Local nQtdPrj:=0
Local nSldDisp:=0
Local cQuery
///Local cFilsFabr	:= Alltrim(SuperGetMV("VD_FILPCP2",.F.,"03"))
Local cFilsFabr	:= If(cFilAnt=="01","03","01")
Default lCalcNes	:=	.T.
Default lPorPedido	:=	.F.
Default lNecesOP	:=	.T.
Default lEmin		:=	.F.

SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+cProd))

If lCalcNes
	
	SB2->(DBSetOrder(1))
	If SB2->(DBSeek(xFilial("SB2")+SB1->(B1_COD+B1_LOCPAD)))
		nSldDisp := SaldoSB2(.T., , ,lConsTerc,lConsNPT,,,nQtdPrj)+SB2->B2_SALPEDI-SB2->B2_QEMPN+AvalQtdPre("SB2",2)
	Endif
	
Endif


If !lPorPedido
	
	cQuery:=" SELECT  SUM(B2_QATU-B2_QEMP+B2_SALPEDI) TR_SALDO FROM "+RetSqlTab("SB2")
	cQuery+=" WHERE B2_FILIAL='"+cFilsFabr+"'  AND B2_COD = '"+SB1->B1_COD+"' AND "+RetSqlDel("SB2")
	
	If Select("TSB2") <> 0
		TSB2->(dbCloseArea())
	End
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSB2",.T.,.F.)
	
	nSldDisp	+=TSB2->TR_SALDO
	
	TSB2->(dbCloseArea())
	
Endif

cQuery:=" SELECT SUM(Z08_QUANT) TR_SALDO FROM "+RetSqlTab("Z08")
cQuery+=" WHERE Z08_FILDES='"+cFilsFabr+"'  AND Z08_COD = '"+SB1->B1_COD+"' "
If lPorPedido
	cQuery+=" AND Z08_PVGERA='"+SC6->C6_NUM+"'"
Else
	cQuery+=" AND Z08_OPDEST=' ' "
Endif
cQuery+=" 	 AND "+RetSqlDel("Z08")

If Select("TZ08") <> 0
	TZ08->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TZ08",.T.,.F.)

nSldDisp	+=TZ08->TR_SALDO /// 	Necessidade ainda nใo gerada OP

If nSldDisp<nQuant
	
	Reclock("Z08",.T.)
	Z08->Z08_COD   	:=cProd
	Z08->Z08_QUANT 	:=If(lPorPedido,nQuant,U_fCalcLote(cProd,nQuant-nSldDisp,lEmin))
	Z08->Z08_FILORI	:=cFilAnt
	Z08->Z08_FILDES	:=If(cFilAnt=="01","03","01")
	Z08->Z08_OP	 	:=If(lNecesOP.and.!lEmin.and.!lPorPedido,SC2->(C2_NUM+C2_ITEM+C2_SEQUEN),"")
	Z08->Z08_PVGERA:=If(lPorPedido,SC6->C6_NUM,If(lNecesOP.and.!lEmin,SC2->C2_PEDIDO,""))
	Z08->Z08_ITEMPV:=If(lPorPedido,SC6->C6_ITEM,If(lNecesOP.and.!lEmin,SC2->C2_ITEMPV,""))
	Z08->Z08_RTOPER:=SB1->B1_OPERPAD
	If lPorPedido
		SC5->(DBSetOrder(1))
		If SC5->(DBSeek(xFilial("SC5")+SC6->C6_NUM))
			Z08->Z08_CLIENT	:=SC5->C5_CLIENTE
			Z08->Z08_LOJA	:=SC5->C5_LOJACLI
		Endif
	ElseIf lNecesOP.and.!lEmin.and.!Empty(SC2->C2_PEDIDO)
		SC5->(DBSetOrder(1))
		If SC5->(DBSeek(xFilial("SC5")+SC2->C2_PEDIDO))
			Z08->Z08_CLIENT	:=SC5->C5_CLIENTE
			Z08->Z08_LOJA	:=SC5->C5_LOJACLI
		Endif
	Else
		Z08->Z08_CLIENT	:=If(lNecesOP.and.!lEmin,If(!Empty(SC2->C2_CLIENTE),SC2->C2_CLIENTE,SC2->C2_CLIENT2),"")
		Z08->Z08_LOJA	:=If(lNecesOP.and.!lEmin,If(!Empty(SC2->C2_CLIENTE),SC2->C2_CLIENTE,SC2->C2_LOJA),"")
	Endif
	If FunName()=="VED170"
		Pergunte("MT650OPP",.F.)
		Z08->Z08_DTPROD:=If(SB1->B1_TIPO=="PI",mv_par02,mv_par01)
		Pergunte("MTA651",.F.)
	Else
		Z08->Z08_DTPROD:=If(lNecesOP.and.!lEmin,SC2->C2_DTPRO,CTOD(""))
	Endif
	Z08->Z08_DATA:=DDATABASE
	Z08->Z08_ROTINA:=FUNNAME()
	Z08->(MSUnlock())
	
	If lPorPedido
		lVD171Z08:=.T.
	Endif
	
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  07/23/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica necessiade de produ็ใo na empresa destino          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fEmpZ08(cProd,nQuant,lCalcNes,lPorPedido,lNecesOP,lEmin,lConsest,cEmpDes)
***************************************************************************************
Local nQtdPrj:=0
Local nSldDisp:=0
Local cQuery
Local cEmpFabr	:= If(cEmpAnt=="01","99","01")
Local cFilsFabr	:="01"
Default lCalcNes	:=	.T.
Default lPorPedido	:=	.F.
Default lNecesOP	:=	.T.
Default lEmin		:=	.F.

SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+cProd))


If lCalcNes
	
	SB2->(DBSetOrder(1))
	If SB2->(DBSeek(xFilial("SB2")+SB1->(B1_COD+B1_LOCPAD)))
		nSldDisp := SaldoSB2(.T., , ,lConsTerc,lConsNPT,,,nQtdPrj)+SB2->B2_SALPEDI-SB2->B2_QEMPN+AvalQtdPre("SB2",2)  /// Necesssidade da Origem
	Endif
	
Endif

If FunName()=="MATA760"
	SB2->(DBSetOrder(1))
	If SB2->(DBSeek(xFilial("SB2")+SB1->(B1_COD+B1_LOCPAD)))
		nSldDisp -=  SB2->B2_QEMPN /// Necesssidade da Origem
	Endif
Endif
//If !lPorPedido
	
	cQuery:=" SELECT  SUM(B2_QATU-B2_QEMP+B2_SALPEDI) TR_SALDO FROM SB2"+cEmpFabr+"0 SB2 "
	cQuery+=" WHERE B2_FILIAL='"+cFilsFabr+"'  AND B2_COD = '"+SB1->B1_COD+"' AND "+RetSqlDel("SB2")
	
	If Select("TSB2") <> 0
		TSB2->(dbCloseArea())
	End
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSB2",.T.,.F.)
	
	nSldDisp	+=TSB2->TR_SALDO
	
	TSB2->(dbCloseArea())
	
//Endif

cQuery:=" SELECT SUM(Z08_QUANT) TR_SALDO FROM "+RetSqlTab("Z08")
cQuery+=" WHERE Z08_FILDES='"+cFilsFabr+"'  AND Z08_COD = '"+SB1->B1_COD+"' "

//If !lPorPedido
//	cQuery+=" AND Z08_PVGERA='"+SC6->C6_NUM+"'"
//Else
	cQuery+=" AND Z08_OPDEST=' ' "
//Endif
cQuery+=" 	 AND "+RetSqlDel("Z08")  
cQuery+=" 	 AND Z08_EMPDES='"+cEmpFabr+"' "

If Select("TZ08") <> 0
	TZ08->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TZ08",.T.,.F.)

nSldDisp	+=TZ08->TR_SALDO /// 	Necessidade ainda nใo gerada OP

If nSldDisp<nQuant      //// nSldDisp -> Saldo em estoque da Filial + Programa็๕es em aberto (Sem OP Gerada) + Saldo de OPs em aberto /// nQuant = Saldo da Matriz + necessidades de produ็ใo
	
	Reclock("Z08",.T.)
	Z08->Z08_COD   	:=cProd
////	Z08->Z08_QUANT 	:=If(lPorPedido,nQuant,U_fCalcLote(cProd,nQuant-nSldDisp,lEmin))
	Z08->Z08_QUANT 	:=U_fCalcLote(cProd,nQuant-nSldDisp,lEmin)   /// Respeita quantidade do lote economico
	Z08->Z08_FILORI	:=cFilAnt
	Z08->Z08_FILDES	:="01"
	Z08->Z08_OP	 	:=If(lNecesOP.and.!lEmin.and.!lPorPedido,SC2->(C2_NUM+C2_ITEM+C2_SEQUEN),"")
	Z08->Z08_PVGERA:=If(lPorPedido,SC6->C6_NUM,If(lNecesOP.and.!lEmin,SC2->C2_PEDIDO,""))
	Z08->Z08_ITEMPV:=If(lPorPedido,SC6->C6_ITEM,If(lNecesOP.and.!lEmin,SC2->C2_ITEMPV,""))
	Z08->Z08_RTOPER:=SB1->B1_OPERPAD
	
	If lPorPedido
		SC5->(DBSetOrder(1))
		If SC5->(DBSeek(xFilial("SC5")+SC6->C6_NUM))
			Z08->Z08_CLIENT	:=SC5->C5_CLIENTE
			Z08->Z08_LOJA	:=SC5->C5_LOJACLI
		Endif
	ElseIf lNecesOP.and.!lEmin.and.!Empty(SC2->C2_PEDIDO)
		SC5->(DBSetOrder(1))
		If SC5->(DBSeek(xFilial("SC5")+SC2->C2_PEDIDO))
			Z08->Z08_CLIENT	:=SC5->C5_CLIENTE
			Z08->Z08_LOJA	:=SC5->C5_LOJACLI
		Endif
	Else
		Z08->Z08_CLIENT	:=If(lNecesOP.and.!lEmin,If(!Empty(SC2->C2_CLIENTE),SC2->C2_CLIENTE,SC2->C2_CLIENT2),"")
		Z08->Z08_LOJA	:=If(lNecesOP.and.!lEmin,If(!Empty(SC2->C2_CLIENTE),SC2->C2_CLIENTE,SC2->C2_LOJA),"")
	Endif
	If FunName()=="VED170"
		Pergunte("MT650OPP",.F.)
		Z08->Z08_DTPROD:=If(SB1->B1_TIPO=="PI",mv_par02,mv_par01)
		Pergunte("MTA651",.F.)
	Else
		Z08->Z08_DTPROD:=If(lNecesOP.and.!lEmin,SC2->C2_DTPRO,CTOD(""))
	Endif
	Z08->Z08_DATA:=DDATABASE
	Z08->Z08_ROTINA:=FUNNAME()
	Z08->Z08_EMPDES:=cEmpFabr
	
	Z08->(MSUnlock())
	
	If lPorPedido
		lVD171Z08:=.T.
	Endif
	
Endif

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  08/03/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Realiza o cแlculo da necessidade conforme cadastro de      บฑฑ
ฑฑบ          ณ produto (Produ็ใo)                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function fCalcLote(cProd,nQuant,lEmin)
*******************************************
Local nLote:=nQuant
Local aSaveSB1:=SB1->(GetArea())
Local aSaveSB2:=SB2->(GetArea())
Local nLotes
Local nResto
Local nEmin
Default lEmin:=.F.

SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+cProd))
/*
If !lEmin
nEmin := RetFldProd(SB1->B1_COD,"B1_EMIN")
If QtdComp(nLote) < QtdComp(0)
nLote := Abs(nLote) + nEmin
ElseIf ( QtdComp(nLote) == QtdComp(nEmin) ) .And. ( QtdComp(nEmin) > QtdComp(0) )
nLote := 1
Else
nLote := nEmin - nLote
End
Endif
*/

If SB1->B1_LM <>0 .or.SB1->B1_LE <>0
	If nLote<=SB1->B1_LM
		nLote:=SB1->B1_LM
	ElseIf nLote<=SB1->B1_LE
		nLote:=SB1->B1_LE
	ElseIf SB1->B1_LE<>0
		
		nLotes:=INT(nLote/SB1->B1_LE)
		nResto:=MOD(nLote,SB1->B1_LE)
		
		nLote:=(nLotes*SB1->B1_LE)+if(nResto>0,SB1->B1_LE,0)
	Endif
ElseIf nLote<0
	nLote:=ABS(nLote)
Endif

nLote += CalcEstSeg( RetFldProd(SB1->B1_COD,"B1_ESTFOR") )

RestArea(aSaveSB1)
RestArea(aSaveSB2)

Return nLote


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  10/24/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna os dias corridos de X dias vแlidos                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fVDDiaUt(dData, nDia)
************************************
Local nDiasCorr := 0
Local i 		:= 1

While i <= nDia
	dData ++
	if (dData)<> DataValida((dData))
		nDiasCorr ++
	Else
		nDiasCorr ++
		i++
	Endif
EndDo

Return nDiasCorr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  10/24/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna os dias corridos de X dias vแlidos (Subtracao)     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function fVDDiaUS(dData, nDia)
************************************
Local nDiasCorr := 0
Local i 		:= 1

While i <= nDia
	dData --
	if (dData)<> DataValida((dData))
		nDiasCorr --
	Else
		nDiasCorr --
		i++
	Endif
EndDo

Return nDiasCorr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณMicrosiga           บ Data ณ  10/24/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fVDPenEnt(dDataMin, cPed,lMemory)
***********************************************
Local cCadastro :="Data de Entrega Incompativel"
Local aSize    	:=MsAdvSize()
Local aSizeAut	:= MsAdvSize(,.F.,100)
Local mVDObsEnt:=SC5->C5_ENTOBS
Local mVDObsEntw:=""
Local cPed 		:= cPed
Local cCli 		:= If(lMemory,M->C5_CLIENTE,SC5->C5_CLIENTE)
Local cLoja 	:= If(lMemory,M->C5_LOJACLI,SC5->C5_LOJACLI)
Local cDesCli 	:= If(lMemory,SA1->A1_NOME,Posicione("SA1", 1, xFilial("SA1")+cCLi+cLoja, "A1_NOME"))
Local dDatEnt	:= If(lMemory,M->C5_ENTREG,SC5->C5_ENTREG)

Private lRet:=.F.
Private oDlgVDEnt
/// 15          10
DEFINE MSDIALOG oDlgVDEnt TITLE cCadastro FROM 0,0 TO (aSize[4]/10),(aSize[3]/5) OF oMainWnd

@ 005,005 SAY "O prazo de entrega minimo do pedido segundo as regras de entrega da Vedamotors ้ "+DTOC(dDataMin) SIZE 500,10 OF oDlgVDEnt PIXEL
@ 015,005 SAY "Para manter a data de entrega atual preencha o motivo para solicitar aprova็ใo do PCP ou Cancelar para corrigir a data no pedido" SIZE 500,10 OF oDlgVDEnt PIXEL
@ 030,005 SAY "Pedido: " SIZE 60,10 OF oDlgVDEnt PIXEL
@ 030,045 MSGET cPed WHEN .F. SIZE  60,10 OF oDlgVDEnt PIXEL
@ 030,110 SAY "Cliente: "  SIZE 60,10 OF oDlgVDEnt PIXEL
@ 030,155 MSGET cCli WHEN .F. SIZE 50,10 OF oDlgVDEnt PIXEL
@ 030,206 MSGET cLoja WHEN .F. SIZE 10,10 OF oDlgVDEnt PIXEL
@ 030,222 MSGET cDesCli WHEN .F. SIZE 150,10 OF oDlgVDEnt PIXEL
@ 045,005 SAY "Dt.de Entrega: " SIZE 60,10 OF oDlgVDEnt PIXEL
@ 045,045 MSGET dDatEnt WHEN .F. SIZE 60,10 OF oDlgVDEnt PIXEL

@ 060,005 GET mVDObsEnt SIZE 370,70 MEMO  WHEN .F. OF oDlgVDEnt PIXEL
@ 135,005 GET mVDObsEntW SIZE 370,70 MEMO  WHEN .T. OF oDlgVDEnt PIXEL


@ 060,005 GET mVDObsEnt SIZE 370,150 MEMO  WHEN .T. Of oDlgVDEnt

@ 215,05 BMPBUTTON TYPE 1 ACTION fGravaOBS(mVDObsEntw,dDataMin,lMemory)
@ 215,35 BMPBUTTON TYPE 2 ACTION Close(oDlgVDEnt)

ACTIVATE DIALOG oDlgVDEnt CENTER


Return lRet


Static Function fGravaOBS(mVDObsEnt,dDataMin,lMemory)
*****************************************************
Local nDiasMeta:=SuperGetMV("VD_ENTMETA",.F.,2)
Local cQuebra	:=chr(13)+chr(10)
Local dDataMeta
Local nDiasMeta:=SuperGetMV("VD_ENTMETA",.F.,2)

If !empty(mVDObsEnt)
	
	If lMemory
		
		dDataMeta:=M->C5_ENTREG+U_fVDDiaUS(M->C5_ENTREG, nDiasMeta)
		
		M->C5_ENTOBS:=Alltrim(M->C5_ENTOBS)+cQuebra+cUserName+"("+DTOC(DDATABASE)+") "+cQuebra+mVDObsEnt
		M->C5_ENTMAX:=dDataMin
		///		M->C5_ENTMETA:=DDATABASE+U_fVDDiaUt(DDATABASE, nDiasMeta)
		M->C5_ENTMETA:=If(DDATABASE>dDataMeta,DDATABASE,dDataMeta)
		M->C5_ENTLIB:="N"
		
	Else
		dDataMeta:=SC5->C5_ENTREG+U_fVDDiaUS(SC5->C5_ENTREG, nDiasMeta)
		
		Reclock("SC5",.F.)
		SC5->C5_ENTOBS:=Alltrim(SC5->C5_ENTOBS)+cQuebra+cUserName+"("+DTOC(DDATABASE)+") "+cQuebra+mVDObsEnt
		SC5->C5_ENTMAX:=dDataMin
		///		SC5->C5_ENTMETA:=DDATABASE+U_fVDDiaUt(DDATABASE, nDiasMeta)
		SC5->C5_ENTMETA:=If(DDATABASE>dDataMeta,DDATABASE,dDataMeta)
		SC5->C5_ENTLIB:="N"
		SC5->(MSUnlock())
		
	Endif
	lRet:=.T.
	
	Close(oDlgVDEnt)
	
Else
	Alert("Obrigat๓rio preenchimento do motivo do prazo fora do padrใo")
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณMicrosiga           บ Data ณ  10/24/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿

Tudo que for do mercado After (3101300001)  dos estados SC-PR-RS-SP  sใo dois 2 real e 2 dias Objetivo

Tudo que for do mercado After (3101300001)   diferente dos estados SC-PR-RS-SP  sใo 5 real e 2 dias Objetivo

Se for do mercado Industria (3101300004) nao importa o estado ้ 7 dias corridos real e objetivo, ou segue a norma do cliente ( aquela que conversamos por telefone no cadastro do cliente.)

*/

User Function fVDCalcP(cPed,lPosPed,lPosCli,cCli,cLoja,dData,nTotQtd)
*********************************************************************
Local nDia	:=0
Local nVDDiasEXI:=SuperGetMV("VD_DIASEXI",.F.,30)
Local nVDDiasEXN:=SuperGetMV("VD_DIASEXN",.F.,10)
Local nVDDiasInd:=SuperGetMV("VD_DIASIND",.F.,7)
Local nVDDiasSul:=SuperGetMV("VD_DIASSUL",.F.,2)
Local nVDDiasOut:=SuperGetMV("VD_DIASOUT",.F.,4)

Local nVDDiasMen:=SuperGetMV("VD_DIASMEN",.F.,2)   	/// Menos que 2000 pe็as
Local nVDDiasMai:=SuperGetMV("VD_DIASMAI",.F.,4)	/// Mais que 2000 pe็as
Local nPcsMin	:=SuperGetMV("VD_PCSMIN",.F.,2000)

Default dData	:=date()
Default lPosPed:=.T.
Default lPosCli:=.T.

If lPosPed
	SC5->(DBSetOrder(1))
	SC5->(DBSeek(xFilial("SC5")+cPed))
	SA1->(DBSetOrder(1))
	SA1->(DBSeek(xFilial("SA1")+SC5->(C5_CLIENTE+C5_LOJACLI)))
ElseIf lPosCli
	SA1->(DBSetOrder(1))
	SA1->(DBSeek(xFilial("SA1")+cCli+cLoja))
Endif

If SA1->A1_VDPRZEN<>0
	nDia:=SA1->A1_VDPRZEN
ElseIf  Alltrim(SA1->A1_CTAREC) $ '3101300002/3101300003/3101300006' .or. SA1->A1_EST=="EX" .or. SA1->A1_TIPO="X"
	If U_fVerGrpPV(SC5->C5_NUM)
		nDia:=nVDDiasEXI
	Else
		nDia:=nVDDiasEXN
	Endif
Else
	If  Alltrim(SA1->A1_CTAREC) == '3101300004'
		nDia:=nVDDiasInd
		/*
		ElseIf SA1->A1_EST $ ("-SC-PR-RS-SP-")   /// Alterada regra em 06/06/2019 cfme solicita็ใo da Sra Raissa
		nDia:=nVDDiasSul
		Else
		nDia:=nVDDiasOut
		*/
	ElseIf nTotQtd>=nPcsMin
		nDia:=nVDDiasMai
	Else
		nDia:=nVDDiasMen
	Endif
	
Endif
dData+=u_fVDDiaUt(dData, nDia)


Return dData


User Function TESTENT()
***********************
Local i
Local aTeste:={}

For i:=1 to 10
	aadd(aTeste,{i,u_fVDDiaUt(dDatabase, i)})
Next i


Return


User Function TESTENT2
**********************
Local cQuery
Local dDateMax
Local nDiasMeta:=SuperGetMV("VD_ENTMETA",.F.,1)
Local dDataCons

If Aviso("Recalculo","Confirma o recแlculo das datas mแximas de entrega para os pedidos em aberto do ano de 2019?",{"Sim","Nao"})<>1
	Return
Endif

cQuery:=" SELECT SC5010.R_E_C_N_O_ C5REG, C5_NUM, C5_EMISSAO, C5_ENTREG,	(SELECT MAX(C9_DATALIB) 		FROM SC9010 WHERE			C9_FILIAL='01' AND C9_PEDIDO=C5_NUM AND 			C9_NFISCAL=' ' AND SC9010.D_E_L_E_T_<>'*' ) AS C9_DATALIB "
cQuery+=" FROM SC5010 , SC6010 "
cQuery+=" WHERE 	C5_FILIAL='01' AND 	C6_FILIAL='01' AND	C6_NUM=C5_NUM AND 	C6_BLQ<>'R' AND 	C6_QTDENT<C6_QTDVEN AND	SC6010.D_E_L_E_T_<>'*' AND	SC5010.D_E_L_E_T_<>'*' AND	C5_EMISSAO > '20190101' AND  "
cQuery+=" 	NOT EXISTS (SELECT TOP 1 C9_NFISCAL		FROM SC9010 WHERE			C9_FILIAL='01' AND C9_PEDIDO=C5_NUM AND 			C9_NFISCAL<>' ' AND SC9010.D_E_L_E_T_<>'*' ) "
cQuery+=" GROUP BY C5_NUM, C5_EMISSAO, C5_ENTREG, SC5010.R_E_C_N_O_ "

If Select("TSC5") <> 0
	TSB2->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSC5",.T.,.F.)

TCSetField("TSC5","C5_EMISSAO","D",08,0)
TCSetField("TSC5","C5_ENTREG","D",08,0)
TCSetField("TSC5","C9_DATALIB","D",08,0)

While TSC5->(!Eof())
	SC5->(DBGoto(TSC5->C5REG))
	
	If SC5->C5_ENTREG>SC5->C5_ENTMAX
		dDataCons:=SC5->C5_ENTREG
	Else
		dDataCons:=SC5->C5_ENTMAX
	Endif
	
	//	dDateMax:=u_fVDCalcP(SC5->C5_NUM,.F.,.T.,SC5->C5_CLIENTE,SC5->C5_LOJACLI,dDataCons)
	
	Reclock("SC5",.F.)
	//	SC5->C5_ENTMAX:=dDateMax
	SC5->C5_ENTMETA:=dDataCons+U_fVDDiaUS(dDataCons, nDiasMeta)
	//	If dDateMax>SC5->C5_ENTREG
	//		SC5->C5_ENTLIB:="N"
	//	Endif
	SC5->(MSUnlock())
	
	TSC5->(DBSkip())
End


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  11/13/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca emails do grupo de usuแrios informado                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fEmailGRP(cGrupo)
***************************************
	Local cEmail:=""
	Local j:=1
	Local aUsers:={}

	aUsers:=U_RtUsuGru(cGrupo)

	For j:=1 to len(aUsers)
		If(AllTrim(aUsers[j][2])<>"")
			cEmail+=Alltrim(aUsers[j][2])+";"
		EndIf
	Next j

	cEmail:=substr(cEmail,1,Len(cEmail)-1)

Return cEmail



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  11/13/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o pedido possui produtos com grupo especificado บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function fVerGrpPV(cPedido,cGrupo)
***************************************
Local lRet		:=.f.
Default cGrupo	:="Z.30"

cQuery:= " SELECT TOP 1 C6_PRODUTO FROM  "+RetSqlTab("SC6")+"," +RetSqlTab("SB1")
cQuery+= " WHERE "+RetSqlFil("SC6") +" AND C6_NUM = '"+cPedido+"'  AND " +RetSqlDel("SC6")
cQuery+= " 			AND  "+RetSqlFil("SB1") +" AND B1_COD=C6_PRODUTO AND B1_GRUPO='"+cGrupo+"'  AND " +RetSqlDel("SB1")

If Select("TMPSC6") <> 0
	TMPSC6->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMPSC6",.T.,.F.)

lRet:=TMPSC6->(!Eof())

TMPSC6->(dbCloseArea())

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  12/12/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Utilizado pelo parโmetro MV_1DUPREF para definir o prefixoบฑฑ
ฑฑบ          ณ do tํtulo que serแ gerado no financeiro                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function VEDPREFI()
************************
Local cCondEcom	:=SuperGetMV("VD_CONDECO",.F.,"") /// Define condi็๕es de pagamento e-comerce para gera็ใo do prefixo "EC"
Local cPrefixo	:=SF2->F2_SERIE

If SC5->C5_CONDPAG$cCondEcom
	cPrefixo:="EC "
Endif

Return cPrefixo


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณMicrosiga           บ Data ณ  02/04/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Calculo do Excesso com base na demanda mensal              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VDCalcEx(cProduto, dDataFech)
*******************************************
Local nMesAtu:=Month(dDataFech)
Local aDemanda:={}

cQueryDem:=" SELECT SUM"

If nMesAtu==1
	c6Meses:="(B3_Q07+B3_Q08+B3_Q09+B3_Q10+B3_Q11+B3_Q12)"
ElseIf nMesAtu==2
	c6Meses:="(B3_Q08+B3_Q09+B3_Q10+B3_Q11+B3_Q12+B3_Q01)"
ElseIf nMesAtu==3
	c6Meses:="(B3_Q09+B3_Q10+B3_Q11+B3_Q12+B3_Q01+B3_Q02)"
ElseIf nMesAtu==4
	c6Meses:="(B3_Q10+B3_Q11+B3_Q12+B3_Q01+B3_Q02+B3_Q03)"
ElseIf nMesAtu==5
	c6Meses:="(B3_Q11+B3_Q12+B3_Q01+B3_Q02+B3_Q03+B3_Q04)"
ElseIf nMesAtu==6
	c6Meses:="(B3_Q12+B3_Q01+B3_Q02+B3_Q03+B3_Q04+B3_Q05)"
ElseIf nMesAtu==7
	c6Meses:="(B3_Q01+B3_Q02+B3_Q03+B3_Q04+B3_Q05+B3_Q06)"
ElseIf nMesAtu==8
	c6Meses:="(B3_Q02+B3_Q03+B3_Q04+B3_Q05+B3_Q06+B3_Q07)"
ElseIf nMesAtu==9
	c6Meses:="(B3_Q03+B3_Q04+B3_Q05+B3_Q06+B3_Q07+B3_Q08)"
ElseIf nMesAtu==10
	c6Meses:="(B3_Q04+B3_Q05+B3_Q06+B3_Q07+B3_Q08+B3_Q09)"
ElseIf nMesAtu==11
	c6Meses:="(B3_Q05+B3_Q06+B3_Q07+B3_Q08+B3_Q09+B3_Q10)"
ElseIf nMesAtu==12
	c6Meses:="(B3_Q06+B3_Q07+B3_Q08+B3_Q09+B3_Q10+B3_Q11)"
Endif

cQueryDem+=c6Meses+" AS CDEM6M, SUM"


If nMesAtu==1
	c9meses:="(B3_Q04+B3_Q05+B3_Q06+B3_Q07+B3_Q08+B3_Q09+B3_Q10+B3_Q11+B3_Q12)"
ElseIf nMesAtu==2
	c9meses:="(B3_Q05+B3_Q06+B3_Q07+B3_Q08+B3_Q09+B3_Q10+B3_Q11+B3_Q12+B3_Q01)"
ElseIf nMesAtu==3
	c9meses:="(B3_Q06+B3_Q07+B3_Q08+B3_Q09+B3_Q10+B3_Q11+B3_Q12+B3_Q01+B3_Q02)"
ElseIf nMesAtu==4
	c9meses:="(B3_Q07+B3_Q08+B3_Q09+B3_Q10+B3_Q11+B3_Q12+B3_Q01+B3_Q02+B3_Q03)"
ElseIf nMesAtu==5
	c9meses:="(B3_Q08+B3_Q09+B3_Q10+B3_Q11+B3_Q12+B3_Q01+B3_Q02+B3_Q03+B3_Q04)"
ElseIf nMesAtu==6
	c9meses:="(B3_Q09+B3_Q10+B3_Q11+B3_Q12+B3_Q01+B3_Q02+B3_Q03+B3_Q04+B3_Q05)"
ElseIf nMesAtu==7
	c9meses:="(B3_Q10+B3_Q11+B3_Q12+B3_Q01+B3_Q02+B3_Q03+B3_Q04+B3_Q05+B3_Q06)"
ElseIf nMesAtu==8
	c9meses:="(B3_Q11+B3_Q12+B3_Q01+B3_Q02+B3_Q03+B3_Q04+B3_Q05+B3_Q06+B3_Q07)"
ElseIf nMesAtu==9
	c9meses:="(B3_Q12+B3_Q01+B3_Q02+B3_Q03+B3_Q04+B3_Q05+B3_Q06+B3_Q07+B3_Q08)"
ElseIf nMesAtu==10
	c9meses:="(B3_Q01+B3_Q02+B3_Q03+B3_Q04+B3_Q05+B3_Q06+B3_Q07+B3_Q08+B3_Q09)"
ElseIf nMesAtu==11
	c9meses:="(B3_Q02+B3_Q03+B3_Q04+B3_Q05+B3_Q06+B3_Q07+B3_Q08+B3_Q09+B3_Q10)"
ElseIf nMesAtu==12
	c9meses:="(B3_Q03+B3_Q04+B3_Q05+B3_Q06+B3_Q07+B3_Q08+B3_Q09+B3_Q10+B3_Q11)"
Endif


cQueryDem+=c9Meses+" AS CDEM9M, SUM(B3_Q01+B3_Q02+B3_Q03+B3_Q04+B3_Q05+B3_Q06+B3_Q07+B3_Q08+B3_Q09+B3_Q10+B3_Q11+B3_Q12) AS CDEM12M "
cQueryDem+=" FROM "+RetSqlTab("SB3")+ " WHERE B3_FILIAL IN ('01','03') AND D_E_L_E_T_<>'*' AND B3_COD='"+cProduto+"'"


If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQueryDem)
TCQUERY cQueryDem NEW ALIAS "QRY"

aDemanda:={QRY->CDEM6M,QRY->CDEM9M,QRY->CDEM12M}

Return aDemanda

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  04/05/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGravacao log customizado de envio de e-mail                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function VDGRAVLG(cProcIdent,cDestinat,cTitulo,cMensagem,cStatus)
***********************************************************************

Default cStatus:="U"

Reclock("Z0A",.T.)
Z0A->Z0A_FILIAL:=xFilial("Z0A")
Z0A->Z0A_PROCES:=cProcIdent
Z0A->Z0A_ROTINA:=FUNNAME()

Z0A->Z0A_DATA:=DATE()
Z0A->Z0A_HORA:=TIME()

Z0A->Z0A_EMAIL:=cDestinat
Z0A->Z0A_ASSUNT:=cTitulo
Z0A->Z0A_MSN:=cMensagem

Z0A->Z0A_STATUS:=cStatus

Z0A->(MSUnlock())


Return


USer Function TESTEZ0A()
************************

DBSELECTAREA("Z0A")

U_VDGRAVLG("PMSTASK","fabricio@teste","Tarefa liberada do projeto ","Acompanhamento de tarefas PMS","I")

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  06/25/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca desconto do cliente (utilizado nos gatilhos do PV)   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VDGetDes(nDesc,cCliente,cLoja)
********************************************
Local nDesconto	:=0
Local cCampo	:=""
Local aSave		:=SaveArea1({"DA0","SA1"})
Default nDesc=0

If nDesc<>0
	SA1->(DBSetOrder(1))
	SA1->(DBSeek(xFilial("SA1")+cCliente+cLoja))
	If !Empty(M->C5_TABELA)
		DA0->(DBSetOrder(1))
		DA0->(DBSeek(xFilial("DA0")+M->C5_TABELA))
		If DA0->DA0_LINHAT=="S"
			cCampo:="SA1->A1_DESC"+STR(nDesc,1,0)+"S"
		Else
			cCampo:="SA1->A1_DESC"+STR(nDesc,1,0)
		Endif
	Else
		cCampo:="SA1->A1_DESC"+STR(nDesc,1,0)
	Endif
	
	If Type(cCampo)<>"U"
		nDesconto:=&cCampo
	Endif
	
Endif

RestArea1(aSave)

Return nDesconto


User Function VD410Ven()
************************
Local aSave:=SaveArea1({"DA0","SA3","SA1"})
Local lRet :=.T.

DA0->(DBSetOrder(1))                
SA1->(DBSetOrder(1))                
SA3->(DBSetOrder(1))                

If DA0->(DBSeek(xFilial("DA0")+M->C5_TABELA))
   	If DA0->DA0_LINHAT=="S"  //// Tabela Servitec usa comissใo customizada 
		If SA1->(DBSeek(xFilial("SA1")+M->(C5_CLIENTE+C5_LOJACLI)))
			M->C5_COMIS1:=SA1->A1_COMISSV
		Endif
	Endif
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณWillian Wamser Rosa บ Data ณ  06/11/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se campo A1_INADIMP do cliente ้ igual a "S" 	  บฑฑ
ฑฑบ          ณ se for retorna .T. caso contrario .F. 					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fConInad (cCli,cLoja)
	Local lRetorno:= .F.

	dbSelectArea("SA1")
	dbSetOrder(1)
	dbGoTop()
	dbSeek(xFilial("SA1")+cCli+cloja,.T.)

	IF (SA1->A1_INADIMP = 'S')
		lRetorno:= .T.
	EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณFabricio Cargnin    บ Data ณ  06/11/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se pedido deve ser sinalizado como urgente para	 บฑฑ
ฑฑบ          ณ o PCP                                     				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User function fVerUPCP(cPedido)
*******************************
Local lUrgente:=.F.
Local cQuery

cQuery:= " SELECT C6_NUM, A1_NOME, C6_PRODUTO , C6_QTDVEN, "
cQuery+= " ISNULL((SELECT SUM(B2_QATU+B2_SALPEDI-B2_RESERVA-B2_QEMP)" 
cQuery+= " 		FROM "+RetSqlTab("SB2")+" " 
cQuery+= " 		WHERE" 
cQuery+= " 		B2_FILIAL=C6_FILIAL AND B2_COD=C6_PRODUTO AND B2_LOCAL=C6_LOCAL AND SB2.D_E_L_E_T_<>'*'),0) SALDO_DISPONIVEL"
cQuery+= " FROM "
cQuery+= " 		"+RetSqlTab("SC5")+"," 
cQuery+= " 		"+RetSqlTab("SC6")+", "
cQuery+= " 		"+RetSqlTab("SA1")+","
cQuery+= " 		"+RetSqlTab("SC9")+" "
cQuery+= " WHERE"
cQuery+= " 	C5_FILIAL='"+xFilial("SC5")+"' AND " 
cQuery+= " 	C5_NUM='"+cPedido+"' AND " 
cQuery+= " 	C6_FILIAL=C5_FILIAL AND "
cQuery+= " 	C6_NUM=C5_NUM AND "
cQuery+= " 	C6_QTDENT<C6_QTDVEN AND "
cQuery+= " 	C6_BLQ=' ' AND "
cQuery+= " 	C9_FILIAL=C6_FILIAL AND "
cQuery+= " 	C9_PEDIDO=C6_NUM AND  "
cQuery+= " 	C9_ITEM=C6_ITEM AND "
cQuery+= " 	C9_BLCRED=' ' AND "
cQuery+= " 	C9_NFISCAL=' ' AND  "
cQuery+= " 	C9_BLEST<>' ' AND "
cQuery+= " 	A1_FILIAL='"+xFilial("SA1")+"' AND "
cQuery+= " 	A1_COD=C5_CLIENTE AND "
cQuery+= " 	A1_LOJA=C5_LOJACLI AND  "
cQuery+= " 	A1_CTAREC='3101300001' AND " 
cQuery+= " 	SC5.D_E_L_E_T_<>'*' AND "
cQuery+= " 	SC6.D_E_L_E_T_<>'*' AND "
cQuery+= " 	SC9.D_E_L_E_T_<>'*' AND "
cQuery+= " 	SA1.D_E_L_E_T_<>'*' AND "
cQuery+= " 	ISNULL((SELECT SUM(B2_QATU+B2_SALPEDI-B2_RESERVA-B2_QEMP) " 
cQuery+= " 		FROM "+RetSqlTab("SB2")
cQuery+= " 		WHERE  "
cQuery+= " 		B2_FILIAL=C6_FILIAL AND B2_COD=C6_PRODUTO AND B2_LOCAL=C6_LOCAL AND SB2.D_E_L_E_T_<>'*'),0) < (C6_QTDVEN-C6_QTDENT) " 
cQuery+= " ORDER BY C6_PRODUTO  "

If Select("QRYURG") > 0
	dbSelectARea("QRYURG")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRYURG"

If QRYURG->(!Eof())
	SC5->(DBSetOrder(1))
	If SC5->(DBSeek(xFilial("SC5")+cPedido))
		If Empty(SC5->C5_ZNIVURG)
			Reclock("SC5",.f.)
			SC5->C5_ZNIVURG:="U"
			SC5->(MSUnlock())
		Endif
	Endif
Endif

Return lUrgente

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณWillian Wamser Rosa บ Data ณ  20/11/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Converte horas centesimal para horas relogio			 	  บฑฑ
ฑฑบ          ณ Paramentros: nValor = Hora centesimal, cSepar=separador	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                   	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fConHora(nValor, cSepar)
// Esta fun็ใo converte horas centesimal para horas rel๓gio.
    Local cHora := ""
    Local cMinutos := ""
    Default cSepar := ":"
    Default nValor := -1
     
    //Se for valores negativos, retorna a hora atual
    If nValor < 0
        cHora := SubStr(Time(), 1, 5)
        cHora := StrTran(cHora, ':', cSepar)
         
    //Senใo, transforma o valor num้rico
    Else
        cHora := Alltrim(Transform(nValor, "@E 999.99"))
         
        //Se o tamanho da hora for menor que 5, adiciona zeros a esquerda
        If Len(cHora) < 5
            cHora := Replicate('0', 5-Len(cHora)) + cHora
        EndIf
         
        //Fazendo tratamento para minutos
        cMinutos := SubStr(cHora, At(',', cHora)+1, 2)
        cMinutos := StrZero((Val(cMinutos)*60)/100, 2)
         
        //Atualiza a hora com os novos minutos
        cHora := SubStr(cHora, 1, At(',', cHora))+cMinutos
         
        //Atualizando o separador
        cHora := StrTran(cHora, ',', cSepar)
    EndIf
     
    //ConOut("> fConHora: "+cHora)
Return cHora

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณWillian Wamser Rosa บ Data ณ  20/11/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna quantidade de dias uteis entre um periodo nใo	  บฑฑ
ฑฑบ          ณ contando dias de fins de semana e feriados				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fDiaUtil(dDataIni, dDataFim)
    Local aArea    := GetArea()
    Local nDias    := 0
    Local dDataAtual   := sToD("")
    Default dDataIni := dDataBase
    Default dDataFim := dDataBase
     
    //Enquanto a data atual for menor ou igual a data final ou final
    
	If dDataIni>dDataFim
		dDataAtual := dDataFim
		While dDataAtual <= dDataIni
			//Se a data atual for uma data Vแlida
			If dDataAtual == DataValida(dDataAtual) 
				nDias++
			EndIf
			
			dDataAtual := DaySum(dDataAtual, 1)
		EndDo
	Else
		dDataAtual := dDataIni
		While dDataAtual <= dDataFim
			//Se a data atual for uma data Vแlida
			If dDataAtual == DataValida(dDataAtual) 
				nDias++
			EndIf
			
			dDataAtual := DaySum(dDataAtual, 1)
		EndDo
    EndIf 
    
	RestArea(aArea)
Return nDias

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณWillian Wamser Rosa บ Data ณ  11/08/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Esta fun็ใo retorna os feriados dentro do periodo em um	  บฑฑ
ฑฑบDesc.     ณ array.Os feriados sใo consultados da SX5 tabela 63.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fRtFeria(dInicial,dFinal)

	Local cQuery:=""
	Local aRetorno:={}
	Local cAnoAtual:= SubStr(Dtoc(date()),7,2)
	Local cData:=""

	cQuery+= " SELECT "
	cQuery+= "  X5_DESCRI"
	cQuery+= " FROM "
	cQuery+= " "+RetSqlName("SX5")+" "
	cQuery+= " WHERE D_E_L_E_T_<>'*' "
	cQuery+= " AND "
	cQuery+= " X5_TABELA = '63' "
	cQuery+= " AND "
	cQuery+= " X5_FILIAL='"+xFilial("SX5")+"' "
	cQuery+= " ORDER BY R_E_C_N_O_ "
	
	If Select("SX5FERIAD") > 0
		dbSelectARea("SX5FERIAD")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "SX5FERIAD"

	While (SX5FERIAD->(!Eof()))	

		If(SUBSTR(SX5FERIAD->X5_DESCRI,6,1)==' ')
		
			cData:=SUBSTR(SX5FERIAD->X5_DESCRI,1,5)+'/'+cAnoAtual
			
			If(CTOD(cData)>=dInicial .and. CTOD(cData)<=dFinal)
				AAdd(aRetorno,cData)
			EndIf
		
		ElseIf(SUBSTR(SX5FERIAD->X5_DESCRI,7,2)==cAnoAtual)
		
			cData:=SUBSTR(SX5FERIAD->X5_DESCRI,1,8)
			
			If(CTOD(cData)>=dInicial .and. CTOD(cData)<=dFinal)
				AAdd(aRetorno,cData)
			EndIf
		
		EndIf
	
		SX5FERIAD->(DBSkip())
	
	EndDo	

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณWillian Wamser Rosa บ Data ณ  23/01/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Soma mais uma impressใo na NFe repassada nos parametros	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fNfeImp (cNfe,cSerie)
		
		dbSelectArea('SF2')
		dbSetOrder(1) // F2_FILIAL + F2_DOC + F2_SERIE
		//alert(xFilial('SF2')+cValToChar(nCont)+AllTrim(cSerie))
		If dbSeek(xFilial('SF2')+cNfe+AllTrim(cSerie))// Busca exata
			RECLOCK('SF2', .F.) // Bloqueia o registro para altera็ใo
			
				SF2->F2_QTIMPNF := SF2->F2_QTIMPNF+1
			
			MSUNLOCK()     // Destrava o registro
		EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณWillian Wamser Rosa    บ Data ณ  22/04/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo mascarar a hora repassada no  บฑฑ
ฑฑบ          ณparametro.											      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fMascHr (cHora)

	Local nPosPonto:=""
	
	cHora:=cValToChar(cHora)
	cHora:=replace(cHora,".",":")

	If(at(":",cHora,1)=0)

		cHora:= cHora+':00'

	EndIf

	if (cHora<>'0' .and. len(cHora)=1)
	
		cHora:= cHora+':00'
	
	EndIf

	nPosPonto:=at(":",cHora,1)

	If(cHora == '0')
		
		cHora:='00:00'
		return cHora
	EndIf
	
	If(cHora <> '00:00')
	
		if(len(SUBSTR(cHora,nPosPonto,3))<3)

			cHora:= cHora+"0"

		EndIf

		if(len(SUBSTR(cHora,1,nPosPonto))<3)

			cHora:= "0"+cHora

		EndIf
	EndIf

Return cHora

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  fGrupUsu  บAutor  ณWillian Wamser    บ Data ณ  15/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna .T. se usuแrio pertence ao grupo do parโmetro.      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function fGrupUsu(ccodUsu,aListaGru)
	
	Local i:=1
	Local j:=1 
	Local lAchou := .F.
	Local aGrupoUsu:= {}
		
	aGrupoUsu:= UsrRetGrp(cCodUsu)
    
	While i<=len(aGrupoUsu)
		While j<=len(aListaGru) .and. lAchou =.F.
			If alltrim(aGrupoUsu[i])==alltrim(aListaGru[j])
				lAchou   := .T.
			EndIf
			j:=j+1
		EndDo
		i:=i+1
		j:=1
	EndDo
	
Return lAchou

//Bibliotecas
#Include "Protheus.ch"
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  fGrupUsu  บAutor  ณWillian Wamser    บ Data ณ  25/05/20      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que abre a tela de escolha de arquivo do windows     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
 
User Function zChooseFile(cMascara)
    Local cResultado := ""
    Local cComando   := ""
    Local cDir       := GetTempPath()
    Local cNomBat    := "zChooseFile.bat"
    Local cArquivo   := "resultado.txt"
    Default cMascara := "Todos Arquivos (*.*)|*.*"
	     
    //Se o resultado jแ existir, exclui
    If File(cDir + cArquivo)
        FErase(cDir + cArquivo)
    EndIf
     
    //Monta o comando para abrir a tela de sele็ใo do windows
    cComando += '@echo off' + CRLF
    cComando += 'setlocal' + CRLF
    cComando += 'set ps_cmd=powershell "Add-Type -AssemblyName System.windows.forms|Out-Null;$f=New-Object System.Windows.Forms.OpenFileDialog;$f.Filter=' + "'"+cMascara+"'" + ';$f.showHelp=$true;$f.ShowDialog()|Out-Null;$f.FileName"' + CRLF
    cComando += '' + CRLF
    cComando += 'for /f "delims=" %%I in (' + "'%ps_cmd%'" + ') do set "filename=%%I"' + CRLF
    cComando += '' + CRLF
    cComando += 'if defined filename (' + CRLF
    cComando += '    echo %filename% > '+cArquivo + CRLF
    cComando += ')' + CRLF
     
    //Gravando em um .bat o comando
    MemoWrite(cDir + cNomBat, cComando)
      
    //Executando o comando atrav้s do .bat
    WaitRun(cDir+cNomBat, 2)
     
    //Se existe o arquivo
    If File(cDir + cArquivo)
     
        //Pegando o resultado que o usuแrio escolheu
        //cResultado := cValToChar(MemoRead(cDir + cArquivo))
		cResultado := cValToChar(MemoLine(MemoRead(cDir + cArquivo),/*nLineLength*/,1))
		
    EndIf
Return cResultado

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  SetFile  บAutor  ณWillian Wamser    บ Data ณ  25/05/20       บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz upload de arquivos para pasta desejada				  บฑฑ
ฑฑบDesc.     ณ(INTERFACE WINDOWS).										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function SetFile(cPastaDest,cMascara)
        
    Local resourceName:= "totvs.png"
    Local path := cPastaDest
    Local fileName:= path + resourceName
    Local targetDir:=""
	Local i:=1
	Local aArquivos:={}
	Local cDirArq:=""
	Local aRetorno:={}
	
    Local sucess:=.T.

	Local cMascara  := "*"
	Local cTitulo   := "Abrir"
	Local nMascpad  := 0
	Local cDirini   := "\"
	Local lSalvar   := .T. /*.fabriF. = Salva || .T. = Abre*/
	Local nOpcoes   := nOR(GETF_MULTISELECT,GETF_LOCALHARD)
	Local lArvore   := .F. /*.T. = apresenta o แrvore do servidor || .F. = nใo apresenta*/
	Local aLinha
	Local aRecnos	:={}
 
    If (GetRemoteType() == REMOTE_HTML)
        sucess:= (CpyS2TW(fileName, .T.) == 0)
    Else
        targetDir := cGetFile( cMascara, cTitulo, nMascpad, cDirIni, lSalvar, nOpcoes , lArvore)//Lower((U_zChooseFile(cMascara)))
		targetDir:= alltrim(StrTran(targetDir,"/","\"))
		
		If((!Empty(targetDir)) .and. (targetDir<>""))
			If(At("|",targetDir)<>0)
				targetDir:=targetDir+" |"
				While (Len(targetDir)>0 .and. sucess=.T.)  
			    	
					cDirArq:=SubStr(targetDir,1,At("|",targetDir))
					targetDir:=StrTran(targetDir,cDirArq,/*cReplace*/,/*nStart*/,/*nCount*/)
					cDirArq:=SubStr(cDirArq,1,At("|",cDirArq)-1)
					AAdd(aRetorno,AllTrim(cDirArq))
					sucess:= CpyT2S(AllTrim(cDirArq) , path)
					i+=1

				EndDo
			Else	
				AAdd(aRetorno,AllTrim(targetDir))
				sucess:= CpyT2S(AllTrim(targetDir) , path)
			EndIf
		EndIf
    Endif
 
    If (sucess)
        If (GetRemoteType() == 5)
            Alert("Arquivo enviado para download! " + CRLF + "Verifique se o browser nao bloqueou o popup!")
        Else
            //Alert("Arquivo  copiado com sucesso para !")
        EndIf
		Aviso("Anexo - Inclusใo","Anexos adicionados com sucesso!",{"Ok"})
    Else
       Alert("Erro ao fazer upload do arquivo.")
    Endif
	
Return aRetorno //targetDir

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  SetFileM  บAutor  ณWillian Wamser    บ Data ณ  24/11/21      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz upload de arquivos para pasta desejada				  บฑฑ
ฑฑบDesc.     ณ(INTERFACE Protheus).	Copia para multiplos diret๓rios.	   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function SetFileM(aPastaDest,cMascara)
        
    Local resourceName:= "totvs.png"
    Local path := ""
    Local fileName:= path + resourceName
    Local targetDir:=""
	Local i:=1
	Local j:=1
	Local aArquivos:={}
	Local cDirArq:=""
	Local aRetorno:={}
	
    Local sucess:=.T.

	Local cMascara  := "*"
	Local cTitulo   := "Abrir"
	Local nMascpad  := 0
	Local cDirini   := "\"
	Local lSalvar   := .T. /*.fabriF. = Salva || .T. = Abre*/
	Local nOpcoes   := nOR(GETF_MULTISELECT,GETF_LOCALHARD)
	Local lArvore   := .F. /*.T. = apresenta o แrvore do servidor || .F. = nใo apresenta*/
	Local aLinha
	Local aRecnos	:={}
 
    If (GetRemoteType() == REMOTE_HTML)
        sucess:= (CpyS2TW(fileName, .T.) == 0)
    Else
        targetDir := cGetFile( cMascara, cTitulo, nMascpad, cDirIni, lSalvar, nOpcoes , lArvore)//Lower((U_zChooseFile(cMascara)))
		targetDir:= alltrim(StrTran(targetDir,"/","\"))
		
		If((!Empty(targetDir)) .and. (targetDir<>""))
			If(At("|",targetDir)<>0)
				targetDir:=targetDir+" |"
				While (Len(targetDir)>0 .and. sucess=.T.)  
			    	
					cDirArq:=SubStr(targetDir,1,At("|",targetDir))
					targetDir:=StrTran(targetDir,cDirArq,/*cReplace*/,/*nStart*/,/*nCount*/)
					cDirArq:=SubStr(cDirArq,1,At("|",cDirArq)-1)
					AAdd(aRetorno,AllTrim(cDirArq))
					
					While(i<=Len(aPastaDest).and. sucess=.T.)
						sucess:= CpyT2S(AllTrim(cDirArq) , aPastaDest[i])
						i+=1
					EndDo
					i:=1
					
				EndDo
			Else	
				AAdd(aRetorno,AllTrim(targetDir))
				cDirArq:=AllTrim(targetDir)
				While(i<=Len(aPastaDest).and. sucess=.T.)
					sucess:= CpyT2S(AllTrim(cDirArq) , aPastaDest[i])
					i+=1
				EndDo
				i:=1
			EndIf
		EndIf
    Endif
 
    If (sucess)
        If (GetRemoteType() == 5)
            Alert("Arquivo enviado para download! " + CRLF + "Verifique se o browser nao bloqueou o popup!")
        Else
            //Alert("Arquivo  copiado com sucesso para !")
        EndIf
		Aviso("Anexo - Inclusใo","Anexos adicionados com sucesso!",{"Ok"})
    Else
       Alert("Erro ao fazer upload do arquivo.")
    Endif
	
Return aRetorno //targetDir

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  workFlow    บAutor  Willian Wamser    บ Data ณ  05/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para criar um WorkFlow sem rastreabilidade.		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function WorkFlow(cTitulo,cDest,cArqHtml,aDados)

	Local i:=1

	oProcess := TWFProcess():New(cArqHtml,OemToAnsi(cTitulo))
	oProcess:NewTask(cArqHtml,"\WORKFLOW\"+cArqHtml+".HTM")
	//RastreiaWF(oProcess:fProcessID+"."+oProcess:fTaskID,cProcess,"WFPJTPEND","Selecionando Itens","WorkFlow")
	oProcess:cSubject := cTitulo
	oProcess:bReturn  := ""
	oHTML := oProcess:oHTML
	
	oHtml:ValByName("emissao",DTOC(Date()))
	oProcess:cTo := cDest
	
	While(i<=Len(aDados))

		oHtml:ValByName(aDados[i][1],aDados[i][2])
		
		i+=1
	EndDo
	oProcess:Start()
	oProcess:Finish()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  workFlow    บAutor  Willian Wamser    บ Data ณ  19/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo desenvolvida para pesquisar conteudo dentro de arrayบฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function PsqArray(aItens,nPosicao,cConteudo)

	Local lAchou:=.F.
	Local i:=1
	Local nRetorno:=0

	While(i<=len(aItens) .and. (lAchou=.F.) )
	
		If(At(Upper(AllTrim(cConteudo)),Upper(AllTrim(aItens[i][nPosicao])))<>0)
			nRetorno:=i
			lAchou:=.T.
		EndIf
		i+=1
	EndDo

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  workFlow    บAutor  Willian Wamser    บ Data ณ  21/08/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criada para alimentar o campo C5_ALTERAD com valor 1บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function C5MrkAlt(cPedido,nOpc)
	
	Local nStatusDel:=0
	Local cQuery:=""

	/*DBSelectArea("SC5")
	DBSetOrder(1)
	DBSeek(xFilial("SC5")+cPedido)
		
	Reclock("SC5" , .F.)
		SC5->C5_ALTERAD:="1"
	SC5->(MSUnlock())*/

	cQuery+=" UPDATE "
	cQuery+=" 	"+RetSqlName("SC5")+" "
	cQuery+=" SET "
	cQuery+=" 	C5_ALTERAD='"+nOpc+"' "
	cQuery+=" WHERE "
	cQuery+=" 	C5_NUM = '"+cPedido+"' "
	cQuery+=" AND "
	cQuery+=" 	C5_FILIAL='"+xFilial("SC5")+"' "

	nStatusDel := TCSqlExec(cQuery)

	if (nStatusDel < 0)
		conout("TCSQLError() " + TCSQLError())
	endif		

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VEDXFUN      บAutor  Willian Wamser    บ Data ณ  06/11/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo consulta se c๓digo de produto realmente existe.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ConsProd(cCodProdut)
	
	Local lRetorno:=.F.

	if(Len(AllTrim(cCodProdut))<15)
		cCodProdut:=cCodProdut+' '
	EndIf

	DBSelectArea("SB1")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("SB1")+cCodProdut)
	DBCloseArea("SB1")


Return lRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED366      บAutor  Willian Wamser    บ Data ณ  12/11/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consulta de fornecedor por c๓digo e loja.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fConForn(cCodForn,cLoja)
	
	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+=" SELECT "
	cQuery+=" 	A2_COD "
	cQuery+=" FROM "
	cQuery+=" "+RetSqlName("SA2")+" A2 "
	cQuery+=" WHERE "
 	cQuery+=" 	A2.A2_COD='"+cCodForn+"' "
 	cQuery+=" 	AND "
 	cQuery+=" 	A2.A2_LOJA='"+cLoja+"' "
 	cQuery+=" 	AND "
 	cQuery+=" 	A2.D_E_L_E_T_<>'*' "
 	cQuery+=" 	AND "
 	cQuery+=" 	A2.A2_MSBLQL<>'1' "
	cQuery+=" 	AND "
	cQuery+=" 	A2.A2_FILIAL = '"+xFilial("SA2")+"' "

	If Select("QRYSA2") <> 0
		QRYSA2->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSA2"

	If(QRYSA2->(!Eof()))
		lRetorno:=.T.
	EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED366      บAutor  Willian Wamser    บ Data ณ  12/11/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consulta condi็ใo de pagamento.                     		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fCsConPg(cConPag)
	
	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+=" SELECT "
	cQuery+=" 	E4_CODIGO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("SE4")+" E4 "
	cQuery+=" WHERE "
	cQuery+=" 	E4.E4_CODIGO='"+cConPag+"' "
	cQuery+="  	AND "
	cQuery+="  	E4.D_E_L_E_T_<>'*' "
	cQuery+="  	AND "
	cQuery+="  	E4.E4_FILIAL='"+xFilial("SE4")+"' "
	cQuery+=" 	AND "
 	cQuery+=" 	E4.E4_MSBLQL<>'1' "

	If Select("QRYSE4") <> 0
		QRYSE4->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSE4"

	If(QRYSE4->(!Eof()))
		lRetorno:=.T.
	EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN      บAutor  Willian Wamser    บ Data ณ  09/03/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consulta c๓digo ean repedito em outro produto.     		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fCsCdBar(cProduto, cEan)
	
	Local cQuery:=""
	Local lErro:=.F.

	cQuery+=" SELECT "
	cQuery+="  B1_COD,B1_DESC "
	cQuery+=" FROM "
	cQuery+=" "+RetSqlName("SB1")+" "
	cQuery+=" WHERE "
	cQuery+="  B1_FILIAL='"+xFilial("SB1")+"' "
	cQuery+="  AND "
	cQuery+="  D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  ltrim(rtrim(B1_YCODEAN)) = ltrim(rtrim('"+cEan+"')) "
	cQuery+="  AND "
	cQuery+="  B1_COD<>'"+cProduto+"' "

	If Select("QRYSB1") <> 0
		QRYSB1->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSB1"

	If(QRYSB1->(!Eof()))

		lErro:=.T.
		Help('',1,'EANINVALIDO',,"O c๓digo EAN cadastrado neste produto jแ existe no produto "+AllTrim(QRYSB1->B1_COD)+" - "+AllTrim(QRYSB1->B1_DESC)+".",1,0,.F.,,,,.T.,{"Preencha o campo 'C๓digo EAN' na aba 'Cadastrais' com outro c๓digo ou coloque como vazio."})
	EndIf

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN      บAutor  Willian Wamser    บ Data ณ  13/04/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna a data e hora do banco de dados.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function DataHora()

	local cQr := "SELECT CONVERT(VARCHAR, GETDATE(), 121) AS DATAHORA"
	If Select("QRYDTHR") <> 0
		dbSelectArea("QRYDTHR")
		dbCloseArea("QRYDTHR")
	Endif

	TCQUERY cQr NEW ALIAS "QRYDTHR"

	cDataHora := QRYDTHR->DATAHORA

Return cDataHora

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN      บAutor  Willian Wamser    บ Data ณ  22/04/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna se uma OP existe no sistema.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fConsOP(cOp)

	Local lRetorno:=.F.
	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+="  C2_NUM+C2_ITEM+C2_SEQUEN OP "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("SC2")+" "
	cQuery+=" WHERE "
	cQuery+="  D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  C2_FILIAL='"+xFilial("SC2")+"' "
	cQuery+="  AND "
	cQuery+="  C2_NUM+C2_ITEM+C2_SEQUEN='"+cOp+"' "

	If Select("QRYSC2") <> 0
		QRYSC2->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSC2"

	If(QRYSC2->(!Eof()))
		lRetorno:=.T.
	EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN บAutor ณ Willian Wamser     บ Data ณ 30/04/2021     บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para alimentar os dados da Z39 com os dados.	      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fCadaZ39(cOp,cLocFab,nQuant,cMoviment,cUsuario,cPendente,nQuantRec,cIdent)

	Local cProduto:=""
	Local lUsuario:=.F.
	//Local cEstorno:="N"

	//RpcSetType(3)
	//RpcSetEnv("01","01",,,,GetEnvServer(),{ }) //Abertura do ambiente em rotinas automแticas

	lUsuario:=(cUsuario<>"" .AND. !EMPTY(cUsuario))
	
	Conout("fCadaZ39 - Inicio")

	//Conout("fCadaZ39 - cIdent: "+cIdent)
	
	//Conout("cEstorno = "+cEstorno)

	DbSelectArea("SC2")
	DbSetOrder(1)
	DbSeek(xFilial("SC2")+cOp)

	cProduto:=SC2->C2_PRODUTO //"VS05700000170"
	
	//DbSelectArea("Z39")

	Begin Transaction

		Reclock("Z39",.T.)
		
		Z39->Z39_OP:=cOp
		Z39->Z39_PRODUT:=cProduto
		Z39->Z39_QUANT:=nQuant
		Z39->Z39_LOCFAB:=cLocFab
		Z39->Z39_MOVIME:=cMoviment
		Z39->Z39_PENDEN:=cPendente
		Z39->Z39_QTDREC:=nQuantRec
		
		//Conout("Z39_ESTORN: "+Z39->Z39_ESTORN)

		Z39->Z39_ESTORN:="N"//cEstorno
		
		//Conout("Z39_ESTORN: "+Z39->Z39_ESTORN)

		Z39->Z39_OBS:=""
		Z39->Z39_IDENT:=cIdent

		If(lUsuario)
			Z39->Z39_NUSUCA:=cUsuario //UsrRetName(RetCodUsr())
		Else
			Z39->Z39_NUSUCA:="CET_APONTA_PRODUCAO_MLT"//UsrRetName(RetCodUsr())
		EndIf
		
		Z39->Z39_DTCADA:=Date()
		Z39->Z39_HRCADA:=Time()
		
		If(lUsuario)
			Z39->Z39_NUSUAL:=cUsuario //UsrRetName(RetCodUsr())
		Else
			Z39->Z39_NUSUAL:="CET_APONTA_PRODUCAO_MLT"//UsrRetName(RetCodUsr())
		EndIf

		Z39->Z39_DTALTE:=Date()
		Z39->Z39_HRALTE:=Time()

		Z39->Z39_FILIAL:=xFilial("Z39")
		
		Z39->(MSUnlock())

	End Transaction
	
	Conout("fCadaZ39 - Fim")

	//RpcClearEnv()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN บAutor ณ Willian Wamser     บ Data ณ      04/05/2021บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para alimentar os dados da Z39 com os dados.	      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fCadaZ40(cProduto,cLocFis,nQtde,mObs,cIdent)
	
	Local nQtdeAnt:=0
	Local nQtdePos:=0

	nQtdeAnt:=fConLocFis(cProduto,cLocFis)
	nQtdePos:=nQtdeAnt+(nQtde)

	Begin Transaction

		Reclock("Z40",.T.)

		Z40->Z40_FILIAL:=xFilial("Z40")
		Z40->Z40_PRODUT:=cProduto
		Z40->Z40_LOCFIS:=cLocFis
		
		Z40->Z40_QTDANT:=nQtdeAnt
		Z40->Z40_QTDMOV:=nQtde
		Z40->Z40_QTDPOS:=nQtdePos
		Z40->Z40_OBS:=mObs
		Z40->Z40_IDENT:=cIdent

		Z40->Z40_NUSUCA:=UsrRetName(RetCodUsr())
		Z40->Z40_DTCADA:=Date()
		Z40->Z40_HRCADA:=Time()
		
		Z40->Z40_NUSUAL:=UsrRetName(RetCodUsr())
		Z40->Z40_DTALTE:=Date()
		Z40->Z40_HRALTE:=Time()
				
		Z40->(MSUnlock())

	End Transaction

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN บAutor ณ Willian Wamser     บ Data ณ      04/05/2021บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina usada na fun็ใo fCadaZ40 para consultar o campo     บฑฑ
ฑฑบDesc.     ณ Z40_QTDPOS do ultimo lan็amento do produto e local fisico. บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fConLocFis(cProdut,cLocFis)

	Local cQuery:=""
	Local nRetorno:=0

	cQuery+=" SELECT "
	cQuery+="  Z40_QTDPOS "
	cQuery+=" FROM "
	cQuery+="  Z40010 "
	cQuery+=" WHERE "
	cQuery+="  Z40_FILIAL='"+xFilial("Z40")+"' "
	cQuery+="  AND "
	cQuery+="  D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  Z40_PRODUT='"+cProdut+"' "
	cQuery+="  AND "
	cQuery+="  Z40_LOCFIS='"+cLocFis+"' "
	cQuery+=" ORDER BY "
	cQuery+="  R_E_C_N_O_ DESC "

	If Select("QRYZ40") <> 0
		QRYZ40->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ40"

	If(QRYZ40->(!Eof()))
		 nRetorno:=QRYZ40->Z40_QTDPOS
	EndIf

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VEDXFUN     บAutor  ณWillian Wamser Rosa   บ Data ณ  25/05/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo feita para retornar o nome do comprador repassado    บฑฑ
ฑฑบ          ณvia parโmetro.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fRetComp(cUsuario)
    Local cRetorno:=""
    Local cQuery:=""

    cQuery+="   SELECT "
    cQuery+="       Y1_COD, "
    cQuery+="       Y1_NOME "
    cQuery+="   FROM "
    cQuery+="       "+RetSqlName("SY1")+" "
    cQuery+="   WHERE "
    cQuery+="       Y1_USER='"+cUsuario+"' "

    If Select("QRYSY1") <> 0
        QRYSY1->(dbCloseArea())
    End

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSY1"

    If(QRYSY1->(!Eof()))
        cRetorno:=QRYSY1->Y1_NOME
    EndIf

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VEDXFUN     บAutor  ณWillian Wamser Rosa   บ Data ณ  28/07/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que retorna todos os usuแrios que pertencem ao grupo บฑฑ
ฑฑบ          ณde usuแrios mecionado no parโmetro.                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function RtUsuGru(cCodGrupo)

	Local aAllUsers:=FWSFALLUSERS()
	Local aGrupoUsu:={}
	Local aRtUsuario:={}
	Local lAchou:=.F.
	Local i:=1
	Local j:=1

	While i<=Len(aAllUsers)

		aGrupoUsu:= UsrRetGrp(NIL,aAllUsers[i][2])

		While j<=len(aGrupoUsu) .and. lAchou =.F.
			If(alltrim(aGrupoUsu[j])==cCodGrupo)
				lAchou:= .T.
				aaDD(aRtUsuario,{aAllUsers[i][2],UsrRetMail(aAllUsers[i][2])})
			EndIf
			j+=1
		EndDo

		i+=1
		j:=1
		lAchou:=.F.

	EndDo

Return aRtUsuario

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VEDXFUN     บAutor  ณWillian Wamser Rosa   บ Data ณ  25/08/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que retorna a matricula do usuแrio atrav้s do c๓digo บฑฑ
ฑฑบ          ณde usuแrio repassado via parโmetro.                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function usrMat(cUsuario)

	Local cQuery:=""
	Local cRetorno:=""

	cQuery+=" SELECT "
	cQuery+=" 	RA_MAT, "
	cQuery+=" 	AI3_USRSIS  "
	cQuery+=" FROM "
	cQuery+=" 	RD0010 RD0 "
	cQuery+=" 		INNER JOIN AI3010 AI ON "
	cQuery+=" 			AI3_CODUSU = RD0_PORTAL "
	cQuery+=" 		INNER JOIN SRA010 RA ON "
	cQuery+=" 			RA_CIC = RD0_CIC "
	cQuery+=" WHERE "
	cQuery+=" 	AI.D_E_L_E_T_ <> '*' "
	cQuery+=" 	AND RD0.D_E_L_E_T_ <> '*' "
	cQuery+=" 	AND RA.D_E_L_E_T_ <> '*' "
	cQuery+=" 	AND RA_FILIAL = '"+xFilial("SRA")+"' "
	cQuery+=" 	AND RD0_FILIAL = '"+xFilial("RD0")+"' "
	cQuery+=" 	AND AI3_FILIAL = '"+xFilial("AI3")+"' "
	cQuery+=" 	AND RA_DEMISSA = ' ' "
	cQuery+=" 	AND AI3_USRSIS= '"+cUsuario+"' "

	If Select("QRYUSR") <> 0
        QRYUSR->(dbCloseArea())
    End

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYUSR"

    If(QRYUSR->(!Eof()))
        cRetorno:=QRYUSR->RA_MAT
    EndIf

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VEDXFUN     บAutor  ณWillian Wamser Rosa   บ Data ณ  02/09/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para retornar dados gerais do cliente da SA1.        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function RetSA1(cCliente,cLoja)

    Local cQuery:=""
    Local aRetorno:={}

    cQuery+=" SELECT "
    cQuery+=" 	A1_CALCSUF,A1_COD, A1_NOME "
    cQuery+=" FROM "
    cQuery+=" 	SA1010 "
    cQuery+=" WHERE "
    cQuery+=" 	D_E_L_E_T_<>'*' "
    cQuery+=" 	AND "
    cQuery+=" 	A1_FILIAL='"+xFilial("SA1")+"' "
    cQuery+=" 	AND "
    cQuery+=" 	A1_COD='"+cCliente+"' "
    cQuery+=" 	AND "
    cQuery+=" 	A1_LOJA='"+cLoja+"' "

    If Select("QRYSA1") > 0
        dbSelectARea("QRYSA1")
        dbCloseArea()
    Endif

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSA1"

    If QRYSA1->(!Eof())

        aadd(aRetorno,{QRYSA1->A1_CALCSUF})

    Endif

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN      บAutor  Willian Wamser    บ Data ณ  20/09/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consulta se tem titulos em aberto e retorna valor total.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ConValDv(cCliente,cLoja)
	
	Local cQuery:=""
	Local cSitIgnora:=""
	Local lRetorno:=.F.

	cSitIgnora:=AllTrim(SuperGetMV("VDIGNSITCR",.F.,""))
	cSitIgnora:=AllTrim(StrTran(cSitIgnora,",","','"))

	cQuery+=" SELECT SUM(E1_SALDO) E1_SALDO "
	cQuery+=" FROM "+RetSqlName("SE1")+" "
	cQuery+=" WHERE E1_CLIENTE = '"+cCliente+"' "
	cQuery+=" 	AND E1_LOJA = '"+cLoja+"' "
	cQuery+=" 	AND E1_SALDO > 0 "
	cQuery+=" 	AND D_E_L_E_T_ <> '*' "
	cQuery+=" 	AND E1_TIPO NOT IN ('RA','NCC') "
	//cQuery+=" 	AND E1_SITUACA = '1' "
	If(cSitIgnora<>'')
		cQuery+=" AND E1_SITUACA NOT IN ('"+cSitIgnora+"') "
	Else
		cQuery+=" AND E1_SITUACA NOT IN ('4') " // 4 - RECUPERAวรO JUDICIAL
	EndIf

	cQuery+=" 	AND E1_FILIAL = '"+xFilial("SE1")+"' "
	cQuery+=" 	AND ( "
	cQuery+=" 		E1_VENCREA < CONVERT(VARCHAR(8), GETDATE(), 112) "
	cQuery+=" 	) "

	If Select("QRYSE1DV") <> 0
		QRYSE1DV->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSE1DV"

	If(QRYSE1DV->(!Eof()))
		If(QRYSE1DV->E1_SALDO>0)
			lRetorno:=.T.
		EndIf
	EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN      บAutor  Willian Wamser    บ Data ณ  27/09/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para identificar se o cliente tem RA ou NCC em 	  บฑฑ
ฑฑบDesc.     ณ aberto e gera um workflow de envio.					 	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function RaNccCli(cCliente,Cloja,cConPag)

	If getmv("VED_IMPBOL") .AND. cConPag <> "001"

		/*If Funname()=="VED172"
		SF2->(DBSetorder(1))
		SF2->(DBSeek(xFilial("SF2")+_CNFISCAL+_CSERIE))
		Endif*/
		// verificar se cliente tem credito.

		cAliasSE1 := GetNextAlias()
		BeginSql Alias cAliasSE1
			COLUMN E1_VENCORI AS DATE
			SELECT COUNT(*) QTIT
			FROM %Table:SE1% SE1
			WHERE
			SE1.E1_FILIAL = %xFilial:SE1% AND
			SE1.E1_CLIENTE = %Exp:cCliente% AND 
			SE1.E1_LOJA = %Exp:Cloja% AND
			((SE1.E1_TIPO = 'NCC') OR (SE1.E1_TIPO = 'RA ' )) AND
			SE1.E1_SALDO > 0 AND
			SE1.%NotDel%
		EndSql

		cPara   := AllTrim(SuperGetMV("RANCCEMAIL",.F.,"/C/D/")) //"financeiro3@vedamotors.com.br"
		cMsg	:= "Cliente : "+cCliente+"-"+Cloja+" com RA ou NCC em aberto"

		If (cAliasSE1)->QTIT > 0
			Alert('Cliente com RA ou NCC em aberto....')

			u_VDEnvMail(cMsg,'Faturamento NFE : '+SF2->F2_DOC,cPara,,,"DANFE")	
			
		EndIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN      บAutor  Willian Wamser    บ Data ณ  13/12/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para retornar as FNC do atendimento repassado via   บฑฑ
ฑฑบDesc.     ณ parโmetro.												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fncatend(cAtendimen)

	Local cQuery:=""
	Local aRetorno:={}

	cQuery+=" SELECT "
	cQuery+=" 	UD_CODFNC "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("SUD")+" "
	cQuery+=" WHERE "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	UD_FILIAL='"+xFilial("SUD")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	UD_CODIGO='"+cAtendimen+"' "

	If Select("QRYSUD") <> 0
		QRYSUD->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSUD"

	If(QRYSUD->(!Eof()))
		While(QRYSUD->(!Eof()))
		 	aadd(aRetorno,QRYSUD->UD_CODFNC)
			QRYSUD->(dbSkip())
		EndDo
	EndIf

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN      บAutor  Willian Wamser    บ Data ณ  13/12/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para converter horas para segundos.				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function hr2SecFl(cHrComp)

	Local cHora:=""
	Local cMin:=""
	Local cSeg:=""

	Local nSegHora:=0
	Local nSegMin:=0
	Local nSeg:=0

	Local i:=1

	If(Len(cHrComp)=8)
	
		While(Len(cHrComp)>0)
			
			If(i=1)
				cHora:=SubStr(cHrComp, 1,2)
				cHrComp:=SubStr(cHrComp, 4,5)
			ElseIf(i=2)
				cMin:=SubStr(cHrComp, 1,2)
				cHrComp:=SubStr(cHrComp, 4,2)
			ElseIf(i=3)
				cSeg:=cHrComp
				cHrComp:=""
			EndIf
			i+=1
		
		EndDo
	
		nSegHora:=(VAL(cHora)*60)*60
		nSegMin:=VAL(cMin)*60
		nSeg:=VAL(cSeg)

	EndIf

Return (nSegHora+nSegMin+nSeg)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN      บAutor  Willian Wamser    บ Data ณ  13/12/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para converter segundos para horas.				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function Sec2HrFl(nSegundos)
	
	Local cHora:=""
	Local cMin:=""
	Local cSeg:=""
	Local cHoraFull:=""

	Local nHora:=0
	Local nMin:=0
	Local nSeg:=0

	If(nSegundos>0)
					
		nHora:=INT((nSegundos/60)/60)
		nMin:=INT((nSegundos/60)-(nHora*60))
		nSeg:=mod(nSegundos,60)

		cHora:=Iif(Len(cValToChar(nHora))=1,'0'+cValToChar(nHora),cValToChar(nHora))
		cMin:=Iif(Len(cValToChar(nMin))=1,'0'+cValToChar(nMin),cValToChar(nMin))
		cSeg:=Iif(Len(cValToChar(nSeg))=1,'0'+cValToChar(nSeg),cValToChar(nSeg))
		
		cHoraFull:=cHora+':'+cMin+':'+cSeg
	EndIf

Return (cHoraFull)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN      บAutor  Willian Wamser    บ Data ณ  15/12/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para converter segundos para horas decimais.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function Sec2HrD(nSegundos)
	
	Local nHora:=0
	Local nMin:=0
	Local nHrDec:=0

	If(nSegundos>0)

		If(nSegundos<60)
			nSegundos:=60
		EndIf

		nHora:=INT((nSegundos/60)/60)
		nMin:=INT((nSegundos/60)-(nHora*60))
		//nSeg:=mod(nSegundos,60)
		
		nMin:=ROUND(nMin/60,4)
				
		nHrDec:=nHora+nMin
		
	EndIf

Return (nHrDec)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN      บAutor  Willian Wamser    บ Data ณ  15/12/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para inserir apontamento na Z50010.				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/

User Function ApontZ50(cRegistro,cHrInicio,cHrFinal,nOpc,lFNC,cFonte)

	Local aFNC:={}
	Local i:=1
	
	Local cMensagem:=Iif(lFNC,"da FNC","do atendimento")
	Local nSegApt:=0
	Local nSegInicial:=U_hr2SecFl(cHrInicio)
	Local nSegFinal:=U_hr2SecFl(cHrFinal)
	Local nHrDec:=0

	Local cHrComplet:=""
	Local aUsuQAA:=U_UsuarQAA(RetCodUsr())
	Local aProdQAA:=U_ConsuSB1(aUsuQAA[1][2])
	Local nValor:=0
	
	nSegApt:=nSegFinal-nSegInicial

	nHrDec:=U_Sec2HrD(nSegApt)
	nValor:=nHrDec*aProdQAA[1][5]

	If(lFNC)
		aadd(aFNC,cRegistro)
		nSegApt:=nSegApt/1
	Else
		aFNC:=U_fncatend(cRegistro)
		nSegApt:=Int(nSegApt/Len(aFNC))
		nHrDec:=nHrDec/Len(aFNC)
		nValor:=nValor/Len(aFNC)
	EndIf

	cHrComplet:=U_Sec2HrFl(nSegApt)
			
	DbSelectArea("Z50")

	While(i<=Len(aFNC))

		Reclock("Z50" , .T.)

            Z50->Z50_FILIAL:=xFilial("Z50")		
            Z50->Z50_DTINI:=Date()
            Z50->Z50_HRINI:=cHrInicio
            Z50->Z50_DTFIM:=Date()
            Z50->Z50_HRFIM:=cHrFinal
            Z50->Z50_TEMPO:=cHrComplet
			Z50->Z50_TEMPOD:=nHrDec
            Z50->Z50_VALOR:=nValor
			
			If(nOpc=1)
            	Z50->Z50_OBSERV:="Apontamento de cria็ใo "+cMensagem+" "+cRegistro+"."
			ElseIf(nOpc=2)
				Z50->Z50_OBSERV:="Apontamento de altera็ใo "+cMensagem+" "+cRegistro+"."
            EndIf
			
			Z50->Z50_USUARI:=aUsuQAA[1][1]
			Z50->Z50_PROPOR:=Len(aFNC)
            Z50->Z50_CODFNC:=aFNC[i]
                                   
            Z50->Z50_DTCADA:=Date()
            Z50->Z50_HRCADA:=Time()
            Z50->Z50_NUSUCA:=UsrRetName(RetCodUsr())

            Z50->Z50_DTALTE:=Date()
            Z50->Z50_HRALTE:=Time()
            Z50->Z50_NUSUAL:=UsrRetName(RetCodUsr())
			Z50->Z50_FUNCAO:=cFonte//ProcName()//FunName()
		
    	Z50->(MSUnlock())   

		U_458ATemp(aFNC[i],cHrComplet,nValor)

		i+=1
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN      บAutor  Willian Wamser    บ Data ณ  16/12/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo retornar dados da tabela QAA010.					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/

User Function UsuarQAA(cCodigo)

	Local cQuery:=""
	Local aRetorno:={}

	cQuery+=" SELECT "
	cQuery+="  QAA_MAT, "
	cQuery+="  QAA_PRODUT "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("QAA")+" "
	cQuery+=" WHERE "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	QAA_FILIAL='"+xFilial("QAA")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	UPPER(RTRIM(LTRIM(QAA_LOGIN)))='"+UPPER(AllTrim(UsrRetName(cCodigo)))+"' "

	If Select("QRYQAA") <> 0
		QRYQAA->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYQAA"

	If(QRYQAA->(!Eof()))
		While(QRYQAA->(!Eof()))
		 	aadd(aRetorno,{QRYQAA->QAA_MAT,QRYQAA->QAA_PRODUT})
			QRYQAA->(dbSkip())
		EndDo
	EndIf

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN      บAutor  Willian Wamser    บ Data ณ  16/12/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consulta dados do produto referente a tabela SB1.     	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ConsuSB1(cProduto)
	
	Local cQuery:=""
	Local aRetorno:={}

	cQuery+=" SELECT "
	cQuery+="  B1.B1_COD,B1.B1_DESC,B1.B1_CUSTD,B1.B1_TIPO,B5.B5_CUSNCF,B1.B1_ORIGEM,B1_MSBLQL,B1.B1_LOCPAD,B1.B1_CONTA,B1.B1_CC "
	cQuery+=" FROM "
	cQuery+=" "+RetSqlName("SB1")+" B1 "
	cQuery+="  		LEFT JOIN "+RetSqlName("SB5")+" B5 ON "
	cQuery+="			B5.B5_COD=B1.B1_COD AND B5.D_E_L_E_T_<>'*' AND B5.B5_FILIAL='"+xFilial("SB5")+"' "
	cQuery+=" WHERE "
	cQuery+="  B1.B1_FILIAL='"+xFilial("SB1")+"' "
	cQuery+="  AND "
	cQuery+="  B1.D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  LTRIM(RTRIM(B1.B1_COD))='"+AllTrim(cProduto)+"' "

	If Select("QRYSB1PRO") <> 0
		QRYSB1PRO->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSB1PRO"

	If(QRYSB1PRO->(!Eof()))

		While(QRYSB1PRO->(!Eof()))
		 	aadd(aRetorno,{QRYSB1PRO->B1_COD,QRYSB1PRO->B1_DESC,QRYSB1PRO->B1_CUSTD,QRYSB1PRO->B1_TIPO,QRYSB1PRO->B5_CUSNCF,QRYSB1PRO->B1_ORIGEM,QRYSB1PRO->B1_MSBLQL,QRYSB1PRO->B1_LOCPAD,QRYSB1PRO->B1_CC,QRYSB1PRO->B1_CONTA})
			QRYSB1PRO->(dbSkip())
		EndDo
		
	EndIf

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  QNCGRAVF    บAutor  Willian Wamser    บ Data ณ  24/11/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criada para verificar se existem alguma FNC do      บฑฑ
ฑฑบDesc.     ณ atendimento repassado por parโmetro em situa็ใo diferente  บฑฑ
ฑฑบDesc.     ณ de 3 - Procede, 4 - Nใo Procede ou 5 - Cancelada.          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ExFNCAbe(cAtendimento)

	Local cQuery:=""
    Local lRetorno:=.F.

    cQuery+=" SELECT "
    cQuery+="   QI2_FNC, "
    cQuery+="   QI2_STATUS "
    cQuery+=" FROM "
    cQuery+="   "+RetSqlName("QI2")+" "
    cQuery+=" WHERE "
    cQuery+="   D_E_L_E_T_<>'*' "
    cQuery+="   AND "
    cQuery+="   QI2_FILIAL='"+xFilial("QI2")+"' "
    cQuery+="   AND "
    cQuery+="   QI2_NCHAMA='"+cAtendimento+"' "
    cQuery+="   AND "
    cQuery+="   QI2_STATUS NOT IN ('3','4','5') "

    If Select("QRYQI2") <> 0
		QRYQI2->(dbCloseArea())
	EndIf

    TCQUERY cQuery NEW ALIAS "QRYQI2"

	lRetorno:=QRYQI2->(!Eof())        

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VEDXFUN    บAutor  Willian Wamser    บ Data ณ  27/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criada para retornar o valor de cr้dito de RA e NCC บฑฑ
ฑฑบDesc.     ณ do cliente repassado por parโmetro.						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function crdRaNcc(cCliente,cLoja)

	Local cQuery:=""
	Local aRetorno:={}
	Local nRa:=0
	Local nNcc:=0

	cQuery+=" SELECT "
	cQuery+=" 	SUM(E1_SALDO) E1_SALDO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("SE1")+" "
	cQuery+=" WHERE "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	E1_FILIAL='"+xFilial("SE1")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	E1_CLIENTE='"+cCliente+"' "
	cQuery+=" 	AND "
	cQuery+=" 	E1_LOJA='"+cLoja+"' "
	cQuery+=" 	AND "
	cQuery+=" 	E1_TIPO IN ('RA') "
	cQuery+=" 	AND "
	cQuery+=" 	E1_SALDO>0 "
	cQuery+=" 	AND "
 	cQuery+=" 	E1_STATUS='A' "

	If Select("QRYRANCC") <> 0
		QRYRANCC->(dbCloseArea())
	EndIf

    TCQUERY cQuery NEW ALIAS "QRYRANCC"

	If(QRYRANCC->(!Eof()))
		nRa:=QRYRANCC->E1_SALDO
	EndIf

	cQuery:=" SELECT "
	cQuery+=" 	SUM(E1_SALDO) E1_SALDO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("SE1")+" "
	cQuery+=" WHERE "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	E1_FILIAL='"+xFilial("SE1")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	E1_CLIENTE='"+cCliente+"' "
	cQuery+=" 	AND "
	cQuery+=" 	E1_LOJA='"+cLoja+"' "
	cQuery+=" 	AND "
	cQuery+=" 	E1_TIPO IN ('NCC') "
	cQuery+=" 	AND "
	cQuery+=" 	E1_SALDO>0 "
	cQuery+=" 	AND "
 	cQuery+=" 	E1_STATUS='A' "

	If Select("QRYRANCC") <> 0
		QRYRANCC->(dbCloseArea())
	EndIf

    TCQUERY cQuery NEW ALIAS "QRYRANCC"

	If(QRYRANCC->(!Eof()))
		nNcc:=QRYRANCC->E1_SALDO
	EndIf

	QRYRANCC->(dbCloseArea())

	aadd(aRetorno,nRa)
	aadd(aRetorno,nNcc)

Return aRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VEDXFUN     บAutor  ณWillian Wamser Rosa   บ Data ณ  26/05/22บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para verificar se o cliente existe pelo CGC e retornaบฑฑ
ฑฑบDesc.     ณos dados,nใo traz registros deletados e bloqueados.	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function RetSA1CGC(cCgc)

    Local cQuery:=""
    Local aRetorno:={}

    cQuery+=" SELECT "
    cQuery+=" 	A1_COD, "
	cQuery+=" 	A1_LOJA, "
	cQuery+=" 	A1_NOME, "
	cQuery+=" 	A1_DESC1, "
	cQuery+=" 	A1_DESC2, "
	cQuery+=" 	A1_DESC3, "
	cQuery+=" 	A1_DESC4, "
	cQuery+=" 	A1_DESC5, "
	cQuery+=" 	A1_DESC6, "
	cQuery+=" 	A1_TRANSP, "
	cQuery+=" 	A1_TIPO, "
	cQuery+=" 	A1_VEND, "
	cQuery+=" 	A1_COND, "
	cQuery+=" 	A1_TABELA, "
	cQuery+=" 	A1_TPFRET, "
	cQuery+=" 	A1_EMAIL "
    cQuery+=" FROM "
    cQuery+=" 	"+RetSqlName("SA1")+" "
    cQuery+=" WHERE "
    cQuery+=" 	D_E_L_E_T_<>'*' "
    cQuery+=" 	AND "
    cQuery+=" 	A1_FILIAL='"+xFilial("SA1")+"' "
    cQuery+=" 	AND "
    cQuery+=" 	A1_CGC='"+cCgc+"' "
	cQuery+=" 	AND "
    cQuery+=" 	A1_MSBLQL<>'1' "

    If Select("QRYSA1CGC") > 0
        dbSelectARea("QRYSA1CGC")
        dbCloseArea()
    Endif

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSA1CGC"

    If QRYSA1CGC->(!Eof())

        aadd(aRetorno,{QRYSA1CGC->A1_COD,;
		QRYSA1CGC->A1_LOJA,;
		QRYSA1CGC->A1_NOME,;
		QRYSA1CGC->A1_DESC1,;
		QRYSA1CGC->A1_DESC2,;
		QRYSA1CGC->A1_DESC3,;
		QRYSA1CGC->A1_TRANSP,;
		QRYSA1CGC->A1_TIPO,;
		QRYSA1CGC->A1_VEND,;
		QRYSA1CGC->A1_COND,;
		QRYSA1CGC->A1_TABELA,;
		QRYSA1CGC->A1_TPFRET,;
		QRYSA1CGC->A1_EMAIL,;
		QRYSA1CGC->A1_DESC4,;
		QRYSA1CGC->A1_DESC5,;
		QRYSA1CGC->A1_DESC6})

    Endif

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN     บAutor  ณWillian Wamser    บ Data ณ  06/08/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para calcular somente data util.					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ClDtUtil(dData,nDias)

	Local i:=1
	Local dDataNova:=dData
	Local dDataUtil:=Date()

	While(i<=nDias)

		dDataNova:=DaySum(dDataNova,1)
		dDataUtil:=DataValida(dDataNova,.T.)

		If(dDataNova<>dDataUtil)
			dDataNova:=dDataUtil
			i+=1
		Else
			i+=1
		EndIf

	EndDo

Return dDataNova

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN     บAutor  ณWillian Wamser    บ Data ณ  02/06/22   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna o c๓digo da filial atrav้s do CNPJ 	  บฑฑ
ฑฑบDesc.     ณ caso nใo encontrar volta o n๚mero inteiro '00'.		 	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function RetCdFil(cCnpj)
	Local aSM0 := FWLoadSM0()
	Local cRetorno:="00"
	Local i:=1
	Local lAchou:=.F.

	While(i<=Len(aSM0) .and. lAchou=.F.)

		If(aSM0[i][18]==AllTrim(cCnpj))
			cRetorno:=aSM0[i][5]
			lAchou:=.T.
		EndIf
	
		i+=1

	EndDo

Return cRetorno


/*/{Protheus.doc} User Function vlrTabPv
	(Fun็ใo criada para retornar o valor de venda de um produto dentro de uma tabela de pre็o especํfica.)
	@type  Function
	@author Willian Wamser
	@since 28/06/2022
	@version 1.0.0
	
	@param cTabela, param_type, C๓digo da tabela de pre็o.
	@param cProduto, param_type, C๓digo do produto.
	@param dData, param_type, Data atual para validar a vig๊ncia.
	
	@return nReturno, float, Retorna o valor do produto encontrado, caso voltar zero, ้ por que nใo achou o produto com os parโmetros especํficados.
	
	/*/
User Function vlrTabPv(cTabela,cProduto,dData)
	
	Local cQuery:=""
	Local nRetorno:=0
	
	cQuery+=" SELECT TOP 1 "
	cQuery+="  DA1_PRCVEN "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("DA1")+" "
	cQuery+=" WHERE "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	DA1_FILIAL='"+xFilial("DA1")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	DA1_CODTAB='"+cTabela+"' "
	cQuery+=" 	AND "
	cQuery+=" 	DA1_CODPRO='"+cProduto+"' "
	cQuery+=" 	AND "
	cQuery+=" 	DA1_ATIVO='1' "
	cQuery+=" 	AND "
	cQuery+=" 	DA1_DATVIG<='"+Dtos(dData)+"' "
	cQuery+=" ORDER BY "
	cQuery+=" 	CAST(DA1_DATVIG AS DATE) DESC "

	If Select("QRYDA1SC6") > 0
        dbSelectARea("QRYDA1SC6")
        dbCloseArea()
    Endif

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYDA1SC6"

    If QRYDA1SC6->(!Eof())
		nRetorno:=QRYDA1SC6->DA1_PRCVEN
	EndIf

Return nRetorno

/*/{Protheus.doc} User Function gtCnpjRf
    (Consulta dados de CNPJ na Receita Federal.
		Erros retorno WS:
			400	Requisi็ใo invแlida
			401	Nใo autorizado
			403	Acesso negado
			404	Nใo encontrado
			429	Excesso de pedidos
			500	Erro interno

		aRetorno:
			1 - Razใo Social
			2 - Nome Fantasia
			3 - Logradouro
			4 - N๚mero
			5 - Complemento
			6 - Bairro
			7 - CEP
			8 - DDD
			9 - Telefone
			10 - E-mail
			11 - Data Abertura
			12 - UF
			13 - C๓digo Municํpio
			14 - Nome Municํpio
			15 - Inscri็ใo Estadual
			16 - Porte Empresa
			17 - Descri็ใo Porte Empresa
			18 - Natureza Jurํdica
			19 - Descri็ใo Natureza Jurํdica
			20 - MEI
			21 - Tipo Estabelecimento
			22 - Situa็ใo Cadastral
			23 - Motivo Situa็ใo Cadastral
			24 - Descri็ใo Motivo Situa็ใo Cadastral
							
	)
    @type  Function
    @author Willian Wamser
    @since 08/07/2022
    @version 1.0.0
    @param cCnpj, String, CNPJ do cliente
    @return aRetorno, Array, Array com os dados da Receita Federal
    @see (
		https://www.cnpj.ws/docs/api-publica/consultando-cnpj
		https://github.com/cnpj-ws/protheus
	)
    /*/
User Function gtCnpjRf (cCnpj)
	
	Local cJson      := ""
    Local cGetParms  := ""
    Local cHeaderGet := ""
    Local nTimeOut   := 200
    Local aHeadStr   := {"Content-Type: application/json"}
    Local i:=1
	Local lAchouIe:=.F.
	
	//Objetos
	Local oJson		 := Nil
	Local jIe:=Nil
	Local jEstabelec:=Nil
	Local jEstado:=NIL
	Local jIeEstado:=Nil
	Local jMunicipio:=NIL
	Local jNatJuridi:=NIL
	Local jPorte:=NIL
	Local jSimples:=NIL
	
	//Strings
	Local cRazaoSoci:=""
	Local cNomeFanta:=""
	Local cIe:=""
	Local cLogradour:=""
	Local cComplemen:=""
	Local cNumero:=""
	Local cBairro:=""
	Local cCep:=""
	Local cDDD:=""
	Local cTelefone:=""
	Local cEmail:=""
	Local aMunicipio:={}
	Local cUf:=""
	Local cURLCNPJWS:=""
	
	Local cPorte:=""
	Local cDescPorte:=""
	
	Local cNatJuridi:=""
	Local cDNtJuridi:=""
	
	Local cMEI:=""
	Local cTipoEstab:=""
	Local cSitCadast:=""
	
	Local cMotSitCad:=""
	Local cDMtSitCad:=""

	//Datas
	Local dDtAbert:=Date()

	Local aRetorno:={}
    
    If(!Empty(SuperGetMV("URLCNPJWS",.F.,"")) .and. SuperGetMV("URLCNPJWS",.F.,"")<>"")
		cURLCNPJWS:=AllTrim(SuperGetMV("URLCNPJWS",.F.,""))
	Else
		cURLCNPJWS:='https://publica.cnpj.ws/cnpj/'
	EndIf
    
    cJson := HttpGet(cURLCNPJWS+cCnpj, cGetParms, nTimeOut, aHeadStr, @cHeaderGet )
    
    //Transformando a string JSON em Objeto
	oJson := JsonObject():new()
    oJson:FromJson(cJson)

	If(oJson:GetJSonObject('status')=400 .or.oJson:GetJSonObject('status')=401 .or.oJson:GetJSonObject('status')=403 .or.oJson:GetJSonObject('status')=404 .or.oJson:GetJSonObject('status')=429 .or.oJson:GetJSonObject('status')=500)
		aadd(aRetorno,oJson:GetJSonObject('status'))
		aadd(aRetorno,DecodeUTF8(oJson:GetJSonObject('titulo'), "cp1252"))
		aadd(aRetorno,DecodeUTF8(oJson:GetJSonObject('detalhes'), "cp1252"))
	Else

		//Objetos
		jEstabelec:=oJson:GetJSonObject('estabelecimento')
		jIe:=jEstabelec:GetJSonObject('inscricoes_estaduais')
		jEstado:=jEstabelec:GetJSonObject('estado')
		jMunicipio:=jEstabelec:GetJSonObject('cidade')
		jPorte:=oJson:GetJSonObject('porte')
		jNatJuridi:=oJson:GetJSonObject('natureza_juridica')
		jSimples:=oJson:GetJSonObject('simples')
		jMotSitCad:=jEstabelec:GetJSonObject('motivo_situacao_cadastral')

		//Strings
		cRazaoSoci:=Upper(FwNoAccent(DecodeUTF8(oJson:GetJSonObject('razao_social'),"cp1252")))
		cNomeFanta:=IIf(jEstabelec:GetJSonObject('nome_fantasia')<>Nil,Upper(FwNoAccent(DecodeUTF8(jEstabelec:GetJSonObject('nome_fantasia'),"cp1252"))),"")
		cLogradour:=IIF(jEstabelec:GetJSonObject('tipo_logradouro')<>NIL,Upper(FwNoAccent(DecodeUTF8(jEstabelec:GetJSonObject('tipo_logradouro'),"cp1252"))),"")+" "+Upper(FwNoAccent(DecodeUTF8(jEstabelec:GetJSonObject('logradouro'),"cp1252")))
		cNumero:=StrTran(jEstabelec:GetJSonObject('numero'),'.','')
		cComplemen:=Iif(jEstabelec:GetJSonObject('complemento')<>Nil,Upper(FwNoAccent(DecodeUTF8(jEstabelec:GetJSonObject('complemento'),"cp1252"))),"")
		cBairro:=Upper(FwNoAccent(DecodeUTF8(jEstabelec:GetJSonObject('bairro'),"cp1252")))
		cCep:=jEstabelec:GetJSonObject('cep')
		cDDD:=IIf(Empty(jEstabelec:GetJSonObject('ddd1')),"",jEstabelec:GetJSonObject('ddd1'))
		cTelefone:=IIf(Empty(jEstabelec:GetJSonObject('telefone1')),"",jEstabelec:GetJSonObject('telefone1'))
		
		cEmail:=Iif(jEstabelec:GetJSonObject('email')<>Nil,Upper(FwNoAccent(DecodeUTF8(jEstabelec:GetJSonObject('email'),"cp1252"))),"")
		
		dDtAbert:=STOD(StrTran(jEstabelec:GetJSonObject('data_inicio_atividade'),"-",""))
		aMunicipio:=U_MunSiafi(jMunicipio:GetJSonObject('siafi_id'))
		cUf:=jEstado:GetJSonObject('sigla')

		cPorte:=Iif(jPorte<>Nil,jPorte:GetJSonObject('id'),"")
		cDescPorte:=Iif(jPorte<>Nil,Upper(FwNoAccent(DecodeUTF8(jPorte:GetJSonObject('descricao'),"cp1252"))),"")
		
		cNatJuridi:=Iif(jNatJuridi<>Nil,jNatJuridi:GetJSonObject('id'),"")
		cDNtJuridi:=Iif(jNatJuridi<>Nil,Upper(FwNoAccent(DecodeUTF8(jNatJuridi:GetJSonObject('descricao'),"cp1252"))),"")
		
		cMEI:=Iif(jSimples<>Nil,Upper(FwNoAccent(DecodeUTF8(jSimples:GetJSonObject('mei'),"cp1252"))),"")
		
		cTipoEstab:=Iif(jEstabelec:GetJSonObject('tipo')<>NIL,Upper(FwNoAccent(DecodeUTF8(jEstabelec:GetJSonObject('tipo'),"cp1252"))),"")
		
		cSitCadast:=Iif(jEstabelec:GetJSonObject('situacao_cadastral')<>"",Upper(FwNoAccent(DecodeUTF8(jEstabelec:GetJSonObject('situacao_cadastral'),"cp1252"))),"")
				
		cMotSitCad:=If(jMotSitCad<>Nil,jMotSitCad:GetJSonObject('id'),"")	
		cDMtSitCad:=If(jMotSitCad<>Nil,Upper(FwNoAccent(DecodeUTF8(jMotSitCad:GetJSonObject('descricao'),"cp1252"))),"")	

		While(i<=Len(jIe) .and. lAchouIe=.F.)
			jIeEstado:=jIe[i]:GetJSonObject('estado')
			If(jIeEstado:GetJSonObject('sigla')==AllTrim(cUf))
				cIe:=jIe[i]:GetJSonObject('inscricao_estadual')
				lAchouIe:=.T.
			EndIf
			i+=1
		EndDo
		
		aadd(aRetorno,cRazaoSoci)
		aadd(aRetorno,cNomeFanta)
		aadd(aRetorno,cLogradour)
		aadd(aRetorno,IIf(Empty(cNumero),"",cNumero))
		aadd(aRetorno,IIf(Empty(cComplemen),"",cComplemen))
		aadd(aRetorno,IIf(Empty(cBairro),"",cBairro))
		aadd(aRetorno,If(Empty(cCep),"",cCep))
		aadd(aRetorno,IIf(Empty(cDDD),"",cDDD))
		aadd(aRetorno,IIf(Empty(cTelefone),"",cTelefone))
		aadd(aRetorno,IIf(Empty(cEmail),"",cEmail))
		aadd(aRetorno,dDtAbert)
		aadd(aRetorno,cUf)
		aadd(aRetorno,aMunicipio[1])
		aadd(aRetorno,aMunicipio[2])
		aadd(aRetorno,IIf(Empty(cIe),"",cIe))
		aadd(aRetorno,cPorte)	
		aadd(aRetorno,cDescPorte)
		aadd(aRetorno,cNatJuridi)	
		aadd(aRetorno,cDNtJuridi)
		aadd(aRetorno,cMEI)	
		aadd(aRetorno,cTipoEstab)	
		aadd(aRetorno,cSitCadast)	
		aadd(aRetorno,cMotSitCad)	
		aadd(aRetorno,cDMtSitCad)	

	EndIf

Return aRetorno

/*/{Protheus.doc} User Function MunSiafi
	(Fun็ใo para consultar municipio na tabela CC2 pelo c๓digo Siafi)
	@type  Function
	@author Willian Wamser
	@since 11/07/2022
	@version 1.0.0
	@param cCodSiafi, String, c๓digo Siafi a ser pesquisado
	@return aRetorno, Array, C๓digo e nome do m๚nicipio encontrado da tabela CC2
	/*/
User Function MunSiafi(cCodSiafi)
	
	Local cQuery:=""
	Local aRetorno:={}

	cQuery+=" SELECT "
	cQuery+="  CC2_CODMUN, CC2_MUN "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("CC2")+" "
	cQuery+=" WHERE "
	cQuery+=" D_E_L_E_T_<>'*' "
	cQuery+=" AND "
	cQuery+=" CC2_FILIAL='"+xFilial("CC2")+"' "
	cQuery+=" AND "
	cQuery+=" CC2_CDSIAF='"+cCodSiafi+"' "
	
	If Select("QRYCC2") > 0
        dbSelectARea("QRYCC2")
        dbCloseArea()
    Endif

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYCC2"

    If QRYCC2->(!Eof())
		aadd(aRetorno,QRYCC2->CC2_CODMUN)
		aadd(aRetorno,QRYCC2->CC2_MUN)
	EndIf

Return aRetorno

/*/{Protheus.doc} User Function ConSX5S0
	(Fun็ใo para consultar a tabela SX5 no campo tabela S0, essa tabela ้ a de origem de produto,
	 consulta serve para ver se o registro repassado no parโmetro existe na tabela.)
	@type  Function
	@author Willian Wamser
	@since 12/09/2022
	@version 1.0.0
	@param cOrigem, String, origem do produto
	@return lRetorno, l๓gico, retorno .T. se o registro existe e .F. se nใo existe.
	/*/
	User Function ConSX5S0(cOrigem)
	
		Local cQuery:=""
		Local lRetorno:=.T.

		cQuery+=" SELECT "
		cQuery+="  X5_CHAVE "
		cQuery+=" FROM "
		cQuery+="  "+RetSqlName("SX5")+" "
		cQuery+=" WHERE "
		cQuery+="  D_E_L_E_T_<>'*' "
		cQuery+="  AND "
		cQuery+="  X5_FILIAL='"+xFilial("SX5")+"' "
		cQuery+="  AND "
		cQuery+="  X5_TABELA='S0' "
		cQuery+="  AND "
		cQuery+="  X5_CHAVE='"+cOrigem+"' "

		If Select("SX5S0") > 0
			dbSelectARea("SX5S0")
			dbCloseArea()
		Endif

		cQuery := ChangeQuery(cQuery)
		TCQUERY cQuery NEW ALIAS "SX5S0"

		lRetorno:=SX5S0->(!Eof())
		
	Return lRetorno

	/*/{Protheus.doc} User Function ConSZV
	(Fun็ใo para consultar a tabela SZV, consulta para ver se o registro repassado no parโmetro existe na tabela.)
	@type  Function
	@author Willian Wamser
	@since 12/09/2022
	@version 1.0.0
	@param cGpVenda, String, grupo de venda
	@return lRetorno, l๓gico, retorno .T. se o registro existe e .F. se nใo existe.
	/*/

	User Function ConSZV(cGpVenda)
	
		Local cQuery:=""
		Local lRetorno:=.T.
	
		cQuery+=" SELECT "
		cQuery+="   ZV_GRUPO "
		cQuery+=" FROM "
		cQuery+="  "+RetSqlName("SZV")+" "
		cQuery+=" WHERE "
		cQuery+="  D_E_L_E_T_<>'*' "
		cQuery+="  AND "
		cQuery+="  ZV_FILIAL='"+xFilial("SZV")+"' "
		cQuery+="  AND "
		cQuery+="  ZV_GRUPO='"+cGpVenda+"' "

		If Select("SZV") > 0
			dbSelectARea("SZV")
			dbCloseArea()
		Endif

		cQuery := ChangeQuery(cQuery)
		TCQUERY cQuery NEW ALIAS "SZV"

		lRetorno:=SZV->(!Eof())
		
	Return lRetorno

/*/{Protheus.doc} User Function ConSX521
	(Fun็ใo para consultar a tabela SX5 no campo tabela 21, essa tabela ้ a de grupo de tributa็ใo,
	 consulta serve para ver se o registro repassado no parโmetro existe na tabela.)
	@type  Function
	@author Willian Wamser
	@since 12/09/2022
	@version 1.0.0
	@param cGrTrib, String, grupo tributแrio
	@return lRetorno, l๓gico, retorno .T. se o registro existe e .F. se nใo existe.
	/*/
	User Function ConSX521(cGrTrib)
	
		Local cQuery:=""
		Local lRetorno:=.T.

		cQuery+=" SELECT "
		cQuery+="  X5_CHAVE "
		cQuery+=" FROM "
		cQuery+="  "+RetSqlName("SX5")+" "
		cQuery+=" WHERE "
		cQuery+="  D_E_L_E_T_<>'*' "
		cQuery+="  AND "
		cQuery+="  X5_FILIAL='"+xFilial("SX5")+"' "
		cQuery+="  AND "
		cQuery+="  X5_TABELA='21' "
		cQuery+="  AND "
		cQuery+="  X5_CHAVE='"+cGrTrib+"' "

		If Select("SX521") > 0
			dbSelectARea("SX521")
			dbCloseArea()
		Endif

		cQuery := ChangeQuery(cQuery)
		TCQUERY cQuery NEW ALIAS "SX521"

		lRetorno:=SX521->(!Eof())
		
	Return lRetorno

	/*/{Protheus.doc} User Function RQdEAN14
		(Fun็ใo que retorna a quantidade do EAN14 repassado atrav้s do ultimo digito verificador, fun็ใo usada em rotinas do Protheus e em rotinas do coletor do WMS.)
		@type  Function
		@author user
		@since 15/09/2022
		@version 1.0.0
		@param cProduto, String, codigo do produto
		@param cEAN14, String, codigo EAN14
		@param nTipo, numero, tipo da mensagem | 1 - Rodar em telnet | 2 - Rodar no Protheus
		@return return_var, return_type, return_description
	/*/
	User Function RQdEAN14(cProduto,cEAN14,nTipo)
		
		Local cDigVerifi:=""
		Local cCampoQtde:=""
		Local cCampoBloq:=""
		Local nQuant:=0
		Local lVldEan14:=.T.
		Local aRetorno:={}
		Local lAchou:=.T.

		lVldEan14:=SuperGetMV("VDVLDEAN14",.F.,"/C/D/")

		SB5->(DBSetOrder(1))
		If SB5->(DBSeek(xFilial("SB5") + cProduto))	

			cDigVerifi:=SUBSTR(cEAN14,14,1)
			cCampoQtde:='SB5->B5_EAN14'+cDigVerifi
			cCampoBloq:='SB5->B5_EAN14'+cDigVerifi+"B"
			
			If(cDigVerifi == '1' .or. cDigVerifi == '2'.or. cDigVerifi == '3'.or. cDigVerifi == '4'.or. cDigVerifi == '5'.or. cDigVerifi == '6'.or. cDigVerifi == '7'.or. cDigVerifi == '8')
				If(lVldEan14)
					If((&(cCampoBloq))=='2')
						nQuant:=(&(cCampoQtde))
					Else
						If(nTipo==1)
							DLVTAviso("Atencao","O codigo EAN14 "+AllTrim(cEAN14)+" esta bloqueado no campo 'BLQ EAN14"+cDigVerifi+"' na aba 'ACD' no cadastro de produto.")
						ElseIf(nTipo==2)
							Aviso("EAN14 Bloqueado","O codigo EAN14 "+AllTrim(cEAN14)+" esta bloqueado no campo 'BLQ EAN14"+cDigVerifi+"' na aba 'ACD' no cadastro de produto.",{"Ok"})
						EndIf
						lAchou:=.F.
					EndIf
				Else
					nQuant:=(&(cCampoQtde))
				EndIf
			Else
				If(nTipo==1)
					DLVTAviso("Atencao","O codigo EAN14 "+AllTrim(cEAN14)+" com digito verificador invแlido.")
				ElseIf(nTipo==2)
					Aviso("EAN14 Invแlido","O codigo EAN14 "+AllTrim(cEAN14)+" com digito verificador invแlido.",{"Ok"})
				EndIf
				lAchou:=.F.
			EndIf
		Else
			lAchou:=.F.
		Endif

		aadd(aRetorno,lAchou)
		aadd(aRetorno,nQuant)

	Return aRetorno


	/*/{Protheus.doc} User Function RNomeCli
		(Fun็ใo utilizada na tela de pedido de vendas (MATA410) para criar a coluna de nome do cliente para visualiza็ใo do aCols.)
		@type  Function
		@author Willian Wamser
		@since 26/09/2022
		@version 1.0.0
		@param cCdCliente, String, C๓digo do cliente
		@param cCdLoja, String, C๓digo da loja do cliente
		@return return_var, String, nome do cliente
		/*/
	User Function RNomeCli(cCdCliente,cCdLoja)

		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1")+cCdCliente+cCdLoja)
		
	Return SA1->A1_NOME


/*/{Protheus.doc} ProCrWms
	(Fun็ใo que consulta na tabela SB5010 no campo B5_CTRWMS e verifica se ้ igual a 1,
	 que ้ quando o produto ้ controlado pelo WMS.)
	@type  User Function
	@author Willian Wamser
	@since 08/11/2022
	@version 1.0.0
	@param cProduto, String, C๓digo do produto
	@return lRetorno, L๓gico, Retorna se o produto ้ controlado pelo WMS.
/*/
User Function ProCrWms(cProduto)

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+=" SELECT "
	cQuery+=" 	B5_CTRWMS "
	cQuery+=" FROM "
	cQuery+=" "+RetSqlName("SB5")
	cQuery+=" WHERE "
	cQuery+="  D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  B5_FILIAL='"+xFilial("SB5")+"' "
	cQuery+="  AND "
	cQuery+="  B5_COD='"+cProduto+"' "

	If Select("QRYSB5WMS") > 0
		dbSelectARea("QRYSB5WMS")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSB5WMS"

	If(QRYSB5WMS->B5_CTRWMS=='1')
		lRetorno:=.T.
	EndIF
		
Return lRetorno

/*/{Protheus.doc} User Function SX5RETRG
	(Fun็ใo para pesquisar um registro especํfico dentro da tabela SX5.)
	@type  Function
	@author Willian Wamser
	@since 27/01/2023
	@version 1.0.0
	@param cTabela, String, C๓digo da tabela
	@param cRegistro, String, C๓digo do registro
	@return aRetorno, Array, Dados do registro encontrado
	@see (
		https://tdn.totvs.com/display/public/framework/FWGetSX5
		https://terminaldeinformacao.com/2018/05/29/funcao-pega-os-registros-da-sx5-traz-em-um-array/
	)
	/*/
User Function SX5RETRG(cTabela, cRegistro, cLinguagem, cFilialReg)
	
	Local aRetSX5:={}
	Local aRetorno:={}
	Local lAchou:=.F.
	Local i:=1
	
	//Vetor com os dados do SX5com: [1] FILIAL[2] TABELA[3] CHAVE[4] DESCRICAO
	//Obs: Caso nใo seja encontrado registro no SX5 o valor do xRetorno ้ nulo.
	aRetSX5:=FWGetSX5(AllTrim(cTabela),nil,cLinguagem)
	
	While(i<=Len(aRetSX5) .and. lAchou=.F.)

		If(AllTrim(aRetSX5[i][3])==AllTrim(cRegistro) /*.and. Alltrim(aRetSX5[i][1])==Alltrim(cFilialReg)*/)
			
			aadd(aRetorno,aRetSX5[i][1])
			aadd(aRetorno,aRetSX5[i][2])
			aadd(aRetorno,aRetSX5[i][3])
			aadd(aRetorno,aRetSX5[i][4])
			
			lAchou:=.T.
		
		EndIf
		i+=1

	EndDo
	
Return aRetorno

/*/{Protheus.doc} User Function SX3RETRG
Fun็ใo que exporta a SX3 adicionando uma linha no array
@type  Function
@author Willian Wamser
@since 17/03/2023
@version 1.0.0
@param aArray, Array, Variแvel do Array que terแ o conte๚do adicionado (deve ser passado com @)
@param cCampo, Caractere, Nome do campo a ser verificado na SX3
@param nTipo, Numeric, Tipo do array
@param cTituloDef, Caractere, Tํtulo default da coluna a ser considerado no lugar do X3_TITULO
@param cCampoDef, Caractere, Nome do campo que serแ usado no array (para MsNewGetDados)
@param cBlocoDef, Caractere, Texto do bloco de c๓digo que serแ adicionado no array (para FWBrwColumn)
@param cAliasDef, Caractere, Alias Default usado em FWMarkBrowse no m้todo SetFields
@obs Tipos do nTipo:
    1 = Campos para FWTemporaryTable
    2 = Campos para um aHeader de um FWMarkBrowse
    3 = Campos para aSeek FWMarkBrowse
    4 = Campos para um aHeader de um MsNewGetDados
    5 = Campos para um aHeader composto de FWBrwColumn, por้m para usar em um FWFormBrowse
    6 = Campos para filtro de SetFieldFilter em um FWFormBrowse
    7 = Campos para defini็ใo de um FWMarkBrowse (m้todo SetFields)

	Link documenta็ใo: https://terminaldeinformacao.com/2022/06/15/funcao-para-otimizar-a-busca-de-dados-da-sx3-para-substituir-a-opensxs/
/*/
 
User Function SX3RETRG(aArray, cCampo, nTipo, cTituloDef, cCampoDef, cBlocoDef, cAliasDef,cAoAlterar,lObrigat)
    Local aArea        := GetArea()
    Local cFieldX3     := ""
    Local cTipoX3      := ""
    Local cTitX3       := ""
    Local cPictX3      := ""
    Local cCBoxX3      := ""
    Local cF3X3        := ""
    Local cValidX3     := ""
    Local cUsadoX3     := ""
    Local cRelacaoX3   := ""
	Local cVisualX3    := ""
	Local cObrigatX3   :=""
    Local aTamX3       := {}
    Local nTamArr      := 0
    Local cAliasTab    := ""
    Default aArray     := {}
    Default cCampo     := ""
    Default nTipo      := 0
    Default cTituloDef := ""
    Default cCampoDef  := ""
    Default cBlocoDef  := ""
    Default cAliasDef  := ""
	Default cAoAlterar := ""
	Default lObrigat   := NIL
 
    //Se tiver campo preenchido
    If ! Empty(cCampo)
        cFieldX3 := GetSX3Cache(cCampo, "X3_CAMPO")
 
        //Se o campo for encontrado na SX3
        If ! Empty(cFieldX3)
            nTamArr    := Len(aArray) + 1
            cAliasTab  := AliasCPO(cFieldX3)
            cTipoX3    := GetSX3Cache(cFieldX3, "X3_TIPO")
            aTamX3     := TamSX3(cFieldX3)
            cTitX3     := Iif(Empty(cTituloDef), GetSX3Cache(cFieldX3, "X3_TITULO"), cTituloDef)
            cPictX3    := PesqPict(cAliasTab, cFieldX3)
            cCBoxX3    := GetSX3Cache(cFieldX3, "X3_CBOX")
            cF3X3      := GetSX3Cache(cFieldX3, "X3_F3")
            cValidX3   := GetSX3Cache(cFieldX3, "X3_VALID")
            cUsadoX3   := GetSX3Cache(cFieldX3, "X3_USADO")
            cRelacaoX3 := GetSX3Cache(cFieldX3, "X3_RELACAO")
			cVisualX3  := GetSX3Cache(cFieldX3, "X3_VISUAL")
			cObrigatX3 := GetSX3Cache(cFieldX3, "X3_OBRIGAT")			
 
            //Para montar a Struct de uma FWTemporaryTable
            If nTipo = 1
                aAdd(aArray, {;
                    Iif(Empty(cCampoDef), cCampo, cCampoDef),;
                    cTipoX3,;
                    aTamX3[1],;
                    aTamX3[2];
                })
 
            //Para montar o aHeader de telas com Browse (FWMarkBrowse)
            ElseIf nTipo = 2
                aAdd(aArray, {;
                    Iif(Empty(cCampoDef), cCampo, cCampoDef),; 
                    cTitX3,;
                    nTamArr,;
                    cPictX3,;
                    1,;
                    aTamX3[1],;
                    aTamX3[2],;
                    cCBoxX3;
                })
 
            //Para montar o aSeek em telas com Pesquisa no Browse
            ElseIf nTipo = 3
                aAdd(aArray, { cTitX3, ;
                    { { "",;
                        cTipoX3,;
                        aTamX3[1],;
                        aTamX3[2],;
                        cTitX3,;
                        cPictX3;
                    } };
                })
 
            //Para montar o aHeader de telas com Browse (MsNewGetDados)
            ElseIf (nTipo = 4)
                aAdd(aArray, {;
                    cTitX3,;
                    Iif(Empty(cCampoDef), cCampo, cCampoDef),;
                    cPictX3,;
                    aTamX3[1],;
                    aTamX3[2],;
                    IIf((cAoAlterar<>'' .and. !Empty(cAoAlterar)),cAoAlterar,cValidX3),;
                    cUsadoX3,;
                    cTipoX3,;
                    cF3X3,;
                    cRelacaoX3,;
                    cCBoxX3,;
					"",;
					"",;
					cVisualX3,;
					"",;
					"",;
					IIF((lObrigat<>Nil),lObrigat,(AllTrim(cObrigatX3)=='€'));
                })
 
            //Para montar o aHeader de telas com FWBrwColumn (FWFormBrowse)
            ElseIf nTipo = 5
                aAdd(aArray, FWBrwColumn():New())
                nTamArr := Len(aArray)
 
                aArray[nTamArr]:SetType(cTipoX3)
                aArray[nTamArr]:SetTitle(cTitX3)
                aArray[nTamArr]:SetSize(aTamX3[1])
                aArray[nTamArr]:SetPicture(cPictX3)
                aArray[nTamArr]:SetDecimal(aTamX3[2])
                aArray[nTamArr]:SetData(&(cBlocoDef))
 
            //Para utilizar o m้todo SetFieldFilter (FWFormBrowse)
            ElseIf nTipo == 6
                aAdd(aArray, {;
                    cCampo,;
                    cTitX3,;
                    cTipoX3,;
                    aTamX3[1],;
                    aTamX3[2],;
                    cPictX3;
                })
 
            //Para utilizar o m้todo SetFields (FWMarkBrowse)
            ElseIf nTipo = 7
                aAdd(aArray, {;
                    cTitX3,;
                    &("{|| " + Iif(! Empty(cAliasDef), "(" + cAliasDef + ")->", "") + cCampo + "}"),;
                    cTipoX3,;
                    cPictX3,;
                    1,;
                    aTamX3[1],;
                    aTamX3[2],;
                    .F.,;
                    ,;
                    ,;
                    ,;
                    ,;
                    ,;
                    ,;
                    ,;
                    1;
                })
            EndIf
 
        EndIf
    EndIf
 
    RestArea(aArea)
Return aArray

/*/{Protheus.doc} cliEsEmb
(Func็ใo que valida se o cliente ้ especial, caso for gera um aviso mostrando as solicita็๕es do cliente.)
@type user function
@author Willian Wamser
@since 07/08/2024
@version 1.0.0
@param cCliente, String, C๓digo do cliente para ser verificado
/*/
User Function cliEsEmb(cCliente,cLoja)

	local cQuery:=""

	cQuery+=" SELECT "
 	cQuery+=" 	A1_ESPECIA, "
	cQuery+=" 	A1_COD, "
	cQuery+=" 	A1_NOME, "
	cQuery+=" 	ISNULL(CONVERT(VARCHAR(8000),CONVERT(VARBINARY(8000),A1_EMBESPE)),'') AS A1_EMBESPE "
	cQuery+=" FROM "
 	cQuery+=" "+RetSqlName("SA1")
	cQuery+=" WHERE "
 	cQuery+=" 	D_E_L_E_T_<>'*' "
 	cQuery+=" 	AND "
	cQuery+="	A1_FILIAL='"+xFilial("SA1")+"'"
	cQuery+=" 	AND "
 	cQuery+=" 	A1_MSBLQL='2' "
 	cQuery+=" 	AND "
 	cQuery+=" 	A1_COD='"+cCliente+"' "
 	cQuery+=" 	AND "
 	cQuery+=" 	A1_LOJA='"+cLoja+"' "

	If Select("QRYCLIEMB") > 0
		dbSelectARea("QRYCLIEMB")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYCLIEMB"

	If(QRYCLIEMB->A1_ESPECIA=='S')
		Aviso("Cliente com embalagem especial","O cliente "+AllTrim(QRYCLIEMB->A1_COD)+" - "+AllTrim(QRYCLIEMB->A1_NOME)+" estแ marcado como especial."+Chr(13)+Chr(10)+Chr(13)+Chr(10);
		+"Veja a seguir as solicita็๕es necessแrias referente a embalagem."+Chr(13)+Chr(10)+Chr(13)+Chr(10);
		+AllTrim(QRYCLIEMB->A1_EMBESPE),{"Ok"})
	EndIF 

Return 
