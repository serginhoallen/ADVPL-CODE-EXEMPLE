#include "rwmake.ch"

User Function ml_recmo()      

Private cPerg := PADR("RECMOD", LEN(SX1->X1_GRUPO)) //"RECMOD"
//Cria as perguntas no SX1
ValidPerg()
if Pergunte(cPerg, .T.)
   Processa ({|| _Calculo()},"Processando ...")
endif
Return     
           

Static Function _calculo()
     
_nhld := fcreate("c:\increcmo.txt")           


if _nhld == 1 
       msgalert ("Erro ao criar o arquivo increcmo")      
endif                         
sd3->(dbsetorder(6))
sd3->(dbseek(XFILIAL('SD3')+dtos(mv_par01),.T.))
while ! sd3->(eof()) .and. sd3->d3_filial = XFilial('SD3') .and. DTOS(sd3->d3_emissao) <= dtos(mv_par02)
	if left(sd3->d3_cod,3) <> 'MOD'
	   sd3->(dbskip())
	   loop
	endif             
	sh6->(dbsetorder(1))
	sh6->(dbseek(XFilial('SH6')+sd3->d3_op))
	while ! sh6->(eof()) .and. sh6->h6_filial = XFilial('SH6') .and. sh6->h6_op = sd3->d3_op
	    if sh6->h6_ident <> sd3->d3_ident
	       sh6->(dbskip())
	       loop
	    endif       
	    sc2->(dbsetorder(1))
	    if  sc2->(dbseek(XFilial('SC2')+sh6->h6_op))
	    else
	        linha:= ('Erro lendo OP ' + sh6->h6_op)
            linha += chr(13) + chr(10)
            fwrite(_nhld,linha,len(linha))  
	        sh6->(dbskip())
	        loop
	    endif
	    if empty(sc2->c2_roteiro)
	       sb1->(dbsetorder(1))
	       if  sb1->(dbseek(XFilial("SB1")+sc2->c2_produto)) 
	           if empty(sb1->b1_operpad)
	              _sroteiro := '01'
	           else
	              _sroteiro := sb1->b1_operpad
	           endif
	       else
	           linha := ('Erro lendo produto ' + sc2->c2_produto)
               linha += chr(13) + chr(10)
	           fwrite(_nhld,linha,len(linha))  
	           sh6->(dbskip())
	           loop
	       endif
	    else
	       _sroteiro := sc2->c2_roteiro
	    endif
        sh1->(dbsetorder(1))
        sh1->(dbseek(XFilial("SH1")+sh6->h6_recurso))
	    sg2->(dbsetorder(1))
	    if sg2->(dbseek(XFilial("SG2")+sh6->h6_produto+_sroteiro+sh6->h6_operac))       
	       if sg2->g2_recurso <>  sh6->h6_recurso
	          linha:= ('O recurso do roteiro é diferente do recurso do apontamento ' + sh6->h6_op + sh6->h6_produto + ' ' +;
	                   _sroteiro + ' ' + sh6->h6_operac + ' ' + sh6->h6_recurso + ' ' + sh1->h1_descri + ' ' +;
	                   str(sd3->d3_quant) + ' ' + str(sh6->h6_qtdprod)) 
              linha += chr(13) + chr(10)
              fwrite(_nhld,linha,len(linha))  
	       else 
	          if sg2->g2_lotepad = 0 
//	             linha := ('O lote padrao esta zero ' + sh6->h6_op + sh6->h6_produto + ' ' + _sroteiro + ' ' + sh6->h6_operac +;
//	                       ' ' + sh6->h6_recurso + ' ' + sh1->h1_descri + ' ' +;
//	                   	   str(sd3->d3_quant) + ' ' + str(sh6->h6_qtdprod)) 
 //                linha += chr(13) + chr(10)
 //                fwrite(_nhld,linha,len(linha))
                 _nlote := 1
             else
                 _nlote := sg2->g2_lotepad  
	          endif                           
	          if sg2->g2_maoobra = 0 
	             _nmaoobra := 1
	          else
	             _nmaoobra := sg2->g2_maoobra
	          endif
		      if  GETMV("MV_TPHR") = 'N'    
        			_ntempad := int(sg2->g2_tempad)
					_ntempad += (sg2->g2_tempad - int(sg2->g2_tempad))/ 60 * 100 
	          else
        	  		_ntempad := sg2->g2_tempad
      		  endif  
             lret := ((sh6->h6_qtdprod + sh6->h6_qtdperd)/ _nlote) * _ntempad * _nmaoobra
             intlret := lret
//             linha := ('Calculo - Grava ' + sh6->h6_op + sh6->h6_produto + ' ' + _sroteiro + ' ' + sh6->h6_operac  +;
//	                       ' ' + sh6->h6_recurso + ' ' + sh1->h1_descri + ' ' +;
//	                   	   str(sd3->d3_quant) + ' ' + str(sh6->h6_qtdprod) + str(intlret) + ' ' + str(_nlote) + ' ' +;
//	                   	   str(_nmaoobra) + ' ' + str(sg2->g2_tempad)) 
//             linha += chr(13) + chr(10)
//             fwrite(_nhld,linha,len(linha))                           
             // Altera o cc do consumo
             sh1->(dbsetorder(1))
             if sh1->(dbseek(XFilial("SH1")+sh6->h6_recurso))
                _scc := sh1->h1_ccusto
             else
                _scc := ''
             endif
             reclock("SD3",.F.)
             if  alltrim(_scc) <> ''
                 sd3->d3_cod := 'MOD' + alltrim(_scc)
             endif
             sd3->d3_quant := intlret
             sd3->(msunlock())
	       endif   
	    else
	       linha:= ('Nao encontrado roteiro ' + sh6->h6_op + sh6->h6_produto + ' ' + _sroteiro + ' ' + sh6->h6_operac +;
	                ' ' + sh6->h6_recurso + ' ' + sh1->h1_descri + ' ' +;
	                str(sd3->d3_quant) + ' ' + str(sh6->h6_qtdprod))
           linha += chr(13) + chr(10)
           fwrite(_nhld,linha,len(linha))  
	    endif
		sh6->(dbskip())
	Enddo
	sd3->(dbskip())
Enddo
fclose (_nhld)

Return           

//------------------------
// --------------------------------------------------------------------------
// Cria perguntas no SX1. Se a pergunta ja existir, atualiza. Se houver mais
// perguntas no SX1 do que as definidas aqui, deleta as excedentes do SX1.
// --------------------------------------------------------------------------
Static Function ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3  GRPSXG
AADD(_aRegs,{cPerg, "01", "Data Inicial                 ?", "",    "",    "mv_ch1", "D", 08, 0,  0,     "G", "",   "mv_par01", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",  ""})
AADD(_aRegs,{cPerg, "02", "Data Final                   ?", "",    "",    "mv_ch2", "D", 08, 0,  0,     "G", "",   "mv_par02", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",  ""})

// Definicao de textos de help (versao 7.10 em diante): um array para cada linha.
_aHelps = {}

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock ("SX1", .T.)
	else
		RecLock ("SX1", .F.)
	endif
	For _j := 1 to FCount ()
		
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut (_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock ()
	
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock ("SX1", .F.)
		dbdelete ()
		msunlock ()
	endif
	dbskip ()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
	PutSX1Help ("P." + cPerg + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
next

restarea (_aArea)
Return
