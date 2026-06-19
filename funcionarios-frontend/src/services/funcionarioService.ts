import axiosInstance from "./axiosConfig";
import type { Funcionario } from "../types/Funcionario";

const API_URL = "/api/funcionarios";

// Obtener todos
export const getFuncionarios = async (): Promise<Funcionario[]> => {
    const response = await axiosInstance.get(API_URL);
    return response.data;
};

// Crear
export const createFuncionario = async (
    funcionario: Funcionario
): Promise<Funcionario> => {
    const response = await axiosInstance.post(API_URL, funcionario);
    return response.data;
};

// Eliminar
export const deleteFuncionario = async (id: number): Promise<void> => {
    await axiosInstance.delete(`${API_URL}/${id}`);
};

// Actualizar
export const updateFuncionario = async (
    id: number,
    funcionario: Funcionario
): Promise<Funcionario> => {
    const response = await axiosInstance.put(`${API_URL}/${id}`, funcionario);
    return response.data;
};