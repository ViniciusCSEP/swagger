-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 03/09/2025 às 11:19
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
-- Banco de dados: `treinamento2`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `brazil_states`
--

CREATE TABLE `brazil_states` (
  `id` int(11) NOT NULL,
  `state` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `brazil_states`
--

INSERT INTO `brazil_states` (`id`, `state`) VALUES
(1, 'RS');

-- --------------------------------------------------------

--
-- Estrutura para tabela `consults`
--

CREATE TABLE `consults` (
  `id` int(11) NOT NULL,
  `reason` text DEFAULT NULL,
  `hour` time NOT NULL,
  `date` date NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `consults`
--

INSERT INTO `consults` (`id`, `reason`, `hour`, `date`, `patient_id`, `doctor_id`) VALUES
(1, 'Estou gripado', '14:00:00', '2025-09-30', 3, 5),
(3, 'Estou gripado', '14:20:00', '2025-09-30', 3, 5);

-- --------------------------------------------------------

--
-- Estrutura para tabela `doctors`
--

CREATE TABLE `doctors` (
  `id` int(11) NOT NULL,
  `especiality` varchar(225) NOT NULL,
  `start_hour` time NOT NULL,
  `end_hour` time NOT NULL,
  `break` time NOT NULL,
  `user_id` int(11) NOT NULL,
  `week_days` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`week_days`)),
  `professional_register` int(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `doctors`
--

INSERT INTO `doctors` (`id`, `especiality`, `start_hour`, `end_hour`, `break`, `user_id`, `week_days`, `professional_register`) VALUES
(1, 'Cardiologista', '08:00:00', '20:00:00', '01:20:00', 2, '[\"seg\",\"ter\"]', NULL),
(2, 'Cardiologista', '08:00:00', '20:00:00', '01:30:00', 2, '[\"seg\",\"ter\"]', NULL),
(3, 'Cardiologista', '08:00:00', '20:00:00', '01:20:00', 2, '[\"seg\",\"ter\"]', NULL),
(5, 'Cardiologista', '13:00:00', '20:00:00', '01:20:00', 2, '[\"seg\",\"qui\"]', NULL),
(7, 'Especialista', '20:00:00', '09:00:00', '00:30:00', 3, '[\"seg\"]', NULL),
(8, 'Especialista', '20:00:00', '09:00:00', '00:30:00', 3, '[\"seg\"]', NULL),
(9, 'Especialista', '20:00:00', '09:00:00', '00:30:00', 3, '[\"seg\"]', NULL),
(10, 'Especialista', '20:00:00', '09:00:00', '00:30:00', 3, '[\"seg\"]', NULL),
(11, 'string', '10:00:00', '12:00:00', '00:30:00', 3, '[\"seg\"]', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `medical_data`
--

CREATE TABLE `medical_data` (
  `id` int(11) NOT NULL,
  `presure_one` int(11) DEFAULT NULL,
  `presure_two` int(11) DEFAULT NULL,
  `glucose` int(11) DEFAULT NULL,
  `pain_level` int(11) DEFAULT NULL,
  `obsevation` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `medical_data`
--

INSERT INTO `medical_data` (`id`, `presure_one`, `presure_two`, `glucose`, `pain_level`, `obsevation`, `created_at`, `updated_at`, `user_id`) VALUES
(4, 12, 8, 79, 5, 'observação', '2025-09-01 12:13:48', '2025-09-01 12:13:48', 3);

-- --------------------------------------------------------

--
-- Estrutura para tabela `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(225) NOT NULL,
  `email` varchar(225) NOT NULL,
  `password` varchar(225) NOT NULL,
  `type` tinyint(4) NOT NULL,
  `cpf` int(11) NOT NULL,
  `phone` int(11) DEFAULT NULL,
  `city` varchar(225) DEFAULT NULL,
  `neigborhood` varchar(225) DEFAULT NULL,
  `street` varchar(225) DEFAULT NULL,
  `complement` varchar(225) DEFAULT NULL,
  `state_id` int(11) NOT NULL,
  `api_token` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `type`, `cpf`, `phone`, `city`, `neigborhood`, `street`, `complement`, `state_id`, `api_token`) VALUES
(2, 'Teste', 'teste@teste', '12345678', 2, 1234549879, NULL, 'Caxias do sul', 'São pelegrino', 'La salle', '1245', 1, NULL),
(3, 'Vinicius', 'teste2@gmail.com', '$2y$12$KDT49hbwhd2e3ItLhl5DCuuI.w4Vb5qSXC2p1Vd85ZwLhxaNDCVXm', 1, 1234567910, 549999999, 'Caxias do sul', NULL, 'Rua La Salle', 'complemento', 1, 'YOoTDwpK9aM7jh87vr6KoPLOPnw6UeRVErzxinwdrNbZAlvp5YMdkCNAIEpo');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `brazil_states`
--
ALTER TABLE `brazil_states`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_UNIQUE` (`id`);

--
-- Índices de tabela `consults`
--
ALTER TABLE `consults`
  ADD PRIMARY KEY (`id`,`patient_id`,`doctor_id`),
  ADD UNIQUE KEY `id_UNIQUE` (`id`),
  ADD KEY `fk_consults_users1_idx` (`patient_id`),
  ADD KEY `fk_consults_doctors1_idx` (`doctor_id`);

--
-- Índices de tabela `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`id`,`user_id`),
  ADD UNIQUE KEY `id_UNIQUE` (`id`),
  ADD KEY `fk_doctors_users1_idx` (`user_id`);

--
-- Índices de tabela `medical_data`
--
ALTER TABLE `medical_data`
  ADD PRIMARY KEY (`id`,`user_id`),
  ADD UNIQUE KEY `id_UNIQUE` (`id`),
  ADD KEY `fk_medical_data_users1_idx` (`user_id`);

--
-- Índices de tabela `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`,`state_id`),
  ADD UNIQUE KEY `id_UNIQUE` (`id`),
  ADD UNIQUE KEY `email_UNIQUE` (`email`),
  ADD UNIQUE KEY `cpf_UNIQUE` (`cpf`),
  ADD KEY `fk_users_brazil_states_idx` (`state_id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `brazil_states`
--
ALTER TABLE `brazil_states`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `consults`
--
ALTER TABLE `consults`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `doctors`
--
ALTER TABLE `doctors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de tabela `medical_data`
--
ALTER TABLE `medical_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `consults`
--
ALTER TABLE `consults`
  ADD CONSTRAINT `fk_consults_doctors1` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_consults_users1` FOREIGN KEY (`patient_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Restrições para tabelas `doctors`
--
ALTER TABLE `doctors`
  ADD CONSTRAINT `fk_doctors_users1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Restrições para tabelas `medical_data`
--
ALTER TABLE `medical_data`
  ADD CONSTRAINT `fk_medical_data_users1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Restrições para tabelas `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_brazil_states` FOREIGN KEY (`state_id`) REFERENCES `brazil_states` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
