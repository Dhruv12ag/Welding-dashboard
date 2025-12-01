-- CreateTable
CREATE TABLE `machines` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(191) NOT NULL,
    `model` VARCHAR(191) NULL,
    `location` VARCHAR(191) NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'active',
    `maxCurrent` DOUBLE NULL DEFAULT 200,
    `maxVoltage` DOUBLE NULL DEFAULT 40,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `live_readings` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `machineId` INTEGER NOT NULL,
    `currentValue` DOUBLE NOT NULL,
    `voltageValue` DOUBLE NULL,
    `temperatureValue` DOUBLE NULL,
    `timestamp` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `alerts` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `machineId` INTEGER NOT NULL,
    `parameter` VARCHAR(191) NOT NULL,
    `actualValue` DOUBLE NOT NULL,
    `thresholdValue` DOUBLE NOT NULL,
    `severity` VARCHAR(191) NOT NULL DEFAULT 'medium',
    `status` VARCHAR(191) NOT NULL DEFAULT 'active',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `resolvedAt` DATETIME(3) NULL,
    `durationMs` BIGINT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `threshold_breaches` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `machineId` INTEGER NOT NULL,
    `parameter` VARCHAR(191) NOT NULL,
    `breachCount` INTEGER NOT NULL DEFAULT 0,
    `normalCount` INTEGER NOT NULL DEFAULT 0,
    `lastReading` DOUBLE NOT NULL,
    `lastBreachAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `activeAlertId` BIGINT NULL,

    UNIQUE INDEX `threshold_breaches_machineId_parameter_key`(`machineId`, `parameter`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `live_readings` ADD CONSTRAINT `live_readings_machineId_fkey` FOREIGN KEY (`machineId`) REFERENCES `machines`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `alerts` ADD CONSTRAINT `alerts_machineId_fkey` FOREIGN KEY (`machineId`) REFERENCES `machines`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `threshold_breaches` ADD CONSTRAINT `threshold_breaches_machineId_fkey` FOREIGN KEY (`machineId`) REFERENCES `machines`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;
