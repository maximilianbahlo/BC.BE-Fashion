page 5581064 "BET FN Package Pre. Setup"
{
    PageType = Card;
    SourceTable = "BET FN Package Pre. Setup";
    Caption = 'Package Preacquisition Setup';
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = Administration;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Package Preacquisition Nos."; Rec."Package Preacquisition Nos.")
                {
                    ToolTip = 'Specifies the No. Series for Package Preacquisition Nos.';
                }

                field("Whse. Receipt Package Nos."; Rec."Whse. Receipt Package Nos.")
                {
                    ToolTip = 'Specifies the No. Series for Whse. Receipt Package Nos.';
                }

                field("Whse. Receipt Freight Nos."; Rec."Whse. Receipt Freight Nos.")
                {
                    ToolTip = 'Specifies the No. Series for Whse. Receipt Freight Nos.';
                }

                field("Print Package Label"; Rec."Print Package Label")
                {
                    ToolTip = 'Specifies that a package label is always ceated during the scan process.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then
            Rec.Insert();
    end;

}
