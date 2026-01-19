<?php

namespace App\Imports;

use Illuminate\Support\Collection;
use Maatwebsite\Excel\Concerns\ToCollection;
use Maatwebsite\Excel\Concerns\WithHeadingRow;

class LicPropostaImport implements ToCollection, WithHeadingRow {
    /**
    * @param Collection $collection
    */
    public function collection(Collection $collection) {
        foreach ($collection as $row) {
            [
                'lote' => $row['lote'],
                'item' => $row['item'],
                'quantidade' => $row['qtde'],
                'descricao' => $row['descricao'],
                'fabricante' => $row['fabricante'],
                'registro' => $row['registro'],
                'vlr_unitario' => $row['vlr_unit'],
                'vlr_total' => $row['vlr_total']
            ];
        }
    }

    public function headingRow(): int {
        return 1;
    }
}
