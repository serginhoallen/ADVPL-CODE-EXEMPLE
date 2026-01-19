<?php

use Illuminate\Database\Seeder;

use App\Models\Usuario;
use Spatie\Permission\Models\Role;

class UsuariosSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run(){
        $usuario = Usuario::firstOrCreate(['username' => 'admin'],[
                'nome' => 'Administrador',
                'admin' => true,
                'password' => bcrypt('ti@medlive'),
                'objectguid' => 'superuser'
        ]);

        $role = Role::firstOrCreate(['name' => 'super-admin']);
        $usuario->assignRole($role);
    }
}
