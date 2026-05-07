/// <summary>
/// Codeunit BET FN Helpers General (ID 5079362).
/// </summary>
codeunit 5079362 "BET FN Helpers General"
{
    Access = Public;
    Permissions =
        tabledata "User" = r,
        tabledata "Warehouse Employee" = r;

    /// <summary>
    /// Gets the default location set up in the Warehouse Employee table. Optionally throws an error, if no definite default location can be found.
    /// </summary>
    /// <param name="UserId">User ID referenced in the Warehouse Employee table.</param>
    /// <param name="ThrowErrors">If true, throws errors if no definite location code is found. If false, the procedure returns an empty code instead.</param>
    /// <returns>Location code.</returns>


    procedure GetDefaultLocation(UserId: Code[50]; ThrowErrors: Boolean): Code[10]
    var
        WarehouseEmployee: Record "Warehouse Employee";
        ErrorInfo: ErrorInfo;
        MultipleDefaultLocationLbl: Label 'Multiple default locations';
        MultipleDefaultLocationErr: Label 'Multiple default locations set up for the warehouse employee %1.', Comment = '%1';
        NoDefaultLocationLbl: Label 'Need default Location';
        NoDefaultLocationErr: Label 'No default location set up for the warehouse employee %1.', Comment = '%1';
        ShowWarehouseEmplyoeeLbl: Label '%1', Comment = 'Table Caption %1';
    begin
        WarehouseEmployee.Reset();
        WarehouseEmployee.SetRange("User ID", UserId);
        WarehouseEmployee.SetRange(Default, true);

        if not WarehouseEmployee.FindSet() then begin
            if ThrowErrors then begin
                ErrorInfo.Title := NoDefaultLocationLbl;
                ErrorInfo.Message := StrSubstNo(NoDefaultLocationErr, UserId());
                ErrorInfo.PageNo(Page::"Warehouse Employees");
                ErrorInfo.AddNavigationAction(StrSubstNo(ShowWarehouseEmplyoeeLbl, WarehouseEmployee.TableCaption()));
                Error(ErrorInfo);
            end;

            exit('');
        end;

        if not (WarehouseEmployee.Next() = 0) then begin
            if ThrowErrors then begin
                ErrorInfo.Title := MultipleDefaultLocationLbl;
                ErrorInfo.Message := StrSubstNo(MultipleDefaultLocationErr, UserId());
                ErrorInfo.PageNo(Page::"Warehouse Employees");
                ErrorInfo.AddNavigationAction(StrSubstNo(ShowWarehouseEmplyoeeLbl, WarehouseEmployee.TableCaption()));
                Error(ErrorInfo);
            end;

            exit('');
        end;

        exit(WarehouseEmployee."Location Code");
    end;

    /// <summary>
    /// ReturnUserId.
    /// </summary>
    /// <returns>Return value of type Text[50].</returns>
    procedure ReturnUserId(): Text[50]
    var
        User: Record User;
    begin
        exit(CopyStr(UserId(), 1, MaxStrLen(User."User Name")));
    end;

    /// <summary>
    /// GetUserNameFromSecurityId provides the clear name of the user using the UserSecurityId (Guid).
    /// </summary>
    /// <param name="UserSecurityId">Security ID of the user to resolve.</param>
    /// <returns>User name for the provided security ID.</returns>
    procedure GetUserNameFromSecurityId(UserSecurityId: Guid): Code[50]
    var
        User: Record User;
    begin
        if User.Get(UserSecurityId) then
            exit(User."User Name");

        exit('');
    end;
}