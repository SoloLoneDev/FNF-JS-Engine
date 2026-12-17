# VSOmega Port — Etapa 2: perfis de entrada 4K/6K

**Data:** 2026-12-17  
**Branch:** `port/vsomega-input-profiles-4k-6k`  
**Base:** `3db1d1a7bfc99ffc99e3627f67fdd5c8de757505`

## Escopo implementado

### Persistência independente
- O perfil 4K continua armazenado em `ClientPrefs.keyBinds` e em `controls_v2.customControls`, preservando o formato legado.
- O perfil 6K foi adicionado como `ClientPrefs.sixKeyBinds`, com seis lanes e dois slots de tecla por lane.
- O 6K é persistido separadamente em `controls_v2.customSixKeyControls`.
- Saves antigos sem o campo 6K mantêm o default 6K; dados 6K com estrutura inválida são descartados sem sobrescrever o 4K.
- A lista de chaves do perfil 6K é validada para evitar que a mesma tecla esteja atribuída a mais de uma lane.

### Defaults 6K
Ordem de lanes alinhada ao layout VSOmega:
1. Left — A
2. Down — S
3. Right — D
4. Left 2 — J
5. Up — K
6. Right 2 — L

O segundo slot começa vazio (`NONE`).

### Integridade do reset 4K
- O snapshot de defaults 4K agora copia também os arrays internos de teclas; sem essa cópia profunda, editar um binding poderia alterar o próprio snapshot usado para restaurar os defaults.

### Interface de rebinding
- A tela de controles agora exibe as seis lanes 6K separadas das quatro entradas 4K.
- Ambos os slots podem ser reconfigurados com a interface existente.
- Duplicatas entre lanes 6K são removidas da atribuição anterior quando uma tecla é reassociada.
- Foram adicionadas ações para restaurar apenas o 4K, apenas o 6K ou ambos.

## Limites intencionais desta etapa

- Nenhuma ação 6K foi adicionada ao enum `Control` nem ao `Controls.hx`.
- Nenhuma alteração foi feita no roteamento de eventos do `PlayState`.
- O perfil 6K ainda não é selecionável/consumido pelo gameplay; isso pertence à etapa 3, que generalizará lane count, press/hold/release e hit detection.
- A tela atual mostra as duas listas de bindings simultaneamente; não há ainda seletor de perfil de gameplay.

## Verificação e status

**Implementação no repositório:** concluída para persistência e edição dos bindings.  
**Compilação/runtime:** ainda não verificados nesta execução. Não declarar o 6K funcional até compilar e testar no Windows/Haxe 4.3.7.

### Testes obrigatórios antes de considerar a etapa aprovada
1. Compilar o alvo desktop sem erros.
2. Abrir Options → Controls e confirmar que as listas 4K e 6K aparecem corretamente.
3. Rebind de cada uma das seis lanes, nos dois slots.
4. Atribuir uma tecla já usada por outra lane 6K e confirmar que a atribuição anterior é removida.
5. Restaurar somente 6K e confirmar que 4K permanece inalterado.
6. Restaurar somente 4K e confirmar que 6K permanece inalterado.
7. Restaurar ambos.
8. Salvar, fechar e reabrir; verificar persistência dos dois perfis.
9. Testar save antigo sem `customSixKeyControls`.
10. Testar dados 6K inválidos e confirmar fallback sem perda dos controles 4K.

## Gate para a etapa 3

Só iniciar a integração do roteador de gameplay depois de:
- revisão do diff;
- compilação bem-sucedida;
- testes manuais de rebinding/persistência acima;
- confirmação de que o 4K legado não sofreu regressão.

A etapa 3 deverá consumir um perfil selecionado por sessão/chart, criar arrays dimensionados pelo lane count e manter eventos de press/release sem atraso de polling. Não deverá usar `setKeyboardScheme()` para alternar perfis.
