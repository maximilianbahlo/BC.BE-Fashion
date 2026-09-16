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
    UsageCategory = None;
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
                    CurrPage.FocusHandler.Focus(this.TempBETFNMobileItemInfScn.FieldCaption(this.TempBETFNMobileItemInfScn.Barcode));
                end;
            }
            field(Barcode; this.TempBETFNMobileItemInfScn.Barcode)
            {
                Caption = 'Barcode';

                trigger OnValidate()
                var
                    BETFNMobileItemInfoMgt: Codeunit "BET FN Mobile Item Info Mgt";
                    BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";
                begin
                    this.LocationCode := BETFNMobileStoremanagerMgt.GetStore(false);
                    BETFNMobileItemInfoMgt.FindItemVariant(this.TempBETFNMobileItemInfScn, this.LocationCode);
                end;
            }
        }
    }

    var
        TempBETFNMobileItemInfScn: Record "BET FN Mobile Item Inf Scn" temporary;
        LocationCode: Code[10];

    trigger OnOpenPage()
    begin
        Rec.Init();
    end;
}