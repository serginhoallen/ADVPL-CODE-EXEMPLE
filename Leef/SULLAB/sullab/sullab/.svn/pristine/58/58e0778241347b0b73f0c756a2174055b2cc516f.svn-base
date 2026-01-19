#INCLUDE "Protheus.ch" 

/*/{Protheus.doc} CN120CMP
//TODO Adiciciona campo de "Nome do Cliente" na tela inicial de escolha de contratos.  Atua em conjunto com o PE_CN120QCC. Referencia : http://tdn.totvs.com/pages/releaseview.action?pageId=6089678
@author marcio.borges
@since 22/11/2018
@version 1.0
@return ${return}, ${return_description}

@type function
/*/
User Function CN120CMP()
	Local ExpA1  := PARAMIXB[1]
	Local ExpA2  := PARAMIXB[2]
	
	Local aCampo :={}
	//Local aTamSX3

	aCampo :={}
	aADD(aCampo,"NOMECLI") //Campo da tabela CN9 - X3_CAMPO
	aADD(aCampo,"C") //Tipo do campo  - X3_TIPO -  C/A/N
	aADD(aCampo,"V") //X3_CONTEXT - Real ou virtual
	aADD(aCampo,"@!") //Picture - X3_PICTURE
	aADD(ExpA1,"Nome Cliente")
	aADD(ExpA2,aCampo)	
	
	/*
	aTamSX3 := TamSX3("CN9_CTRSUL")
	aCampo :={} 
	aADD(aCampo,"CN9_CTRSUL") //Campo da tabela CN9 - X3_CAMPO
	aADD(aCampo,aTamSX3[3]) //Tipo do campo  - X3_TIPO -  C/A/N
	aADD(aCampo,"V") //X3_CONTEXT - Real ou virtual
	aADD(aCampo,X3PICTURE("CN9_CTRSUL")) //Picture - X3_PICTURE
	aADD(ExpA1,X3TITULO("CN9_CTRSUL"))
	aADD(ExpA2,aCampo)	
	*/
	

Return {ExpA1,ExpA2}




