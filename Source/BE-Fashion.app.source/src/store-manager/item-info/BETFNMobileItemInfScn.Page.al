/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5232692 "BET FN Mobile Item Inf Scn"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "BET FN Mobile Item Inf Scn";
    SourceTableTemporary = true;
    UsageCategory = Tasks;
    Caption = 'Item Information';

    layout
    {
        area(Content)
        {
            usercontrol(FocusHandler; "BET ADD FocusHandler")
            {
                ApplicationArea = All;

                // trigger OnReady()
                // begin
                //     CurrPage.FocusHandler.Focus(Instance.FieldCaption(Instance.Barcode));
                // end;
            }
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
        Instance: Record "BET FN Mobile Item Inf Scn";
        LocationCode: Code[10];

    trigger OnOpenPage()
    begin
        Init();
    end;

    local procedure Init()
    var
        WarehouseEmployee: Record "Warehouse Employee";
        NoDefaultLocationLbl: Label 'No default location defined for employee "%1". Please define one in "Warehouse Employee".', Comment = '%1: user id';
        MyNotification: Notification;
    begin
        WarehouseEmployee.Reset();
        WarehouseEmployee.SetRange("User ID", UserId());
        WarehouseEmployee.SetRange(Default, true);
        if WarehouseEmployee.FindFirst() then
            LocationCode := WarehouseEmployee."Location Code"
        else begin
            MyNotification.Message := StrSubstNo(NoDefaultLocationLbl, UserId());
            MyNotification.Scope := NotificationScope::LocalScope;
            MyNotification.Send();
        end;
    end;
}