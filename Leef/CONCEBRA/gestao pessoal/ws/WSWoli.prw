#INCLUDE "protheus.ch"
#INCLUDE "apwebsrv.ch"

/* ===============================================================================
WSDL Location     http://integracoes.woli.com.br/Service1.svc?wsdl
Gerado em        04/03/18 16:38:15
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _BISNNIV ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWoli
------------------------------------------------------------------------------- */

WSCLIENT WSWoli

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD importacaoAluno
	WSMETHOD importacaoDeficiencia
	WSMETHOD importacaoSituacao
	WSMETHOD importacaoCargo
	WSMETHOD importacaoHierarquia1
	WSMETHOD importacaoHierarquia2
	WSMETHOD importacaoHierarquia3
	WSMETHOD getCursos
	WSMETHOD getLogs
	WSMETHOD importacaoDesativaAluno
	WSMETHOD matriculaAlunoIndividual

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cAluno                    AS string
	WSDATA   cparceria                 AS string
	WSDATA   cimportacaoAlunoResult    AS string
	WSDATA   cdeficiencia              AS string
	WSDATA   cimportacaoDeficienciaResult AS string
	WSDATA   csituacao                 AS string
	WSDATA   cimportacaoSituacaoResult AS string
	WSDATA   ccargo                    AS string
	WSDATA   cimportacaoCargoResult    AS string
	WSDATA   chierarquia1              AS string
	WSDATA   cimportacaoHierarquia1Result AS string
	WSDATA   chierarquia2              AS string
	WSDATA   cimportacaoHierarquia2Result AS string
	WSDATA   chierarquia3              AS string
	WSDATA   cimportacaoHierarquia3Result AS string
	WSDATA   cgetCursosResult          AS string
	WSDATA   nid_log                   AS int
	WSDATA   cdt_inicio                AS dateTime
	WSDATA   cdt_fim                   AS dateTime
	WSDATA   cgetLogsResult            AS string
	WSDATA   ccpf                      AS string
	WSDATA   cimportacaoDesativaAlunoResult AS string
	WSDATA   nid_curso                 AS int
	WSDATA   ndias_matriculados        AS int
	WSDATA   cmatriculaAlunoIndividualResult AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWoli
::Init()
::cparceria          := AllTrim(GetMV("MV_XIDWOLI",,"leytEQ4valg1+xNkOvWyFA=="))
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20171002 NG] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWoli
Return

WSMETHOD RESET WSCLIENT WSWoli
	::cAluno             := NIL 
	::cparceria          := AllTrim(GetMV("MV_XIDWOLI",,"leytEQ4valg1+xNkOvWyFA==")) 
	::cimportacaoAlunoResult := NIL 
	::cdeficiencia       := NIL 
	::cimportacaoDeficienciaResult := NIL 
	::csituacao          := NIL 
	::cimportacaoSituacaoResult := NIL 
	::ccargo             := NIL 
	::cimportacaoCargoResult := NIL 
	::chierarquia1       := NIL 
	::cimportacaoHierarquia1Result := NIL 
	::chierarquia2       := NIL 
	::cimportacaoHierarquia2Result := NIL 
	::chierarquia3       := NIL 
	::cimportacaoHierarquia3Result := NIL 
	::cgetCursosResult   := NIL 
	::nid_log            := NIL 
	::cdt_inicio         := NIL 
	::cdt_fim            := NIL 
	::cgetLogsResult     := NIL 
	::ccpf               := NIL 
	::cimportacaoDesativaAlunoResult := NIL 
	::nid_curso          := NIL 
	::ndias_matriculados := NIL 
	::cmatriculaAlunoIndividualResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWoli
Local oClone := WSWoli():New()
	oClone:_URL          := ::_URL 
	oClone:cAluno        := ::cAluno
	oClone:cparceria     := ::cparceria
	oClone:cimportacaoAlunoResult := ::cimportacaoAlunoResult
	oClone:cdeficiencia  := ::cdeficiencia
	oClone:cimportacaoDeficienciaResult := ::cimportacaoDeficienciaResult
	oClone:csituacao     := ::csituacao
	oClone:cimportacaoSituacaoResult := ::cimportacaoSituacaoResult
	oClone:ccargo        := ::ccargo
	oClone:cimportacaoCargoResult := ::cimportacaoCargoResult
	oClone:chierarquia1  := ::chierarquia1
	oClone:cimportacaoHierarquia1Result := ::cimportacaoHierarquia1Result
	oClone:chierarquia2  := ::chierarquia2
	oClone:cimportacaoHierarquia2Result := ::cimportacaoHierarquia2Result
	oClone:chierarquia3  := ::chierarquia3
	oClone:cimportacaoHierarquia3Result := ::cimportacaoHierarquia3Result
	oClone:cgetCursosResult := ::cgetCursosResult
	oClone:nid_log       := ::nid_log
	oClone:cdt_inicio    := ::cdt_inicio
	oClone:cdt_fim       := ::cdt_fim
	oClone:cgetLogsResult := ::cgetLogsResult
	oClone:ccpf          := ::ccpf
	oClone:cimportacaoDesativaAlunoResult := ::cimportacaoDesativaAlunoResult
	oClone:nid_curso     := ::nid_curso
	oClone:ndias_matriculados := ::ndias_matriculados
	oClone:cmatriculaAlunoIndividualResult := ::cmatriculaAlunoIndividualResult
