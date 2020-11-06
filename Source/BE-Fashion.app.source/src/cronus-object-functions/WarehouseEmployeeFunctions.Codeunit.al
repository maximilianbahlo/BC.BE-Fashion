/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138718 "Warehouse Employee Functions"
{
    // beterna CLI 31.07.19 Objekt angelegt, Code-Isolierung: FN-Funktion "CreateWhseEmployee_FN" aus TAB7301 "Warehouse Employee" ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CreateWhseEmployee_FN(WarehouseEmployee_PT: Record "Warehouse Employee")
    var
        User_LT: Record User;
        WarehouseEmployee_LT: Record "Warehouse Employee";
        NewWarehouseEmployee_LT: Record "Warehouse Employee";
        Users_LP: Page Users;
        ChooseNewWhseEmployeeMsg: Label 'Choose New Warehouse Employee.';
    begin
        // beterna CLI 31.07.19 aus TAB7301 "Warehouse Employee"
        Message(ChooseNewWhseEmployeeMsg);
        User_LT.Reset();
        User_LT.SetFilter("User Name", '<>%1', WarehouseEmployee_PT."User ID");
        Clear(Users_LP);
        Users_LP.SetTableView(User_LT);
        Users_LP.LookupMode(true);
        if Users_LP.RunModal() = Action::LookupOK then begin
            Users_LP.GetRecord(User_LT);
            WarehouseEmployee_LT.Reset();
            WarehouseEmployee_LT.SetRange("User ID", WarehouseEmployee_PT."User ID");
            if WarehouseEmployee_LT.FindSet() then
                repeat
                    if not NewWarehouseEmployee_LT.Get(User_LT."User Name", WarehouseEmployee_LT."Location Code") then begin
                        NewWarehouseEmployee_LT.Init();
                        NewWarehouseEmployee_LT.Validate("User ID", User_LT."User Name");
                        NewWarehouseEmployee_LT.Validate("Location Code", WarehouseEmployee_LT."Location Code");
                        NewWarehouseEmployee_LT.Insert();
                    end;
                until WarehouseEmployee_LT.Next() = 0;
        end;
    end;
}

