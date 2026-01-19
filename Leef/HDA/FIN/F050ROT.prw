#include 'totvs.ch'
#include 'rwmake.ch'
#include 'protheus.ch'

user function F050ROT()             
	Local aRotina := ParamIxb
	//aAdd( aRotina, { "Copia Titulo", "U__F050CPY", 0, 8,, .F. } )
	aAdd( aRotina, { "Copia Titulo", "U__F050CPY", 0, 8, 0, .F. } )//Alteração TRS 20200219
	
Return aRotina                                        


user function _F050CPY()


	Private oDlg 
	Private cTexto := "Deseja incluir este título no contas à pagar?" 
	Private cTitulo := "Atenção!" 
	Private cTitle      := "Data" 
	Private cTexto2 := "Informe data" 
	Private cCodforn := Space(6) 
	Private lRet := .T. 
	Private aArray := {} 
	PRIVATE lMsErroAuto := .F. 
	private dDtIni := DATE()

	If MsgYesNo (cTexto,cTitulo) 

		//dbselectarea("SA2") 
		//dbsetorder(1) 

		DEFINE MSDIALOG oDlg Title cTitle From 000,000 To 080,300 Pixel 

		@ 001,001 To 040,150 of oDlg Pixel 
		@ 010,005 Say cTexto2 SIZE 50,07 of oDlg Pixel 
		//@ 020,050 MSGET _DATA SIZE 55,6 of oDlg Pixel PICTURE "@R 999999" f3"SA2"; 
		@ 020,050 MSGET oDtIni VAR dDtIni SIZE 55,6 of oDlg Pixel PICTURE "@D"

		DEFINE SBUTTON FROM 010,120 TYPE 1 ACTION (nOpca := 1, oDlg:End()) ENABLE OF oDlg 
		DEFINE SBUTTON FROM 020,120 TYPE 2 ACTION (nOpca := 2, oDlg:End()) ENABLE OF oDlg 
		ACTIVATE MSDIALOG oDlg CENTERED 

		//dbclosearea("SA2") 
		//msgalert(cfilant)
		// 
		aArray := { { "E2_FILIAL" , SE2->E2_FILIAL             , NIL },;
		{ "E2_PREFIXO" , SE2->E2_PREFIXO             , NIL },; 
		{ "E2_NUM"      , AllTrim(Soma1(SE2->E2_NUM))            , NIL },;
		{ "E2_TIPO"     , SE2->E2_TIPO        , NIL },; 
		{ "E2_NATUREZ" , SE2->E2_NATUREZ     , NIL },; 
		{ "E2_FORNECE" , SE2->E2_FORNECE          , NIL },; 
		{ "E2_LOJA" , SE2->E2_LOJA     , NIL },;
		{ "E2_EMISSAO" , dDtIni     , NIL },; 
		{ "E2_VENCTO"   , dDtIni      , NIL },; 
		{ "E2_VENCREA" , dDtIni     , NIL },; 
		{ "E2_VALOR"    , SE2->E2_VALOR       , NIL },;
		{ "E2_CCUSTO"    , SE2->E2_CCUSTO , NIL },; //20190313
		{ "E2_CCD"    , SE2->E2_CCD , NIL },; //20190313
		{ "E2_HIST"    , SE2->E2_HIST , NIL },; //20190708
		{ "E2_VLCRUZ"    , SE2->E2_VALOR       , NIL } }
		
		U_ShowArray(aArray) 

		MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aArray,, 3) 


		If lMsErroAuto 
			MostraErro() 
		Else 
			//MostraErro()
			MsgAlert("Título incluído com sucesso!",cTitulo) 
		Endif 


	Endif 


Return (lRet) 
