#' @title Add Missing Fields
#' @description This function adds the fields that this package needs but that may be missing from a data dictionary: variable type (`TYPE`), minimum value (`MIN`), and maximum value (`MAX`), as well as units (`UNITS`) and encoded values (`VALUES`), which dbGaP allows to be omitted when they do not apply.
#' @param DD.dict Data dictionary.
#' @param DS.data Data set. 
#' @return A data frame containing the updated data dictionary with missing fields added in, or NULL if any required pre-checks fail. 
#' @export
#' @details Even though MIN, MAX, and TYPE are not required by dbGaP, our package was created to use these variables in a series of other checks and awareness functions (e.g., render_report, values_check, etc.). MIN/MAX columns will be added as empty columns as dbGaP instructions state that the MIN and MAX should be the "logical" MIN/MAX for the data, not necessarily the observed MIN/MAX, which would be study and variable specific. TYPE will be inferred from the data set and data dictionary VALUES columns. Note however, that if the VALUES columns are not set up correctly, then this function can't properly infer the data TYPE from the data set and data dictionary.  If `UNITS` or `VALUES` is missing, it is added as an empty column (`UNITS` is placed before `VALUES`, which is kept as the last column of the data dictionary, as dbGaP requires).  
#' @importFrom tibble add_column
#' @import tibble
#' @examples
#' # Example
#' data(ExampleD)
#' DD.dict.updated <- add_missing_fields(DD.dict.D, DS.data.D)

add_missing_fields <- function(DD.dict, DS.data){

  DD.dict <- as_tibble(DD.dict)
  # Call required pre-check (must pass dimension/name check)
  r <-
    short_precheck(
      dict = DD.dict,
      data = DS.data
    )
  
  if (any(r$Status == "Failed")) {
    Function <- "dbGaPCheckup_required_field_check"
    Status <- "Failed"
    Message <- tibble(Function=r$Function, Message=r$Message)
    row <- grep("Failed", r$Status)
    Information <- r$Information[row]
    return_to_user <-
      lst(Note = "Pre-check failed.",
          Message = Message,
          Information = Information)
    print(return_to_user)
    return(NULL)
  } else {
    # Check for the package-level fields (TYPE, MIN, MAX)
    TYPE <- ('TYPE' %in% names(DD.dict))
    MIN <- ('MIN' %in% names(DD.dict))
    MAX <- ('MAX' %in% names(DD.dict))
    
    # Check for the dbGaP fields that are optional if not applicable (UNITS, VALUES)
    UNITS <- ('UNITS' %in% names(DD.dict))
    VALUES <- ('VALUES' %in% names(DD.dict))
    
    # Create named vector of all check values
    CHECK.required.fields <- unlist(lst(TYPE, MIN, MAX))
    
    # If everything is already present, there is nothing to add
    if (all(CHECK.required.fields) & UNITS & VALUES) {
      message("TYPE, MIN, MAX, UNITS, and VALUES are already present in the data dictionary; original data dictionary returned.")
      return(DD.dict)
    }
    
    DD.dict.updated <- DD.dict
    
    # Add VALUES (empty) if missing; dbGaP allows it to be omitted when no variable has encoded values
    if (!VALUES) DD.dict.updated <- add_column(DD.dict.updated, VALUES = NA_character_)
    
    # Add UNITS (empty) if missing, placed before VALUES so VALUES stays the last block of columns
    if (!UNITS) DD.dict.updated <- add_column(DD.dict.updated, UNITS = NA, .before = "VALUES")
    
    # Store VALUES column numbers now, so we can move them back to the end
    lastfirst <- which(names(DD.dict.updated)=="VALUES")
    lastlast <- ncol(DD.dict.updated)
    
    # Add whichever of MIN, MAX, and TYPE is missing (MIN/MAX as empty fields)
    if (!MIN) DD.dict.updated <- add_column(DD.dict.updated, MIN = NA)
    if (!MAX) DD.dict.updated <- add_column(DD.dict.updated, MAX = NA)
    if (!TYPE) DD.dict.updated <- add_column(DD.dict.updated, TYPE = NA)
    DD.dict.updated <- relocate(DD.dict.updated, all_of(lastfirst:lastlast), .after = last_col())
      
    # Temporarily remove any entries in the VALUES columns that are "INTEGERS", "DECIMALS", OR "STRINGS" 
    # (in case someone followed along with weird dbGaP data dict examples)
    col <- which(names(DD.dict.updated)=="VALUES")
    for (i in col:ncol(DD.dict.updated)){
      DD.dict.updated[i][DD.dict.updated[,i]=="INTEGERS" | 
                DD.dict.updated[,i]=="DECIMALS" |
                DD.dict.updated[,i]=="STRINGS" ] <- NA
    }
      
    # Infer type from the data 
    if (TYPE==FALSE) {
      #DD.dict <<- DD.dict %>% add_column(TYPE = NA)
      for (i in seq_along(DS.data)) {
        col.i <- DS.data %>% select(i) %>% pull()
        if ((inherits(col.i, "numeric") | 
            inherits(col.i, "integer")) &&
            int_check(col.i)==TRUE & 
            is.na(DD.dict.updated$VALUES[i])) {
          DD.dict.updated$TYPE[i] <- "integer"
        }
        if ((inherits(col.i, "numeric") | 
            inherits(col.i, "integer")) && 
            int_check(col.i)==TRUE & 
            !is.na(DD.dict.updated$VALUES[i])) {
          DD.dict.updated$TYPE[i] <- "integer, encoded value"
        }
        if ((inherits(col.i, "numeric") | 
            inherits(col.i, "integer")) && 
            int_check(col.i)==FALSE & 
            is.na(DD.dict.updated$VALUES[i])) {
          DD.dict.updated$TYPE[i] <- "decimal"
        }
        if ((inherits(col.i, "numeric") | 
            inherits(col.i, "integer")) && 
            int_check(col.i)==FALSE & 
            !is.na(DD.dict.updated$VALUES[i])) {
          DD.dict.updated$TYPE[i] <- "decimal, encoded value"
        }
        if (inherits(col.i, "character") & is.na(DD.dict.updated$VALUES[i])) {
          DD.dict.updated$TYPE[i] <- "string"
        }
        if (inherits(col.i, "character") & !is.na(DD.dict.updated$VALUES[i])) {
          DD.dict.updated$TYPE[i] <- "string, encoded value"
        }
      }
    } # End TYPE=false logic
    Message <- c("CORRECTED ERROR: not all required fields were present in the data dictionary. The missing fields (listed below) have now been added! TYPE was inferred from the data, and any missing MIN, MAX, UNITS, or VALUES fields have been added as empty fields.")
    Missing <- names(which(c(CHECK.required.fields, UNITS = UNITS, VALUES = VALUES) == FALSE))
  return_to_user <- lst(Message, Missing)
  print(return_to_user)
  return(DD.dict.updated)
  }
}