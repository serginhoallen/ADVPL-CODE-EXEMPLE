<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\Usuario;
use Adldap;
use Carbon\Carbon;
use Log;

class AuthController extends Controller
{
    /**
     * Create a new AuthController instance.
     *
     * @return void
     */
    public function __construct() {
        $this->middleware('auth:api', ['except' => ['login']]);
    }

    /**
     * Get a JWT via given credentials.
     *
     * @return \Illuminate\Http\JsonResponse
     */
    public function login(Request $request) {
        $username = strtolower($request->get('username', null));
        $password = $request->get('password', null);
        try {
            //Verifica se o usuario já existe na base e se o mesmo está verificado há menos de 7 dias
            $usuario = Usuario::where('username', $username)->where('situacao', '<>', 'I')->first();
            if (!empty($usuario) && $usuario->situacao == 'I') {
                throw new Exception("Usuário desabilitado");
            } else if (!$usuario || ($usuario &&  $username != 'admin' && $usuario->ldap && Carbon::now()->subDays(21)->gt($usuario->username_verified_at))) {
                if(Adldap::auth()->attempt($username, $password, $bindAsUser = true)) {
                    //Se o usuario já existe no sistema, atualiza apenas a senha
                    if (!$usuario) {
                        $user = Usuario::where('username', $username)->firstOrNew([
                            'username' => $username,
                            'password' => bcrypt($password)
                        ]);
                        $sync_attrs = $this->retrieveSyncAttributes($username);
                        foreach ($sync_attrs as $field => $value) {
                            $user->$field = $value !== null ? $value : '';
                        }
                        $user->username_verified_at = date('Y-m-d H:i:s');
                        $user->ldap = 1;
                        $user->save();
                    } else {
                        $usuario->username_verified_at = date('Y-m-d H:i:s');
                        $usuario->password = bcrypt($password);
                        $usuario->save();
                    }
                } else {
                    return response()->json(['error' => 'Unauthorized'], 401);
                }
            }
        } catch (\Exception $ex) {
            Log::error($ex->getMessage());
            return response()->json(['error' => 'Unauthorized'], 401);
        }
        if (! $token = auth()->attempt($request->only(['username','password']))) {
            return response()->json(['error' => 'Unauthorized'], 401);
        }
        $usuario = auth()->user();
        $usuario->ultimo_acesso = date('Y-m-d H:i:s');
        $usuario->save();
        return $this->respondWithToken($token);
    }

    /**
     * Get the authenticated User.
     *
     * @return \Illuminate\Http\JsonResponse
     */
    public function me()
    {
        return response()->json(auth()->user());
    }

    /**
     * Log the user out (Invalidate the token).
     *
     * @return \Illuminate\Http\JsonResponse
     */
    public function logout()
    {
        auth()->logout();

        return response()->json(['message' => 'Successfully logged out']);
    }

    /**
     * Refresh a token.
     *
     * @return \Illuminate\Http\JsonResponse
     */
    public function refresh()
    {
        return $this->respondWithToken(auth()->refresh());
    }

    /**
     * Registo manual de usuario
     */
    public function register(Request $request) {
        $request->validate([
            'username' => 'required',
            'password' => 'required|min:8',
            'nome' => 'required',
            'ldap' => 'required|boolean'
        ]);

        $model = new Usuario;
        $model->fill($request->all());
        $model->objectguid = 'NOT_LDAP';
        $model->password = bcrypt($request->password);
        if ($model->save()) {
            return resposta($model, false, 'Criado com sucesso', 201);
        } else {
            return resposta($model, true, 'Erro na criação'); 
        }
    }

    /**
     * Deleção de usuario
     */
    public function destroy($id) {
        if ($model = Usuario::find($id)) {
            $model->delete();
            return resposta([], false, 'Registro apagado');
        }
        return resposta($model, true, 'Nenhum registro apagado');
    }

    /**
     * Get the token array structure.
     *
     * @param  string $token
     *
     * @return \Illuminate\Http\JsonResponse
     */
    protected function respondWithToken($token) {
        return response()->json([
            'access_token' => $token,
            'token_type' => 'bearer',
            'expires_in' => auth()->factory()->getTTL() * 60
        ]);
    }

    protected function retrieveSyncAttributes($username)
    {
        $ldapuser = Adldap::search()->users()->where('samaccountname', $username)->first();
        if ( !$ldapuser ) {
            return false;
        }
        $ldapuser_attrs = null;
        $attrs = [];

        foreach (config('ldap_auth.sync_attributes') as $local_attr => $ldap_attr) {
            if ( $local_attr == 'username' ) {
                continue;
            }
            $method = 'get' . $ldap_attr;
            if (method_exists($ldapuser, $method)) {
                $attrs[$local_attr] = $ldapuser->$method();
                continue;
            }
            if ($ldapuser_attrs === null) {
                $ldapuser_attrs = self::accessProtected($ldapuser, 'attributes');
            }
            if (!isset($ldapuser_attrs[$ldap_attr])) {
                $attrs[$local_attr] = null;
                continue;
            }
            if (!is_array($ldapuser_attrs[$ldap_attr])) {
                $attrs[$local_attr] = $ldapuser_attrs[$ldap_attr];
            }
            if (count($ldapuser_attrs[$ldap_attr]) == 0) {
                $attrs[$local_attr] = null;
                continue;
            }
            $attrs[$local_attr] = $ldapuser_attrs[$ldap_attr][0];
        }

        $attrs['objectguid'] = formatarGUID($attrs['objectguid']);
        return $attrs;
    }

    protected static function accessProtected ($obj, $prop) {
        $reflection = new \ReflectionClass($obj);
        $property = $reflection->getProperty($prop);
        $property->setAccessible(true);
        return $property->getValue($obj);
    }
}
