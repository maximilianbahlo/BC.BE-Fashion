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
    Extensible = true;
    Permissions = tabledata "BET FN Mobile Item Inf Scn" = r;

    layout
    {
        area(Content)
        {
            usercontrol(FocusHandler; "BET ADD FocusHandler")
            {

                trigger OnReady()
                begin
                    CurrPage.FocusHandler.Focus(this.BETFNMobileItemInfScn.FieldCaption(this.BETFNMobileItemInfScn.Barcode));
                end;
            }
            field(Barcode; this.BETFNMobileItemInfScn.Barcode)
            {
                Caption = 'Barcode';

                trigger OnValidate()
                var
                    BETFNMobileItemInfoMgt: Codeunit "BET FN Mobile Item Info Mgt";
                    BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";
                begin
                    this.LocationCode := BETFNMobileStoremanagerMgt.GetStore(false);
                    BETFNMobileItemInfoMgt.FindItemVariant(this.BETFNMobileItemInfScn, this.LocationCode);
                end;
            }
        }
    }

    var
        BETFNMobileItemInfScn: Record "BET FN Mobile Item Inf Scn";
        LocationCode: Code[10];

    trigger OnOpenPage()
    begin
        Rec.Init();
    end;
}