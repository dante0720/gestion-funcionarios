import { useState, useEffect } from "react";
import type { Funcionario } from "../types/Funcionario";
import type { FuncionarioFormData } from "../types/FuncionarioFormData";

interface Props {
    onSave: (funcionario: Funcionario) => void;
    funcionarioSeleccionado?: Funcionario | null;
    onCancel: () => void;
}

const FuncionarioForm = ({ onSave, funcionarioSeleccionado, onCancel }: Props) => {

    const [form, setForm] = useState<FuncionarioFormData>({
        primerNombre: "",
        segundoNombre: "",
        primerApellido: "",
        segundoApellido: "",
        correoInstitucional: "",
        correoPersonal: "",
        numeroCelular: "",
        documento: "",
        tipoDocumento: "",
        password: ""
    });

    const [error, setError] = useState<string>("");

    useEffect(() => {
    if (funcionarioSeleccionado) {
        setForm({
            ...funcionarioSeleccionado,
            password: ""
        });
    } else {
        // LIMPIAR FORM AL CANCELAR
        setForm({
            primerNombre: "",
            segundoNombre: "",
            primerApellido: "",
            segundoApellido: "",
            correoInstitucional: "",
            correoPersonal: "",
            numeroCelular: "",
            documento: "",
            tipoDocumento: "",
            password: ""
        });
    }
    }, [funcionarioSeleccionado]);

    const handleChange = (
        e: React.ChangeEvent<HTMLInputElement | HTMLSelectElement>
    ) => {
        const { name, value } = e.target;

        setForm((prev: FuncionarioFormData) => ({
            ...prev,
            [name]: value
        }));
    };

    const validarFormulario = (): boolean => {
        if (
            !form.primerNombre ||
            !form.primerApellido ||
            !form.correoInstitucional ||
            !form.numeroCelular ||
            !form.documento ||
            !form.tipoDocumento ||
            (!funcionarioSeleccionado && !form.password)
        ) {
            setError("Por favor completa los campos obligatorios");
            return false;
        }

        setError("");
        return true;
    };

    const handleSubmit = (e: React.FormEvent) => {
        e.preventDefault();

        if (!validarFormulario()) return;

        const funcionarioEnviar: Funcionario = {
            primerNombre: form.primerNombre,
            segundoNombre: form.segundoNombre,
            primerApellido: form.primerApellido,
            segundoApellido: form.segundoApellido,
            correoInstitucional: form.correoInstitucional,
            correoPersonal: form.correoPersonal,
            numeroCelular: form.numeroCelular,
            documento: form.documento,
            tipoDocumento: form.tipoDocumento
        };

        onSave({
            ...funcionarioEnviar,
            ...(form.password ? { password: form.password } : {})
        } as any);

        // RESET LIMPIO
        setForm({
            primerNombre: "",
            segundoNombre: "",
            primerApellido: "",
            segundoApellido: "",
            correoInstitucional: "",
            correoPersonal: "",
            numeroCelular: "",
            documento: "",
            tipoDocumento: "",
            password: ""
        });
    };

    return (
        <form onSubmit={handleSubmit} autoComplete="off">

            <div className="form-grid">

                <div className="form-group">
                    <label>Primer Nombre <span className="required">*</span></label>
                    <input name="primerNombre" value={form.primerNombre} onChange={handleChange} />
                </div>

                <div className="form-group">
                    <label>Segundo Nombre</label>
                    <input name="segundoNombre" value={form.segundoNombre} onChange={handleChange} />
                </div>

                <div className="form-group">
                    <label>Primer Apellido <span className="required">*</span></label>
                    <input name="primerApellido" value={form.primerApellido} onChange={handleChange} />
                </div>

                <div className="form-group">
                    <label>Segundo Apellido</label>
                    <input name="segundoApellido" value={form.segundoApellido} onChange={handleChange} />
                </div>

                {/* CORREO AUTO @SENA */}
                <div className="form-group">
                    <label>Correo Institucional <span className="required">*</span></label>
                    <input
                        name="correoInstitucional"
                        placeholder="correo"
                        value={form.correoInstitucional.replace("@sena.edu.co", "")}
                        onChange={(e) =>
                            setForm((prev) => ({
                                ...prev,
                                correoInstitucional: e.target.value + "@sena.edu.co"
                            }))
                        }
                    />
                </div>

                <div className="form-group">
                    <label>Correo Personal</label>
                    <input name="correoPersonal" value={form.correoPersonal} onChange={handleChange} />
                </div>

                <div className="form-group">
                    <label>Número Celular <span className="required">*</span></label>
                    <input name="numeroCelular" value={form.numeroCelular} onChange={handleChange} />
                </div>

                <div className="form-group">
                    <label>Documento <span className="required">*</span></label>
                    <input name="documento" value={form.documento} onChange={handleChange} />
                </div>

                <div className="form-group">
                    <label>Tipo Documento <span className="required">*</span></label>
                    <select
                        name="tipoDocumento"
                        value={form.tipoDocumento}
                        onChange={handleChange}
                    >
                        <option value="">Seleccione...</option>
                        <option value="CC">Cédula de Ciudadanía</option>
                        <option value="TI">Tarjeta de Identidad</option>
                        <option value="CE">Cédula de Extranjería</option>
                        <option value="PAS">Pasaporte</option>
                    </select>
                </div>

                {/* PASSWORD */}
                <div className="form-group">
                    <label>
                        Contraseña {!funcionarioSeleccionado && <span className="required">*</span>}
                    </label>
                    <input
                        type="password"
                        name="password"
                        autoComplete="new-password"
                        value={form.password}
                        onChange={handleChange}
                        placeholder={funcionarioSeleccionado ? "Dejar vacío para no cambiar" : ""}
                    />
                </div>

            </div>

            {error && (
                <p style={{ color: "red", marginTop: "10px" }}>
                    {error}
                </p>
            )}

            <div className="form-actions">

                <button type="submit">
                    {funcionarioSeleccionado ? "Actualizar" : "Guardar"}
                </button>

                {funcionarioSeleccionado && (
                    <button
                        type="button"
                        onClick={() => {
                            onCancel();
                        }}
                    >
                        Cancelar
                    </button> 
                )}

            </div>

        </form>
    );
};

export default FuncionarioForm;