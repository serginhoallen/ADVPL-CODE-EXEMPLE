<?php

namespace App\Models;

use App\Models\Protheus\SA1;
use App\Models\Datasus\Estabelecimento;

class FichaCliente extends KeepModel {
    protected $fillable = [ 'idusuario','razao_social','fantasia','cnpjcpf','insc_estadual','codigo_protheus','endereco','bairro','cod_cidade','cidade','uf','cep','site','nome_cont_com',
                            'cargo_cont_com','fone_cont_com','email_cont_com','nome_cont_fin','cargo_cont_fin','fone_cont_fin','email_cont_fin',
                            'email_xml','email_cobranca','contribuinte','subst_tributaria','cod_suframa','grupo_trib','natureza','abatimposto','leitos','atend_sus','atend_priv',
                            'atend_plano','referencia','compra_mensal','banco_sangue','nefrologia','pronto_socorro','possui_uti','bloco_cirurgico','oncologia','fornecedor_1',
                            'fornecedor_perc_1','fornecedor_valor_1','fornecedor_2','fornecedor_perc_2','fornecedor_valor_2','fornecedor_3','fornecedor_perc_3','fornecedor_valor_3',
                            'vendedor_interno','vendedor_externo','segmento','bionexo','cod_tipo','tipo','cod_conta','desc_conta','risco','class_vend','limite_cred','possui_pedido',
                            'valor_pedido','prazo','grupo_cliente','liber_cadastro','liber_comercial','liber_tecnica','liber_financeira','liber_fiscal','observacoes','liberapf','umvendida',
                            'banco','agencia','conta','jussembanco','idprospect','dtabertura','prioridade','conf_responsavel','val_limite_cred','checkout'];
    protected $guarded = ['idficha'];
    protected $table = 'ficha_clientes';
    protected $primaryKey = 'idficha';

    public function usuario() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }

    public function tracker() {
        return $this->hasMany(FichaClienteTracker::class, 'idficha', 'idficha');
    }

    public function interacoes() {
        return $this->hasMany(FichaClienteInteracao::class, 'idficha', 'idficha');
    }

    public function interacoes_prospect() {
        return $this->hasMany(ProspeccaoInteracao::class, 'idprospect', 'idprospect');
    }

    public function documentos() {
        return $this->hasMany(FichaClienteDocumento::class, 'idficha', 'idficha');
    } 
    /**
     * Retorna o JSNO para submeter ao WS CLientes do Protheus
     */
    public function prepareExecAuto() {
        $cpfcnpj = preg_replace("/[^0-9]/", "", $this->cnpjcpf);

        $xml = [
            'A1_FILIAL' => '01',
            'A1_NOME' => strtoupper(tirarAcentos($this->razao_social)),
            'A1_CGC' => $cpfcnpj,
            'A1_INSCR' => str_replace('9', '', $this->insc_estadual) == '' ? 'ISENTO' : $this->insc_estadual,
            'A1_NREDUZ' => strtoupper($this->fantasia),
            'A1_END' => strtoupper(tirarAcentos($this->endereco)),
            'A1_BAIRRO' => strtoupper(tirarAcentos($this->bairro)),
            'A1_COD_MUN' => $this->cod_cidade,
            'A1_MUN' => strtoupper(tirarAcentos($this->cidade)),
            'A1_CEP' => preg_replace("/[^0-9]/", "", $this->cep),
            'A1_EST' => $this->uf,
            'A1_CODPAIS' => '01058',
            'A1_PAIS' => '105',
            'A1_HPAGE' => strval($this->site),
            'A1_CONTATO' => strtoupper($this->nome_cont_com),
            'A1_TEL' => strval($this->fone_cont_com),
            'A1_MTELCOB' => strval($this->fone_cont_fin),
            'A1_EMAIL' => strval($this->email_xml),
            'A1_MMAILCO' => strval($this->email_cobranca),
            'A1_GRPTRIB' => strval($this->grupo_trib),
            'A1_CONTRIB' => strval($this->contribuinte),
            'A1_NATUREZ' => strval($this->natureza),
            'A1_ABATIMP' => strval($this->abatimposto),
            'A1_MLTOTAL' => floatval($this->leitos),
            'A1_MLSUS' => floatval($this->atend_sus),
            'A1_MLCONV' => floatval($this->atend_plano),
            'A1_MLPART' => floatval($this->atend_priv),
            'A1_VEND' => strval($this->vendedor_interno),
            'A1_VEND2' => strval($this->vendedor_externo),
            'A1_SATIV1' => strval($this->segmento),
            'A1_SATIV2' => strval($this->grupo_cliente),
            'A1_MBIONEX' => $this->bionexo == 'T' ? true : false,
            'A1_LC' => floatval($this->limite_cred),
            'A1_TIPO' => strval($this->cod_tipo),
            'A1_CONTA' => strval($this->cod_conta),
            'A1_RISCO' => strval($this->risco),
            'A1_CLASVEN' => strval($this->class_vend),
            'A1_PRCANV' => strval($this->liberapf),
            'A1_MUMFAT' => strval($this->umvendida),
            'A1_BCO1' => strval($this->banco),
            'A1_MJUSBCO' => strval($this->jussembanco),
            'A1_MAGENCI' => strval($this->agencia),
            'A1_MCONTA' => strval($this->conta),
            'A1_DTNASC' => $this->dtabertura ? date('d/m/Y', strtotime($this->dtabertura)) : '',
            'A1_VENCLC' => $this->val_limite_cred ? date('d/m/Y', strtotime($this->val_limite_cred)) : ''
        ];
        return $xml;
    }
}



