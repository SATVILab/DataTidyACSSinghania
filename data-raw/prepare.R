# Only the reviewed original input may go into the public archive.
raw_dir <- projr::projr_path_get("raw-scores", format = "absolute")
filename <- "singhania20scores.RData"
stopifnot(identical(list.files(raw_dir, all.files = TRUE, no.. = TRUE), filename),
          identical(digest::digest(file = file.path(raw_dir, filename), algo = "sha256"),
                    "67c5fe5c669fcdd17789d449ef0f4ff1f37d0cd528b983877d7f2f200f2ab159"))
# Repackage supplied scores. No scores are estimated here.
input <- new.env(parent = emptyenv())
path <- projr::projr_path_get("raw-scores", "singhania20scores.RData",
                             create = FALSE, format = "absolute")
stopifnot(identical(load(path, envir = input), "scores"))
s <- input$scores
stopifnot(identical(names(s), c("samplePID", "singhania20gsva",
                                "singhania20ssgsea", "singhania20DRS")),
          all(grepl("^[0-9]{6}_(D000|D180|D360|D540|D720|DIC)$", s$samplePID)))
visit <- sub("^.*_", "", s$samplePID)
data_tidy_singhania <- tibble::tibble(
  SubjectID = sub("_.*", "", s$samplePID),
  VisitType = ifelse(visit == "D000", "D0", visit),
  gsva = s$singhania20gsva,
  gsea = s$singhania20ssgsea,
  drs = s$singhania20DRS[["singhania20DRS"]]
)[visit != "DIC", ]
stopifnot(sum(visit == "DIC") == 1L, nrow(data_tidy_singhania) == 321L,
          !anyNA(data_tidy_singhania),
          !anyDuplicated(data_tidy_singhania[1:2]))
save(data_tidy_singhania, compress = "xz", version = 2,
     file = projr::projr_path_get("data", "data_tidy_singhania.rda",
                                  format = "absolute"))
