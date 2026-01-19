/*	PERSONALIZAÇÃO NO DICIONÁRIO DE CAMPOS (SX3)	*/

USER FUNCTION	GTCFGX301(_cSubFunc,_cVar01)

DO CASE
	Case	_cSubFunc	==	"F1_DOC_X3_VLDUSER_COMPL_ZEROS_ESQ"
		//	VALIDAÇÃO DE USUÁRIO NO CAMPO F1_DOC
		//	DEVE COMPLETAR COM ZEROS À ESQUERDA, EXCETO QUANDO O CONTEÚDO É LETRA
		//	SOLICITADO POR: LUANA HERGESSEL	| DATA:	30/04/2019
		//	ELABORADO POR:	DARIO JR	| DATA:16/05/2019
		For	nc = 1	To Len( _cVar01 ) 
			_cCaracter	:=	SubStr(_cVar01,nc,1)
			If 	_cCaracter	$	"1234567890"	//	!Upper(alltrim(cNFiscal)) $ "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
				_cVar01	:=	If(Len(rTrim(_cVar01))<9,STUFF(rTrim(_cVar01),1,0,Replicate("0",9-Len(rTrim(_cVar01)))),_cVar01)
				Exit
			EndIf
		Next
	Case	_cSubFunc	==	"F1_SERIE_X3_VLDUSER_COMPL_ZEROS_ESQ"
		//	VALIDAÇÃO DE USUÁRIO NO CAMPO F1_SERIE
		//	DEVE COMPLETAR COM ZEROS À ESQUERDA, EXCETO QUANDO O CONTEÚDO É LETRA
		//	SOLICITADO POR: LUANA HERGESSEL	| DATA:	30/04/2019
		//	ELABORADO POR:	DARIO JR	| DATA:16/05/2019
		For	nc = 1	To Len( _cVar01 )
			_cCaracter	:=	SubStr(_cVar01,nc,1)
			If 	_cCaracter	$	"1234567890"	//	!Upper(alltrim(cNFiscal)) $ "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
				_cVar01	:=	If(Len(rTrim(_cVar01))<3,STUFF(rTrim(_cVar01),1,0,Replicate("0",3-Len(rTrim(_cVar01)))),_cVar01)
				Exit
			EndIf
		Next

END CASE

RETURN(_cVar01)

