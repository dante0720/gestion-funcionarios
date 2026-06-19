import axios from "axios";
import { getToken, logout, isTokenExpired } from "./authService";

const axiosInstance = axios.create({
    baseURL: "http://localhost:8080",
});

// 🔐 REQUEST INTERCEPTOR
axiosInstance.interceptors.request.use((config) => {
    const token = getToken();

    // 🔥 VALIDACIÓN DE EXPIRACIÓN
    if (isTokenExpired()) {
        logout();
        window.location.href = "/";
        return Promise.reject("Token expirado");
    }

    if (token) {
        config.headers.Authorization = `Bearer ${token}`;
    }

    return config;
});

// 🔴 RESPONSE INTERCEPTOR
axiosInstance.interceptors.response.use(
    (res) => res,
    (error) => {

        const status = error.response?.status;

        if (status === 401) {
            logout();
            window.location.href = "/";
        }

        if (status === 403) {
            alert("No tienes permisos");
        }

        if (status === 500) {
            alert("Error del servidor");
        }

        return Promise.reject(error);
    }
);

export default axiosInstance;