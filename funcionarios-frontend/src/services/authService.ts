import axios from "axios";

const API_URL = "http://localhost:8080/auth";

    export const getUserRole = () => {
        const token = localStorage.getItem("token");

        if (!token) return null;

        try {
            const payload = JSON.parse(atob(token.split(".")[1]));
            return payload.role;
        } catch {
            return null;
        }
    };

    export const login = async (correo: string, password: string) => {
        const response = await axios.post(`${API_URL}/login`, {
            correoInstitucional: correo,
            password: password,
        });

        const data = response.data;

        // GUARDAR TOKEN
        saveToken(data.token);

        // GUARDAR CORREO (AQUÍ VA)
        localStorage.setItem("correo", correo);

        return data;
    };

    // Guardar token + expiración
    export const saveToken = (token: string) => {
    localStorage.setItem("token", token);

    const expiresAt = Date.now() + 1000 * 60 * 60 * 24;
    localStorage.setItem("expiresAt", expiresAt.toString());
    };

    // Obtener token
    export const getToken = () => {
    return localStorage.getItem("token");
    };

    // Validar expiración
    export const isTokenExpired = () => {
    const exp = localStorage.getItem("expiresAt");

    if (!exp) return true;

    return Date.now() > Number(exp);
    };

    // Logout limpio
    export const logout = () => {
    localStorage.removeItem("token");
    localStorage.removeItem("expiresAt");
};