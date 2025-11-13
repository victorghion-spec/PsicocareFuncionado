-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 13/11/2025 às 03:53
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `psicocare`
--
CREATE DATABASE IF NOT EXISTS `psicocare` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `psicocare`;

-- --------------------------------------------------------

--
-- Estrutura para tabela `acompanhamentos`
--

CREATE TABLE `acompanhamentos` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `texto` text DEFAULT NULL,
  `qualidade_sono` tinyint(4) DEFAULT NULL,
  `humor` varchar(120) DEFAULT NULL,
  `data_hora` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `acompanhamentos`
--

INSERT INTO `acompanhamentos` (`id`, `id_usuario`, `texto`, `qualidade_sono`, `humor`, `data_hora`) VALUES
(1, 1, 'teste', 1, 'Triste', '2025-11-11 09:40:35'),
(2, 1, 'Dormi querendo cagar', 3, 'Irritado', '2025-11-11 11:15:09');

-- --------------------------------------------------------

--
-- Estrutura para tabela `administradores`
--

CREATE TABLE `administradores` (
  `id` int(11) NOT NULL,
  `nome` varchar(120) NOT NULL,
  `email` varchar(160) NOT NULL,
  `senha` varchar(200) NOT NULL,
  `data_criacao` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `administradores`
--

INSERT INTO `administradores` (`id`, `nome`, `email`, `senha`, `data_criacao`) VALUES
(1, 'Administrador', 'admin@psicocare.com', '$2b$10$WGyzMfgPJUG4mdXbU0.L4eE36F.eqQjajMiPJGLPlUhGy1XANmoxa', '2025-11-11 01:05:40');

-- --------------------------------------------------------

--
-- Estrutura para tabela `agendamentos`
--

CREATE TABLE `agendamentos` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `profissional_id` int(11) NOT NULL,
  `data_hora` datetime NOT NULL,
  `status` varchar(20) DEFAULT 'agendado',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `agendamentos`
--

INSERT INTO `agendamentos` (`id`, `usuario_id`, `profissional_id`, `data_hora`, `status`, `created_at`) VALUES
(9, 1, 1, '2025-11-12 20:30:00', 'agendado', '2025-11-12 20:47:01'),
(10, 3, 1, '2025-11-26 16:00:00', 'agendado', '2025-11-12 20:51:42');

-- --------------------------------------------------------

--
-- Estrutura para tabela `atendimentos`
--

CREATE TABLE `atendimentos` (
  `id` int(11) NOT NULL,
  `id_paciente` int(11) NOT NULL,
  `id_psicologo` int(11) NOT NULL,
  `data_inicio` datetime DEFAULT current_timestamp(),
  `status` enum('ativo','finalizado') DEFAULT 'ativo',
  `link_consulta` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `atendimentos`
--

INSERT INTO `atendimentos` (`id`, `id_paciente`, `id_psicologo`, `data_inicio`, `status`, `link_consulta`) VALUES
(1, 1, 1, '2025-11-11 01:18:32', 'ativo', NULL),
(2, 3, 1, '2025-11-11 09:43:53', 'ativo', NULL),
(3, 1, 2, '2025-11-12 09:44:18', 'ativo', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `avaliacoes`
--

CREATE TABLE `avaliacoes` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `profissional_id` int(11) NOT NULL,
  `id_agendamento` int(11) DEFAULT NULL,
  `nota` int(11) NOT NULL CHECK (`nota` >= 1 and `nota` <= 5),
  `comentario` text DEFAULT NULL,
  `data_hora` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `horarios_disponiveis`
--

CREATE TABLE `horarios_disponiveis` (
  `id` int(11) NOT NULL,
  `id_psicologo` int(11) NOT NULL,
  `dia_semana` tinyint(4) NOT NULL COMMENT '0=Domingo, 1=Segunda, ..., 6=Sábado',
  `hora_inicio` time NOT NULL,
  `hora_fim` time NOT NULL,
  `duracao_minutos` int(11) DEFAULT 60,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `notas_sessoes`
--

CREATE TABLE `notas_sessoes` (
  `id` int(11) NOT NULL,
  `id_psicologo` int(11) NOT NULL,
  `id_paciente` int(11) NOT NULL,
  `id_agendamento` int(11) DEFAULT NULL,
  `titulo` varchar(255) DEFAULT NULL,
  `conteudo` text NOT NULL,
  `data_sessao` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `pacientes`
--

CREATE TABLE `pacientes` (
  `id` int(11) NOT NULL,
  `nome` varchar(120) NOT NULL,
  `email` varchar(160) NOT NULL,
  `senha` varchar(200) NOT NULL,
  `idade` int(11) DEFAULT NULL,
  `genero` enum('masculino','feminino','outro') DEFAULT 'outro',
  `preferencia_comunicacao` enum('WhatsApp','Telegram','Discord') DEFAULT 'WhatsApp',
  `contato_preferido` varchar(160) DEFAULT NULL,
  `data_criacao` datetime DEFAULT current_timestamp(),
  `link_whatsapp` varchar(255) DEFAULT NULL,
  `link_telegram` varchar(255) DEFAULT NULL,
  `link_discord` varchar(255) DEFAULT NULL,
  `link_email` varchar(255) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `pacientes`
--

INSERT INTO `pacientes` (`id`, `nome`, `email`, `senha`, `idade`, `genero`, `preferencia_comunicacao`, `contato_preferido`, `data_criacao`, `link_whatsapp`, `link_telegram`, `link_discord`, `link_email`, `telefone`) VALUES
(1, 'Miguel Arcanjo ', 'miguel@gmail.com', '$2b$10$N0UBExmvXsplYJhPjGLy7umAiQY.GMBfUyW767VJE0G824Q/Dvbv6', NULL, 'outro', 'WhatsApp', '11999996665', '2025-11-11 01:10:42', '', '', '', '', ''),
(3, 'Ana victoria', 'ana@gmail.com', '$2b$10$2vS6dChPmLALOy3V1Y1W1uW4Dgct372sGm30of//0sjY/PrhnBLQC', NULL, 'outro', 'WhatsApp', '11986323456', '2025-11-11 09:42:34', NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `psicologos`
--

CREATE TABLE `psicologos` (
  `id` int(11) NOT NULL,
  `nome` varchar(120) NOT NULL,
  `email` varchar(160) NOT NULL,
  `senha` varchar(200) NOT NULL,
  `crp` varchar(50) DEFAULT NULL,
  `especializacoes` text DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `foto_perfil` varchar(255) DEFAULT NULL,
  `disponivel` tinyint(1) DEFAULT 0,
  `perfil_completo` tinyint(1) DEFAULT 0,
  `aprovado` tinyint(1) DEFAULT 1,
  `data_criacao` datetime DEFAULT current_timestamp(),
  `telefone` varchar(20) DEFAULT NULL,
  `redes_sociais` text DEFAULT NULL COMMENT 'JSON com links de redes sociais: {"instagram": "...", "linkedin": "...", "facebook": "...", "outros": [...]}'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `psicologos`
--

INSERT INTO `psicologos` (`id`, `nome`, `email`, `senha`, `crp`, `especializacoes`, `bio`, `foto_perfil`, `disponivel`, `perfil_completo`, `aprovado`, `data_criacao`, `telefone`, `redes_sociais`) VALUES
(1, 'Psicologo Top', 'psico@gmail.com', '$2b$10$KBcZFr/41vwHAoV85IGb6.tA3JzZd7dTPUXddF4HUJkes8hgX8HK.', '139834689163498', '[\"Ansiedade\",\"Depressão\",\"TCC\",\"Terapia Cognitivo-Comportamental\",\"Terap\"]', 'Psicólogo comortamental (TCC), ansiedade e', '', 1, 1, 1, '2025-11-11 01:11:43', NULL, '{\"instagram\":\"jujgdklufh\"}'),
(2, 'Psico3', 'psico2@gmail.com', '$2b$10$qyRsazsgz2IRUPxdu.ZsT.I.JgZa5nKRqaF4yOId9J1w11uMJ7fzq', '95789656', '[\"todas\"]', NULL, NULL, 1, 1, 1, '2025-11-11 11:18:25', 'tyhrth', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `solicitacoes`
--

CREATE TABLE `solicitacoes` (
  `id` int(11) NOT NULL,
  `id_paciente` int(11) NOT NULL,
  `id_psicologo` int(11) NOT NULL,
  `status` enum('pendente','aceita','recusada') DEFAULT 'pendente',
  `data_envio` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `solicitacoes`
--

INSERT INTO `solicitacoes` (`id`, `id_paciente`, `id_psicologo`, `status`, `data_envio`) VALUES
(1, 1, 1, 'aceita', '2025-11-11 01:12:00'),
(2, 3, 1, 'aceita', '2025-11-11 09:43:27'),
(3, 1, 2, 'aceita', '2025-11-12 09:43:46');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `acompanhamentos`
--
ALTER TABLE `acompanhamentos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_acomp_usuario` (`id_usuario`);

--
-- Índices de tabela `administradores`
--
ALTER TABLE `administradores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `agendamentos`
--
ALTER TABLE `agendamentos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_agend_usuario` (`usuario_id`),
  ADD KEY `fk_agend_prof` (`profissional_id`);

--
-- Índices de tabela `atendimentos`
--
ALTER TABLE `atendimentos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_atend_paciente` (`id_paciente`),
  ADD KEY `fk_atend_psicologo` (`id_psicologo`);

--
-- Índices de tabela `avaliacoes`
--
ALTER TABLE `avaliacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_avaliacao_usuario` (`usuario_id`),
  ADD KEY `fk_avaliacao_profissional` (`profissional_id`),
  ADD KEY `fk_avaliacao_agendamento` (`id_agendamento`);

--
-- Índices de tabela `horarios_disponiveis`
--
ALTER TABLE `horarios_disponiveis`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_psicologo_dia` (`id_psicologo`,`dia_semana`);

--
-- Índices de tabela `notas_sessoes`
--
ALTER TABLE `notas_sessoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_nota_psicologo` (`id_psicologo`),
  ADD KEY `fk_nota_paciente` (`id_paciente`),
  ADD KEY `fk_nota_agendamento` (`id_agendamento`);

--
-- Índices de tabela `pacientes`
--
ALTER TABLE `pacientes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `psicologos`
--
ALTER TABLE `psicologos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `solicitacoes`
--
ALTER TABLE `solicitacoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_solicitacao` (`id_paciente`,`id_psicologo`),
  ADD KEY `fk_solic_psicologo` (`id_psicologo`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `acompanhamentos`
--
ALTER TABLE `acompanhamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `administradores`
--
ALTER TABLE `administradores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `agendamentos`
--
ALTER TABLE `agendamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de tabela `atendimentos`
--
ALTER TABLE `atendimentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `avaliacoes`
--
ALTER TABLE `avaliacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `horarios_disponiveis`
--
ALTER TABLE `horarios_disponiveis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `notas_sessoes`
--
ALTER TABLE `notas_sessoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `pacientes`
--
ALTER TABLE `pacientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `psicologos`
--
ALTER TABLE `psicologos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `solicitacoes`
--
ALTER TABLE `solicitacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabela `acompanhamentos`
--
ALTER TABLE `acompanhamentos`
  ADD CONSTRAINT `fk_acomp_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `pacientes` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabela `agendamentos`
--
ALTER TABLE `agendamentos`
  ADD CONSTRAINT `fk_agend_prof` FOREIGN KEY (`profissional_id`) REFERENCES `psicologos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_agend_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `pacientes` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabela `atendimentos`
--
ALTER TABLE `atendimentos`
  ADD CONSTRAINT `fk_atend_paciente` FOREIGN KEY (`id_paciente`) REFERENCES `pacientes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_atend_psicologo` FOREIGN KEY (`id_psicologo`) REFERENCES `psicologos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabela `avaliacoes`
--
ALTER TABLE `avaliacoes`
  ADD CONSTRAINT `fk_avaliacao_agendamento` FOREIGN KEY (`id_agendamento`) REFERENCES `agendamentos` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_avaliacao_profissional` FOREIGN KEY (`profissional_id`) REFERENCES `psicologos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_avaliacao_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `pacientes` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabela `horarios_disponiveis`
--
ALTER TABLE `horarios_disponiveis`
  ADD CONSTRAINT `fk_horario_psicologo` FOREIGN KEY (`id_psicologo`) REFERENCES `psicologos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabela `notas_sessoes`
--
ALTER TABLE `notas_sessoes`
  ADD CONSTRAINT `fk_nota_agendamento` FOREIGN KEY (`id_agendamento`) REFERENCES `agendamentos` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_nota_paciente` FOREIGN KEY (`id_paciente`) REFERENCES `pacientes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_nota_psicologo` FOREIGN KEY (`id_psicologo`) REFERENCES `psicologos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabela `solicitacoes`
--
ALTER TABLE `solicitacoes`
  ADD CONSTRAINT `fk_solic_paciente` FOREIGN KEY (`id_paciente`) REFERENCES `pacientes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_solic_psicologo` FOREIGN KEY (`id_psicologo`) REFERENCES `psicologos` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

