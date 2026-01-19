#include "Rwmake.ch"
user function sd3250r()
dbselectarea("SZ9")
dbsetorder(3)
produto := ""
if dbseek(xfilial("SZ9")+sc2->(c2_num+c2_item+c2_sequen))
	while sz9->z9_numop = sc2->(c2_num+c2_item+c2_sequen) .and. .not. eof()
		produto := "60."+substr(tabela("ZU",sz9->z9_tpemb),11,6)
				MsgAlert(sz9->z9_numop + " " + sc2->(c2_num+c2_item+c2_sequen)+ " "+Produto +" "+STRZERO(RECNO(),6))	
		sb1->(dbseek(xfilial("SB1")+produto))
		sb2->(dbseek(xfilial("SB2")+"01"+produto))
		DBSELECTAREA("SD3")
		RECLOCK("SD3",.T.)
		SD3->D3_FILIAL       :=XFILIAL("SD3")
		SD3->D3_TM           :="501"
		SD3->D3_COD          :=produto
		SD3->D3_UM           :=Sb1->b1_UM
		SD3->D3_QUANT        :=1
		SD3->D3_CF           :="RE0"
		SD3->D3_CONTA        :=SB1->B1_CONTA
		SD3->D3_OP           :=sz9->z9_numop
		SD3->D3_LOCAL        :="01"
		SD3->D3_DOC          :=sz9->z9_num
		SD3->D3_EMISSAO      :=sc2->c2_DATRF
		SD3->D3_GRUPO        :=Sb1->b1_GRUPO
		SD3->D3_CUSTO1       :=SB2->B2_CM1
		SD3->D3_CUSTO2       :=0
		SD3->D3_CUSTO3       :=0
		SD3->D3_CUSTO4       :=0
		SD3->D3_CUSTO5       :=0
		SD3->D3_CC           :=""
		SD3->D3_NUMSEQ       :=""
		SD3->D3_TIPO         :="MB"
		SD3->D3_USUARIO      :=SUBSTR(CUSUARIO,7,15)
		SD3->D3_CHAVE        :="E0"
		SD3->D3_STSERV       :="1"
		SD3->D3_LOTECTL      :=""
		SD3->D3_DTVALID      :=sc2->c2_DATRF
		SD3->D3_NUMSERI      :=""
		SD3->D3_CUSFF1       :=0
		SD3->D3_CUSFF2       :=0
		SD3->D3_CUSFF3       :=0
		SD3->D3_CUSFF4       :=0
		SD3->D3_CUSFF5       :=0
		MSUNLOCK()
		dbcommit()
		dbselectarea("SB2")
		DBSETORDER(2)
		if dbseek(xfilial("SB2")+"01"+produto)
			reclock("SB2",.f.)
			b2_qatu := b2_qatu - 1
			b2_vatu1:= b2_vatu1 - 0
			msunlock()
			dbcommit()
		endif	
		dbselectarea("SZ9")
		dbskip()
	end
else
    msgalert("Divisao das embalagens nao encontrada para esta OP")
endif
return

