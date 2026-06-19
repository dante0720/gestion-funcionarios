import { useEffect, useState } from "react";
import FuncionarioForm from "../components/FuncionarioForm";
import type { Funcionario } from "../types/Funcionario";
import { useNavigate } from "react-router-dom";
import { logout, getUserRole } from "../services/authService";
import { Search } from "lucide-react";

import {
    getFuncionarios,
    createFuncionario,
    deleteFuncionario,
    updateFuncionario
} from "../services/funcionarioService";

const FuncionariosPage = () => {

    const [funcionarios, setFuncionarios] = useState<Funcionario[]>([]);
    const [funcionarioSeleccionado, setFuncionarioSeleccionado] = useState<Funcionario | null>(null);

    const [search, setSearch] = useState("");
    const [paginaActual, setPaginaActual] = useState(1);
    const itemsPorPagina = 5;

    const [seccion, setSeccion] = useState("funcionarios");

    const navigate = useNavigate();

    const [alerta, setAlerta] = useState<{
        tipo: "success" | "error";
        mensaje: string;
    } | null>(null);

    useEffect(() => {
        if (alerta) {
            const timer = setTimeout(() => {
                setAlerta(null);
            }, 3000);

            return () => clearTimeout(timer);
                }
            }, [alerta]);
            
    const role = getUserRole();

    const handleLogout = () => {
        logout();
        navigate("/");
    };

    useEffect(() => {
        cargarFuncionarios();
    }, []);

    const cargarFuncionarios = async () => {
        try {
            const data = await getFuncionarios();
            setFuncionarios(data);
        } catch (error) {
            console.error("Error cargando funcionarios:", error);
        }
    };

    const handleSave = async (funcionario: Funcionario) => {
        try {
            let nuevo: Funcionario;
            const dataToSend: any = { ...funcionario };

            if (!dataToSend.password) {
                delete dataToSend.password;
            }

            if (funcionarioSeleccionado) {
                nuevo = await updateFuncionario(funcionarioSeleccionado.id!, dataToSend);

                setFuncionarios(prev =>
                    prev.map(f =>
                        f.id === funcionarioSeleccionado.id ? nuevo : f
                    )
                );

                setAlerta({ tipo: "success", mensaje: "Funcionario actualizado correctamente" });

            } else {
                nuevo = await createFuncionario(dataToSend);
                setFuncionarios(prev => [...prev, nuevo]);

                setAlerta({ tipo: "success", mensaje: "Funcionario creado correctamente" });
            }

            setFuncionarioSeleccionado(null);

        } catch (error: any) {
            setAlerta({
                tipo: "error",
                mensaje: error.response?.data?.message || "Error al guardar"
            });
        }
    };

    const handleDelete = async (id?: number) => {
        if (!id) return;

        const confirmar = window.confirm("¿Seguro que deseas eliminar este funcionario?");
        if (!confirmar) return;

        try {
            await deleteFuncionario(id);
            setFuncionarios(prev => prev.filter(f => f.id !== id));

            setAlerta({
                tipo: "success",
                mensaje: "Funcionario eliminado correctamente"
            });

        } catch (error: any) {
            setAlerta({
                tipo: "error",
                mensaje: error.response?.data?.message || "Error al eliminar"
            });
        }
    };

    const handleEditar = (funcionario: Funcionario) => {
        setFuncionarioSeleccionado(funcionario);
    };

    const getNombreCompleto = (funcionario: Funcionario) => {
        return `
            ${funcionario.primerNombre}
            ${funcionario.segundoNombre ?? ""}
            ${funcionario.primerApellido}
            ${funcionario.segundoApellido ?? ""}
        `.replace(/\s+/g, " ").trim();
    };

    const funcionariosFiltrados = funcionarios.filter(f => {
        const texto = search.toLowerCase();

        return (
            `${f.primerNombre} ${f.primerApellido}`.toLowerCase().includes(texto) ||
            f.documento.includes(texto) ||
            f.numeroCelular.includes(texto)
        );
    });

    const indexInicio = (paginaActual - 1) * itemsPorPagina;
    const indexFin = indexInicio + itemsPorPagina;

    const funcionariosPaginados = funcionariosFiltrados.slice(indexInicio, indexFin);
    const totalPaginas = Math.ceil(funcionariosFiltrados.length / itemsPorPagina);

    return (
        <div className="layout">

            {/* SIDEBAR */}
            <aside className="sidebar">
                <h2>Panel</h2>

                <button onClick={() => setSeccion("funcionarios")}>
                    Funcionarios
                </button>

                <button onClick={() => setSeccion("usuarios")}>
                    Usuarios
                </button>

                <hr />

                <p style={{ fontSize: "0.8rem", color: "#aaa" }}>
                    Rol: {role}
                </p>

                <button onClick={handleLogout}>
                    Cerrar sesión
                </button>
            </aside>

            {/* CONTENIDO */}
            <main className="main">

                {/* ALERTA */}
                {alerta && (
                    <div style={{
                        marginBottom: "15px",
                        padding: "10px",
                        borderRadius: "8px",
                        display: "flex",
                        alignItems: "center",
                        gap: "8px",
                        background: alerta.tipo === "success" ? "#dcfce7" : "#fee2e2",
                        color: alerta.tipo === "success" ? "#166534" : "#991b1b"
                    }}>
                        {alerta.tipo === "success" ? "✔️" : "❌"} {alerta.mensaje}
                    </div>
                )}

                <div style={{
                    display: "flex",
                    justifyContent: "space-between",
                    alignItems: "center",
                    marginBottom: "20px"
                }}>
                    <h1 style={{ margin: 0 }}>Gestión de Funcionarios</h1>
                </div>

                {seccion === "funcionarios" && (
                    <>

                        {role === "ADMIN" && (
                            <div style={{
                                background: "white",
                                padding: "20px",
                                borderRadius: "10px",
                                border: "1px solid #e5e7eb",
                                marginBottom: "20px"
                            }}>
                                <FuncionarioForm
                                    key={funcionarioSeleccionado?.id || "new"} // 🔥 ESTO ES LA CLAVE
                                    onSave={handleSave}
                                    funcionarioSeleccionado={funcionarioSeleccionado}
                                    onCancel={() => setFuncionarioSeleccionado(null)}
                                />
                            </div>
                        )}

                        {/* BUSCADOR */}
                        <div style={{
                            display: "flex",
                            alignItems: "center",
                            border: "1px solid #e5e7eb",
                            borderRadius: "8px",
                            padding: "5px 10px",
                            marginBottom: "15px",
                            background: "white"
                        }}>
                            <Search size={18} style={{ marginRight: "8px", color: "#999" }} />

                            <input
                                style={{ border: "none", outline: "none", width: "100%" }}
                                placeholder="Buscar por nombre, documento o celular..."
                                value={search}
                                onChange={(e) => {
                                    setSearch(e.target.value);
                                    setPaginaActual(1);
                                }}
                            />
                        </div>

                        <p style={{ marginBottom: "10px", color: "#666" }}>
                            Mostrando {funcionariosPaginados.length} de {funcionariosFiltrados.length} resultados
                        </p>

                        {/* TABLA */}
                        <div style={{
                            background: "white",
                            borderRadius: "10px",
                            border: "1px solid #e5e7eb",
                            overflow: "hidden"
                        }}>
                            <table>
                                <thead>
                                    <tr>
                                        <th>Nombre</th>
                                        <th>Documento</th>
                                        <th>Correos</th>
                                        <th>Celular</th>
                                        {role === "ADMIN" && <th>Acciones</th>}
                                    </tr>
                                </thead>

                                <tbody>
                                {funcionariosPaginados.length === 0 ? (
                                    <tr>
                                    <td colSpan={5}>No hay resultados</td>
                                    </tr>
                                ) : (
                                    funcionariosPaginados.map(f => (
                                    <tr key={f.id} style={{ transition: "0.2s" }}>

                                        {/* NOMBRE */}
                                        <td style={{ fontWeight: "500" }}>
                                        {getNombreCompleto(f)}
                                        </td>

                                        {/* DOCUMENTO */}
                                        <td>
                                        {f.tipoDocumento} - {f.documento}
                                        </td>

                                        {/* CORREOS */}
                                        <td>
                                        <div style={{ fontSize: "0.95rem" }}>
                                            {f.correoInstitucional}
                                        </div>

                                        {f.correoPersonal && (
                                            <div style={{
                                            fontSize: "0.8rem",
                                            color: "#6b7280"
                                            }}>
                                            {f.correoPersonal}
                                            </div>
                                        )}
                                        </td>

                                        {/* CELULAR */}
                                        <td>
                                        {f.numeroCelular}
                                        </td>

                                        {/* ACCIONES */}
                                        {role === "ADMIN" && (
                                        <td style={{ display: "flex", gap: "10px" }}>
                                            <button
                                            style={{ background: "#2563eb" }}
                                            onClick={() => handleEditar(f)}
                                            >
                                            Editar
                                            </button>

                                            <button
                                            style={{ background: "#dc2626" }}
                                            onClick={() => handleDelete(f.id)}
                                            >
                                            Eliminar
                                            </button>
                                        </td>
                                        )}

                                    </tr>
                                    ))
                                )}
                                </tbody>
                            </table>
                        </div>

                        {/* PAGINACIÓN */}
                        <div style={{ marginTop: "15px" }}>
                            {Array.from({ length: totalPaginas }, (_, i) => (
                                <button
                                    key={i}
                                    onClick={() => setPaginaActual(i + 1)}
                                    style={{
                                        background: paginaActual === i + 1 ? "#39A900" : "#e5e7eb",
                                        color: paginaActual === i + 1 ? "white" : "#333"
                                    }}
                                >
                                    {i + 1}
                                </button>
                            ))}
                        </div>

                    </>
                )}

                {seccion === "usuarios" && role === "USER" && (() => {

                // Buscar usuario actual por correo (desde token)
                const correo = localStorage.getItem("correo"); // si luego lo guardas
                const usuario = funcionarios.find(f => f.correoInstitucional === correo) || funcionarios[0];

                return (
                    <div style={{
                        background: "white",
                        padding: "20px",
                        borderRadius: "10px",
                        border: "1px solid #e5e7eb",
                        maxWidth: "500px"
                    }}>
                        <h2 style={{ marginBottom: "15px" }}>Mi Perfil</h2>

                        <p><strong>Nombre:</strong> {usuario ? getNombreCompleto(usuario) : "—"}</p>

                        <p><strong>Correo institucional:</strong> {usuario?.correoInstitucional}</p>

                        <p><strong>Correo personal:</strong> {usuario?.correoPersonal || "No registrado"}</p>

                        <p><strong>Celular:</strong> {usuario?.numeroCelular}</p>

                        <p><strong>Documento:</strong> {usuario?.tipoDocumento} - {usuario?.documento}</p>

                        <hr style={{ margin: "15px 0" }} />

                        {/* CAMBIAR CONTRASEÑA */}
                        <h3>Cambiar contraseña</h3>

                        <input
                            type="password"
                            placeholder="Nueva contraseña"
                            style={{ width: "100%", marginTop: "10px" }}
                        />

                        <button style={{ marginTop: "10px", width: "100%" }}>
                            Actualizar contraseña
                        </button>
                    </div>
                );

            })()}

            </main>
        </div>
    );
};

export default FuncionariosPage;