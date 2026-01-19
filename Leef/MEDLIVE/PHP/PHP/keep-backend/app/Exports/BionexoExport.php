<?php

namespace App\Exports;

use Maatwebsite\Excel\Concerns\FromQuery;
use Maatwebsite\Excel\Concerns\WithHeadings;
use DB;

class BionexoExport implements FromQuery, WithHeadings
{
    private $tipo;
    private $status;

    public function __construct($tipo, $status) {
        $this->tipo = $tipo;
        $this->status = $status;
    }
    /**
    * @return \Illuminate\Support\Collection
    */
    public function query() {
        $query = DB::table('vw_produtos_bionexo');
        switch ($this->tipo) {
            case 'mat_odonto': 
                $query->where('CODCLASSE', 'MO');
                $query->select('STATUS','CODIGO','GTIN','PRODUTO','FABRICANTE','MARCA','UNID_COMPRA','UNID_MEDIDA','EMBALAGEM','QTD_EMBALAGEM');
                break;
            case 'medicamentos': 
                $query->whereIn('CODCLASSE', ['ME','GN','ON','SA']); 
                $query->select('STATUS','CODIGO','GTIN','SIMPRO','BRASINDICE','REFERENCIA','TUSS','ATC','REG_ANVISA','PRODUTO','FABRICANTE','UNID_COMPRA','UNID_MEDIDA','EMBALAGEM','QTD_EMBALAGEM','FORMA_FARMACEUTICA','PRINC_ATIVO','CONCENTRACAO');
                break;
            case 'mat_med': 
                $query->where('CODCLASSE', 'MH'); 
                $query->select('STATUS','CODIGO','SIMPRO','BRASINDICE','REFERENCIA','TUSS','GTIN','REG_ANVISA','PRODUTO','FABRICANTE','UNID_COMPRA','UNID_MEDIDA','EMBALAGEM','QTD_EMBALAGEM');
                break;
            case 'mat_limp_descart': 
                $query->whereIn('CODCLASSE', ['HL','SN']);  
                $query->select('STATUS','CODIGO','GTIN','PRODUTO','FABRICANTE','MARCA','UNID_COMPRA','UNID_MEDIDA','EMBALAGEM','QTD_EMBALAGEM');
                break;
            case 'dietas_enterais': 
                $query->where('CODCLASSE', 'NU');
                $query->select('STATUS','CODIGO','GTIN','PRODUTO','FABRICANTE','MARCA','UNID_COMPRA','UNID_MEDIDA','EMBALAGEM','QTD_EMBALAGEM');
                break;
        }

        if ($this->status == 'ativos') {
            $query->where('B1_MSBLQL', '2');
        } else if ($this->status == 'inativos') {
            $query->where('B1_MSBLQL', '1');
        }

        $query->orderBy('CODIGO');
        return $query;
    }

    public function headings(): array
    {
        if ($this->tipo == 'medicamentos') {
            return ['Status','Codigo','Gtin','Simpro','Brasindice','Referencia','Tuss','Atc','Registro Anvisa','Nome','Fabricante','Unidade de Compra','Unidade de Medida','Embalagem','Quantidade por Embalagem','Forma Farmacêutica','Principio Ativo','Concentração'];
        } else if ($this->tipo == 'mat_med') {
            return ['Status','Codigo','Simpro','Brasindice','Referencia','Tuss','Gtin','Registro Anvisa','Nome','Fabricante','Unidade de Compra','Unidade de Medida','Embalagem','Quantidade por Embalagem'];
        } else {
            return ['Status','Codigo','Gtin','Nome','Fabricante','Marca','Unidade de Compra','Unidade de Medida','Embalagem','Quantidade por Embalagem'];
        }
    }
}





