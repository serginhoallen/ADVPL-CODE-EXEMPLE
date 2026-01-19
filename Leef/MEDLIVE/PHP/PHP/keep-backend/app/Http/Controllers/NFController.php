<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

use App\Models\Protheus\SPED050;
use App\Models\Arquivo;
use App\Models\Log;
use NFePHP\NFe\Tools;
use NFePHP\Common\Certificate;
use NFePHP\NFe\Common\Standardize;
use NFePHP\DA\NFe\Danfe;
use Storage;
use DB;
use Log as Logging;

class NFController extends Controller {

    public function imprimir(Request $request) {
        $request->validate(['chave' => 'required']);
        $sped = SPED050::where('DOC_CHV', $request->get('chave'))->first();
        if ($sped) {
            $arquivo = $sped->gerarPDF();
                file_put_contents(storage_path('nf.pdf'), $arquivo);
        }
        Log::create(['idusuario' => auth()->user()->idusuario, 'rotina' => 'Impressão NF Saída', 'url' => $request->url()]);
        return response()->download(storage_path('nf.pdf'))->deleteFileAfterSend();
    }

    public function imprimirNfCompra(Request $request) {
        $request->validate([
            'chave' => 'required'
        ]);
        try {
            $chave = $request->get('chave');
            //Se está na pasta local
            if (Storage::disk('notas_entrada')->exists("$chave.pdf")) {
                $resp = response()->download(storage_path("app/notas_entrada/$chave.pdf"));
            //Verificar se está na tabela da central XML (Marcelo)
            } else if ($reg = DB::connection('protheus')->table('CONDORXML')->where('XML_CHAVE', $chave)->first('XML_ARQ')) {
                $danfe = new Danfe(utf8_encode($reg->XML_ARQ));
                $pdf = $danfe->render();
                Storage::disk('notas_entrada')->put("$chave.pdf", $pdf);
                $resp = response()->download(storage_path("app/notas_entrada/$chave.pdf"));
            //Notas Fiscais mais antigas TRS e pasta da Central XML
            } else if ($reg = Arquivo::where('nome', 'like', "%{$chave}%")->where('tags', 'xml_entrada')->first('path_local')) {
                $xml = file_get_contents($reg->path_local);
                $danfe = new Danfe($xml);
                $pdf = $danfe->render();
                Storage::disk('notas_entrada')->put("$chave.pdf", $pdf);
                $resp = response()->download(storage_path("app/notas_entrada/$chave.pdf"));
            //Tenta na SEFAZ
            } else {
                $certificate = Certificate::readPfx(Storage::disk('local')->get('certificados/cert_medlive.pfx'), 'safeweb123');
                $tools = new Tools(config('nfe.configJson'), $certificate);
                $tools->model('55');
                $response = $tools->sefazDownload($chave);
                $stz = new Standardize($response);
                $std = $stz->toStd();
                if ($std->cStat != 138) {
                    return resposta(null, true, "Documento não retornado. [$std->cStat] $std->xMotivo");  
                }    
                $zip = $std->loteDistDFeInt->docZip;
                $xml = gzdecode(base64_decode($zip));
                $danfe = new Danfe($xml);
                $danfe->debugMode(false);
                $pdf = $danfe->render();
                Storage::disk('notas_entrada')->put("$chave.pdf", $pdf);
                $resp = response()->download(storage_path("app/notas_entrada/$chave.pdf"));
            }
        } catch (\Exception $e) {
            return resposta($e->getMessage(), true, 'Não foi possível gerar o PDF da NF');
        }
        Log::create(['idusuario' => auth()->user()->idusuario, 'rotina' => 'Impressão NF Entrada', 'url' => $request->url()]);
        return $resp;
    }

    public function geraNFsVenda(Request $request) {
        $chaves = $request->chaves;
        Storage::deleteDirectory('procon/saidas');
        foreach ($chaves as $chave) {
            try {
                if (Storage::exists("procon/saidas/$chave.pdf")) {
                    Logging::info("$chave já está na pasta de Notas de Saida");
                    continue;
                }
                $sped = SPED050::where('DOC_CHV', $chave)->first();
                if ($sped) {
                    $arquivo = $sped->gerarPDF();
                    Storage::put("procon/saidas/$chave.pdf", $arquivo);
                } else {
                    Logging::info("$chave não encontrada nas Notas de Saida");
                }
            } catch(\Exception $ex) {
                Logging::error("$chave não gerada nas Notas de Saida");
            }
        }
    }


    public function geraNFsCompra(Request $request) {
        $chaves = $request->chaves;
        Storage::deleteDirectory('procon/entradas');
        foreach ($chaves as $chave) {
            try {
                if (Storage::exists("procon/entradas/$chave.pdf")) {
                    Logging::info("$chave já está na pasta de Notas de Saida");
                    continue;
                }
                //Se está na pasta local
                if (Storage::disk('notas_entrada')->exists("$chave.pdf")) {
                    $contents = file_get_contents("storage/notas_entrada/$chave.pdf");
                    Storage::put("procon/entradas/$chave.pdf", $contents);
                //Verificar se está na tabela da central XML (Marcelo)
                } else if ($reg = DB::connection('protheus')->table('CONDORXML')->where('XML_CHAVE', $chave)->first('XML_ARQ')) {
                    $danfe = new Danfe(utf8_encode($reg->XML_ARQ));
                    $pdf = $danfe->render();
                    Storage::put("procon/entradas/$chave.pdf", $pdf);
                //Notas Fiscais mais antigas TRS e pasta da Central XML
                } else if ($reg = Arquivo::where('nome', 'like', "%{$chave}%")->where('tags', 'xml_entrada')->first('path_local') && ($reg ? $xml = file_get_contents(@$reg->path_local) : false)) {
                    $danfe = new Danfe($xml);
                    $pdf = $danfe->render();
                    
                //Tenta na SEFAZ
                } else {
                    $certificate = Certificate::readPfx(Storage::disk('local')->get('certificados/cert_medlive.pfx'), 'safeweb123');
                    $tools = new Tools(config('nfe.configJson'), $certificate);
                    $tools->model('55');
                    $response = $tools->sefazDownload($chave);
                    $stz = new Standardize($response);
                    $std = $stz->toStd();
                    if ($std->cStat != 138) {
                        throw new \Exception("Documento não retornado.");
                    }    
                    $zip = $std->loteDistDFeInt->docZip;
                    $xml = gzdecode(base64_decode($zip));
                    $danfe = new Danfe($xml);
                    $danfe->debugMode(false);
                    $pdf = $danfe->render();
                    Storage::put("procon/entradas/$chave.pdf", $pdf);
                }
            } catch(\Exception $ex) {
                Logging::error("$chave não gerada nas Notas de Entrada|" . $ex->getMessage());
            }
        }
    }
}
