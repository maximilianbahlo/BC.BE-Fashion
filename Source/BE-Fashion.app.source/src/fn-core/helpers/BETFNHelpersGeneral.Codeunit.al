codeunit 5079362 "BET FN Helpers General"
{
    /// <summary>
    /// Gets the default location set up in the Warehouse Employee table. Optionally throws an error, if no definite default location can be found.
    /// </summary>
    /// <param name="UserId">User ID referenced in the Warehouse Employee table.</param>
    /// <param name="ThrowErrors">If true, throws errors if no definite location code is found. If false, the procedure returns an empty code instead.</param>
    /// <returns>Location code.</returns>
    procedure GetDefaultLocation(UserId: Code[50]; ThrowErrors: Boolean): Code[10]
    var
        WarehouseEmployee: Record "Warehouse Employee";
        MultipleDefaultLocationErr: Label 'Multiple default locations set up for the warehouse employee %1.', Comment = '%1';
        NoDefaultLocationErr: Label 'No default location set up for the warehouse employee %1.', Comment = '%1';
    begin
        WarehouseEmployee.Reset();
        WarehouseEmployee.SetRange("User ID", UserId);
        WarehouseEmployee.SetRange(Default, true);

        if not WarehouseEmployee.Find('-') then begin
            if ThrowErrors then
                Error(NoDefaultLocationErr, UserId());

            exit('');
        end;

        if not (WarehouseEmployee.Next() = 0) then begin
            if ThrowErrors then
                Error(MultipleDefaultLocationErr, UserId());

            exit('');
        end;

        exit(WarehouseEmployee."Location Code");
    end;

    procedure ReturnUserId(): Text[50]
    var
        User: Record User;
    begin
        exit(CopyStr(UserId(), 1, MaxStrLen(User."User Name")));
    end;
}