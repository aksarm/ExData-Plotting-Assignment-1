data <- read.table("household_power_consumption.txt",
                   header = TRUE,
                   sep = ";",
                   na.strings = "?",
                   stringsAsFactors = FALSE)


data$Date <- as.Date(data$Date, format = "%d/%m/%Y")


sub <- subset(data, Date >= as.Date("2007-02-01") &
                Date <= as.Date("2007-02-02"))


sub$datetime <- as.POSIXct(paste(sub$Date, sub$Time),
                           format = "%Y-%m-%d %H:%M:%S")

## plot4.R ----

data <- read.table("household_power_consumption.txt",
                   header = TRUE,
                   sep = ";",
                   na.strings = "?",
                   stringsAsFactors = FALSE)
data$Date <- as.Date(data$Date, format = "%d/%m/%Y")
sub <- subset(data, Date >= as.Date("2007-02-01") &
                Date <= as.Date("2007-02-02"))
sub$datetime <- as.POSIXct(paste(sub$Date, sub$Time),
                           format = "%Y-%m-%d %H:%M:%S")

png("plot4.png", width = 480, height = 480)

par(mfrow = c(2, 2))

## 1. panel: Global Active Power
plot(sub$datetime, sub$Global_active_power,
     type = "l",
     xlab = "",
     ylab = "Global Active Power")

## 2. panel: Voltage
plot(sub$datetime, sub$Voltage,
     type = "l",
     xlab = "datetime",
     ylab = "Voltage")

## 3. panel: Sub metering
plot(sub$datetime, sub$Sub_metering_1,
     type = "l",
     xlab = "",
     ylab = "Energy sub metering")
lines(sub$datetime, sub$Sub_metering_2, col = "red")
lines(sub$datetime, sub$Sub_metering_3, col = "blue")
legend("topright",
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"),
       lty = 1,
       bty = "n")  # kutu yok

## 4. panel: Global Reactive Power
plot(sub$datetime, sub$Global_reactive_power,
     type = "l",
     xlab = "datetime",
     ylab = "Global Reactive Power")

dev.off()
