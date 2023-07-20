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

                trigger OnReady()
                begin
                    CurrPage.FocusHandler.Focus(BETFNMobileItemInfScn.FieldCaption(BETFNMobileItemInfScn.Barcode));
                end;
            }
            field(Barcode; BETFNMobileItemInfScn.Barcode)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Barcode.';
                Caption = 'Barcode';

                trigger OnValidate()
                var
                    BETFNMobileItemInfoMgt: Codeunit "BET FN Mobile Item Info Mgt";
                begin
                    BETFNMobileItemInfoMgt.FindItemVariant(BETFNMobileItemInfScn, LocationCode);
                end;
            }
        }
    }

    var
        BETFNMobileItemInfScn: Record "BET FN Mobile Item Inf Scn";
        LocationCode: Code[10];

    trigger OnOpenPage()
    begin
        Init();
    end;

    local procedure Init()
    var
        BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";
        MyNotification: Notification;
        NoDefaultLocationLbl: Label 'No default location defined for employee "%1". Please define one in "Warehouse Employee".', Comment = '%1: user id';
    begin
        LocationCode := BETFNMobileStoremanagerMgt.GetStore(false);

        if LocationCode = '' then begin
            MyNotification.Message := StrSubstNo(NoDefaultLocationLbl, UserId()); // TODO refactor Notification Mgt!
            MyNotification.Scope := NotificationScope::LocalScope;
            MyNotification.Send();
        end;
    end;
}