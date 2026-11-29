# create my packages.json for friendly.r-universe.dev
library(glue)

base <- "https://github.com/friendly/"

package <- c("heplots", 
    "candisc", 
    "mvinfluence", 
    "VisCollin",
    "genridge", 
    "matlib", 
    "HistData", 
    "vcdExtra",
    "nestedLogit",
    "ggbiplot",
    "Guerry",
    "WordPools",
    "twoway",
    "gellipsoid",
    "colorize",
    "ggCheysson",
    "CASIdata",
    "ggmosaic2"
             )
url <- glue::glue("{base}{package}")

df <- data.frame(package, url) |> print()

# add Lahman
df <- rbind(df,
            c("Lahman", "https://github.com/cdalzell/Lahman"))

# added later, after Lahman (keeps the order in packages.json)
later <- c("ggsprings", "milestoneR")
df <- rbind(df, data.frame(package = later, url = glue::glue("{base}{later}")))


jsonlite::write_json(df, 'packages.json', pretty = TRUE)
