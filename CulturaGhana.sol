// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title CulturaGhana
 * @dev Registro de elasticidad de almidones y procesos de fermentacion de maiz.
 * Serie: Sabores de Africa (8/54)
 */
contract CulturaGhana {

    struct Plato {
        string nombre;
        string ingredientes;
        string preparacion;
        uint256 nivelElasticidad;  // Escala de rebote del Fufu (1-10)
        uint256 diasFermentacion;  // Critico para Kenkey y Banku
        bool usaAceitePalma;       // Base lipidica roja tradicional
        uint256 likes;
        uint256 dislikes;
    }

    mapping(uint256 => Plato) public registroCulinario;
    uint256 public totalRegistros;
    address public owner;

    constructor() {
        owner = msg.sender;
        // Inauguramos con el Fufu con Sopa Ligera
        registrarPlato(
            "Fufu con Light Soup", 
            "Yuca, platano macho, carne de cabra, tomate, chiles.",
            "Machacar yuca y platano cocidos hasta lograr una masa elastica. Servir en caldo de tomate.",
            10, 
            0, 
            false
        );
    }

    function registrarPlato(
        string memory _nombre, 
        string memory _ingredientes,
        string memory _preparacion,
        uint256 _elasticidad, 
        uint256 _fermentacion,
        bool _palma
    ) public {
        require(bytes(_nombre).length > 0, "Nombre requerido");
        require(_elasticidad <= 10, "Escala elasticidad: 1 a 10");

        totalRegistros++;
        registroCulinario[totalRegistros] = Plato({
            nombre: _nombre,
            ingredientes: _ingredientes,
            preparacion: _preparacion,
            nivelElasticidad: _elasticidad,
            diasFermentacion: _fermentacion,
            usaAceitePalma: _palma,
            likes: 0,
            dislikes: 0
        });
    }

    function darLike(uint256 _id) public {
        require(_id > 0 && _id <= totalRegistros, "ID invalido");
        registroCulinario[_id].likes++;
    }

    function darDislike(uint256 _id) public {
        require(_id > 0 && _id <= totalRegistros, "ID invalido");
        registroCulinario[_id].dislikes++;
    }

    function consultarPlato(uint256 _id) public view returns (
        string memory nombre,
        uint256 elasticidad,
        uint256 fermentacion,
        bool palma,
        uint256 likes
    ) {
        require(_id > 0 && _id <= totalRegistros, "ID inexistente");
        Plato storage p = registroCulinario[_id];
        return (p.nombre, p.nivelElasticidad, p.diasFermentacion, p.usaAceitePalma, p.likes);
    }
}
