/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5232692 "BET FN Mobile Item Search"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "BET FN Mobile Item Search";
    SourceTableTemporary = true;
    UsageCategory = Tasks;
    Caption = 'Item Information';

    layout
    {
        area(Content)
        {
            field(Barcode; Instance.Barcode)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Barcode.';
                Caption = 'Barcode';

                trigger OnValidate()
                var
                    BETFNMobileItemInfoMgt: Codeunit "BET FN Mobile Item Info Mgt";
                begin
                    BETFNMobileItemInfoMgt.FindItemVariant(Instance, LocationCode);
                end;
            }
        }
    }

    var
        Instance: Record "BET FN Mobile Item Search";
        LocationCode: Code[10];


    trigger OnOpenPage()
    begin
        Init()
    end;

    local procedure Init()
    var
        WarehouseEmployee: Record "Warehouse Employee";
        p: page "Warehouse Employees";
        Notification: Notification;
        NoDefaultLocationLbl: Label 'No default location defined for employee "%1". Please define one in "Warehouse Employee".';
    begin
        WarehouseEmployee.Reset();
        WarehouseEmployee.SetRange("User ID", UserId());
        WarehouseEmployee.SetRange(Default, true);

        if WarehouseEmployee.FindFirst() then
            LocationCode := WarehouseEmployee."Location Code"
        else begin
            Notification.Message := StrSubstNo(NoDefaultLocationLbl, UserId());
            Notification.Scope := NotificationScope::LocalScope;
            Notification.Send();
        end;
    end;
}