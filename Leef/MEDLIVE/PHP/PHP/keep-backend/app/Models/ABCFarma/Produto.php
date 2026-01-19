<?php

namespace App\Models\ABCFarma;

use Illuminate\Database\Eloquent\Model;

class Produto extends Model {
    protected $fillable = [ 'ean','registro_anvisa','ggrem','nome','descricao','composicao','qtd_embalagem','pf_20','pmc_20','pf_18','pmc_18','pf_17','pmc_17','pf_17_5','pmc_17_5','pf_12','pmc_12','pf_0','pmc_0','percentual_ipi',
                            'data_vigencia','novo','variacao_preco','pf_17_alc','pmc_17_alc','pf_17_5_alc','pmc_17_5_alc','pf_18_alc','pmc_18_alc','ncm','id_tarja','classe_terapeutica','portaria_344_98','produto_referencia','cas','dcb',
                            'atc_code','cap','confaz_87','tiss_tuss','cest','id_fabricante','nome_fabricante','id_lcct','descricao_lista','id_regime_preco','descricao_regime_preco','id_tipo_produto','descricao_tipo_produto' ];
    protected $table = 'abcfarma_produtos';
    protected $primaryKey = 'id_produto';
}


