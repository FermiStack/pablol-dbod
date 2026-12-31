using Pablol.DBOD.*.
class Pablol.DBOD.Databases:
    define private static variable o-instance-aux as Databases no-undo.
    define public  static property Instance       as Databases no-undo
        get:
            if not valid-object(o-instance-aux)
            then assign o-instance-aux = new Databases().
            return o-instance-aux.
        end.

    define public property Connected as ConnectedDatabases no-undo 
        get:
            return ConnectedDatabases:Instance.
        end.

    method public override character ToString():
        return "Databases(Connected = " + Connected:ToString() + ")".
    end method.
end class.
