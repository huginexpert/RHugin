rm(list = ls())
library(tools)

compilerID <- "vc17"

if(nchar(hugins <- Sys.getenv("RHUGIN_HUGINHOME"))) {
  HEDir <- dirname(hugins)
  hugins <- basename(hugins)
} else {
  HEDir <- file.path(Sys.getenv("PROGRAMFILES"), "Hugin Expert")
  HEDir <- file.path(dirname(HEDir), basename(HEDir))
  hugins <- list.files(HEDir)
}

hugins_raw <- hugins # store original folder names for logging
hugins <- strsplit(hugins, split = " ", fixed = TRUE)

isHugin <- vapply(hugins, function(u) toupper(u[1]) == "HUGIN", logical(1))
hugins <- hugins[isHugin]
hugins_raw <- hugins_raw[isHugin]

if(!length(hugins))
  stop("Hugin not found in ", HEDir)

# extract version.
# Selection examples: 1.2, 1.2.3, 12.13.14.15
get_ver <- function(u) {
  hit <- grep("^\\d+(?:\\.\\d+){1,3}$", u, perl = TRUE)
  if (length(hit)) u[hit[1]] else NA_character_
}
versions <- vapply(hugins, get_ver, character(1))

if (all(is.na(versions)))
  stop("Hugin installations found but could not parse version: ", paste(hugins_raw, collapse = ", "))

latest <- which.max(versions)
#DorR <- types == "Developer" || types == "Researcher"
#if(sum(DorR)) {
#  hugins <- hugins[DorR]
#  types <- types[DorR]
#}
# versions <- (sapply(hugins, function(u) u[2])) #OBS Change u[2] to u[3] if hugin is not found
#versions <- as.numeric(sapply(hugins, function(u) u[2])) #OBS Change u[2] to u[3] if hugin is not found
# latest <- which.max(versions)

hugin <- paste(hugins[[latest]], collapse = " ")
cat(paste("Using installation:", hugin,"\n"))
version <- versions[latest]
HuginCHDEDir <- file.path(HEDir, hugin, paste("HDE", version, "C", sep = ""))
HuginIncludeDir <- file.path(HuginCHDEDir, "Include")
dllName <- paste("hugin2", version, compilerID, "x64.dll", sep = "-")
HuginDll <- list.files(HuginCHDEDir, pattern = glob2rx(dllName),
                       recursive = TRUE, full.names = TRUE)

# accept any hugin2-<version>-*-x64.dll and use its real name instead.
if(!length(HuginDll)) {
  HuginDll <- list.files(HuginCHDEDir,
                         pattern = glob2rx(paste("hugin2", version, "*-x64.dll", sep = "-")),
                         recursive = TRUE, full.names = TRUE)
  if(length(HuginDll)) {
    # Debug builds carry a 'd' after the compiler tag (e.g. hugin2-8.9-vc10d-x64.dll);
    # prefer a release DLL and link the newest release compiler tag available.
    release <- HuginDll[!grepl("-vc[0-9]+d-", basename(HuginDll))]
    if(length(release))
      HuginDll <- release
    tags <- suppressWarnings(as.integer(sub("^.*-vc([0-9]+)-x64[.]dll$", "\\1",
                                            basename(HuginDll))))
    if(all(is.na(tags)))
      tags[] <- 0L
    HuginDll <- HuginDll[which.max(tags)]
    dllName <- basename(HuginDll[1])
    cat(paste("DLL", dllName, "found\n"))
  }
}

if(!length(HuginDll))
  stop("Hugin DLL matching '", dllName, "' not found under ", HuginCHDEDir)

HuginDllDir <- dirname(HuginDll)

if(dir.exists(d <- file.path("src", "HuginDll")))
  status <- unlink(d, recursive = TRUE)

status <- dir.create(d)
status <- file.copy(HuginDll, file.path(d, dllName))

if(file.exists(m <- file.path("src", "Makevars.win")))
  status <- file.remove(m)

cppflags <- paste("PKG_CPPFLAGS=-DH_DOUBLE -I\"",
                  HuginIncludeDir, "\"", sep = "")
pkglibs <- paste("PKG_LIBS=-L\"", file.path(getwd(), "src", "HuginDll"), "\"",
                 " -l", "\"", file_path_sans_ext(dllName), "\" ", "-lm -lz",
                 sep = "")

writeLines(c(cppflags, pkglibs), con = m)

zzz <- readLines(f <- file.path("R", "zzz.R"))

i <- grep("###ConfigureHuginVersionHere###", zzz)[1]
zzz[i] <- paste("      HuginVersion <- ",
                   "\"",
                   hugin,
                   "\"",
                   " ###ConfigureHuginVersionHere###",
                   sep = "")

i <- grep("###ConfigureHuginDirHere###", zzz)[1]
zzz[i] <- paste("      HuginInst <- ",
                   "\"",
                   file.path(HEDir, hugin),
                   "\" ",
                   "###ConfigureHuginDirHere###",
                   sep = "")

i <- grep("###ConfigureHuginDllDirHere###", zzz)[1]
zzz[i] <- paste("      HuginDllDir <- ",
                   "\"",
                   HuginDllDir,
                   "\" ",
                   "###ConfigureHuginDllDirHere###",
                   sep = "")

status <- file.remove(f)
writeLines(zzz, con = f)


