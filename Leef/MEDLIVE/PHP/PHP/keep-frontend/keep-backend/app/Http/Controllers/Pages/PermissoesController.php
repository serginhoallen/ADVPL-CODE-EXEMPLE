<?php

namespace App\Http\Controllers\Pages;

use Illuminate\Http\Request;

use App\Models\Usuario;
use Spatie\Permission\Models\Permission;

class PermissoesController extends PageController {
    /**
     * Lista usuarios
     */
    public function listar(Request $request) {
        if($request->get('somenteGestor') == true){
            return resposta(Usuario::with("acesso")->where(['nivel' => 'G'])->get());
        }else{
            return resposta(Usuario::with("acesso")->get());
        }
    }

    /**
     * Atualizar Usuario
     */
    public function updateUser($idusuario, Request $request) {
        if ($usuario = Usuario::find($idusuario)) {
            $usuario->fill($request->all());
            $usuario->username_verified_at = '2020-01-01';
            if ($request->has('password')) {
                $usuario->password = bcrypt($request->password);
            }
            $usuario->save();
            return resposta($usuario, false, 'Usuário atualizado!');
        } else {
            return resposta(null, true, 'Usuário não encontrado');
        }
    }

    /**
     * Busca permissoes do usuario logado
     */
    public function getUserPermissions($idusuario) {
        if ($user = Usuario::find($idusuario)) {
            $permissions = [];
            foreach (Permission::all() as $permission) {
                if ($user->can($permission->name)) {
                    $permissions[] = $permission->name;
                }
            }
            return resposta($permissions, false, 'Permissões localzadas!');
        } else {
            return resposta([], true, 'Usuário não encontrado');
        }
    }
    /**
     * Adiciona permissão para usuário
     */
    public function addPermission(Request $request) {
        $usuario = Usuario::find($request->get('idusuario', null));
        $perm = Permission::find($request->get('idpermissao', null));
        if ($usuario && $perm) {
            $usuario->givePermissionTo($perm->name);
            return resposta($perm, false, 'Permissões atualizadas!');
        } else {
            return resposta([], true, 'Dados insuficientes!');
        }
    }

    /**
     * Remove permissão para um usuário
     */
    public function delPermission(Request $request) {
        $usuario = Usuario::find($request->get('idusuario', null));
        $perm = Permission::find($request->get('idpermissao', null));
        if ($usuario && $perm) {
            $usuario->revokePermissionTo($perm->name);
            return resposta([], false, 'Permissões atualizadas!');
        } else {
            return resposta([], true, 'Dados insuficientes!');
        }
    }

    /**
     * Listar Permissoes Possíveis
     */
    public function listPermissions() {
        return resposta(Permission::all());
    }
}
