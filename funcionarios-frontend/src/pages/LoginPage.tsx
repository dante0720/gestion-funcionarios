import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { login } from "../services/authService";
import { Eye, EyeOff } from "lucide-react";

const LoginPage = () => {

    const [showPassword, setShowPassword] = useState(false);

    const [correo, setCorreo] = useState("");
    const [password, setPassword] = useState("");

    const navigate = useNavigate();

    const handleLogin = async () => {
        try {
        await login(correo, password);
        navigate("/funcionarios");
        } catch (error) {
        console.error("Error en login:", error);
        alert("Credenciales incorrectas");
        }
    };

    return (
        <div className="login-container">

        <div className="login-box">

            {/* LOGO */}
            <img 
            src="/img/logo-sena.png" 
            alt="SENA" 
            style={{ width: "120px", marginBottom: "20px" }} 
            />

            {/* TÍTULO */}
            <h2 style={{ marginBottom: "20px" }}>
            Iniciar Sesión
            </h2>

            {/* INPUT CORREO */}
            <input
            type="text"
            placeholder="Correo institucional"
            value={correo}
            onChange={(e) => setCorreo(e.target.value)}
            />

            {/* INPUT PASSWORD */}
            <div style={{ position: "relative" }}>
    
                <input
                    type={showPassword ? "text" : "password"}
                    placeholder="Contraseña"
                    value={password}
                    onChange={(e) => setPassword(e.target.value)}
                    style={{
                        width: "100%",
                        padding: "10px 40px 10px 10px", // espacio para el icono
                    }}
                />

                {/* 👁 ICONO */}
                <button
                    type="button"
                    onClick={() => setShowPassword(!showPassword)}
                    style={{
                        position: "absolute",
                        right: "10px",
                        top: "50%",
                        transform: "translateY(-50%)",
                        background: "none",
                        border: "none",
                        cursor: "pointer",
                        color: "#6b7280",
                        transition: "0.2s" 
                    }}
                    onMouseEnter={(e) => (e.currentTarget.style.color = "#111")} 
                    onMouseLeave={(e) => (e.currentTarget.style.color = "#6b7280")} 
                >
                    {showPassword ? <EyeOff size={18} /> : <Eye size={18} />}
                </button>

            </div>

            <p
                style={{
                    marginTop: "10px",
                    fontSize: "0.85rem",
                    color: "#39A900",
                    cursor: "pointer",
                    textDecoration: "none"
                }}
                onMouseEnter={(e) => e.currentTarget.style.textDecoration = "underline"}
                onMouseLeave={(e) => e.currentTarget.style.textDecoration = "none"}
                >
                ¿Olvidaste tu contraseña?
            </p>

            {/* BOTÓN */}
            <button 
            style={{ width: "100%", marginTop: "10px" }}
            onClick={handleLogin}
            >
            Ingresar
            </button>

        </div>

        </div>
    );
};

export default LoginPage;