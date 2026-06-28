# Domínio

Glossário curto dos termos usados no Caduceus. A linguagem segue a do Hermes (a aplicação principal).

- **Cliente** (`Organization`): organização que recebe equipamentos e possui veículos.
- **Veículo** (`Vehicle`): veículo de um cliente, onde os dispositivos são instalados.
- **Dispositivo** (`Device`): hardware de rastreamento, identificado pelo IMEI (`unique_id`). É
  enviado ao cliente e depois instalado em um veículo.
- **Técnico** (`Technician`): pessoa que realiza a instalação do dispositivo no veículo.
- **Envio** (`Shipment`): registro do envio de equipamentos ao cliente (ou ao técnico) antes da
  instalação.
- **Instalação** (`Installation`): registro de um técnico colocando um dispositivo em um veículo, em
  uma **função**.
- **Função** (`role`): o que o dispositivo passa a ser responsável no veículo. Dois valores:
  - `position`: posições (GPS) do veículo.
  - `identifier`: identificação do motorista.
