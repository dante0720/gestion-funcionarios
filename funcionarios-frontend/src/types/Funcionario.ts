export interface Funcionario {
    id?: number;

    primerNombre: string;
    segundoNombre?: string;

    primerApellido: string;
    segundoApellido?: string;

    correoInstitucional: string;
    correoPersonal?: string;

    numeroCelular: string;

    documento: string;
    tipoDocumento: string;
}