// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import "forge-std/Test.sol";
import "../src/ProfileRegistry.sol";

contract ProfileRegistryTest is Test {
    ProfileRegistry public registry;

    // O setUp roda antes de cada teste. Ele "instala" o contrato na rede de teste.
    function setUp() public {
        registry = new ProfileRegistry();
    }

    // Teste para verificar se o nome é salvo e recuperado corretamente
    function test_SetAndGetProfile() public {
        // Simulamos o endereço da sua carteira
        address user = address(0x123);
        
        // O comando 'vm.prank' diz ao Foundry: "A próxima chamada será feita por este endereço"
        vm.prank(user);
        registry.setProfile("Kira");

        // Verificamos se o nome salvo para o 'user' é realmente "Kira"
        assertEq(registry.getProfile(user), "Kira");
    }

    // Teste de segurança: O contrato deve impedir nomes vazios
    function test_FailOnEmptyName() public {
        vm.expectRevert("Name cannot be empty");
        registry.setProfile("");
    }
}