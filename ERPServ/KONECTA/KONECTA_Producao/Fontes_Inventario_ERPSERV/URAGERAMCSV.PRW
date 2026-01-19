#INCLUDE "protheus.ch"   
#INCLUDE "RWMAKE.CH"
#Include "TOPCONN.CH"
#Define CRLF Chr(13) + Chr(10) 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PONR888    ³ Autor ³ Equipe Microsiga    ³ Data ³ 99.99.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao de dados para Assist Medica              ->Uranet  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function URAGERAM2( )

Local nOpca := 0
Local aRegs	:={}
Local cPerg := Substr("URAGERAM"+Space(10),1,10)
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia

	cCadastro := OemToAnsi("Geracao de Arquivos - Assistencia Medica/Odonto") 
	
	Aadd(aRegs,{cPerg,"01","MES/ANO De    ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","   ",""})
	Aadd(aRegs,{cPerg,"02","MES/ANO Ate   ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","   ",""})
	aAdd(aRegs,{cPerg,"03","Filial De     ?","","","mv_ch3","C",02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
	aAdd(aRegs,{cPerg,"04","Filial Ate    ?","","","mv_ch4","C",02,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
	aAdd(aRegs,{cPerg,"05","Matricula De  ?","","","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
	aAdd(aRegs,{cPerg,"06","Matricula Ate ?","","","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
	Aadd(aRegs,{cPerg,"07","Assistencia   ?","","","mv_ch7","N",01,0,0,"C","","mv_par07","1-Medica","","","","","2-Odonto","","","","","","","","","","","","","","","","","","","",""})	
	Aadd(aRegs,{cPerg,"08","Tipo          ?","","","mv_ch8","N",01,0,0,"C","","mv_par08","1-Inc Tit","","","","","2-Inc Dep","","","","","3-Exclusao","","","","","","","","","","","","","","",""})	
	Aadd(aRegs,{cPerg,"09","Fornecedor    ?","","","mv_ch9","N",01,0,0,"C","","mv_par09","1-Bradesco","","","","","2-GNDI","","","","","","","","","","","","","","","","","","","",""})	
	aAdd(aRegs,{cPerg,"10","Caminho       ?","","","mv_ch10","C",50,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","   ",""})
		                                                                                                           
	ValidPerg(aRegs,cPerg)   
	
	Pergunte(cPerg,.F.)   
	   
	AADD(aSays,OemToAnsi("Geracao de Arquivos - Assistencia Medica/Odonto") ) 
	
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
	
		
	FormBatch( cCadastro, aSays, aButtons )
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	If nOpca == 1
		Processa({|lEnd| GeraArq2(),"Geracao"})
	Endif	

Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraArq2    ³ Autor ³ Equipe Microsiga    ³ Data ³ 99.99.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao de Arquivos                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GeraArq2()

Local cQry_			:= ""
Local dDataDe       := AllTrim(MV_PAR01)
Local dDataAte      := AllTrim(MV_PAR02)
Local cFilDe        := MV_PAR03 
Local cFilAte       := MV_PAR04 
Local cMatDe        := MV_PAR05
Local cMatAte  	    := MV_PAR06
Local cMov			:= MV_PAR07  // Medica ou Odonto
Local cMov1			:= MV_PAR08  // Inclusao ou Exclusao
Local cMov2			:= MV_PAR09  // BRADESCO ou GNDI
Local nRet  
Local lArq               
Local cTxt_			:= ""
Private cPathArq   := MV_PAR10  

If dDataAte < dDataDe
	MsgAlert("Parametros preenchidos incorretamente !")
	Return   

ElseIf cFilAte < cFilDe
	MsgAlert("Parametros preenchidos incorretamente !")
	Return   

ElseIf cMatAte < cMatDe
	MsgAlert("Parametros preenchidos incorretamente !")
	Return   

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o Arquivo TXT  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
nHandle	:= FCREATE(cPathArq)
	
IF Ferror() # 0 .AND. nHandle = -1
	cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
	Aviso( "Atencao", cMsg, { "OK" } ) 
    Return
EndIF
  
If cMov == 2 .And.  cMov1 == 1 // Odonto Inclui Tit
	 
	cQry_:= "SELECT A.RA_FILIAL, A.RA_MAT, A.RA_XMATESP, A.RA_NOMECMP, A.RA_CIC, A.RA_PIS, A.RA_ENDEREC, A.RA_COMPLEM, A.RA_BAIRRO, A.RA_MUNICIP, A.RA_ESTADO, "
	cQry_+=	"A.RA_CEP,A.RA_XMAE, A.RA_SEXO, A.RA_ESTCIVI, A.RA_NASC, A.RA_ADMISSA, A.RA_VCTEXP2,A.RA_CODFUNC,A.RA_CC, A.RA_CPLFUN "
	cQry_+= "FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("RHK") + " B "
	cQry_+= "WHERE A.RA_FILIAL >= '" +cFilDe+ "' AND A.RA_FILIAL <= '"+cFilATE+"' "
	cQry_+= "AND A.RA_MAT >= '" +cMatDe+ "' AND A.RA_MAT <= '"+cMatATE+"' "
	cQry_+= "AND B.RHK_PERINI >= '" + dDataDe+ "' AND B.RHK_PERINI <= '" +dDataATE + "' "
	cQry_+= "AND B.RHK_PERFIM = ' ' "
	cQry_+= "AND A.RA_FILIAL = B.RHK_FILIAL "
	cQry_+= "AND A.RA_MAT = B.RHK_MAT "
	cQry_+= "AND B.RHK_TPFORN = '2' "	// Odonto
	cQry_+= "AND A.D_E_L_E_T_ <> '*' "
	cQry_+= "AND B.D_E_L_E_T_ <> '*' "
	
	cCont := "FILIAL" + ";"
	cCont += "MATRICULA" + ";"
	cCont += "MAT ESPECIAL" + ";"
	cCont += "NOME" + ";"
	cCont += "CPF" + ";"
	cCont += "PIS" + ";"
	cCont += "ENDERECO" + ";"
	cCont += "COMPLEMENTO" + ";"
	cCont += "BAIRRO" + ";"
	cCont += "MUNICIPIO" + ";"
	cCont += "ESTADO" + ";"
	cCont += "CEP" + ";"
	cCont += "NOME MAE" + ";"
	cCont += "SEXO" + ";"
	cCont += "EST CIVIL" + ";"
	cCont += "DTA NASC" + ";"
	cCont += "DTA ADM" + ";"
	cCont += "DTA VCTO EXP" + ";"
	cCont += "FUNCAO" + ";"
	cCont += "CC" + ";"
	fWrite(nHandle,cCont+CRLF)   

ElseIf cMov == 2 .And.  cMov1 == 2 // Odonto Inclui Dep
	 
	cQry_:= "SELECT A.RA_FILIAL, A.RA_MAT, A.RA_XMATESP, A.RA_NOMECMP, A.RA_CIC, A.RA_PIS, A.RA_ENDEREC, A.RA_COMPLEM, A.RA_BAIRRO, A.RA_MUNICIP, A.RA_ESTADO, "
	cQry_+=	"A.RA_CEP,A.RA_XMAE, A.RA_SEXO, A.RA_ESTCIVI, A.RA_NASC, A.RA_ADMISSA, A.RA_VCTEXP2,A.RA_CODFUNC,A.RA_CC,B.RHL_PLANO, B.RHL_CODIGO "
	cQry_+= "FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("RHL") + " B "
	cQry_+= "WHERE A.RA_FILIAL >= '" +cFilDe+ "' AND A.RA_FILIAL <= '"+cFilATE+"' "
	cQry_+= "AND A.RA_MAT >= '" +cMatDe+ "' AND A.RA_MAT <= '"+cMatATE+"' "
	cQry_+= "AND B.RHL_PERINI >= '" + dDataDe+ "' AND B.RHL_PERINI <= '" +dDataATE + "' "
	cQry_+= "AND B.RHL_PERFIM = ' ' "
	cQry_+= "AND A.RA_FILIAL = B.RHL_FILIAL "
	cQry_+= "AND A.RA_MAT = B.RHL_MAT "
	cQry_+= "AND B.RHL_TPFORN = '2' "	// Odonto
	cQry_+= "AND A.D_E_L_E_T_ <> '*' "
	cQry_+= "AND B.D_E_L_E_T_ <> '*' "
	
	cCont := "FILIAL" + ";"
	cCont += "MATRICULA" + ";"
	cCont += "MAT ESPECIAL" + ";"
	cCont += "NOME" + ";"     
	cCont += "DTA NASC" + ";"
	cCont += "SEXO" + ";"
	cCont += "PARENTESCO" + ";"		
	cCont += "CPF" + ";"       
	cCont += "COD ASSIST" + ";"       	
	cCont += "NOME MAE" + ";"
	cCont += "DNV" + ";"       	
	
	fWrite(nHandle,cCont+CRLF)  

ElseIf cMov == 2 .And.  cMov1 == 3 // Odonto Exclusao
	 
	cQry_:= "SELECT A.RA_FILIAL, A.RA_MAT, A.RA_XMATESP, A.RA_NOMECMP, A.RA_CIC, A.RA_PIS, A.RA_ENDEREC, A.RA_COMPLEM, A.RA_BAIRRO, A.RA_MUNICIP, A.RA_ESTADO, "
	cQry_+=	"A.RA_CEP,A.RA_XMAE, A.RA_SEXO, A.RA_ESTCIVI, A.RA_NASC, A.RA_ADMISSA, A.RA_VCTEXP2,A.RA_CODFUNC,A.RA_CC, A.RA_DEMISSA, A.RA_SITFOLH, A.RA_XCERODO, A.RA_AFASFGT "    //Incluido RA_XCERODO e A.RA_AFASFGT por William
	cQry_+= "FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("RHK") + " B "
	cQry_+= "WHERE A.RA_FILIAL >= '" +cFilDe+ "' AND A.RA_FILIAL <= '"+cFilATE+"' "
	cQry_+= "AND A.RA_MAT >= '" +cMatDe+ "' AND A.RA_MAT <= '"+cMatATE+"' "
	cQry_+= "AND B.RHK_PERFIM >= '" + dDataDe+ "' AND B.RHK_PERFIM <= '" +dDataATE + "' "
	cQry_+= "AND A.RA_FILIAL = B.RHK_FILIAL "
	cQry_+= "AND A.RA_MAT = B.RHK_MAT "
	cQry_+= "AND A.RA_AFASFGT <> '5' "	// Incluido A.RA_AFASFGT por William
	cQry_+= "AND B.RHK_TPFORN = '2' "	// Odonto
	cQry_+= "AND A.D_E_L_E_T_ <> '*' "
	cQry_+= "AND B.D_E_L_E_T_ <> '*' "
	
	cCont := "FILIAL" + ";"
	cCont += "MATRICULA" + ";"
	cCont += "MAT ESPECIAL" + ";"
	cCont += "CERTIFICADO" + ";"
	cCont += "NOME" + ";"     
	cCont += "CPF" + ";"     
	cCont += "PIS" + ";"     
	cCont += "ADMISSAO" + ";" 
	cCont += "DEMISSAO" + ";" 	
	cCont += "VCTO EXP" + ";" 	
	cCont += "SIT FOLHA" + ";" 	     	
	
	fWrite(nHandle,cCont+CRLF) 		

ElseIf cMov == 1 .And.  cMov1 == 1 .And.  cMov2 == 1 // As Medica Inclui Tit BRADESCO

	cQry_:= "SELECT A.RA_FILIAL, A.RA_MAT, A.RA_XMATESP, A.RA_NOMECMP, A.RA_CIC, A.RA_PIS, A.RA_ENDEREC, A.RA_COMPLEM, A.RA_BAIRRO, A.RA_MUNICIP, A.RA_ESTADO, "
	cQry_+=	"A.RA_CEP,A.RA_XMAE, A.RA_SEXO, A.RA_ESTCIVI, A.RA_NASC, A.RA_ADMISSA, A.RA_VCTEXP2,A.RA_CODFUNC,A.RA_CC, A.RA_CPLFUN, B.RHK_MAT, B.RHK_TPFORN, B.RHK_PLANO, B.RHK_CODFOR, B.RHK_PERINI, B.RHK_PERFIM"
	cQry_+= "FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("RHK") + " B "
	cQry_+= "WHERE A.RA_FILIAL >= '" +cFilDe+ "' AND A.RA_FILIAL <= '"+cFilATE+"' "
	cQry_+= "AND A.RA_MAT >= '" +cMatDe+ "' AND A.RA_MAT <= '"+cMatATE+"' "
	cQry_+= "AND B.RHK_PERINI >= '" + dDataDe+ "' AND B.RHK_PERINI <= '" +dDataATE + "' "
	cQry_+= "AND B.RHK_PERFIM = ' ' "
	cQry_+= "AND B.RHK_CODFOR = '001 ' "
	cQry_+= "AND A.RA_FILIAL = B.RHK_FILIAL "
	cQry_+= "AND A.RA_MAT = B.RHK_MAT "
	cQry_+= "AND B.RHK_TPFORN = '1' "	// Medica
	cQry_+= "AND A.D_E_L_E_T_ <> '*' "
	cQry_+= "AND B.D_E_L_E_T_ <> '*' "
	
	cCont := "FILIAL" + ";"
	cCont += "MATRICULA" + ";"
	cCont += "MAT ESPECIAL" + ";"
	cCont += "NOME" + ";"
	cCont += "CPF" + ";"
	cCont += "PIS" + ";"
	cCont += "ENDERECO" + ";"
	cCont += "COMPLEMENTO" + ";"
	cCont += "BAIRRO" + ";"
	cCont += "MUNICIPIO" + ";"
	cCont += "ESTADO" + ";"
	cCont += "CEP" + ";"
	cCont += "NOME MAE" + ";"
	cCont += "SEXO" + ";"
	cCont += "EST CIVIL" + ";"
	cCont += "DTA NASC" + ";"
	cCont += "DTA ADM" + ";"
	cCont += "DTA VCTO EXP" + ";"
	cCont += "FUNCAO" + ";"
	cCont += "COD ASSIST" + ";"
	cCont += "CC" + ";"
	fWrite(nHandle,cCont+CRLF) 
	
ElseIf cMov == 1 .And.  cMov1 == 1 .And.  cMov2 == 2 // As Medica Inclui Tit GNDI

	cQry_:= "SELECT A.RA_FILIAL, A.RA_MAT, A.RA_NOMECMP, A.RA_CIC, A.RA_RG, A.RA_PIS, A.RA_ENDEREC, A.RA_NUMENDE, A.RA_COMPLEM, A.RA_BAIRRO, A.RA_MUNICIP, A.RA_ESTADO, "
	cQry_+=	"A.RA_CEP,A.RA_XMAE, A.RA_SEXO, A.RA_ESTCIVI, SUBSTR(A.RA_NASC,7,2)||SUBSTR(A.RA_NASC,5,2)||SUBSTR(A.RA_NASC,1,4) AS RA_NASC, SUBSTR(A.RA_ADMISSA,7,2)||SUBSTR(A.RA_ADMISSA,5,2)||SUBSTR(A.RA_ADMISSA,1,4) AS RA_ADMISSA, B.RHK_MAT, B.RHK_TPFORN, B.RHK_PLANO, B.RHK_CODFOR, B.RHK_PERINI, B.RHK_PERFIM "
	cQry_+= "FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("RHK") + " B "
	cQry_+= "WHERE A.RA_FILIAL >= '" +cFilDe+ "' AND A.RA_FILIAL <= '"+cFilATE+"' "
	cQry_+= "AND A.RA_MAT >= '" +cMatDe+ "' AND A.RA_MAT <= '"+cMatATE+"' "
	cQry_+= "AND B.RHK_PERINI >= '" + dDataDe+ "' AND B.RHK_PERINI <= '" +dDataATE + "' "
	cQry_+= "AND B.RHK_PERFIM = ' ' "
	cQry_+= "AND B.RHK_CODFOR = '002' "
	cQry_+= "AND A.RA_FILIAL = B.RHK_FILIAL "
	cQry_+= "AND A.RA_MAT = B.RHK_MAT "
	cQry_+= "AND B.RHK_TPFORN = '1' "	// Medica
	cQry_+= "AND A.D_E_L_E_T_ <> '*' "
	cQry_+= "AND B.D_E_L_E_T_ <> '*' "
	
    cCont := "IDENTIF. REGISTRO FUNC." + ";"
	cCont += "NOME COMPLETO" + ";
	cCont += "ENDERECO" + ";"
	cCont += "NUM.ENDERECO" + ";"
	cCont += "COMPLEMENTO" + ";"
	cCont += "BAIRRO" + ";"
	cCont += "MUNICIPIO" + ";"
	cCont += "ESTADO" + ";"
	cCont += "CEP" + ";"
	cCont += "DTA NASC" + ";"
	cCont += "SEXO" + ";"
	cCont += "EST CIVIL" + ";"
	cCont += "RG" + ";"       
	cCont += "PIS" + ";"	
	cCont += "CÓDIGO DO PLANO" + ";"
	cCont += "TIPO DO PLANO" + ";"
	cCont += "CLASSIF. DO PLANO" + ";"
	cCont += "CÓD. CARENCIA DO PLANO" + ";"
	cCont += "DTA ADM" + ";"
	cCont += "DTA INICIO CONVENIO" + ";"
	cCont += "MATRICULA" + ";"	
	cCont += "LOCALIZACAO DO FUNC." + ";"
	cCont += "COD. DA EMP. INTERMEDICA" + ";"
	cCont += "COD. DE MOVIMENTACAO" + ";"	
	cCont += "CPF" + ";"
	cCont += "COD. IDENTIF. BENEFICIARIO" + ";"	
	cCont += "NOME MAE" + ";"
	cCont += "VERSAO DO LAYOUT" + ";"	

	fWrite(nHandle,cCont+CRLF)	

ElseIf cMov == 1 .And.  cMov1 == 2 .And. cMov2 == 1	// As Medica Inclui Dep Bradesco

	cQry_:= "SELECT A.RA_FILIAL, A.RA_MAT, A.RA_XMATESP, A.RA_NOMECMP, A.RA_CIC, A.RA_PIS, A.RA_ENDEREC, A.RA_COMPLEM, A.RA_BAIRRO, A.RA_MUNICIP, A.RA_ESTADO, "
	cQry_+=	"A.RA_CEP,A.RA_XMAE, A.RA_SEXO, A.RA_ESTCIVI, A.RA_NASC, A.RA_ADMISSA, A.RA_VCTEXP2,A.RA_CODFUNC,A.RA_CC, B.RHL_TPFORN, B.RHL_PLANO, B.RHL_CODFOR, B.RHL_CODIGO, B.RHL_PERINI, B.RHL_PERFIM "
	cQry_+= "FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("RHL") + " B "
	cQry_+= "WHERE A.RA_FILIAL >= '" +cFilDe+ "' AND A.RA_FILIAL <= '"+cFilATE+"' "
	cQry_+= "AND A.RA_MAT >= '" +cMatDe+ "' AND A.RA_MAT <= '"+cMatATE+"' "
	cQry_+= "AND B.RHL_PERINI >= '" + dDataDe+ "' AND B.RHL_PERINI <= '" +dDataATE + "' "
	cQry_+= "AND B.RHL_PERFIM = ' ' "
	cQry_+= "AND A.RA_FILIAL = B.RHL_FILIAL "
	cQry_+= "AND A.RA_MAT = B.RHL_MAT "
	cQry_+= "AND B.RHL_TPFORN = '1' "	// Medica
	cQry_+= "AND B.RHL_CODFOR = '001' "
	cQry_+= "AND A.D_E_L_E_T_ <> '*' "
	cQry_+= "AND B.D_E_L_E_T_ <> '*' "
	
	cCont := "FILIAL" + ";"
	cCont += "MATRICULA" + ";"
	cCont += "MAT ESPECIAL" + ";"
	cCont += "NOME" + ";"     
	cCont += "DTA NASC" + ";"
	cCont += "SEXO" + ";"
	cCont += "PARENTESCO" + ";"		
	cCont += "CPF" + ";"       
	cCont += "COD ASSIST" + ";"       	
	cCont += "NOME MAE" + ";"
	cCont += "DNV" + ";" 
	fWrite(nHandle,cCont+CRLF) 	
	
ElseIf cMov == 1 .And.  cMov1 == 2 .And. cMov2 == 2	// As Medica Inclui Dep GNDI

	cQry_:= "SELECT A.RA_FILIAL, A.RA_MAT, A.RA_NOMECMP, A.RA_CIC, A.RA_PIS, A.RA_ENDEREC, A.RA_COMPLEM, A.RA_BAIRRO, A.RA_MUNICIP, A.RA_ESTADO, A.RA_CEP, A.RA_XMAE,"
	cQry_+=	"A.RA_SEXO, A.RA_ESTCIVI, A.RA_NASC, A.RA_ADMISSA, A.RA_VCTEXP2,A.RA_CODFUNC,A.RA_CC,B.RHL_PLANO, B.RHL_CODIGO, B.RHL_TPFORN, B.RHL_CODFOR, B.RHL_PERINI, B.RHL_PERFIM "
	cQry_+= "FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("RHL") + " B "
	cQry_+= "WHERE A.RA_FILIAL >= '" +cFilDe+ "' AND A.RA_FILIAL <= '"+cFilATE+"' "
	cQry_+= "AND A.RA_MAT >= '" +cMatDe+ "' AND A.RA_MAT <= '"+cMatATE+"' "
	cQry_+= "AND B.RHL_PERINI >= '" + dDataDe+ "' AND B.RHL_PERINI <= '" +dDataATE + "' "
	cQry_+= "AND B.RHL_PERFIM = ' ' "
	cQry_+= "AND A.RA_FILIAL = B.RHL_FILIAL "
	cQry_+= "AND A.RA_MAT = B.RHL_MAT "
	cQry_+= "AND B.RHL_TPFORN = '1' "	// Medica
	cQry_+= "AND B.RHL_CODFOR = '002' "
	cQry_+= "AND A.D_E_L_E_T_ <> '*' "
	cQry_+= "AND B.D_E_L_E_T_ <> '*' "

    cCont := "IDENTIF. REGISTRO DEP." + ";"
	cCont += "NUM. SEQUENCIAL DEP." + ";"
	cCont += "NOME DO DEPENDENTE" + ";
	cCont += "PARENTESCO" + ";"	
	cCont += "DTA NASC" + ";"
	cCont += "SEXO" + ";"
	cCont += "EST CIVIL" + ";"
	cCont += "DTA INICIO CONVENIO" + ";"
	cCont += "COD. DA EMP. INTERMEDICA" + ";"
	cCont += "COD. DE MOVIMENTACAO" + ";"	
	cCont += "CÓDIGO DO PLANO DEP." + ";" 
	cCont += "TIPO DO PLANO" + ";"
	cCont += "CLASSIF. DO PLANO" + ";"
	cCont += "DTA INICIO NO PLANO" + ";"
	cCont += "CÓD. CARENCIA DO PLANO" + ";"
	cCont += "COD. IDENTIF. BENEFICIARIO DEP." + ";"	
	cCont += "COD. IDENTIF. BENEFICIARIO TIT." + ";"	
	cCont += "NOME MAE DO DEP." + ";"
	cCont += "CPF DO DEP." + ";"
	cCont += "VERSAO DO LAYOUT" + ";"
	fWrite(nHandle,cCont+CRLF) 		

ElseIf cMov == 1 .And.  cMov1 == 3 .And. cMov2 == 1	// Medica Exclusao Bradesco
	 
	cQry_:= "SELECT A.RA_FILIAL, A.RA_MAT, A.RA_XMATESP, A.RA_NOMECMP, A.RA_CIC, A.RA_PIS, A.RA_ENDEREC, A.RA_COMPLEM, A.RA_BAIRRO, A.RA_MUNICIP, A.RA_ESTADO, "
	cQry_+=	"A.RA_CEP,A.RA_XMAE, A.RA_SEXO, A.RA_ESTCIVI, A.RA_NASC, A.RA_ADMISSA, A.RA_VCTEXP2,A.RA_CODFUNC,A.RA_CC, A.RA_DEMISSA, A.RA_SITFOLH, A.RA_XCERSAU, A.RA_AFASFGT "    //Incluido RA_XCERODO e A.RA_AFASFGT por William
	cQry_+= "FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("RHK") + " B "
	cQry_+= "WHERE A.RA_FILIAL >= '" +cFilDe+ "' AND A.RA_FILIAL <= '"+cFilATE+"' "
	cQry_+= "AND A.RA_MAT >= '" +cMatDe+ "' AND A.RA_MAT <= '"+cMatATE+"' "
	cQry_+= "AND B.RHK_PERFIM >= '" + dDataDe+ "' AND B.RHK_PERFIM <= '" +dDataATE + "' "
	cQry_+= "AND A.RA_FILIAL = B.RHK_FILIAL "
	cQry_+= "AND A.RA_MAT = B.RHK_MAT "
	cQry_+= "AND A.RA_AFASFGT <> '5' "	// Incluido A.RA_AFASFGT por William
	cQry_+= "AND B.RHK_TPFORN = '1' "	// Medica
	cQry_+= "AND B.RHK_CODFOR = '001' "
	cQry_+= "AND A.D_E_L_E_T_ <> '*' "
	cQry_+= "AND B.D_E_L_E_T_ <> '*' "
	
	cCont := "FILIAL" + ";"
	cCont += "MATRICULA" + ";"
	cCont += "MAT ESPECIAL" + ";"
	cCont += "CERTIFICADO" + ";"
	cCont += "NOME" + ";"     
	cCont += "CPF" + ";"     
	cCont += "PIS" + ";"     
	cCont += "ADMISSAO" + ";" 
	cCont += "DEMISSAO" + ";" 	
	cCont += "VCTO EXP" + ";" 	
	cCont += "SIT FOLHA" + ";"   
	fWrite(nHandle,cCont+CRLF) 	
	
ElseIf cMov == 1 .And.  cMov1 == 3 .And. cMov2 == 2	// Medica Exclusao GNDI
   
	cQry_:= "SELECT A.RA_FILIAL, A.RA_MAT, A.RA_NOMECMP, A.RA_CIC, A.RA_RG, A.RA_PIS, A.RA_ENDEREC, A.RA_NUMENDE, A.RA_COMPLEM, A.RA_BAIRRO, A.RA_MUNICIP, A.RA_ESTADO, "
	cQry_+=	"A.RA_CEP,A.RA_XMAE, A.RA_SEXO, A.RA_ESTCIVI, SUBSTR(A.RA_NASC,7,2)||SUBSTR(A.RA_NASC,5,2)||SUBSTR(A.RA_NASC,1,4) AS RA_NASC, SUBSTR(A.RA_ADMISSA,7,2)||SUBSTR(A.RA_ADMISSA,5,2)||SUBSTR(A.RA_ADMISSA,1,4) AS RA_ADMISSA, SUBSTR(A.RA_DEMISSA,7,2)||SUBSTR(A.RA_DEMISSA,5,2)||SUBSTR(A.RA_DEMISSA,1,4) AS RA_DEMISSA, A.RA_VCTEXP2, A.RA_AFASFGT, B.RHK_PLANO, B.RHK_TPFORN, B.RHK_CODFOR, B.RHK_PERINI, B.RHK_PERFIM "
	cQry_+= "FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("RHK") + " B "
	cQry_+= "WHERE A.RA_FILIAL >= '" +cFilDe+ "' AND A.RA_FILIAL <= '"+cFilATE+"' "
	cQry_+= "AND A.RA_MAT >= '" +cMatDe+ "' AND A.RA_MAT <= '"+cMatATE+"' "
	cQry_+= "AND B.RHK_PERFIM >= '" + dDataDe+ "' AND B.RHK_PERFIM <= '" +dDataATE + "' " 
	cQry_+= "AND A.RA_FILIAL = B.RHK_FILIAL "
	cQry_+= "AND A.RA_MAT = B.RHK_MAT "
	cQry_+= "AND A.RA_AFASFGT <> '5' "	// Incluido A.RA_AFASFGT por William
	cQry_+= "AND B.RHK_TPFORN = '1' "	// Medica
	cQry_+= "AND B.RHK_CODFOR = '002' "
	cQry_+= "AND A.D_E_L_E_T_ <> '*' "
	cQry_+= "AND B.D_E_L_E_T_ <> '*' "
	
 	cCont := "IDENTIF. REGISTRO FUNC." + ";"
	cCont += "NOME COMPLETO" + ";
	cCont += "ENDERECO" + ";"
	cCont += "NUM.ENDERECO" + ";"
	cCont += "COMPLEMENTO" + ";"
	cCont += "BAIRRO" + ";"
	cCont += "MUNICIPIO" + ";"
	cCont += "ESTADO" + ";"
	cCont += "CEP" + ";"
	cCont += "DTA NASC" + ";"
	cCont += "SEXO" + ";"
	cCont += "EST CIVIL" + ";"
	cCont += "RG" + ";"       
	cCont += "PIS" + ";"	
	cCont += "CÓDIGO DO PLANO" + ";"
	cCont += "TIPO DO PLANO" + ";"
	cCont += "CLASSIF. DO PLANO" + ";"
	cCont += "CÓD. CARENCIA DO PLANO" + ";"
	cCont += "DTA ADM" + ";"
	cCont += "DTA INICIO CONVENIO" + ";"
	cCont += "MATRICULA" + ";"	
	cCont += "LOCALIZACAO DO FUNC." + ";"
	cCont += "COD. DA EMP. INTERMEDICA" + ";"
	cCont += "COD. DE MOVIMENTACAO" + ";"	       
	cCont += "DTA DESLIGAMENTO" + ";"	       	
	cCont += "CPF" + ";"
	cCont += "COD. IDENTIF. BENEFICIARIO" + ";"	
	cCont += "NOME MAE" + ";"
	cCont += "VERSAO DO LAYOUT" + ";"	
	fWrite(nHandle,cCont+CRLF) 		    

EndIF

cQry_ := ChangeQuery(cQry_)			
			
If Select("RELVIG03") > 0
	dbSelectArea("RELVIG03")
	dbCloseArea("RELVIG03")
EndIf
	
TcQuery cQry_ new Alias "RELVIG03"

DbSelectArea("RELVIG03")
DbGotop()	
While RELVIG03->(!eof())
    
    
    If cMov == 2 .And.  cMov1 == 1     // Odonto Inclui Tit
     		
		cTxt_ := RELVIG03->RA_FILIAL + ";"
		cTxt_ += RELVIG03->RA_MAT + ";"
		cTxt_ += RELVIG03->RA_XMATESP + ";"
		cTxt_ += RELVIG03->RA_NOMECMP + ";"
		cTxt_ += RELVIG03->RA_CIC + ";"
		cTxt_ += RELVIG03->RA_PIS + ";"
		cTxt_ += RELVIG03->RA_ENDEREC + ";"
		cTxt_ += RELVIG03->RA_COMPLEM + ";"
		cTxt_ += RELVIG03->RA_BAIRRO + ";"
		cTxt_ += RELVIG03->RA_MUNICIP + ";"
		cTxt_ += RELVIG03->RA_ESTADO + ";"
		cTxt_ += RELVIG03->RA_CEP +";"
		cTxt_ += RELVIG03->RA_XMAE +";"
		cTxt_ += If(RELVIG03->RA_SEXO == "F","2","1") +";"
		cTxt_ += If(RELVIG03->RA_ESTCIVI == "S","1","2") +";"
		cTxt_ += TRansform(STOD(RELVIG03->RA_NASC),"@R 99/99/9999") +";"
		cTxt_ += TRansform(STOD(RELVIG03->RA_ADMISSA),"@R 99/99/9999") +";"
		cTxt_ += TRansform(STOD(RELVIG03->RA_VCTEXP2),"@R 99/99/9999") +";" 
		cTxt_ += RELVIG03->RA_CPLFUN +";"   // POSICIONE("SRJ",1,xFilial("SRJ")+ RELVIG03->RA_CODFUNC,"RJ_DESC") +";"
		cTxt_ += RELVIG03->RA_CC +";"    
		
    ElseIf cMov == 2 .And.  cMov1 == 2	// Odonto Inclui Dep
     		
		cTxt_ := RELVIG03->RA_FILIAL + ";"
		cTxt_ += RELVIG03->RA_MAT + ";"
		cTxt_ += RELVIG03->RA_XMATESP + ";"
		cTxt_ += POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_NOMECMP") + ";"    				
		cTxt_ += TRansform(POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_DTNASC"),"@R 99/99/9999") +";"		
		cTxt_ += If (POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_SEXO") == "F","2","1") + ";"
		cTxt_ += If (POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_GRAUPAR")=="F","2","1")+ ";"
		cTxt_ += POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_CIC")	+ ";"             
		cTxt_ += RELVIG03->RHL_PLANO + ";"
		cTxt_ += POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_XMAE") + ";"
		cTxt_ += POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_XDNV")	+ ";"  

    ElseIf cMov == 2 .And.  cMov1 == 3	// Odonto Exclusao
     		
		cTxt_ := RELVIG03->RA_FILIAL + ";"
		cTxt_ += RELVIG03->RA_MAT + ";"
		cTxt_ += RELVIG03->RA_XMATESP + ";"
		cTxt_ += RELVIG03->RA_XCERODO +";"       
		cTxt_ += RELVIG03->RA_NOMECMP + ";"
		cTxt_ += RELVIG03->RA_CIC + ";"
		cTxt_ += RELVIG03->RA_PIS + ";"	 
		cTxt_ += TRansform(STOD(RELVIG03->RA_ADMISSA),"@R 99/99/9999") +";"
		cTxt_ += TRansform(STOD(RELVIG03->RA_DEMISSA),"@R 99/99/9999") +";"
		cTxt_ += TRansform(STOD(RELVIG03->RA_VCTEXP2),"@R 99/99/9999") +";" 	 
		cTxt_ += RELVIG03->RA_SITFOLH + ";"							

	ElseIf cMov == 1 .And.  cMov1 == 1 .And.  cMov2 == 1	// As Medica Inclui Tit BRADESCO
	
		cTxt_ := RELVIG03->RA_FILIAL + ";"
		cTxt_ += RELVIG03->RA_MAT + ";"
		cTxt_ += RELVIG03->RA_XMATESP + ";"
		cTxt_ += RELVIG03->RA_NOMECMP + ";"
		cTxt_ += RELVIG03->RA_CIC + ";"
		cTxt_ += RELVIG03->RA_PIS + ";"
		cTxt_ += RELVIG03->RA_ENDEREC + ";"
		cTxt_ += RELVIG03->RA_COMPLEM + ";"
		cTxt_ += RELVIG03->RA_BAIRRO + ";"
		cTxt_ += RELVIG03->RA_MUNICIP + ";"
		cTxt_ += RELVIG03->RA_ESTADO + ";"
		cTxt_ += RELVIG03->RA_CEP +";"
		cTxt_ += RELVIG03->RA_XMAE +";"
		cTxt_ += If(RELVIG03->RA_SEXO == "F","2","1") +";"
		cTxt_ += If(RELVIG03->RA_ESTCIVI == "S","1","2") +";"
		cTxt_ += TRansform(STOD(RELVIG03->RA_NASC),"@R 99/99/9999") +";"
		cTxt_ += TRansform(STOD(RELVIG03->RA_ADMISSA),"@R 99/99/9999") +";"
		cTxt_ += TRansform(STOD(RELVIG03->RA_VCTEXP2),"@R 99/99/9999") +";" 
		cTxt_ += RELVIG03->RA_CPLFUN +";"   // POSICIONE("SRJ",1,xFilial("SRJ")+ RELVIG03->RA_CODFUNC,"RJ_DESC") +";"
		cTxt_ += RELVIG03->(IF(RHK_PLANO="01","FCE1", IF(RHK_PLANO="02","FCQ2", IF(RHK_PLANO="03","TPPE", IF(RHK_PLANO="91","EPPT", IF(RHK_PLANO="92","QPPT", IF(RHK_PLANO="93","2QNT", IF(RHK_PLANO="94","60PN","")))))))) +";"
		cTxt_ += RELVIG03->RA_CC +";"  
		
	ElseIf cMov == 1 .And.  cMov1 == 1 .And.  cMov2 == 2	// As Medica Inclui Tit GNDI
	
		cTxt_ := "1"	+";"
//		cTxt_ += ""		+";"
		cTxt_ += RELVIG03->RA_NOMECMP +";"
//		cTxt_ += ""		+";"
		cTxt_ += RELVIG03->RA_ENDEREC +";"
		cTxt_ += RELVIG03->RA_NUMENDE +";"
		cTxt_ += SUBSTR(RELVIG03->RA_COMPLEM,1,6) +";"
		cTxt_ += RELVIG03->RA_BAIRRO +";"
		cTxt_ += SUBSTR(RELVIG03->RA_MUNICIP,1,20) +";"
		cTxt_ += RELVIG03->RA_ESTADO +";"
//		cTxt_ += ""	+";"		
		cTxt_ += RELVIG03->RA_CEP +";"
//		cTxt_ += ""		+";"				                                  
		cTxt_ += RELVIG03->RA_NASC +";"
		cTxt_ += If(RELVIG03->RA_SEXO == "F","2","1") +";"
		cTxt_ += RELVIG03->(IF(RA_ESTCIVI="S","1", IF(RA_ESTCIVI="C","2", IF(RA_ESTCIVI="V","3", IF(RA_ESTCIVI="D","4","5"))))) +";"
//		cTxt_ += ""		+";"		
		cTxt_ += SUBSTR(RELVIG03->RA_RG,1,14) +";"
		cTxt_ += RELVIG03->RA_PIS +";"
		cTxt_ += RELVIG03->(IF(RHK_PLANO="11","3027", IF(RHK_PLANO="12","3040",""))) +";"		
		cTxt_ += "0" +";"
		cTxt_ += "00" +";"
		cTxt_ += "000" +";"
		cTxt_ += RELVIG03->RA_ADMISSA +";"
		cTxt_ += "01"+RELVIG03->RHK_PERINI +";"
		cTxt_ += RELVIG03->RA_MAT +";"
		cTxt_ += RELVIG03->RA_FILIAL +";"
		cTxt_ += RELVIG03->(IF(RA_FILIAL="01","97001355", IF(RA_FILIAL="02","97001356", IF(RA_FILIAL="03","97001357", IF(RA_FILIAL="04","97001358","97001359"))))) +";"
		cTxt_ += "04" +";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
		cTxt_ += RELVIG03->RA_CIC +";"
//		cTxt_ += ""		+";"
		cTxt_ += RELVIG03->(IF(RA_FILIAL="01","97001355", IF(RA_FILIAL="02","97001356", IF(RA_FILIAL="03","97001357", IF(RA_FILIAL="04","97001358","97001359"))))) + RA_CIC + "00" +";"
		cTxt_ += RELVIG03->RA_XMAE +";"		
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
		cTxt_ += "V1.7" +";" 
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"		
//		cTxt_ += ""		+";"				
//		cTxt_ += ""		+";"		
	
	ElseIf  cMov == 1 .And.  cMov1 == 2 .And. cMov2 == 1	// As Medica Inclui Dep Bradesco
     		
		cTxt_ := RELVIG03->RA_FILIAL + ";"
		cTxt_ += RELVIG03->RA_MAT + ";"
		cTxt_ += RELVIG03->RA_XMATESP + ";"
		cTxt_ += POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_NOMECMP") + ";"    				
		cTxt_ += TRansform(POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_DTNASC"),"@R 99/99/9999") +";"
		cTxt_ += If (POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_SEXO") == "F","2","1") + ";"
		cTxt_ += If (POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_GRAUPAR")=="F","2","1")+ ";"
		cTxt_ += POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_CIC")	+ ";"             
		cTxt_ += RELVIG03->RHL_PLANO + ";"
		cTxt_ += POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_XMAE") + ";" 
		cTxt_ += POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_XDNV")	+ ";"    
		
	ElseIf  cMov == 1 .And.  cMov1 == 2 .And. cMov2 == 2	// As Medica Inclui Dep GNDI

		cTxt_ := "2" +";"
		cTxt_ += POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_COD") +";"    				
		cTxt_ += POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_NOMECMP") +";"
		cTxt_ += If (POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_GRAUPAR") == "C","01", IF(POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_GRAUPAR") == "F","02", "")) +";"

		dDta___ := DtoS(POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_DTNASC")) 
		dDta___ := Substr(dDta___,7,2) + Substr(dDta___,5,2) + Substr(dDta___,1,4)
		cTxt_ += dDta___ +";"
		
		cTxt_ += If (POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_SEXO") == "F","2","1") +";"
		cTxt_ += If (POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_XESTCIV") == "S","1", (IF(POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_XESTCIV") == "C","2", (IF(POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_XESTCIV") == "V","3", (IF(POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_XESTCIV") == "D","4","5"))))))) +";"
		cTxt_ += "01"+RELVIG03->RHL_PERINI +";"
		cTxt_ += RELVIG03->(IF(RA_FILIAL="01","97001355", IF(RA_FILIAL="02","97001356", IF(RA_FILIAL="03","97001357", IF(RA_FILIAL="04","97001358","97001359"))))) +";"
//		cTxt_ += ""		+";"
		cTxt_ += "07" 	+";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
		cTxt_ += RELVIG03->(IF(RHL_PLANO="11","3027", IF(RHL_PLANO="12","3040","")))+";"
		cTxt_ += "0" 	+";"
		cTxt_ += "00" 	+";"
		cTxt_ += "01"+RELVIG03->RHL_PERINI +";"
		cTxt_ += "000" +";"
		cTxt_ += RELVIG03->(IF(RA_FILIAL="01","97001355", IF(RA_FILIAL="02","97001356", IF(RA_FILIAL="03","97001357", IF(RA_FILIAL="04","97001358","97001359"))))) + RA_CIC + POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_COD") +";"
		cTxt_ += RELVIG03->(IF(RA_FILIAL="01","97001355", IF(RA_FILIAL="02","97001356", IF(RA_FILIAL="03","97001357", IF(RA_FILIAL="04","97001358","97001359"))))) + RA_CIC + "00" +";"
		cTxt_ += POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_XMAE") +";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
		cTxt_ += POSICIONE("SRB",2,RELVIG03->RA_FILIAL+ RELVIG03->RA_MAT + RELVIG03->RHL_CODIGO,"RB_CIC")	+";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
		cTxt_ += "V1.7" +";"
//		cTxt_ += ""		+";"
//		cTxt_ += ""		+";"
	
	 ElseIf cMov == 1 .And.  cMov1 == 3 .And. cMov2 == 1	// Medica Exclusao Bradesco
     		
		cTxt_ := RELVIG03->RA_FILIAL + ";"
		cTxt_ += RELVIG03->RA_MAT + ";"
		cTxt_ += RELVIG03->RA_XMATESP + ";"
		cTxt_ += RELVIG03->RA_XCERSAU +";"       
		cTxt_ += RELVIG03->RA_NOMECMP + ";"
		cTxt_ += RELVIG03->RA_CIC + ";"
		cTxt_ += RELVIG03->RA_PIS + ";"	 
		cTxt_ += TRansform(STOD(RELVIG03->RA_ADMISSA),"@R 99/99/9999") +";"
		cTxt_ += TRansform(STOD(RELVIG03->RA_DEMISSA),"@R 99/99/9999") +";"
		cTxt_ += TRansform(STOD(RELVIG03->RA_VCTEXP2),"@R 99/99/9999") +";" 	 
		cTxt_ += RELVIG03->RA_SITFOLH + ";"
		
	ElseIf cMov == 1 .And.  cMov1 == 3 .And. cMov2 == 2	// Medica Exclusao GNDI
     			
		cTxt_ := "1"	+ ";"
//		cTxt_ += ""		+ ";"
		cTxt_ += RELVIG03->RA_NOMECMP + ";"
//		cTxt_ += ""		+ ";"
		cTxt_ += RELVIG03->RA_ENDEREC + ";"
		cTxt_ += RELVIG03->RA_NUMENDE + ";"
		cTxt_ += SUBSTR(RELVIG03->RA_COMPLEM,1,6) + ";"
		cTxt_ += RELVIG03->RA_BAIRRO + ";"
		cTxt_ += SUBSTR(RELVIG03->RA_MUNICIP,1,20) + ";"
		cTxt_ += RELVIG03->RA_ESTADO + ";"
//		cTxt_ += ""		+ ";"		
		cTxt_ += RELVIG03->RA_CEP + ";"
//		cTxt_ += ""		+ ";"				                                  
		cTxt_ += RELVIG03->RA_NASC + ";"
		cTxt_ += If(RELVIG03->RA_SEXO == "F","2","1") + ";"
		cTxt_ += RELVIG03->(IF(RA_ESTCIVI="S","1", IF(RA_ESTCIVI="C","2", IF(RA_ESTCIVI="V","3", IF(RA_ESTCIVI="D","4","5"))))) + ";"
//		cTxt_ += ""		+ ";"
		cTxt_ += SUBSTR(RELVIG03->RA_RG,1,14) + ";"
		cTxt_ += RELVIG03->RA_PIS + ";"
		cTxt_ += RELVIG03->(IF(RHK_PLANO="11","3027", IF(RHK_PLANO="12","3040",""))) + ";"
		cTxt_ += "0" + ";"
		cTxt_ += "00" + ";"
		cTxt_ += "000" + ";"
		cTxt_ += RELVIG03->RA_ADMISSA + ";"
		cTxt_ += "01"+RELVIG03->RHK_PERINI + ";"
		cTxt_ += RELVIG03->RA_MAT + ";"
		cTxt_ += RELVIG03->RA_FILIAL + ";"
		cTxt_ += RELVIG03->(IF(RA_FILIAL="01","97001355", IF(RA_FILIAL="02","97001356", IF(RA_FILIAL="03","97001357", IF(RA_FILIAL="04","97001358","97001359"))))) + ";"
		cTxt_ += "03" + ";"
		cTxt_ += RELVIG03->RA_DEMISSA + ";"
//		cTxt_ += ""		+ ";"
//		cTxt_ += ""		+ ";"
		cTxt_ += RELVIG03->RA_CIC + ";"
//		cTxt_ += ""		+ ";"
		cTxt_ += RELVIG03->(IF(RA_FILIAL="01","97001355", IF(RA_FILIAL="02","97001356", IF(RA_FILIAL="03","97001357", IF(RA_FILIAL="04","97001358","97001359"))))) + RA_CIC + "00" + ";"
		cTxt_ += RELVIG03->RA_XMAE + ";"
//		cTxt_ += ""		+ ";"
//		cTxt_ += ""		+ ";"
//		cTxt_ += ""		+ ";"
//		cTxt_ += ""		+ ";"
//		cTxt_ += ""		+ ";"
//		cTxt_ += ""		+ ";"
//		cTxt_ += ""		+ ";"
		cTxt_ += "V1.7" + ";"
//		cTxt_ += ""		+ ";"
//		cTxt_ += ""		+ ";"
//		cTxt_ += ""		+ ";"
//		cTxt_ += ""		+ ";"
//		cTxt_ += ""		+ ";"
//		cTxt_ += ""		+ ";"
//		cTxt_ += ""		+ ";"
//		cTxt_ += ""		+ ";"
						
	EndIf
	 
	fWrite(nHandle,cTxt_+CRLF)
    RELVIG03->(dbSkip()) 
    			
 EndDo      
		    
Fclose(nHandle)  // Fechando o arquivo Texto  
MsgAlert("Processamento Concluido !")

If Select("RELVIG03") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("RELVIG03")
    dbCloseArea("RELVIG03")
	EndIf
		
Return()   
