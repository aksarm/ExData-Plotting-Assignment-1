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

## plot1.R ----

# 1) Veriyi oku ve haz??rla
data <- read.table("household_power_consumption.txt",
                   header = TRUE,
                   sep = ";",
                   na.strings = "?",
                   stringsAsFactors = FALSE)
data$Date <- as.Date(data$Date, format = "%d/%m/%Y")
sub <- subset(data, Date >= as.Date("2007-02-01") &
                Date <= as.Date("2007-02-02"))

# 2) PNG cihaz??n?? a??
png("plot1.png", width = 480, height = 480)

# 3) Histogram ??iz
hist(sub$Global_active_power,
     col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")

# 4) Cihaz?? kapat
dev.off()