x <- DataTidyACSSinghania::data_tidy_singhania
stopifnot(identical(names(x), c("SubjectID", "VisitType", "gsva", "gsea", "drs")),
          nrow(x) == 321L, is.character(x$SubjectID), is.character(x$VisitType),
          length(unique(x$SubjectID)) == 144L,
          all(x$VisitType %in% c("D0", "D180", "D360", "D540", "D720")),
          !anyDuplicated(x[1:2]), !anyNA(x),
          all(vapply(x[3:5], is.double, logical(1))),
          all(vapply(x, function(col) is.null(attributes(col)), logical(1))),
          identical(row.names(x), as.character(seq_len(nrow(x)))))
