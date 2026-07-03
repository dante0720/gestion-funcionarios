package com.example.demo.service;

import com.example.demo.model.Funcionario;
import com.example.demo.repository.FuncionarioRepository;
import org.springframework.stereotype.Service;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.util.List;
import java.util.Optional;

@Service
public class FuncionarioService {

    private final FuncionarioRepository repository;
    private final PasswordEncoder passwordEncoder;

    public FuncionarioService(
            FuncionarioRepository repository,
            PasswordEncoder passwordEncoder
    ) {
        this.repository = repository;
        this.passwordEncoder = passwordEncoder;
    }

    public Funcionario guardar(Funcionario funcionario) {

        Optional<Funcionario> existente = repository.findByDocumento(funcionario.getDocumento());

        if (existente.isPresent()) {
            throw new RuntimeException("Ya existe un funcionario con el documento: " + funcionario.getDocumento());
        }

        if (repository.findByCorreoInstitucional(funcionario.getCorreoInstitucional()).isPresent()) {
            throw new RuntimeException("El correo institucional ya está registrado");
        }

        return repository.save(funcionario);
    }

    public List<Funcionario> listar() {
        return repository.findAll();
    }

    public Optional<Funcionario> buscarPorId(Long id) {
        return repository.findById(id);
    }

    public Optional<Funcionario> buscarPorDocumento(String documento) {
        return repository.findByDocumento(documento);
    }

    public Optional<Funcionario> actualizar(Long id, Funcionario datos) {
        return repository.findById(id).map(f -> {

            if (datos.getPrimerNombre() != null)
                f.setPrimerNombre(datos.getPrimerNombre());

            if (datos.getSegundoNombre() != null)
                f.setSegundoNombre(datos.getSegundoNombre());

            if (datos.getPrimerApellido() != null)
                f.setPrimerApellido(datos.getPrimerApellido());

            if (datos.getSegundoApellido() != null)
                f.setSegundoApellido(datos.getSegundoApellido());

            if (datos.getCorreoInstitucional() != null)
                f.setCorreoInstitucional(datos.getCorreoInstitucional());

            if (datos.getCorreoPersonal() != null)
                f.setCorreoPersonal(datos.getCorreoPersonal());

            if (datos.getNumeroCelular() != null)
                f.setNumeroCelular(datos.getNumeroCelular());

            if (datos.getDocumento() != null)
                f.setDocumento(datos.getDocumento());

            if (datos.getTipoDocumento() != null)
                f.setTipoDocumento(datos.getTipoDocumento());

            // PASSWORD CORRECTO
            if (datos.getPassword() != null && !datos.getPassword().isEmpty()) {
                f.setPassword(passwordEncoder.encode(datos.getPassword()));
            }

            return repository.save(f);
        });
    }

    public boolean existePorId(Long id) {
        return repository.existsById(id);
    }

    public void eliminar(Long id) {
        if (!repository.existsById(id)) {
            throw new RuntimeException("Funcionario no encontrado con id " + id);
        }
        repository.deleteById(id);
    }
}