import { Navigate } from "react-router-dom";
import { getToken, isTokenExpired, logout } from "../services/authService";

const ProtectedRoute = ({ children }: any) => {

    const token = getToken();

    // No hay token
    if (!token) {
        return <Navigate to="/" />;
    }

    // Token expirado
    if (isTokenExpired()) {
        logout(); // limpia storage
        return <Navigate to="/" />;
    }

    // Todo OK
    return children;
};

export default ProtectedRoute;