Return oClone

// WSDL Method importacaoAluno of Service WSWoli

WSMETHOD importacaoAluno WSSEND cAluno,cparceria WSRECEIVE cimportacaoAlunoResult WSCLIENT WSWoli
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<importacaoAluno xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("Aluno", ::cAluno, cAluno , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("parceria", ::cparceria, cparceria , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</importacaoAluno>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IService1/importacaoAluno",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://integracoes.woli.com.br/Service1.svc")
	//"http://teste.woli.com.br/integracaoDados/Service1.svc")

::Init()
::cimportacaoAlunoResult :=  WSAdvValue( oXmlRet,"_IMPORTACAOALUNORESPONSE:_IMPORTACAOALUNORESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method importacaoDeficiencia of Service WSWoli

WSMETHOD importacaoDeficiencia WSSEND cdeficiencia,cparceria WSRECEIVE cimportacaoDeficienciaResult WSCLIENT WSWoli
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<importacaoDeficiencia xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("deficiencia", ::cdeficiencia, cdeficiencia , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("parceria", ::cparceria, cparceria , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</importacaoDeficiencia>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IService1/importacaoDeficiencia",; 
	"DOCUMENT","http://tempuri.org/",,,;
	"http://integracoes.woli.com.br/Service1.svc") 
	//"http://teste.woli.com.br/integracaoDados/Service1.svc")

::Init()
::cimportacaoDeficienciaResult :=  WSAdvValue( oXmlRet,"_IMPORTACAODEFICIENCIARESPONSE:_IMPORTACAODEFICIENCIARESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method importacaoSituacao of Service WSWoli

WSMETHOD importacaoSituacao WSSEND csituacao,cparceria WSRECEIVE cimportacaoSituacaoResult WSCLIENT WSWoli
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<importacaoSituacao xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("situacao", ::csituacao, csituacao , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("parceria", ::cparceria, cparceria , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</importacaoSituacao>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IService1/importacaoSituacao",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://integracoes.woli.com.br/Service1.svc")	
	//"http://teste.woli.com.br/integracaoDados/Service1.svc")

::Init()
::cimportacaoSituacaoResult :=  WSAdvValue( oXmlRet,"_IMPORTACAOSITUACAORESPONSE:_IMPORTACAOSITUACAORESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method importacaoCargo of Service WSWoli

WSMETHOD importacaoCargo WSSEND ccargo,cparceria WSRECEIVE cimportacaoCargoResult WSCLIENT WSWoli
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<importacaoCargo xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("cargo", ::ccargo, ccargo , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("parceria", ::cparceria, cparceria , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</importacaoCargo>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IService1/importacaoCargo",; 
	"DOCUMENT","http://tempuri.org/",,,;
	"http://integracoes.woli.com.br/Service1.svc")	 
	//"http://teste.woli.com.br/integracaoDados/Service1.svc")

::Init()
::cimportacaoCargoResult :=  WSAdvValue( oXmlRet,"_IMPORTACAOCARGORESPONSE:_IMPORTACAOCARGORESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method importacaoHierarquia1 of Service WSWoli

WSMETHOD importacaoHierarquia1 WSSEND chierarquia1,cparceria WSRECEIVE cimportacaoHierarquia1Result WSCLIENT WSWoli
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<importacaoHierarquia1 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("hierarquia1", ::chierarquia1, chierarquia1 , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("parceria", ::cparceria, cparceria , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</importacaoHierarquia1>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IService1/importacaoHierarquia1",; 
	"DOCUMENT","http://tempuri.org/",,,;
	"http://integracoes.woli.com.br/Service1.svc")	 
	//"http://teste.woli.com.br/integracaoDados/Service1.svc")

::Init()
::cimportacaoHierarquia1Result :=  WSAdvValue( oXmlRet,"_IMPORTACAOHIERARQUIA1RESPONSE:_IMPORTACAOHIERARQUIA1RESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method importacaoHierarquia2 of Service WSWoli

WSMETHOD importacaoHierarquia2 WSSEND chierarquia2,cparceria WSRECEIVE cimportacaoHierarquia2Result WSCLIENT WSWoli
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<importacaoHierarquia2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("hierarquia2", ::chierarquia2, chierarquia2 , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("parceria", ::cparceria, cparceria , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</importacaoHierarquia2>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IService1/importacaoHierarquia2",; 
	"DOCUMENT","http://tempuri.org/",,,;
	"http://integracoes.woli.com.br/Service1.svc")	 
	//"http://teste.woli.com.br/integracaoDados/Service1.svc")

::Init()
::cimportacaoHierarquia2Result :=  WSAdvValue( oXmlRet,"_IMPORTACAOHIERARQUIA2RESPONSE:_IMPORTACAOHIERARQUIA2RESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method importacaoHierarquia3 of Service WSWoli

WSMETHOD importacaoHierarquia3 WSSEND chierarquia3,cparceria WSRECEIVE cimportacaoHierarquia3Result WSCLIENT WSWoli
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<importacaoHierarquia3 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("hierarquia3", ::chierarquia3, chierarquia3 , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("parceria", ::cparceria, cparceria , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</importacaoHierarquia3>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IService1/importacaoHierarquia3",; 
	"DOCUMENT","http://tempuri.org/",,,;
	"http://integracoes.woli.com.br/Service1.svc")	 
//	"http://teste.woli.com.br/integracaoDados/Service1.svc")

::Init()
::cimportacaoHierarquia3Result :=  WSAdvValue( oXmlRet,"_IMPORTACAOHIERARQUIA3RESPONSE:_IMPORTACAOHIERARQUIA3RESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method getCursos of Service WSWoli

WSMETHOD getCursos WSSEND cparceria WSRECEIVE cgetCursosResult WSCLIENT WSWoli
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<getCursos xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("parceria", ::cparceria, cparceria , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</getCursos>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IService1/getCursos",; 
	"DOCUMENT","http://tempuri.org/",,,;
	"http://integracoes.woli.com.br/Service1.svc")	 
//	"http://teste.woli.com.br/integracaoDados/Service1.svc")

::Init()
::cgetCursosResult   :=  WSAdvValue( oXmlRet,"_GETCURSOSRESPONSE:_GETCURSOSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method getLogs of Service WSWoli

WSMETHOD getLogs WSSEND cparceria,nid_log,cdt_inicio,cdt_fim WSRECEIVE cgetLogsResult WSCLIENT WSWoli
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<getLogs xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("parceria", ::cparceria, cparceria , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("id_log", ::nid_log, nid_log , "int", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("dt_inicio", ::cdt_inicio, cdt_inicio , "dateTime", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("dt_fim", ::cdt_fim, cdt_fim , "dateTime", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</getLogs>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IService1/getLogs",; 
	"DOCUMENT","http://tempuri.org/",,,;
	"http://integracoes.woli.com.br/Service1.svc")	 
	//"http://teste.woli.com.br/integracaoDados/Service1.svc")

::Init()
::cgetLogsResult     :=  WSAdvValue( oXmlRet,"_GETLOGSRESPONSE:_GETLOGSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method importacaoDesativaAluno of Service WSWoli

WSMETHOD importacaoDesativaAluno WSSEND ccpf,cparceria WSRECEIVE cimportacaoDesativaAlunoResult WSCLIENT WSWoli
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<importacaoDesativaAluno xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("cpf", ::ccpf, ccpf , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("parceria", ::cparceria, cparceria , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</importacaoDesativaAluno>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IService1/importacaoDesativaAluno",; 
	"DOCUMENT","http://tempuri.org/",,,;
	"http://integracoes.woli.com.br/Service1.svc")	 
	//"http://teste.woli.com.br/integracaoDados/Service1.svc")

::Init()
::cimportacaoDesativaAlunoResult :=  WSAdvValue( oXmlRet,"_IMPORTACAODESATIVAALUNORESPONSE:_IMPORTACAODESATIVAALUNORESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method matriculaAlunoIndividual of Service WSWoli

WSMETHOD matriculaAlunoIndividual WSSEND cparceria,ccpf,nid_curso,ndias_matriculados WSRECEIVE cmatriculaAlunoIndividualResult WSCLIENT WSWoli
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<matriculaAlunoIndividual xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("parceria", ::cparceria, cparceria , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("cpf", ::ccpf, ccpf , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("id_curso", ::nid_curso, nid_curso , "int", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("dias_matriculados", ::ndias_matriculados, ndias_matriculados , "int", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</matriculaAlunoIndividual>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IService1/matriculaAlunoIndividual",; 
	"DOCUMENT","http://tempuri.org/",,,;
	"http://integracoes.woli.com.br/Service1.svc")	 
//	"http://teste.woli.com.br/integracaoDados/Service1.svc")

::Init()
::cmatriculaAlunoIndividualResult :=  WSAdvValue( oXmlRet,"_MATRICULAALUNOINDIVIDUALRESPONSE:_MATRICULAALUNOINDIVIDUALRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.



