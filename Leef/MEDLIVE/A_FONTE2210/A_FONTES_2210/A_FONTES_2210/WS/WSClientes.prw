#include 'TOTVS.CH'
#include "APWEBSRV.CH"
#include "PROTHEUS.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#include "TOPCONN.ch"

WSStruct stCliente
	WSData A1_FILIAL as String
    WSData A1_LOJA as String
    WSData A1_NOME as String
    WSData A1_CGC as String
    WSData A1_PESSOA as String
    WSData A1_INSCR as String
    WSData A1_NREDUZ as String
    WSData A1_END as String
    WSData A1_BAIRRO as String
    WSData A1_MUN as String
    WSData A1_CEP as String
    WSData A1_EST as String
    WSData A1_CODPAIS as String
    WSData A1_PAIS as String
    WSData A1_HPAGE as String
    WSData A1_CONTATO as String
    WSData A1_DDD as String
    WSData A1_TEL as String
    WSData A1_EMAIL as String
    WSData A1_MMAILCO as String
    WSData A1_GRPTRIB as String
    WSData A1_CONTRIB as String
    WSData A1_NATUREZ as String
    WSData A1_ABATIMP as String
    WSData A1_MLTOTAL as Float
    WSData A1_MLSUS as Float
    WSData A1_MLCONV as Float
    WSData A1_MLPART as Float
    WSData A1_VEND as String
    WSData A1_VEND2 as String
    WSData A1_SATIV1 as String
    WSData A1_SATIV2 as String
    WSData A1_MBIONEX as Boolean
    WSData A1_LC as Float
    WSData A1_COD_MUN as String
    WSData A1_TIPO as String
    WSData A1_CONTA as String
    WSData A1_RISCO as String
    WSData A1_CLASVEN as String
    WSData A1_PRCANV as String
    WSData A1_MUMFAT as String
    WSData A1_BCO1 as String
    WSData A1_MJUSBCO as String
    WSData A1_MAGENCI as String
    WSData A1_MCONTA as String
    WSData A1_DTNASC as String
EndWSStruct

WSService WSCLIENTES Description "Cadastro de clientes via ExecAuto"
    WSData sCliente	        as stCliente
    WSData cCodCli          as String
    WSData cRet			    as String

    WSMethod Incluir	description "Inclui um cliente" 
	WSMethod Alterar 	description "Alterar um cliente"
	WSMethod Excluir	description "Exclui um cliente"
EndWSService

WSMethod Incluir WSReceive sCliente WSSend cRet WSService WSCLIENTES
	Local cRetOp := ''
	
	cRetOp := doOperacao(3, ::sCliente, nil)
	If (cRetOp[1] == .T.)
		SetSoapFault("CLIENTES:OP:" + cValToChar(3), cRetOp[2])
		Return .F.
	Else
		::cRet := cValToChar(cRetOp[2])
	EndIf
Return .T.

WSMethod Alterar WSReceive sCliente, cCodCli WSSend cRet WSService WSCLIENTES
	Local cRetOp := ''
	
	cRetOp := doOperacao(4, ::sCliente, cCodCli)
	If (cRetOp[1] == .T.)
		SetSoapFault("CLIENTES:OP:" + cValToChar(4), cRetOp[2])
		Return .F.
	Else
		::cRet := cRetOp[2]
	EndIf
Return .T.

WSMethod Excluir WSReceive cCodCli WSSend cRet WSService WSCLIENTES
    ::cRet := 'Excluido'
Return .T.

