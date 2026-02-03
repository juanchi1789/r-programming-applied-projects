rm(list = ls())
set.seed(42)

df <- mtcars
df$model <- rownames(mtcars)

cat("Rows:", nrow(df), "Cols:", ncol(df), "\n")
print(head(df, 6))

op <- par(no.readonly = TRUE)
on.exit(par(op), add = TRUE)

par(mfrow = c(2, 2), mar = c(4, 4, 3, 1))
hist(df$mpg, col = "#4C78A8", border = "white", main = "MPG", xlab = "mpg")
hist(df$hp, col = "#F58518", border = "white", main = "HP", xlab = "hp")
plot(df$hp, df$mpg, pch = 16, col = "#54A24B",
     main = "HP vs MPG", xlab = "hp", ylab = "mpg")
abline(lm(mpg ~ hp, data = df), col = "black", lwd = 2)

cmat <- cor(df[, c("mpg", "disp", "hp", "wt", "qsec")])
image(
  1:ncol(cmat), 1:nrow(cmat), t(cmat[nrow(cmat):1, ]),
  axes = FALSE, col = colorRampPalette(c("#B2182B", "#F7F7F7", "#2166AC"))(50),
  main = "Correlación (subset)"
)
axis(1, at = 1:ncol(cmat), labels = colnames(cmat), las = 2, cex.axis = 0.9)
axis(2, at = 1:nrow(cmat), labels = rev(rownames(cmat)), las = 2, cex.axis = 0.9)
box()

cat("OK: análisis EDA mtcars finalizado.\n")

