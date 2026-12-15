# Run from the directory containing both CSV files.
sales <- read.csv("sales.csv")
ads <- read.csv("ads.csv")
stopifnot(identical(sales$year, 2025:2026), all(ads$starts > 0))

growth <- sales$units[2] / sales$units[1] - 1
cat(sprintf("Unit growth: %.2f%%\n", 100 * growth))

# Apply the same estimated pattern to both seasons for comparison.
allocate <- function(total) {
  first <- round(total * c(0.21, 0.43))
  c(first, total - sum(first))
}
units <- vapply(sales$units, allocate, numeric(3))
rownames(units) <- c("June", "July", "Aug to Sep 10")
colnames(units) <- c("2025 modeled", "2026 estimated")
stopifnot(all(colSums(units) == sales$units))
print(units)
set_price <- 240 + mean(c(80, 135))
print(data.frame(period = rownames(units), list_AZN = units[, 2] * set_price))
cat("2026 set value at list prices (AZN):", sum(units[, 2]) * set_price, "\n")

ads$cost_per_start <- round(ads$usd / ads$starts, 2)
print(ads)
cat(sprintf("Total: %d starts, USD %.2f, USD %.2f per start\n",
            sum(ads$starts), sum(ads$usd), sum(ads$usd) / sum(ads$starts)))

pdf("results.pdf", width = 9, height = 7)
par(mfrow = c(2, 1), mar = c(4, 5, 3, 1))
barplot(t(units), beside = TRUE, col = c("#8FAEBD", "#00796B"),
        legend.text = colnames(units), args.legend = list(x = "topleft", bty = "n", cex = 0.8),
        ylim = c(0, 85), ylab = "Loungers", main = "Seasonal allocation by period")
barplot(ads$cost_per_start, names.arg = ads$campaign, col = "#28516A",
        ylab = "USD", main = "Cost per conversation started")
dev.off()
