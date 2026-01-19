<?php

namespace App\Imports;

use App\Models\Protheus\Z07;
use Maatwebsite\Excel\Row;
use Maatwebsite\Excel\Concerns\OnEachRow;
use Maatwebsite\Excel\Concerns\WithHeadingRow;
use Maatwebsite\Excel\Concerns\WithChunkReading;

class PrecoGovernoAnvisaImport implements OnEachRow, WithHeadingRow, WithChunkReading
{
    public function onRow(Row $row) {
        $rowIndex = $row->getIndex();
        $row      = $row->toArray();

        if ($z07 = Z07::where('Z07_EAN1', $row['ean_1'])->first()) {
            $z07->update([
                'Z07_PGSIMP' => convertNumber($row['pmvg_sem_impostos'], 'pt', 'en'),
                'Z07_PG00' => convertNumber($row['pmvg_0'], 'pt', 'en'),
                'Z07_PG12' => convertNumber($row['pmvg_12'], 'pt', 'en'),
                'Z07_PG17' => convertNumber($row['pmvg_17'], 'pt', 'en'),     
                'Z07_PG17A' => convertNumber($row['pmvg_17_alc'], 'pt', 'en'),
                'Z07_PG175' => convertNumber($row['pmvg_175'], 'pt', 'en'),
                'Z07_PG175A' => convertNumber($row['pmvg_175_alc'], 'pt', 'en'),
                'Z07_PG18' => convertNumber($row['pmvg_18'], 'pt', 'en'),
                'Z07_PG18A' => convertNumber($row['pmvg_18_alc'], 'pt', 'en'),
                'Z07_PG20' => convertNumber($row['pmvg_20'], 'pt', 'en'),
                'Z07_PGCAP' => @$row['cap'] == 'Sim' ? 'T' : 'F',
                'Z07_CONFAZ' => @$row['confaz_87'] == 'Sim' ? 'T' : 'F',
                'Z07_ICMS0' => @$row['icms_0'] == 'Sim' ? 'T' : 'F'
            ]);
        }
    }

    public function headingRow(): int {
        return 1;
    }

    public function chunkSize(): int {
        return 100;
    }
}
