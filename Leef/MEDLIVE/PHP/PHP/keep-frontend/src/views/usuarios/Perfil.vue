<template>
	<v-container fluid>
		<v-card>
			<v-card-text>  
				<v-row justify="center" align="center">
					<v-col cols="2">	
						<v-tooltip bottom>
							<template v-slot:activator="{ on }">
								<v-avatar 		
									v-on="on"				
									size="150"
									color="grey" 			
									@mouseover="classes='teste'"	
									@mouseout="classes=''"
									:class="classes"
									@click="clickToFile"
									>
									<img :src="fotoUrl" v-if="formulario.foto != {}" />
									<v-icon v-else dark size="50">mdi-account-circle</v-icon>
								</v-avatar>
								<v-icon style="position:absolute" color="grey">mdi-pencil</v-icon>								
							</template>						
							<span class="subtitle-1">Clique para alterar...</span>
						</v-tooltip>
					</v-col>
					<v-file-input @change="salvaFoto" v-show="false" id="fileInput" v-model="formulario.foto"></v-file-input>
					<v-col cols="6">
						<v-form ref="formPerfil">
						<v-row>
							<v-col>								
								<v-text-field 
									v-model="formulario.nome" 
									label="Nome" 
									required
									:rules="requiredRule">
								</v-text-field>
							</v-col>
						</v-row>
						<v-row>
							<v-col>
								<v-text-field 
									v-model="formulario.telefone" 
									label="Telefone" 
									required
									:rules="requiredRule">
								</v-text-field>		
							</v-col>
							<v-col>
								<v-text-field 
									v-model="formulario.email" 
									label="Email" 
									required
									:rules="requiredRule">
								</v-text-field>	
							</v-col>
							<v-col>
								<v-text-field
									v-model="formulario.ramal" 
									label="Ramal" 
									required
									:rules="requiredRule"
								>
								</v-text-field>
							</v-col>
						</v-row>
						<v-row>
							<v-col>
								<v-text-field 
									v-model="formulario.cargo" 
									label="Cargo" 
									required
									:rules="requiredRule">
								</v-text-field>		
							</v-col>	
							<v-col>
								<v-autocomplete label="Setor" v-model="formulario.idsetor" item-value="id" item-text="valor" :items="setores" :rules="requiredRule"/>	
							</v-col>										
						</v-row>
						</v-form>
					</v-col>
				</v-row>
				<v-row justify="center">
					<v-col cols="1">
						<v-btn color="success" @click="salvarForm">Salvar</v-btn>
					</v-col>				
				</v-row>
				<v-snackbar
					:color="snackColor"
					v-model="snackbar">
					{{ mensagem }}
				</v-snackbar>
			</v-card-text>		
		</v-card> 
	</v-container>
</template>

<style>
	.teste{
		opacity:0.5
	}	
</style>

<script>
import UsuarioService from '@/services/UsuarioService'
import Helpers from '@/services/HelpersService'

export default {
  	name: "perfilPage",
	data() {
		return {
			snackbar: false,
			snackColor: "",
			mensagem: '',
			formulario: {
				nome: "",
				telefone: "",
				ramal: "",
				cargo: "",
				email: "",
				idsetor: "",
				foto: {}				
			},
			classes:"",
			requiredRule: [
				v => !!v || 'Campo é obrigatório'
			],
			setores: []
		};
	},
	methods: {		
		clickToFile(){
			document.getElementById('fileInput').click()
		},
		salvaFoto(){			
			const form = new FormData
			if(this.formulario.foto.type != 'image/jpeg' && this.formulario.foto.type != 'image/png'){
				this.mensagem = 'O arquivo precisa ser uma foto!'
				this.snackColor = "error"
				return this.snackbar = true
			}
			form.append('foto', this.formulario.foto)
			UsuarioService.editar(form).then(resp => {
				localStorage.usuario = JSON.stringify(resp.data)            
				this.$store.commit('changeProfilePic', resp.data.foto)
				this.carrega()
				this.snackColor = "success"
				this.mensagem = 'Informações salvas'
			}).catch(() => {
				this.snackColor = "error"
				this.mensagem = "Erro ao salvar dados do usuário"
			});
			this.snackbar = true
		},
		salvarForm() {
			if (this.$refs.formPerfil.validate()) {
				const form = new FormData
				form.append('nome', this.formulario.nome)
				form.append('telefone', this.formulario.telefone)
				form.append('ramal', this.formulario.ramal)
				form.append('cargo', this.formulario.cargo)
				form.append('email', this.formulario.email)				
				form.append('idsetor', this.formulario.idsetor)				
				UsuarioService.editar(form).then(resp => {
					localStorage.usuario = JSON.stringify(resp.data)            					
					this.carrega()
					this.snackColor = "success"
					this.mensagem = 'Informações salvas'
				}).catch(() => {
					this.snackColor = "error"
					this.mensagem = "Erro ao salvar dados do usuário"
				});
				this.snackbar = true
			}
		},
		carrega() {      
			const dados = JSON.parse(localStorage.usuario)
			this.$store.commit('changeProfilePic', dados.foto)
			this.formulario.nome = dados.nome || ''
			this.formulario.telefone = dados.telefone || ''
			this.formulario.ramal = dados.ramal || ''
			this.formulario.cargo = dados.cargo || ''
			this.formulario.email = dados.email || ''
			this.formulario.idsetor = Number(dados.idsetor)
		}
	},
	mounted() {
		this.carrega()

		Helpers.getTabGenerica('T15').then(res => {
            this.setores = res.data.dados
        })
	},
	computed:{
		fotoUrl() {
			return this.$store.state.userProfilePic
			}
		}
	};
</script>
