#INCLUDE "rwmake.ch"

User Function CvSaldlote()        // incluido pelo assistente de conversao do AP5 IDE em 19/11/99

SetPrvt("cstring, _norc,_tipo,_data,_dent_nfan,_ccli,_razao,_muni,_cond,_trans,_con,_ncod")

//Processa( {|| Pendencia() } )// recebe o nr. do orcamento

cString := "SB8"
cCadastro := "Saldo Por Lote"

aac:={"Abandona","Confirma"}

aRotina   := { { "Pesquisar"    ,'AXPESQUI', 0, 1},;
               { "Visualizar"   ,'AXVISUAL', 0, 2}}


lAltera :=.T.
cdelfunc:=".T."

dbselectarea("SB8")
dbsetorder(1)
mBrowse( 6,1,22,75,"SB8",,        ,,,,,,)
Retindex()

Return
