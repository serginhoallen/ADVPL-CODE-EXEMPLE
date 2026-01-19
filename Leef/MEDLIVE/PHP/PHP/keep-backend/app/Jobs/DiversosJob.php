<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use DB;
use Mail;
use Cache;

use App\Models\Arquivo;
use App\Models\Orcamento;
use App\Models\UsuarioAgendamento;
use App\Models\Protheus\SD2;
use App\Mail\RelatorioVisitasDiarioMail;
use App\Models\BIFaturamentoDivergente;

class DiversosJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    private $funcao;

    public $tries = 1;
    public $timeout = 90000;
    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($funcao) {
        $this->funcao = $funcao;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        $fn = $this->funcao;
        return $this->{$fn}();
    }

    private function atualizarRegistros() {
        Arquivo::lerPastasRecursivo("/mnt/registros", "/mnt/registros", "//192.168.1.246/Contratos/REGISTRO DA ANVISA/REGISTROS", 'lic_registros');
    }

    /**
     * Função que atualiza a tabela gestao_orcamentaria com o valor atuaizado da CT2
     */
    private function atualizarOrcamento() {
        $realizado = DB::connection('protheus')->table('CT2010')
            ->whereRaw("CT2010.D_E_L_E_T_ <> '*' AND YEAR(CT2_DATA) = YEAR(GETDATE())")
            ->where('CT2_DEBITO','<>','')
            ->selectRaw('CT2_DEBITO AS CONTA, MONTH(CT2_DATA) AS MES, SUM(CT2_VALOR) AS VALOR')
            ->groupBy('CT2_DEBITO', DB::raw('MONTH(CT2_DATA)'));
        foreach ($realizado->cursor() as $conta) {
            $update = [];
            switch ($conta->MES) {
                case 1: $update['cus_jan'] = floatval($conta->VALOR); break;
                case 2: $update['cus_fev'] = floatval($conta->VALOR); break;
                case 3: $update['cus_mar'] = floatval($conta->VALOR); break;
                case 4: $update['cus_abr'] = floatval($conta->VALOR); break;
                case 5: $update['cus_mai'] = floatval($conta->VALOR); break;
                case 6: $update['cus_jun'] = floatval($conta->VALOR); break;
                case 7: $update['cus_jul'] = floatval($conta->VALOR); break;
                case 8: $update['cus_ago'] = floatval($conta->VALOR); break;
                case 9: $update['cus_set'] = floatval($conta->VALOR); break;
                case 10: $update['cus_out'] = floatval($conta->VALOR); break;
                case 11: $update['cus_nov'] = floatval($conta->VALOR); break;
                case 12: $update['cus_dez'] = floatval($conta->VALOR); break;
            }
            Orcamento::updateOrCreate([
                'idcontacontabil' => $conta->CONTA,
                'ano' => date('Y')
            ], $update);
        }
    }

    /**
     * Atualiza tabela de arquivos com as notas de entrada do protheus (arquivos xml)
     */
    private function atualizarXMLNotas() {
        // Arquivo::where('tags', 'xml_entrada')->where('raiz', 'like', 'central_xml')->forceDelete();
        // Arquivo::lerPastasRecursivo("/mnt/xml", "/mnt/xml", "//192.168.1.247/xmlnfe", 'xml_entrada', null, 'XML');
        Arquivo::lerPastasRecursivo("/mnt/central_xml", "/mnt/central_xml", "//192.168.1.247/central_xml", 'xml_entrada', null, 'XML');
    }

    /**
     * Envio de relatóri odiario de apontamento de visitas
     */
    private function enviaRelatorioVisitas() {
        $apontamentos = UsuarioAgendamento::where(['tipo_agendamento' =>'V', 'finalizado' => 1])->whereNotIn('idusuario', [40, 1])->whereDate('updated_at', date('Y-m-d'))->get();
        if ($apontamentos->count() > 0) {
            $message = (new RelatorioVisitasDiarioMail($apontamentos))->onQueue('emails');
            Mail::to(['ti@medlive.com.br','rarend@medlive.com.br'])->queue($message);
        }
    }

    /**
     * Carrega relatório de divergencias de faturamento
     */
    private function relDivergenciaFaturamento() {
        BIFaturamentoDivergente::processaItensNF();
    }

    /**
     * Ajusta reservas
     */
    private function ajustaReservas() {
        $q1 = DB::connection('protheus')->table('SB2010')->update([
            'B2_RESERVA' => 0, 
            'B2_RESERV2' => 0
        ]);

        $q2 = DB::connection('protheus')->select(DB::raw("
            UPDATE A 
                SET B2_RESERVA = IIF(T.QUANT > B2_QATU, B2_QATU, T.QUANT), B2_RESERV2 = IIF(T.QUANT > B2_QATU, B2_QTSEGUM, T.QUANT2)
            FROM SB2010 A 
            JOIN (
                SELECT 
                    C0_FILIAL,
                    C0_PRODUTO,
                    C0_LOCAL,
                    SUM(C0_QUANT) AS QUANT,
                    CASE B1_TIPCONV WHEN 'D' THEN SUM(C0_QUANT) / B1_CONV WHEN 'M' THEN SUM(C0_QUANT) * B1_CONV ELSE 0 END AS QUANT2
                FROM SC0010 
                JOIN SB1010 ON B1_FILIAL = C0_FILIAL AND B1_COD = C0_PRODUTO
                WHERE C0_QUANT > 0 AND SC0010.D_E_L_E_T_ <> '*' 
                GROUP BY C0_FILIAL, C0_PRODUTO, C0_LOCAL, B1_CONV, B1_TIPCONV
            ) T ON T.C0_FILIAL = A.B2_FILIAL AND T.C0_PRODUTO = A.B2_COD AND T.C0_LOCAL = A.B2_LOCAL 
            WHERE A.D_E_L_E_T_ <> '*' AND B2_LOCAL = '01'
        "));

        $q3 = DB::connection('protheus')->select(DB::raw("
            UPDATE A 
                SET B2_RESERVA = IIF((B2_RESERVA + Y.QTD) > B2_QATU, B2_QATU, (B2_RESERVA + Y.QTD)), B2_RESERV2 = IIF((B2_RESERVA + Y.QTD) > B2_QATU, B2_QTSEGUM, (B2_RESERV2 + Y.QTD2))
            FROM SB2010 A 
            JOIN (
                SELECT
                    C9_FILIAL,
                    C9_PRODUTO,
                    SUM(C9_QTDLIB) AS QTD,
                    SUM(C9_QTDLIB2) AS QTD2
                FROM SC9010
                WHERE SC9010.D_E_L_E_T_ <> '*' AND C9_NFISCAL = '' AND C9_BLEST = ''
                GROUP BY C9_FILIAL, C9_PRODUTO
            ) Y ON Y.C9_FILIAL = B2_FILIAL AND Y.C9_PRODUTO = B2_COD
            WHERE A.D_E_L_E_T_ <> '*' AND B2_LOCAL = '01'
        "));
    }

}
