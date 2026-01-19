<?php

namespace App\Imports;

use Log;
use Illuminate\Support\Collection;
use App\Models\CotacaoLicitaSys;
use Maatwebsite\Excel\Concerns\ToCollection;
use Maatwebsite\Excel\Concerns\WithHeadingRow;
use PhpOffice\PhpSpreadsheet\Shared\Date as ExcelDate;

class LicCotacaoLicitaSysImport implements ToCollection, WithHeadingRow
{
    /**
     * @param Collection $collection
     */
    public function collection(collection $rows)
    {
        foreach ($rows as $row) {
            CotacaoLicitaSys::updateOrCreate(
                [
                    'idlicitasys' => $row['id_licitasys'],
                    'item' => $row['item'],
                    'codigo_produto' => $row['codigo_do_produto']
                ],
                [
                    'regiao' => $row['regiao'],
                    'cnpj' => $row['cnpj'],
                    'licitador' => $row['licitador'],
                    'uf' => $row['uf'],
                    'municipio' => $row['municipio'],
                    'populacao_municipal' => $row['populacao_municipal'],
                    'classificacao_licitador' => $row['classificacao_do_licitador'],
                    'numero_edital' => $row['no_edital'],
                    'numero_processo' => $row['no_processo'],
                    'objeto' => $row['objeto'],
                    'modalidade' => $row['modalidade'],
                    'nome_site' => $row['nome_site'],
                    'url_site' => $row['url_site'],
                    'identificador' => $row['identificador'],
                    'tipo' => $row['tipo'],
                    'contem_itens_mand_jud' => $row['contem_itens_mand_jud'],
                    'prazo_edital' => ExcelDate::excelToDateTimeObject($row['prazo_do_edital']),
                    'dthr_certame' => ExcelDate::excelToDateTimeObject($row['datahora_certame']),
                    'obs_edital' => $row['observacao_no_edital'],
                    'lote' => $row['lote'],
                    'produto_licitado' => $row['produto_licitado'],
                    'complemento' => $row['complemento'],
                    'quantidade' => $row['quantidade'],
                    'preco_ref_unitario' => number_format($row['preco_referencia_unitario'], 2, '.', ''),
                    'preco_ref_total' => number_format($row['preco_referencia_total'], 2, '.', ''),
                    'mandado_judicial' => $row['mandado_judicial'],
                    'numero_edital_original' => $row['no_edital_original'],
                    'produto_candidato' => $row['produto_candidato'],
                    'descricao' => $row['descricao'],
                    'formato' => $row['formato'],
                    'caracteristicas' => $row['caracteristicas'],
                    'apresentacao' => $row['apresentacao'],
                    'via_administracao' => $row['via_administracao'],
                    'preco_unitario_cliente' => number_format($row['preco_unitario_cliente'], 2, '.', ''),
                    'montante_oportunidade' => $row['montante_oportunidade'],
                    'fornecedor' => $row['fornecedor'],
                    'grupo' => $row['grupo'],
                    'comentario' => $row['comentario'],
                    'substancia' => $row['substancia'],
                    'verificar' => $row['verificar'],
                    'classificacao_abc' => $row['classificacao_abc'],
                    'codigo_item_padrao' => $row['codigo_item_padrao'],
                    'quantidade_original' => $row['quantidade_original'],
                    'prazo_validade_contrato' => $row['prazo_de_validade_do_contrato'],
                    'conversao' => $row['conversao'],
                    'repeticao' => $row['repeticao'],
                    'exclusivo_epp' => $row['exclusivo_epp']
                ]
            );
        }
    }

    public function headingRow(): int
    {
        return 1;
    }
}
