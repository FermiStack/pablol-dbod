block-level on error undo, throw.
using Progress.Lang.AppError.
using Pablol.DBOD.*.
class Pablol.DBOD.Database:
    define public property Index        as integer   no-undo get. private set.
    define public property Collation    as character no-undo get. private set.
    define public property LogicalName  as character no-undo get. private set.
    define public property PhysicalName as character no-undo get. private set.
    define public property RemoteHost   as character no-undo get. private set.
    define public property Version      as character no-undo get. private set.
    define public property Parameters   as character no-undo get. private set.
    define public property Restrictions as character no-undo get. private set.
    define public property TaskId       as integer   no-undo get. private set.
    define public property CodePage     as character no-undo get. private set.
    define public property Type         as character no-undo get. private set.

    constructor Database(
        input nr-index-par as integer
    ):
        SetByIndex(nr-index-par).
    end constructor.

    constructor Database(
        input ds-logical-name-par as character
    ):
        SetByName(ds-logical-name-par).
    end constructor.

    method public Database SetByIndex(
        input nr-index-par as integer
    ):
        if num-dbs = 0
        then undo, throw new AppError("No connected databases found.", -1).

        if nr-index-par < 1 or nr-index-par > num-dbs
        then undo, throw new AppError("Invalid database index: " + string(nr-index-par), -1).

        assign this-object:Index        = nr-index-par
               this-object:Collation    = dbcollation(nr-index-par)
               this-object:LogicalName  = ldbname(nr-index-par)
               this-object:PhysicalName = pdbname(nr-index-par)
               this-object:RemoteHost   = db-remote-host(nr-index-par)
               this-object:Version      = dbversion(nr-index-par)
               this-object:Parameters   = dbparam(nr-index-par)
               this-object:Restrictions = dbrestrictions(nr-index-par)
               this-object:TaskId       = dbtaskid(nr-index-par)
               this-object:CodePage     = dbcodepage(nr-index-par)
               this-object:Type         = dbtype(nr-index-par).
        return this-object.
    end method.

    method public Database SetByName(
        input ds-logical-name-par as character
    ):
        define variable nr-index-aux as integer no-undo.
        do nr-index-aux = 1 to num-dbs:
            if ldbname(nr-index-aux) = ds-logical-name-par
            then return SetByIndex(nr-index-aux).
        end.
        undo, throw new AppError("Database with logical name '" + ds-logical-name-par + "' not found.", -1).
    end method.

    method public override character ToString():
        return "Database("      +
            "Index = "          + string(this-object:Index)                                                  +
            ", Collation = "    + (if this-object:Collation    = ? then "?" else this-object:Collation)      +
            ", LogicalName = "  + (if this-object:LogicalName  = ? then "?" else this-object:LogicalName)    +
            ", PhysicalName = " + (if this-object:PhysicalName = ? then "?" else this-object:PhysicalName)   +
            ", RemoteHost = "   + (if this-object:RemoteHost   = ? then "?" else this-object:RemoteHost)     +
            ", Version = "      + (if this-object:Version      = ? then "?" else this-object:Version)        +
            ", Parameters = "   + (if this-object:Parameters   = ? then "?" else this-object:Parameters)     +
            ", Restrictions = " + (if this-object:Restrictions = ? then "?" else this-object:Restrictions)   +
            ", TaskId = "       + (if this-object:TaskId       = ? then "?" else string(this-object:TaskId)) +
            ", CodePage = "     + (if this-object:CodePage     = ? then "?" else this-object:CodePage)       +
            ", Type = "         + (if this-object:Type         = ? then "?" else this-object:Type)           +
            ")".
    end method.
end class.
