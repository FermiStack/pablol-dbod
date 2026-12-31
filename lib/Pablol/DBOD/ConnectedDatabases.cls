block-level on error undo, throw.
using Progress.Lang.*.
using Pablol.DBOD.*.
class Pablol.DBOD.ConnectedDatabases:
    define private static variable o-instance-aux as ConnectedDatabases no-undo.
    define public  static property Instance       as ConnectedDatabases no-undo
        get:
            if not valid-object(o-instance-aux)
            then assign o-instance-aux = new ConnectedDatabases().
            return o-instance-aux.
        end.

    define private temp-table tmpConnectedDatabases no-undo
        field DBIndex      as integer  
        field Collation    as character
        field LogicalName  as character
        field PhysicalName as character
        field RemoteHost   as character
        field Version      as character
        field Parameters   as character
        field Restrictions as character
        field TaskId       as integer  
        field CodePage     as character
        field Type         as character
        field Object       as Object.

    define public property Count as integer no-undo
        get:
            return num-dbs.
        end.

    constructor public ConnectedDatabases():
        Refresh().
    end constructor.

    method public void Refresh():
        define variable nr-index-aux as integer no-undo.

        empty temp-table tmpConnectedDatabases.

        do nr-index-aux = 1 to Count:
            AddDatabase(new Database(nr-index-aux)).
        end.
    end method.

    method public handle ToQuery():
        return ToQuery(?).
    end method.

    method public handle ToQuery(
        input ds-where-par as character
    ):
        define variable h-query-aux as handle no-undo.

        if ds-where-par <> ? and ds-where-par <> ""
        then assign ds-where-par = " WHERE " + ds-where-par.

        create query h-query-aux.
        h-query-aux:set-buffers(buffer tmpConnectedDatabases:handle).
        h-query-aux:query-prepare("FOR EACH " + temp-table tmpConnectedDatabases:name + ds-where-par).
        h-query-aux:query-open().
        return h-query-aux.
    end method.

    method public Database GetByName(
        input ds-logical-name-par as character
    ):
        find first tmpConnectedDatabases
            where tmpConnectedDatabases.LogicalName = ds-logical-name-par
        no-lock no-error.

        if not avail tmpConnectedDatabases
        then undo, throw new AppError("Database with logical name '" + ds-logical-name-par + "' not found.", -1).

        return cast(tmpConnectedDatabases.Object, Database).
    end method.

    method public Database GetByIndex(
        input nr-index-par as integer
    ):
        find first tmpConnectedDatabases
            where tmpConnectedDatabases.DBIndex = nr-index-par
        no-lock no-error.

        if not avail tmpConnectedDatabases
        then undo, throw new AppError("Database with index '" + string(nr-index-par) + "' not found.", -1).

        return cast(tmpConnectedDatabases.Object, Database).
    end method.

    method private void AddDatabase(
        input oDatabase-par as Database
    ):
        create tmpConnectedDatabases.
        assign tmpConnectedDatabases.DBIndex      = oDatabase-par:Index
               tmpConnectedDatabases.Collation    = oDatabase-par:Collation
               tmpConnectedDatabases.LogicalName  = oDatabase-par:LogicalName
               tmpConnectedDatabases.PhysicalName = oDatabase-par:PhysicalName
               tmpConnectedDatabases.RemoteHost   = oDatabase-par:RemoteHost
               tmpConnectedDatabases.Version      = oDatabase-par:Version
               tmpConnectedDatabases.Parameters   = oDatabase-par:Parameters
               tmpConnectedDatabases.Restrictions = oDatabase-par:Restrictions
               tmpConnectedDatabases.TaskId       = oDatabase-par:TaskId
               tmpConnectedDatabases.CodePage     = oDatabase-par:CodePage
               tmpConnectedDatabases.Type         = oDatabase-par:Type
               tmpConnectedDatabases.Object       = oDatabase-par.
    end method.

    method public override character ToString():
        return "ConnectedDatabases(Count = " + string(Count) + ")".
    end method.
end class.