//Funçoes
Static Function toArray(oCliente)
	Local aRet := {}
    Local nI

	AAdd(aRet, {"A1_FILIAL", oCliente:A1_FILIAL,    nil})  
    //AAdd(aRet, {"A1_COD", NextNumero("SA1", 1, "A1_COD", .T.),  nil}) 
    AAdd(aRet, {"A1_LOJA", oCliente:A1_LOJA,        nil})    
    AAdd(aRet, {"A1_NOME", oCliente:A1_NOME,        nil})    
    AAdd(aRet, {"A1_CGC", oCliente:A1_CGC,          nil}) 
    AAdd(aRet, {"A1_PESSOA", oCliente:A1_PESSOA,    nil})    
    AAdd(aRet, {"A1_NREDUZ", oCliente:A1_NREDUZ,    nil})  
    AAdd(aRet, {"A1_END", oCliente:A1_END,          nil}) 
    AAdd(aRet, {"A1_BAIRRO", oCliente:A1_BAIRRO,    nil})  
    AAdd(aRet, {"A1_MUN", oCliente:A1_MUN,          nil}) 
    AAdd(aRet, {"A1_CEP", oCliente:A1_CEP,          nil}) 
    AAdd(aRet, {"A1_EST", oCliente:A1_EST,          nil}) 
    AAdd(aRet, {"A1_INSCR", oCliente:A1_INSCR,      nil}) 
    AAdd(aRet, {"A1_CODPAIS", oCliente:A1_CODPAIS,  nil}) 
    AAdd(aRet, {"A1_PAIS", oCliente:A1_PAIS,        nil})    
    AAdd(aRet, {"A1_HPAGE", oCliente:A1_HPAGE,      nil})   
    AAdd(aRet, {"A1_CONTATO", oCliente:A1_CONTATO,  nil}) 
    AAdd(aRet, {"A1_DDD", oCliente:A1_DDD,          nil}) 
    AAdd(aRet, {"A1_TEL", oCliente:A1_TEL,          nil}) 
    AAdd(aRet, {"A1_EMAIL", oCliente:A1_EMAIL,      nil})   
    AAdd(aRet, {"A1_MMAILCO", oCliente:A1_MMAILCO,  nil}) 
    AAdd(aRet, {"A1_GRPTRIB", oCliente:A1_GRPTRIB,  nil}) 
    AAdd(aRet, {"A1_CONTRIB", oCliente:A1_CONTRIB,  nil}) 
    AAdd(aRet, {"A1_NATUREZ", oCliente:A1_NATUREZ,  nil}) 
    AAdd(aRet, {"A1_ABATIMP", oCliente:A1_ABATIMP,  nil}) 
    AAdd(aRet, {"A1_MLTOTAL", oCliente:A1_MLTOTAL,  nil}) 
    AAdd(aRet, {"A1_MLSUS", oCliente:A1_MLSUS,      nil})   
    AAdd(aRet, {"A1_MLCONV", oCliente:A1_MLCONV,    nil})  
    AAdd(aRet, {"A1_MLPART", oCliente:A1_MLPART,    nil})  
    AAdd(aRet, {"A1_VEND", oCliente:A1_VEND,        nil})    
    AAdd(aRet, {"A1_VEND2", oCliente:A1_VEND2,      nil})   
    AAdd(aRet, {"A1_SATIV1", oCliente:A1_SATIV1,    nil})  
    AAdd(aRet, {"A1_SATIV2", oCliente:A1_SATIV2,    nil})  
    AAdd(aRet, {"A1_MBIONEX", oCliente:A1_MBIONEX,  nil}) 
    AAdd(aRet, {"A1_LC", oCliente:A1_LC,            nil})
    AAdd(aRet, {"A1_COD_MUN", oCliente:A1_COD_MUN,  nil})
    AAdd(aRet, {"A1_TIPO", oCliente:A1_TIPO,        nil})
    AAdd(aRet, {"A1_CONTA",  oCliente:A1_CONTA,     nil})
    AAdd(aRet, {"A1_RISCO",  oCliente:A1_RISCO,     nil})
    AAdd(aRet, {"A1_CLASVEN",  oCliente:A1_CLASVEN, nil})
    AAdd(aRet, {"A1_PRCANV",  oCliente:A1_PRCANV,   nil})
    AAdd(aRet, {"A1_MUMFAT",  oCliente:A1_MUMFAT,   nil})
    AAdd(aRet, {"A1_BCO1",  oCliente:A1_BCO1,       nil})
    AAdd(aRet, {"A1_MJUSBCO",  oCliente:A1_MJUSBCO, nil})
    AAdd(aRet, {"A1_MAGENCI",  oCliente:A1_MAGENCI, nil})
    AAdd(aRet, {"A1_MCONTA",  oCliente:A1_MCONTA,   nil})
    AAdd(aRet, {"A1_DTNASC",  CtoD(oCliente:A1_DTNASC), nil})

    // for nI := 1 to LEN(aRet)
    //     //conout(aRet[nI][1] + ':::' + cValToChar(aRet[nI][2]))
    // next
Return aRet

//Retorna array [Erro: bool, Mensagem: String]
Static Function doOperacao(nOp, sCliente, cCodCli)
	Local aCliente := {}
    Local cErro := ''
    Local aErro := {}
    Local nI := 1
    Local cMsg := ''
    Local cRet := .T.
    Private lMsErroAuto := .F.
    
    aCliente := toArray(sCliente)
    
    If nOp == 3
    	MSExecAuto({|x,y| Mata030(x,y)}, aCliente, nOp)
        //
        ConfirmSx8()  // FORÇA LIBERAÇÃO DOS NUMEROS - MACHADO 10/06/22
        //
		SA1->(DbSetOrder(1))
        SA1->(DBGoBottom())
    	cMsg := 'Cliente Incluido'
    ElseIf nOp == 4
    	DbSelectArea('SA1')
		SA1->(DbSetOrder(1))
		MsSeek(xFilial("SA1") + cCodCli + '02')
		RecLock('SA1', .F.)
    	MSExecAuto({|x,y,z| Mata030(x,y,z)}, aCliente, cCodCli, nOp)
    	MsUnLock()
    	cMsg := 'Cliente Alterado'
    ElseIf (nOp == 5)
    	MSExecAuto({|x,y| Mata030(x,y)}, cCodCli, nOp)
    	cMsg := 'Cliente Excluido'
    EndIf
    
    if (lMsErroAuto) 
    	//conout("Erro no ExecAuto")
    	cErro := MemoRead(cValToChar(NomeAutoLog()))
    	//conout(cErro)
    	
    	aErro := GetAutoGRLog()
		For nI := 1 To Len(aErro)
			//conout(aErro[nI])
		Next nZ
    	cRet := { .T., cErro }
    Else
    	cRet := { .F., SA1->(Recno()) }
    EndIf
Return cRet
