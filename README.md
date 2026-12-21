# SaveInCloud Updates

Repositório de distribuição de atualizações do SaveInCloud.

## Estado atual

- Versão-base registrada: **6.0.0**
- Canal: `stable`
- O aplicativo ainda **não consulta este repositório**.
- Nenhum instalador ou dado de acesso foi publicado aqui.

## Arquivos

- `version.json`: manifesto público consultado pelo futuro verificador de atualizações.
- `releases/`: pacotes ZIP de atualização, quando estiverem prontos.

## Formato do manifesto

```json
{
  "product": "SaveInCloud",
  "channel": "stable",
  "version": "6.0.0",
  "minimumVersion": "6.0.0",
  "mandatory": false,
  "releaseNotes": "Resumo da atualização",
  "packageUrl": "",
  "sha256": ""
}
```

## Publicação segura

1. Gerar e testar o pacote de atualização.
2. Publicar o pacote em uma GitHub Release.
3. Calcular o SHA-256 do pacote.
4. Atualizar `version.json` com a versão, URL da Release e SHA-256.
5. Testar a atualização em uma máquina de homologação antes de distribuir.

**Nunca publicar** senhas, arquivos de configuração de clientes, bancos de dados, tokens, certificados ou credenciais dos servidores.

## Importante

Este repositório é apenas a infraestrutura inicial. Para ativar atualizações automáticas, será necessário integrar ao executável do SaveInCloud um verificador e um atualizador separado, com validação de hash, backup e preservação dos dados locais.
