<?php

namespace App\Exceptions;

use Exception;
use Illuminate\Foundation\Exceptions\Handler as ExceptionHandler;
use Throwable;
use Log;

class Handler extends ExceptionHandler
{
    /**
     * A list of the exception types that are not reported.
     *
     * @var array
     */
    protected $dontReport = [
        //
    ];

    /**
     * A list of the inputs that are never flashed for validation exceptions.
     *
     * @var array
     */
    protected $dontFlash = [
        'password',
        'password_confirmation',
    ];

    /**
     * Report or log an exception.
     *
     * @param  \Exception  $exception
     * @return void
     */
    public function report(Throwable $e)
    {
        parent::report($e);
    }

    /**
     * Render an exception into an HTTP response.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \Exception  $exception
     * @return \Illuminate\Http\Response
     */
    public function render($request, Throwable $exception) {
        if (config('app.env') != 'production') {
            Log::error($exception->getMessage());
        }
        $dados = [
            'requisicao' => $request->all(),
            'exception' => $exception->getMessage(),
            'trace' => $exception->getTrace()
        ];
        $codigo = 501;
        if ($exception instanceof \Illuminate\Auth\AuthenticationException) {
            $codigo = 401;
        }
        if ($exception instanceof \Illuminate\Validation\ValidationException) {
            $codigo = $exception->status;
            $dados = $exception->validator->errors();
        }
        return resposta($dados, true, $exception->getMessage(), $codigo);
    }
}
