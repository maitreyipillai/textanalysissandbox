# derive_measures.R -- paper measures from coded units (CEP, CSA, Uc, etc.)
files <- list.files("data/coded_interactive", pattern = "[.]csv$", full.names = TRUE)
if (!length(files)) stop("no coded CSVs in data/coded_interactive/")
d <- do.call(rbind, lapply(files, read.csv, stringsAsFactors = FALSE))

THEMES <- c("T1", "T2", "T3", "T4", "T5", "T6")
for (k in c(THEMES, "RR", "confidence")) d[[k]] <- as.integer(d[[k]])
stopifnot(!anyNA(d[THEMES]), all(unlist(d[THEMES]) %in% 0:3),
          all(d$RR %in% 0:1), all(d$confidence %in% 1:3))
if (any(d$RR == 1 & d$T4 > 0)) stop("RR = 1 with T4 > 0 violates Rule 1")

# derived indicators (Appendix A)
d$CEP <- as.integer(d$T1 >= 1 | d$T3 >= 1 | d$T5 >= 1)
d$CSA <- as.integer(d$T4 >= 2)
d$mandate_status <- ifelse(d$CEP == 0, "NA", ifelse(d$CSA == 1, "Cc", "Uc"))
d$review_flag <- ifelse(d$confidence == 1 | d$RR == 1, "Yes", "No")
# robustness versions
d$CEP2 <- as.integer(d$T1 >= 2 | d$T3 >= 2 | d$T5 >= 2)
d$CSA3 <- as.integer(d$T4 == 3)

rate <- function(cep, csa) {
  n <- sum(cep == 1)
  if (n == 0) NA_real_ else sum(cep == 1 & csa == 0) / n
}
agg <- do.call(rbind, lapply(split(d, d$doc_id), function(g) {
  n_cep <- sum(g$CEP == 1); n_uc <- sum(g$mandate_status == "Uc")
  n_t4 <- sum(g$T4 >= 1)
  data.frame(
    doc_id = g$doc_id[1], country = g$country[1],
    n_units = nrow(g), n_cep = n_cep, n_uc = n_uc,
    uc_rate = rate(g$CEP, g$CSA),
    uc_rate_cep2 = rate(g$CEP2, g$CSA),
    uc_rate_csa3 = rate(g$CEP, g$CSA3),
    silent_share = if (n_uc) sum(g$mandate_status == "Uc" & g$T4 == 0) / n_uc else NA_real_,
    cheap_talk_share = if (n_uc) sum(g$mandate_status == "Uc" & g$T4 == 1) / n_uc else NA_real_,
    rights_density = mean(g$T4 >= 1),
    standalone_rights = mean(g$T4 >= 1 & g$CEP == 0),
    attachment_share = if (n_t4) sum(g$T4 >= 1 & g$CEP == 1 & g$CSA == 1) / n_t4 else NA_real_,
    rr_share = mean(g$RR == 1),
    review_rate = mean(g$review_flag == "Yes"))
}))
z <- function(x) if (sum(!is.na(x)) < 3 || sd(x, na.rm = TRUE) == 0)
  rep(NA_real_, length(x)) else as.numeric(scale(x))
agg$symbolic_gap <- z(agg$rights_density) - z(1 - agg$uc_rate)

dir.create("output", showWarnings = FALSE)
write.csv(d, "output/coded_paragraphs_derived.csv", row.names = FALSE)
write.csv(agg, "output/document_measures.csv", row.names = FALSE)
write.csv(d[d$review_flag == "Yes", ], "output/review_queue.csv", row.names = FALSE)
print(agg, row.names = FALSE)
